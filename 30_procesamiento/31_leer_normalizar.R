# 31_leer_normalizar.R
# ----------------------------------------------------------------------------
# Lee los 9 xlsx de Categoria de Desempeno en 20_insumos/ (cdb 2016-2019 y
# 2026, cdm 2017-2019 y 2026), normaliza la categoria a 5 valores, cruza con el
# directorio oficial para recuperar territorio y dependencia, y emite el
# parquet unico:
#
#   40_salidas/intermedios/categoria_rbd.parquet
#
# Esquema final (10 columnas):
#   anio                  integer    2016-2019 y 2026 (basica) / 2017-2019 y
#                                    2026 (media)
#   nivel                 character  "basica" | "media"
#   rbd                   character
#   categoria             character  ALTO | MEDIO | MEDIO-BAJO | INSUFICIENTE | s/i
#   motivo_sin_categoria  character  "baja_matricula" | "falta_informacion" | NA
#   provisorio            logical    TRUE en MEDIO-BAJO de un establecimiento nuevo en el nivel
#   nom_rbd               character  nombre desde directorio (NA si sin match)
#   cod_com_rbd           character  comuna desde directorio (NA si sin match)
#   cod_reg_rbd           character  region desde directorio (NA si sin match)
#   cod_depe2             character  dependencia agrupada (NA si sin match)
#
# Llave del dato: rbd x nivel x anio (una fila por combinacion). Los niveles
# basica y media NUNCA se mezclan (invariante 0).
#
# Lectura por HEADER, jamas por posicion. Los archivos tienen dos ordenes
# de columnas distintos (esquema A: 2016-2018; esquema B: 2019 y 2026), pero
# todos con headers correctos. clean_names() + seleccion por nombre resuelve
# ambos.
#
# 2026 es la base nacional de la Agencia (cdb_2026.xlsx y cdm_2026.xlsx, sesion
# 37), que reemplaza a las recopilaciones por ficha de las sesiones 33, 34 y 36.
# Anios con cobertura parcial (COBERTURA_PARCIAL, 10_configuracion.R; D-S33-9):
# hoy ninguno. Un anio parcial solo trae los establecimientos de los SLEP
# declarados, desde su xlsx o desde fichas del portal de la Agencia guardadas en
# 20_insumos/AAAAMMDD_portal_cd_<anio>_*.tsv (bloque 4bis; D36-20, sesion 36).
# La validacion 6.6 detiene el paso si un RBD de ese anio no pertenece a un
# SLEP declarado, y el bloque 1 lo detiene si aparece en 20_insumos/ un anio
# que ANIOS_* no declara.
#
# RBDs sin match en el directorio (EE cerrado en 2025, ausente del snapshot)
# NO se descartan: se marcan con sin_match_directorio implicito (territorio NA)
# y se reportan. El dato de categoria se conserva.
#
# Uso:
#   source(here::here("30_procesamiento", "31_leer_normalizar.R"))
#
# Convencion: paquetes prefijados. library() solo para here y fs.
# ----------------------------------------------------------------------------

library(here)
source(here::here("10_utils", "10_configuracion.R"))  # guarda de locale UTF-8 (POLITICA 5.2bis)
source(here::here("10_utils", "10_categoria.R"))       # normalizar_categoria() (#22)
library(fs)


# ============================================================================
# Constantes y parametros
# ============================================================================

# Cobertura esperada por nivel (traspaso v01, seccion 9; 2026 nacional desde la
# sesion 37).
ANIOS_BASICA <- c(2016:2019, 2026L)
ANIOS_MEDIA  <- c(2017:2019, 2026L)

# Categoria normalizada (5 valores). La traduccion de las etiquetas de la
# Agencia vive en 10_utils/10_categoria.R (lista cerrada, #22): la decision 4
# (MEDIO-BAJO (NUEVO) colapsa en MEDIO-BAJO) y la decision 5 (las sin categoria
# se unifican en s/i y el motivo va en motivo_sin_categoria) se aplican ahi, y
# una etiqueta no reconocida detiene el paso.
CAT_VALIDAS <- c("ALTO", "MEDIO", "MEDIO-BAJO", "INSUFICIENTE", "s/i")


# ============================================================================
# Bloque 0 — Mapa RBD -> territorio + dependencia (desde directorio)
# ============================================================================
# Fuente de verdad territorial: establecimientos_chile.parquet (snapshot 2025,
# construido en 30_construir_auxiliares.R). RBD es llave unica alli.

message("[0] Cargando mapa RBD -> territorio desde establecimientos_chile.parquet...")

ruta_estab <- here::here(
  "40_salidas", "intermedios", "establecimientos_chile.parquet"
)
if (!file.exists(ruta_estab)) {
  stop(
    "Falta establecimientos_chile.parquet. Corre antes 30_construir_auxiliares.R."
  )
}

df_estab <- arrow::read_parquet(ruta_estab) |>
  dplyr::mutate(rbd = as.character(rbd))

message(sprintf("    OK: %d establecimientos en el directorio.", nrow(df_estab)))

# Mapa RBD -> SLEP, solo para validar los anios de cobertura parcial (6.6).
ruta_slep <- here::here("40_salidas", "intermedios", "sleps_chile.parquet")
if (!file.exists(ruta_slep)) {
  stop("Falta sleps_chile.parquet. Corre antes 30_construir_auxiliares.R.")
}
mapa_slep <- arrow::read_parquet(ruta_slep) |>
  dplyr::transmute(rbd = as.character(rbd), cod_slep = as.character(cod_slep)) |>
  dplyr::distinct()


# ============================================================================
# Bloque 1 — Manifiesto de archivos esperados
# ============================================================================

message("[1] Construyendo manifiesto de xlsx...")

# Patron de nombre: cdb<anio>.xlsx (basica) | cdm<anio>.xlsx (media).
patron_archivo <- "^cd(b|m)_(\\d{4})\\.xlsx$"

paths <- fs::dir_ls(here::here("20_insumos"), glob = "*.xlsx")
nombres <- basename(paths)
m <- regmatches(nombres, regexec(patron_archivo, nombres))

manifiesto <- tibble::tibble(
  path    = as.character(paths),
  archivo = nombres,
  nivel   = vapply(m, function(x) if (length(x) >= 2) {
    if (x[2] == "b") "basica" else "media"
  } else NA_character_, character(1)),
  anio    = vapply(m, function(x) if (length(x) >= 3) as.integer(x[3]) else NA_integer_,
                   integer(1))
)

# Conservar solo los que parsean (ignora otros xlsx en la carpeta, p. ej.
# auxiliares mal ubicados).
manifiesto <- manifiesto[!is.na(manifiesto$nivel) & !is.na(manifiesto$anio), ]

# Validar cobertura esperada.
basica_presentes <- sort(manifiesto$anio[manifiesto$nivel == "basica"])
media_presentes  <- sort(manifiesto$anio[manifiesto$nivel == "media"])
faltan_basica <- setdiff(ANIOS_BASICA, basica_presentes)
faltan_media  <- setdiff(ANIOS_MEDIA,  media_presentes)
if (length(faltan_basica) > 0) {
  stop(sprintf("Basica: faltan anios %s", paste(faltan_basica, collapse = ", ")))
}
if (length(faltan_media) > 0) {
  stop(sprintf("Media: faltan anios %s", paste(faltan_media, collapse = ", ")))
}

# Un anio presente que ANIOS_* no declara se detiene: se publicaria como
# vigente nacional sin decision (traspaso v33, seccion 12).
sobran_basica <- setdiff(basica_presentes, ANIOS_BASICA)
sobran_media  <- setdiff(media_presentes,  ANIOS_MEDIA)
if (length(sobran_basica) + length(sobran_media) > 0) {
  stop(sprintf(
    "Anios no declarados en 20_insumos/ (basica: %s; media: %s). Declaralos en ANIOS_* y, si su cobertura es parcial, en COBERTURA_PARCIAL.",
    paste(sobran_basica, collapse = ", "), paste(sobran_media, collapse = ", ")
  ))
}

message(sprintf(
  "    OK: %d archivos detectados (basica %s; media %s).",
  nrow(manifiesto),
  paste(basica_presentes, collapse = ","),
  paste(media_presentes, collapse = ",")
))


# ============================================================================
# Bloque 2 — Normalizacion de categoria
# ============================================================================
# normalizar_categoria() se carga de 10_utils/10_categoria.R (ver arriba).


# ============================================================================
# Bloque 3 — Lectura y normalizacion de un xlsx
# ============================================================================

leer_un_cd <- function(path, nivel, anio, archivo) {

  crudo <- readxl::read_excel(path) |> janitor::clean_names()

  # Localizar la columna de categoria por prefijo (trae el anio embebido:
  # categoria_desempeno_2016, ..._2019). Lectura por NOMBRE, no por posicion.
  col_cat <- names(crudo)[stringr::str_detect(names(crudo), "^categoria_desempeno")]
  if (length(col_cat) != 1) {
    stop(sprintf(
      "%s: se esperaba exactamente 1 columna categoria_desempeno_*, hay %d (%s).",
      archivo, length(col_cat), paste(col_cat, collapse = ", ")
    ))
  }
  if (!"rbd" %in% names(crudo)) {
    stop(sprintf("%s: falta la columna rbd.", archivo))
  }

  cat_norm <- normalizar_categoria(crudo[[col_cat]], origen = archivo)

  tibble::tibble(
    anio                 = as.integer(anio),
    nivel                = nivel,
    rbd                  = as.character(crudo$rbd),
    categoria            = cat_norm$categoria,
    motivo_sin_categoria = cat_norm$motivo_sin_categoria,
    provisorio           = cat_norm$provisorio
  )
}


# ============================================================================
# Bloque 4 — Iterar sobre los archivos del manifiesto
# ============================================================================

message(sprintf("[2] Procesando %d xlsx (lectura por header)...", nrow(manifiesto)))

df_cat <- purrr::pmap_dfr(
  manifiesto[, c("path", "nivel", "anio", "archivo")],
  function(path, nivel, anio, archivo) {
    df <- leer_un_cd(path, nivel, anio, archivo)
    message(sprintf(
      "    %s (%s/%d) — %d EE.",
      archivo, nivel, anio, nrow(df)
    ))
    df
  }
)


# ============================================================================
# Bloque 4bis — Fichas del portal de la Agencia (anios de cobertura parcial)
# ============================================================================
# Cada linea del tsv es "<rbd>\t<texto de la ficha>": el texto trae el
# encabezado ("<nombre> – RBD <rbd> | region | comuna | dependencia") y el
# historial por nivel ("|| B:<anio>=<etiqueta>;... || M:... || X:"), o
# "|| X:SININFO" cuando el portal no tiene la ficha. Del historial solo se toma
# el anio del archivo (los anteriores vienen de las bases de la Agencia). Entran
# solo los RBD de los SLEP declarados para ese anio en COBERTURA_PARCIAL; el
# resto del archivo queda fuera y se informa. "SIN INFORMACION" marca un anio
# sin fila en la base (10_categoria.R): no genera fila. Cualquier otra forma de
# linea detiene el paso.

patron_portal <- "^\\d{8}_portal_cd_(\\d{4})_.+\\.tsv$"
paths_portal <- fs::dir_ls(here::here("20_insumos"), glob = "*.tsv")
paths_portal <- paths_portal[grepl(patron_portal, basename(paths_portal))]

leer_fichas_portal <- function(path) {
  archivo <- basename(path)
  anio <- as.integer(sub(patron_portal, "\\1", archivo))
  if (!as.character(anio) %in% names(COBERTURA_PARCIAL)) {
    stop(sprintf(
      "%s: el anio %d no esta en COBERTURA_PARCIAL; las fichas del portal solo cubren anios de cobertura parcial.",
      archivo, anio
    ))
  }
  lineas <- readr::read_lines(path, locale = readr::locale(encoding = "UTF-8"))
  lineas <- lineas[nzchar(lineas)]
  partes <- strsplit(lineas, "\t", fixed = TRUE)
  if (any(lengths(partes) != 2)) {
    stop(sprintf("%s: %d lineas sin exactamente 2 campos.", archivo, sum(lengths(partes) != 2)))
  }
  rbd <- vapply(partes, `[`, character(1), 1)
  texto <- vapply(partes, `[`, character(1), 2)
  if (anyDuplicated(rbd) > 0) {
    stop(sprintf("%s: RBD repetido (%s).", archivo, rbd[anyDuplicated(rbd)]))
  }
  m <- regmatches(texto, regexec("^(.*)\\|\\| B:(.*) \\|\\| M:(.*) \\|\\| X:(.*)$", texto))
  if (any(lengths(m) != 5)) {
    stop(sprintf("%s: %d lineas sin la forma esperada. Muestra: %s", archivo,
                 sum(lengths(m) != 5), paste(utils::head(rbd[lengths(m) != 5], 5), collapse = ", ")))
  }
  hdr <- vapply(m, `[`, character(1), 2)
  x <- vapply(m, `[`, character(1), 5)
  sininfo <- x == "SININFO"
  if (any(!sininfo & nzchar(x))) {
    stop(sprintf("%s: campo X inesperado en %d lineas.", archivo, sum(!sininfo & nzchar(x))))
  }
  # El encabezado de cada ficha nombra su propio RBD (control de arrastre).
  hdr_ok <- vapply(seq_along(rbd), function(i) grepl(paste0("RBD ", rbd[i], " "), hdr[i], fixed = TRUE), logical(1))
  if (any(!sininfo & !hdr_ok)) {
    stop(sprintf("%s: %d fichas cuyo encabezado no nombra su RBD.", archivo, sum(!sininfo & !hdr_ok)))
  }
  rbd_cubiertos <- mapa_slep$rbd[mapa_slep$cod_slep %in% COBERTURA_PARCIAL[[as.character(anio)]]]
  dentro <- !sininfo & rbd %in% rbd_cubiertos
  filas <- list()
  for (nv in c("basica", "media")) {
    seg <- vapply(m, `[`, character(1), if (nv == "basica") 3 else 4)
    for (i in which(dentro)) {
      if (!nzchar(seg[i])) next
      pares <- strsplit(strsplit(seg[i], ";", fixed = TRUE)[[1]], "=", fixed = TRUE)
      if (any(lengths(pares) != 2)) {
        stop(sprintf("%s: historial mal formado en el RBD %s (%s).", archivo, rbd[i], nv))
      }
      anios_f <- vapply(pares, `[`, character(1), 1)
      etiq <- trimws(vapply(pares, `[`, character(1), 2))
      j <- which(anios_f == as.character(anio))
      if (length(j) == 0) next
      if (clave_etiqueta(etiq[j]) == "SIN INFORMACION") next
      filas[[length(filas) + 1]] <- tibble::tibble(rbd = rbd[i], nivel = nv, etiqueta = etiq[j])
    }
  }
  filas <- dplyr::bind_rows(filas)
  message(sprintf(
    "    %s (%d): %d fichas, %d sin ficha, %d RBD de los SLEP declarados, %d fuera de ellos; %d filas (basica %d, media %d).",
    archivo, anio, sum(!sininfo), sum(sininfo), sum(dentro), sum(!sininfo & !dentro),
    nrow(filas), sum(filas$nivel == "basica"), sum(filas$nivel == "media")
  ))
  if (nrow(filas) == 0) return(NULL)
  cat_norm <- normalizar_categoria(filas$etiqueta, origen = archivo)
  tibble::tibble(
    anio                 = anio,
    nivel                = filas$nivel,
    rbd                  = filas$rbd,
    categoria            = cat_norm$categoria,
    motivo_sin_categoria = cat_norm$motivo_sin_categoria,
    provisorio           = cat_norm$provisorio
  )
}

if (length(paths_portal) > 0) {
  message(sprintf("[2bis] Procesando %d archivos de fichas del portal...", length(paths_portal)))
  df_portal <- purrr::map_dfr(as.character(paths_portal), leer_fichas_portal)
  # Un RBD que ya trae su anio y nivel desde un xlsx no se duplica: detiene.
  cruce <- dplyr::semi_join(df_portal, df_cat, by = c("anio", "nivel", "rbd"))
  if (nrow(cruce) > 0) {
    stop(sprintf(
      "%d filas del portal repiten anio, nivel y RBD de un xlsx. Muestra: %s",
      nrow(cruce), paste(utils::head(cruce$rbd, 5), collapse = ", ")
    ))
  }
  df_cat <- dplyr::bind_rows(df_cat, df_portal)
  message(sprintf("    OK: %d filas del portal agregadas.", nrow(df_portal)))
}


# ============================================================================
# Bloque 5 — Cruce con directorio (territorio + dependencia)
# ============================================================================
# left_join por rbd. RBDs sin match (EE cerrado, ausente del snapshot 2025)
# conservan categoria pero quedan con territorio NA. NO se descartan.

message("[3] Cruzando con directorio (RBD -> territorio)...")

df_cat <- df_cat |>
  dplyr::left_join(
    dplyr::select(df_estab, rbd, nom_rbd, cod_com_rbd, cod_reg_rbd, cod_depe2),
    by = "rbd"
  )

# Orden de columnas final.
df_cat <- df_cat[, c(
  "anio", "nivel", "rbd", "categoria", "motivo_sin_categoria", "provisorio",
  "nom_rbd", "cod_com_rbd", "cod_reg_rbd", "cod_depe2"
)]


# ============================================================================
# Bloque 6 — Validaciones globales
# ============================================================================

message("[4] Validaciones globales...")

# 6.1 a 6.3 detienen el paso (#22, sesion 36): un valor fuera del universo, un
# RBD repetido o un motivo incoherente se contarian mal en todo lo que sigue.
# 6.1 — categoria dentro del universo esperado.
cat_anomalas <- setdiff(unique(df_cat$categoria), CAT_VALIDAS)
if (length(cat_anomalas) > 0) {
  stop(sprintf(
    "categoria con valores inesperados: %s (esperados: %s).",
    paste(cat_anomalas, collapse = ", "),
    paste(CAT_VALIDAS, collapse = ", ")
  ))
} else {
  message("    OK: categoria in {ALTO, MEDIO, MEDIO-BAJO, INSUFICIENTE, s/i}.")
}

# 6.2 — Llave rbd x nivel x anio unica (una fila por combinacion).
dups <- df_cat |>
  dplyr::count(anio, nivel, rbd, name = "n") |>
  dplyr::filter(.data$n > 1)
if (nrow(dups) > 0) {
  print(utils::head(dups, 10))
  stop(sprintf(
    "%d combinaciones (anio,nivel,rbd) con > 1 fila (esperado: 0); muestra arriba.",
    nrow(dups)
  ))
} else {
  message("    OK: rbd x nivel x anio es llave unica.")
}

# 6.3 — motivo_sin_categoria solo presente cuando categoria == s/i, y siempre
# presente en ese caso.
incoherencia_motivo <- df_cat |>
  dplyr::filter(
    (categoria == "s/i" & is.na(motivo_sin_categoria)) |
      (categoria != "s/i" & !is.na(motivo_sin_categoria))
  )
if (nrow(incoherencia_motivo) > 0) {
  stop(sprintf(
    "%d filas con motivo_sin_categoria incoherente respecto a categoria.",
    nrow(incoherencia_motivo)
  ))
} else {
  message("    OK: motivo_sin_categoria coherente con categoria == s/i.")
}

# 6.4 — RBDs sin match en directorio (reporte, no error).
n_sin_match <- sum(is.na(df_cat$cod_com_rbd))
message(sprintf(
  "    RBDs sin match en directorio: %d filas (%.1f%%) — territorio NA, dato conservado.",
  n_sin_match, 100 * n_sin_match / nrow(df_cat)
))
if (n_sin_match > 0) {
  sin_match_rbds <- df_cat |>
    dplyr::filter(is.na(cod_com_rbd)) |>
    dplyr::distinct(rbd, nivel, anio)
  message(sprintf(
    "      %d RBDs distintos sin match. Muestra:",
    dplyr::n_distinct(sin_match_rbds$rbd)
  ))
  print(utils::head(sin_match_rbds, 10))
}

# 6.5 — NAs en columnas criticas del dato (no del territorio).
n_cat_na <- sum(is.na(df_cat$categoria))
n_rbd_na <- sum(is.na(df_cat$rbd))
message(sprintf("    NAs criticos: categoria %d, rbd %d.", n_cat_na, n_rbd_na))

# 6.6 — Anios de cobertura parcial: todo RBD pertenece a un SLEP declarado en
# COBERTURA_PARCIAL. Un RBD de otro territorio detiene el paso (D-S33-9).
for (anio_p in names(COBERTURA_PARCIAL)) {
  rbd_anio <- unique(df_cat$rbd[df_cat$anio == as.integer(anio_p)])
  rbd_cubiertos <- mapa_slep$rbd[mapa_slep$cod_slep %in% COBERTURA_PARCIAL[[anio_p]]]
  fuera <- setdiff(rbd_anio, rbd_cubiertos)
  if (length(fuera) > 0) {
    stop(sprintf(
      "Anio %s (cobertura parcial): %d RBD fuera de los SLEP declarados (%s). Muestra: %s",
      anio_p, length(fuera), paste(COBERTURA_PARCIAL[[anio_p]], collapse = ", "),
      paste(utils::head(fuera, 5), collapse = ", ")
    ))
  }
  message(sprintf(
    "    OK: anio %s con cobertura parcial: %d RBD, todos en los SLEP declarados (%s).",
    anio_p, length(rbd_anio), paste(COBERTURA_PARCIAL[[anio_p]], collapse = ", ")
  ))
}


# ============================================================================
# Bloque 7 — Escritura del parquet
# ============================================================================

message("[5] Escribiendo categoria_rbd.parquet...")

ruta_salida <- here::here("40_salidas", "intermedios", "categoria_rbd.parquet")
arrow::write_parquet(df_cat, ruta_salida)

message(sprintf(
  "    OK: %d filas escritas en %s.",
  nrow(df_cat),
  fs::path_rel(ruta_salida, here::here())
))


# ============================================================================
# Bloque 8 — Resumen final
# ============================================================================

message("")
message("=== Resumen: EE por (nivel x anio) ===")
resumen <- df_cat |>
  dplyr::count(nivel, anio, name = "n_ee") |>
  dplyr::arrange(nivel, anio)
print(resumen, n = Inf)

message("")
message("=== Distribucion de categoria (global) ===")
dist_cat <- df_cat |>
  dplyr::count(categoria, name = "n") |>
  dplyr::arrange(dplyr::desc(n))
print(dist_cat, n = Inf)

message("")
message(sprintf(
  "31_leer_normalizar.R: OK. Total %d filas en categoria_rbd.parquet (10 columnas).",
  nrow(df_cat)
))

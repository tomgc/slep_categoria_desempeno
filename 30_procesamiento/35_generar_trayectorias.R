# 35_generar_trayectorias.R
# ----------------------------------------------------------------------------
# Construye la vista de trayectorias de los Servicios Locales: una barra por
# Servicio Local que reparte sus establecimientos categorizados entre
# Insuficiente y Medio-Bajo (a la izquierda) y Medio y Alto (a la derecha), y
# se desliza al recorrer los años (decisión del titular, sesión 35).
#
# Insumos (40_salidas/intermedios/):
#   - categoria_rbd.parquet          (categoría por establecimiento×nivel×anio)
#   - sleps_chile.parquet            (catálogo de SLEP × RBD, con año de traspaso)
#   - establecimientos_chile.parquet (dependencia vigente, para el referente)
#   - comunas_chile.parquet          (región de cada comuna, con su nombre)
#   y 30_procesamiento/35_trayectorias_template.html.
#
# Salidas:
#   - 40_salidas/trayectorias.html  (producto canónico; enlace a motor_categoria.html)
#   - docs/trayectorias.html        (publicación en GitHub Pages; enlace a index.html)
#   Las dos difieren solo en el enlace de vuelta al motor.
#
# Reglas:
#   - Conteo de establecimientos, sin ponderar por matrícula (invariante).
#   - Denominador: los establecimientos con una de las cuatro categorías;
#     los sin categoría (s/i) quedan fuera, como en el motor.
#   - Referente municipal: establecimientos con dependencia municipal en el
#     directorio vigente (cod_depe2 "1") que no están en el catálogo de SLEP,
#     incluidas las comunas que postergaron su traspaso (paso 30).
#   - Cobertura parcial (D-S33-9): los años de COBERTURA_PARCIAL quedan solo
#     para los SLEP declarados (el referente no los tiene), como en el paso 32;
#     la vista avisa que el resto llega con la base nacional. Con la lista
#     vacía no hay aviso.
#   - Años por nivel: la vista ofrece en cada nivel solo los años con
#     categoría (Educación Media empieza en 2017).
#   - Grupo inicial: los SLEP de la región del Servicio Local propio
#     (COD_SLEP_PROPIO); después, uno por cohorte de traspaso.
#
# Uso:
#   source(here::here("30_procesamiento", "35_generar_trayectorias.R"))
# ----------------------------------------------------------------------------

library(here)
source(here::here("10_utils", "10_configuracion.R"))  # guarda de locale UTF-8 (POLITICA 5.2bis)

# Servicio Local propio: fija el grupo inicial (su región).
COD_SLEP_PROPIO <- "503"
CAT4 <- c("INSUFICIENTE", "MEDIO-BAJO", "MEDIO", "ALTO")

message("[35] Generando la vista de trayectorias...")

ruta_int <- function(f) here::here("40_salidas", "intermedios", f)
rbd_cat <- arrow::read_parquet(ruta_int("categoria_rbd.parquet")) |>
  dplyr::transmute(rbd = as.character(rbd), nivel, anio = as.integer(anio), categoria)
sleps <- arrow::read_parquet(ruta_int("sleps_chile.parquet")) |>
  dplyr::distinct(cod_slep = as.character(cod_slep), nombre_slep,
                  anio_traspaso = as.integer(anio_traspaso),
                  cod_com_rbd = as.character(cod_com_rbd), rbd = as.character(rbd))
estab <- arrow::read_parquet(ruta_int("establecimientos_chile.parquet")) |>
  dplyr::transmute(rbd = as.character(rbd), cod_depe2 = as.character(cod_depe2))
comunas <- arrow::read_parquet(ruta_int("comunas_chile.parquet")) |>
  dplyr::distinct(cod_com_rbd = as.character(cod_com_rbd),
                  cod_reg_rbd = as.character(cod_reg_rbd), nom_reg_rbd)

stopifnot(
  "categoria_rbd trae una categoria desconocida" =
    all(rbd_cat$categoria %in% c(CAT4, "s/i")),
  "el SLEP propio no esta en el catalogo" = COD_SLEP_PROPIO %in% sleps$cod_slep
)

# Distribución por grupo, nivel y año (solo las cuatro categorías).
distribuir <- function(df, por) {
  d <- df |>
    dplyr::filter(categoria %in% CAT4) |>
    dplyr::count(dplyr::across(dplyr::all_of(c(por, "nivel", "anio"))), categoria) |>
    tidyr::pivot_wider(names_from = categoria, values_from = n, values_fill = 0L)
  for (k in CAT4) if (!k %in% names(d)) d[[k]] <- 0L
  d |>
    dplyr::mutate(dplyr::across(dplyr::all_of(CAT4), as.integer),
                  n = ALTO + MEDIO + `MEDIO-BAJO` + INSUFICIENTE) |>
    dplyr::arrange(dplyr::across(dplyr::all_of(c(por, "nivel", "anio"))))
}

d_slep <- distribuir(dplyr::inner_join(rbd_cat, dplyr::distinct(sleps, cod_slep, rbd),
                                       by = "rbd", relationship = "many-to-many"),
                     "cod_slep")

# Región de cada SLEP: la de la mayoría de sus comunas (un SLEP no cruza regiones).
reg_slep <- sleps |>
  dplyr::distinct(cod_slep, cod_com_rbd) |>
  dplyr::inner_join(comunas, by = "cod_com_rbd") |>
  dplyr::count(cod_slep, cod_reg_rbd, nom_reg_rbd) |>
  dplyr::slice_max(n, n = 1, by = cod_slep, with_ties = FALSE)
cat_slep <- sleps |>
  dplyr::distinct(cod_slep, nombre_slep, anio_traspaso) |>
  dplyr::left_join(dplyr::select(reg_slep, cod_slep, cod_reg_rbd, nom_reg_rbd), by = "cod_slep") |>
  dplyr::arrange(anio_traspaso, nombre_slep)
stopifnot(
  "un SLEP aparece con mas de un nombre o traspaso" = !anyDuplicated(cat_slep$cod_slep),
  "un SLEP quedo sin region" = !anyNA(cat_slep$cod_reg_rbd)
)

muni <- estab |> dplyr::filter(cod_depe2 == "1", !rbd %in% sleps$rbd)
d_ref <- distribuir(dplyr::mutate(dplyr::inner_join(rbd_cat, muni, by = "rbd"), g = "ref"), "g")

# Cobertura parcial (D-S33-9), como el paso 32: un anio parcial solo queda para
# los SLEP declarados; el referente no lo tiene hasta la base nacional.
anios_parciales <- as.integer(names(COBERTURA_PARCIAL))
declarado <- function(cod, anio) {
  vapply(seq_along(cod), function(i) {
    !anio[i] %in% anios_parciales ||
      cod[i] %in% as.character(COBERTURA_PARCIAL[[as.character(anio[i])]])
  }, logical(1))
}
d_slep <- d_slep[declarado(d_slep$cod_slep, d_slep$anio), ]
d_ref <- d_ref[!d_ref$anio %in% anios_parciales, ]

fila <- function(d) list(nivel = I(d$nivel), anio = I(d$anio), n = I(d$n), alto = I(d$ALTO),
                         medio = I(d$MEDIO), mb = I(d$`MEDIO-BAJO`), insuf = I(d$INSUFICIENTE))
propio <- cat_slep[cat_slep$cod_slep == COD_SLEP_PROPIO, ]
cobertura <- lapply(names(COBERTURA_PARCIAL), function(a) {
  cods <- as.character(COBERTURA_PARCIAL[[a]])
  list(anio = as.integer(a), sleps = I(cods),
       nombres = I(cat_slep$nombre_slep[match(cods, cat_slep$cod_slep)]))
})
anios_de <- function(nv) I(sort(unique(c(d_slep$anio[d_slep$nivel == nv], d_ref$anio[d_ref$nivel == nv]))))
DATA <- list(
  anios = I(sort(unique(c(d_slep$anio, d_ref$anio)))),
  anios_nivel = list(basica = anios_de("basica"), media = anios_de("media")),
  region_inicial = list(cod = propio$cod_reg_rbd, nom = propio$nom_reg_rbd),
  cobertura = cobertura,
  sleps = lapply(seq_len(nrow(cat_slep)), function(i) {
    cs <- cat_slep[i, ]
    c(list(cod = cs$cod_slep, nom = cs$nombre_slep, traspaso = cs$anio_traspaso,
           region = cs$cod_reg_rbd),
      fila(d_slep[d_slep$cod_slep == cs$cod_slep, ]))
  }),
  referente = fila(d_ref)
)
json <- jsonlite::toJSON(DATA, auto_unbox = TRUE, na = "null")

plantilla_path <- here::here("30_procesamiento", "35_trayectorias_template.html")
plantilla <- paste(readLines(plantilla_path, encoding = "UTF-8", warn = FALSE), collapse = "\n")
for (ph in c("__DATA__", "__ENLACE_MOTOR__")) {
  if (!grepl(ph, plantilla, fixed = TRUE)) stop("La plantilla no contiene el placeholder ", ph, ".")
}
html <- sub("__DATA__", json, plantilla, fixed = TRUE)

escribir <- function(ruta, enlace) {
  dir.create(dirname(ruta), recursive = TRUE, showWarnings = FALSE)
  con <- file(ruta, open = "wb")
  writeBin(charToRaw(enc2utf8(gsub("__ENLACE_MOTOR__", enlace, html, fixed = TRUE))), con)
  close(con)
  message(sprintf("    OK: %s (%.0f KB)", fs::path_rel(ruta, here::here()), file.info(ruta)$size / 1024))
}
escribir(here::here("40_salidas", "trayectorias.html"), "motor_categoria.html")
escribir(here::here("docs", "trayectorias.html"), "index.html")

message(sprintf(
  "35_generar_trayectorias.R: OK. SLEP %d (filas %d), referente %d filas, anios %s, region inicial %s (%d SLEP)",
  nrow(cat_slep), nrow(d_slep), nrow(d_ref), paste(DATA$anios, collapse = " "), propio$cod_reg_rbd,
  sum(cat_slep$cod_reg_rbd == propio$cod_reg_rbd)
))

# 30_construir_auxiliares.R
# ----------------------------------------------------------------------------
# Construye los parquets auxiliares (catalogos territoriales) del proyecto
# slep_categoria_desempeno a partir del directorio oficial de establecimientos
# y el listado SLEP. Salidas en 40_salidas/intermedios/:
#
#   1. comunas_chile.parquet
#        Desde directorio_oficial_ee_publico.csv (establecimientos operativos con
#        matricula). Catalogo comuna -> region.
#
#   2. sleps_chile.parquet
#        Desde 20261126_directorio_slep_total_comuna.xlsx + directorio oficial.
#        Una fila por SLEP x RBD. Incluye rama prospectiva (traspaso hasta
#        ANIO_EN_CURSO), sin las comunas que postergaron su traspaso
#        (20261229_postergaciones_traspaso_slep.csv).
#
#   3. establecimientos_chile.parquet
#        Desde directorio_oficial_ee_publico.csv. Catalogo completo RBD -> comuna,
#        region y dependencia agrupada. Es la fuente del cruce territorial
#        de 31_leer_normalizar.R y del popup "ver establecimientos" del motor.
#
# Nombres canonicos (bloque 1b): las comunas toman nom_comuna_formato y las
# regiones nombre_region de
# 20261126_directorio_slep_total_comuna.xlsx, y los establecimientos del SLEP
# Costa Central, el nombre de caracterizacion_establecimientos.xlsx; el resto
# del pais, NOM_RBD del directorio oficial. Los dos pasan por la funcion comun
# de nombres (10_utils/10_nombres_canonico.R), que los deja bien escritos.
#
# A diferencia del proyecto madre (slep_simce_adecuado), este pipeline NO
# construye slep_cc_establecimientos.parquet (caracterizacion + flag SIMCE):
# este proyecto no segmenta por SIMCE ni usa IVE. Ese bloque se omite.
#
# Uso:
#   source(here::here("30_procesamiento", "30_construir_auxiliares.R"))
#
# Convencion: paquetes prefijados (readxl::, readr::, dplyr::, arrow::).
# Solo library(here) por uso intensivo de rutas.
# ----------------------------------------------------------------------------

library(here)
source(here::here("10_utils", "10_configuracion.R"))  # guarda de locale UTF-8 (POLITICA 5.2bis)

# ----------------------------------------------------------------------------
# Constantes de configuracion
# ----------------------------------------------------------------------------
# El directorio oficial es snapshot con corte al 30 de abril del anio vigente.
# Los SLEP con anio de traspaso (D-C1) <= ANIO_DATOS_VIGENTE figuran con COD_DEPE == 6
# (Servicio Local) en el directorio. Los SLEP con traspaso posterior al
# directorio y hasta el anio en curso (ANIO_EN_CURSO) aun
# aparecen como municipales (COD_DEPE 1/2): se incluyen via la rama prospectiva
# del bloque 3.2 y el motor muestra su anio de traspaso.
#
# Nota: ANIO_DATOS_VIGENTE refiere al anio del DIRECTORIO (2025), no al ultimo
# anio con datos de categoria de desempeno. La logica de traspaso SLEP depende
# del estado actual del directorio, no del anio del dato.
ANIO_DATOS_VIGENTE <- 2025L

# Mes de corte del directorio (30 de abril). Una comuna que traspasa despues de
# ese mes en el mismo anio del directorio puede figurar todavia como municipal:
# el bloque 3.2 acepta para ella COD_DEPE 1, 2 o 6 (decision
# 20261229_decision_postergaciones_traspaso.md).
MES_CORTE_DIRECTORIO <- 4L

# Anio en curso: hasta ese anio, incluido, llega la rama prospectiva (decision
# 20261230_decision_anio_en_curso_2027.md, comun a los tres productos). Un
# traspaso posterior no se muestra, porque todavia puede postergarse por decreto.
# Es constante, no la fecha del sistema, para que el pipeline sea reproducible; se
# actualiza cada enero, y el aviso de abajo lo recuerda cuando el anio del sistema
# es otro. En 2027 desde el 2026-12-30: ese dia y el siguiente avisa, y es lo previsto.
ANIO_EN_CURSO <- 2027L

stopifnot(
  "ANIO_EN_CURSO anterior al anio del directorio" =
    ANIO_EN_CURSO >= ANIO_DATOS_VIGENTE
)
if (as.integer(format(Sys.Date(), "%Y")) != ANIO_EN_CURSO) {
  warning(sprintf(
    "ANIO_EN_CURSO es %d y el anio del sistema es %s: actualizar la constante.",
    ANIO_EN_CURSO, format(Sys.Date(), "%Y")
  ), call. = FALSE)
}


# ============================================================================
# Bloque 1 — Carga del directorio oficial (CSV grande)
# ============================================================================

message("[1] Leyendo directorio_oficial_ee_publico.csv...")

# Version publica del directorio (sin MRUN ni RUT_SOSTENEDOR); el crudo esta en
# .gitignore y se depura con 20_insumos/auxiliares/31_depurar_directorio_oficial.R.
ruta_directorio <- here::here(
  "20_insumos", "auxiliares", "directorio_oficial_ee_publico.csv"
)

# Separador `;`, decimal `,`, encoding UTF-8 (readr maneja BOM auto).
df_dir_raw <- readr::read_delim(
  ruta_directorio,
  delim = ";",
  locale = readr::locale(encoding = "UTF-8", decimal_mark = ","),
  show_col_types = FALSE,
  progress = FALSE
)

# Los nombres del CSV son ASCII puros (sin tildes ni n) — no requieren
# normalizacion de encoding.

# Validacion de columnas requeridas para los parquets aguas abajo.
cols_csv_esperadas <- c(
  "AGNO", "RBD", "NOM_RBD",
  "COD_COM_RBD", "NOM_COM_RBD",
  "COD_REG_RBD", "NOM_REG_RBD_A",
  "COD_DEPE", "COD_DEPE2",
  "MATRICULA", "ESTADO_ESTAB"
)
faltan_csv <- setdiff(cols_csv_esperadas, names(df_dir_raw))
stopifnot(
  "Faltan columnas en directorio_oficial_ee_publico.csv" = length(faltan_csv) == 0
)

message(sprintf(
  "    OK: %d filas leidas. Anio(s) en AGNO: %s.",
  nrow(df_dir_raw),
  paste(sort(unique(df_dir_raw$AGNO)), collapse = ", ")
))


# ============================================================================
# Bloque 1b — Nombres canonicos de comunas y de establecimientos de Costa Central
# ============================================================================
# Fuentes canonicas del proyecto (decision de la sesion 34, 2026-12-10):
#   - Comunas: columna nom_comuna_formato de
#     20261126_directorio_slep_total_comuna.xlsx (una fila por comuna del pais).
#   - Regiones: columna nombre_region del mismo archivo, por num_region
#     (decision de la sesion 35, 2026-12-11).
#   - Establecimientos del SLEP Costa Central: columna "Nombre del
#     establecimiento" de caracterizacion_establecimientos.xlsx (hoja "Datos
#     oficiales SLEP CC").
#   - Resto del pais: NOM_RBD del directorio oficial.
# El nombre de todo establecimiento pasa por normalizar_nombre_establecimiento(),
# la funcion que nacio en slep_ficha_establecimiento y que el kit mantiene igual
# para todos los proyectos: sin mayusculas sostenidas, con tildes y con las
# siglas intactas (decision del titular, 2026-12-30). 10_nombres_canonico.R y
# 10_reglas_nombres.yml son copias identicas de las del kit: no se editan aqui.

message("[1b] Leyendo nombres canonicos...")

df_dir_slep_canon <- readxl::read_excel(
  here::here("20_insumos", "auxiliares", "20261126_directorio_slep_total_comuna.xlsx"),
  sheet = "Sheet 1",
  col_types = "text"
)
df_nom_comunas <- df_dir_slep_canon |>
  dplyr::transmute(
    cod_com_rbd = as.character(.data$cod_com_rbd),
    nom_canon   = .data$nom_comuna_formato
  ) |>
  dplyr::distinct()
stopifnot(
  "Una comuna con mas de un nombre canonico" =
    !anyDuplicated(df_nom_comunas$cod_com_rbd),
  "Comuna sin nombre canonico en el directorio de SLEP" =
    !anyNA(df_nom_comunas$nom_canon)
)
nom_com_canon <- stats::setNames(df_nom_comunas$nom_canon, df_nom_comunas$cod_com_rbd)

# Regiones: nombre_region del mismo archivo, por num_region (decision de la
# sesion 35, 2026-12-11; antes, una tabla fija sin tildes).
df_nom_regiones <- df_dir_slep_canon |>
  dplyr::transmute(
    cod_reg_rbd = as.character(as.integer(.data$num_region)),
    nom_canon   = .data$nombre_region
  ) |>
  dplyr::distinct()
stopifnot(
  "Una region con mas de un nombre canonico" =
    !anyDuplicated(df_nom_regiones$cod_reg_rbd),
  "Region sin codigo o sin nombre canonico en el directorio de SLEP" =
    !anyNA(df_nom_regiones$cod_reg_rbd) && !anyNA(df_nom_regiones$nom_canon)
)
nom_reg_canon <- stats::setNames(df_nom_regiones$nom_canon, df_nom_regiones$cod_reg_rbd)

df_nom_cc <- readxl::read_excel(
  here::here("20_insumos", "auxiliares", "caracterizacion_establecimientos.xlsx"),
  sheet = "Datos oficiales SLEP CC",
  col_types = "text"
)
stopifnot(
  "Faltan columnas en caracterizacion_establecimientos.xlsx" =
    all(c("RBD", "Nombre del establecimiento") %in% names(df_nom_cc))
)
df_nom_cc <- df_nom_cc |>
  dplyr::transmute(
    rbd       = as.character(.data$RBD),
    nom_canon = .data[["Nombre del establecimiento"]]
  )
stopifnot(
  "RBD repetido en caracterizacion_establecimientos.xlsx" =
    !anyDuplicated(df_nom_cc$rbd),
  "Establecimiento sin nombre en caracterizacion_establecimientos.xlsx" =
    !anyNA(df_nom_cc$nom_canon)
)
nom_rbd_canon <- stats::setNames(df_nom_cc$nom_canon, df_nom_cc$rbd)

# Comuna y region: siempre el nombre canonico (la cobertura se valida en el
# bloque 2).
nombre_comuna <- function(cod) unname(nom_com_canon[as.character(cod)])
nombre_region <- function(cod) unname(nom_reg_canon[as.character(cod)])
# Establecimiento: el canonico si el RBD esta en la caracterizacion; si no, el
# nombre del directorio oficial. Se escribe una sola vez, con la comuna propia
# (una regla decide con ella si el articulo de una comuna va en mayuscula).
source(here::here("10_utils", "10_nombres_canonico.R"))
df_nom_rbd <- df_dir_raw |>
  dplyr::transmute(
    rbd    = as.character(RBD),
    fuente = dplyr::coalesce(unname(nom_rbd_canon[as.character(RBD)]), NOM_RBD),
    comuna = nombre_comuna(COD_COM_RBD)
  )
stopifnot(
  "RBD repetido en el directorio oficial" = !anyDuplicated(df_nom_rbd$rbd),
  "Establecimiento sin nombre en el directorio oficial" = !anyNA(df_nom_rbd$fuente)
)
nombres_escritos <- normalizar_nombre_establecimiento(
  df_nom_rbd$fuente,
  reglas = leer_reglas_nombres(here::here("10_utils", "10_reglas_nombres.yml")),
  comuna_propia = df_nom_rbd$comuna
)
stopifnot(
  "Establecimiento que queda sin nombre al escribirlo" =
    !anyNA(nombres_escritos$nombre) && all(nzchar(nombres_escritos$nombre))
)
nom_rbd_escrito <- stats::setNames(nombres_escritos$nombre, df_nom_rbd$rbd)
nombre_establecimiento <- function(rbd) unname(nom_rbd_escrito[as.character(rbd)])

message(sprintf(
  "    OK: %d comunas, %d regiones y %d establecimientos de Costa Central con nombre canonico; %d nombres escritos, %d por revisar.",
  length(nom_com_canon), length(nom_reg_canon), length(nom_rbd_canon),
  length(nom_rbd_escrito), sum(nombres_escritos$nombre_revisar)
))


# ============================================================================
# Bloque 2 — comunas_chile.parquet
# ============================================================================

message("[2] Construyendo comunas_chile.parquet...")

# El nombre de region viene de nombre_region del directorio de SLEP (bloque 1b).
df_comunas <- df_dir_raw |>
  dplyr::filter(.data$ESTADO_ESTAB == 1, .data$MATRICULA == 1) |>
  dplyr::transmute(
    cod_com_rbd = as.character(COD_COM_RBD),
    nom_com_rbd = nombre_comuna(COD_COM_RBD),
    cod_reg_rbd = as.character(COD_REG_RBD),
    nom_reg_rbd = nombre_region(COD_REG_RBD)
  ) |>
  dplyr::distinct()

stopifnot(
  "Comuna del directorio oficial sin nombre canonico" = !anyNA(df_comunas$nom_com_rbd),
  "Region del directorio oficial sin nombre canonico" = !anyNA(df_comunas$nom_reg_rbd),
  "Una comuna con mas de una fila en comunas_chile" = !anyDuplicated(df_comunas$cod_com_rbd)
)

ruta_comunas <- here::here(
  "40_salidas", "intermedios", "comunas_chile.parquet"
)
arrow::write_parquet(df_comunas, ruta_comunas)

message(sprintf(
  "    OK: %d comunas unicas.",
  nrow(df_comunas)
))


# ============================================================================
# Bloque 3 — sleps_chile.parquet
# ============================================================================
# Fuente: 20261126_directorio_slep_total_comuna.xlsx (hoja "Sheet 1", columnas
# en minusculas), provisto por el titular el 2026-12-09 (sesion 33); reemplaza a
# 202602_Listado_SLEP_2026_vf.xlsx. Una fila por SLEP x comuna, con COD_COM_RBD disponible. Se
# joinea con el directorio oficial para obtener los RBDs de cada SLEP. El anio
# de traspaso de cada comuna es el anio de agno_mes_traspaso_educ, que registra
# las postergaciones (regla de cartera D-C1, igual en slep_simce_adecuado y
# slep_idps); agno_traspaso_educ no se usa.
#
# Las postergaciones posteriores a la planilla van en un archivo aparte, que no
# la modifica: 20261229_postergaciones_traspaso_slep.csv, una fila por comuna,
# con el anio y mes que traia la planilla, el corregido (2035-1, el plazo maximo
# de la ley, como anota la propia planilla a las postergadas), la norma y la fuente
# (decision 20261229_decision_postergaciones_traspaso.md). Una comuna de ese
# archivo no se asocia a ningun SLEP mientras su fila exista, aunque su anio
# corregido caiga en la ventana. Si la planilla deja de traer el anio anotado,
# el paso se detiene: la fila sobra y hay que retirarla.
#
# Esquema del parquet resultante (7 columnas):
#   cod_slep      character   codigo numerico del SLEP (ej. "503")
#   nombre_slep   character   nombre formateado (ej. "Costa Central")
#   anio_traspaso integer     anio en que el SLEP tomo cargo de la educacion
#   cod_com_rbd   character   codigo de comuna
#   nom_com_rbd   character   nombre de la comuna
#   rbd           character   RBD del establecimiento
#   nom_rbd       character   nombre del establecimiento
#
# Solo RBDs con COD_DEPE == 6 en directorio (ya traspasados) o COD_DEPE 1/2
# en comunas con traspaso prospectivo. El join con los datos de categoria por
# RBD garantiza cobertura historica: los mismos establecimientos existian con
# COD_DEPE 1/2 antes del traspaso.

message("[3] Construyendo sleps_chile.parquet...")

# ---- 3.1 Leer el directorio de SLEP por comuna ----
ruta_sleps <- here::here(
  "20_insumos", "auxiliares", "20261126_directorio_slep_total_comuna.xlsx"
)

df_sleps_raw <- readxl::read_excel(
  ruta_sleps,
  sheet = "Sheet 1",
  col_types = "text"
)

cols_slep_req <- c(
  "cod_slep", "nombre_slep_formato", "agno_mes_traspaso_educ", "cod_com_rbd"
)
faltan_slep <- setdiff(cols_slep_req, names(df_sleps_raw))
stopifnot(
  "Faltan columnas en 20261126_directorio_slep_total_comuna.xlsx" =
    length(faltan_slep) == 0
)

df_slep_comunas <- df_sleps_raw |>
  dplyr::transmute(
    cod_slep      = as.character(.data$cod_slep),
    nombre_slep   = .data$nombre_slep_formato,
    anio_traspaso = suppressWarnings(as.integer(sub("-.*$", "", .data$agno_mes_traspaso_educ))),
    mes_traspaso  = suppressWarnings(as.integer(sub("^[^-]*-", "", .data$agno_mes_traspaso_educ))),
    agno_mes      = .data$agno_mes_traspaso_educ,
    cod_com_rbd   = as.character(.data$cod_com_rbd)
  ) |>
  dplyr::distinct()
stopifnot(
  "Anio de traspaso no numerico en el directorio de SLEP (D-C1)" = !anyNA(df_slep_comunas$anio_traspaso),
  "Mes de traspaso fuera de 1 a 12 en el directorio de SLEP" = all(df_slep_comunas$mes_traspaso %in% 1:12)
)

message(sprintf(
  "    Directorio de SLEP leido: %d SLEPs, %d combinaciones SLEP x comuna.",
  dplyr::n_distinct(df_slep_comunas$cod_slep),
  nrow(df_slep_comunas)
))

# ---- 3.1bis Comunas que postergaron su traspaso despues de la planilla ----
ruta_posterg <- here::here(
  "20_insumos", "auxiliares", "20261229_postergaciones_traspaso_slep.csv"
)
df_posterg <- readr::read_delim(
  ruta_posterg, delim = ";", col_types = readr::cols(.default = "c"),
  locale = readr::locale(encoding = "UTF-8"), progress = FALSE
)
cols_posterg <- c("cod_com_rbd", "nom_comuna", "cod_slep", "agno_mes_planilla",
                  "agno_mes_corregido", "norma", "fuente", "fecha_consulta")
stopifnot(
  "Faltan columnas en 20261229_postergaciones_traspaso_slep.csv" =
    all(cols_posterg %in% names(df_posterg)),
  "Postergaciones: celda vacia en una columna obligatoria" =
    !anyNA(df_posterg[, cols_posterg]),
  "Postergaciones: comuna repetida" = !anyDuplicated(df_posterg$cod_com_rbd),
  "Postergaciones: agno_mes_corregido no tiene la forma anio-mes de la planilla" =
    all(grepl("^[0-9]{4}-[0-9]{1,2}$", df_posterg$agno_mes_corregido))
)
cotejo_posterg <- dplyr::left_join(
  df_posterg,
  dplyr::select(df_slep_comunas, cod_com_rbd, cod_slep_planilla = cod_slep, agno_mes),
  by = "cod_com_rbd"
)
stopifnot(
  "Postergaciones: comuna que no esta en el directorio de SLEP, o con otro cod_slep" =
    !anyNA(cotejo_posterg$cod_slep_planilla) &&
      all(cotejo_posterg$cod_slep == cotejo_posterg$cod_slep_planilla)
)
vencidas <- cotejo_posterg[cotejo_posterg$agno_mes != cotejo_posterg$agno_mes_planilla, ]
if (nrow(vencidas) > 0) {
  stop(sprintf(
    "Postergaciones: el directorio de SLEP ya no trae el anio anotado para %s. Su fila sobra en 20261229_postergaciones_traspaso_slep.csv: revisala y retirala.",
    paste(sprintf("%s (anotado %s, hoy %s)", vencidas$nom_comuna,
                  vencidas$agno_mes_planilla, vencidas$agno_mes), collapse = "; ")
  ), call. = FALSE)
}
df_slep_comunas <- dplyr::filter(df_slep_comunas, !.data$cod_com_rbd %in% df_posterg$cod_com_rbd)
message(sprintf(
  "    Postergaciones: %d comunas fuera del catalogo de SLEP (%s).",
  nrow(df_posterg), paste(df_posterg$nom_comuna, collapse = ", ")
))

# ---- 3.2 Join con directorio para obtener RBDs ----
# Dos ramas segun el anio de traspaso de cada SLEP:
#
# (a) SLEP ya traspasados (anio_traspaso <= ANIO_DATOS_VIGENTE): sus
#     establecimientos figuran con COD_DEPE == 6 en el directorio. Los que
#     traspasan ese mismo anio despues de MES_CORTE_DIRECTORIO entran con la
#     dependencia que el directorio les de (6, 1 o 2): en el de 2025, los de
#     julio de 2025 ya figuran con 6, y otro directorio puede no traerlos asi.
#
# (b) SLEP con traspaso prospectivo (ANIO_DATOS_VIGENTE < anio_traspaso <=
#     ANIO_EN_CURSO): en el directorio aun aparecen como municipales
#     (COD_DEPE 1 = Corp. Municipal, 2 = DAEM). Se incluyen los que ya
#     administran y los que asumen durante el anio en curso, para que cada SLEP pueda
#     hacer diagnostico sobre los establecimientos que administra o recibira.
#     Un SLEP con comunas de traspasos distintos entra solo con las comunas
#     que caen en la ventana.
#
# SLEP con anio_traspaso > ANIO_EN_CURSO NO se incluyen.

comunas_traspasadas <- df_slep_comunas |>
  dplyr::filter(.data$anio_traspaso <= ANIO_DATOS_VIGENTE) |>
  dplyr::pull(cod_com_rbd) |>
  unique()

comunas_tras_corte <- df_slep_comunas |>
  dplyr::filter(
    .data$anio_traspaso == ANIO_DATOS_VIGENTE,
    .data$mes_traspaso > MES_CORTE_DIRECTORIO
  ) |>
  dplyr::pull(cod_com_rbd) |>
  unique()

comunas_prospectivas <- df_slep_comunas |>
  dplyr::filter(
    .data$anio_traspaso > ANIO_DATOS_VIGENTE,
    .data$anio_traspaso <= ANIO_EN_CURSO
  ) |>
  dplyr::pull(cod_com_rbd) |>
  unique()

# RBDs publicos: depe 6 en comunas ya traspasadas, o depe 1/2 (municipal) en
# comunas con traspaso prospectivo o posterior al corte del directorio. Un
# mismo RBD se asigna por su comuna.
df_dir_slep <- df_dir_raw |>
  dplyr::filter(
    .data$ESTADO_ESTAB == 1,
    .data$MATRICULA == 1
  ) |>
  dplyr::mutate(cod_com_rbd = as.character(COD_COM_RBD)) |>
  dplyr::filter(
    (.data$COD_DEPE == 6 & .data$cod_com_rbd %in% comunas_traspasadas) |
      (.data$COD_DEPE %in% c(1, 2) &
         .data$cod_com_rbd %in% c(comunas_prospectivas, comunas_tras_corte))
  ) |>
  dplyr::transmute(
    cod_com_rbd = cod_com_rbd,
    rbd         = as.character(RBD),
    nom_rbd     = nombre_establecimiento(RBD)
  )

# Expandir SLEP x comuna a SLEP x RBD mediante inner_join. El inner_join
# descarta automaticamente los SLEP con traspaso demasiado futuro, porque sus
# comunas no tienen RBDs en df_dir_slep.
df_sleps <- dplyr::inner_join(
  df_slep_comunas,
  df_dir_slep,
  by = "cod_com_rbd"
) |>
  dplyr::left_join(
    dplyr::select(df_comunas, cod_com_rbd, nom_com_rbd),
    by = "cod_com_rbd"
  ) |>
  dplyr::select(
    cod_slep, nombre_slep, anio_traspaso,
    cod_com_rbd, nom_com_rbd,
    rbd, nom_rbd
  ) |>
  dplyr::arrange(cod_slep, cod_com_rbd, rbd)

if (nrow(df_sleps) == 0) {
  stop("Join SLEP x directorio devolvio 0 filas. Verificar cod_com_rbd.")
}

n_prospectivos <- dplyr::n_distinct(
  df_sleps$cod_slep[df_sleps$anio_traspaso > ANIO_DATOS_VIGENTE]
)

message(sprintf(
  "    OK: %d SLEPs - %d comunas - %d establecimientos.",
  dplyr::n_distinct(df_sleps$cod_slep),
  dplyr::n_distinct(df_sleps$cod_com_rbd),
  dplyr::n_distinct(df_sleps$rbd)
))
message(sprintf(
  "    Incluye %d SLEP(s) con traspaso prospectivo %d a %d (RBDs municipales).",
  n_prospectivos, ANIO_DATOS_VIGENTE + 1L, ANIO_EN_CURSO
))

# Sanity check Costa Central.
cc_check <- df_sleps |>
  dplyr::filter(nombre_slep == "Costa Central") |>
  dplyr::distinct(nom_com_rbd)
message(sprintf(
  "    Costa Central: %d comunas (%s).",
  nrow(cc_check),
  paste(cc_check$nom_com_rbd, collapse = ", ")
))

# ---- 3.3 Escritura ----
ruta_sleps_out <- here::here(
  "40_salidas", "intermedios", "sleps_chile.parquet"
)
arrow::write_parquet(df_sleps, ruta_sleps_out)

message(sprintf(
  "    OK: %d filas escritas en %s.",
  nrow(df_sleps),
  fs::path_rel(ruta_sleps_out, here::here())
))


# ============================================================================
# Bloque 4 — establecimientos_chile.parquet
# ============================================================================
# Catalogo completo de establecimientos con nombre, comuna, region y
# dependencia. Fuente: directorio_oficial_ee_publico.csv (df_dir_raw, ya cargado).
# Incluye todos los establecimientos operativos con matricula, independiente
# de su dependencia. Es la fuente del cruce RBD -> territorio de
# 31_leer_normalizar.R y del popup "ver establecimientos" del motor.
#
# Esquema (6 columnas):
#   rbd           character   RBD del establecimiento
#   nom_rbd       character   nombre del establecimiento
#   cod_com_rbd   character   codigo de comuna
#   nom_com_rbd   character   nombre de la comuna
#   cod_reg_rbd   character   codigo de region
#   cod_depe2     character   dependencia agrupada (1-5)

message("[4] Construyendo establecimientos_chile.parquet...")

df_establecimientos <- df_dir_raw |>
  dplyr::filter(.data$ESTADO_ESTAB == 1, .data$MATRICULA == 1) |>
  dplyr::transmute(
    rbd         = as.character(RBD),
    nom_rbd     = nombre_establecimiento(RBD),
    cod_com_rbd = as.character(COD_COM_RBD),
    nom_com_rbd = nombre_comuna(COD_COM_RBD),
    cod_reg_rbd = as.character(COD_REG_RBD),
    cod_depe2   = as.character(COD_DEPE2)
  ) |>
  dplyr::distinct() |>
  dplyr::arrange(cod_com_rbd, nom_rbd)

# Validacion: RBD debe ser llave unica en el catalogo (snapshot 2025).
rbd_dups <- df_establecimientos |>
  dplyr::count(rbd, name = "n") |>
  dplyr::filter(.data$n > 1)
if (nrow(rbd_dups) > 0) {
  warning(sprintf(
    "%d RBDs duplicados en establecimientos_chile (esperado: 0 en snapshot unico). Muestra:",
    nrow(rbd_dups)
  ))
  print(utils::head(rbd_dups, 10))
} else {
  message("    OK: RBD es llave unica (sin duplicados).")
}

ruta_estab_chile <- here::here(
  "40_salidas", "intermedios", "establecimientos_chile.parquet"
)
arrow::write_parquet(df_establecimientos, ruta_estab_chile)

message(sprintf(
  "    OK: %d establecimientos (%d comunas, %d dependencias distintas).",
  nrow(df_establecimientos),
  dplyr::n_distinct(df_establecimientos$cod_com_rbd),
  dplyr::n_distinct(df_establecimientos$cod_depe2)
))


# ============================================================================
# Resumen final
# ============================================================================

message("")
message("=== Resumen ===")
message(sprintf("  comunas_chile.parquet:          %d filas", nrow(df_comunas)))
message(sprintf("  sleps_chile.parquet:            %d filas", nrow(df_sleps)))
message(sprintf("  establecimientos_chile.parquet: %d filas", nrow(df_establecimientos)))
message("")
message("30_construir_auxiliares.R: OK.")

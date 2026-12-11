# =============================================================================
# test_cobertura_vacia.R - Pasos 32 y 33 con COBERTURA_PARCIAL vacia
# -----------------------------------------------------------------------------
# Prueba la ruta que usara la ingesta de la base nacional 2026 (#22, D-S34-1):
# mover 2026 a ANIO_VIGENTE_NACIONAL y vaciar COBERTURA_PARCIAL. Corre los
# pasos 32 y 33 sobre una copia de los insumos en un temporal, con esos dos
# cambios en una copia de 10_configuracion.R, sin tocar 40_salidas/ ni docs/
# del repositorio. Requiere el pipeline corrido (lee los parquet de
# 40_salidas/intermedios/). Pendiente #24, sesion 35.
# Insumos : 10_utils/, 30_procesamiento/32_agregar_territorial.R,
#           30_procesamiento/33_generar_html.R y 33_motor_template.html,
#           20_insumos/matricula_rbd_ense.parquet y los seis parquet de
#           40_salidas/intermedios/.
# Salidas : ninguna en el repositorio; el temporal se borra al terminar.
# Uso     : Rscript --no-init-file tests/test_cobertura_vacia.R [<carpeta>]
#           (desde la raiz; codigo 0 y "=== COBERTURA VACIA OK" si pasa). Con
#           <carpeta>, toma de ahi los pasos 32 y 33 y la plantilla en vez de
#           30_procesamiento/ (calibracion con una version anterior del paso 32).
# =============================================================================

source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("test_cobertura_vacia")

local({
  raiz_repo <- here::here()
  args <- commandArgs(TRUE)
  dir_pasos <- if (length(args) >= 1) args[1] else file.path(raiz_repo, "30_procesamiento")
  tmp <- tempfile("cobertura_vacia_")
  on.exit(unlink(tmp, recursive = TRUE), add = TRUE)

  # Copia minima del repositorio: utilidades, los dos pasos y sus insumos.
  for (d in c("10_utils", "30_procesamiento", "20_insumos", "40_salidas/intermedios", "docs")) {
    dir.create(file.path(tmp, d), recursive = TRUE, showWarnings = FALSE)
  }
  parquets <- list.files(file.path(raiz_repo, "40_salidas", "intermedios"),
                         pattern = "\\.parquet$", full.names = TRUE)
  stopifnot("Faltan los seis parquet intermedios: corre antes run_all()" =
              length(parquets) == 6L)
  stopifnot(
    file.copy(list.files(file.path(raiz_repo, "10_utils"), full.names = TRUE),
              file.path(tmp, "10_utils")),
    file.copy(file.path(dir_pasos,
                        c("32_agregar_territorial.R", "33_generar_html.R", "33_motor_template.html")),
              file.path(tmp, "30_procesamiento")),
    file.copy(file.path(raiz_repo, "20_insumos", "matricula_rbd_ense.parquet"),
              file.path(tmp, "20_insumos")),
    file.copy(parquets, file.path(tmp, "40_salidas", "intermedios"))
  )
  # La copia de la configuracion termina como quedara con la base nacional
  # (D-S34-1): 2026 como vigente nacional y la lista vacia.
  cat("\nANIO_VIGENTE_NACIONAL <- 2026L\nCOBERTURA_PARCIAL <- list()\n",
      file = file.path(tmp, "10_utils", "10_configuracion.R"), append = TRUE)

  # Corre un paso con here::here() apuntando a la copia.
  raiz <- function(...) file.path(tmp, ...)
  correr <- function(paso) {
    txt <- readLines(file.path(tmp, "30_procesamiento", paso), encoding = "UTF-8", warn = FALSE)
    txt <- gsub("here::here(", "raiz(", txt, fixed = TRUE)
    txt <- sub("^library\\(here\\)$", "", txt)
    # source() de la configuracion y de las alertas, dentro del entorno del
    # paso: la prueba no deja objetos en el entorno global.
    txt <- sub("source\\((raiz\\([^)]*\\))\\)", "source(\\1, local = TRUE)", txt)
    env <- new.env(parent = globalenv())
    env$raiz <- raiz
    suppressMessages(eval(parse(text = txt, encoding = "UTF-8"), envir = env))
    env
  }

  e32 <- tryCatch(correr("32_agregar_territorial.R"), error = function(e) {
    stop("Paso 32 con COBERTURA_PARCIAL vacia: ", conditionMessage(e), call. = FALSE)
  })
  stopifnot("Paso 32: la copia no tomo la lista vacia" = length(get("COBERTURA_PARCIAL", envir = e32)) == 0)
  ter <- arrow::read_parquet(raiz("40_salidas", "intermedios", "categoria_territorial.parquet"))
  # Sin cobertura parcial, cada anio de categoria_rbd tiene su celda nacional.
  anios_rbd <- sort(unique(as.integer(e32$df_cat$anio)))
  anios_nac <- sort(unique(as.integer(ter$anio[ter$tipo_entidad == "nacional"])))
  stopifnot("Paso 32: falta la celda nacional de algun anio" = identical(anios_rbd, anios_nac))

  e33 <- tryCatch(correr("33_generar_html.R"), error = function(e) {
    stop("Paso 33 con COBERTURA_PARCIAL vacia: ", conditionMessage(e), call. = FALSE)
  })
  stopifnot(
    "Paso 33: meta.cobertura_parcial no esta vacia" = length(e33$meta$cobertura_parcial) == 0,
    "Paso 33: no escribio el motor" = file.exists(raiz("docs", "index.html")),
    "Paso 33: el anio vigente nacional no es 2026" = identical(e33$meta$anio_vigente, 2026L),
    # Con 2026 nacional, las alertas cubren todo rbd x nivel con fila en 2026.
    "Paso 33: las alertas no cubren todo 2026" =
      nrow(e33$df_alertas) == nrow(unique(e33$df_rbd[e33$df_rbd$anio == 2026L, c("rbd", "nivel")]))
  )
  cat(sprintf(
    "=== COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en %d anios; alertas %d filas ===\n",
    length(anios_nac), nrow(e33$df_alertas)
  ))
})

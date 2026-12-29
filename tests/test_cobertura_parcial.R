# =============================================================================
# test_cobertura_parcial.R - Pasos 32 y 33 con un anio de cobertura parcial
# -----------------------------------------------------------------------------
# Desde la base nacional 2026 (sesion 37) COBERTURA_PARCIAL esta vacia y el
# pipeline no ejerce la cobertura parcial (D-S33-9), que hara falta si la
# Agencia vuelve a publicar un anio por partes. Esta prueba la ejerce: corre los
# pasos 32 y 33 sobre una copia de los insumos en un temporal, con 2019 como
# vigente nacional y 2026 cubierto solo para Costa Central en una copia de
# 10_configuracion.R, sin tocar 40_salidas/ ni docs/ del repositorio. Requiere
# el pipeline corrido (lee los parquet de 40_salidas/intermedios/). Reemplaza a
# test_cobertura_vacia.R (sesion 35), que probaba la configuracion que hoy es la
# del proyecto.
# Insumos : 10_utils/, 30_procesamiento/32_agregar_territorial.R,
#           30_procesamiento/33_generar_html.R y 33_motor_template.html,
#           20_insumos/matricula_rbd_ense.parquet y los seis parquet de
#           40_salidas/intermedios/.
# Salidas : ninguna en el repositorio; el temporal se borra al terminar.
# Uso     : Rscript --no-init-file tests/test_cobertura_parcial.R [<carpeta>]
#           (desde la raiz; codigo 0 y "=== COBERTURA PARCIAL OK" si pasa). Con
#           <carpeta>, toma de ahi los pasos 32 y 33 y la plantilla en vez de
#           30_procesamiento/ (calibracion con una version anterior del paso 32).
# =============================================================================

source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("test_cobertura_parcial")

local({
  raiz_repo <- here::here()
  args <- commandArgs(TRUE)
  dir_pasos <- if (length(args) >= 1) args[1] else file.path(raiz_repo, "30_procesamiento")
  tmp <- tempfile("cobertura_parcial_")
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
  # La copia de la configuracion termina con un anio parcial: 2019 como vigente
  # nacional y 2026 solo para Costa Central (503).
  cat("\nANIO_VIGENTE_NACIONAL <- 2019L\nCOBERTURA_PARCIAL <- list(\"2026\" = c(\"503\"))\n",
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
    stop("Paso 32 con un anio parcial: ", conditionMessage(e), call. = FALSE)
  })
  stopifnot("Paso 32: la copia no tomo la lista" =
              identical(names(get("COBERTURA_PARCIAL", envir = e32)), "2026"))
  ter <- arrow::read_parquet(raiz("40_salidas", "intermedios", "categoria_territorial.parquet"))
  en_2026 <- unique(ter[ter$anio == 2026L, c("tipo_entidad", "cod_entidad")])
  anios_rbd <- sort(unique(as.integer(e32$df_cat$anio)))
  anios_nac <- sort(unique(as.integer(ter$anio[ter$tipo_entidad == "nacional"])))
  stopifnot(
    "Escenario: los datos no traen 2026" = 2026L %in% anios_rbd,
    "Paso 32: 2026 tiene celdas fuera del SLEP declarado" =
      nrow(en_2026) == 1L && en_2026$tipo_entidad == "slep" && en_2026$cod_entidad == "503",
    "Paso 32: los anios con celda nacional no son los no parciales" =
      identical(anios_nac, setdiff(anios_rbd, 2026L))
  )

  e33 <- tryCatch(correr("33_generar_html.R"), error = function(e) {
    stop("Paso 33 con un anio parcial: ", conditionMessage(e), call. = FALSE)
  })
  rbd_503 <- as.character(e33$df_slep$rbd[as.character(e33$df_slep$cod_slep) == "503"])
  filas_503 <- unique(e33$df_rbd[e33$df_rbd$anio == 2026L &
                                   as.character(e33$df_rbd$rbd) %in% rbd_503, c("rbd", "nivel")])
  stopifnot(
    "Paso 33: meta.cobertura_parcial no declara 2026 para 503" =
      length(e33$meta$cobertura_parcial) == 1L &&
        identical(as.character(unlist(e33$meta$cobertura_parcial[[1]]$cod_slep)), "503"),
    "Paso 33: no escribio el motor" = file.exists(raiz("docs", "index.html")),
    "Paso 33: el anio vigente nacional no es 2019" = identical(e33$meta$anio_vigente, 2019L),
    # Las alertas de un anio parcial cubren solo a los RBD del SLEP declarado.
    "Paso 33: las alertas no son las de Costa Central" =
      nrow(filas_503) > 0L && nrow(e33$df_alertas) == nrow(filas_503)
  )
  cat(sprintf(
    "=== COBERTURA PARCIAL OK: pasos 32 y 33 con 2026 solo en Costa Central; celdas nacionales en %d anios; alertas %d filas ===\n",
    length(anios_nac), nrow(e33$df_alertas)
  ))
})

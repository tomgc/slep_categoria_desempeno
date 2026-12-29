# =============================================================================
# test_auditoria_f3.R - Familia F3 de la auditoria con categorias en 0
# -----------------------------------------------------------------------------
# Prueba la familia F3 de tests/auditar_cifras.R (cierre por establecimiento:
# el conteo nacional por categoria del paso 32 contra los EE distintos del
# crudo) cuando una categoria queda en 0 en el pais: el paso 32 la publica en 0
# y el crudo no la trae. Con la base nacional 2026 ninguna celda esta en 0, asi
# que la prueba planta el caso: quita de su copia a los establecimientos en Alto
# de Educacion Media 2026. Corre el paso 32 y la auditoria sobre una copia en un temporal, sin
# tocar 40_salidas/ ni tests/reportes/ del repositorio. Comprueba que F3 pase
# con esas celdas en 0 y que siga detectando una discrepancia plantada en una
# celda nacional (un EE de mas). Requiere el pipeline corrido. Pendiente #22,
# sesion 36.
# Insumos : 10_utils/, 30_procesamiento/32_agregar_territorial.R,
#           tests/auditar_cifras.R y su helper, y los seis parquet de
#           40_salidas/intermedios/.
# Salidas : ninguna en el repositorio; el temporal se borra al terminar.
# Uso     : Rscript --no-init-file tests/test_auditoria_f3.R [<archivo>]
#           (desde la raiz; codigo 0 y "=== AUDITORIA F3 OK" si pasa). Con
#           <archivo>, usa esa version de auditar_cifras.R en vez de la de
#           tests/ (calibracion con la version anterior).
# =============================================================================

source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("test_auditoria_f3")

local({
  raiz_repo <- here::here()
  args <- commandArgs(TRUE)
  auditoria <- if (length(args) >= 1) args[1] else file.path(raiz_repo, "tests", "auditar_cifras.R")
  tmp <- tempfile("auditoria_f3_")
  on.exit(unlink(tmp, recursive = TRUE), add = TRUE)

  for (d in c("10_utils", "30_procesamiento", "40_salidas/intermedios", "tests")) {
    dir.create(file.path(tmp, d), recursive = TRUE, showWarnings = FALSE)
  }
  parquets <- list.files(file.path(raiz_repo, "40_salidas", "intermedios"),
                         pattern = "\\.parquet$", full.names = TRUE)
  stopifnot("Faltan los seis parquet intermedios: corre antes run_all()" =
              length(parquets) == 6L)
  stopifnot(
    file.copy(list.files(file.path(raiz_repo, "10_utils"), full.names = TRUE),
              file.path(tmp, "10_utils")),
    file.copy(file.path(raiz_repo, "30_procesamiento", "32_agregar_territorial.R"),
              file.path(tmp, "30_procesamiento")),
    file.copy(file.path(raiz_repo, "tests", "auditar_cifras_helpers.R"),
              file.path(tmp, "tests")),
    file.copy(auditoria, file.path(tmp, "tests", "auditar_cifras.R")),
    file.copy(parquets, file.path(tmp, "40_salidas", "intermedios"))
  )
  # Caso plantado: ningun establecimiento en Alto en Educacion Media 2026.
  # Lee el original y escribe la copia: en Windows, un parquet leido queda tomado.
  ruta_cat <- file.path(tmp, "40_salidas", "intermedios", "categoria_rbd.parquet")
  cat_rbd <- as.data.frame(arrow::read_parquet(
    file.path(raiz_repo, "40_salidas", "intermedios", "categoria_rbd.parquet")
  ))
  quitar <- cat_rbd$nivel == "media" & cat_rbd$anio == 2026L & cat_rbd$categoria == "ALTO"
  stopifnot("Escenario: no hay filas en Alto que quitar en Educacion Media 2026" = any(quitar))
  arrow::write_parquet(cat_rbd[!quitar, ], ruta_cat)

  # Corre un script con here::here() apuntando a la copia, en su propio entorno.
  raiz <- function(...) file.path(tmp, ...)
  correr <- function(ruta) {
    txt <- readLines(ruta, encoding = "UTF-8", warn = FALSE)
    txt <- gsub("here::here(", "raiz(", txt, fixed = TRUE)
    txt <- sub("^library\\(here\\)$", "", txt)
    txt <- sub("source\\((raiz\\([^)]*\\))\\)", "source(\\1, local = TRUE)", txt)
    env <- new.env(parent = globalenv())
    env$raiz <- raiz
    suppressMessages(eval(parse(text = txt, encoding = "UTF-8"), envir = env))
    env
  }
  ruta_ter <- raiz("40_salidas", "intermedios", "categoria_territorial.parquet")

  correr(raiz("30_procesamiento", "32_agregar_territorial.R"))
  ter <- arrow::read_parquet(ruta_ter)
  ceros <- ter[ter$tipo_entidad == "nacional" & ter$n_ee == 0 &
                 ter$categoria %in% c("ALTO", "MEDIO", "MEDIO-BAJO", "INSUFICIENTE"), ]
  stopifnot("Escenario: no hay celdas nacionales en 0, la prueba no ejerce el caso" = nrow(ceros) > 0)

  # 1. Con las celdas en 0, F3 debe pasar.
  e <- correr(raiz("tests", "auditar_cifras.R"))
  f3 <- e$resultados$F3
  if (!identical(f3$estado, "OK")) {
    stop(sprintf("F3 con %d celda(s) nacional(es) en 0: %s (%s discrepancias).",
                 nrow(ceros), f3$estado, f3$n_disc), call. = FALSE)
  }

  # 2. Una discrepancia plantada (un EE de mas en una celda nacional con EE)
  #    debe seguir detectandose.
  i <- which(ter$tipo_entidad == "nacional" & ter$n_ee > 0)[1]
  ter$n_ee[i] <- ter$n_ee[i] + 1L
  arrow::write_parquet(ter, ruta_ter)
  e2 <- correr(raiz("tests", "auditar_cifras.R"))
  f3p <- e2$resultados$F3
  if (!identical(f3p$estado, "FALLA") || !identical(as.integer(f3p$n_disc), 1L)) {
    stop(sprintf("F3 con una discrepancia plantada: %s (%s discrepancias), se esperaba FALLA (1).",
                 f3p$estado, f3p$n_disc), call. = FALSE)
  }

  cat(sprintf(
    "=== AUDITORIA F3 OK: %d celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===\n",
    nrow(ceros)
  ))
})

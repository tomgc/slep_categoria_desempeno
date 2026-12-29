# =============================================================================
# test_categoria.R - Normalizacion de las etiquetas de Categoria de Desempeno
# -----------------------------------------------------------------------------
# Prueba normalizar_categoria() de 10_utils/10_categoria.R (#22, sesion 36):
# las etiquetas historicas de las bases de la Agencia, las de la base nacional
# 2026 (con su encabezado fijo), las del portal y las de los archivos de la DEP
# se traducen a la categoria y el motivo esperados, con
# tolerancia de forma (mayusculas, tildes, espacios y guiones), y toda etiqueta
# fuera de la lista cerrada detiene con su conteo. No lee datos del repositorio.
# Insumos : 10_utils/10_categoria.R (o el archivo que se pase como argumento).
# Salidas : ninguna.
# Uso     : Rscript --no-init-file tests/test_categoria.R [<archivo>]
#           (desde la raiz; codigo 0 y "=== CATEGORIA OK" si pasa). Con
#           <archivo>, toma de ahi normalizar_categoria() en vez de
#           10_utils/10_categoria.R (calibracion con la version anterior).
# =============================================================================

source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("test_categoria")

local({
  args <- commandArgs(TRUE)
  fuente <- if (length(args) >= 1) args[1] else here::here("10_utils", "10_categoria.R")
  env <- new.env(parent = globalenv())
  sys.source(fuente, envir = env, keep.source = FALSE)
  normalizar <- get("normalizar_categoria", envir = env)

  # Casos reconocidos: etiqueta de entrada, categoria y motivo esperados.
  casos <- data.frame(
    entrada = c(
      # Bases de la Agencia 2016-2019 y recoleccion 2026 (tal como vienen)
      "ALTO", "MEDIO", "MEDIO-BAJO", "MEDIO-BAJO (NUEVO)", "INSUFICIENTE",
      "SIN CATEGORIA: BAJA MATRICULA", "SIN CATEGORIA: FALTA DE INFORMACI\u{00D3}N",
      # Portal de la Agencia (con y sin espacio final)
      "SIN CATEGOR\u{00CD}A POR TAMA\u{00D1}O", "SIN CATEGOR\u{00CD}A POR TAMA\u{00D1}O ",
      "SIN CATEGOR\u{00CD}A POR DATOS FALTANTES", "MEDIO-BAJO PROVISORIO (NUEVO)", "MEDIO ",
      # Archivos de la DEP (mayusculas y minusculas)
      "Alto", "Medio", "Medio-Bajo", "Medio-Bajo (nuevo)", "Insuficiente",
      "Sin categor\u{00ED}a: baja matr\u{00ED}cula", "Sin categor\u{00ED}a: falta de informaci\u{00F3}n",
      # Tolerancia de forma: espacios, guion tipografico y espacio duro
      "  medio  -  bajo ", "MEDIO\u{2013}BAJO", "SIN\u{00A0}CATEGORIA:  BAJA MATRICULA",
      # Base nacional 2026: las siete etiquetas, con su encabezado fijo
      "CATEGOR\u{00CD}A DE DESEMPE\u{00D1}O ALTO", "CATEGOR\u{00CD}A DE DESEMPE\u{00D1}O MEDIO",
      "CATEGOR\u{00CD}A DE DESEMPE\u{00D1}O MEDIO-BAJO",
      "CATEGOR\u{00CD}A DE DESEMPE\u{00D1}O MEDIO-BAJO PROVISORIO (NUEVO)",
      "CATEGOR\u{00CD}A DE DESEMPE\u{00D1}O INSUFICIENTE",
      "CATEGOR\u{00CD}A DE DESEMPE\u{00D1}O SIN CATEGOR\u{00CD}A POR TAMA\u{00D1}O",
      "CATEGOR\u{00CD}A DE DESEMPE\u{00D1}O SIN CATEGOR\u{00CD}A POR DATOS FALTANTES"
    ),
    categoria = c(
      "ALTO", "MEDIO", "MEDIO-BAJO", "MEDIO-BAJO", "INSUFICIENTE", "s/i", "s/i",
      "s/i", "s/i", "s/i", "MEDIO-BAJO", "MEDIO",
      "ALTO", "MEDIO", "MEDIO-BAJO", "MEDIO-BAJO", "INSUFICIENTE", "s/i", "s/i",
      "MEDIO-BAJO", "MEDIO-BAJO", "s/i",
      "ALTO", "MEDIO", "MEDIO-BAJO", "MEDIO-BAJO", "INSUFICIENTE", "s/i", "s/i"
    ),
    motivo = c(
      NA, NA, NA, NA, NA, "baja_matricula", "falta_informacion",
      "baja_matricula", "baja_matricula", "falta_informacion", NA, NA,
      NA, NA, NA, NA, NA, "baja_matricula", "falta_informacion",
      NA, NA, "baja_matricula",
      NA, NA, NA, NA, NA, "baja_matricula", "falta_informacion"
    ),
    stringsAsFactors = FALSE
  )
  stopifnot(nrow(casos) == 29L)

  for (i in seq_len(nrow(casos))) {
    r <- tryCatch(normalizar(casos$entrada[i]), error = function(e) conditionMessage(e))
    if (is.character(r)) {
      stop(sprintf("Caso [%s]: se detuvo y debia reconocerse (%s).", casos$entrada[i], r), call. = FALSE)
    }
    if (!identical(r$categoria, casos$categoria[i]) ||
        !identical(as.character(r$motivo_sin_categoria), as.character(casos$motivo[i]))) {
      stop(sprintf("Caso [%s]: esperado %s / %s, obtenido %s / %s.",
                   casos$entrada[i], casos$categoria[i], casos$motivo[i],
                   r$categoria, r$motivo_sin_categoria), call. = FALSE)
    }
  }

  # Un vector completo conserva el orden y el largo.
  v <- normalizar(casos$entrada)
  stopifnot("Vector: largo distinto" = nrow(v) == nrow(casos),
            "Vector: categorias fuera de orden" = identical(v$categoria, casos$categoria))

  # Etiquetas desconocidas: cada una detiene y el mensaje trae la etiqueta.
  desconocidas <- c(
    "SIN INFORMACI\u{00D3}N",          # portal: anio sin fila en la base
    "Sin categor\u{00ED}a",            # DEP 2026: sin motivo
    "No est\u{00E1} en base 2026",     # DEP
    "MEDIO BAJO",                      # sin guion: no observada
    "CATEGOR\u{00CD}A DE DESEMPE\u{00D1}O",             # encabezado sin etiqueta
    "CATEGOR\u{00CD}A DE DESEMPE\u{00D1}O MUY ALTO",    # encabezado con etiqueta nueva
    "ALTO*", "", NA
  )
  for (d in desconocidas) {
    m <- tryCatch({ normalizar(c("ALTO", d)); "no se detuvo" }, error = function(e) conditionMessage(e))
    esperado <- if (is.na(d)) "'<NA>' (1)" else if (!nzchar(d)) "'<vacio>' (1)" else sprintf("'%s' (1)", d)
    if (!grepl(esperado, m, fixed = TRUE)) {
      stop(sprintf("Desconocida [%s]: se esperaba una detencion con %s; obtenido: %s.",
                   if (is.na(d)) "NA" else d, esperado, m), call. = FALSE)
    }
  }

  # El mensaje cuenta las repeticiones y nombra el origen.
  m <- tryCatch({ normalizar(c("SIN INFORMACI\u{00D3}N", "ALTO", "SIN INFORMACI\u{00D3}N"), origen = "cdb_2026.xlsx"); "no se detuvo" },
                error = function(e) conditionMessage(e))
  if (!grepl("cdb_2026.xlsx: 2 fila(s)", m, fixed = TRUE) ||
      !grepl("'SIN INFORMACI\u{00D3}N' (2)", m, fixed = TRUE)) {
    stop(sprintf("Conteo: se esperaba el origen y '(2)'; obtenido: %s.", m), call. = FALSE)
  }

  cat(sprintf("=== CATEGORIA OK: %d etiquetas reconocidas + %d desconocidas detenidas ===\n",
              nrow(casos), length(desconocidas)))
})

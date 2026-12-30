# =============================================================================
# 10_categoria.R - Normalizacion de las etiquetas de Categoria de Desempeno
# -----------------------------------------------------------------------------
# Fuente unica de la traduccion de etiquetas de la Agencia a las cinco
# categorias del pipeline (ALTO, MEDIO, MEDIO-BAJO, INSUFICIENTE, s/i) y al
# motivo de "sin categoria" (baja_matricula, falta_informacion). La leen
# 30_procesamiento/31_leer_normalizar.R y la prueba tests/test_categoria.R.
# Insumos : un vector de etiquetas tal como vienen en la fuente.
# Salidas : ninguna en disco; devuelve un data frame alineado fila a fila con
#           la entrada (categoria, motivo_sin_categoria, provisorio), o se
#           detiene.
#
# Reglas (#22, sesion 36):
#   - Tolerancia solo de forma: mayusculas o minusculas, tildes y enes, espacios
#     repetidos o en los bordes, guiones tipograficos y el encabezado fijo
#     "CATEGORIA DE DESEMPENO " que la base nacional 2026 antepone a cada
#     etiqueta. La comparacion se hace sobre esa clave completa, nunca por
#     prefijo ni por parecido.
#   - Lista cerrada: solo entran las etiquetas de ETIQUETAS_CATEGORIA, cada una
#     con su equivalencia medida. Cualquier otra etiqueta, un valor vacio o un
#     NA detienen el proceso con la lista de etiquetas desconocidas y su conteo:
#     una etiqueta nueva de la Agencia nunca se publica sin decision.
#   - Equivalencias medidas (sesion 36): en 2016-2019, las etiquetas del
#     portal de la Agencia y las de sus bases coinciden fila a fila por RBD,
#     nivel y anio en la recopilacion del portal de la sesion 34
#     (20261210_portal_cd_2026_slep_region_valparaiso.tsv, cinco SLEP de la
#     Region de Valparaiso, hoy en _archivo/20261229/): "SIN CATEGORIA POR TAMANO" con
#     "SIN CATEGORIA: BAJA MATRICULA" (212 de 212), "SIN CATEGORIA POR DATOS
#     FALTANTES" con "SIN CATEGORIA: FALTA DE INFORMACION" (5 de 5) y
#     "MEDIO-BAJO PROVISORIO (NUEVO)" con "MEDIO-BAJO (NUEVO)" (4 de 4). La
#     base nacional 2026 usa las etiquetas del portal: coinciden en las 1.080
#     filas con ficha recopilada (sesion 37).
#   - MEDIO-BAJO (NUEVO) colapsa en MEDIO-BAJO (decision 4 del proyecto: es la
#     antiguedad del establecimiento, no otro nivel de desempeno). Esas filas
#     llevan provisorio = TRUE (decision del titular, 2026-12-30): cuentan como
#     MEDIO-BAJO en toda distribucion, el motor las senala y dice en que nivel
#     es nuevo, y 10_alertas.R no las usa como evaluacion.
#   - Fuera de la lista a proposito: "SIN INFORMACION" (en el portal marca un
#     anio sin fila en la base, no una categoria) y "SIN CATEGORIA" sin motivo
#     (aparece en los archivos de la DEP 2026); los dos detienen.
# =============================================================================

# Clave de comparacion de una etiqueta: sin tildes ni enes, en mayusculas, con
# los guiones tipograficos como guion simple, sin espacios alrededor del guion,
# con un solo espacio entre palabras y sin el encabezado "CATEGORIA DE DESEMPENO ".
clave_etiqueta <- function(x) {
  k <- stringi::stri_trans_general(as.character(x), "Latin-ASCII")
  k <- toupper(k)
  k <- gsub("[\u{2010}\u{2011}\u{2012}\u{2013}\u{2014}\u{2015}\u{2212}]", "-", k)
  k <- gsub("[[:space:]\u{00A0}]+", " ", k)
  k <- trimws(k)
  k <- gsub(" ?- ?", "-", k)
  sub("^CATEGORIA DE DESEMPENO ", "", k)
}

# Lista cerrada de etiquetas aceptadas (clave -> categoria, motivo y si es provisoria).
ETIQUETAS_CATEGORIA <- data.frame(
  clave = c(
    "ALTO",
    "MEDIO",
    "MEDIO-BAJO",
    "MEDIO-BAJO (NUEVO)",
    "MEDIO-BAJO PROVISORIO (NUEVO)",
    "INSUFICIENTE",
    "SIN CATEGORIA: BAJA MATRICULA",
    "SIN CATEGORIA POR TAMANO",
    "SIN CATEGORIA: FALTA DE INFORMACION",
    "SIN CATEGORIA POR DATOS FALTANTES"
  ),
  categoria = c(
    "ALTO", "MEDIO", "MEDIO-BAJO", "MEDIO-BAJO", "MEDIO-BAJO", "INSUFICIENTE",
    "s/i", "s/i", "s/i", "s/i"
  ),
  motivo_sin_categoria = c(
    NA, NA, NA, NA, NA, NA,
    "baja_matricula", "baja_matricula", "falta_informacion", "falta_informacion"
  ),
  provisorio = c(FALSE, FALSE, FALSE, TRUE, TRUE, FALSE, FALSE, FALSE, FALSE, FALSE),
  stringsAsFactors = FALSE
)

# Traduce un vector de etiquetas. `origen` nombra la fuente en el mensaje de
# detencion (por ejemplo, el archivo). Devuelve un data frame con categoria,
# motivo_sin_categoria y provisorio, alineado fila a fila con x.
normalizar_categoria <- function(x, origen = "etiquetas") {
  k <- clave_etiqueta(x)
  i <- match(k, ETIQUETAS_CATEGORIA$clave)
  desconocidas <- is.na(i)
  if (any(desconocidas)) {
    crudas <- as.character(x[desconocidas])
    crudas[is.na(crudas)] <- "<NA>"
    crudas[!nzchar(trimws(crudas))] <- "<vacio>"
    t <- table(crudas)
    stop(sprintf(
      "%s: %d fila(s) con etiqueta de categoria no reconocida: %s. Una etiqueta nueva entra a ETIQUETAS_CATEGORIA (10_utils/10_categoria.R) solo con su equivalencia medida y la decision del titular.",
      origen, sum(desconocidas),
      paste(sprintf("'%s' (%d)", names(t), as.integer(t)), collapse = "; ")
    ), call. = FALSE)
  }
  data.frame(
    categoria = ETIQUETAS_CATEGORIA$categoria[i],
    motivo_sin_categoria = ETIQUETAS_CATEGORIA$motivo_sin_categoria[i],
    provisorio = ETIQUETAS_CATEGORIA$provisorio[i],
    stringsAsFactors = FALSE
  )
}

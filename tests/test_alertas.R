# tests/test_alertas.R
# ----------------------------------------------------------------------------
# Prueba de las alertas del motor (#20, sesion 34), en dos partes:
#   1. Reglas: casos fijos de clasificar_serie_alerta() (10_utils/10_alertas.R)
#      con su resultado escrito a mano, uno por regla y por borde (racha con
#      interrupcion, ausencias al inicio, media con cuatro anios, sin fila en
#      el corte).
#   2. Transporte: el bloque alertas del JSON publicado (docs/index.html) es
#      identico a alertas_de_cortes() sobre el parquet intermedio
#      categoria_rbd (40_salidas/intermedios/), y sus anios son los cortes
#      declarados en 10_utils/10_configuracion.R.
# Termina con stop() ante la primera discrepancia; si todo pasa imprime
# "=== ALERTAS OK: <n> casos + transporte de <filas> filas ===". Corre dentro
# de local(): con source() no deja objetos en el entorno global.
#
# Uso, desde la raiz del repositorio:
#   Rscript --no-init-file tests/test_alertas.R
# ----------------------------------------------------------------------------

library(here)
local({
source(here::here("10_utils", "10_configuracion.R"), local = TRUE)
source(here::here("10_utils", "10_alertas.R"), local = TRUE)

# --- 1. Reglas ----------------------------------------------------------------
I <- "INSUFICIENTE"; MB <- "MEDIO-BAJO"; M <- "MEDIO"; A <- "ALTO"; SI <- "s/i"

caso <- function(nombre, cats, alerta, seg, tot, ev, interrupcion = FALSE, peldanos = NA_integer_) {
  list(nombre = nombre, cats = cats,
       esperado = list(alerta = alerta, seg = as.integer(seg), tot = as.integer(tot),
                       ev = as.integer(ev), interrupcion = interrupcion,
                       peldanos = as.integer(peldanos)))
}

CASOS <- list(
  caso("cinco Insuficiente",                 c(I, I, I, I, I),     "seguidas", 5, 5, 5),
  caso("cuatro seguidas, maxima gravedad",   c(MB, I, I, I, I),    "seguidas", 4, 4, 5),
  caso("dos seguidas",                       c(MB, MB, MB, I, I),  "seguidas", 2, 2, 5),
  caso("racha con s/i dentro",               c(I, I, SI, I, I),    "seguidas", 4, 4, 4, TRUE),
  caso("racha con anio sin fila dentro",     c(I, I, NA, I, I),    "seguidas", 4, 4, 4, TRUE),
  caso("ausencias al inicio no interrumpen", c(NA, NA, I, I, I),   "seguidas", 3, 3, 3),
  caso("s/i al inicio no interrumpe",        c(SI, I, I, I, I),    "seguidas", 4, 4, 4),
  caso("media, cuatro anios",                c(I, I, I, I),        "seguidas", 4, 4, 4),
  caso("recaida tras s/i",                   c(M, I, SI, MB, I),   "recaida", 1, 2, 4, FALSE, 1),
  caso("recaida de dos peldanos",            c(MB, MB, I, M, I),   "recaida", 1, 2, 5, FALSE, 2),
  caso("primer descenso de dos peldanos",    c(MB, M, MB, M, I),   "primer_descenso", 1, 1, 5, FALSE, 2),
  caso("primer descenso de un peldano",      c(M, M, MB, MB, I),   "primer_descenso", 1, 1, 5, FALSE, 1),
  caso("primer descenso sin anterior",       c(NA, NA, NA, NA, I), "primer_descenso", 1, 1, 1),
  caso("sin categoria tras cuatro",          c(I, I, I, I, SI),    "sin_categoria", 4, 4, 4),
  caso("sin categoria tras dos",             c(M, M, I, I, SI),    "sin_categoria", 2, 2, 4),
  caso("ausencia entre racha y s/i",         c(I, I, I, NA, SI),   "sin_categoria", 3, 3, 3),
  caso("s/i tras una sola Insuficiente",     c(M, M, M, I, SI),    NA_character_, 1, 1, 4),
  caso("dos bajas seguidas",                 c(A, A, A, M, MB),    "descenso_sostenido", 0, 0, 5, FALSE, 1),
  caso("baja de dos peldanos",               c(A, A, A, A, MB),    "descenso_sostenido", 0, 0, 5, FALSE, 2),
  caso("dos bajas con ausencias entre medio", c(A, SI, M, NA, MB), "descenso_sostenido", 0, 0, 3, FALSE, 1),
  caso("una baja de un peldano",             c(M, M, M, M, MB),    NA_character_, 0, 0, 5),
  caso("baja tras empate",                   c(M, SI, M, SI, MB),  NA_character_, 0, 0, 3),
  caso("mejora",                             c(I, I, MB, M, A),    NA_character_, 0, 2, 5),
  caso("sin fila en el corte",               c(I, I, I, I, NA),    NA_character_, 0, 4, 4)
)

for (k in CASOS) {
  obt <- clasificar_serie_alerta(k$cats)
  for (campo in names(k$esperado)) {
    if (!identical(obt[[campo]], k$esperado[[campo]])) {
      stop(sprintf("Regla: caso [%s], campo %s: esperado %s, obtenido %s.",
                   k$nombre, campo, format(k$esperado[[campo]]), format(obt[[campo]])))
    }
  }
}
message(sprintf("OK: %d casos de reglas.", length(CASOS)))

# --- 2. Transporte: parquet intermedio -> JSON publicado ------------------------
dir_int <- here::here("40_salidas", "intermedios")
df_rbd  <- arrow::read_parquet(file.path(dir_int, "categoria_rbd.parquet")) |>
  dplyr::mutate(rbd = as.character(rbd))
df_slep <- arrow::read_parquet(file.path(dir_int, "sleps_chile.parquet")) |>
  dplyr::mutate(rbd = as.character(rbd), cod_slep = as.character(cod_slep))

html <- readLines(here::here("docs", "index.html"), warn = FALSE, encoding = "UTF-8")
linea <- grep('Uint8Array.from(atob("', html, fixed = TRUE, value = TRUE)
if (length(linea) != 1) stop("Transporte: no se encontro el JSON embebido en docs/index.html.")
b64 <- sub('.*atob\\("([^"]*)"\\).*', "\\1", linea)
js <- rawToChar(memDecompress(jsonlite::base64_dec(b64), type = "gzip"))
Encoding(js) <- "UTF-8"
pub <- jsonlite::fromJSON(js, simplifyVector = TRUE)
if (is.null(pub$alertas)) stop("Transporte: el JSON publicado no trae el bloque alertas.")
al <- pub$alertas
col <- function(k, f) f(if (is.null(al[[k]])) character() else al[[k]])  # bloque vacio
publicado <- tibble::tibble(
  rbd = col("rbd", as.character), nivel = col("nivel", as.character),
  anio = col("anio", as.integer), alerta = col("alerta", as.character),
  seg = col("seg", as.integer), tot = col("tot", as.integer), ev = col("ev", as.integer),
  interrupcion = col("interrupcion", as.logical), peldanos = col("peldanos", as.integer)
)

parciales <- as.integer(names(COBERTURA_PARCIAL))
cortes <- sort(unique(c(ANIO_VIGENTE_NACIONAL, parciales)))
cortes <- cortes[cortes >= ANIO_ALERTAS_DESDE]
if (!identical(sort(unique(publicado$anio)), as.integer(cortes))) {
  stop("Transporte: los anios del bloque alertas no son los cortes declarados.")
}
recalculo <- alertas_de_cortes(df_rbd, df_slep)

ordenar <- function(d) as.data.frame(dplyr::arrange(d, rbd, nivel, anio))
if (!isTRUE(all.equal(ordenar(publicado), ordenar(recalculo), check.attributes = FALSE))) {
  stop(sprintf("Transporte: el bloque alertas publicado (%d filas) difiere del recalculo (%d filas).",
               nrow(publicado), nrow(recalculo)))
}
message(sprintf("OK: transporte de %d filas (%d en alerta).",
                nrow(publicado), sum(!is.na(publicado$alerta))))

cat(sprintf("=== ALERTAS OK: %d casos + transporte de %d filas ===\n",
            length(CASOS), nrow(publicado)))
})

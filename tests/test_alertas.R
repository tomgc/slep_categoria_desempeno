# tests/test_alertas.R
# ----------------------------------------------------------------------------
# Prueba de las alertas y los avances del motor (#20, sesion 34; avances y
# prioridad, sesion 36; criterios de #38, sesion 37), en tres partes:
#   1. Reglas: casos fijos de clasificar_serie_alerta() (10_utils/10_alertas.R)
#      con su resultado escrito a mano, uno por regla y por borde (racha con
#      interrupcion, ausencias al inicio, media con cuatro anios, sin fila en
#      el corte), los avances con su orden y la prioridad de cada alerta
#      (prioridad_alerta()).
#   2. Transporte: el bloque alertas del JSON publicado (docs/index.html) es
#      identico a alertas_de_cortes() sobre el parquet intermedio
#      categoria_rbd (40_salidas/intermedios/), y sus anios son los cortes
#      declarados en 10_utils/10_configuracion.R.
#   3. Criterio del titular (2026-12-30), sobre lo publicado y sin usar las
#      reglas: todo establecimiento en Insuficiente esta en prioridad critica, y
#      lo que la nota metodologica dice de quienes nunca superaron Medio-Bajo es
#      cierto en los dos niveles.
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

caso <- function(nombre, cats, alerta, seg, tot, ev, interrupcion = FALSE, peldanos = NA_integer_,
                 avance = NA_character_, subida = NA_integer_) {
  list(nombre = nombre, cats = cats,
       esperado = list(alerta = alerta, seg = as.integer(seg), tot = as.integer(tot),
                       ev = as.integer(ev), interrupcion = interrupcion,
                       peldanos = as.integer(peldanos), avance = avance,
                       subida = as.integer(subida)))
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
  caso("mejora",                             c(I, I, MB, M, A),    NA_character_, 0, 2, 5,
       avance = "mejor_categoria", subida = 1),
  # Nunca ha superado Medio-Bajo (#40, 2026-12-30): el corte y 3 anteriores o mas.
  caso("siempre Medio-Bajo, basica",         c(MB, MB, MB, MB, MB), "sin_superar_medio_bajo", 0, 0, 5),
  caso("siempre Medio-Bajo, media",          c(MB, MB, MB, MB),    "sin_superar_medio_bajo", 0, 0, 4),
  caso("siempre Medio-Bajo con s/i",         c(MB, SI, MB, MB, MB), "sin_superar_medio_bajo", 0, 0, 4),
  caso("Medio-Bajo con solo dos anteriores", c(NA, NA, MB, MB, MB), NA_character_, 0, 0, 3),
  caso("Medio-Bajo con un Medio antes",      c(MB, MB, M, MB, MB), NA_character_, 0, 0, 5),
  caso("Medio-Bajo con un Insuficiente",     c(I, MB, MB, MB, MB), "sin_superar_medio_bajo", 0, 1, 5),
  caso("Medio-Bajo con tres Insuficiente",   c(I, I, I, MB, MB),   "sin_superar_medio_bajo", 0, 3, 5),
  caso("media, Insuficiente y Medio-Bajo",   c(I, I, MB, MB),      "sin_superar_medio_bajo", 0, 2, 4),
  caso("Insuficiente y Medio-Bajo, solo dos anteriores", c(NA, NA, I, MB, MB), NA_character_, 0, 1, 3),
  caso("Medio-Bajo con Insuficiente y Medio", c(I, M, MB, MB, MB), NA_character_, 0, 1, 5),
  caso("cae desde siempre Medio-Bajo",       c(MB, MB, MB, MB, I), "primer_descenso", 1, 1, 5, FALSE, 1),
  caso("sin fila en el corte",               c(I, I, I, I, NA),    NA_character_, 0, 4, 4),
  # Avances (sesion 36): solo sin alerta, excluyentes y en orden.
  caso("sale de Insuficiente por dos",       c(I, I, I, I, M),     NA_character_, 0, 4, 5,
       avance = "salio_insuficiente", subida = 2),
  caso("sale de Insuficiente, media",        c(I, I, I, MB),       NA_character_, 0, 3, 4,
       avance = "salio_insuficiente", subida = 1),
  caso("sale de Insuficiente tras s/i",      c(M, I, SI, NA, MB),  NA_character_, 0, 1, 3,
       avance = "salio_insuficiente", subida = 1),
  caso("dos subidas hasta su mejor categoria", c(I, I, I, MB, M),  NA_character_, 0, 3, 5,
       avance = "mejor_categoria", subida = 1),
  caso("Medio por primera vez",              c(MB, MB, MB, MB, M), NA_character_, 0, 0, 5,
       avance = "mejor_categoria", subida = 1),
  caso("Medio por primera vez, media",       c(MB, MB, MB, M),     NA_character_, 0, 0, 4,
       avance = "mejor_categoria", subida = 1),
  caso("Alto por primera vez, con s/i",      c(M, SI, MB, M, A),   NA_character_, 0, 0, 4,
       avance = "mejor_categoria", subida = 1),
  caso("mejor categoria por dos peldanos",   c(MB, MB, MB, MB, A), NA_character_, 0, 0, 5,
       avance = "mejor_categoria", subida = 2),
  caso("subida con solo dos anteriores",     c(NA, NA, M, M, A),   NA_character_, 0, 0, 3),
  caso("dos subidas sin superar su mejor",   c(M, M, I, MB, M),    NA_character_, 0, 1, 5,
       avance = "ascenso_sostenido", subida = 1),
  caso("dos peldanos sin superar su mejor",  c(A, M, MB, MB, A),   NA_character_, 0, 0, 5,
       avance = "ascenso_sostenido", subida = 2),
  caso("dos subidas con ausencias",          c(MB, SI, M, NA, A),  NA_character_, 0, 0, 3,
       avance = "ascenso_sostenido", subida = 1),
  caso("Alto dos veces",                     c(M, M, M, A, A),     NA_character_, 0, 0, 5,
       avance = "alto_sostenido", subida = 0),
  caso("Alto dos veces con s/i entre medio", c(M, A, SI, NA, A),   NA_character_, 0, 0, 3,
       avance = "alto_sostenido", subida = 0),
  caso("una subida de un peldano",           c(MB, M, MB, MB, M),  NA_character_, 0, 0, 5),
  caso("Alto en su unica evaluacion",        c(NA, NA, NA, NA, A), NA_character_, 0, 0, 1),
  caso("Alto tras Medio",                    c(A, A, A, M, A),     NA_character_, 0, 0, 5),
  caso("s/i en el corte tras subir",         c(I, MB, M, A, SI),   NA_character_, 0, 1, 4)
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
# Prioridad de cada alerta (2026-12-30).
PRIORIDAD <- list(
  list("seguidas", 5L, "critica"), list("seguidas", 4L, "critica"),
  list("seguidas", 3L, "critica"), list("seguidas", 2L, "critica"),
  list("sin_categoria", 4L, "critica"), list("sin_categoria", 3L, "alta"),
  list("sin_categoria", 2L, "alta"),
  list("recaida", 1L, "critica"), list("primer_descenso", 1L, "critica"),
  list("descenso_sostenido", 0L, "seguimiento"), list("sin_superar_medio_bajo", 0L, "seguimiento"),
  list(NA_character_, 0L, NA_character_)
)
for (k in PRIORIDAD) {
  obt <- prioridad_alerta(k[[1]], k[[2]])
  if (!identical(obt, k[[3]])) {
    stop(sprintf("Prioridad: alerta %s con %d seguidas: esperado %s, obtenido %s.",
                 format(k[[1]]), k[[2]], format(k[[3]]), format(obt)))
  }
}
message(sprintf("OK: %d casos de reglas y %d de prioridad.", length(CASOS), length(PRIORIDAD)))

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
  interrupcion = col("interrupcion", as.logical), peldanos = col("peldanos", as.integer),
  avance = col("avance", as.character), subida = col("subida", as.integer),
  prioridad = col("prioridad", as.character)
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
message(sprintf("OK: transporte de %d filas (%d en alerta, %d con avance).",
                nrow(publicado), sum(!is.na(publicado$alerta)), sum(!is.na(publicado$avance))))

# --- 3. Criterio del titular, sobre lo publicado ---------------------------------
# Las llaves salen de la categoria del parquet, no de la alerta.
vig <- df_rbd[df_rbd$anio == ANIO_VIGENTE_NACIONAL, ]
insuf <- paste(vig$rbd, vig$nivel)[vig$categoria == I]
pub_vig <- publicado[publicado$anio == ANIO_VIGENTE_NACIONAL, ]
critica <- pub_vig[pub_vig$prioridad %in% "critica", ]
fuera <- setdiff(insuf, paste(critica$rbd, critica$nivel))
if (length(insuf) == 0 || length(fuera) > 0) {
  stop(sprintf("Criterio: %d de %d en Insuficiente fuera de la prioridad critica; el primero: %s.",
               length(fuera), length(insuf), fuera[1]))
}
otras <- critica[!paste(critica$rbd, critica$nivel) %in% insuf, ]
if (!all(otras$alerta == "sin_categoria" & otras$seg >= 4L)) {
  stop("Criterio: hay una prioridad critica que no es Insuficiente ni sin categoria tras 4 o mas seguidas.")
}
# La nota metodologica: de quienes venian de Medio-Bajo (3 evaluaciones anteriores o
# mas), los que nunca lo habian superado cayeron a Insuficiente con mas frecuencia
# que los que habian llegado a Medio o a Alto.
util <- df_rbd[df_rbd$categoria %in% names(ALERTAS_RANGO) & !df_rbd$provisorio, ]
prev <- util[util$anio < ANIO_VIGENTE_NACIONAL, ] |>
  dplyr::summarise(n = dplyr::n(), viene_mb = categoria[which.max(anio)] == MB,
                   supero = any(categoria %in% c(M, A)), .by = c(rbd, nivel)) |>
  dplyr::filter(n >= 3L) |>
  dplyr::inner_join(util[util$anio == ANIO_VIGENTE_NACIONAL, c("rbd", "nivel", "categoria")], by = c("rbd", "nivel"))
for (niv in c("basica", "media")) {
  b <- prev[prev$nivel == niv & prev$viene_mb, ]
  t_nunca <- mean(b$categoria[!b$supero] == I); t_supero <- mean(b$categoria[b$supero] == I)
  message(sprintf("OK: %s, a Insuficiente desde Medio-Bajo: %.1f%% (%d de %d) sin haberlo superado; %.1f%% (%d de %d) si lo habia superado.",
                  niv, 100 * t_nunca, sum(b$categoria[!b$supero] == I), sum(!b$supero),
                  100 * t_supero, sum(b$categoria[b$supero] == I), sum(b$supero)))
  if (!isTRUE(t_nunca > t_supero)) stop(sprintf("Criterio: la nota sobre Medio-Bajo no se cumple en %s.", niv))
}

cat(sprintf("=== ALERTAS OK: %d casos + %d de prioridad + transporte de %d filas; %d en Insuficiente, todos en prioridad critica ===\n",
            length(CASOS), length(PRIORIDAD), nrow(publicado), length(insuf)))
})

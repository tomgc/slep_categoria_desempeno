# =============================================================================
# test_provisorios.R - «Medio-Bajo provisorio» en el motor
# -----------------------------------------------------------------------------
# La Agencia etiqueta asi a un establecimiento nuevo, o que abrio hace poco un
# nivel, mientras no tiene mediciones. Cuenta como Medio-Bajo, el motor lo
# senala y no sirve de evaluacion para un avance ni una alerta (decision del
# titular, 2026-12-30, pendiente #36). Comprueba:
#   1. Las reglas: series fijas con una etiqueta provisoria, con su resultado
#      escrito a mano, por calcular_alertas().
#   2. El transporte: las filas marcadas en docs/index.html son, una por una,
#      las que traen la palabra NUEVO en las nueve bases de 20_insumos/, y todas
#      viajan como MEDIO-BAJO.
#   3. Los datos: ningun avance ni alerta publicado se apoya en una etiqueta
#      provisoria. Se recalcula sin esas filas, como si no existieran.
# Insumos : docs/index.html, 20_insumos/ y 40_salidas/intermedios/.
# Salidas : ninguna.
# Uso     : Rscript --no-init-file tests/test_provisorios.R [<html>]
#           (desde la raiz; codigo 0 y "=== PROVISORIOS OK" si pasa). Con <html>,
#           revisa ese archivo en vez de docs/index.html (calibracion).
# =============================================================================

library(here)
local({
source(here::here("10_utils", "10_configuracion.R"), local = TRUE)
source(here::here("10_utils", "10_alertas.R"), local = TRUE)
falla <- function(...) stop(sprintf(...), call. = FALSE)

# --- 1. Reglas ----------------------------------------------------------------
I <- "INSUFICIENTE"; MB <- "MEDIO-BAJO"; M <- "MEDIO"; A <- "ALTO"; P <- "PROV"
ANIOS <- c(2016L, 2017L, 2018L, 2019L, 2026L)
CASOS <- list(
  list("dos subidas, la primera desde provisorio", c(NA, NA, P, M, A),   NA, NA),
  list("subida de dos peldanos desde provisorio",  c(NA, NA, NA, P, A),  NA, NA),
  list("Insuficiente tras provisorio",             c(NA, NA, NA, P, I),  "primer_descenso", NA),
  list("provisorio en el corte tras Insuficiente", c(I, I, NA, NA, P),   NA, NA),
  list("provisorio entre Insuficiente y Medio",    c(NA, NA, I, P, M),   NA, "salio_insuficiente"),
  list("Medio-Bajo con resultado, sin cambio",     c(NA, NA, MB, M, A),  NA, "ascenso_sostenido"),
  list("siempre Medio-Bajo, y uno provisorio",     c(P, MB, MB, MB, MB), "sin_superar_medio_bajo", NA),
  list("provisorio no completa las tres",          c(NA, P, MB, MB, MB), NA, NA),
  list("mejor categoria sin contar el provisorio", c(NA, P, MB, MB, M),  NA, NA)
)
for (k in CASOS) {
  en <- !is.na(k[[2]])
  d <- data.frame(rbd = "1", nivel = "basica", anio = ANIOS[en],
                  categoria = ifelse(k[[2]][en] == P, MB, k[[2]][en]), provisorio = k[[2]][en] == P)
  r <- calcular_alertas(d, 2026L, list(basica = ANIOS[1:4], media = ANIOS[2:4]))
  if (!identical(r$alerta, as.character(k[[3]])) || !identical(r$avance, as.character(k[[4]]))) {
    falla("Regla [%s]: esperado %s y %s; obtenido %s y %s.", k[[1]], k[[3]], k[[4]], r$alerta, r$avance)
  }
}

# --- 2. Transporte ------------------------------------------------------------
arg <- commandArgs(TRUE)
ruta_html <- if (length(arg) >= 1) arg[1] else here::here("docs", "index.html")
html <- readLines(ruta_html, warn = FALSE, encoding = "UTF-8")
linea <- grep('Uint8Array.from(atob("', html, fixed = TRUE, value = TRUE)
if (length(linea) != 1) falla("No se encontro el JSON embebido en el HTML.")
js <- rawToChar(memDecompress(jsonlite::base64_dec(sub('.*atob\\("([^"]*)"\\).*', "\\1", linea)), type = "gzip"))
Encoding(js) <- "UTF-8"
j <- jsonlite::fromJSON(js, simplifyVector = TRUE)
pos <- j$rbd$provisorio + 1L
llave <- paste(j$rbd$rbd, j$rbd$nivel, j$rbd$anio)
publicados <- llave[pos]
bases <- list.files(here::here("20_insumos"), "^cd[bm]_[0-9]{4}\\.xlsx$", full.names = TRUE)
if (length(bases) != 9) falla("Se esperaban nueve bases y hay %d.", length(bases))
en_bases <- unlist(lapply(bases, \(f) {
  d <- readxl::read_excel(f, col_types = "text"); names(d) <- toupper(names(d))
  col <- grep("^CATEGOR", names(d))
  if (length(col) != 1 || !"RBD" %in% names(d)) falla("%s: columnas inesperadas.", basename(f))
  si <- grepl("NUEVO", d[[col]], fixed = TRUE)
  paste(d$RBD[si], if (startsWith(basename(f), "cdb")) "basica" else "media", gsub("[^0-9]", "", basename(f)))[any(si)]
}))
if (length(publicados) == 0 || !setequal(publicados, en_bases) || anyDuplicated(publicados)) {
  falla("Transporte: %d publicados y %d en las bases; %d distintos.", length(publicados), length(en_bases),
        length(union(setdiff(publicados, en_bases), setdiff(en_bases, publicados))))
}
if (!all(j$rbd$categoria[pos] == MB)) falla("Transporte: hay un provisorio fuera de MEDIO-BAJO.")

# --- 3. Datos -----------------------------------------------------------------
dir_int <- here::here("40_salidas", "intermedios")
d <- arrow::read_parquet(file.path(dir_int, "categoria_rbd.parquet"))
slep <- arrow::read_parquet(file.path(dir_int, "sleps_chile.parquet"))
quitar <- paste(d$rbd, d$nivel, d$anio) %in% en_bases
sin <- d[!quitar, ]; sin$provisorio <- FALSE
r <- alertas_de_cortes(sin, slep)
a <- j$alertas
pub <- stats::setNames(paste(a$alerta, a$avance, a$peldanos, a$subida, a$ev), paste(a$rbd, a$nivel, a$anio))
rec <- stats::setNames(paste(r$alerta, r$avance, r$peldanos, r$subida, r$ev), paste(r$rbd, r$nivel, r$anio))
extra <- setdiff(names(pub), names(rec))
if (!setequal(extra, en_bases[endsWith(en_bases, as.character(ANIO_VIGENTE_NACIONAL))]) ||
    !all(startsWith(pub[extra], "NA NA"))) falla("Datos: un provisorio del anio vigente tiene un avance o una alerta.")
dif <- sum(pub[names(rec)] != rec)
if (is.na(dif) || dif > 0) falla("Datos: %s filas de avances y alertas usan una etiqueta provisoria.", dif)

cat(sprintf("=== PROVISORIOS OK: %d casos; %d filas iguales a las bases, %d del anio vigente; %d filas de avances y alertas sin apoyarse en ellas ===\n",
            length(CASOS), length(publicados), length(extra), length(pub)))
})

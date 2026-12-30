# Uso: Rscript --no-init-file 50_verificar_datos.R <motor antes> <motor nuevo>
# Compara los datos que viajan en los dos motores. Lo previsto: son identicos, porque
# solo cambian textos. Codigo 0 y «no previsto 0» si se cumple.
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_verificar_datos")
leer <- function(ruta) {
  html <- readLines(ruta, warn = FALSE, encoding = "UTF-8")
  i <- grep('Uint8Array.from(atob("', html, fixed = TRUE)
  stopifnot("un solo bloque de datos" = length(i) == 1)
  b64 <- sub('.*atob\\("([^"]*)"\\).*', "\\1", html[i])
  js <- rawToChar(memDecompress(jsonlite::base64_dec(b64), type = "gzip"))
  Encoding(js) <- "UTF-8"
  d <- jsonlite::fromJSON(js, simplifyVector = TRUE)
  d$meta$fecha_generacion <- NULL
  html[i] <- "DATOS"
  t <- tempfile(); con <- file(t, "wb")
  writeBin(charToRaw(paste(enc2utf8(html), collapse = "\n")), con); close(con)
  list(datos = d, pagina = unname(tools::md5sum(t)))
}
a <- commandArgs(TRUE)
x <- leer(a[1]); y <- leer(a[2]); v <- x$datos; n <- y$datos
bloques <- union(names(v), names(n))
iguales <- vapply(bloques, \(b) identical(v[[b]], n[[b]]), NA)
cat(sprintf("bloques iguales %d de %d | no previsto %d | pagina antes %s | pagina %s\n",
            sum(iguales), length(bloques), sum(!iguales), x$pagina, y$pagina))
quit(status = as.integer(any(!iguales)))

# Uso: Rscript --no-init-file 50_verificar_datos.R <motor antes> <motor nuevo>
# Compara los datos que viajan en los dos motores, bloque por bloque, y da el md5 de la
# pagina nueva sin sus datos. Lo unico que puede cambiar es la fecha de generacion.
# Codigo 0 y «distintos 0» si las cifras son las mismas.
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
  fecha <- d$meta$fecha_generacion
  d$meta$fecha_generacion <- NULL
  html[i] <- "DATOS"
  t <- tempfile(); con <- file(t, "wb")
  writeBin(charToRaw(paste(enc2utf8(html), collapse = "\n")), con); close(con)
  list(datos = d, fecha = fecha, pagina = unname(tools::md5sum(t)))
}
a <- commandArgs(TRUE)
antes <- leer(a[1]); nuevo <- leer(a[2])
bloques <- union(names(antes$datos), names(nuevo$datos))
mal <- bloques[!vapply(bloques, \(b) identical(antes$datos[[b]], nuevo$datos[[b]]), NA)]
if (length(mal) > 0) cat("NO PREVISTO en:", paste(mal, collapse = ", "), "\n")
cat(sprintf("bloques %d | distintos %d | filas %d | pagina %s\n",
            length(bloques), length(mal), length(nuevo$datos$rbd$rbd), nuevo$pagina))
quit(status = as.integer(length(mal) > 0))

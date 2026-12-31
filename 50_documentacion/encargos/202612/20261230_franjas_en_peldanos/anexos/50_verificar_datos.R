# Uso: Rscript --no-init-file 50_verificar_datos.R <motor antes> <motor nuevo> <trayectorias antes> <trayectorias nueva>
# Compara los datos que viajan en los dos motores y las dos vistas de trayectorias. Lo
# previsto: los datos son identicos, salvo los cuatro colores que viajan en
# meta.cat_colors, y en trayectorias.html solo cambia la linea de los colores.
# Codigo 0 y «no previsto 0» si se cumple.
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
  colores <- paste(unlist(d$meta$cat_colors), collapse = " ")
  d$meta$cat_colors <- names(d$meta$cat_colors)
  html[i] <- "DATOS"
  t <- tempfile(); con <- file(t, "wb")
  writeBin(charToRaw(paste(enc2utf8(html), collapse = "\n")), con); close(con)
  list(datos = d, pagina = unname(tools::md5sum(t)), colores = colores)
}
a <- commandArgs(TRUE)
x <- leer(a[1]); y <- leer(a[2]); v <- x$datos; n <- y$datos
bloques <- union(names(v), names(n))
iguales <- vapply(bloques, \(b) identical(v[[b]], n[[b]]), NA)
t1 <- readLines(a[3], warn = FALSE, encoding = "UTF-8"); t2 <- readLines(a[4], warn = FALSE, encoding = "UTF-8")
otras <- if (length(t1) != length(t2)) max(length(t1), length(t2)) else sum(t1 != t2 & !(startsWith(t1, "--ins:") & startsWith(t2, "--ins:")))
malo <- sum(!iguales) + otras
cat(sprintf("bloques iguales %d de %d | no previsto %d | colores %s | pagina %s\n",
            sum(iguales), length(bloques), malo, y$colores, y$pagina))
quit(status = as.integer(malo > 0))

# Uso: Rscript --no-init-file 50_verificar_datos.R <motor antes> <motor nuevo>
# Compara los datos que viajan en los dos motores. Lo previsto: el bloque rbd gana la
# lista de provisorios, y en el bloque alertas cambian solo filas de un establecimiento
# y nivel con alguna etiqueta provisoria. Todo lo demas, menos la fecha de generacion,
# es igual. Codigo 0 y «no previsto 0» si se cumple.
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
mal <- 0L
otros <- setdiff(union(names(v), names(n)), c("rbd", "alertas"))
mal <- mal + sum(!vapply(otros, \(b) identical(v[[b]], n[[b]]), NA))
p <- n$rbd$provisorio + 1L
sin <- n$rbd; sin$provisorio <- NULL; base <- v$rbd; base$provisorio <- NULL
mal <- mal + !identical(base, sin)
prov <- paste(n$rbd$rbd, n$rbd$nivel)[p]
A <- as.data.frame(v$alertas[-1]); B <- as.data.frame(n$alertas[-1])
llaves <- c("rbd", "nivel", "anio")
mal <- mal + !identical(A[llaves], B[llaves])
dif <- vapply(names(A), \(k) !mapply(identical, A[[k]], B[[k]]), logical(nrow(A)))
fila <- rowSums(dif) > 0
mal <- mal + sum(fila & !paste(A$rbd, A$nivel) %in% prov)
cat(sprintf("bloques iguales %d de %d | provisorios %d | filas de alertas distintas %d (avance %d, alerta %d, peldanos %d) | no previsto %d | pagina %s\n",
            sum(vapply(otros, \(b) identical(v[[b]], n[[b]]), NA)), length(otros) + 2L, length(p), sum(fila),
            sum(dif[, "avance"]), sum(dif[, "alerta"]), sum(dif[, "peldanos"]), mal, y$pagina))
quit(status = as.integer(mal > 0))

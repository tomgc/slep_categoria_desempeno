# Uso: Rscript --no-init-file 50_verificar_datos.R <motor antes> <motor nuevo>
# Compara los datos que viajan en los dos motores. Lo previsto: en el bloque de
# alertas, «medio_bajo_sostenido» pasa a llamarse «sin_superar_medio_bajo» y se suman
# 249 filas que no tenian ni avance ni alerta (3 de Costa Central), todas en seguimiento. Nada mas cambia, ni
# los nombres. Codigo 0 y «no previsto 0» si se cumple.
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
mal <- character()
falta <- function(que, ok) if (!isTRUE(ok)) mal <<- c(mal, que)
otros <- setdiff(union(names(v), names(n)), "alertas")
iguales <- vapply(otros, \(b) identical(v[[b]], n[[b]]), NA)
falta("un bloque que no es el de alertas", all(iguales))
A <- as.data.frame(v$alertas[-1]); B <- as.data.frame(n$alertas[-1])
fijas <- setdiff(names(A), c("alerta", "prioridad"))
falta("una columna que no es la alerta ni la prioridad", identical(A[fijas], B[fijas]))
s <- function(z) ifelse(is.na(z), "ninguno", z)
pares <- function(k) paste(s(A[[k]]), s(B[[k]]), sep = " > ")[s(A[[k]]) != s(B[[k]])]
al <- table(pares("alerta")); pr <- table(pares("prioridad"))
falta("un cambio de alerta", setequal(names(al), c("medio_bajo_sostenido > sin_superar_medio_bajo", "ninguno > sin_superar_medio_bajo")))
falta("un cambio de prioridad", identical(names(pr), "ninguno > seguimiento"))
nuevas <- is.na(A$alerta) & !is.na(B$alerta)
falta("una fila nueva que tenia un avance", all(is.na(A$avance[nuevas])))
falta("la prioridad cambia en otras filas", identical(nuevas, s(A$prioridad) != s(B$prioridad)))
cc <- unique(n$sleps$rbd[n$sleps$nombre_slep == "Costa Central"])
falta("la cantidad de filas nuevas", sum(nuevas) == 249L && sum(nuevas & B$rbd %in% cc) == 3L)
cat(sprintf("bloques iguales %d de %d | alerta con otro nombre %d | filas nuevas en seguimiento %d (Costa Central %d) | no previsto %d | pagina %s\n",
            sum(iguales), length(otros), sum(al) - sum(nuevas), sum(nuevas), sum(nuevas & B$rbd %in% cc), length(mal), y$pagina))
if (length(mal) > 0) cat("no previsto:", paste(mal, collapse = "; "), "\n")
quit(status = as.integer(length(mal) > 0))

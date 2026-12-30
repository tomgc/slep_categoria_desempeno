# Uso: Rscript --no-init-file 50_verificar_datos.R <motor antes> <motor nuevo>
# Compara los datos que viajan en los dos motores. Lo previsto: cambian los nombres
# de establecimiento y, en el bloque de alertas, aparecen «medio_bajo_sostenido»
# y «mejor_categoria» y cambia la prioridad. Ninguna categoria, conteo, matricula ni
# territorio cambia. Codigo 0 y «no previsto 0» si se cumple.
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
con_nombre <- c("establecimientos", "sleps", "rbd")
otros <- setdiff(union(names(v), names(n)), c(con_nombre, "alertas"))
iguales <- vapply(otros, \(b) identical(v[[b]], n[[b]]), NA)
falta("un bloque sin nombres cambio", all(iguales))
# Sin el nombre, son las mismas filas (el orden del catalogo si cambia con el nombre).
sin_nombre <- function(b) {
  b$nom_rbd <- NULL
  if (!is.data.frame(b)) return(b)
  b <- b[do.call(order, unname(as.list(b))), , drop = FALSE]
  rownames(b) <- NULL
  b
}
for (b in con_nombre) falta(b, identical(sin_nombre(v[[b]]), sin_nombre(n[[b]])))
nom <- function(d) stats::setNames(d$establecimientos$nom_rbd, d$establecimientos$rbd)
nv <- nom(v); nn <- nom(n)[names(nv)]
cambian <- sum(nv != nn)
cc <- unique(n$sleps$rbd[n$sleps$nombre_slep == "Costa Central"])
A <- as.data.frame(v$alertas[-1]); B <- as.data.frame(n$alertas[-1])
fijas <- c("rbd", "nivel", "anio", "seg", "tot", "ev", "interrupcion", "peldanos")
falta("una columna fija de alertas", identical(A[fijas], B[fijas]))
s <- function(z) ifelse(is.na(z), "ninguno", z)
pares <- function(k) paste(s(A[[k]]), s(B[[k]]), sep = " > ")[s(A[[k]]) != s(B[[k]])]
al <- table(pares("alerta")); av <- table(pares("avance")); pr <- table(pares("prioridad"))
falta("un cambio de alerta", setequal(names(al), "ninguno > medio_bajo_sostenido"))
falta("un cambio de avance", setequal(names(av), c("ascenso_sostenido > mejor_categoria", "ninguno > mejor_categoria")))
falta("una bajada de prioridad", setequal(names(pr), c("alta > critica", "ninguno > seguimiento", "seguimiento > critica")))
falta("la subida de una fila sin avance nuevo", all((s(A$subida) == s(B$subida)) | (is.na(A$avance) & !is.na(B$avance))))
cat(sprintf("bloques iguales %d de %d | nombres que cambian %d de %d (Costa Central %d) | alerta %d | avance %d | prioridad %d | no previsto %d | pagina %s\n",
            sum(iguales), length(otros), cambian, length(nv), sum((nv != nn)[names(nv) %in% cc]), sum(al), sum(av), sum(pr), length(mal), y$pagina))
if (length(mal) > 0) cat("no previsto:", paste(mal, collapse = "; "), "\n")
if (length(a) > 2) { print(al); print(av); print(pr) }
quit(status = as.integer(length(mal) > 0))

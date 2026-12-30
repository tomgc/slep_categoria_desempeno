# Uso: Rscript --no-init-file 50_auditoria_propia.R <motor antes> <motor nuevo>
# Auditoria de la FASE R, por un camino distinto de 50_verificar_datos.R: compara el
# JSON de los datos byte a byte, sin interpretarlo, y busca los dos separadores en
# todo el motor (codigo sin comentarios, marcado y textos de los datos).
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_auditoria_propia")
abrir <- function(ruta) {
  txt <- rawToChar(readBin(ruta, "raw", file.size(ruta)))
  Encoding(txt) <- "UTF-8"
  m <- regmatches(txt, regexpr('atob\\("[A-Za-z0-9+/=]+"\\)', txt))
  stopifnot("un bloque de datos" = length(m) == 1)
  b64 <- substr(m, 7, nchar(m) - 2)
  js <- rawToChar(memDecompress(jsonlite::base64_dec(b64), type = "gzip"))
  Encoding(js) <- "UTF-8"
  fecha <- '"fecha_generacion":(\\[)?"[^"]*"(\\])?'
  list(sin_fecha = sub(fecha, "", js), fechas = lengths(regmatches(js, gregexpr(fecha, js))),
       pagina = sub(m, "DATOS", txt, fixed = TRUE))
}
contar <- function(lineas, que) sum(lengths(regmatches(lineas, gregexpr(que, lineas, fixed = TRUE))))
SEP <- c(punto = "\u{00B7}", raya = "\u{2014}")
a <- commandArgs(TRUE)
x <- abrir(a[1]); y <- abrir(a[2])
cat(sprintf("json iguales %s | bytes %d y %d | fechas %d y %d\n", identical(x$sin_fecha, y$sin_fecha),
            nchar(x$sin_fecha, "bytes"), nchar(y$sin_fecha, "bytes"), x$fechas, y$fechas))
for (v in list(list("antes", x), list("nuevo", y))) {
  p <- gsub("(?s)<!--.*?-->|/\\*.*?\\*/", "", v[[2]]$pagina, perl = TRUE)
  l <- strsplit(p, "\n", fixed = TRUE)[[1]]
  l <- sub("(^|[[:space:];{},)])//[[:space:]].*$", "\\1", l)
  cat(sprintf("%s: en el codigo, punto %d y raya %d | en los datos, punto %d y raya %d\n", v[[1]],
              contar(l, SEP[["punto"]]), contar(l, SEP[["raya"]]),
              contar(v[[2]]$sin_fecha, SEP[["punto"]]), contar(v[[2]]$sin_fecha, SEP[["raya"]])))
}

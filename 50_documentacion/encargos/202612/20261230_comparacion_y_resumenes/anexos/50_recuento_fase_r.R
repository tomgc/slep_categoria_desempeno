# Uso, desde la raiz: Rscript --no-init-file 50_recuento_fase_r.R <motor antes> <motor nuevo>
# Recuento propio de la FASE R, sin usar el codigo del motor ni el de la prueba:
#   linea 1: md5 del JSON de cada motor sin la fecha de generacion (texto, no objetos);
#   linea 2: SLEP Costa Central, en Insuficiente / categorizados 2026, basica y media;
#   lineas siguientes: region de Valparaiso y pais, basica y media, por filtro.
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_recuento_fase_r")
a <- commandArgs(TRUE)
texto <- function(ruta) {
  h <- readBin(ruta, "raw", file.size(ruta))
  marca <- 'Uint8Array.from(atob("'
  ini <- grepRaw(marca, h, fixed = TRUE) + nchar(marca)
  fin <- grepRaw('"', h, offset = ini, fixed = TRUE) - 1
  rawToChar(memDecompress(jsonlite::base64_dec(rawToChar(h[ini:fin])), type = "gzip"))
}
j <- lapply(a[1:2], texto)
h <- vapply(j, \(x) {
  t <- tempfile(); con <- file(t, "wb")
  writeBin(charToRaw(sub('"fecha_generacion":\\[?"[^"]*"\\]?', "", x, useBytes = TRUE)), con); close(con)
  unname(tools::md5sum(t))
}, "")
cat("json sin fecha:", if (h[1] == h[2]) "iguales" else "distintos", "\n")
Encoding(j[[2]]) <- "UTF-8"
d <- jsonlite::fromJSON(j[[2]])
r <- as.data.frame(d$rbd)
r <- r[r$anio == 2026 & r$categoria %in% c("ALTO", "MEDIO", "MEDIO-BAJO", "INSUFICIENTE"), ]
f <- function(x) sprintf("%d/%d", sum(x$categoria == "INSUFICIENTE"), nrow(x))
cc <- as.character(d$sleps$rbd[grepl("costa central", tolower(d$sleps$nombre_slep))])
cat("costa central:", f(r[r$nivel == "basica" & r$rbd %in% cc, ]), f(r[r$nivel == "media" & r$rbd %in% cc, ]), "\n")
for (q in list("ninguna", "3", "2", c("2", "3"), c("1", "5"))) {
  x <- r[!as.character(r$cod_depe2) %in% q, ]
  v <- x[as.character(x$cod_reg_rbd) == "5", ]
  cat("sin", paste(q, collapse = "+"), ":", f(v[v$nivel == "basica", ]), f(x[x$nivel == "basica", ]),
      f(v[v$nivel == "media", ]), f(x[x$nivel == "media", ]), "\n")
}

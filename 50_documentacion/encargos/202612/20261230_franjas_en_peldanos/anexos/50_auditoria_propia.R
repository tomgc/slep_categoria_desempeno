# Uso: Rscript --no-init-file 50_auditoria_propia.R <motor antes> <motor nuevo> <trayectorias antes> <trayectorias nueva>
# Auditoria de la FASE R, por un camino distinto de 50_verificar_datos.R: compara el
# JSON de los datos byte a byte, sin interpretarlo; compara trayectorias.html con los
# colores tapados; y vuelve a calcular las distancias y los contrastes de la decision.
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_auditoria_propia")
leer_todo <- function(ruta) {
  txt <- rawToChar(readBin(ruta, "raw", file.size(ruta)))
  Encoding(txt) <- "UTF-8"
  txt
}
abrir <- function(ruta) {
  txt <- leer_todo(ruta)
  m <- regmatches(txt, regexpr('atob\\("[A-Za-z0-9+/=]+"\\)', txt))
  stopifnot("un bloque de datos" = length(m) == 1)
  js <- rawToChar(memDecompress(jsonlite::base64_dec(substr(m, 7, nchar(m) - 2)), type = "gzip"))
  Encoding(js) <- "UTF-8"
  fecha <- '"fecha_generacion":(\\[)?"[^"]*"(\\])?'
  color <- '"cat_colors":\\{[^}]*\\}'
  list(resto = sub(color, "", sub(fecha, "", js)), colores = regmatches(js, gregexpr(color, js))[[1]])
}
a <- commandArgs(TRUE)
x <- abrir(a[1]); y <- abrir(a[2])
cat(sprintf("json iguales sin fecha ni colores %s | bytes %d y %d | bloques de colores %d y %d\n",
            identical(x$resto, y$resto), nchar(x$resto, "bytes"), nchar(y$resto, "bytes"),
            length(x$colores), length(y$colores)))
hexa <- "#[0-9A-Fa-f]{6}\\b"
t1 <- leer_todo(a[3]); t2 <- leer_todo(a[4])
h1 <- regmatches(t1, gregexpr(hexa, t1))[[1]]; h2 <- regmatches(t2, gregexpr(hexa, t2))[[1]]
cat(sprintf("trayectorias iguales con los colores tapados %s | colores distintos %s\n",
            identical(gsub(hexa, "#", t1), gsub(hexa, "#", t2)),
            if (length(h1) == length(h2)) sum(h1 != h2) else "otra cantidad"))

# --- Colores: OKLab x 100 y daltonismo de Machado (2009), severidad 1 ---
lin <- function(h) {
  v <- grDevices::col2rgb(h)[, 1] / 255
  ifelse(v <= 0.04045, v / 12.92, ((v + 0.055) / 1.055)^2.4)
}
oklab <- function(r) {
  m1 <- matrix(c(0.4122214708, 0.5363325363, 0.0514459929, 0.2119034982, 0.6806995451, 0.1073969566,
                 0.0883024619, 0.2817188376, 0.6299787005), 3, byrow = TRUE)
  m2 <- matrix(c(0.2104542553, 0.7936177850, -0.0040720468, 1.9779984951, -2.4285922050, 0.4505937099,
                 0.0259040371, 0.7827717662, -0.8086757660), 3, byrow = TRUE)
  as.vector(m2 %*% (pmax(as.vector(m1 %*% r), 0)^(1 / 3)))
}
VISION <- list(
  normal = diag(3),
  protan = matrix(c(0.152286, 1.052583, -0.204868, 0.114503, 0.786281, 0.099216, -0.003882, -0.048116, 1.051998), 3, byrow = TRUE),
  deutan = matrix(c(0.367322, 0.860646, -0.227968, 0.280085, 0.672501, 0.047413, -0.011820, 0.042940, 0.968881), 3, byrow = TRUE),
  tritan = matrix(c(1.255528, -0.076749, -0.178779, -0.078411, 0.930809, 0.147602, 0.004733, 0.691367, 0.303900), 3, byrow = TRUE))
menor <- function(p, m) {
  k <- lapply(p, \(h) oklab(pmin(pmax(as.vector(m %*% lin(h)), 0), 1)))
  min(vapply(seq_len(length(k) - 1), \(i) 100 * sqrt(sum((k[[i]] - k[[i + 1]])^2)), 0))
}
con_blanco <- function(h) 1.05 / (sum(c(0.2126, 0.7152, 0.0722) * lin(h)) + 0.05)
antes <- c("#D0112D", "#E05D2F", "#2A8FD9", "#0062A0")
marca <- c("#8E1B3F", "#CC6B2C", "#4A90C8", "#0B3F6E")
cabecera <- c("#8E1B3F", "#B0561C", "#2F74AC", "#0B3F6E")
for (v in names(VISION)) cat(sprintf("distancia menor entre vecinos, %s: antes %.1f, ahora %.1f\n",
                                     v, menor(antes, VISION[[v]]), menor(marca, VISION[[v]])))
cat(sprintf("contraste menor con blanco: marcas %.2f, cabeceras %.2f\n",
            min(vapply(marca, con_blanco, 0)), min(vapply(cabecera, con_blanco, 0))))

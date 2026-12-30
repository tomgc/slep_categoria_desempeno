# Uso: Rscript --no-init-file 50_auditoria_propia.R <motor 48bb06e> <motor antes> <motor nuevo>
# Revision de la FASE R con codigo propio: no carga 10_utils/10_alertas.R. Escribe la
# serie de cada establecimiento y nivel como letras (I, B, M, A) desde el parquet
# intermedio y aplica la regla como una expresion regular. Solo imprime conteos.
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_auditoria_propia")
leer <- function(ruta) {
  html <- readLines(ruta, warn = FALSE, encoding = "UTF-8")
  b64 <- sub('.*atob\\("([^"]*)"\\).*', "\\1", grep('Uint8Array.from(atob("', html, fixed = TRUE, value = TRUE))
  js <- rawToChar(memDecompress(jsonlite::base64_dec(b64), type = "gzip")); Encoding(js) <- "UTF-8"
  jsonlite::fromJSON(js, simplifyVector = TRUE)
}
a <- commandArgs(TRUE); previo <- leer(a[1]); antes <- leer(a[2]); nuevo <- leer(a[3])
tabla <- function(d) as.data.frame(d$alertas[-1])
llave <- function(z) paste(z$rbd, z$nivel, sep = "|")
cc <- as.character(nuevo$sleps$rbd[nuevo$sleps$nombre_slep == "Costa Central"])

p <- as.data.frame(arrow::read_parquet(here::here("40_salidas", "intermedios", "categoria_rbd.parquet")))
p$rbd <- as.character(p$rbd); p$anio <- as.integer(p$anio)
letra <- c("INSUFICIENTE" = "I", "MEDIO-BAJO" = "B", "MEDIO" = "M", "ALTO" = "A")
p$l <- unname(letra[p$categoria]); p <- p[!is.na(p$l) & !p$provisorio, ]
p <- p[order(p$anio), ]; k <- paste(p$rbd, p$nivel, sep = "|")
s <- tapply(p$l, k, paste, collapse = ""); en2026 <- k[p$anio == 2026L]
s26 <- s[names(s) %in% en2026]                       # evaluados en el corte
nunca <- names(s26)[grepl("^[IB]{2,}BB$", s26)]      # la regla nueva
siempre <- names(s26)[grepl("^B{4,}$", s26)]         # la regla anterior
N <- tabla(nuevo); V <- tabla(antes)
con <- function(z, que) llave(z)[!is.na(z$alerta) & z$alerta == que]
cat(sprintf("regla propia %d, motor %d, iguales %s | regla anterior %d, motor antes %d, iguales %s\n",
            length(nunca), length(con(N, "sin_superar_medio_bajo")), setequal(nunca, con(N, "sin_superar_medio_bajo")),
            length(siempre), length(con(V, "medio_bajo_sostenido")), setequal(siempre, con(V, "medio_bajo_sostenido"))))
nu <- setdiff(nunca, siempre)
cat(sprintf("nuevas: basica %d, media %d, Costa Central %d\n", sum(grepl("basica", nu)), sum(grepl("media", nu)),
            sum(sub("\\|.*", "", nu) %in% cc)))
niv <- c("critica", "alta", "seguimiento")
av <- c("salio_insuficiente", "mejor_categoria", "ascenso_sostenido", "alto_sostenido")
cuenta <- function(z) c(table(factor(z$prioridad, niv)), alertas = sum(!is.na(z$alerta)),
                        table(factor(z$avance, av)), avances = sum(!is.na(z$avance)))
P <- tabla(previo)
print(cbind(pais_48bb06e = cuenta(P), pais_antes = cuenta(V), pais_nuevo = cuenta(N),
            cc_48bb06e = cuenta(P[P$rbd %in% cc, ]), cc_antes = cuenta(V[V$rbd %in% cc, ]), cc_nuevo = cuenta(N[N$rbd %in% cc, ])))
prev <- sub(".$", "", s26); cayo <- grepl("I$", s26); nv <- sub(".*\\|", "", names(s26))
g <- list(nunca = "^[IB]{2,}B$", siempre = "^B{3,}$", con_insuf = "^(?=.*I)[IB]{2,}B$",
          supero = "^(?=.*[MA]).{2,}B$", supero_con_insuf = "^(?=.*I)(?=.*[MA]).{2,}B$")
for (x in names(g)) for (n in c("basica", "media")) {
  q <- nv == n & grepl(g[[x]], prev, perl = TRUE)
  cat(sprintf("%s %s: %d de %d (%.1f%%)\n", x, n, sum(q & cayo), sum(q), 100 * mean(cayo[q])))
}
# Alternativa descartada: siguen en Medio-Bajo, con un Insuficiente y un Medio o Alto antes, sin alerta.
alt <- names(s26)[grepl("^(?=.*I)(?=.*[MA]).{2,}BB$", s26, perl = TRUE)]
cat(sprintf("alternativa descartada: %d filas, sin alerta %d\n", length(alt), sum(alt %in% llave(N)[is.na(N$alerta) & is.na(N$avance)])))

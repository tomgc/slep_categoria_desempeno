# =============================================================================
# 50_verificar_publicado.R - Que cambio entre lo publicado antes y ahora
# -----------------------------------------------------------------------------
# Compara el motor y la vista de trayectorias de antes del encargo con los
# regenerados, bloque por bloque, y exige que cambie solo lo previsto: 2026 en
# todo el pais y cinco comunas fuera de cuatro SLEP. No usa codigo del pipeline.
# Uso: Rscript --no-init-file 50_verificar_publicado.R <motor_antes> <motor_ahora>
#      <vista_antes> <vista_ahora>. Codigo 0 si todo es lo previsto; con una
#      diferencia no prevista, la nombra y termina en 1.
# =============================================================================
source(file.path("10_utils", "10_locale.R")); asegurar_locale_utf8("50_verificar_publicado")
a <- commandArgs(TRUE); stopifnot(length(a) == 4L, all(file.exists(a)))
CUATRO <- c("201", "602", "1308", "1316"); CINCO <- c("2102", "2103", "6115", "13120", "13605")
OCHO <- c("501", "502", "503", "504", "505", "506", "508", "509")
fallas <- character(0)
exige <- function(nombre, ok) if (!isTRUE(ok)) fallas <<- c(fallas, nombre)
leer <- function(f) {
  l <- grep('Uint8Array.from(atob("', readLines(f, warn = FALSE, encoding = "UTF-8"), fixed = TRUE, value = TRUE)
  stopifnot(length(l) == 1L)
  j <- rawToChar(memDecompress(jsonlite::base64_dec(sub('.*atob\\("([^"]*)"\\).*', "\\1", l)), type = "gzip"))
  Encoding(j) <- "UTF-8"; jsonlite::fromJSON(j, simplifyVector = TRUE)
}
vieja <- leer(a[1]); nueva <- leer(a[2])
# Un bloque columnar como tabla de texto: llave -> resto de la fila.
filas <- function(b, llave) {
  d <- as.data.frame(b[setdiff(names(b), "rows")], stringsAsFactors = FALSE)
  d[] <- lapply(d, function(x) ifelse(is.na(x), "", as.character(x)))
  stopifnot(nrow(d) == b$rows)
  stats::setNames(do.call(paste, c(d, sep = "|")), do.call(paste, c(d[llave], sep = "|")))
}
iguales <- function(x, y) length(x) == length(y) && all(names(x) %in% names(y)) && all(x == y[names(x)])
for (k in c("regiones", "comunas", "establecimientos", "matricula")) exige(paste("bloque", k), identical(vieja[[k]], nueva[[k]]))
m <- setdiff(names(vieja$meta), c("fecha_generacion", "anio_vigente", "cobertura_parcial"))
exige("meta", identical(vieja$meta[m], nueva$meta[m]) && nueva$meta$anio_vigente == 2026L && length(nueva$meta$cobertura_parcial) == 0L)
# Categoria por establecimiento: lo de antes, igual; lo nuevo, solo 2026.
L <- c("rbd", "nivel", "anio"); rv <- filas(vieja$rbd, L); rn <- filas(nueva$rbd, L)
mas <- setdiff(names(rn), names(rv))
exige("categoria por establecimiento ya publicada", all(names(rv) %in% names(rn)) && all(rv == rn[names(rv)]))
exige("filas nuevas fuera de 2026", all(endsWith(mas, "|2026")))
# Distribuciones y sin categoria por territorio.
cambian <- character(0)
for (k in c("territorial", "sin_vigente")) {
  L <- c("tipo_entidad", "cod_entidad", "nivel", "anio", if (k == "territorial") "categoria" else "motivo")
  v <- filas(vieja[[k]], L); n <- filas(nueva[[k]], L)
  todas <- union(names(v), names(n)); p <- do.call(rbind, strsplit(todas, "|", fixed = TRUE))
  dist <- is.na(v[todas]) | is.na(n[todas]) | v[todas] != n[todas]
  previsto <- (p[, 4] == "2026" & !(p[, 1] == "slep" & p[, 2] %in% OCHO)) | (p[, 1] == "slep" & p[, 2] %in% CUATRO)
  exige(paste(k, "fuera de lo previsto"), !any(dist & !previsto))
  cambian <- union(cambian, unique(p[dist & p[, 1] == "slep" & p[, 4] != "2026", 2]))
}
exige("SLEP con cifras 2016-2019 distintas", setequal(cambian, CUATRO))
# Cada distribucion publicada, recontada desde los establecimientos del mismo JSON.
b <- as.data.frame(nueva$rbd[c("rbd", "nivel", "anio", "categoria", "cod_com_rbd", "cod_reg_rbd")], stringsAsFactors = FALSE)
b <- b[b$categoria != "s/i", ]
j <- nueva$sleps$cod_slep[match(b$rbd, nueva$sleps$rbd)]
cuenta <- function(tipo, cod) { ok <- !is.na(cod); table(paste(tipo, cod, b$nivel, b$anio, b$categoria, sep = "|")[ok]) }
r <- c(cuenta("nacional", rep("0", nrow(b))), cuenta("comuna", b$cod_com_rbd), cuenta("region", b$cod_reg_rbd), cuenta("slep", j))
u <- nueva$territorial; k <- paste(u$tipo_entidad, u$cod_entidad, u$nivel, u$anio, u$categoria, sep = "|")
x <- as.integer(r[k]); x[is.na(x)] <- 0L
total <- stats::ave(u$n_ee, u$tipo_entidad, u$cod_entidad, u$nivel, u$anio, FUN = sum)
exige("distribucion distinta del reconteo", !anyDuplicated(nueva$sleps$rbd) && all(names(r) %in% k) && all(x == u$n_ee) && all(total == u$n_categorizados))
# Catalogo de SLEP: salen las cinco comunas y no entra nada.
sv <- do.call(paste, c(vieja$sleps, sep = "|")); sn <- do.call(paste, c(nueva$sleps, sep = "|"))
salen <- vieja$sleps[!sv %in% sn, ]
exige("catalogo de SLEP", all(sn %in% sv) && setequal(salen$cod_com_rbd, CINCO))
# Alertas ya publicadas, iguales.
L <- c("rbd", "nivel", "anio"); av <- filas(vieja$alertas, L); an <- filas(nueva$alertas, L)
exige("avances y alertas ya publicados", all(names(av) %in% names(an)) && all(av == an[names(av)]))
exige("avances y alertas de 2026 completos", length(an) == sum(nueva$rbd$anio == 2026L))
# Vista de trayectorias.
vista <- function(f) {
  l <- grep("^var DATA = ", readLines(f, warn = FALSE, encoding = "UTF-8"), value = TRUE); stopifnot(length(l) == 1L)
  D <- jsonlite::fromJSON(sub(";\\s*$", "", sub("^var DATA = ", "", l)), simplifyVector = FALSE)
  f1 <- function(cod, x) { u <- lapply(x[c("nivel", "anio", "n", "alto", "medio", "mb", "insuf")], unlist)
    if (length(u$nivel) == 0) return(NULL)
    stats::setNames(do.call(paste, c(u[-(1:2)], sep = "|")), paste(cod, u$nivel, u$anio, sep = "|")) }
  c(unlist(lapply(D$sleps, function(s) f1(s$cod, s))), f1("ref", D$referente))
}
v <- vista(a[3]); n <- vista(a[4]); todas <- union(names(v), names(n)); p <- do.call(rbind, strsplit(todas, "|", fixed = TRUE))
dist <- is.na(v[todas]) | is.na(n[todas]) | v[todas] != n[todas]
exige("vista fuera de lo previsto", !any(dist & !(p[, 1] %in% c(CUATRO, "ref") | (p[, 3] == "2026" & !p[, 1] %in% OCHO))))
ref <- function(x, k) as.integer(sub("\\|.*$", "", x[[k]]))
if (length(fallas) > 0) { cat("NO PREVISTO:", paste(fallas, collapse = "; "), "\n"); quit(status = 1) }
cat(sprintf("filas 2026 nuevas %d | SLEP con otras cifras 2016-2019 %d | establecimientos fuera de un SLEP %d | alertas %d a %d | celdas recontadas %d | referente 2019 basica %d a %d, media %d a %d | no previsto 0\n",
            length(mas), length(cambian), nrow(salen), length(av), length(an), length(k),
            ref(v, "ref|basica|2019"), ref(n, "ref|basica|2019"), ref(v, "ref|media|2019"), ref(n, "ref|media|2019")))

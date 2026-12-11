# tests/test_trayectorias.R
# ----------------------------------------------------------------------------
# Prueba de la vista de trayectorias (paso 35, sesion 35), en cuatro partes:
#   1. Publicacion: docs/trayectorias.html y 40_salidas/trayectorias.html
#      existen, no les queda ningun placeholder y difieren solo en el enlace
#      de vuelta al motor (index.html y motor_categoria.html).
#   2. Cifras: el bloque DATA publicado es identico a un recalculo propio,
#      con R base, desde los parquet intermedios (40_salidas/intermedios/):
#      conteo de establecimientos por SLEP (y por el referente municipal),
#      nivel y anio, en las cuatro categorias, sin s/i; y n es su suma. Las
#      filas de cada SLEP coinciden ademas con categoria_territorial.parquet
#      (tipo slep), que calcula el paso 32 con otro codigo.
#   3. Cobertura: en cada anio de COBERTURA_PARCIAL solo tienen filas los
#      SLEP declarados, el referente no lo tiene y el bloque cobertura del
#      JSON repite esa lista.
#   4. Catalogo: los anios por nivel son los de las filas publicadas y la
#      region inicial es la del SLEP propio (503).
# Con un argumento, lee las dos copias desde esa carpeta (<carpeta>/docs y
# <carpeta>/40_salidas) en lugar de la raiz: es la forma de calibrarla con una
# salida plantada.
# Termina con stop() ante la primera discrepancia; si todo pasa imprime
# "=== TRAYECTORIAS OK: <s> SLEP, <f> filas, referente <r> filas, enlaces 2 ===".
# Corre dentro de local(): con source() no deja objetos en el entorno global.
#
# Uso, desde la raiz del repositorio:
#   Rscript --no-init-file tests/test_trayectorias.R
# ----------------------------------------------------------------------------

library(here)
local({
source(here::here("10_utils", "10_configuracion.R"), local = TRUE)

# --- 1. Publicacion -----------------------------------------------------------
base <- commandArgs(TRUE)[1]
leer <- function(carpeta, archivo) {
  ruta <- if (is.na(base)) here::here(carpeta, archivo) else file.path(base, carpeta, archivo)
  if (!file.exists(ruta)) stop("No existe ", carpeta, "/", archivo, ".", call. = FALSE)
  paste(readLines(ruta, encoding = "UTF-8", warn = FALSE), collapse = "\n")
}
pub <- leer("docs", "trayectorias.html")
can <- leer("40_salidas", "trayectorias.html")
for (ph in c("__DATA__", "__ENLACE_MOTOR__")) {
  if (grepl(ph, pub, fixed = TRUE) || grepl(ph, can, fixed = TRUE)) stop("Queda el placeholder ", ph, ".", call. = FALSE)
}
if (!grepl('href="index.html"', pub, fixed = TRUE)) stop("docs/trayectorias.html no enlaza index.html.", call. = FALSE)
if (!grepl('href="motor_categoria.html"', can, fixed = TRUE)) stop("40_salidas/trayectorias.html no enlaza motor_categoria.html.", call. = FALSE)
if (!identical(sub('href="index.html"', 'href="motor_categoria.html"', pub, fixed = TRUE), can)) {
  stop("Las dos copias difieren en algo mas que el enlace al motor.", call. = FALSE)
}

# --- 2. Cifras ----------------------------------------------------------------
lin <- regmatches(pub, regexpr("var DATA = [^\n]*;", pub))
if (length(lin) != 1) stop("No se encontro la linea var DATA del HTML publicado.", call. = FALSE)
D <- jsonlite::fromJSON(sub(";$", "", sub("^var DATA = ", "", lin)), simplifyVector = TRUE)

int <- function(f) as.data.frame(arrow::read_parquet(here::here("40_salidas", "intermedios", f)))
rbd <- int("categoria_rbd.parquet")
rbd <- rbd[rbd$categoria %in% c("INSUFICIENTE", "MEDIO-BAJO", "MEDIO", "ALTO"), c("rbd", "nivel", "anio", "categoria")]
rbd$rbd <- as.character(rbd$rbd)
sl <- unique(int("sleps_chile.parquet")[, c("cod_slep", "rbd")])
sl$rbd <- as.character(sl$rbd); sl$cod_slep <- as.character(sl$cod_slep)
es <- int("establecimientos_chile.parquet")
muni <- setdiff(as.character(es$rbd[as.character(es$cod_depe2) == "1"]), sl$rbd)

contar <- function(df) {
  if (nrow(df) == 0) return(data.frame(nivel = character(), anio = integer(), n = integer(),
                                       alto = integer(), medio = integer(), mb = integer(), insuf = integer()))
  t <- as.data.frame.matrix(table(paste(df$nivel, df$anio, sep = "|"),
                                  factor(df$categoria, c("INSUFICIENTE", "MEDIO-BAJO", "MEDIO", "ALTO"))))
  k <- do.call(rbind, strsplit(rownames(t), "|", fixed = TRUE))
  o <- data.frame(nivel = k[, 1], anio = as.integer(k[, 2]),
                  alto = t$ALTO, medio = t$MEDIO, mb = t$`MEDIO-BAJO`, insuf = t$INSUFICIENTE)
  o$n <- o$alto + o$medio + o$mb + o$insuf
  o[order(o$nivel, o$anio), c("nivel", "anio", "n", "alto", "medio", "mb", "insuf")]
}
como_df <- function(x) {
  if (length(x$nivel) == 0) return(contar(rbd[0, ]))
  o <- data.frame(nivel = x$nivel, anio = as.integer(x$anio), n = as.integer(x$n), alto = as.integer(x$alto),
                  medio = as.integer(x$medio), mb = as.integer(x$mb), insuf = as.integer(x$insuf))
  o[order(o$nivel, o$anio), ]
}
iguales <- function(a, b) { rownames(a) <- NULL; rownames(b) <- NULL; isTRUE(all.equal(a, b, check.attributes = FALSE)) }

# Cobertura parcial, como el paso 32: un anio parcial solo para los SLEP declarados.
parcial <- as.integer(names(COBERTURA_PARCIAL))
vigente <- function(df, cod) {
  if (cod == "ref") return(df[!df$anio %in% parcial, ])
  ok <- vapply(df$anio, function(a) !a %in% parcial || cod %in% as.character(COBERTURA_PARCIAL[[as.character(a)]]), logical(1))
  df[ok, ]
}
ter <- int("categoria_territorial.parquet")
ter <- ter[ter$tipo_entidad == "slep", ]

cods <- sort(unique(sl$cod_slep))
if (!identical(sort(as.character(D$sleps$cod)), cods)) stop("La lista de SLEP del JSON no es la del catalogo.", call. = FALSE)
filas <- 0L
for (i in seq_len(nrow(D$sleps))) {
  s <- D$sleps[i, ]
  pub_i <- como_df(lapply(D$sleps[c("nivel", "anio", "n", "alto", "medio", "mb", "insuf")], `[[`, i))
  ref_i <- vigente(contar(rbd[rbd$rbd %in% sl$rbd[sl$cod_slep == s$cod], ]), s$cod)
  if (!iguales(pub_i, ref_i)) stop("Cifras distintas en el SLEP ", s$cod, ".", call. = FALSE)
  t_i <- ter[ter$cod_entidad == s$cod, ]
  t_n <- unique(t_i[, c("nivel", "anio", "n_categorizados")])
  t_n <- t_n[order(t_n$nivel, t_n$anio), ]
  if (!identical(paste(pub_i$nivel, pub_i$anio, pub_i$n), paste(t_n$nivel, t_n$anio, t_n$n_categorizados))) {
    stop("Las filas del SLEP ", s$cod, " no coinciden con categoria_territorial.", call. = FALSE)
  }
  t_a <- t_i[t_i$categoria == "ALTO", ]
  t_a <- t_a[match(paste(pub_i$nivel, pub_i$anio), paste(t_a$nivel, t_a$anio)), ]
  if (!identical(as.integer(ifelse(is.na(t_a$n_ee), 0L, t_a$n_ee)), pub_i$alto)) {
    stop("Alto del SLEP ", s$cod, " no coincide con categoria_territorial.", call. = FALSE)
  }
  if (any(pub_i$n != pub_i$alto + pub_i$medio + pub_i$mb + pub_i$insuf)) stop("n no es la suma en el SLEP ", s$cod, ".", call. = FALSE)
  filas <- filas + nrow(pub_i)
}
pub_r <- como_df(D$referente)
if (!iguales(pub_r, vigente(contar(rbd[rbd$rbd %in% muni, ]), "ref"))) stop("Cifras distintas en el referente municipal.", call. = FALSE)

# --- 3. Cobertura -------------------------------------------------------------
cob <- D$cobertura
for (a in names(COBERTURA_PARCIAL)) {
  decl <- sort(as.character(COBERTURA_PARCIAL[[a]]))
  con_filas <- D$sleps$cod[vapply(D$sleps$anio, function(x) as.integer(a) %in% x, logical(1))]
  if (!all(con_filas %in% decl)) stop("En ", a, " tienen filas SLEP no declarados en COBERTURA_PARCIAL.", call. = FALSE)
  if (as.integer(a) %in% pub_r$anio) stop("En ", a, " el referente tiene filas.", call. = FALSE)
  j <- which(as.integer(cob$anio) == as.integer(a))
  if (length(j) != 1 || !identical(sort(as.character(unlist(cob$sleps[j]))), decl)) {
    stop("El bloque cobertura del JSON no repite COBERTURA_PARCIAL para ", a, ".", call. = FALSE)
  }
}
if (length(COBERTURA_PARCIAL) == 0 && length(cob) > 0) stop("El JSON trae cobertura parcial con la lista vacia.", call. = FALSE)

# --- 4. Catalogo --------------------------------------------------------------
for (nv in c("basica", "media")) {
  todos <- c(unlist(D$sleps$anio)[unlist(D$sleps$nivel) == nv], pub_r$anio[pub_r$nivel == nv])
  if (!identical(as.integer(D$anios_nivel[[nv]]), sort(unique(as.integer(todos))))) {
    stop("Los anios de ", nv, " no son los de las filas publicadas.", call. = FALSE)
  }
}
com <- unique(int("comunas_chile.parquet")[, c("cod_com_rbd", "cod_reg_rbd", "nom_reg_rbd")])
c503 <- unique(as.character(int("sleps_chile.parquet")$cod_com_rbd[as.character(int("sleps_chile.parquet")$cod_slep) == "503"]))
r503 <- unique(com[as.character(com$cod_com_rbd) %in% c503, c("cod_reg_rbd", "nom_reg_rbd")])
if (nrow(r503) != 1 || !identical(as.character(D$region_inicial$cod), as.character(r503$cod_reg_rbd)) ||
    !identical(D$region_inicial$nom, r503$nom_reg_rbd)) {
  stop("La region inicial no es la del SLEP 503.", call. = FALSE)
}

message(sprintf("=== TRAYECTORIAS OK: %d SLEP, %d filas, referente %d filas, enlaces 2 ===",
                nrow(D$sleps), filas, nrow(pub_r)))
})

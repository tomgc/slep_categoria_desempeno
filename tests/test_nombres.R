# =============================================================================
# test_nombres.R - Nombres de establecimientos bien escritos
# -----------------------------------------------------------------------------
# El motor muestra los nombres con la funcion comun del equipo, que nacio en
# slep_ficha_establecimiento (decision del titular, 2026-12-30, pendiente #39).
# Comprueba, sobre docs/index.html:
#   1. Casos fijos, escritos a mano, con el nombre que se tiene que leer.
#   2. Todo nombre publicado es el que escribe la funcion desde su fuente: el
#      nombre del equipo en Costa Central, el directorio oficial en el resto. El
#      mismo nombre va en todos los bloques.
#   3. Ninguna palabra queda en mayusculas sostenidas si no es una sigla de la
#      lista o un numero romano, y solo cambian letras: sin tildes, mayusculas ni
#      signos, el nombre conserva el largo o crece (abreviaturas que se abren).
#   4. En Costa Central, el nombre del equipo se conserva letra por letra, salvo
#      mayusculas.
# Insumos : docs/index.html, 20_insumos/auxiliares/ y 10_utils/.
# Salidas : ninguna.
# Uso     : Rscript --no-init-file tests/test_nombres.R [<html>]
#           (desde la raiz; codigo 0 y "=== NOMBRES OK" si pasa). Con <html>,
#           revisa ese archivo en vez de docs/index.html (calibracion).
# =============================================================================

library(here)
local({
source(here::here("10_utils", "10_locale.R"), local = TRUE)
asegurar_locale_utf8("test_nombres")
source(here::here("10_utils", "10_nombres_canonico.R"), local = TRUE)
reglas <- leer_reglas_nombres(here::here("10_utils", "10_reglas_nombres.yml"))
falla <- function(...) stop(sprintf(...), call. = FALSE)

arg <- commandArgs(TRUE)
ruta_html <- if (length(arg) >= 1) arg[1] else here::here("docs", "index.html")
html <- readLines(ruta_html, warn = FALSE, encoding = "UTF-8")
linea <- grep('Uint8Array.from(atob("', html, fixed = TRUE, value = TRUE)
if (length(linea) != 1) falla("No se encontro el JSON embebido en el HTML.")
js <- rawToChar(memDecompress(jsonlite::base64_dec(sub('.*atob\\("([^"]*)"\\).*', "\\1", linea)), type = "gzip"))
Encoding(js) <- "UTF-8"
j <- jsonlite::fromJSON(js, simplifyVector = TRUE)
pub <- unique(rbind(
  data.frame(rbd = j$establecimientos$rbd, nombre = j$establecimientos$nom_rbd),
  data.frame(rbd = j$sleps$rbd, nombre = j$sleps$nom_rbd),
  data.frame(rbd = j$rbd$rbd, nombre = j$rbd$nom_rbd)
))
pub <- pub[!is.na(pub$nombre), ]
if (anyDuplicated(pub$rbd)) falla("Un establecimiento va con dos nombres: RBD %s.", pub$rbd[anyDuplicated(pub$rbd)])
nombre <- stats::setNames(pub$nombre, pub$rbd)

# --- 1. Casos fijos -----------------------------------------------------------
FIJOS <- c("2749" = "Colegio Los Conquistadores", "2801" = "Escuela Monterilla",
           "1678" = "Escuela UNESCO", "1696" = "Escuela B\u{00E1}sica Chorrillos",
           "1728" = "Escuela B\u{00E1}sica Luisa Nieto de Hamel",
           "12332" = "Liceo Polit\u{00E9}cnico de Conc\u{00F3}n")
for (k in names(FIJOS)) if (!identical(unname(nombre[k]), FIJOS[[k]])) {
  falla("RBD %s: se esperaba «%s» y dice «%s».", k, FIJOS[[k]], nombre[k])
}

# --- 2. Todos, desde su fuente ------------------------------------------------
aux <- here::here("20_insumos", "auxiliares")
dir <- utils::read.csv2(file.path(aux, "directorio_oficial_ee_publico.csv"), colClasses = "character",
                        fileEncoding = "UTF-8-BOM", quote = "\"", check.names = FALSE)
com <- readxl::read_excel(file.path(aux, "20261126_directorio_slep_total_comuna.xlsx"), sheet = "Sheet 1", col_types = "text")
cc <- readxl::read_excel(file.path(aux, "caracterizacion_establecimientos.xlsx"), sheet = "Datos oficiales SLEP CC", col_types = "text")
i <- match(pub$rbd, dir$RBD)
if (anyNA(i)) falla("%d publicados no estan en el directorio oficial.", sum(is.na(i)))
fuente <- dir$NOM_RBD[i]
propia <- com$nom_comuna_formato[match(dir$COD_COM_RBD[i], com$cod_com_rbd)]
k <- match(pub$rbd, cc$RBD)
fuente[!is.na(k)] <- cc[["Nombre del establecimiento"]][k[!is.na(k)]]
esperado <- normalizar_nombre_establecimiento(fuente, reglas = reglas, comuna_propia = propia)
mal <- which(pub$nombre != esperado$nombre)
if (length(mal) > 0) falla("%d nombres no son los de la funcion; el primero, RBD %s: «%s» y no «%s».",
                           length(mal), pub$rbd[mal[1]], pub$nombre[mal[1]], esperado$nombre[mal[1]])

# --- 3. Mayusculas y letras ----------------------------------------------------
MAY <- "A-Z\u{00C1}\u{00C9}\u{00CD}\u{00D3}\u{00DA}\u{00DC}\u{00D1}"
palabras <- regmatches(pub$nombre, gregexpr(sprintf("(?<![%sa-z])[%s]{4,}(?![a-z])", MAY, MAY), pub$nombre, perl = TRUE))
sostenidas <- setdiff(unlist(palabras), reglas$siglas)
sostenidas <- sostenidas[!grepl("^[IVXLC]+$", sostenidas)]
if (length(sostenidas) > 0) falla("Palabras en mayusculas que no son sigla: %s.", paste(utils::head(sostenidas, 5), collapse = ", "))
if (length(unlist(palabras)) == 0) falla("La busqueda de mayusculas no encontro ni las siglas: no sirve de control.")
llano <- function(x) gsub("[^a-z0-9]", "", tolower(chartr(LETRAS_CON_TILDE, LETRAS_SIN_TILDE, x)))
sin_num <- gsub("(?i)\\b(NUM|NRO)[. ]*(?=[0-9])", "", fuente, perl = TRUE)  # «NRO 2» pasa a «N° 2»
corto <- which(nchar(llano(pub$nombre)) < nchar(llano(sin_num)))
if (length(corto) > 0) falla("%d nombres pierden letras; el primero, RBD %s: «%s» desde «%s».", length(corto),
                             pub$rbd[corto[1]], pub$nombre[corto[1]], fuente[corto[1]])

# --- 4. Costa Central ----------------------------------------------------------
del_equipo <- !is.na(k)
otro <- which(del_equipo & tolower(pub$nombre) != tolower(fuente))
if (sum(del_equipo) == 0 || length(otro) > 0) falla("Costa Central: %d nombres del equipo cambian mas que las mayusculas.", length(otro))

cat(sprintf("=== NOMBRES OK: %d casos; %d establecimientos, %d con el nombre del equipo; %d por revisar en la funcion comun ===\n",
            length(FIJOS), nrow(pub), sum(del_equipo), sum(esperado$nombre_revisar)))
})

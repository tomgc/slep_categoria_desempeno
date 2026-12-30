# =============================================================================
# 10_nombres_canonico.R
# -----------------------------------------------------------------------------
# Propósito: escribir bien los nombres de establecimiento que el Mineduc publica
#            en mayúsculas, sin tildes o con letras rotas: «ESC. BASICA NI@OS»
#            queda «Escuela Básica Niños». Las siglas siguen en mayúsculas.
# Contrato : la fuente vive en herramientas_dev/compartido/datos/, con sus listas
#            en 10_reglas_nombres.yml. Las dos se copian IDÉNTICAS a 10_utils/ de
#            cada proyecto y nunca se editan por proyecto.
# Origen   : 10_utils/10_funciones_nombres.R de slep_ficha_establecimiento, en
#            77c3350. Las reglas R1 a R15 las aprobó el titular entre el
#            2026-11-03 y el 2026-12-29, y están en
#            20261103_decision_reglas_nombres.md de ese proyecto.
#
# Uso:
#   reglas <- leer_reglas_nombres(here::here("10_utils", "10_reglas_nombres.yml"))
#   normalizar_nombre_establecimiento(x, reglas = reglas)$nombre
#
# El nombre de la fuente se conserva aparte: esta función es para lo que se
# muestra. Los lugares se cruzan por código, nunca por nombre.
#
# Sin efectos al cargarse. Desde aquí, todo carácter fuera de ASCII va como
# escape con llaves, igual que en el original.
# =============================================================================

# Letras con tilde o dieresis y su forma sin tilde (para comparar).
LETRAS_CON_TILDE <- paste0("\u{00C1}\u{00C9}\u{00CD}\u{00D3}\u{00DA}\u{00DC}\u{00D1}",
                           "\u{00E1}\u{00E9}\u{00ED}\u{00F3}\u{00FA}\u{00FC}\u{00F1}")
LETRAS_SIN_TILDE <- "AEIOUUNaeiouun"
# Vocales con acento grave, que el espanol no usa: solo se comparan (D1 y R13
# escriben la forma correcta de las palabras que conocen).
VOCALES_GRAVES <- "\u{00C0}\u{00C8}\u{00CC}\u{00D2}\u{00D9}\u{00E0}\u{00E8}\u{00EC}\u{00F2}\u{00F9}"

# R12: todo caracter fuera de este conjunto marca el nombre para revision
# (tambien un numero impar de comillas dobles).
RX_NOMBRE_REVISAR <- paste0("[^A-Za-z0-9 ", LETRAS_CON_TILDE, ".,;:()/'\"\u{00B0}&!-]")

# R2: caracteres de Windows-1252 que no estan en Latin-1, con su byte.
CODIGO_1252 <- c(0x20AC, 0x201A, 0x0192, 0x201E, 0x2026, 0x2020, 0x2021, 0x02C6, 0x2030, 0x0160, 0x2039, 0x0152, 0x017D,
                 0x2018, 0x2019, 0x201C, 0x201D, 0x2022, 0x2013, 0x2014, 0x02DC, 0x2122, 0x0161, 0x203A, 0x0153, 0x017E,
                 0x0178)
BYTE_1252 <- c(0x80, 0x82:0x8C, 0x8E, 0x91:0x9C, 0x9E, 0x9F)

# R8: signos con que la fuente guardo el de numero (grados, ordinales y sus
# formas en otra pagina de codigos).
SIGNO_NUMERO <- "\u{00B0}\u{00BA}\u{00AA}\u{00A6}\u{2551}\u{00AC}\u{00A7}\u{2591}\u{00BC}\u{00F8}\u{00D5}+_"

# R15: variantes de O'Higgins en el nombre ya normalizado (o Higgins,
# Ohiggins, O^higgins, O+higgins y O con U+00A6, U+00BF o U+2510); el
# apostrofo no esta en la clase, asi que O'Higgins no calza.
RX_O_HIGGINS <- "(?i)(?<!\\p{L})o[ \u{00A6}^+\u{00BF}\u{2510}]?higgins(?!\\p{L})"

#' Lee las listas cerradas de las reglas de nombres
#'
#' @param ruta Ruta de 10_reglas_nombres.yml.
#' @return Lista con preposiciones, preposiciones_articulo, articulos,
#'   abreviaturas (vector con nombre: abreviatura -> expansion), siglas,
#'   tildes, signos (vector con nombre: letra -> signos que la reemplazan,
#'   juntos), palabras (vector con nombre: forma danada -> forma correcta) y
#'   comunas, en ese orden.
leer_reglas_nombres <- function(ruta) {
  r <- yaml::read_yaml(ruta)
  claves <- c("preposiciones", "preposiciones_articulo", "articulos", "abreviaturas", "siglas", "tildes", "signos_ajenos",
              "palabras_danadas", "comunas")
  if (!all(claves %in% names(r))) {
    stop("El YAML de reglas de nombres no trae todas sus listas.", call. = FALSE)
  }
  reglas <- list(
    preposiciones = as.character(unlist(r$preposiciones)),
    preposiciones_articulo = as.character(unlist(r$preposiciones_articulo)),
    articulos = as.character(unlist(r$articulos)),
    abreviaturas = unlist(r$abreviaturas),
    siglas = as.character(unlist(r$siglas)),
    tildes = as.character(unlist(r$tildes)),
    signos = vapply(r$signos_ajenos, function(x) paste(unlist(x), collapse = ""), character(1)),
    palabras = unlist(r$palabras_danadas),
    comunas = as.character(unlist(r$comunas))
  )
  if (anyDuplicated(unlist(strsplit(reglas$signos, "")))) stop("Un signo ajeno reemplaza a dos letras.", call. = FALSE)
  if (!is.character(reglas$abreviaturas) || is.null(names(reglas$abreviaturas)) ||
      any(!nzchar(names(reglas$abreviaturas)))) {
    stop("Las abreviaturas del YAML no son pares abreviatura -> expansion.", call. = FALSE)
  }
  if (!all(reglas$preposiciones_articulo %in% reglas$preposiciones)) {
    stop("preposiciones_articulo no es subconjunto de preposiciones.", call. = FALSE)
  }
  reglas
}

# Mayusculas sin tilde, misma cantidad de caracteres (para comparar).
.clave_nombre <- function(x) {
  toupper(chartr(paste0(LETRAS_CON_TILDE, VOCALES_GRAVES), paste0(LETRAS_SIN_TILDE, "AEIOUaeiou"), x))
}

# R1.
.colapsar_espacios <- function(x) gsub("\\s+", " ", trimws(x))

# Pasa a mayusculas cada coincidencia de un patron.
.mayus_coincidencias <- function(x, patron) {
  m <- gregexpr(patron, x, perl = TRUE)
  regmatches(x, m) <- lapply(regmatches(x, m), toupper)
  x
}

# R2: deshace la doble codificacion (UTF-8 leido como Latin-1 o Windows-1252),
# secuencia por secuencia y las veces que haga falta: en 2013 viene hasta tres
# veces. Una secuencia parte con A circunfleja o A tilde; desde la segunda
# vuelta tambien con la primera letra de un caracter de Windows-1252, si lo que
# sigue es un caracter de control (una comilla de verdad no lo es).
.deshacer_doble <- function(s) {
  p <- utf8ToInt(s)
  repeat {
    b <- p
    k <- match(p, CODIGO_1252)
    b[!is.na(k)] <- BYTE_1252[k[!is.na(k)]]
    n <- length(p)
    sigue <- function(i) i <= n && b[i] >= 0x80 && b[i] <= 0xBF
    control <- function(i) i <= n && p[i] >= 0x80 && p[i] <= 0x9F
    sale <- integer(0)
    i <- 1L
    cambio <- FALSE
    while (i <= n) {
      if (sigue(i + 1L) && (p[i] %in% c(0xC2, 0xC3) || (p[i] %in% c(0xC5, 0xC6, 0xCB) && control(i + 1L)))) {
        sale <- c(sale, (p[i] - 0xC0) * 64 + b[i + 1L] - 0x80)
        i <- i + 2L
        cambio <- TRUE
      } else if (p[i] == 0xE2 && control(i + 1L) && sigue(i + 2L)) {
        sale <- c(sale, 0x2000 + (b[i + 1L] - 0x80) * 64 + b[i + 2L] - 0x80)
        i <- i + 3L
        cambio <- TRUE
      } else {
        sale <- c(sale, p[i])
        i <- i + 1L
      }
    }
    if (!cambio) return(intToUtf8(p))
    p <- sale
  }
}

# R2b: letras que la fuente guardo con otra pagina de codigos. Primero las
# palabras danadas de la lista cerrada (las que un signo solo no resuelve) y
# despues los signos ajenos que estan junto a una letra. Al comienzo de una
# palabra no cuentan U+00A1, que ahi abre una exclamacion, ni un signo que
# sigue a un numero.
.reparar_letras <- function(v, reglas) {
  for (k in names(reglas$palabras)) {
    v <- gsub(paste0("(?i)(?<![\\p{L}@_])\\Q", k, "\\E(?![\\p{L}@_])"), reglas$palabras[[k]], v, perl = TRUE)
  }
  for (k in names(reglas$signos)) {
    clase <- paste0("[", reglas$signos[[k]], "]")
    v <- gsub(paste0("(?<=\\p{L})", clase, "|(?<![0-9])(?!\u{00A1})", clase, "(?=\\p{L})"), k, v, perl = TRUE)
  }
  v
}

# D2 bis: expansion de la lista cerrada, la mas larga primero.
.expandir_abreviaturas <- function(x, abreviaturas) {
  a <- names(abreviaturas)
  for (k in order(-nchar(a), a, method = "radix")) {
    x <- gsub(paste0("(?<![^ .(])\\Q", a[k], "\\E"), paste0(abreviaturas[[k]], " "), x, perl = TRUE)
  }
  x
}

# R4 y R5 sobre las palabras de un nombre.
.minusculas_funcion <- function(p, reglas) {
  if (length(p) == 0L) return("")
  low <- tolower(p)
  for (i in seq_along(p)) {
    if (i > 1L && low[i] %in% reglas$preposiciones) p[i] <- low[i]
  }
  for (i in which(low %in% reglas$articulos)) {
    despues_de_preposicion <- i > 1L && low[i - 1L] %in% reglas$preposiciones_articulo
    p[i] <- if (despues_de_preposicion) low[i] else paste0(toupper(substr(low[i], 1L, 1L)), substring(low[i], 2L))
  }
  paste(p, collapse = " ")
}

# D1: forma acentuada de las palabras del diccionario.
.aplicar_tildes <- function(x, tildes) {
  claves <- .clave_nombre(tildes)
  m <- gregexpr("\\p{L}+", x, perl = TRUE)
  regmatches(x, m) <- lapply(regmatches(x, m), function(w) {
    k <- match(.clave_nombre(w), claves)
    for (i in which(!is.na(k))) {
      d <- tildes[k[i]]
      w[i] <- if (nchar(w[i]) > 1L && w[i] == toupper(w[i])) toupper(d)
              else if (substr(w[i], 1L, 1L) == toupper(substr(w[i], 1L, 1L))) d
              else tolower(d)
    }
    w
  })
  x
}

# R13: nombres de comuna escritos como en el listado.
.escribir_comunas <- function(x, comunas) {
  comunas <- unique(comunas[!is.na(comunas)])
  if (length(comunas) == 0L) return(x)
  comunas <- comunas[order(-nchar(comunas), comunas, method = "radix")]
  claves <- .clave_nombre(comunas)
  if (anyDuplicated(claves)) stop("Dos comunas del listado comparten su forma sin tildes.", call. = FALSE)
  patron <- paste0("(?<!\\p{L})(?:", paste0("\\Q", claves, "\\E", collapse = "|"), ")(?!\\p{L})")
  k <- .clave_nombre(x)
  m <- gregexpr(patron, k, perl = TRUE)
  for (i in which(vapply(m, function(z) z[1] > 0L, logical(1)))) {
    ini <- as.integer(m[[i]])
    fin <- ini + attr(m[[i]], "match.length") - 1L
    for (j in rev(seq_along(ini))) {
      comuna <- comunas[match(substr(k[i], ini[j], fin[j]), claves)]
      x[i] <- paste0(substr(x[i], 1L, ini[j] - 1L), comuna, substring(x[i], fin[j] + 1L))
    }
  }
  x
}

# R13b: el articulo de una comuna del listado que va tras una preposicion de
# preposiciones_articulo queda en minuscula si esa comuna no es la del propio
# establecimiento (comparadas sin tildes ni mayusculas); alusion por alusion.
.articulo_comuna_ajena <- function(x, comunas, reglas, comuna_propia) {
  comunas <- unique(comunas[!is.na(comunas)])
  art <- comunas[tolower(sub(" .*$", "", comunas)) %in% reglas$articulos]
  if (length(art) == 0L) return(x)
  art <- art[order(-nchar(art), art, method = "radix")]
  patron <- paste0("(?<!\\p{L})(?:", paste0(reglas$preposiciones_articulo, collapse = "|"), ") (",
                   paste0("\\Q", art, "\\E", collapse = "|"), ")(?!\\p{L})")
  m <- gregexpr(patron, x, perl = TRUE)
  for (i in which(!is.na(comuna_propia) & vapply(m, function(z) z[1] > 0L, logical(1)))) {
    ini <- attr(m[[i]], "capture.start")[, 1L]
    lar <- attr(m[[i]], "capture.length")[, 1L]
    for (j in seq_along(ini)) {
      if (.clave_nombre(substr(x[i], ini[j], ini[j] + lar[j] - 1L)) != .clave_nombre(comuna_propia[i])) {
        substr(x[i], ini[j], ini[j]) <- tolower(substr(x[i], ini[j], ini[j]))
      }
    }
  }
  x
}

#' Normaliza nombres de establecimiento (reglas R1 a R15, con R2b)
#'
#' @param x Vector character con los nombres de la fuente.
#' @param comunas Vector character con los nombres de comuna bien escritos. Si no
#'   se indica, las 346 de la lista de reglas.
#' @param reglas Lista de leer_reglas_nombres().
#' @param comuna_propia NULL (sin R13b) o vector character del largo de x con la
#'   comuna de cada establecimiento, escrita como en esa lista; NA en un elemento omite R13b en ese elemento.
#' @return data.frame con nombre, nombre_reparado y nombre_revisar, una fila
#'   por elemento de x (NA da nombre NA y ambas marcas FALSE).
normalizar_nombre_establecimiento <- function(x, comunas = reglas$comunas, reglas, comuna_propia = NULL) {
  x <- as.character(x)
  n <- length(x)
  if (!is.null(comuna_propia)) {
    comuna_propia <- as.character(comuna_propia)
    if (length(comuna_propia) != n) stop("comuna_propia no tiene el largo de x.", call. = FALSE)
  }
  salida <- data.frame(nombre = rep(NA_character_, n), nombre_reparado = rep(FALSE, n),
                       nombre_revisar = rep(FALSE, n), stringsAsFactors = FALSE)
  ok <- !is.na(x)
  if (!any(ok)) return(salida)
  v <- enc2utf8(x[ok])

  # R2: doble codificacion; R2b: letras de otra pagina de codigos.
  antes <- v
  marca <- grepl("[\u{00C2}\u{00C3}]", v, perl = TRUE)
  v[marca] <- vapply(v[marca], .deshacer_doble, character(1), USE.NAMES = FALSE)
  v <- .reparar_letras(v, reglas)
  reparado <- v != antes
  # R7: acento grave o agudo, y sus formas en otra pagina de codigos (U+2524,
  # y U+00A6 o U+00AA entre dos letras, salvo en las abreviaturas de Maria y de
  # Nuestra, que quedan por revisar).
  v <- gsub("(?<=\\p{L})[\u{0060}\u{00B4}\u{2524}](?=\\p{L})", "'", v, perl = TRUE)
  v <- gsub("(?<=\\p{L})(?<!(?<!\\p{L})[MN])[\u{00A6}\u{00AA}](?=\\p{L})", "'", v, perl = TRUE)
  v <- gsub("[\u{0060}\u{00B4}\u{201C}\u{201D}]", "\"", v, perl = TRUE)
  # R1 y D2 bis (con R1 otra vez).
  v <- .colapsar_espacios(v)
  v <- .colapsar_espacios(.expandir_abreviaturas(v, reglas$abreviaturas))
  # R8: signo de numero, tambien repetido, separado de la N o con el numero
  # escrito en letras (N y signo, UNO; no la abreviatura de Nuestra Senora);
  # despues, el signo tras un numero.
  v <- gsub(paste0("(?<![\\p{L}\\p{N}])(?:NRO|NUM|NO|N\\.|N ?[", SIGNO_NUMERO, "]{1,2}\\.?|#|N) ?(?=[0-9])"),
            "N\u{00B0} ", v, perl = TRUE)
  v <- gsub("(?<![\\p{L}\\p{N}])N[\u{00BA}\u{00AA}\u{2551}\u{00AC}](?!\\p{L})(?! ?(?:SRA|SE\u{00D1}ORA|S\\.))",
            "N\u{00B0}", v, perl = TRUE)
  v <- gsub("(?<=[0-9])[\u{00BA}\u{2551}](?!\\p{L})", "\u{00B0}", v, perl = TRUE)
  # R3 y R6: tipo titulo (tras apostrofo, mayuscula solo si sigue otra letra).
  v <- .mayus_coincidencias(tolower(v), "(?<![^ \"(/-])\\p{L}|(?<=')\\p{L}(?=\\p{L})")
  # R4 y R5.
  v <- vapply(strsplit(v, " ", fixed = TRUE), .minusculas_funcion, character(1), reglas = reglas)
  # R10: numeros romanos.
  v <- .mayus_coincidencias(v, "(?<!\\p{L})[ivxIVX]+(?!\\p{L})")
  # R9: letra de la A a la G de un codigo.
  v <- .mayus_coincidencias(v, "(?<!\\p{L})[a-gA-G](?=[- ](?:[0-9]|N\u{00B0}))")
  v <- .mayus_coincidencias(v, "(?<=[0-9]-)[a-gA-G](?!\\p{L})")
  # R11: letras sueltas con punto y siglas sin punto.
  v <- .mayus_coincidencias(v, "(?<!\\p{L})(?:\\p{L}\\.)+\\p{L}?(?!\\p{L})")
  if (length(reglas$siglas) > 0L) {
    v <- .mayus_coincidencias(v, paste0("(?<!\\p{L})(?i:", paste0("\\Q", reglas$siglas, "\\E", collapse = "|"),
                                        ")(?!\\p{L})"))
  }
  # D1: tildes.
  v <- .aplicar_tildes(v, reglas$tildes)
  # R14: -cion y -sion en singular.
  v <- gsub("(?<=\\p{L})ci[o\u{00F2}\u{00EB}]n(?!\\p{L})", "ci\u{00F3}n", v, perl = TRUE)
  v <- gsub("(?<=\\p{L})(?<![sS])sion(?!\\p{L})", "si\u{00F3}n", v, perl = TRUE)
  # R13: comunas.
  v <- .escribir_comunas(v, comunas)
  # R13b: articulo de una comuna ajena tras preposicion, en minuscula.
  if (!is.null(comuna_propia)) v <- .articulo_comuna_ajena(v, comunas, reglas, comuna_propia[ok])
  # R15: O'Higgins.
  v <- gsub(RX_O_HIGGINS, "O'Higgins", v, perl = TRUE)
  # R1 y R12.
  v <- .colapsar_espacios(v)
  salida$nombre[ok] <- v
  salida$nombre_reparado[ok] <- reparado
  salida$nombre_revisar[ok] <- grepl(RX_NOMBRE_REVISAR, v, perl = TRUE) |
    nchar(gsub("[^\"]", "", v)) %% 2L == 1L
  salida
}

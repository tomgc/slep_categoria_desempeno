# =============================================================================
# test_base_nacional_2026.R - La Categoria 2026 publicada contra sus fuentes
# -----------------------------------------------------------------------------
# Compara, por RBD y nivel, la Categoria de Desempeno 2026 que viaja dentro de
# docs/index.html (bloque rbd del JSON embebido) con:
#   1. las dos bases nacionales de la Agencia (20_insumos/cdb_2026.xlsx y
#      cdm_2026.xlsx): mismas filas y misma categoria y motivo;
#   2. las fichas del portal de la Agencia recopiladas en las sesiones 34 y 36
#      para la Region de Valparaiso (_archivo/20261229/20_insumos/).
# La traduccion de etiquetas se escribe aqui, sin usar 10_utils/10_categoria.R:
# es otro camino que el del pipeline. Pendiente #22, sesion 37.
# Insumos : docs/index.html, las dos bases y los dos archivos de fichas.
# Salidas : ninguna.
# Uso     : Rscript --no-init-file tests/test_base_nacional_2026.R [<html>]
#           (desde la raiz; codigo 0 y "=== BASE NACIONAL 2026 OK" si pasa). Con
#           <html>, compara ese archivo en vez de docs/index.html (calibracion).
# =============================================================================

source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("test_base_nacional_2026")

local({
  args <- commandArgs(TRUE)
  ruta_html <- if (length(args) >= 1) args[1] else here::here("docs", "index.html")

  # Etiqueta de la fuente -> "categoria|motivo", sin tildes ni encabezado.
  TRADUCE <- c(
    "ALTO" = "ALTO|", "MEDIO" = "MEDIO|", "MEDIO-BAJO" = "MEDIO-BAJO|",
    "MEDIO-BAJO PROVISORIO (NUEVO)" = "MEDIO-BAJO|", "INSUFICIENTE" = "INSUFICIENTE|",
    "SIN CATEGORIA POR TAMANO" = "s/i|baja_matricula",
    "SIN CATEGORIA POR DATOS FALTANTES" = "s/i|falta_informacion"
  )
  traducir <- function(x, origen) {
    k <- trimws(chartr("\u{00C1}\u{00C9}\u{00CD}\u{00D3}\u{00DA}\u{00D1}", "AEIOUN", x))
    k <- sub("CATEGORIA DE DESEMPENO ", "", k, fixed = TRUE)
    r <- unname(TRADUCE[k])
    if (anyNA(r)) stop(origen, ": etiqueta sin traduccion: ", k[is.na(r)][1], call. = FALSE)
    r
  }

  # Publicado: el JSON embebido.
  html <- readLines(ruta_html, warn = FALSE, encoding = "UTF-8")
  linea <- grep('Uint8Array.from(atob("', html, fixed = TRUE, value = TRUE)
  if (length(linea) != 1) stop("No se encontro el JSON embebido en el HTML.", call. = FALSE)
  b64 <- sub('.*atob\\("([^"]*)"\\).*', "\\1", linea)
  js <- rawToChar(memDecompress(jsonlite::base64_dec(b64), type = "gzip"))
  Encoding(js) <- "UTF-8"
  r <- jsonlite::fromJSON(js, simplifyVector = TRUE)$rbd
  en <- r$anio == 2026L
  pub <- stats::setNames(
    paste0(r$categoria[en], "|", ifelse(is.na(r$motivo[en]), "", r$motivo[en])),
    paste(r$rbd[en], r$nivel[en])
  )
  if (length(pub) == 0 || anyDuplicated(names(pub))) {
    stop("El HTML no trae 2026, o repite un RBD y nivel.", call. = FALSE)
  }

  # 1. Bases nacionales: igualdad completa.
  leer_base <- function(archivo, nivel) {
    d <- readxl::read_excel(here::here("20_insumos", archivo), col_types = "text")
    names(d) <- toupper(names(d))
    col <- grep("^CATEGORIA", names(d))
    if (length(col) != 1 || !"RBD" %in% names(d)) stop(archivo, ": columnas inesperadas.", call. = FALSE)
    stats::setNames(traducir(d[[col]], archivo), paste(d$RBD, nivel))
  }
  base <- c(leer_base("cdb_2026.xlsx", "basica"), leer_base("cdm_2026.xlsx", "media"))
  if (anyDuplicated(names(base))) stop("Las bases repiten un RBD.", call. = FALSE)
  sobran <- setdiff(names(pub), names(base)); faltan <- setdiff(names(base), names(pub))
  dif <- names(base)[names(base) %in% names(pub) & base != pub[names(base)]]
  if (length(sobran) + length(faltan) + length(dif) > 0) {
    stop(sprintf("Bases nacionales: %d filas publicadas de mas, %d de menos y %d con otra categoria.",
                 length(sobran), length(faltan), length(dif)), call. = FALSE)
  }

  # 2. Fichas del portal: toda ficha con 2026 esta en lo publicado, igual.
  dir_f <- here::here("_archivo", "20261229", "20_insumos")
  archivos <- list.files(dir_f, pattern = "_portal_cd_2026_.*\\.tsv$", full.names = TRUE)
  if (length(archivos) != 2) stop("Faltan los dos archivos de fichas archivados.", call. = FALSE)
  ln <- unlist(lapply(archivos, readLines, encoding = "UTF-8", warn = FALSE))
  ln <- ln[nzchar(ln)]
  rbd <- sub("\t.*$", "", ln)
  fichas <- character(0)
  for (nv in c(basica = "basica", media = "media")) {
    seg <- if (nv == "basica") sub("^.*\\|\\| B:(.*) \\|\\| M:.*$", "\\1", ln) else
      sub("^.*\\|\\| M:(.*) \\|\\| X:.*$", "\\1", ln)
    con <- grepl("(^|;)2026=", seg)
    et <- sub("^(.*;)?2026=([^;]*).*$", "\\2", seg[con])
    ok <- trimws(et) != "SIN INFORMACI\u{00D3}N"
    fichas <- c(fichas, stats::setNames(traducir(et[ok], "fichas"), paste(rbd[con][ok], nv)))
  }
  iguales <- fichas == pub[names(fichas)]
  if (length(fichas) == 0 || anyNA(iguales) || !all(iguales)) {
    stop(sprintf("Fichas del portal: %d de %d distintas o ausentes de lo publicado.",
                 sum(is.na(iguales) | !iguales), length(fichas)), call. = FALSE)
  }

  cat(sprintf(
    "=== BASE NACIONAL 2026 OK: %d filas publicadas iguales a las bases (basica %d, media %d); %d fichas del portal iguales ===\n",
    length(pub), sum(endsWith(names(base), " basica")), sum(endsWith(names(base), " media")), length(fichas)
  ))
})

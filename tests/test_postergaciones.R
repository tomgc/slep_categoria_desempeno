# =============================================================================
# test_postergaciones.R - Comunas que entran a cada SLEP (paso 30)
# -----------------------------------------------------------------------------
# Corre el paso 30 en una copia, con sus constantes e insumos cambiados, y
# comprueba que comunas quedan en el catalogo de SLEP en cinco casos:
#   1. hoy: las comunas de 20261229_postergaciones_traspaso_slep.csv no estan en
#      ningun SLEP, sus establecimientos siguen en el catalogo nacional, y el
#      resto es lo que dice la planilla (recalculado aqui);
#   2. planilla al dia (ya no trae el anio anotado): el paso se detiene y nombra
#      la comuna;
#   3. fila sin fuente: el paso se detiene;
#   4. ANIO_EN_CURSO en 2028 (enero de 2028): entran los SLEP de 2028, las postergadas
#      siguen fuera y ningun SLEP queda con dos anios de traspaso;
#   5. directorio 2027 al 30 de abril (#35): las comunas de julio, todavia
#      municipales, siguen en su SLEP.
# Pendientes #34, #35 y #29, sesion 37.
# Insumos : 10_utils/, 30_procesamiento/30_construir_auxiliares.R y
#           20_insumos/auxiliares/.
# Salidas : ninguna en el repositorio; el temporal se borra al terminar.
# Uso     : Rscript --no-init-file tests/test_postergaciones.R [<paso 30>]
#           (desde la raiz; codigo 0 y "=== POSTERGACIONES OK" si pasa). Con
#           <paso 30>, usa esa version del paso (calibracion).
# =============================================================================

source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("test_postergaciones")

local({
  args <- commandArgs(TRUE)
  paso <- if (length(args) >= 1) args[1] else
    here::here("30_procesamiento", "30_construir_auxiliares.R")
  tmp <- tempfile("postergaciones_")
  on.exit(unlink(tmp, recursive = TRUE), add = TRUE)
  for (d in c("10_utils", "20_insumos/auxiliares", "40_salidas/intermedios")) {
    dir.create(file.path(tmp, d), recursive = TRUE, showWarnings = FALSE)
  }
  POST <- "20261229_postergaciones_traspaso_slep.csv"
  DIRE <- "directorio_oficial_ee_publico.csv"
  PLAN <- "20261126_directorio_slep_total_comuna.xlsx"
  aux <- function(f) here::here("20_insumos", "auxiliares", f)
  stopifnot(
    file.copy(here::here("10_utils", c("10_configuracion.R", "10_locale.R", "10_nombres_canonico.R", "10_reglas_nombres.yml")), file.path(tmp, "10_utils")),
    file.copy(aux(c(PLAN, POST, DIRE, "caracterizacion_establecimientos.xlsx")),
              file.path(tmp, "20_insumos", "auxiliares"))
  )
  raiz <- function(...) file.path(tmp, ...)
  txt0 <- readLines(paso, encoding = "UTF-8", warn = FALSE)
  txt0 <- gsub("here::here(", "raiz(", txt0, fixed = TRUE)
  txt0 <- sub("^library\\(here\\)$", "", txt0)
  txt0 <- sub("source\\((raiz\\([^)]*\\))\\)", "source(\\1, local = TRUE)", txt0)
  txt0 <- gsub("fs::path_rel\\(([a-z_]+), raiz\\(\\)\\)", "basename(\\1)", txt0)

  # Corre el paso con otras constantes; devuelve los catalogos o el error.
  correr <- function(directorio = NULL, en_curso = NULL) {
    txt <- txt0
    poner <- function(txt, nombre, valor) {
      i <- grep(paste0("^", nombre, " <- "), txt)
      stopifnot("La constante no esta una sola vez en el paso 30" = length(i) == 1)
      txt[i] <- sprintf("%s <- %dL", nombre, valor)
      txt
    }
    if (!is.null(directorio)) txt <- poner(txt, "ANIO_DATOS_VIGENTE", directorio)
    if (!is.null(en_curso)) txt <- poner(txt, "ANIO_EN_CURSO", en_curso)
    env <- new.env(parent = globalenv())
    env$raiz <- raiz
    tryCatch({
      suppressWarnings(suppressMessages(eval(parse(text = txt, encoding = "UTF-8"), envir = env)))
      list(sleps = env$df_sleps, estab = env$df_establecimientos)
    }, error = function(e) conditionMessage(e))
  }
  falla <- function(caso, que) stop(sprintf("Caso %d: %s.", caso, que), call. = FALSE)

  post <- utils::read.csv2(aux(POST), colClasses = "character", encoding = "UTF-8")
  # Las comunas que hoy deben estar en el archivo, escritas aparte: una fila que
  # se pierde o se agrega tiene que cambiar tambien aqui, con su decision.
  CINCO <- c("2102", "2103", "6115", "13120", "13605")
  if (!setequal(post$cod_com_rbd, CINCO)) falla(1, "las comunas del archivo no son las de la decision del 2026-12-29")
  # Mismo valor que slep_idps y slep_simce_adecuado, que comparten el archivo.
  if (!all(post$agno_mes_corregido == "2035-1")) falla(1, "el anio corregido no es 2035-1, el de la decision del 2026-12-29")
  plan <- readxl::read_excel(aux(PLAN), sheet = "Sheet 1", col_types = "text")
  plan$anio <- as.integer(substr(plan$agno_mes_traspaso_educ, 1, 4))
  plan$mes <- as.integer(substring(plan$agno_mes_traspaso_educ, 6))
  dire <- readLines(aux(DIRE), encoding = "UTF-8", warn = FALSE)
  d <- utils::read.csv2(text = dire, colClasses = "character", check.names = FALSE)
  names(d)[1] <- sub("^\\W+", "", names(d)[1])
  op <- d$ESTADO_ESTAB == "1" & d$MATRICULA == "1"
  # Pares SLEP y comuna que deben quedar, recalculados desde la planilla.
  pares <- function(hasta) {
    p <- plan[plan$anio <= hasta & !plan$cod_com_rbd %in% post$cod_com_rbd, ]
    p <- p[p$cod_com_rbd %in% d$COD_COM_RBD[op & d$COD_DEPE %in% c("1", "2", "6")], ]
    sort(unique(paste(p$cod_slep, p$cod_com_rbd)))
  }
  obtenidos <- function(r) sort(unique(paste(r$sleps$cod_slep, r$sleps$cod_com_rbd)))

  # 1. Hoy.
  r1 <- correr()
  if (is.character(r1)) falla(1, r1)
  en_curso <- as.integer(sub("^ANIO_EN_CURSO <- ([0-9]+)L.*$", "\\1",
                             grep("^ANIO_EN_CURSO <- ", txt0, value = TRUE)))
  rbd_post <- d$RBD[op & d$COD_COM_RBD %in% post$cod_com_rbd & d$COD_DEPE %in% c("1", "2")]
  if (any(r1$sleps$cod_com_rbd %in% post$cod_com_rbd)) falla(1, "una comuna que postergo esta en un SLEP")
  if (length(rbd_post) == 0 || !all(rbd_post %in% r1$estab$rbd)) falla(1, "faltan sus establecimientos en el catalogo nacional")
  if (!identical(obtenidos(r1), pares(en_curso))) falla(1, "los pares SLEP y comuna no son los de la planilla")
  n1 <- length(unique(r1$sleps$cod_com_rbd[r1$sleps$anio_traspaso == en_curso]))
  # La ventana llega hasta el anio en curso: con la constante antes de 2027 faltarian
  # los SLEP de 2027 (decision 20261230_decision_anio_en_curso_2027.md).
  if (en_curso < 2027L || n1 == 0) falla(1, "faltan los SLEP con traspaso 2027")

  # 2. La planilla ya no trae el anio anotado.
  ruta_post <- raiz("20_insumos", "auxiliares", POST)
  original <- readLines(ruta_post, encoding = "UTF-8", warn = FALSE)
  escribir <- function(ruta, x) { con <- file(ruta, "wb"); writeBin(charToRaw(enc2utf8(paste0(paste(x, collapse = "\n"), "\n"))), con); close(con) }
  escribir(ruta_post, sub(";2027-1;", ";2026-1;", original, fixed = TRUE))
  r2 <- correr()
  if (!is.character(r2) || !grepl("revisala y retirala", r2, fixed = TRUE) || !grepl(post$nom_comuna[1], r2, fixed = TRUE)) {
    falla(2, "no se detuvo, o no nombro la comuna")
  }

  # 3. Una fila sin fuente.
  escribir(ruta_post, c(original[1], sub(";https?://[^;]*;", ";;", original[2]), original[-(1:2)]))
  r3 <- correr()
  if (!is.character(r3) || !grepl("celda vacia", r3, fixed = TRUE)) falla(3, "no se detuvo con una fila sin fuente")
  escribir(ruta_post, original)

  # 4. Enero de 2028.
  r4 <- correr(en_curso = 2028L)
  if (is.character(r4)) falla(4, r4)
  if (!identical(obtenidos(r4), pares(2028L))) falla(4, "los pares SLEP y comuna no son los de la planilla hasta 2028")
  por_slep <- unique(r4$sleps[, c("cod_slep", "anio_traspaso")])
  if (anyDuplicated(por_slep$cod_slep)) falla(4, "un SLEP queda con dos anios de traspaso")
  n4 <- length(unique(por_slep$cod_slep[por_slep$anio_traspaso == 2028L]))

  # 5. Directorio 2027: lo traspasado hasta abril figura como Servicio Local (6);
  #    lo de julio sigue municipal.
  hasta_abril <- plan$cod_com_rbd[(plan$anio < 2027L | (plan$anio == 2027L & plan$mes <= 4L)) &
                                    !plan$cod_com_rbd %in% post$cod_com_rbd]
  julio <- plan$cod_com_rbd[plan$anio == 2027L & plan$mes > 4L]
  campos <- strsplit(dire, ";", fixed = TRUE)
  j_dep <- match("COD_DEPE", campos[[1]])
  cambiar <- c(FALSE, d$COD_COM_RBD %in% hasta_abril & d$COD_DEPE %in% c("1", "2"))
  stopifnot("El directorio no se leyo completo" = length(cambiar) == length(dire), "Sin COD_DEPE" = !is.na(j_dep))
  dire5 <- dire
  dire5[cambiar] <- vapply(campos[cambiar], function(x) { x[j_dep] <- "6"; paste(x, collapse = ";") }, character(1))
  escribir(raiz("20_insumos", "auxiliares", DIRE), dire5)
  r5 <- correr(directorio = 2027L, en_curso = 2027L)
  if (is.character(r5)) falla(5, r5)
  rbd_julio <- d$RBD[op & d$COD_COM_RBD %in% julio & d$COD_DEPE %in% c("1", "2")]
  if (length(rbd_julio) == 0 || !all(rbd_julio %in% r5$sleps$rbd)) falla(5, "faltan establecimientos de los traspasos de julio")
  if (any(r5$sleps$cod_com_rbd %in% post$cod_com_rbd)) falla(5, "una comuna que postergo esta en un SLEP")

  cat(sprintf(
    "=== POSTERGACIONES OK: %d comunas fuera de los SLEP con %d establecimientos; %d comunas con traspaso %d; en 2028 entran %d SLEP; %d establecimientos de julio conservados ===\n",
    nrow(post), length(unique(rbd_post)), n1, en_curso, n4, length(unique(rbd_julio))
  ))
})

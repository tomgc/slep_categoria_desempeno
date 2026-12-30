# =============================================================================
# 10_alertas.R - Clasificacion de alertas de la Categoria de Desempeno
# -----------------------------------------------------------------------------
# Fuente unica de las alertas de la pestana Alertas del motor (#20, sesion 34).
# La lee 33_generar_html.R (bloque alertas del JSON) y la prueba
# tests/test_alertas.R; un analisis que necesite las mismas reglas (por
# ejemplo #19) debe cargar este archivo, no reescribirlas. alertas_de_cortes()
# usa las constantes de 10_utils/10_configuracion.R, que se carga antes.
# Insumos : un data frame con rbd, nivel, anio, categoria y provisorio
#           (categoria_rbd) y, para alertas_de_cortes(), el catalogo de SLEP x RBD (sleps_chile).
# Salidas : ninguna en disco; devuelve un data frame por rbd x nivel.
# Pestana "Avances y alertas" desde la sesion 36 (avances y prioridad).
#
# Reglas (decisiones del titular, sesion 34):
#   - La serie de un establecimiento es la de sus anios evaluables hasta el
#     anio de corte: 2016-2019 y 2026 en basica, 2017-2019 y 2026 en media (sin
#     categorizacion entre 2020 y 2025). "Seguidas" se cuenta sobre esa serie.
#   - Ausencia: sin categoria (s/i, por baja matricula o por falta de
#     informacion) o anio sin fila. Dentro de una racha de Insuficiente toda
#     ausencia interrumpe sin cortar: la racha se marca con interrupcion y
#     conserva su gravedad.
#   - Una ausencia posterior a la racha y anterior al corte (por ejemplo,
#     Insuficiente hasta 2018, 2019 sin fila y s/i en 2026) no marca
#     interrupcion: no queda dentro de la racha.
#   - El descenso sostenido compara las categorias evaluadas en orden; las
#     ausencias entre ellas se saltan.
#   - «Medio-Bajo provisorio» (nuevo en el nivel, provisorio = TRUE) no es un
#     resultado y no se usa como evaluacion: se salta, como un anio sin fila. En
#     el corte, deja al establecimiento sin avance y sin alerta (decision del
#     titular, 2026-12-30).
#   - Primer descenso incluye al establecimiento cuya unica evaluacion es
#     Insuficiente (sin categoria anterior; peldanos NA).
#   - Con varios anios parciales, la serie de un corte parcial usa solo los
#     anios nacionales anteriores (limite declarado; hoy no hay ninguno).
#   - Una alerta por establecimiento y nivel, excluyentes:
#       seguidas            Insuficiente en el corte, 2 o mas seguidas
#       recaida             Insuficiente en el corte, 1 seguida, otra antes
#       primer_descenso     Insuficiente en el corte por primera vez
#       sin_categoria       s/i en el corte tras 2 o mas Insuficiente seguidas
#       descenso_sostenido  categoria distinta de Insuficiente en el corte,
#                           con dos bajas seguidas o una de dos peldanos
#       sin_superar_medio_bajo  Medio-Bajo en el corte y en la evaluacion
#                           anterior, sin ninguna categoria superior en la
#                           serie, con 3 anteriores o mas (#40, 2026-12-30)
#   - Prioridad de la alerta (decision del titular, 2026-12-30): nadie en
#     Insuficiente en el corte queda fuera de la critica.
#       critica      Insuficiente en el corte (seguidas, recaida o
#                    primer_descenso), y sin_categoria con 4 o mas seguidas
#       alta         sin_categoria con 2 o 3 seguidas
#       seguimiento  descenso_sostenido y sin_superar_medio_bajo
#   - Un avance por establecimiento y nivel, solo sin alerta, excluyentes y en
#     este orden (decisiones del titular, sesion 36 y 2026-12-30):
#       salio_insuficiente  Insuficiente en la evaluacion anterior y una
#                           categoria superior en el corte
#       mejor_categoria     una categoria mas alta que todas las anteriores,
#                           con 3 anteriores o mas
#       ascenso_sostenido   dos subidas seguidas, o una de dos peldanos,
#                           hasta el corte
#       alto_sostenido      Alto en el corte y en la evaluacion anterior
#     Como en el descenso, la evaluacion anterior es la ultima categoria
#     evaluada antes del corte (las ausencias se saltan). subida es la
#     subida del corte respecto de esa evaluacion (0 en alto_sostenido; NA sin
#     avance); peldanos sigue siendo solo de las alertas.
# =============================================================================

# Evaluaciones anteriores que piden las reglas que miran toda la serie
# (sin_superar_medio_bajo y mejor_categoria): son las que tiene la media.
ALERTAS_MIN_ANTERIORES <- 3L

ALERTAS_RANGO <- c("INSUFICIENTE" = 1L, "MEDIO-BAJO" = 2L, "MEDIO" = 3L, "ALTO" = 4L)

# Clasifica la serie de un establecimiento en un nivel. `cats` es el vector
# de categorias de los anios evaluables en orden ascendente, con el corte al
# final: una de las cuatro categorias, "s/i" o NA (anio sin fila o provisorio).
clasificar_serie_alerta <- function(cats) {
  n <- length(cats)
  rango <- unname(ALERTAS_RANGO[cats])          # NA en ausencias
  evaluada <- !is.na(rango)
  ev <- sum(evaluada)
  tot <- sum(rango == 1L, na.rm = TRUE)
  out <- list(alerta = NA_character_, seg = 0L, tot = as.integer(tot),
              ev = as.integer(ev), interrupcion = FALSE, peldanos = NA_integer_,
              avance = NA_character_, subida = NA_integer_)

  # Racha de Insuficiente hacia atras desde la posicion `desde`.
  racha <- function(desde) {
    seg <- 0L; hueco <- FALSE; inter <- FALSE
    for (i in seq(desde, 1L)) {
      if (is.na(rango[i])) { if (seg > 0L) hueco <- TRUE; next }
      if (rango[i] != 1L) break
      if (hueco) inter <- TRUE
      hueco <- FALSE
      seg <- seg + 1L
    }
    list(seg = seg, inter = inter)
  }
  # Categoria evaluada anterior a la posicion `pos` (NA si no hay).
  anterior <- function(pos) {
    if (pos <= 1L) return(NA_integer_)
    previas <- rango[seq_len(pos - 1L)]
    previas <- previas[!is.na(previas)]
    if (length(previas) == 0L) NA_integer_ else previas[length(previas)]
  }

  corte <- cats[n]
  if (is.na(corte)) return(out)                  # sin fila, o provisorio, en el corte
  if (identical(corte, "s/i")) {
    if (n < 2L) return(out)
    r <- racha(n - 1L)
    out$seg <- r$seg
    out$interrupcion <- r$inter
    if (r$seg >= 2L) out$alerta <- "sin_categoria"
    return(out)
  }
  if (rango[n] == 1L) {
    r <- racha(n)
    out$seg <- r$seg
    out$interrupcion <- r$inter
    if (r$seg >= 2L) {
      out$alerta <- "seguidas"
    } else {
      out$peldanos <- anterior(n) - 1L
      out$alerta <- if (tot >= 2L) "recaida" else "primer_descenso"
    }
    return(out)
  }
  ev_r <- rango[evaluada]
  k <- length(ev_r)
  if (k >= 2L) {
    caida <- ev_r[k - 1L] - ev_r[k]
    dos_seguidas <- k >= 3L && ev_r[k - 2L] > ev_r[k - 1L] && caida > 0L
    if (caida >= 2L || dos_seguidas) {
      out$alerta <- "descenso_sostenido"
      out$peldanos <- as.integer(caida)
      return(out)
    }
    toda_la_serie <- k - 1L >= ALERTAS_MIN_ANTERIORES
    # Quien viene de Insuficiente es un avance, y por eso no entra aqui.
    if (toda_la_serie && ev_r[k] == 2L && ev_r[k - 1L] == 2L && max(ev_r) == 2L) {
      out$alerta <- "sin_superar_medio_bajo"
      return(out)
    }
    # Avances: el corte es una categoria evaluada y no hay alerta.
    subida <- -caida
    dos_subidas <- k >= 3L && ev_r[k - 1L] > ev_r[k - 2L] && subida > 0L
    if (ev_r[k - 1L] == 1L && subida > 0L) {
      out$avance <- "salio_insuficiente"
      out$subida <- as.integer(subida)
    } else if (toda_la_serie && ev_r[k] > max(ev_r[-k])) {
      out$avance <- "mejor_categoria"
      out$subida <- as.integer(subida)
    } else if (subida >= 2L || dos_subidas) {
      out$avance <- "ascenso_sostenido"
      out$subida <- as.integer(subida)
    } else if (ev_r[k] == 4L && ev_r[k - 1L] == 4L) {
      out$avance <- "alto_sostenido"
      out$subida <- 0L
    }
  }
  out
}

# Prioridad de una alerta (vectorizada): NA si no hay alerta.
prioridad_alerta <- function(alerta, seg) {
  dplyr::case_when(
    alerta %in% c("seguidas", "recaida", "primer_descenso")       ~ "critica",
    alerta == "sin_categoria" & seg >= 4L                         ~ "critica",
    alerta == "sin_categoria"                                     ~ "alta",
    alerta %in% c("descenso_sostenido", "sin_superar_medio_bajo") ~ "seguimiento",
    .default = NA_character_
  )
}

# Alertas de todos los establecimientos con fila en el anio de corte.
# df_rbd: rbd, nivel, anio, categoria, provisorio. anios_nivel: lista con los anios
# evaluables por nivel (sin el corte). rbds: si no es NULL, limita el universo.
calcular_alertas <- function(df_rbd, corte, anios_nivel, rbds = NULL) {
  base <- df_rbd |>
    dplyr::mutate(rbd = as.character(rbd), anio = as.integer(anio),
                  categoria = dplyr::if_else(provisorio, NA_character_, categoria))
  if (!is.null(rbds)) base <- dplyr::filter(base, rbd %in% as.character(rbds))
  en_corte <- base |>
    dplyr::filter(anio == corte) |>
    dplyr::distinct(rbd, nivel)
  if (nrow(en_corte) == 0L) {
    return(tibble::tibble(rbd = character(), nivel = character(), anio = integer(),
                          alerta = character(), seg = integer(), tot = integer(),
                          ev = integer(), interrupcion = logical(), peldanos = integer(),
                          avance = character(), subida = integer(),
                          prioridad = character()))
  }
  grupos <- split(base[, c("anio", "categoria")], paste(base$rbd, base$nivel, sep = "|"))
  res <- lapply(seq_len(nrow(en_corte)), function(j) {
    nivel <- en_corte$nivel[j]
    anios <- c(sort(as.integer(anios_nivel[[nivel]])), as.integer(corte))
    filas <- grupos[[paste(en_corte$rbd[j], nivel, sep = "|")]]
    clasificar_serie_alerta(filas$categoria[match(anios, filas$anio)])
  })
  campo <- function(k, tipo) vapply(res, function(r) r[[k]], tipo)
  tibble::tibble(rbd = en_corte$rbd, nivel = en_corte$nivel, anio = as.integer(corte),
                 alerta = campo("alerta", character(1)), seg = campo("seg", integer(1)),
                 tot = campo("tot", integer(1)), ev = campo("ev", integer(1)),
                 interrupcion = campo("interrupcion", logical(1)),
                 peldanos = campo("peldanos", integer(1)),
                 avance = campo("avance", character(1)),
                 subida = campo("subida", integer(1))) |>
    dplyr::mutate(prioridad = prioridad_alerta(alerta, seg)) |>
    dplyr::arrange(nivel, rbd)
}

# Alertas de todos los anios de corte: el vigente nacional y los parciales,
# desde ANIO_ALERTAS_DESDE. En un anio parcial el universo son los RBD de los
# SLEP declarados; la serie de cada nivel son los anios nacionales anteriores
# al corte. Sin cortes devuelve un data frame vacio con las mismas columnas.
alertas_de_cortes <- function(df_rbd, df_slep) {
  anios_parciales <- as.integer(names(COBERTURA_PARCIAL))
  cortes <- sort(unique(c(ANIO_VIGENTE_NACIONAL, anios_parciales)))
  cortes <- cortes[cortes >= ANIO_ALERTAS_DESDE]
  partes <- lapply(cortes, function(corte) {
    anios_nivel <- lapply(c(basica = "basica", media = "media"), function(niv) {
      a <- unique(as.integer(df_rbd$anio[df_rbd$nivel == niv]))
      sort(a[!a %in% anios_parciales & a < corte])
    })
    rbds <- if (corte %in% anios_parciales) {
      as.character(df_slep$rbd[as.character(df_slep$cod_slep) %in%
                                 COBERTURA_PARCIAL[[as.character(corte)]]])
    } else NULL
    calcular_alertas(df_rbd, corte, anios_nivel, rbds)
  })
  vacio <- calcular_alertas(df_rbd[0, ], 0L, list())
  dplyr::bind_rows(c(list(vacio), partes)) |>
    dplyr::arrange(rbd, nivel, anio)
}

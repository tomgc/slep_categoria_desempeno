# =============================================================================
# 10_configuracion.R - Punto de arranque comun de slep_categoria_desempeno
# -----------------------------------------------------------------------------
# Todo proceso de R del pipeline lo carga antes de su primera lectura o
# escritura: 00_run_all.R y cada script de 30_procesamiento/ que se corre
# suelto. Instala la guarda de locale UTF-8 (POLITICA 5.2bis) y declara el
# accesor ruta_insumos(): los insumos viven en el propio repositorio
# (./20_insumos, raiz unificada), asi que no hay raiz de datos externa.
# Insumos : 10_utils/10_locale.R (copia identica de la plantilla del kit).
# Salidas : ninguna; deja el proceso y su entorno en locale UTF-8, o aborta.
# Declara ademas la vigencia de la Categoria por territorio (D-S33-9), que
# leen 31, 32 y 33 y la auditoria de cifras, y el primer anio de las alertas
# del motor (#20), que leen 10_utils/10_alertas.R, 33 y tests/test_alertas.R.
# =============================================================================

# Guarda de locale UTF-8: va ANTES que todo. Un proceso en locale C escribe
# texto acentuado escapado sin error visible (medido en slep_simce_adecuado,
# sesion 34: el JSON del motor salio con escapes en lugar de tildes).
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("10_configuracion")

# Accesor de insumos (POLITICA 6.2, raiz unificada). El validador de
# portabilidad (10_validar_portabilidad.R) sondea este accesor y toma
# dirname() de su valor, es decir, la raiz del repositorio.
ruta_insumos <- function(...) here::here("20_insumos", ...)

# Vigencia de la Categoria por territorio (D-S33-9, sesion 33). El anio vigente
# nacional es ANIO_VIGENTE_NACIONAL. Un anio con cobertura parcial solo es
# vigente en los SLEP declarados en COBERTURA_PARCIAL (cod_slep, character):
# ahi y en sus establecimientos manda ese anio; en comunas, regiones, el pais y
# los demas SLEP sigue el nacional, y sus agregados de ese anio no se publican.
# Cuando la Agencia publique la base nacional del anio, este pasa a ser el
# nacional y su entrada sale de la lista.
ANIO_VIGENTE_NACIONAL <- 2019L
COBERTURA_PARCIAL <- list(
  # 2026: Costa Central (503, recoleccion por ficha, sesion 33) y los otros
  # siete SLEP de la Region de Valparaiso (fichas del portal, sesion 36,
  # D36-20): Valparaiso, del Litoral, Hanga Roa, Los Andes, Petorca,
  # Aconcagua y Marga Marga.
  "2026" = c("501", "502", "503", "504", "505", "506", "508", "509")
)

# Alertas del motor (#20, sesion 34): se calculan solo para los anios de corte
# desde este anio (el vigente nacional y los parciales). Un territorio cuyo anio
# vigente es anterior muestra un aviso, sin alertas (decision del titular).
ANIO_ALERTAS_DESDE <- 2026L

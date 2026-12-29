# Decisión: año vigente por territorio y cobertura parcial de 2026

**Fecha:** 2026-12-10
**Sesión:** 34 (implementa D-S33-9 de la sesión 33; encargo de #15)
**Tipo:** decisión metodológica
**Estado:** vigente; reemplaza la «Implicancia» de `20260612_decision_cobertura_temporal.md` (año vigente como `max(anios_disp)`). Desde el 2026-12-29 no hay años con cobertura parcial: `20261229_decision_base_nacional_2026.md`

## Contexto

La Agencia publicó la Categoría de Desempeño 2026 el 2026-12-09, calculada con
resultados hasta 2025, sin una base nacional descargable. La sesión 33 recopiló
desde la ficha de cada establecimiento la categoría 2026 de los establecimientos
del SLEP Costa Central (`cdb_2026.xlsx` y `cdm_2026.xlsx`). Con el año vigente
como `max(anios_disp)`, agregar 2026 dejaba al resto del país sin categoría
vigente.

## Decisión

1. El año vigente nacional es una constante, `ANIO_VIGENTE_NACIONAL`
   (2019), en `10_utils/10_configuracion.R`.
2. Un año con cobertura parcial se declara en `COBERTURA_PARCIAL` con los
   `cod_slep` que cubre (2026: Costa Central, `503`). En esos SLEP y en sus
   establecimientos, ese año es el vigente y aparece en la trayectoria; en
   comunas, regiones, el país y los demás SLEP rige el vigente nacional y el
   año parcial no se muestra (opción A de la sesión 34).
3. El paso 32 publica las celdas del año parcial solo para los SLEP
   declarados; las de comuna, región y país, que contarían una parte de sus
   establecimientos, se descartan.
4. El sitio muestra un aviso de cobertura parcial en el encabezado, y la
   comparación entre territorios indica el año vigente de cada columna.
5. El paso 31 se detiene si aparece en `20_insumos/` un año no declarado en
   `ANIOS_*`, o si un RBD de un año parcial no pertenece a un SLEP declarado.

## Alternativas consideradas

- **Año vigente por establecimiento (opción B).** Descartada: las
  distribuciones de una comuna mezclarían 2026 y 2019.
- **Esperar la base nacional.** Descartada por el titular (D-S33-9).

## Implicancia

Cuando llegue la base nacional de 2026, `ANIO_VIGENTE_NACIONAL` pasa a 2026 y
su entrada sale de `COBERTURA_PARCIAL`; el resto del motor no cambia. La
trayectoria salta de 2019 a 2026 y el salto se lee en las etiquetas de año:
en 2020 se repitió la categoría de 2019 y entre 2021 y 2025 no hubo una nueva
categorización. El contrato `categoria_rbd_contrato.parquet` (v1, 2016-2019)
no se regenera en este cambio.

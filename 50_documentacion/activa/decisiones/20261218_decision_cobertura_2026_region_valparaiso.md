# Decisión: cobertura parcial de 2026 en los ocho SLEP de la Región de Valparaíso

**Fecha:** 2026-12-18
**Sesión:** 36 (D36-20; encargo `20261218_cobertura_2026_region_valparaiso`)
**Tipo:** decisión de datos
**Estado:** reemplazada el 2026-12-29 por `20261229_decision_base_nacional_2026.md`; amplió el punto 2 de `20261210_decision_vigencia_por_territorio.md` sin cambiar su modelo

## Contexto

La Agencia no ha publicado la base nacional de la Categoría de Desempeño 2026.
El motor tenía 2026 solo en el SLEP Costa Central (`cdb_2026.xlsx` y
`cdm_2026.xlsx`, recopilados ficha por ficha en la sesión 33). La sesión 34
guardó las fichas del portal de los otros cinco SLEP de la región
(`20_insumos/20261210_portal_cd_2026_slep_region_valparaiso.tsv`, 271 RBD) y la
sesión 36 las del resto de la región
(`20_insumos/20261218_portal_cd_2026_resto_region_valparaiso.tsv`, 521 RBD).
Cotejo de la sesión 36: en los dos archivos, las 3.826 categorías de 2016 a
2019 coinciden con las bases públicas de la Agencia (0 diferencias), y las 120
marcas «SIN INFORMACIÓN» de esos años corresponden a combinaciones sin fila en
las bases.

## Decisión

El titular eligió la opción 1 (la cobertura sigue por SLEP) frente a la
opción 2 (cobertura por región, con la referencia regional):

1. `COBERTURA_PARCIAL` de 2026 declara los ocho SLEP de la región: Valparaíso
   (501), del Litoral (502), Costa Central (503), Hanga Roa (504), Los Andes
   (505), Petorca (506), Aconcagua (508) y Marga Marga (509). El modelo de
   `20261210_decision_vigencia_por_territorio.md` no cambia: comunas, regiones,
   el país y los demás SLEP siguen con el año vigente nacional.
2. Costa Central sigue leyendo 2026 de `cdb_2026.xlsx` y `cdm_2026.xlsx`. Los
   otros siete SLEP lo leen de las fichas del portal: el paso 31 lee los
   `20_insumos/AAAAMMDD_portal_cd_<anio>_*.tsv` de los años de cobertura parcial,
   toma del historial solo ese año y deja fuera los RBD que no pertenecen a un
   SLEP declarado (477 RBD del segundo archivo, 466 de ellos con ficha). Una fila del portal que repite
   año, nivel y RBD de un xlsx detiene el paso.
3. En una ficha, «SIN INFORMACIÓN» en un año no genera fila (marca un año sin
   fila en la base, `10_utils/10_categoria.R`); una ficha sin información en el
   portal tampoco.
4. Los dos archivos de fichas se versionan (filas en
   `50_documentacion/activa/50_datos_versionados_autorizados.md` y reapertura en el
   `.gitignore`), para que el motor se reproduzca desde el repositorio.

## Alternativas consideradas

- **Cobertura por región (opción 2).** Habría dado 2026 a la región, sus
  comunas y sus SLEP, y la referencia regional del resumen de alertas.
  Postergada: cambia el modelo de cobertura y los textos del motor, y la
  referencia regional necesita antes una maqueta aprobada.

## Implicancia

El motor muestra 2026 como año vigente en los ocho SLEP de la región y en sus
establecimientos, con su trayectoria y sus avances y alertas. Cuando llegue la
base nacional de 2026, `ANIO_VIGENTE_NACIONAL` pasa a 2026, su entrada sale de
`COBERTURA_PARCIAL` y las fichas del portal dejan de leerse (el paso 31 se
detiene si su año no es de cobertura parcial): se retiran o se archivan en ese
mismo cambio.

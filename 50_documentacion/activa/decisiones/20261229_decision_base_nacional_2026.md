# Decisión: la Categoría 2026 se lee de la base nacional de la Agencia

**Fecha:** 2026-12-29
**Sesión:** 37 (pendiente #22, parte 2)
**Tipo:** decisión de datos
**Estado:** vigente; reemplaza a `20261218_decision_cobertura_2026_region_valparaiso.md` y cumple la «Implicancia» de `20261210_decision_vigencia_por_territorio.md`

## Contexto

La Agencia publicó la Categoría de Desempeño 2026 sin una base descargable, y el
motor la mostraba solo en los ocho SLEP de la Región de Valparaíso: Costa Central
desde dos planillas recopiladas ficha por ficha y los otros siete desde las fichas
del portal. El 2026-12-29 el titular entregó las bases nacionales:
`CDB2026.xlsx` (7.453 establecimientos con Educación Básica) y `CDM2026.xlsx`
(3.007 con Educación Media), un establecimiento por fila.

## Cotejo previo

Antes de reemplazar nada se comparó la base con cada fuente disponible, por RBD y
nivel:

| Fuente comparada | Básica | Media | Diferencias | Ausentes de la base |
|---|---|---|---|---|
| Planillas de Costa Central (sesión 33) | 60 | 13 | 0 | 0 |
| Archivos de la DEP, territorio de Costa Central | 120 | 54 | 0 | 0 |
| Fichas del portal, siete SLEP de la región | 261 | 75 | 0 | 0 |
| Fichas del portal, resto de la región | 441 | 303 | 0 | 0 |

En nueve filas de básica, el archivo de la DEP dice «Sin categoría» sin motivo; la
base las trae sin categoría y con su motivo.

## Decisión

1. **Una sola fuente.** `20_insumos/cdb_2026.xlsx` y `20_insumos/cdm_2026.xlsx`
   pasan a ser las bases nacionales de la Agencia, sin cambios en su contenido.
   Reemplazan a las planillas de Costa Central, que quedan en el historial de git.
2. **2026 es el año vigente nacional.** `ANIO_VIGENTE_NACIONAL` pasa a 2026 y
   `COBERTURA_PARCIAL` queda vacía. Comunas, regiones, el país, todos los SLEP y
   el referente municipal de la vista de trayectorias tienen 2026, y los avances y
   las alertas se calculan en todo el país, también para los establecimientos
   particulares.
3. **Las fichas del portal se archivan** en `_archivo/20261229/20_insumos/`. El
   paso 31 ya no las lee; las usa `tests/test_base_nacional_2026.R` como fuente
   de contraste.
4. **Los archivos de la DEP no entran al pipeline.** La decisión D-S34-5 (sesión
   34) los fijaba como fuente canónica 2026 de Costa Central, con los particulares
   subvencionados, y pedía ingerirlos junto con la base nacional. Esta decisión la
   reemplaza: coinciden con la base en las 174 filas comparables, y la base trae a
   los mismos particulares y al resto del país, así que ingerirlos sería guardar
   dos veces el mismo dato. Quedan en la máquina con Windows como fuente de
   contraste. Con eso queda sin efecto el nombre de columna
   `trayectoria_2019_2026` (D-S33-10), que era de esa fuente.
5. **El encabezado de las etiquetas.** La base 2026 escribe «CATEGORÍA DE
   DESEMPEÑO » delante de cada etiqueta. La comparación quita ese texto exacto y
   después exige que el resto esté en la lista cerrada, como siempre. Las siete
   etiquetas de la base ya estaban en la lista, y coinciden una a una con las del
   portal en las 1.080 filas con ficha.
6. **Se conserva el mecanismo de cobertura parcial,** sin uso hoy: es lo que hará
   falta si la Agencia vuelve a publicar un año por partes. Lo prueba
   `tests/test_cobertura_parcial.R`.

## Implicancia

- Las cifras de 2016 a 2019 no cambian por esta decisión, y las de 2026 ya
  publicadas tampoco. Lo que se agrega es 2026 en el resto del país.
- 44 filas de la base (42 de básica y 2 de media) son de establecimientos que no
  están en el directorio oficial 2025 en funcionamiento y con matrícula. Todas
  están sin categoría: no entran a ninguna distribución, y cuentan solo en
  el total nacional sin categoría.
- El contrato público pasa a la versión 2
  (`50_documentacion/activa/50_contrato_categoria_desempeno_v2.md`). No exporta los
  avances ni las alertas: son una lectura de la misma serie, con sus reglas en
  `10_utils/10_alertas.R`, y copiarlas crearía otra fuente.
- La referencia regional del resumen de «Avances y alertas» (pendiente #28) sigue
  esperando una maqueta aprobada. La parte de cobertura de ese pendiente, región y
  comunas de Valparaíso con 2026, queda resuelta aquí.

## Alternativas descartadas

- **Mantener las planillas de Costa Central y agregar la base para el resto.** Dos
  fuentes para el mismo dato, que ya se probó igual.
- **Agregar las etiquetas con su encabezado a la lista cerrada.** Duplica la lista
  por una diferencia de forma.

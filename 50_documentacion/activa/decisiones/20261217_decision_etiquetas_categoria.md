# Decisión: etiquetas de categoría en lista cerrada y validaciones que detienen

**Fecha:** 2026-12-17
**Sesión:** 36
**Tipo:** decisión técnica (primera parte del pendiente #22)
**Estado:** vigente; la base nacional 2026 antepone un encabezado fijo a cada etiqueta, que la comparación quita (`20261229_decision_base_nacional_2026.md`)

## Contexto

La base nacional 2026 de la Agencia (pendiente #22) se va a cotejar con los
archivos de la DEP y con el portal, y cada fuente escribe las etiquetas de
categoría de otra forma: mayúsculas o minúsculas, con o sin tildes, «SIN
CATEGORÍA POR TAMAÑO» en el portal y «SIN CATEGORIA: BAJA MATRICULA» en las
bases. El paso 31 traducía las etiquetas con reglas por prefijo y por
contenido: una etiqueta nueva o mal escrita pasaba sin aviso, o quedaba como
una categoría fuera del universo y el paso solo emitía un `warning`. Las
validaciones 6.1 a 6.3 del paso 31 también terminaban en `warning`, y el
pipeline seguía y publicaba.

Además, la familia F3 de la auditoría de cifras daba un falso positivo en la
ruta de la base nacional: el paso 32 publica en 0 las categorías sin
establecimientos de una celda nacional, y el recálculo desde el crudo no trae
esas filas.

## Decisión

1. **Fuente única de la traducción.** La traducción de etiquetas vive en
   `10_utils/10_categoria.R`: una lista cerrada de diez etiquetas, cada una con
   su categoría y, si es una etiqueta sin categoría, con su motivo. La
   comparación tolera solo diferencias de forma (mayúsculas, tildes y eñes,
   espacios y guiones tipográficos); nunca compara por prefijo ni por
   parecido.
2. **Equivalencias medidas.** Entran a la lista las tres equivalencias que la
   sesión 36 midió fila a fila entre el portal y las bases de 2016-2019:
   «SIN CATEGORÍA POR TAMAÑO» con «SIN CATEGORIA: BAJA MATRICULA», «SIN
   CATEGORÍA POR DATOS FALTANTES» con «SIN CATEGORIA: FALTA DE INFORMACIÓN» y
   «MEDIO-BAJO PROVISORIO (NUEVO)» con «MEDIO-BAJO (NUEVO)».
3. **Una etiqueta desconocida detiene el paso**, con cada etiqueta y su
   conteo. Una etiqueta nueva entra a la lista solo con su equivalencia
   medida y la decisión del titular. «SIN INFORMACIÓN» del portal y «Sin
   categoría» sin motivo quedan fuera de la lista a propósito.
4. **Las validaciones 6.1 a 6.3 del paso 31 detienen el pipeline** en vez de
   avisar: una categoría fuera del universo, una combinación de RBD, nivel y
   año repetida, o un motivo de «sin categoría» incoherente con la categoría.
   Son datos para tomar decisiones: es preferible no publicar a publicar una
   cifra mal contada, y un aviso se pierde entre los avisos de paquetes.
5. **Corrección de F3.** En la auditoría de cifras, una categoría que el paso
   32 publica en 0 y que el recálculo no trae vale 0 en el recálculo. Una fila
   del recálculo sin par en el paso 32 sigue marcándose como discrepancia.

Con los insumos de hoy, el cambio no altera ninguna cifra publicada: el
motor y la vista de trayectorias quedan idénticos.

## Pruebas

- `tests/test_categoria.R`: 22 etiquetas reconocidas (bases, portal y DEP, con
  variaciones de forma) y 7 desconocidas que detienen. Con la traducción
  anterior falla.
- `tests/test_auditoria_f3.R`: F3 pasa con las celdas nacionales en 0 de la
  ruta de la base nacional y detecta una discrepancia plantada. Con la
  auditoría anterior falla.

## Alternativas descartadas

- Mantener las reglas por prefijo: aceptan etiquetas que nadie revisó.
- Mantener los `warning` de 6.1 a 6.3: el pipeline publicaría cifras mal
  contadas.
- Una regla para «Sin categoría» sin motivo: no hace falta hoy, porque los
  insumos del pipeline traen el motivo en todas sus filas sin categoría; esa
  etiqueta solo aparece en un archivo de cotejo de la DEP que el pipeline no
  lee.

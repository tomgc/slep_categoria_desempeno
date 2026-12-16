# Decisión: SLEP con traspaso 2027 en el motor

**Fecha:** 2026-12-16
**Sesión:** 36
**Tipo:** decisión de producto y técnica
**Estado:** vigente

## Contexto

El filtro SLEP del motor no mostraba a los Servicios Locales que asumen la
educación en 2027 (por ejemplo, Los Cerezos y Valle Cachapoal). El paso 30
incluía solo a los SLEP con traspaso igual al año del directorio oficial más
uno (`ANIO_DATOS_VIGENTE + 1`, es decir 2026), porque tomaba como referencia el
año del directorio (2025) y no el año en curso (2026). El directorio de SLEP
(`20261126_directorio_slep_total_comuna.xlsx`) ya trae a los SLEP 2027 con sus
comunas.

## Decisión

1. **Referencia de la rama prospectiva.** Se mide desde el año en curso, con la
   constante `ANIO_EN_CURSO <- 2026L` del paso 30. Entran:
   - con `COD_DEPE` 6, los SLEP con traspaso hasta `ANIO_DATOS_VIGENTE`;
   - con `COD_DEPE` 1 o 2 (municipales en el directorio), los SLEP con
     traspaso posterior a `ANIO_DATOS_VIGENTE` y hasta `ANIO_EN_CURSO + 1`.
2. **Constante y no fecha del sistema.** El año en curso es una constante para
   que el pipeline sea reproducible. El paso 30 avisa (`warning`) cuando el año
   del sistema es distinto de `ANIO_EN_CURSO`, para actualizarla cada enero;
   con ese cambio entran los SLEP del año siguiente.
3. **SLEP con comunas de traspasos distintos.** Entran solo con las comunas
   cuyo traspaso cae en la ventana. Del Litoral (502) entra con sus seis
   comunas de 2027; la séptima espera a 2029.
   Esta regla alcanza mientras la ventana llegue a 2027: con `ANIO_EN_CURSO`
   en 2028 entran las comunas 2029 de Del Litoral, Petorca y Valle Diguillín
   junto con las anteriores, cada uno queda con dos años de traspaso y el
   paso 35 se detiene. Antes de esa actualización hace falta una regla para
   el año de traspaso de un SLEP con comunas de años distintos.
4. **Presentación.** El motor y la vista de trayectorias muestran a los SLEP
   nuevos como a los prospectivos de 2026: con su año de traspaso («Traspaso
   2027») y su propia cohorte en la vista, sin cambio de forma.
5. **Referente municipal de la vista de trayectorias.** Sigue siendo el
   conjunto de establecimientos municipales que no están en ningún SLEP del
   catálogo. Al entrar los SLEP 2027, sus establecimientos salen del
   referente, y sus cifras cambian en todos los años, 2016-2019 incluidos
   (Educación Básica 2016 pasa de 1.356 a 876 establecimientos). El titular
   aceptó el cambio: es la misma regla que ya dejó fuera a los SLEP de 2026.

## Alcance medido

Once SLEP y 54 comunas con traspaso 2027; 803 establecimientos municipales en
funcionamiento y con matrícula en esas comunas. El motor pasa de 36 a 47 SLEP;
las filas de comunas, regiones, el país y los 36 SLEP anteriores quedan
idénticas, y las filas agregadas son solo de los SLEP nuevos. En la vista de
trayectorias, los 36 SLEP anteriores quedan idénticos y cambia el referente
municipal (punto 5).

## Alternativas descartadas

- Leer el año de la fecha del sistema: cambia las salidas según el día en que
  corre el pipeline.
- Incluir también los traspasos 2028 y 2029: el titular pidió los de 2027; los
  siguientes entran al actualizar `ANIO_EN_CURSO` (con la regla pendiente del
  punto 3).
- Fijar el referente municipal en los SLEP con traspaso hasta 2026: mantenía
  sus cifras, pero exigía una regla nueva en el paso 35.

# Decisión: SLEP con traspaso 2027 en el motor

**Fecha:** 2026-12-16
**Sesión:** 36
**Tipo:** decisión de producto y técnica
**Estado:** vigente (revisada el mismo día para aplicar la regla de cartera D-C1); las postergaciones de diciembre de 2026 y el mes de traspaso los precisa `20261229_decision_postergaciones_traspaso.md`, y `20261230_decision_anio_en_curso_2027.md` reemplaza la ventana de los puntos 2 y 3 (hasta el año en curso, no hasta el siguiente)

## Contexto

El filtro SLEP del motor no mostraba a los Servicios Locales que asumen la
educación en 2027 (por ejemplo, Los Cerezos y Valle Cachapoal). El paso 30
incluía solo a los SLEP con traspaso igual al año del directorio oficial más
uno (`ANIO_DATOS_VIGENTE + 1`, es decir 2026), porque tomaba como referencia el
año del directorio (2025) y no el año en curso (2026). El directorio de SLEP
(`20261126_directorio_slep_total_comuna.xlsx`) ya trae a los SLEP 2027 con sus
comunas.

La primera versión de esta decisión tomó el año de traspaso de la columna
`agno_traspaso_educ`, que no registra las postergaciones, e incluyó once SLEP.
La regla de cartera D-C1 (titular, 2026-12-16), común a `slep_simce_adecuado`,
`slep_idps` y este proyecto, fija el año de traspaso en el año de
`agno_mes_traspaso_educ`; con ella son nueve.

## Decisión

1. **Año de traspaso (D-C1).** Es el año de `agno_mes_traspaso_educ` (la parte
   anterior al guion: `2027-7` es 2027), por comuna. Las comunas que
   postergaron su traspaso siguen municipales. El paso 30 se detiene si un año
   no es numérico.
2. **Referencia de la rama prospectiva.** Se mide desde el año en curso, con la
   constante `ANIO_EN_CURSO <- 2026L` del paso 30. Entran:
   - con `COD_DEPE` 6, los SLEP con traspaso hasta `ANIO_DATOS_VIGENTE`;
   - con `COD_DEPE` 1 o 2 (municipales en el directorio), los SLEP con
     traspaso posterior a `ANIO_DATOS_VIGENTE` y hasta `ANIO_EN_CURSO + 1`.
3. **Constante y no fecha del sistema.** El año en curso es una constante para
   que el pipeline sea reproducible. El paso 30 avisa (`warning`) cuando el año
   del sistema es distinto de `ANIO_EN_CURSO`, para actualizarla cada enero;
   con ese cambio entran los SLEP del año siguiente.
4. **SLEP con comunas de traspasos distintos.** Entran solo con las comunas
   cuyo traspaso cae en la ventana. Del Litoral (502) entra con sus seis
   comunas de 2027; Santo Domingo tiene su traspaso postergado sin fecha.
   Esta regla alcanza mientras ningún SLEP quede con comunas de dos años
   dentro de la ventana: si eso ocurre al actualizar `ANIO_EN_CURSO`, el
   paso 35 se detiene, y antes hace falta una regla para el año de traspaso
   de un SLEP con comunas de años distintos.
5. **Presentación.** El motor y la vista de trayectorias muestran a los SLEP
   nuevos como a los prospectivos de 2026: con su año de traspaso («Traspaso
   2027») y su propia cohorte en la vista, sin cambio de forma.
6. **Referente municipal de la vista de trayectorias.** Sigue siendo el
   conjunto de establecimientos municipales que no están en ningún SLEP del
   catálogo. Al entrar los SLEP 2027, sus establecimientos salen del
   referente, y sus cifras cambian en todos los años, 2016-2019 incluidos
   (Educación Básica 2016 pasa de 1.356 a 936 establecimientos). El titular
   aceptó el cambio: es la misma regla que ya dejó fuera a los SLEP de 2026.

## Alcance medido

Nueve SLEP y 48 comunas con traspaso 2027: Antofagasta, del Litoral, del
Reloncaví, Hanga Roa, La Quebrada, Los Cerezos, Los Copihues, Talagante y
Valle Cachapoal; 720 establecimientos municipales en funcionamiento y con
matrícula en esas comunas. Chacabuco y Los Viñedos postergaron su traspaso a
2028 y no entran. El motor pasa de 36 a 45 SLEP; las filas de comunas,
regiones, el país y los 36 SLEP anteriores quedan idénticas, y las filas
agregadas son solo de los SLEP nuevos. En la vista de trayectorias, los 36
SLEP anteriores quedan idénticos y cambia el referente municipal (punto 6). El
conjunto de los nueve códigos es el mismo de `slep_simce_adecuado` y
`slep_idps`.

## Alternativas descartadas

- Leer el año de la fecha del sistema: cambia las salidas según el día en que
  corre el pipeline.
- Tomar el año de `agno_traspaso_educ`: no registra las postergaciones y deja
  este producto distinto de los otros dos de la cartera (D-C1).
- Incluir también los traspasos 2028 y 2029: el titular pidió los de 2027; los
  siguientes entran al actualizar `ANIO_EN_CURSO` (y hace falta la regla del
  punto 4 solo si un SLEP queda con comunas de años distintos).
- Fijar el referente municipal en los SLEP con traspaso hasta 2026: mantenía
  sus cifras, pero exigía una regla nueva en el paso 35.

# Decisión: «Medio-Bajo provisorio» cuenta como Medio-Bajo, pero no como evaluación

**Fecha:** 2026-12-30. **Sesión:** 37. **Tipo:** metodológica. **Estado:** vigente; aprobada por el titular (pendiente #36). Se instaló con el encargo `20261230_medio_bajo_provisorio` y está publicada en `c42f106`.

## Contexto

La Agencia etiqueta «Medio-Bajo provisorio (nuevo)» a un establecimiento que no tiene las mediciones que pide la ley (Ley 20.529, artículo 18). No siempre es un establecimiento nuevo: de los 17 que la tienen en media en 2026, 16 ya impartían básica y abrieron ese nivel hace poco.

Desde el inicio, el proyecto cuenta esa etiqueta como Medio-Bajo (decisión 4). Son 272 de 39.260 categorizaciones, 21 en 2026. En los conteos el efecto es chico, pero 11 establecimientos tenían en 2026 un avance calculado desde esa etiqueta, que no es un resultado.

## Decisión

1. **Los conteos y los porcentajes no cambian.** Sigue contando dentro de Medio-Bajo en todas las vistas.
2. **El motor lo señala** en la tarjeta del establecimiento («Medio-Bajo provisorio: la Agencia lo considera nuevo en Educación Media»), y también en su trayectoria, en su detalle por año, en su resumen y en el CSV. Dice en qué nivel es nuevo, porque en media casi siempre es un establecimiento que ya existía. No dice que le falte un resultado: uno de los 21 de 2026 tuvo resultados en ese nivel en 2016 y 2017.
3. **No se usa como evaluación** para un avance ni una alerta: se salta, como un año sin registro. Si es la etiqueta del año vigente, el establecimiento queda sin avance y sin alerta.
4. **El resumen de «Avances y alertas»** tampoco lo toma como evaluación anterior.

## Qué cambia en lo publicado

| qué | filas de 10.460 |
|---|---|
| dejan de tener «ascenso sostenido» | 9 |
| pasan de «ascenso sostenido» a «salió de Insuficiente» | 1 |
| dejan de tener «salió de Insuficiente», porque su etiqueta de 2026 es provisoria | 1 |
| la alerta «primer descenso» pasa a decir «Insuficiente en su primera evaluación» | 1 |
| solo cambia el número de evaluaciones; se ve en el CSV, que trae 17 de ellas | 179 |

Cambia el conteo de avances de 15 de los 812 resúmenes por territorio y nivel (un SLEP, nueve comunas y cinco regiones). Ninguno es del SLEP Costa Central. Ninguna distribución cambia, ni la vista de trayectorias, ni el parquet que se exporta a otros proyectos.

Fuente: comparación del motor publicado en `632de6b` con el nuevo, en R, 2026-12-30.

## Alternativas descartadas

- **Dejarlo igual y explicarlo en las notas:** el motor seguiría mostrando avances que no lo son.
- **Contarlos aparte en todas las vistas:** cambia cifras publicadas de todos los años por un efecto de décimas.

## Dónde vive

`10_utils/10_categoria.R` (columna `provisorio`), `10_utils/10_alertas.R` (la regla) y `tests/test_provisorios.R`.

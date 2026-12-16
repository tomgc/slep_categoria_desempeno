# Evaluación: SLEP con traspaso 2027 en el motor

(fuente: `50_documentacion/encargos/202612/20261216_slep_traspaso_2027/50_log.md` leído completo, 261 líneas en el commit `docs(log)` `044245b`, igual al reporte)

Sesión redactora del 2026-12-16 (sesión 36). La meta no se cumplió: la sesión se detuvo en FASE 0 paso 7 (H2) porque el `Rscript` del PATH de la estación es R 4.5.2 y el encargo espera R 4.6 (`r_version: ~^4\.6`); T1 y T2 no se ejecutaron, FASE R se omitió y el código, el motor y la vista quedaron como en `91df54d` (fuente: log, FASE 0 y `## Cierre`). Hasta la detención, las 26 mediciones con `medir.R` dieron su esperado salvo la sonda de entorno, y las dos excepciones declaradas (la primera medición de H3 y el commit `docs(encargo)`) también (fuente: log, FASE L paso 7). Duración: 4 minutos.

Cuatro observaciones:

- **La detención fue la lectura correcta.** H2 no traía rama para `r_version`, y una medición de FASE 0 sin rama aplica la condición 12; seguir con R 4.5.2 habría corrido el pipeline en una versión que ningún encargo de esta estación midió. El diagnóstico de solo lectura del ejecutor atribuye el cambio al entorno: seis logs del 2026-12-09 al 2026-12-11 registraron 4.6.2 (fuente: log, FASE 0). FE-01 se confirma con origen `entorno`.
- **No hay defecto del encargo.** La premisa de R 4.6.2 estaba marcada como hipótesis con su medición en H2 (§1), y la sesión redactora no puede medir el `Rscript` de Windows desde su contenedor ni desde el puente. La reemisión mantiene la exigencia de R 4.6 por defecto; si el titular decide correr con R 4.5.2, la reemisión lo declara con su rama, y el 🔒1 (payload idéntico fila a fila) sigue siendo la compuerta de las cifras.
- **EP-01 a EP-03 se confirman como los registró el ejecutor** (lectura agrupada, testigo y ediciones del log en una tanda), sin costo. La lectura del encargo en un primer tramo de 768 líneas repite el patrón de las sesiones 34 y 35: va a #26 con las demás reglas de tandas.
- **DP-01 se confirma** (el pre-registro manual del commit costó dos llamadas extra sin evitar un desvío); va a la revisión del protocolo de #26, como el DP-01 de `20261211_trayectorias`.

Pasos siguientes: el titular revisa qué R resuelve el PATH (comandos del reporte), commitea esta evaluación y publica (`git push`); después, la sesión redactora emite el encargo de nuevo en un expediente nuevo con `ORIGEN: 50_documentacion/encargos/202612/20261216_slep_traspaso_2027`, con el `HEAD` de partida actualizado.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| FE-01 | confirma | entorno | r_version_distinta | no_aplica | otro | ninguna | el Rscript del PATH pasó de 4.6.2 a 4.5.2 entre el 2026-12-11 y el 2026-12-16; la condición 12 detuvo la sesión antes de tocar el código |
| DP-01 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | pre-registro manual del commit docs(encargo) en tres tandas sin desvío; va a #26 |

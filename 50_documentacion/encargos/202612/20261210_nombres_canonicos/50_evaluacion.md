# Evaluación: nombres_canonicos

(fuente: `50_documentacion/encargos/202612/20261210_nombres_canonicos/50_log.md` leído completo, 560 líneas en el commit `docs(log)` `f0a6c24`, igual al reporte)

Sesión redactora del 2026-12-11 (sesión 34). La meta se cumplió en 12 minutos, con T1 y T2 completadas (`09c3c06` y `a229dd2`). Los siete invariantes quedaron en PASA y las 101 mediciones dieron su esperado. El motor publicado trae el nombre canónico de las 345 comunas y de los 73 establecimientos de Costa Central, y el resto del payload es idéntico. Las tres pruebas están en verde y las cinco sondas plantadas dispararon, todo medido en la estación (fuente: log, FASE 2 y FASE R). Comprobación propia, fuera del log: `docs/index.html` en `HEAD` trae `paraBuscar` (6 apariciones), y el `--stat` de los dos commits toca solo las cinco rutas del ALCANCE (fuente: `grep -c` y `git show --stat` en la estación).

El registro de errores trae cuatro filas: tres de origen `ejecucion` (EP-01 a EP-03) y una de origen `protocolo` (DP-01); ninguna de `encargo` ni de `entorno`. La tabla lleva una fila por la fila `protocolo`; las tres de `ejecucion` quedan confirmadas sin fila. Tres observaciones:

- **La disciplina de tandas se repite pese a estar escrita.** EP-02 y EP-03 (varias llamadas dependientes en una misma tanda) son del mismo tipo que los casos de E3, E3b y E2f que cita la guía de encargos (§9). Además, EP-01, la shell antes de `mktemp`, vuelve a aparecer. El log quedó en orden y ninguna cifra cambió, así que el veredicto APROBADO CON ADVERTENCIAS se mantiene. La acción corresponde a una sesión BIBLIOTECA y debe ser mecánica (un gancho o un control de `medir.R`), no más texto. Sin fila: el tipo y el origen son correctos.
- **DP-01 se confirma** y va a la misma sesión BIBLIOTECA. Es la tercera vez que aparece la regla de pre-registro de los commits (ordenación de la sesión 33, alertas y este encargo).
- **Lo que el encargo no midió** queda como pendiente del titular: la revisión visual en escritorio y en iPhone (buscador con y sin tildes, lista de establecimientos, comparación y pestaña Alertas). Siguen además dos pendientes de alcance: los nombres de región sin tildes y los establecimientos de los otros SLEP con el nombre del directorio oficial.

Pasos siguientes: el titular commitea esta evaluación y publica (`git push`); después revisa el sitio publicado.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| DP-01 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | el pre-registro a mano de cada commit (esperado con `<hash>` y obtenido en ediciones separadas) costó dos ediciones por commit sin evitar un riesgo; es la misma fila DP-01 de la ordenación de la sesión 33 y del encargo de alertas |

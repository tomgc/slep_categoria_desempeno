# Evaluación: pulido_motor

(fuente: `50_documentacion/encargos/202612/20261211_pulido_motor/50_log.md` leído completo, 584 líneas en el commit `docs(log)` `11acc2b`, igual al reporte)

Sesión redactora del 2026-12-11 (sesión 35). La meta se cumplió en 12 minutos: T1 y T2 completadas (`4e223f1` y `837ac75`), los siete invariantes en PASA y las 110 mediciones con su esperado, 106 por `medir.R` y 4 excepciones declaradas (fuente: log, FASE L paso 7 y `medir.R --revisar`). Del payload solo cambian los nombres de región: 16 regiones y 345 comunas con la región canónica, y el resto de los bloques es idéntico. Las cuatro pruebas están en verde, la prueba nueva de cobertura vacía falla con el paso 32 de partida por la causa que corrige (`causa 1`) y las seis sondas plantadas de FASE R dispararon, todo medido en la estación (fuente: log, FASE 2 y FASE R). La ficha validó al primer intento y el encargo no registró defectos de redacción.

El registro de errores trae cuatro filas: tres de origen `ejecucion` (EP-01 a EP-03) y una de origen `protocolo` (DP-01). La tabla lleva una fila por la de `protocolo` y otra por EP-01, cuyo tipo se corrige; EP-02 y EP-03 quedan confirmadas sin fila. Tres observaciones:

- **La shell antes de `mktemp` se repite por tercera vez** pese a estar escrita en negrita en §0.4: EP-03 de `20261209_ordenacion_repositorio`, EP-01 de `20261210_nombres_canonicos` y EP-01 de este encargo (fuente: `grep` de las filas `EP-` de los cinco logs de 202612). Lo grave es el orden, no el agrupamiento: se reclasifica como `orden_de_pasos`, el tipo con que lo registraron los encargos anteriores, para que el agregador lo cuente en el mismo grupo. La acción es un gancho de Claude Code que rechace la shell antes del testigo, en la sesión BIBLIOTECA de #26; más texto no lo va a evitar.
- **DP-01 se confirma.** La lectura B-P de T1 ya bajó a una sola llamada en este encargo (respuesta al DP-02 de `20261210_alertas_motor`), pero la regla de filas de texto de FASE R (protocolo §2.7 paso 2) obliga a releer los mismos diffs archivo por archivo: 8 llamadas sin hallazgo. Va a la revisión del protocolo en la misma sesión BIBLIOTECA.
- **Lo que el encargo no midió** queda como pendiente del titular: la revisión visual en el sitio publicado, en escritorio y en iPhone (regiones con tilde en el selector y en la comparación, trayectoria y detalle de Educación Media sin 2016, tabla de Alertas). El botón «Mostrar 50 más» no se verá con los datos de hoy (Costa Central tiene 11 alertas, fuente: log, T2 paso 3); se verá con la base nacional (#22). La nota 9 del cierre es correcta y queda como observación: el paso 32 toma los nombres de región de `comunas_chile.parquet`, así que una región sin establecimientos activos quedaría sin nombre (hoy están las 16).

Pasos siguientes: el titular commitea esta evaluación y publica (`git push`); después revisa el sitio publicado.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| EP-01 | corrige | ejecucion | orden_de_pasos | no_aplica | otro | gancho | la falta es la shell antes de `mktemp`, no el agrupamiento; es el mismo error de dos encargos anteriores, registrado allí como `orden_de_pasos`, y el texto en negrita no lo evitó |
| DP-01 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | la relectura de diffs archivo por archivo en FASE R repitió la lectura B-P de T1 sobre blobs con md5 idéntico; 8 llamadas sin hallazgo |

# Evaluación: ajustes de la pestaña «Avances y alertas» y trayectoria alineada

(fuente: `50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_log.md` leído completo, 660 líneas, en el commit `docs(log)` `200ce76`)

Sesión redactora del 2026-12-18 (sesión 36). Meta cumplida. T1 (`87a86f5`) aplicó el parche: `33_app.jsx` y su transpilado en `33_motor_template.html` (trayectoria alineada con su leyenda y su recuadro emergente, resumen en párrafos con marcador armado por `resumenAlertas`, bloque fijo, panel de uso desplegable, frase retirada, regla duplicada de `.alertas-card-tit` retirada y relleno inferior de D36-19) y la decisión del 2026-12-18. T2 (`03f124d`) regeneró el motor y solo cambió `docs/index.html`. El payload del motor quedó idéntico al de `<H0>` en todos sus bloques, el motor trae las marcas de los ajustes y una sola regla `.alertas-card-tit`, la vista de trayectorias no cambió y el conjunto D-C1 conserva 9 SLEP y el md5 `af0f5c2f…` (fuente: log, 🔒1 en T2 y en FASE R sobre el blob commiteado). Ocho invariantes en PASA, las cinco pruebas del arnés en verde y FASE R APROBADO CON ADVERTENCIAS (8 ADVIERTE, ningún REPARA). Duración: 14 minutos (fuente: ficha del log).

Verificado por la sesión redactora después del encargo:

- `git show --stat`: T1 toca las tres rutas previstas (1003 inserciones, 460 eliminaciones), T2 solo `docs/index.html` y `docs(log)` el expediente y el índice (fuente: `git show --stat 87a86f5 03f124d 200ce76` en la estación).
- La app, el template y la decisión en `HEAD` tienen los md5 del parche: `5170739…`, `cf82e32…` y `32513f2…` (fuente: `git show HEAD:<ruta> | md5sum` en la estación).
- El `docs/index.html` commiteado es igual, bloque por bloque, a la vista previa que aprobó el titular, regenerada por la sesión redactora con el mismo template: 10 de 10 bloques del payload iguales y el HTML fuera del payload igual. Su payload también es igual al del motor de `40522e2` (fuente: decodificación de los payloads en el entorno de la sesión).
- El motor commiteado trae los tres rellenos de D36-19 (fuente: `grep -c` en la estación, 3).
- `c46ece0..HEAD` no trae atribución a la herramienta (fuente: `git log` filtrado, 0 coincidencias).

Tres observaciones:

- **EP-10 quedó fuera de la tabla.** El ejecutor juntó una edición del log y un `git add` en una tanda durante FASE L y lo declaró en un `dato:`, sin fila en el registro, para no reabrir el bloque J y la ficha ya validados. Los errores de ejecución reales son 10, no 9; se cuentan aquí. El `git add` se repitió antes del commit, así que el log commiteado es la versión final.
- **Disciplina de tandas y del log.** EP-01 a EP-05, EP-08, EP-09 y EP-10 repiten el patrón de los encargos anteriores (lectura sin `limit=200`, llamadas en una misma tanda, orden de pasos), y EP-06 y EP-07, las anclas repetidas al editar el log. Ninguno cambió una medición. Es la cuarta corrida seguida con la lectura sin `limit` en el primer tramo: va a #26 con prioridad.
- **Protocolo.** DP-01 (relectura de FASE R de un texto que ya se leyó en T1 y cuyo md5 coincide, 13 llamadas) repite el DP-01 de `20261217_etiquetas_categoria` y de `20261217_avances_y_alertas`; DP-02 (lectura de nombres sobre un parche ya incrustado en el encargo, 9 llamadas) es la misma familia. A-07 (dos tramos del template leídos con filtro en FASE R) se acepta por la misma razón. Los tres van a #26.

Pendientes: el contrato v1 no describe el bloque `alertas` (#25); `slep_simce_adecuado` y `slep_idps` adoptan el diseño común en sus sesiones; el separador « · » de las otras vistas espera una decisión del titular para todo el sitio; la referencia nacional del resumen espera la ingesta de la región y del país 2026.

Pasos siguientes: el titular commitea esta evaluación y publica (`git push`), con lo que salen juntos los commits de `20261217_avances_y_alertas` y los de este encargo; luego borra la carpeta temporal del encargo.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| EP-01 | confirma | ejecucion | lectura_agrupada | no_aplica | otro | revision_regla | primer tramo sin `limit`, cuarta corrida seguida; va a #26 |
| EP-02 | confirma | ejecucion | lectura_agrupada | no_aplica | otro | ninguna | sin costo |
| EP-03 | confirma | ejecucion | lectura_agrupada | no_aplica | otro | ninguna | sin costo |
| EP-04 | confirma | ejecucion | orden_de_pasos | no_aplica | otro | ninguna | sin costo |
| EP-05 | confirma | ejecucion | orden_de_pasos | no_aplica | otro | ninguna | sin costo |
| EP-06 | confirma | ejecucion | edicion_del_log | no_aplica | otro | revision_regla | ancla repetida; se repite de los encargos anteriores; va a #26 |
| EP-07 | confirma | ejecucion | edicion_del_log | no_aplica | otro | ninguna | una llamada extra |
| EP-08 | confirma | ejecucion | medicion_en_tanda | no_aplica | otro | ninguna | sin costo |
| EP-09 | confirma | ejecucion | lectura_agrupada | no_aplica | otro | ninguna | sin costo |
| EP-10 | agrega | ejecucion | orden_de_pasos | no_aplica | otro | ninguna | declarado en `dato:`, fuera de la tabla y de la ficha; dos llamadas extra |
| DP-01 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | 13 llamadas sin riesgo evitado; tercera corrida seguida; va a #26 |
| DP-02 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | 9 llamadas sin riesgo evitado; va a #26 |

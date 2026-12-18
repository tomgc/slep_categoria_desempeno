# Evaluación: pestaña «Avances y alertas» con avances, prioridades y la opción «Todos»

(fuente: `50_documentacion/encargos/202612/20261217_avances_y_alertas/50_log.md` leído completo, 682 líneas, en el commit `docs(log)` `8bdcf0f`)

Sesión redactora del 2026-12-18 (sesión 36). Meta cumplida. T1 (`872588a`) aplicó el parche: reglas de avances y de prioridad en `10_utils/10_alertas.R`, tres controles nuevos en el paso 33, la pestaña en `33_app.jsx` y su transpilado, la prueba ampliada (36 casos de reglas y 10 de prioridad), el README y la decisión del 2026-12-17. T2 (`40522e2`) regeneró el motor y solo cambió `docs/index.html`. Lo publicado solo cambia en el bloque `alertas`: 73 filas, columnas previas idénticas, prioridad 3/5/3 (crítica, alta, seguimiento), avances 2/4/1 (salió de Insuficiente, ascenso sostenido, alto sostenido), sin filas con alerta y avance a la vez y sin alerta sin prioridad (fuente: log, 🔒1 en T2 y en FASE R sobre el blob). La vista de trayectorias es idéntica y el conjunto D-C1 conserva 9 SLEP y el md5 `af0f5c2f…`. La prueba ampliada falla con las reglas de `d65613a` (`alertas_vieja_rc 1`). Ocho invariantes en PASA, las siete pruebas en verde y FASE R APROBADO CON ADVERTENCIAS (7 ADVIERTE, ningún REPARA). Duración: 16 minutos (fuente: ficha del log).

Verificado por la sesión redactora después del encargo:

- `git show --stat`: T1 toca las siete rutas previstas (1216 inserciones, 325 eliminaciones), T2 solo `docs/index.html` y `docs(log)` el expediente y el índice (fuente: `git show --stat 872588a 40522e2 8bdcf0f` en la estación).
- Los siete archivos de T1 en `HEAD` tienen los md5 del parche, la decisión incluida (fuente: `git show HEAD:<ruta> | md5sum` en la estación).
- El `docs/index.html` publicado es igual, bloque por bloque, al que regeneró la sesión redactora con el mismo parche: 10 de 10 bloques del payload iguales y el HTML fuera del payload igual (fuente: decodificación de los dos payloads en el entorno de la sesión). Los md5 de los dos archivos difieren solo por la compresión.
- `d65613a..HEAD` no trae atribución a la herramienta (fuente: `git log` filtrado, 0 coincidencias).

Cuatro observaciones:

- **A-06 es un defecto del parche, no de la corrida.** El CSS declara dos veces `.alertas-card-tit` (líneas 965 y 970 del template); prevalece la segunda, con el peso que se aprobó. Es cosmético. Quedó registrado como error de la sesión redactora y se retira en el próximo encargo que toque el template.
- **La forma de la pestaña no tiene prueba automática, y el titular encontró un defecto al revisarla.** En la columna Trayectoria, cada fila dibuja solo los años de su serie alineados a la izquierda: las filas de Media (desde 2017) quedan corridas una posición respecto de las de Básica y los años no forman columnas (fuente: medición de la posición de cada rótulo de año en las 18 filas de Costa Central, en el motor regenerado por la sesión redactora: 2017 a 2026 en dos posiciones distintas cada uno). Es un defecto del parche, registrado como error de la sesión redactora. La corrección (cada fila dibuja todos los años de la tabla y deja vacío el año sin registro; la vista territorial no cambia) va en un encargo correctivo, junto con el retiro de la regla duplicada de A-06. El push espera a ese encargo.
- **Disciplina de tandas y del log.** EP-02 a EP-08 y EP-11 repiten el patrón de los encargos anteriores (llamadas independientes o dependientes en una misma tanda); EP-09 y EP-10, las anclas repetidas al editar el log. Ninguno cambió una medición. EP-11 quedó fuera de la tabla del punto 8 y se declaró en una línea `dato:`; se cuenta aquí.
- **Protocolo.** DP-01 (lectura de nombres sobre código sin texto de datos, 10 llamadas sin riesgo evitado) repite el DP-01 del encargo `20261217_etiquetas_categoria`; DP-02 propone medir los commits con `medir.R`; DE-01 pide un rótulo propio para la hora de cierre del log. Los tres van a #26.

Pendientes: el contrato v1 no describe el bloque `alertas` (#25); `slep_simce_adecuado` y `slep_idps` adoptan el diseño común (`claude/diseno_avances_y_alertas.md`) en sus sesiones.

Pasos siguientes: el titular commitea esta evaluación sin publicar y borra la carpeta temporal del encargo. El push de `40522e2` espera al encargo correctivo de la columna Trayectoria.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| EP-01 | confirma | ejecucion | otro | no_aplica | otro | revision_regla | lectura sin `limit=200`, patrón repetido; va a #26 |
| EP-02 | confirma | ejecucion | lectura_agrupada | no_aplica | otro | revision_regla | sin costo; patrón repetido; va a #26 |
| EP-03 | confirma | ejecucion | lectura_agrupada | no_aplica | otro | ninguna | sin costo; agravado por el tope de salida (FE-01) |
| EP-04 | confirma | ejecucion | medicion_en_tanda | no_aplica | otro | ninguna | llamadas dependientes; el md5 coincidió |
| EP-05 | confirma | ejecucion | medicion_en_tanda | no_aplica | otro | ninguna | sin costo |
| EP-06 | confirma | ejecucion | lectura_agrupada | no_aplica | otro | ninguna | sin costo |
| EP-07 | confirma | ejecucion | edicion_del_log | no_aplica | otro | ninguna | `cat >>` sin relectura; la línea quedó en su lugar |
| EP-08 | confirma | ejecucion | medicion_en_tanda | no_aplica | otro | ninguna | sin costo |
| EP-09 | confirma | ejecucion | edicion_del_log | no_aplica | otro | revision_regla | ancla repetida; se repite del encargo anterior; va a #26 |
| EP-10 | confirma | ejecucion | edicion_del_log | no_aplica | otro | ninguna | una llamada extra |
| EP-11 | confirma | ejecucion | orden_de_pasos | no_aplica | otro | ninguna | declarado en `dato:`, fuera de la tabla y de la ficha |
| DE-01 | confirma | encargo | ambiguedad_interpretada | conformidad | otro | revision_regla | rótulo propio para la hora de cierre del log; va a #26 |
| DP-01 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | 10 llamadas sin riesgo evitado; repite el DP-01 de `20261217_etiquetas_categoria`; va a #26 |
| DP-02 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | 6 llamadas sin riesgo evitado; va a #26 |
| FE-01 | confirma | entorno | limite_salida | no_aplica | otro | ninguna | diffs de más de 30 KB |
| FE-02 | confirma | entorno | compactacion_contexto | no_aplica | otro | ninguna | sin costo |

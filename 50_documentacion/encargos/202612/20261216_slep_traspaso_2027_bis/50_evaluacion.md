# Evaluación: SLEP con traspaso 2027 en el motor, reemisión con R 4.5.2

(fuente: `50_documentacion/encargos/202612/20261216_slep_traspaso_2027_bis/50_log.md` leído completo, 595 líneas en el commit `docs(log)` `35b939f`)

Sesión redactora del 2026-12-16 (sesión 36). Meta cumplida: T1 (`6e99ae6`) instaló por el parche la constante `ANIO_EN_CURSO <- 2026L` y la ventana prospectiva del paso 30, más la decisión nueva; T2 (`abb5e5a`) regeneró el motor y la vista con R 4.5.2. El motor pasa de 36 a 47 SLEP, con 11 nuevos con traspaso 2027 y 803 RBD agregados, y las filas publicadas antes quedan idénticas fila a fila frente a lo publicado con R 4.6.2; el referente municipal de la vista baja con las cifras que aceptó el titular (D36-5) (fuente: log, 🔒1 en T2 y FASE R, también sobre los blobs commiteados). Ocho invariantes en PASA, las cinco pruebas en verde y FASE R APROBADO CON ADVERTENCIAS (5 ADVIERTE, ningún REPARA). Duración: 12 minutos (fuente: ficha del log).

Cuatro observaciones:

- **El aviso de `fs` no tocó las cifras.** `run_all()` emitió «package 'fs' was built under R version 4.5.3» (`avisos 1`); era la rama prevista, `anio_en_curso 0` descartó el aviso de la constante y el 🔒1 pasó idéntico. FE-01 se confirma con origen `entorno`.
- **A-05 queda resuelta.** La cifra «54 comunas» de la decisión instalada coincide con el directorio de SLEP (54 comunas con traspaso 2027) y con el catálogo regenerado (54 comunas con establecimientos, 11 SLEP) (fuente: conteos de la sesión redactora sobre `20261126_directorio_slep_total_comuna.xlsx` y sobre `sleps_chile.parquet` regenerado con el parche en el contenedor).
- **Disciplina de tandas.** EP-01 a EP-05 se confirman como los registró el ejecutor, sin costo salvo cuatro llamadas extra por anclas repetidas al editar el log (EP-05). La lectura del encargo sin `limit` y las ediciones del log en una tanda se repiten en todas las corridas de esta semana: van a #26.
- **DP-01 y DP-02 se confirman** con `revision_regla`: el pre-registro manual de cada commit (seis llamadas extra) y la medición de 🔒1 cuatro veces sobre el mismo `docs/` no evitaron ningún desvío. La propuesta de DP-02 (medir 🔒1 una vez después del commit y una sobre el blob) va a #26.

Pasos siguientes: el titular commitea esta evaluación y publica (`git push`); después revisa en el sitio publicado los once SLEP con traspaso 2027 en el filtro SLEP, con sus comunas, y la cohorte 2027 en la vista de trayectorias.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| FE-01 | confirma | entorno | aviso_paquete | no_aplica | otro | ninguna | biblioteca global con fs compilado en R 4.5.3; rama prevista, sin efecto en las cifras |
| DP-01 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | pre-registro manual de tres commits, seis llamadas extra sin desvío; va a #26 |
| DP-02 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | 🔒1 medido cuatro veces sobre el mismo docs/; propuesta del ejecutor a #26 |

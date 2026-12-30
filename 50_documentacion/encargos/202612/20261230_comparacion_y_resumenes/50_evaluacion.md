# Evaluación: comparación con todas las dependencias y resúmenes del motor

(fuente: `50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/50_log.md` leído completo, 320 líneas, en el commit `docs(log)` `632de6b`)

Sesión redactora del 2026-12-30 (sesión 37). Meta cumplida, con las tres tareas completadas en 4 minutos activos, contra 13 estimados. T1 (`399a2de`) instaló el código y la prueba, T2 (`381df72`) regeneró el motor y T3 (`acc2de1`) versionó la metodología, el corpus y las decisiones. Los cuatro invariantes dan PASA. La FASE R quedó en APROBADO CON ADVERTENCIAS.

Verificado por la sesión redactora después del encargo:

- **Sitio publicado:** las dos páginas servidas son iguales a las de `docs/`: `418f100c45974a62a13907bda1fa53e4` y `18adb5dd0169de827d267be92f25bf69` (fuente: descarga del sitio y `md5sum`).
- **Límite declarado, resuelto:** el código, el pipeline y las diez pruebas dieron en Windows con R 4.5 lo mismo que en Linux, y `test_resumenes.R` encontró un navegador (fuente: anexo `50_pruebas.txt`).
- **Estado del repositorio:** nada por traer ni por publicar, con el árbol limpio (fuente: `git status` y `git rev-list`).

Observaciones:

- **Recuento propio de la FASE R, bueno.** Quien ejecuta contó por su cuenta las 22 fracciones de la decisión y comparó el JSON completo.
- **R-09 (ADVIERTE).** Las dos maquetas traen metadatos de procedencia. El titular pidió quitarlos el mismo día (#37).
- **Duda de #36,** resuelta por el titular el mismo día: `20261230_decision_medio_bajo_provisorio.md`.
- **Tabla de modelos:** se comparó con la página del fabricante después de entregar; no hay un sucesor del modelo de la celda (2026-12-30).
- **Pruebas a la vez:** el titular pidió dividir lo lento en partes que corran juntas. El guion del encargo siguiente ya corre las pruebas así.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| EP-01 | confirma | ejecucion | otro | no_aplica | otro | ninguna | costó dos llamadas y no afectó ningún resultado |

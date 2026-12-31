# Evaluación: separadores y palabras completas

(fuente: `50_documentacion/encargos/202612/20261230_separadores/50_log.md` leído completo, 283 líneas, en el commit `docs(log)` `f34b9dd`)

Sesión redactora del 2026-12-30 (sesión 37). Meta cumplida, con las tres tareas completadas en 3 minutos activos, contra 13 estimados. T1 (`5fa5562`) cambió los textos y su prueba, T2 (`1d93243`) regeneró el motor y T3 (`1b58c4a`) dejó la decisión, la maqueta y el registro. Los cuatro invariantes dan PASA y la FASE R quedó en APROBADO, sin hallazgos ni dudas.

Verificado por la sesión redactora después del encargo:

- **Sitio publicado:** las dos páginas servidas son iguales a las de `docs/`: `4cae03d024aaca3c26c1321a7f7e0962` y `18adb5dd0169de827d267be92f25bf69` (fuente: descarga del sitio y `md5sum`).
- **Pruebas:** las doce corrieron en Windows con navegador, sin fallas (fuente: anexo `50_pruebas.txt`).
- **Estado del repositorio:** `HEAD` igual a `origin/main`, con el árbol limpio (fuente: `git rev-parse` y `git status`).

Observaciones:

- **Las cinco mediciones de la FASE R con salida distinta de su esperado literal no son fallas.** Su esperado está escrito como descripción («otro valor», «más de 2», «solo las rutas de los ALCANCE») o como resumen de una salida más larga, y lo obtenido lo cumple en las cinco.
- **Recuento propio de la FASE R, bueno.** Quien ejecuta comparó los datos byte a byte y contó los separadores en el código y en los datos: 18 puntos medios y 7 rayas largas antes, ninguno después.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| ninguno |  |  |  |  |  |  |  |

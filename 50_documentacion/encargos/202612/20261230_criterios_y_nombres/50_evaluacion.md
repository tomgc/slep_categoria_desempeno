# Evaluación: criterios de avances y alertas, y nombres de establecimientos

(fuente: `50_documentacion/encargos/202612/20261230_criterios_y_nombres/50_log.md` leído completo, 284 líneas, en el commit `docs(log)` `6c97bff`)

Sesión redactora del 2026-12-30 (sesión 37). Meta cumplida, con las tres tareas completadas en 3 minutos activos, contra 13 estimados. T1 (`cdd88ed`) instaló las reglas, la función de nombres y las pruebas; T2 (`bc6ea46`) regeneró el motor y T3 (`180060b`) versionó las decisiones y los registros. Los cuatro invariantes dan PASA y la FASE R quedó en APROBADO, con una reparación (`f01d666`) y sin dudas.

Verificado por la sesión redactora después del encargo:

- **Sitio publicado:** las dos páginas servidas son iguales a las de `docs/`: `069f46cf96b5866df90774b90e6adb70` y `18adb5dd0169de827d267be92f25bf69` (fuente: descarga del sitio y `md5sum`).
- **Límite declarado, resuelto:** las doce pruebas corrieron a la vez en Windows con R 4.5 y navegador, sin fallas (fuente: anexo `50_pruebas.txt`).
- **Estado del repositorio:** `HEAD` igual a `origin/main`, con el árbol limpio (fuente: `git status` y `git rev-parse`).
- **Lo que quedaba al titular:** la línea de las instrucciones locales que citaba hasta la MT-14 se corrigió por la carpeta conectada.
- **Defecto de la prueba nueva:** `test_resumenes.R` dejaba un CSV en Descargas en cada corrida. Se corrige junto con esta evaluación.

Observaciones:

- **Recuento propio de la FASE R, bueno.** Quien ejecuta reescribió las reglas como patrones sobre la serie y no encontró diferencias en 10.460 filas.
- **Una medición con comillas cortadas** (el control del candado 2) terminó en error de sintaxis; se repitió con otra forma y pasó. Sin efecto.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| DE-01 | confirma | encargo | texto_instalado_impreciso | conformidad | PAT-07 | ninguna | R-01: la cita a la MT-14 en el README, reparada en `f01d666` |
| DE-02 | corrige | encargo | texto_instalado_impreciso | tecnico | PAT-02 | ninguna | el encabezado de la prueba dice que no deja salidas, y dejaba un CSV en Descargas; lo detectó la sesión redactora en el repaso |

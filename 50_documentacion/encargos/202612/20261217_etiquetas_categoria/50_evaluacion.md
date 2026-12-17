# Evaluación: etiquetas de categoría en lista cerrada y validaciones que detienen (#22, parte 1)

(fuente: `50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_log.md` leído completo, 596 líneas, en el commit `docs(log)` `f04f274`)

Sesión redactora del 2026-12-17 (sesión 36). Meta cumplida. T1 (`6fab648`) instaló el parche: `10_utils/10_categoria.R` con la lista cerrada de diez etiquetas, el paso 31 con las validaciones 6.1 a 6.3 en `stop`, F3 corregida en `tests/auditar_cifras.R`, dos pruebas nuevas y la decisión del 2026-12-17. T2 (`fff24d3`) regeneró el motor; solo cambió `docs/index.html` (1 línea, la fecha) y `docs/trayectorias.html` quedó con los mismos bytes. El payload del motor y la vista son idénticos a los de `ac21ec3`, y el conjunto D-C1 conserva 9 SLEP y el md5 `af0f5c2f…` (fuente: log, 🔒1 en T2 y en FASE R sobre el blob). Las pruebas nuevas pasan con el código nuevo y fallan con el de `ac21ec3` (`categoria_vieja_rc 1`, `f3_vieja_rc 1`). Ocho invariantes en PASA, las siete pruebas en verde y FASE R APROBADO CON ADVERTENCIAS (5 ADVIERTE). Duración: 13 minutos (fuente: ficha del log).

Verificado por la sesión redactora en la estación, después del encargo:

- `git show --stat` de los tres commits: T1 toca las seis rutas previstas (391 inserciones, 32 eliminaciones), T2 solo `docs/index.html` y `docs(log)` el expediente y el índice.
- `ETIQUETAS_CATEGORIA` tiene las diez claves de la decisión, con sus categorías y sus motivos. Las tres equivalencias medidas son POR TAMAÑO con BAJA MATRICULA, POR DATOS FALTANTES con FALTA DE INFORMACION, y PROVISORIO (NUEVO) con MEDIO-BAJO (NUEVO).
- El diff del paso 31 cambia exactamente tres `warning(` por `stop(`.

Tres observaciones:

- **A-04 no es un riesgo práctico.** `stringi` 1.8.7 está en `renv.lock` y lo importan `stringr`, `janitor` y `snakecase` (fuente: lectura de `renv.lock` como JSON en la estación). No puede faltar si el pipeline corre. Igual conviene declararlo en la lista de paquetes que verifica `entorno.sh` en el próximo encargo que toque el entorno.
- **Pendientes de prueba (A-05 y 6.1 a 6.3).** F3 no tiene un caso plantado de una fila con EE sin par en el recálculo, y las validaciones 6.1 a 6.3 no tienen un caso plantado que muestre la detención. Ninguno cambia cifras. Van a la parte 2 del #22, junto con el cotejo de la base nacional 2026 cuando la Agencia la publique.
- **Disciplina de tandas.** EP-01 a EP-05 repiten los patrones de los dos encargos anteriores: lectura sin `limit=200`, llamadas dependientes en una tanda y anclas repetidas en el log, todas sin efecto en el resultado. DP-01 propone que la relectura de FASE R pueda citar la lectura B-P de T1 cuando el blob coincide, y DP-02 que la regresión completa de FASE R se repita solo si FASE R reparó algo. Las dos van a #26.

Pasos siguientes: el titular commitea esta evaluación y publica (`git push`). El sitio no cambia salvo la fecha de generación.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| EP-01 | confirma | ejecucion | lectura_agrupada | no_aplica | otro | revision_regla | tercera vez seguida (`_bis`, `dc1`); va a #26 |
| EP-02 | confirma | ejecucion | otro | no_aplica | otro | ninguna | sin costo |
| EP-03 | confirma | ejecucion | medicion_en_tanda | no_aplica | otro | ninguna | sin costo |
| EP-04 | confirma | ejecucion | edicion_del_log | no_aplica | otro | ninguna | una llamada extra |
| EP-05 | confirma | ejecucion | edicion_del_log | no_aplica | otro | revision_regla | una llamada extra; se repite de `dc1` (EP-05); va a #26 |
| DP-01 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | 6 llamadas extra sin riesgo evitado; va a #26 |
| DP-02 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | 1 minuto sin riesgo evitado; va a #26 |

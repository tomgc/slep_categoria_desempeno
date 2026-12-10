# Evaluación: ordenacion_repositorio

(fuente: `50_documentacion/encargos/202612/20261209_ordenacion_repositorio/50_log.md` leído completo, 602 líneas)

Sesión redactora del 2026-12-10 (sesión 33). El número de líneas coincide con el de la última línea del reporte (602). El registro de errores del log trae siete filas: cuatro de origen `ejecucion` (EP-01 a EP-04), una de origen `encargo` (DE-01), una de origen `protocolo` (DP-01) y una de origen `entorno` (FE-01). La tabla lleva una fila por cada fila `encargo` y `protocolo` (protocolo §1.2 paso 5). Las cuatro filas `ejecucion` y la de `entorno` quedan confirmadas sin fila.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| DE-01 | confirma | encargo | premisa_refutada | simulacion | otro | checklist | la premisa «el inventario corre igual en Windows» se dejó como hipótesis con rama, pero la simulación corrió en un contenedor Linux que no puede reproducir la resolución de `bash` desde R en Windows; el redactor debió pedir al titular una medición en la estación (`Rscript -e "Sys.which('bash')"`) antes de redactar |
| DP-01 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | el pre-registro a mano del commit (esperado con `<hash>` y obtenido en ediciones separadas) costó tres llamadas extra sin evitar un riesgo en esta corrida; se propone al kit en una sesión BIBLIOTECA |

## Juicio del redactor

- Resultado: parcial, por la rama prevista. Bloques 0 a 5 aplicados (3068d04, 2cc303f); censo de 4 desvíos a 0 con 3 excepciones (fuente: log, FASE 2 y FASE 4).
- La rama funcionó como se diseñó: T3 no corrió, T4 cerró sin bloque 6, los seis invariantes dan PASA y R-04 a R-06 difieren solo por la rama.
- El bloque 5 queda coherente sin el bloque 6: `.gitignore` del bloque 5 (`a7f35c4b…`), `_archivo/` versionado con 5 rutas y marcador con el bloque 6 «no registrado» (fuente: log, FASE R, R-03 y R-06).
- Aviso no anotado en el log: los dos reportes de censo de `anexos/` salieron de R con CRLF y git los normalizó a LF en el índice (fuente: reporte del ejecutor). Sin efecto en los datos.

## Dudas del log y respuesta propuesta

1. «¿Se corre el bloque 6 sin inventario en la estación?»: no. Sin el inventario no hay esperado para `regla_contradictoria` ni medición de la I10.
2. «¿Se corrige la llamada a `bash` del inventario del kit para Windows antes de correr el bloque 6?»: la corrección del kit va a una sesión BIBLIOTECA. Para este repositorio, el bloque 6 corre en un encargo nuevo que antepone el bash de Git al `PATH` del proceso R, declarado en el encargo y medido en su FASE 0 (decisión del titular).

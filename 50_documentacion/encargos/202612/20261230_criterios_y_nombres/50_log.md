---
expediente: 50_documentacion/encargos/202612/20261230_criterios_y_nombres
repo: slep_categoria_desempeno
protocolo: "v1.18"
encargo_md5: "33bf0dc78132c74e441a3c9e2468f60b"
origen: ninguno
inicio: 2026-12-30T15:01:31-03:00
fin: 2026-12-30T15:05:05-03:00
hash_inicial: "b85a38f"
hash_final: "f01d666"
auditoria_redaccion: {nivel: 3, puntaje: 5, rondas: 1, bloquea: 0, corregir: 3, menor: 4, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 3, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO", bloquea: 0, repara: 1, advierte: 0, reparados: 1}
invariantes: {pasa: 4, total: 4}
errores_por_origen: {ejecucion: 0, encargo: 0, protocolo: 0, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 0
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: 13, duracion_min: 4, espera_humana_min: 0, duracion_activa_min: 3, desvio_estimacion: 0.23}
push: "autorizado"
---

# Log: Encargo autónomo dirigido por meta: criterios de avances y alertas, y nombres de establecimientos

- **Meta:** que el motor publicado ordene los avances y las alertas con los criterios que aprobó el titular y muestre bien escritos los nombres de los establecimientos, sin cambiar ninguna categoría ni conteo, con sus pruebas y sus decisiones versionadas.
- **Repo y rama:** slep_categoria_desempeno main
- ENTORNO: la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz del repositorio `slep_categoria_desempeno`; el kit es su carpeta hermana. R 4.5 con la biblioteca global (decisión D36-6): todo `Rscript` va con `--no-init-file`. Red solo para `git fetch`, `git push` y, si falta, instalar el paquete `yaml`. Nadie está mirando
- EJECUCIÓN: celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- ESTIMACIÓN: 13 min (rango 11.5 a 18.5; celda C-INS con claude-opus-5-5, modelo anterior de la celda, n = 35 encargos)
- AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 5: C1, C4 y C8); anexo al final
- MARCO: `../herramientas_dev/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- PEDIDOS: #38, #39
- Grafo: T1 → T2 → T3

## J. Juicio
- Meta y resultado: que el motor publicado ordene los avances y las alertas con los criterios que aprobó el titular y muestre bien escritos los nombres de los establecimientos, sin cambiar ninguna categoría ni conteo, con sus pruebas y sus decisiones versionadas. → cumplida
- Estado por tarea: T1 completada; T2 completada; T3 completada
- Commits: 4 en b85a38f..f01d666, de los cuales 1 fix(auditoria).
- Auditoría (FASE R): APROBADO; hallazgos B/R/A = 0/1/0; reparados 1; abiertos 0.
- Auditoría de redacción: nivel 3 (puntaje 5); rondas 1; BLOQUEA/CORREGIR/MENOR = 0/3/4; MENOR abiertos 0
- Invariantes: 4/4 PASA; FALLA: ninguno.
- Cifras críticas: intactas: ninguna categoría, conteo ni porcentaje cambia (no previsto 0 en el candado 1, trayectorias idénticas); cambian los nombres y las filas de avances y alertas, que es lo aprobado
- Decisiones autónomas de mayor riesgo: ninguna
- Desviaciones respecto del encargo: ninguna
- Calidad del encargo: ninguno
- Dudas abiertas: ninguna
- Errores propios: ninguno
- Qué debe verificar el revisor por sí mismo: nada fuera de la auditoría
- No publicado / queda al usuario: el archivo local de instrucciones del proyecto, sección 11, que git ignora, todavía dice «reglas MT-01 a MT-14»: cambiar a MT-15 a mano, porque está fuera del alcance
- Ejecución: celda C-INS; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado 13; duración 4 min (activa 3); compactaciones de contexto 0.

## Registro por fase

### FASE 0: log y punto de partida
dato: inicio 2026-12-30T15:01:31-03:00
dato: partida 776d557
dato: encargo_md5 33bf0dc78132c74e441a3c9e2468f60b
dato: marco leído, md5 9642af2152bd7b9fe780b842b868a548, el que cita el encargo
medir: `git branch --show-current; git rev-list --count origin/main..HEAD; git rev-list --count HEAD..origin/main`
esperado: main / 1 / 0
obtenido: main / 1 / 0
medir: `git status --porcelain --untracked-files=all | grep -v 20261230_criterios_y_nombres/ | cut -c4- | sort | xargs md5sum | cut -c1-32 | sort | md5sum | cut -c1-32; sed 's/ .*//' 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_md5_documentos.txt | sort | md5sum | cut -c1-32`
esperado: 68d9ec2152f2f510a7e37cc9888a223d / 68d9ec2152f2f510a7e37cc9888a223d
obtenido: 68d9ec2152f2f510a7e37cc9888a223d / 68d9ec2152f2f510a7e37cc9888a223d
medir: `git diff --stat 776d557 HEAD -- . ':!50_documentacion/encargos' | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_0_entorno_esperado.txt | tail -1`
esperado: comparadas: 7 | difieren: 0
obtenido: comparadas: 7 | difieren: 0
medir: `Rscript --no-init-file -e 'cat(requireNamespace("yaml", quietly = TRUE))'`
esperado: TRUE
obtenido: TRUE
Estado: completada
Commits: b85a38f docs(encargo): criterios de avances y alertas, y nombres de establecimientos
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (5 mediciones)
Alcance: 7 rutas en sus commits: 50_documentacion/encargos/202612/20261230_criterios_y_nombres/50_encargo.md, 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_0_entorno_esperado.txt, 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_codigo.patch, 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_correr.sh, 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_md5_codigo.txt, 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_md5_documentos.txt, 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_verificar_datos.R; 8 con cambios sin commitear en el árbol
dato: md5 del encargo igual al de la ficha
Regresión: sin commits de código en este repositorio
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-30T15:01:58-03:00

### FASE T1: el código y sus pruebas
dato: inicio 2026-12-30T15:01:59-03:00
dato: partida b85a38f
medir: `T="${TMPDIR:-/tmp}/criterios"; git show HEAD:docs/index.html > "$T/motor_antes.html"; grep -c "Uint8Array.from(atob" "$T/motor_antes.html"`
esperado: 1
obtenido: 1
medir: `git apply --index 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_codigo.patch; echo $?`
esperado: 0
obtenido: 0
medir: `md5sum -c --quiet 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_md5_codigo.txt; echo $?`
esperado: 0
obtenido: 0
medir: `git diff --cached --name-only | wc -l | tr -d ' '`
esperado: 17
obtenido: 17
Estado: completada
Commits: cdd88ed feat(motor): insuficiente siempre en prioridad critica, reglas nuevas y nombres bien escritos
Cambios sustantivos: se aplicó el parche: las reglas de 10_alertas.R con sus dos tipos nuevos, la función común de nombres y sus listas, el paquete yaml en el pipeline y las pruebas; el diff se leyó antes de commitear
Verificación: los tripletes de arriba (4 mediciones)
Alcance: 17 rutas en sus commits: 00_run_all.R, 10_utils/10_alertas.R, 10_utils/10_nombres_canonico.R, 10_utils/10_reglas_nombres.yml, 30_procesamiento/30_construir_auxiliares.R, 30_procesamiento/33_app.jsx, 30_procesamiento/33_generar_html.R, 30_procesamiento/33_motor_template.html y 9 más; 8 con cambios sin commitear en el árbol
dato: md5 del encargo igual al de la ficha
Regresión: las PRUEBAS corren en T2, sobre el motor regenerado
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-30T15:02:18-03:00

### FASE T2: el motor
dato: inicio 2026-12-30T15:02:19-03:00
dato: partida cdd88ed
medir: `T="${TMPDIR:-/tmp}/criterios"; bash 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_correr.sh pipeline "$T"`
esperado: Ejecutados: 30, 31, 32, 33, 35 / SLEP 45 (filas 405), referente 9 filas / codigo 0
obtenido: Ejecutados: 30, 31, 32, 33, 35 / SLEP 45 (filas 405), referente 9 filas / codigo 0
medir: `T="${TMPDIR:-/tmp}/criterios"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_verificar_datos.R "$T/motor_antes.html" docs/index.html 2>/dev/null`
esperado: bloques iguales 6 de 6 | nombres que cambian 10874 de 10945 (Costa Central 2) | alerta 300 | avance 850 | prioridad 586 | no previsto 0 | pagina 3034b7bc59856176f72dfd5af5401aca
obtenido: bloques iguales 6 de 6 | nombres que cambian 10874 de 10945 (Costa Central 2) | alerta 300 | avance 850 | prioridad 586 | no previsto 0 | pagina 3034b7bc59856176f72dfd5af5401aca
medir: `T="${TMPDIR:-/tmp}/criterios"; bash 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_correr.sh pruebas "$T"`
esperado: pruebas 12 | fallan 0 | sin navegador 0
obtenido: pruebas 12 | fallan 0 | sin navegador 0
medir: `git status --porcelain -- docs | tr -d ' '`
esperado: Mdocs/index.html
obtenido: Mdocs/index.html
Estado: completada
Commits: bc6ea46 feat(deploy): motor con los criterios nuevos y los nombres bien escritos
Cambios sustantivos: docs/index.html regenerado con el pipeline: cambian los nombres y las filas de avances y alertas; docs/trayectorias.html quedó idéntico
Verificación: los tripletes de arriba (4 mediciones)
Alcance: 1 ruta en sus commits: docs/index.html; 8 con cambios sin commitear en el árbol
dato: md5 del encargo igual al de la ficha
Regresión: las doce PRUEBAS, a la vez, sobre el motor regenerado: ninguna falla y el navegador respondió; detalle en anexos/50_pruebas.txt
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-30T15:03:46-03:00

### FASE T3: las decisiones y los registros
dato: inicio 2026-12-30T15:03:47-03:00
dato: partida bc6ea46
medir: `md5sum -c --quiet 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_md5_documentos.txt; echo $?`
esperado: 0
obtenido: 0
medir: `git add -- $(cut -c35- 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_md5_documentos.txt); git diff --cached --name-only | wc -l | tr -d ' '`
esperado: 8
obtenido: 8
Estado: completada
Commits: 180060b docs(proyecto): decisiones de criterios de alertas y de nombres de establecimientos
Cambios sustantivos: entran las dos decisiones nuevas, sus remisiones en las tres anteriores, la regla MT-15 y los dos registros de la sesión
Verificación: los tripletes de arriba (2 mediciones)
Alcance: 8 rutas en sus commits: 50_documentacion/activa/50_metodologia_categoria_desempeno.md, 50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md, 50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md, 50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md, 50_documentacion/activa/decisiones/20261230_decision_criterios_avances_y_alertas.md, 50_documentacion/activa/decisiones/20261230_decision_nombres_establecimientos.md, 50_documentacion/andamios/20261229_errores_asistente_sesion37.md, 50_documentacion/andamios/20261229_pendientes_sesion37.md; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: sin commits de código en este repositorio
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-30T15:03:58-03:00

### FASE R: auditoría y reparación
dato: inicio 2026-12-30T15:03:59-03:00
dato: partida 180060b
medir: `grep -c 'MT-01 a MT-15' README.md`
esperado: 1
obtenido: 1
medir: `T="${TMPDIR:-/tmp}/criterios"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_verificar_datos.R "$T/motor_antes.html" docs/index.html 2>/dev/null`
esperado: bloques iguales 6 de 6 | nombres que cambian 10874 de 10945 (Costa Central 2) | alerta 300 | avance 850 | prioridad 586 | no previsto 0 | pagina 3034b7bc59856176f72dfd5af5401aca
obtenido: bloques iguales 6 de 6 | nombres que cambian 10874 de 10945 (Costa Central 2) | alerta 300 | avance 850 | prioridad 586 | no previsto 0 | pagina 3034b7bc59856176f72dfd5af5401aca
medir: `T="${TMPDIR:-/tmp}/criterios"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/50_verificar_datos.R docs/index.html "$T/motor_antes.html" 2>/dev/null > "$T/inverso.txt"; rc=$?; grep -oE 'no previsto [0-9]+' "$T/inverso.txt"; echo codigo $rc`
esperado: no previsto 4 / codigo 1
obtenido: no previsto 4 / codigo 1
medir: `md5sum docs/trayectorias.html | cut -c1-32`
esperado: 18adb5dd0169de827d267be92f25bf69
obtenido: 18adb5dd0169de827d267be92f25bf69
medir: `[ "$(md5sum docs/index.html `
esperado: distinto
obtenido: /usr/bin/bash: -c: line 2: unexpected EOF while looking for matching `)'
medir: `git diff --name-only b85a38f..HEAD -- 00_run_all.R 10_utils 20_insumos 30_procesamiento | wc -l | tr -d ' '`
esperado: 8
obtenido: 8
medir: `git diff --name-only b85a38f..HEAD | wc -l | tr -d ' '`
esperado: 26
obtenido: 26
medir: `T="${TMPDIR:-/tmp}/criterios"; Rscript --no-init-file tests/test_nombres.R "$T/motor_antes.html" > "$T/plantado.txt" 2>&1; echo $?; grep -c 'RBD 2749' "$T/plantado.txt"`
esperado: 1 / 1
obtenido: 1 / 1
medir: `for f in 10_nombres_canonico.R 10_reglas_nombres.yml; do cmp -s 10_utils/$f ../herramientas_dev/compartido/datos/$f && echo igual || echo distinto; done`
esperado: igual / igual
obtenido: igual / igual
medir: `cat 50_documentacion/encargos/202612/20261230_criterios_y_nombres/50_log.md 50_documentacion/encargos/202612/20261230_criterios_y_nombres/anexos/* | grep -acE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]'`
esperado: 0
obtenido: 0
medir: `printf '%s%s\n' 12.345.678 -5 | grep -acE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]'`
esperado: 1
obtenido: 1
medir: `git push --dry-run origin HEAD >/dev/null 2>&1; echo $?`
esperado: 0
obtenido: 0
medir: `md5sum docs/index.html | grep -c 18adb5dd0169de827d267be92f25bf69`
esperado: 0
obtenido: 0

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | El README cita todas las reglas que obligan al motor | git grep MT-14 fuera de los expedientes | MT-01 a MT-15 | MT-01 a MT-14 | REPARA | una línea del README | f01d666 | medido otra vez, y leído el diff |
| R-02 | La prioridad y el avance de cada fila publicada siguen las reglas de la decisión | código propio en R, con las reglas escritas como patrones sobre la serie del parquet | 0 y 0 distintas en 10460 filas | 0 y 0 | ninguna | ninguna | bc6ea46 | con el motor anterior ve 586 y 850 distintas |
| R-03 | Las cifras de la decisión de criterios (tabla de lo publicado, tabla de riesgo, 254 filas, 341 y 170) salen de los dos motores | el mismo código propio, sobre los dos motores y el parquet | las de la decisión | idénticas, país y Costa Central | ninguna | ninguna | 180060b | no aplica |
| R-04 | Las cifras y los ejemplos de la decisión de nombres salen de los dos motores | el mismo código propio | 10874 de 10945, 2 en Costa Central, 2 ejemplos del límite | idénticas | ninguna | ninguna | 180060b | no aplica |
| R-05 | Tarjetas, nota metodológica, suite y decisiones dicen las reglas de 10_alertas.R | lectura de los diffs, archivo por archivo | sin contradicciones | sin contradicciones | ninguna | ninguna | cdd88ed | no aplica |
| R-06 | La prueba de nombres ve un motor malo | test_nombres.R sobre el motor anterior | falla en el RBD 2749 | falla en el RBD 2749 | ninguna | ninguna | bc6ea46 | no aplica |
| R-07 | Las copias de la función de nombres son las del kit | cmp de los dos archivos | igual, igual | igual, igual | ninguna | ninguna | cdd88ed | no aplica |
| R-08 | Todo lo cambiado está en los ALCANCE, sin datos personales ni firmas | git diff --name-only, git status y lectura de los mensajes | 26 rutas, todas en los ALCANCE | 26 rutas, todas en los ALCANCE | ninguna | ninguna | f01d666 | no aplica |

Estado: completada
Commits: f01d666 fix(auditoria): R-01 el README cita las reglas hasta la MT-15
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (13 mediciones, 1 con salida distinta de su esperado literal)
Alcance: 1 ruta en sus commits: README.md; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: las PRUEBAS pasaron sobre bc6ea46; después solo cambiaron documentos y una línea del README, que ninguna prueba lee
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-30T15:04:59-03:00

## Cierre

1. **Resumen:** meta cumplida; 3 de 3 tareas completadas; auditoría: aprobado.
2. **Inventario de commits** (de `git log`):
   - cdd88ed feat(motor): insuficiente siempre en prioridad critica, reglas nuevas y nombres bien escritos
   - bc6ea46 feat(deploy): motor con los criterios nuevos y los nombres bien escritos
   - 180060b docs(proyecto): decisiones de criterios de alertas y de nombres de establecimientos
   - f01d666 fix(auditoria): R-01 el README cita las reglas hasta la MT-15
3. **Tabla de auditoría:** en la sección de FASE R.
4. **Verificación de invariantes:**
   - 🔒 1, solo cambia lo aprobado y la página es la probada: PASA (no previsto 0, página 3034b7bc59856176f72dfd5af5401aca; el control inverso da 4)
   - 🔒 2, la vista de trayectorias no cambia: PASA (md5 18adb5dd0169de827d267be92f25bf69; el control da otro)
   - 🔒 3, los insumos y el resto del pipeline no se tocan: PASA (8 rutas; sin filtro son 26)
   - 🔒 4, ningún RUT en el log ni en los anexos: PASA (0; el control da 1)
5. **Decisiones del usuario registradas:** las del encargo; ninguna nueva.
6. **Estado de cifras y datos críticos:** intactas: ninguna categoría, conteo ni porcentaje cambia (no previsto 0 en el candado 1, trayectorias idénticas); cambian los nombres y las filas de avances y alertas, que es lo aprobado
7. **Dudas y pendientes consolidados:** ninguno
8. **Registro de errores:**

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| ninguno |  |  |  |  |  |  |  |  |  |  |  |

9. **Notas para el revisor:** ninguna
10. **Estado de cierre:** el archivo local de instrucciones del proyecto, sección 11, que git ignora, todavía dice «reglas MT-01 a MT-14»: cambiar a MT-15 a mano, porque está fuera del alcance
11. **Calidad del encargo:** las filas de origen `encargo` del registro.
12. **Fricciones de entorno:** las filas de origen `entorno` del registro.
13. **Intervenciones y tiempos:** sin intervenciones. Inicio 2026-12-30T15:01:31-03:00, fin 2026-12-30T15:05:05-03:00.

dato: mediciones 28, sin medir.R 0, con resultado 28

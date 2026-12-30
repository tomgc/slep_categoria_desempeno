---
expediente: 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio
repo: slep_categoria_desempeno
protocolo: "v1.18"
encargo_md5: "70fa8fbb58c53e27b77ecdfec44e96b0"
origen: ninguno
inicio: 2026-12-30T13:48:32-03:00
fin: 2026-12-30T13:51:46-03:00
hash_inicial: "e8dad4c"
hash_final: "f5dba52"
auditoria_redaccion: {nivel: 3, puntaje: 5, rondas: 1, bloquea: 0, corregir: 9, menor: 8, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 3, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO", bloquea: 0, repara: 0, advierte: 0, reparados: 0}
invariantes: {pasa: 4, total: 4}
errores_por_origen: {ejecucion: 1, encargo: 0, protocolo: 0, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 0
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: 13, duracion_min: 3, espera_humana_min: 0, duracion_activa_min: 3, desvio_estimacion: 0.23}
push: "autorizado"
---

# Log: Encargo autónomo dirigido por meta: «Medio-Bajo provisorio» no cuenta como evaluación

- **Meta:** que el motor publicado diga qué establecimientos tienen una categoría provisoria y que ningún avance ni alerta se apoye en ella, sin cambiar ninguna distribución, con su prueba y su decisión versionadas.
- **Repo y rama:** slep_categoria_desempeno main
- ENTORNO: la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz del repositorio `slep_categoria_desempeno`; el kit es su carpeta hermana. R 4.5 con la biblioteca global (decisión D36-6): todo `Rscript` va con `--no-init-file`. Red solo para `git fetch` y `git push`. Nadie está mirando
- EJECUCIÓN: celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- ESTIMACIÓN: 13 min (rango 11.5 a 18.5; celda C-INS con claude-opus-5-5, modelo anterior de la celda, n = 35 encargos)
- AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 5: C1, C4 y C8); anexo al final
- MARCO: `../herramientas_dev/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- PEDIDOS: #36
- Grafo: T1 → T2 → T3

## J. Juicio
- Meta y resultado: que el motor publicado diga qué establecimientos tienen una categoría provisoria y que ningún avance ni alerta se apoye en ella, sin cambiar ninguna distribución, con su prueba y su decisión versionadas. → cumplida
- Estado por tarea: T1 completada; T2 completada; T3 completada
- Commits: 3 en e8dad4c..f5dba52, de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO; hallazgos B/R/A = 0/0/0; reparados 0; abiertos 0.
- Auditoría de redacción: nivel 3 (puntaje 5); rondas 1; BLOQUEA/CORREGIR/MENOR = 0/9/8; MENOR abiertos 0
- Invariantes: 4/4 PASA; FALLA: ninguno.
- Cifras críticas: intactas las distribuciones y la vista de trayectorias (no previsto 0; md5 de trayectorias igual); cambian 191 filas de avances y alertas, todas de establecimientos con la etiqueta provisoria, que es lo aprobado
- Decisiones autónomas de mayor riesgo: ninguna
- Desviaciones respecto del encargo: ninguna
- Calidad del encargo: ninguno
- Dudas abiertas: ninguna
- Errores propios: 1 en el registro
- Qué debe verificar el revisor por sí mismo: nada fuera de la auditoría
- No publicado / queda al usuario: nada
- Ejecución: celda C-INS; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado 13; duración 3 min (activa 3); compactaciones de contexto 0.

## Registro por fase

### FASE 0: log y punto de partida
dato: inicio 2026-12-30T13:48:32-03:00
dato: partida 632de6b
dato: encargo_md5 70fa8fbb58c53e27b77ecdfec44e96b0
dato: marco leído, md5 9642af2152bd7b9fe780b842b868a548, el que cita el encargo
medir: `git branch --show-current; git rev-list --count origin/main..HEAD; git rev-list --count HEAD..origin/main`
esperado: main / 1 / 0
obtenido: main / 1 / 0
medir: `git status --porcelain --untracked-files=all | grep -v 20261230_medio_bajo_provisorio/ | cut -c4- | sort | xargs md5sum | cut -c1-32 | sort | md5sum | cut -c1-32; sed 's/ .*//' 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_md5_documentos.txt | sort | md5sum | cut -c1-32`
esperado: 4a45d91c0890c1b2f4e7dd480bbd7ec5 / 4a45d91c0890c1b2f4e7dd480bbd7ec5
obtenido: 4a45d91c0890c1b2f4e7dd480bbd7ec5 / 4a45d91c0890c1b2f4e7dd480bbd7ec5
medir: `git diff --stat 632de6b HEAD -- . ':!50_documentacion/encargos' | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_0_entorno_esperado.txt | tail -1`
esperado: comparadas: 7 | difieren: 0
obtenido: comparadas: 7 | difieren: 0
Estado: completada
Commits: e8dad4c docs(encargo): medio-bajo provisorio fuera de avances y alertas
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (4 mediciones)
Alcance: 7 rutas en sus commits: 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/50_encargo.md, 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_0_entorno_esperado.txt, 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_codigo.patch, 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_correr.sh, 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_md5_codigo.txt, 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_md5_documentos.txt, 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_verificar_datos.R; 9 con cambios sin commitear en el árbol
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
dato: fin 2026-12-30T13:48:55-03:00

### FASE T1: el código y su prueba
dato: inicio 2026-12-30T13:48:55-03:00
dato: partida e8dad4c
medir: `T="${TMPDIR:-/tmp}/provisorio"; git show HEAD:docs/index.html > "$T/motor_antes.html"; grep -c 'Uint8Array.from(atob' "$T/motor_antes.html"`
esperado: 1
obtenido: 1
medir: `git apply --index 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_codigo.patch; echo $?`
esperado: 0
obtenido: 0
medir: `md5sum -c --quiet 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_md5_codigo.txt; echo $?`
esperado: 0
obtenido: 0
medir: `git diff --cached --name-only | wc -l | tr -d ' '`
esperado: 12
obtenido: 12
Estado: completada
Commits: dec830b feat(motor): medio-bajo provisorio senalado y fuera de avances y alertas
Cambios sustantivos: la etiqueta de establecimiento nuevo viaja como columna provisorio; alertas la salta como un año sin fila y el motor la nombra en la tarjeta, la trayectoria y los resúmenes; antes contaba como una evaluación más
Verificación: los tripletes de arriba (4 mediciones)
Alcance: 12 rutas en sus commits: 10_utils/10_alertas.R, 10_utils/10_categoria.R, 30_procesamiento/31_leer_normalizar.R, 30_procesamiento/33_app.jsx, 30_procesamiento/33_generar_html.R, 30_procesamiento/33_motor_template.html, 30_procesamiento/34_exportar_contrato_categoria.R, 50_documentacion/suite/arquitectura_slep_categoria_desempeno_standalone.html y 4 más; 9 con cambios sin commitear en el árbol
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
dato: fin 2026-12-30T13:49:08-03:00

### FASE T2: el motor
dato: inicio 2026-12-30T13:49:09-03:00
dato: partida dec830b
medir: `T="${TMPDIR:-/tmp}/provisorio"; bash 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_correr.sh pipeline "$T"`
esperado: Ejecutados: 30, 31, 32, 33, 35 / SLEP 45 (filas 405), referente 9 filas / codigo 0
obtenido: Ejecutados: 30, 31, 32, 33, 35 / SLEP 45 (filas 405), referente 9 filas / codigo 0
medir: `T="${TMPDIR:-/tmp}/provisorio"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_verificar_datos.R "$T/motor_antes.html" docs/index.html 2>/dev/null`
esperado: bloques iguales 8 de 10 | provisorios 272 | filas de alertas distintas 191 (avance 11, alerta 0, peldanos 1) | no previsto 0 | pagina 4da31ab492d237703e323a95828c1b1e
obtenido: bloques iguales 8 de 10 | provisorios 272 | filas de alertas distintas 191 (avance 11, alerta 0, peldanos 1) | no previsto 0 | pagina 4da31ab492d237703e323a95828c1b1e
medir: `T="${TMPDIR:-/tmp}/provisorio"; bash 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_correr.sh pruebas "$T"`
esperado: pruebas 11 | fallan 0 | sin navegador 0
obtenido: pruebas 11 | fallan 0 | sin navegador 0
medir: `git status --porcelain -- docs | tr -d ' '`
esperado: Mdocs/index.html
obtenido: Mdocs/index.html
Estado: completada
Commits: 0fc2179 feat(deploy): motor con el medio-bajo provisorio senalado
Cambios sustantivos: docs/index.html regenerado con el pipeline completo; docs/trayectorias.html quedó igual
Verificación: los tripletes de arriba (4 mediciones)
Alcance: 1 ruta en sus commits: docs/index.html; 9 con cambios sin commitear en el árbol
dato: md5 del encargo igual al de la ficha
Regresión: las once PRUEBAS a la vez sobre el motor regenerado: 11 corren, 0 fallan, con navegador; detalle en anexos/50_pruebas.txt
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-30T13:50:06-03:00

### FASE T3: la decisión y los registros
dato: inicio 2026-12-30T13:50:06-03:00
dato: partida 0fc2179
medir: `md5sum -c --quiet 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_md5_documentos.txt; echo $?`
esperado: 0
obtenido: 0
medir: `git add -- $(cut -c35- 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_md5_documentos.txt); git diff --cached --name-only | wc -l | tr -d ' '`
esperado: 9
obtenido: 9
Estado: completada
Commits: f5dba52 docs(proyecto): decision del medio-bajo provisorio y evaluacion del encargo anterior
Cambios sustantivos: versionada la decisión del medio-bajo provisorio y puestos al día la metodología (MT-07), el contrato, las dos decisiones de alertas, el README y los registros de la sesión 37
Verificación: los tripletes de arriba (2 mediciones)
Alcance: 9 rutas en sus commits: 50_documentacion/activa/50_contrato_categoria_desempeno_v2.md, 50_documentacion/activa/50_metodologia_categoria_desempeno.md, 50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md, 50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md, 50_documentacion/activa/decisiones/20261230_decision_medio_bajo_provisorio.md, 50_documentacion/andamios/20261229_errores_asistente_sesion37.md, 50_documentacion/andamios/20261229_pendientes_sesion37.md, 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/50_evaluacion.md y 1 más; árbol limpio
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
dato: fin 2026-12-30T13:50:11-03:00

### FASE R: auditoría y reparación
dato: inicio 2026-12-30T13:50:12-03:00
dato: partida f5dba52
medir: `git rev-list --count HEAD..origin/main`
esperado: 0
obtenido: 0
medir: `T="${TMPDIR:-/tmp}/provisorio"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_verificar_datos.R "$T/motor_antes.html" docs/index.html 2>/dev/null`
esperado: bloques iguales 8 de 10 | provisorios 272 | filas de alertas distintas 191 (avance 11, alerta 0, peldanos 1) | no previsto 0 | pagina 4da31ab492d237703e323a95828c1b1e
obtenido: bloques iguales 8 de 10 | provisorios 272 | filas de alertas distintas 191 (avance 11, alerta 0, peldanos 1) | no previsto 0 | pagina 4da31ab492d237703e323a95828c1b1e
medir: `T="${TMPDIR:-/tmp}/provisorio"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_verificar_datos.R docs/index.html "$T/motor_antes.html" > "$T/inverso.txt" 2>/dev/null; rc=$?; grep -o 'no previsto [0-9]*' "$T/inverso.txt"; echo $rc`
esperado: no previsto 191 / 1
obtenido: no previsto 191 / 1
medir: `md5sum docs/trayectorias.html | cut -c1-32`
esperado: 18adb5dd0169de827d267be92f25bf69
obtenido: 18adb5dd0169de827d267be92f25bf69
medir: `[ "$(md5sum docs/index.html `
esperado: distinto
obtenido: /usr/bin/bash: -c: line 2: unexpected EOF while looking for matching `)'
medir: `git diff --name-only e8dad4c..HEAD -- 00_run_all.R 10_utils 20_insumos 30_procesamiento | wc -l | tr -d ' '`
esperado: 7
obtenido: 7
medir: `git diff --name-only e8dad4c..HEAD | wc -l | tr -d ' '`
esperado: 22
obtenido: 22
medir: `git diff --name-only e8dad4c..HEAD | sort > "${TMPDIR:-/tmp}/provisorio/rutas.txt"; { cut -c35- 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_md5_codigo.txt 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/50_md5_documentos.txt; echo docs/index.html; echo docs/trayectorias.html; } | sort | comm -13 - "${TMPDIR:-/tmp}/provisorio/rutas.txt" | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `T="${TMPDIR:-/tmp}/provisorio"; Rscript --no-init-file tests/test_provisorios.R "$T/motor_antes.html" > "$T/plantado.txt" 2>&1; echo $?; grep -c 'Transporte: 0 publicados' "$T/plantado.txt"`
esperado: 1 / 1
obtenido: 1 / 1
medir: `git log --format='%an%n%ae%n%cn%n%ce%n%B' origin/main..HEAD | grep -ciE 'claude|anthropic|co-authored|generated with'`
esperado: 0
obtenido: 0
medir: `git status --porcelain --untracked-files=all | grep -vc 20261230_medio_bajo_provisorio/`
esperado: 0
obtenido: 0
medir: `git push --dry-run origin HEAD >/dev/null 2>&1; echo $?`
esperado: 0
obtenido: 0
medir: `cat 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/50_log.md 50_documentacion/encargos/202612/20261230_medio_bajo_provisorio/anexos/* | grep -acE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]'`
esperado: 0
obtenido: 0
medir: `printf '%s%s\n' 12.345.678 -5 | grep -acE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]'`
esperado: 1
obtenido: 1
medir: `md5sum docs/index.html | cut -c1-32 | sed '/^18adb5dd0169de827d267be92f25bf69$/!s/.*/no 18adb5dd0169de827d267be92f25bf69/'`
esperado: no 18adb5dd0169de827d267be92f25bf69
obtenido: no 18adb5dd0169de827d267be92f25bf69

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | 272 provisorios, 21 de 2026, sobre 39.260 categorizaciones; 16 de 17 de media ya impartían básica; 1 tuvo resultados antes en el nivel | conteo propio en R sobre los datos de docs/index.html, sin cargar las reglas del proyecto | 272, 21, 39260, 16 de 17, 1 | 272, 21, 39260, 16 de 17, 1 | ninguna | ninguna | no aplica | no aplica |
| R-02 | la decisión describe 191 filas distintas: 9, 1, 1, 1 y 179, de ellas 17 en el CSV | comparación propia columna a columna de los dos motores | 9, 1, 1, 1, 179 y 17 | 9, 1, 1, 1, 179 y 17 | ninguna | ninguna | no aplica | no aplica |
| R-03 | cambian los avances de 15 resúmenes: un SLEP, nueve comunas y cinco regiones; ninguno de Costa Central | conteo propio de avances por territorio y nivel en los dos motores | 1, 9, 5 y 0 | 1, 9, 5 y 0 | ninguna | ninguna | no aplica | no aplica |
| R-04 | ningún avance de 2026 se apoya en la etiqueta provisoria | avances de 2026 recalculados con reglas escritas aparte, sin las filas provisorias | 0 distintos; 0 provisorios con avance o alerta | 0 distintos de 1044; 0 | ninguna | ninguna | no aplica | no aplica |
| R-05 | todo lo cambiado está en los ALCANCE, sin firma de herramienta en los commits | git diff --name-only contra las listas de los anexos y lectura de git log | 0 fuera, 0 firmas | 0 fuera, 0 firmas | ninguna | ninguna | no aplica | no aplica |
| R-06 | los textos visibles no llaman resultado a la etiqueta y dicen en qué nivel es nuevo | lectura completa del diff de 33_app.jsx y de los nueve documentos | sin contradicciones | sin contradicciones; en las notas, establecimiento nuevo es el término de la ley | ninguna | ninguna | no aplica | no aplica |
| R-07 | la prueba nueva ve el defecto | test_provisorios.R sobre el motor publicado antes | código 1, 0 publicados | código 1, 0 publicados | ninguna | ninguna | no aplica | no aplica |
| R-08 | las PRUEBAS valen para el estado final | git diff --name-only 0fc2179..HEAD: después de T2 solo cambian los nueve documentos | sin código | sin código | ninguna | ninguna | no aplica | no aplica |
| R-09 | el push no lo rechaza el gancho | git push --dry-run origin HEAD | 0 | 0 | ninguna | ninguna | no aplica | no aplica |

Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (15 mediciones, 1 con salida distinta de su esperado literal)
Alcance: ninguna ruta versionada; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: sin commits de código en este repositorio
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: EP-01
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-30T13:51:45-03:00

## Cierre

1. **Resumen:** meta cumplida; 3 de 3 tareas completadas; auditoría: aprobado.
2. **Inventario de commits** (de `git log`):
   - dec830b feat(motor): medio-bajo provisorio senalado y fuera de avances y alertas
   - 0fc2179 feat(deploy): motor con el medio-bajo provisorio senalado
   - f5dba52 docs(proyecto): decision del medio-bajo provisorio y evaluacion del encargo anterior
3. **Tabla de auditoría:** en la sección de FASE R.
4. **Verificación de invariantes:**
   - 🔒 1, solo cambia lo aprobado y la página es la probada: PASA (no previsto 0, página 4da31ab492d237703e323a95828c1b1e; en orden inverso, no previsto 191 y código 1)
   - 🔒 2, la vista de trayectorias no cambia: PASA (md5 18adb5dd0169de827d267be92f25bf69; docs/index.html da otro)
   - 🔒 3, los insumos y el resto del pipeline no se tocan: PASA (7 rutas, las del parche; sin filtro son 22)
   - 🔒 4, ningún RUT en el log ni en los anexos: PASA (0 coincidencias; el caso plantado da 1)
5. **Decisiones del usuario registradas:** las del encargo; ninguna nueva.
6. **Estado de cifras y datos críticos:** intactas las distribuciones y la vista de trayectorias (no previsto 0; md5 de trayectorias igual); cambian 191 filas de avances y alertas, todas de establecimientos con la etiqueta provisoria, que es lo aprobado
7. **Dudas y pendientes consolidados:** ninguno
8. **Registro de errores:**

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | otro | FASE R | sin cita | el control del candado 2 no corrió a la primera: llevaba comillas dobles anidadas y medir.R lo recibió cortado | un comando sin comillas dobles anidadas | llamadas_extra 1 | no_aplica | otro | comando con sustitución entre comillas dobles pasado como argumento en Windows | en Windows, un comando con comillas anidadas va en un archivo |

9. **Notas para el revisor:** ninguna
10. **Estado de cierre:** ninguno
11. **Calidad del encargo:** las filas de origen `encargo` del registro.
12. **Fricciones de entorno:** las filas de origen `entorno` del registro.
13. **Intervenciones y tiempos:** sin intervenciones. Inicio 2026-12-30T13:48:32-03:00, fin 2026-12-30T13:51:46-03:00.

dato: mediciones 29, sin medir.R 0, con resultado 29

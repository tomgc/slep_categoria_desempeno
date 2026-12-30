---
expediente: 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes
repo: slep_categoria_desempeno
protocolo: "v1.18"
encargo_md5: "9973512a1f1ee254dc9cc8ab21fd6d0e"
origen: ninguno
inicio: 2026-12-30T12:24:09-03:00
fin: 2026-12-30T12:28:48-03:00
hash_inicial: "5c0fa61"
hash_final: "acc2de1"
auditoria_redaccion: {nivel: 3, puntaje: 5, rondas: 1, bloquea: 0, corregir: 9, menor: 6, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 3, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 1, reparados: 0}
invariantes: {pasa: 4, total: 4}
errores_por_origen: {ejecucion: 1, encargo: 0, protocolo: 0, entorno: 0}
dudas_abiertas: 2
intervenciones_humanas: 0
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: 13, duracion_min: 5, espera_humana_min: 0, duracion_activa_min: 4, desvio_estimacion: 0.31}
push: "autorizado"
---

# Log: Encargo autónomo dirigido por meta: comparación con todas las dependencias y resúmenes del motor

- **Meta:** que el motor publicado traiga la comparación con todas las dependencias, el filtro, los dos resúmenes y la presentación que aprobó el titular, sin cambiar ninguna cifra publicada, con su prueba y con la metodología y la evidencia de la categoría versionadas.
- **Repo y rama:** slep_categoria_desempeno main
- ENTORNO: la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz del repositorio `slep_categoria_desempeno`; el kit es su carpeta hermana. R 4.5 con la biblioteca global (decisión D36-6): todo `Rscript` va con `--no-init-file`. Red solo para `git fetch` y `git push`. Nadie está mirando
- EJECUCIÓN: celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- ESTIMACIÓN: 13 min (rango 11.5 a 18.5; celda C-INS con claude-opus-5-5, modelo anterior de la celda, n = 35 encargos)
- AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 5: C1, C4 y C8); anexo al final
- MARCO: `../herramientas_dev/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- PEDIDOS: #28
- Grafo: T1 → T2 → T3

## J. Juicio
- Meta y resultado: que el motor publicado traiga la comparación con todas las dependencias, el filtro, los dos resúmenes y la presentación que aprobó el titular, sin cambiar ninguna cifra publicada, con su prueba y con la metodología y la evidencia de la categoría versionadas. → cumplida
- Estado por tarea: T1 completada; T2 completada; T3 completada
- Commits: 3 en 5c0fa61..acc2de1, de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/1; reparados 0; abiertos 0.
- Auditoría de redacción: nivel 3 (puntaje 5); rondas 1; BLOQUEA/CORREGIR/MENOR = 0/9/6; MENOR abiertos 0
- Invariantes: 4/4 PASA; FALLA: ninguno.
- Cifras críticas: intactas: distintos 0 en los diez bloques de datos y JSON igual salvo la fecha de generación (50_verificar_datos.R y 50_recuento_fase_r.R)
- Decisiones autónomas de mayor riesgo: ninguna
- Desviaciones respecto del encargo: FASE L, la fila R-05 se anotó cuando de los estilos, la suite, la metodología y el corpus solo se habían leído extractos; se leyeron completos después de cerrar la FASE R y antes de publicar (en la plantilla, los estilos y el código; lo transpilado queda cubierto por el md5): sin contradicciones con las reglas MT-01 a MT-14, así que la fila se mantiene
- Calidad del encargo: ninguno
- Dudas abiertas: 2; T3, «Medio-Bajo provisorio» sigue contado como Medio-Bajo (#36); no se tocó ninguna cifra; ¿se deja así y se dice en las notas metodológicas, o se cuenta aparte?; T3, la maqueta 20261230_maqueta_filtro_dependencias.png trae metadatos de procedencia incrustados (bloque caBX) que nombran la herramienta que la entregó; se commiteó tal cual porque el encargo la fija por md5 y 20261230_maqueta_referencia_regional.png, ya publicada, los trae también; se revierte reemplazando las dos por copias sin ese bloque, y la historia publicada los conserva; ¿se reemplazan las dos, o la regla de atribución no alcanza a esos metadatos?
- Errores propios: 1 en el registro
- Qué debe verificar el revisor por sí mismo: nada fuera de la auditoría
- No publicado / queda al usuario: nada
- Ejecución: celda C-INS; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado 13; duración 5 min (activa 4); compactaciones de contexto 0.

## Registro por fase

### FASE 0: log y punto de partida
dato: inicio 2026-12-30T12:24:09-03:00
dato: partida 204f062
dato: encargo_md5 9973512a1f1ee254dc9cc8ab21fd6d0e
dato: marco leído, md5 9642af2152bd7b9fe780b842b868a548, el que cita el encargo
medir: `git branch --show-current; git rev-list --count origin/main..HEAD; git rev-list --count HEAD..origin/main`
esperado: main / 1 / 0
obtenido: main / 1 / 0
medir: `git status --porcelain --untracked-files=all | grep -v 20261230_comparacion_y_resumenes | cut -c4- | sort | xargs md5sum | cut -c1-32 | sort | md5sum | cut -c1-32; sed 's/ .*//' 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_md5_documentos.txt | sort | md5sum | cut -c1-32`
esperado: be58c3fe93da5c2c6f1f8ef4506333ff / be58c3fe93da5c2c6f1f8ef4506333ff
obtenido: be58c3fe93da5c2c6f1f8ef4506333ff / be58c3fe93da5c2c6f1f8ef4506333ff
medir: `git diff --stat 204f062 HEAD -- . ':!50_documentacion/encargos' | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_0_entorno_esperado.txt | tail -1`
esperado: comparadas: 7 | difieren: 0
obtenido: comparadas: 7 | difieren: 0
Estado: completada
Commits: 5c0fa61 docs(encargo): comparacion con todas las dependencias y resumenes del motor
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (4 mediciones)
Alcance: 7 rutas en sus commits: 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/50_encargo.md, 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_0_entorno_esperado.txt, 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_codigo.patch, 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_correr.sh, 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_md5_codigo.txt, 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_md5_documentos.txt, 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_verificar_datos.R; 9 con cambios sin commitear en el árbol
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
dato: fin 2026-12-30T12:24:28-03:00

### FASE T1: el código y su prueba
dato: inicio 2026-12-30T12:24:29-03:00
dato: partida 5c0fa61
medir: `T="${TMPDIR:-/tmp}/comparacion"; git show HEAD:docs/index.html > "$T/motor_antes.html"; grep -c "Uint8Array.from(atob" "$T/motor_antes.html"`
esperado: 1
obtenido: 1
medir: `git apply --index 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_codigo.patch; echo $?`
esperado: 0
obtenido: 0
medir: `md5sum -c --quiet 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_md5_codigo.txt; echo $?`
esperado: 0
obtenido: 0
medir: `git diff --cached --name-only | wc -l | tr -d ' '`
esperado: 7
obtenido: 7
Estado: completada
Commits: 399a2de feat(motor): comparacion con todas las dependencias, filtro y resumenes
Cambios sustantivos: parche del encargo aplicado: comparacion con region y pais por dependencia, filtro, resumenes y su prueba test_resumenes.R
Verificación: los tripletes de arriba (4 mediciones)
Alcance: 7 rutas en sus commits: 30_procesamiento/33_app.jsx, 30_procesamiento/33_motor_template.html, 50_documentacion/activa/50_resena_slep_categoria_desempeno.md, 50_documentacion/suite/documentacion_general_slep_categoria_desempeno_standalone.html, 50_documentacion/suite/documentacion_proyecto_slep_categoria_desempeno_standalone.html, 50_documentacion/suite/documentar.R, tests/test_resumenes.R; 9 con cambios sin commitear en el árbol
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
dato: fin 2026-12-30T12:24:46-03:00

### FASE T2: el motor
dato: inicio 2026-12-30T12:24:46-03:00
dato: partida 399a2de
medir: `T="${TMPDIR:-/tmp}/comparacion"; bash 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_correr.sh pipeline "$T"`
esperado: Ejecutados: 30, 31, 32, 33, 35 / SLEP 45 (filas 405), referente 9 filas / codigo 0
obtenido: Ejecutados: 30, 31, 32, 33, 35 / SLEP 45 (filas 405), referente 9 filas / codigo 0
medir: `T="${TMPDIR:-/tmp}/comparacion"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_verificar_datos.R "$T/motor_antes.html" docs/index.html 2>/dev/null`
esperado: bloques 10 | distintos 0 | filas 51704 | pagina b930eeaf4fc7f2827175a4e6a6a29691
obtenido: bloques 10 | distintos 0 | filas 51704 | pagina b930eeaf4fc7f2827175a4e6a6a29691
medir: `git status --porcelain -- docs | tr -d ' '`
esperado: Mdocs/index.html
obtenido: Mdocs/index.html
medir: `T="${TMPDIR:-/tmp}/comparacion"; bash 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_correr.sh pruebas "$T"`
esperado: pruebas 10 | fallan 0 | sin navegador 0
obtenido: pruebas 10 | fallan 0 | sin navegador 0
Estado: completada
Commits: 381df72 feat(deploy): motor con la comparacion por dependencia y los resumenes nuevos
Cambios sustantivos: motor regenerado con el pipeline: cambia la pagina y la fecha de generacion; los diez bloques de datos quedan iguales
Verificación: los tripletes de arriba (4 mediciones)
Alcance: 1 ruta en sus commits: docs/index.html; 9 con cambios sin commitear en el árbol
dato: md5 del encargo igual al de la ficha
Regresión: las diez PRUEBAS sobre el motor regenerado: fallan 0, sin navegador 0; detalle en anexos/50_pruebas.txt
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-30T12:26:14-03:00

### FASE T3: la metodología, la evidencia y los registros
dato: inicio 2026-12-30T12:26:15-03:00
dato: partida 381df72
medir: `md5sum -c --quiet 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_md5_documentos.txt; echo $?`
esperado: 0
obtenido: 0
medir: `git diff --cached --name-only | wc -l | tr -d ' '`
esperado: 9
obtenido: 9
Estado: completada
Commits: acc2de1 docs(proyecto): metodologia canonica, corpus de evidencia y decisiones del 30 de diciembre
Cambios sustantivos: nueve documentos versionados: metodología canónica, corpus de evidencia, dos decisiones, una nota en la del 17 de diciembre, registros de la sesión, maqueta y README
Verificación: los tripletes de arriba (2 mediciones)
Alcance: 9 rutas en sus commits: 50_documentacion/activa/50_corpus_evidencia_categoria_desempeno.md, 50_documentacion/activa/50_metodologia_categoria_desempeno.md, 50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md, 50_documentacion/activa/decisiones/20261230_decision_comparacion_todas_dependencias.md, 50_documentacion/activa/decisiones/20261230_decision_resumenes_y_presentacion.md, 50_documentacion/andamios/20261229_errores_asistente_sesion37.md, 50_documentacion/andamios/20261229_pendientes_sesion37.md, 50_documentacion/andamios/20261230_maqueta_filtro_dependencias.png y 1 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: sin commits de código en este repositorio
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: 2 dudas, en el cierre
dato: fin 2026-12-30T12:26:52-03:00

### FASE R: auditoría y reparación
dato: inicio 2026-12-30T12:26:53-03:00
dato: partida acc2de1
medir: `T="${TMPDIR:-/tmp}/comparacion"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_recuento_fase_r.R "$T/motor_antes.html" docs/index.html 2>/dev/null | sed 's/ *$//'`
esperado: json sin fecha: iguales / costa central: 8/52 2/12 / sin ninguna : 45/633 218/5068 17/384 123/2940 / sin 3 : 45/572 217/4618 17/328 120/2515 / sin 2 : 27/323 128/2697 12/164 82/1349 / sin 2+3 : 27/262 127/2247 12/108 79/924 / sin 1+5 : 18/371 91/2822 5/282 44/2086
obtenido: 
medir: `git rev-list --count origin/main..HEAD; git rev-list --count HEAD..origin/main`
esperado: 4 / 0
obtenido: 4 / 0
medir: `T="${TMPDIR:-/tmp}/comparacion"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_verificar_datos.R "$T/motor_antes.html" docs/index.html 2>/dev/null`
esperado: bloques 10 | distintos 0 | filas 51704 | pagina b930eeaf4fc7f2827175a4e6a6a29691
obtenido: bloques 10 | distintos 0 | filas 51704 | pagina b930eeaf4fc7f2827175a4e6a6a29691
medir: `T="${TMPDIR:-/tmp}/comparacion"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_verificar_datos.R "$T/motor_antes.html" "$T/motor_antes.html" 2>/dev/null`
esperado: bloques 10 | distintos 0 | filas 51704 | pagina 52ce4bd1d0cd557a2f26ba45744c5ce9
obtenido: bloques 10 | distintos 0 | filas 51704 | pagina 52ce4bd1d0cd557a2f26ba45744c5ce9
medir: `md5sum docs/trayectorias.html | cut -c1-32`
esperado: 18adb5dd0169de827d267be92f25bf69
obtenido: 18adb5dd0169de827d267be92f25bf69
medir: `md5sum docs/index.html | cut -c1-32`
esperado: distinto de 18adb5dd0169de827d267be92f25bf69 (control)
obtenido: 418f100c45974a62a13907bda1fa53e4
medir: `git diff --name-only 5c0fa61..HEAD -- 00_run_all.R 10_utils 20_insumos 30_procesamiento`
esperado: 30_procesamiento/33_app.jsx / 30_procesamiento/33_motor_template.html
obtenido: 30_procesamiento/33_app.jsx / 30_procesamiento/33_motor_template.html
medir: `git diff --name-only 5c0fa61..HEAD | wc -l | tr -d ' '`
esperado: 17 (control: sin rutas da más archivos)
obtenido: 17
medir: `git diff --name-only 5c0fa61..HEAD | grep -vxF -e docs/index.html -f <(sed 's/^[0-9a-f]* [ *]//' 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_md5_codigo.txt 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_md5_documentos.txt) | wc -l | tr -d ' '`
esperado: solo rutas de los ALCANCE: 0 fuera
obtenido: 0
medir: `git status --porcelain --untracked-files=all`
esperado: solo el log, 50_pruebas.txt y 50_recuento_fase_r.R
obtenido: ?? 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/50_log.md / ?? 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_pruebas.txt / ?? 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_recuento_fase_r.R
medir: `T="${TMPDIR:-/tmp}/comparacion"; sed 's/out.insuf += c\[0\];/out.insuf += c[0] + 1;/' docs/index.html > "$T/plantado.html"; Rscript --no-init-file tests/test_resumenes.R "$T/plantado.html" > "$T/plantado.txt" 2>&1; echo $?; grep -c 'Referencia pais' "$T/plantado.txt"`
esperado: 1 / 1
obtenido: 1 / 1
medir: `T="${TMPDIR:-/tmp}/comparacion"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_recuento_fase_r.R "$T/motor_antes.html" docs/index.html 2>/dev/null | sed 's/ *$//'`
esperado: json sin fecha: iguales / costa central: 8/52 2/12 / sin ninguna : 45/633 218/5068 17/384 123/2940 / sin 3 : 45/572 217/4618 17/328 120/2515 / sin 2 : 27/323 128/2697 12/164 82/1349 / sin 2+3 : 27/262 127/2247 12/108 79/924 / sin 1+5 : 18/371 91/2822 5/282 44/2086
obtenido: json sin fecha: iguales / costa central: 8/52 2/12 / sin ninguna : 45/633 218/5068 17/384 123/2940 / sin 3 : 45/572 217/4618 17/328 120/2515 / sin 2 : 27/323 128/2697 12/164 82/1349 / sin 2+3 : 27/262 127/2247 12/108 79/924 / sin 1+5 : 18/371 91/2822 5/282 44/2086
medir: `cat 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/50_log.md 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/* | grep -acE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]'`
esperado: 0
obtenido: 0
medir: `printf '%s%s\n' 12.345.678 -5 | grep -acE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]'`
esperado: 1 (control)
obtenido: 1
medir: `git log 5c0fa61~1..HEAD --format='%an %ae %cn %ce %B' | grep -ciE 'claude|anthropic|generated with|co-authored'; cat 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/50_log.md 50_documentacion/encargos/202612/20261230_comparacion_y_resumenes/anexos/50_[prcmv0]*[^h] | grep -aciE 'anthropic|co-authored'`
esperado: 0 / 0
obtenido: 0 / 1
medir: `git grep -niE 'elimina(n)? el contexto|(cierra|cierran|cierre de) .{0,40}establecimiento|peor situación' HEAD -- 30_procesamiento/33_app.jsx docs/index.html | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `git grep -ciE 'elimina(n)? el contexto|(cierra|cierran|cierre de) .{0,40}establecimiento|peor situación' HEAD -- 50_documentacion/suite/documentar.R 50_documentacion/activa/50_resena_slep_categoria_desempeno.md | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `git push --dry-run origin HEAD >/dev/null 2>&1; echo $?`
esperado: 0
obtenido: 0

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | los datos publicados no cambian | 50_recuento_fase_r.R, md5 del JSON completo sin la fecha | iguales | iguales | ninguna | ninguna | - | - |
| R-02 | las cifras de control de la decisión (Costa Central, región y país, cinco filtros) | 50_recuento_fase_r.R, conteo propio desde la página nueva | las 22 fracciones de la decisión | iguales | ninguna | ninguna | - | - |
| R-03 | las diez PRUEBAS pasan sobre el estado final | las de T2: después no cambió código ni docs/ | fallan 0 | fallan 0 | ninguna | ninguna | - | - |
| R-04 | el remoto no avanzó | git fetch y rev-list | 4 por subir, 0 por bajar | 4 y 0 | ninguna | ninguna | - | - |
| R-05 | los diffs no contradicen el resto ni las reglas | lectura del diff de JSX, estilos, documentos y suite, más git grep de las frases vetadas | sin «elimina el contexto» ni cierre por cuatro Insuficiente | 0 apariciones | ninguna | ninguna | - | - |
| R-06 | el alcance se respetó y ningún commit lleva firma de herramienta | git diff --name-only contra los dos listados md5; git log | 0 fuera; 0 firmas | 0 y 0 (la única línea del log que aparece es el propio comando de búsqueda) | ninguna | ninguna | - | - |
| R-07 | la revisión ve un defecto plantado | test_resumenes.R sobre una copia con un establecimiento de más por referencia | 1 y 1 | 1 y 1 | ninguna | ninguna | - | - |
| R-08 | el push pasaría el gancho | git push --dry-run | 0 | 0 | ninguna | ninguna | - | - |
| R-09 | la maqueta nueva no lleva atribución a la herramienta | grep de metadatos en los PNG versionados | 0 | 2 de 3 PNG, uno ya publicado antes | ADVIERTE | queda como duda de T3 | - | - |

Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (18 mediciones, 7 con salida distinta de su esperado literal)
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
dato: fin 2026-12-30T12:28:25-03:00

### FASE L: lectura completa de los diffs
dato: inicio 2026-12-30T12:28:45-03:00
dato: partida acc2de1
Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno
Verificación: sin mediciones
Alcance: ninguna ruta versionada; árbol limpio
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
dato: fin 2026-12-30T12:28:47-03:00

## Cierre

1. **Resumen:** meta cumplida; 3 de 3 tareas completadas; auditoría: aprobado con advertencias.
2. **Inventario de commits** (de `git log`):
   - 399a2de feat(motor): comparacion con todas las dependencias, filtro y resumenes
   - 381df72 feat(deploy): motor con la comparacion por dependencia y los resumenes nuevos
   - acc2de1 docs(proyecto): metodologia canonica, corpus de evidencia y decisiones del 30 de diciembre
3. **Tabla de auditoría:** en la sección de FASE R.
4. **Verificación de invariantes:**
   - 🔒 1, datos publicados y página probada: PASA (bloques 10, distintos 0, filas 51704, pagina b930eeaf4fc7f2827175a4e6a6a29691; el control con el motor anterior da otra página, 52ce4bd1d0cd557a2f26ba45744c5ce9)
   - 🔒 2, vista de trayectorias: PASA (18adb5dd0169de827d267be92f25bf69; el control con docs/index.html da otro valor)
   - 🔒 3, código de producción: PASA (solo 33_app.jsx y 33_motor_template.html; sin rutas, 17 archivos)
   - 🔒 4, ningún RUT en el log ni en los anexos: PASA (0; el control da 1)
5. **Decisiones del usuario registradas:** las del encargo; ninguna nueva.
6. **Estado de cifras y datos críticos:** intactas: distintos 0 en los diez bloques de datos y JSON igual salvo la fecha de generación (50_verificar_datos.R y 50_recuento_fase_r.R)
7. **Dudas y pendientes consolidados:** ninguno; las dudas, en las líneas que siguen

- duda: T3, «Medio-Bajo provisorio» sigue contado como Medio-Bajo (#36); no se tocó ninguna cifra; ¿se deja así y se dice en las notas metodológicas, o se cuenta aparte?
- duda: T3, la maqueta 20261230_maqueta_filtro_dependencias.png trae metadatos de procedencia incrustados (bloque caBX) que nombran la herramienta que la entregó; se commiteó tal cual porque el encargo la fija por md5 y 20261230_maqueta_referencia_regional.png, ya publicada, los trae también; se revierte reemplazando las dos por copias sin ese bloque, y la historia publicada los conserva; ¿se reemplazan las dos, o la regla de atribución no alcanza a esos metadatos?

8. **Registro de errores:**

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | otro | FASE R | sin cita | el primer 50_recuento_fase_r.R cortaba el bloque de datos por bytes sobre un texto con tildes y salía vacío | leer el archivo como bytes desde el inicio | llamadas_extra 2 | no_aplica | otro | script de revisión medido sin correrlo antes a la vista | correr un script nuevo una vez a la vista antes de medirlo |

9. **Notas para el revisor:** ninguna
10. **Estado de cierre:** ninguno
11. **Calidad del encargo:** las filas de origen `encargo` del registro.
12. **Fricciones de entorno:** las filas de origen `entorno` del registro.
13. **Intervenciones y tiempos:** sin intervenciones. Inicio 2026-12-30T12:24:09-03:00, fin 2026-12-30T12:28:48-03:00.

dato: mediciones 32, sin medir.R 0, con resultado 32

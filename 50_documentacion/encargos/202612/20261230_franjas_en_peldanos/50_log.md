---
expediente: 50_documentacion/encargos/202612/20261230_franjas_en_peldanos
repo: slep_categoria_desempeno
protocolo: "v1.18"
encargo_md5: "c3db36bb1eeefc74c5c013a52d364d34"
origen: ninguno
inicio: 2026-12-31T08:38:43-03:00
fin: 2026-12-31T08:45:10-03:00
hash_inicial: "902063b"
hash_final: "3d641ba"
auditoria_redaccion: {nivel: 2, puntaje: 3, rondas: 1, bloquea: 1, corregir: 4, menor: 7, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 3, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 1, reparados: 0}
invariantes: {pasa: 4, total: 4}
errores_por_origen: {ejecucion: 1, encargo: 0, protocolo: 0, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 0
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: 13, duracion_min: 6, espera_humana_min: 0, duracion_activa_min: 6, desvio_estimacion: 0.46}
push: "autorizado"
---

# Log: Encargo autónomo dirigido por meta: franjas en peldaños y colores nuevos de las categorías

- **Meta:** que el motor y la vista de trayectorias publicados muestren las categorías con las franjas en peldaños, los colores y la leyenda que aprobó el titular, sin cambiar ninguna cifra, con su prueba, su decisión y la suite al día.
- **Repo y rama:** slep_categoria_desempeno main
- ENTORNO: la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz del repositorio `slep_categoria_desempeno`; el kit es su carpeta hermana. R 4.5 con la biblioteca global (decisión D36-6): todo `Rscript` va con `--no-init-file`. Red solo para `git fetch`, `git push`. Nadie está mirando
- EJECUCIÓN: celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- ESTIMACIÓN: 13 min (rango 11.5 a 18.5; celda C-INS con el modelo anterior de la celda, n = 35 encargos)
- AUDITORÍA DE REDACCIÓN: nivel 2 (puntaje 3: C4 y C8); anexo al final
- MARCO: `../herramientas_dev/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- PEDIDOS: #42
- Grafo: T1 → T2 → T3

## J. Juicio
- Meta y resultado: que el motor y la vista de trayectorias publicados muestren las categorías con las franjas en peldaños, los colores y la leyenda que aprobó el titular, sin cambiar ninguna cifra, con su prueba, su decisión y la suite al día. → cumplida
- Estado por tarea: T1 completada; T2 completada; T3 completada
- Commits: 3 en 902063b..3d641ba, de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/1; reparados 0; abiertos 0.
- Auditoría de redacción: nivel 2 (puntaje 3); rondas 1; BLOQUEA/CORREGIR/MENOR = 1/4/7; MENOR abiertos 0
- Invariantes: 4/4 PASA; FALLA: ninguno.
- Cifras críticas: intactas: 10 de 10 bloques de datos iguales y JSON idéntico byte a byte salvo los cuatro colores; en trayectorias.html solo cambian colores
- Decisiones autónomas de mayor riesgo: ninguna
- Desviaciones respecto del encargo: ninguna
- Calidad del encargo: ninguno
- Dudas abiertas: ninguna
- Errores propios: 1 en el registro
- Qué debe verificar el revisor por sí mismo: nada fuera de la auditoría
- No publicado / queda al usuario: en las instrucciones locales del proyecto (sección 11, viñeta «Trayectoria»; archivo ignorado por git), cambiar «Segunda señal: alturas de 7, 13, 19 y 25 px por categoría (7 para «sin categoría»); colores sin cambio.» por «Franjas en peldaños del mismo alto, de Alto a Insuficiente; colores y leyenda según activa/decisiones/20261230_decision_franjas_en_peldanos.md.»
- Ejecución: celda C-INS; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado 13; duración 6 min (activa 6); compactaciones de contexto 0.

## Registro por fase

### FASE 0: log y punto de partida
dato: inicio 2026-12-31T08:38:43-03:00
dato: partida f34b9dd
dato: encargo_md5 c3db36bb1eeefc74c5c013a52d364d34
dato: marco leído, md5 9642af2152bd7b9fe780b842b868a548, el que cita el encargo
medir: `git branch --show-current; git rev-list --count origin/main..HEAD; git rev-list --count HEAD..origin/main`
esperado: main / 1 / 0
obtenido: main / 1 / 0
medir: `git status --porcelain --untracked-files=all | grep -v 20261230_franjas_en_peldanos/ | cut -c4- | sort | xargs md5sum | cut -c1-32 | sort | md5sum | cut -c1-32; sed 's/ .*//' 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_md5_documentos.txt | sort | md5sum | cut -c1-32`
esperado: d158a534ec5c94a7d9ca067561ce75fc / d158a534ec5c94a7d9ca067561ce75fc
obtenido: d158a534ec5c94a7d9ca067561ce75fc / d158a534ec5c94a7d9ca067561ce75fc
medir: `git diff --stat f34b9dd HEAD -- . ':!50_documentacion/encargos' | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_0_entorno_esperado.txt | tail -1`
esperado: comparadas: 7 | difieren: 0
obtenido: comparadas: 7 | difieren: 0
Estado: completada
Commits: 902063b docs(encargo): franjas en peldanos y colores nuevos
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (4 mediciones)
Alcance: 7 rutas en sus commits: 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/50_encargo.md, 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_0_entorno_esperado.txt, 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_codigo.patch, 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_correr.sh, 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_md5_codigo.txt, 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_md5_documentos.txt, 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_verificar_datos.R; 14 con cambios sin commitear en el árbol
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
dato: fin 2026-12-31T08:39:04-03:00

### FASE T1: el codigo y sus pruebas
dato: inicio 2026-12-31T08:39:05-03:00
dato: partida 902063b
medir: `T="${TMPDIR:-/tmp}/franjas"; git show HEAD:docs/index.html > "$T/motor_antes.html"; git show HEAD:docs/trayectorias.html > "$T/trayectorias_antes.html"; grep -c "Uint8Array.from(atob" "$T/motor_antes.html"; grep -c "--ins:#D0112D;" "$T/trayectorias_antes.html"`
esperado: 1 / 1
obtenido: 1 / grep: unknown option -- ins:#D0112D; / Usage: grep [OPTION]... PATTERN [FILE]... / Try 'grep --help' for more information.
medir: `git apply --index 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_codigo.patch; echo $?`
esperado: 0
obtenido: 0
medir: `md5sum -c --quiet 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_md5_codigo.txt; echo $?`
esperado: 0
obtenido: 0
medir: `git diff --cached --name-only | wc -l | tr -d ' '`
esperado: 7
obtenido: 7
medir: `T="${TMPDIR:-/tmp}/franjas"; git show HEAD:docs/index.html > "$T/motor_antes.html"; git show HEAD:docs/trayectorias.html > "$T/trayectorias_antes.html"; grep -c 'Uint8Array.from(atob' "$T/motor_antes.html"; grep -c '^--ins:#D0112D;' "$T/trayectorias_antes.html"`
esperado: 1 / 1
obtenido: 1 / 1
Estado: completada
Commits: 26a5d7d feat(motor): franjas en peldanos, colores nuevos y leyenda a la derecha
Cambios sustantivos: la trayectoria pasa de marcas de distinta altura a franjas iguales puestas en el peldaño de su categoría, con cuatro colores nuevos y la leyenda arriba a la derecha; lo pidió el titular (#42)
Verificación: los tripletes de arriba (5 mediciones, 1 con salida distinta de su esperado literal)
Alcance: 7 rutas en sus commits: 30_procesamiento/33_app.jsx, 30_procesamiento/33_generar_html.R, 30_procesamiento/33_motor_template.html, 30_procesamiento/35_trayectorias_template.html, 50_documentacion/suite/documentacion_proyecto_slep_categoria_desempeno_standalone.html, 50_documentacion/suite/documentar.R, tests/test_resumenes.R; 14 con cambios sin commitear en el árbol
dato: md5 del encargo igual al de la ficha
Regresión: las PRUEBAS corren en T2, sobre el motor regenerado
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: EP-01
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-31T08:39:40-03:00

### FASE T2: el motor
dato: inicio 2026-12-31T08:39:40-03:00
dato: partida 26a5d7d
medir: `T="${TMPDIR:-/tmp}/franjas"; bash 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_correr.sh pipeline "$T"`
esperado: Ejecutados: 30, 31, 32, 33, 35 / SLEP 45 (filas 405), referente 9 filas / codigo 0
obtenido: Ejecutados: 30, 31, 32, 33, 35 / SLEP 45 (filas 405), referente 9 filas / codigo 0
medir: `T="${TMPDIR:-/tmp}/franjas"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_verificar_datos.R "$T/motor_antes.html" docs/index.html "$T/trayectorias_antes.html" docs/trayectorias.html 2>/dev/null`
esperado: bloques iguales 10 de 10 | no previsto 0 | colores #8E1B3F #CC6B2C #4A90C8 #0B3F6E | pagina bd3fdcdd2e376878e53c0f53b0790c6c
obtenido: bloques iguales 10 de 10 | no previsto 0 | colores #8E1B3F #CC6B2C #4A90C8 #0B3F6E | pagina bd3fdcdd2e376878e53c0f53b0790c6c
medir: `T="${TMPDIR:-/tmp}/franjas"; bash 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_correr.sh pruebas "$T"`
esperado: pruebas 12 | fallan 0 | sin navegador 0
obtenido: pruebas 12 | fallan 0 | sin navegador 0
medir: `git status --porcelain -- docs | tr -d ' '`
esperado: Mdocs/index.html / Mdocs/trayectorias.html
obtenido: Mdocs/index.html / Mdocs/trayectorias.html
Estado: completada
Commits: 397aa94 feat(deploy): motor y trayectorias con las franjas y los colores nuevos
Cambios sustantivos: docs/index.html y docs/trayectorias.html regenerados con el pipeline; en los datos solo cambian los cuatro colores
Verificación: los tripletes de arriba (4 mediciones)
Alcance: 2 rutas en sus commits: docs/index.html, docs/trayectorias.html; 14 con cambios sin commitear en el árbol
dato: md5 del encargo igual al de la ficha
Regresión: las doce PRUEBAS sobre el motor regenerado: fallan 0, sin navegador 0; test_resumenes.R revisó 6854 franjas (detalle en anexos/50_pruebas.txt)
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-31T08:43:20-03:00

### FASE T3: la decision y el registro
dato: inicio 2026-12-31T08:43:20-03:00
dato: partida 397aa94
medir: `md5sum -c --quiet 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_md5_documentos.txt; echo $?`
esperado: 0
obtenido: 0
medir: `git add -- $(cut -c35- 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_md5_documentos.txt); git diff --cached --name-only | wc -l | tr -d ' '`
esperado: 14
obtenido: 14
Estado: completada
Commits: 3d641ba docs(proyecto): decision y pantallas de las franjas, y evaluacion del encargo anterior
Cambios sustantivos: entra la decisión de las franjas con sus pantallas, y las cuatro decisiones anteriores dicen qué parte de ellas reemplaza
Verificación: los tripletes de arriba (2 mediciones)
Alcance: 14 rutas en sus commits: 50_documentacion/activa/decisiones/20260925_decision_paleta_categorias_v2.md, 50_documentacion/activa/decisiones/20260926_decision_segunda_senal_trayectoria.md, 50_documentacion/activa/decisiones/20261218_decision_ajustes_avances_y_alertas.md, 50_documentacion/activa/decisiones/20261230_decision_franjas_en_peldanos.md, 50_documentacion/activa/decisiones/20261230_decision_resumenes_y_presentacion.md, 50_documentacion/andamios/20261229_errores_asistente_sesion37.md, 50_documentacion/andamios/20261229_pendientes_sesion37.md, 50_documentacion/andamios/20261230_franjas_avances_y_alertas.png y 6 más; árbol limpio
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
dato: fin 2026-12-31T08:43:37-03:00

### FASE R: auditoria y reparacion
dato: inicio 2026-12-31T08:43:38-03:00
dato: partida 3d641ba
medir: `T="${TMPDIR:-/tmp}/franjas"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_verificar_datos.R "$T/motor_antes.html" docs/index.html "$T/trayectorias_antes.html" docs/trayectorias.html 2>/dev/null`
esperado: bloques iguales 10 de 10 | no previsto 0 | colores #8E1B3F #CC6B2C #4A90C8 #0B3F6E | pagina bd3fdcdd2e376878e53c0f53b0790c6c
obtenido: bloques iguales 10 de 10 | no previsto 0 | colores #8E1B3F #CC6B2C #4A90C8 #0B3F6E | pagina bd3fdcdd2e376878e53c0f53b0790c6c
medir: `T="${TMPDIR:-/tmp}/franjas"; git show 05f2f69:docs/index.html > "$T/motor_05f.html"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_verificar_datos.R "$T/motor_05f.html" docs/index.html "$T/trayectorias_antes.html" docs/trayectorias.html > "$T/control1.txt" 2>/dev/null; rc=$?; grep -oE 'no previsto [0-9]+' "$T/control1.txt"; echo $rc`
esperado: no previsto 1 / 1
obtenido: no previsto 1 / 1
medir: `md5sum docs/trayectorias.html | cut -c1-32`
esperado: 8ab238a1b8b60a1d15b659c9c520c443
obtenido: 8ab238a1b8b60a1d15b659c9c520c443
medir: `git show f34b9dd:docs/trayectorias.html | md5sum | cut -c1-32`
esperado: 18adb5dd0169de827d267be92f25bf69
obtenido: 18adb5dd0169de827d267be92f25bf69
medir: `git diff --name-only 902063b..HEAD -- 00_run_all.R 10_utils 20_insumos 30_procesamiento | wc -l | tr -d ' '`
esperado: 4
obtenido: 4
medir: `git diff --name-only 902063b..HEAD | wc -l | tr -d ' '`
esperado: 23
obtenido: 23
medir: `cat 50_documentacion/andamios/20261230_franjas_*.png 50_documentacion/andamios/20261230_opciones_trayectoria.png | grep -a -c c2pa; ls 50_documentacion/andamios/20261230_franjas_*.png 50_documentacion/andamios/20261230_opciones_trayectoria.png | wc -l | tr -d " "`
esperado: 0 / 6
obtenido: 0 / 6
medir: `T="${TMPDIR:-/tmp}/franjas"; bash 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_correr.sh plantado "$T"`
esperado: codigo 1 | nombra la leyenda 1
obtenido: codigo 1 | nombra la leyenda 1
medir: `T="${TMPDIR:-/tmp}/franjas"; Rscript --no-init-file 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/50_auditoria_propia.R "$T/motor_antes.html" docs/index.html "$T/trayectorias_antes.html" docs/trayectorias.html`
esperado: json iguales sin fecha ni colores TRUE
obtenido: json iguales sin fecha ni colores TRUE | bytes 12887007 y 12887007 | bloques de colores 1 y 1 / trayectorias iguales con los colores tapados TRUE | colores distintos 5 / distancia menor entre vecinos, normal: antes 11.4, ahora 22.6 / distancia menor entre vecinos, protan: antes 13.5, ahora 21.3 / distancia menor entre vecinos, deutan: antes 9.2, ahora 21.9 / distancia menor entre vecinos, tritan: antes 7.1, ahora 19.8 / contraste menor con blanco: marcas 3.43, cabeceras 4.98
medir: `cat 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/50_log.md 50_documentacion/encargos/202612/20261230_franjas_en_peldanos/anexos/* | grep -acE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]'`
esperado: 0
obtenido: 0
medir: `printf '%s%s\n' 12.345.678 -5 | grep -acE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]'`
esperado: 1
obtenido: 1
medir: `git push --dry-run origin HEAD >/dev/null 2>&1; echo $?`
esperado: 0
obtenido: 0
medir: `git grep -cE 'alturaTrayectoria|TRAJ_ALTURA|traj-mark|traj-legend-sw|alertas-leyenda|la altura y el color' HEAD -- 30_procesamiento docs | wc -l | tr -d ' '; git grep -lE 'alturaTrayectoria' f34b9dd -- docs | wc -l | tr -d ' '`
esperado: 0 / 1
obtenido: 0 / 1
medir: `grep -c 'Franjas en peldaños y paleta de categorías' 50_documentacion/suite/documentar.R; grep -c 'Franjas en peldaños y paleta de categorías' 50_documentacion/suite/documentacion_proyecto_slep_categoria_desempeno_standalone.html`
esperado: 1 / 1
obtenido: 1 / 1

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | ningún dato cambia salvo los cuatro colores | anexos/50_auditoria_propia.R, que compara el JSON byte a byte con la fecha y los colores tapados | iguales | iguales, 12887007 bytes en los dos | ninguna | ninguna | - | 50_verificar_datos.R da no previsto 0 |
| R-02 | en trayectorias.html solo cambian los colores | anexos/50_auditoria_propia.R, con todos los colores tapados | iguales | iguales, 5 colores distintos | ninguna | ninguna | - | md5 igual al esperado |
| R-03 | las distancias y los contrastes que dice la decisión | anexos/50_auditoria_propia.R, que los calcula de nuevo | 11,4 antes; 22,6 y 19,8 ahora; marcas 3:1 y cabeceras 4,5:1 | 11,4; 22,6 y 19,8 (tritanopía, la menor de tres); 3,43 y 4,98 | ninguna | ninguna | - | - |
| R-04 | la decisión describe lo instalado | lectura de la decisión contra el diff del jsx, de la plantilla y del generador | sin contradicciones | sin contradicciones: colores, 44 y 34 píxeles, leyenda, prioridad crítica y mapa de calor | ninguna | ninguna | - | - |
| R-05 | ningún texto del motor habla de la altura o el tamaño de las marcas y no queda código de la forma anterior | git grep de sus nombres y textos en 30_procesamiento y docs, y conteo de uso de cada clase de estilo | 0 | 0; cada clase de la trayectoria y de la leyenda se usa | ninguna | ninguna | - | la misma búsqueda en f34b9dd encuentra el código anterior |
| R-06 | el alcance se respeta | git diff --name-only y git status | rutas de los ALCANCE | 23 rutas de los ALCANCE; sin commitear solo el log y dos anexos | ninguna | ninguna | - | - |
| R-07 | ningún commit, anexo ni imagen lleva firma de herramienta ni datos personales | lectura de los mensajes, los anexos y las seis imágenes, y búsqueda de metadatos | 0 | 0; las imágenes muestran establecimientos con su categoría publicada y no traen bloques de texto | ninguna | ninguna | - | - |
| R-08 | las PRUEBAS pasan sobre el estado final | las doce de T2; T3 no toca código | fallan 0 | fallan 0 | ninguna | ninguna | - | docs/index.html tiene el mismo md5 en HEAD y en el árbol |
| R-09 | la revisión ve un caso malo | 50_correr.sh plantado, con la leyenda al revés | código 1 y nombra la leyenda | 1 y 1 | ninguna | ninguna | - | - |
| R-10 | ninguna regla del proyecto contradice la forma nueva | búsqueda de la regla de alturas en las instrucciones locales del proyecto | 0 | 1 lugar, la viñeta «Trayectoria» de la sección 11, que todavía pide alturas de 7, 13, 19 y 25 píxeles | ADVIERTE | queda al titular: el archivo no se versiona y está fuera del ALCANCE | - | - |
| R-11 | el push puede hacerse | git push --dry-run, con el gancho | 0 | 0; el remoto no avanzó | ninguna | ninguna | - | - |

Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (14 mediciones, 1 con salida distinta de su esperado literal)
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
dato: fin 2026-12-31T08:45:10-03:00

## Cierre

1. **Resumen:** meta cumplida; 3 de 3 tareas completadas; auditoría: aprobado con advertencias.
2. **Inventario de commits** (de `git log`):
   - 26a5d7d feat(motor): franjas en peldanos, colores nuevos y leyenda a la derecha
   - 397aa94 feat(deploy): motor y trayectorias con las franjas y los colores nuevos
   - 3d641ba docs(proyecto): decision y pantallas de las franjas, y evaluacion del encargo anterior
3. **Tabla de auditoría:** en la sección de FASE R.
4. **Verificación de invariantes:**
   - 🔒 1, solo cambia lo aprobado y la página es la probada: PASA (no previsto 0 y la página esperada; con el motor de 05f2f69 da no previsto 1 y código 1)
   - 🔒 2, la vista de trayectorias es la probada: PASA (8ab238a1b8b60a1d15b659c9c520c443; la de f34b9dd da otro valor)
   - 🔒 3, los insumos y el resto del pipeline no se tocan: PASA (4 rutas, las del anexo de md5; sin filtro son 23)
   - 🔒 4, ningún RUT en el log ni en los anexos: PASA (0; el caso plantado da 1)
5. **Decisiones del usuario registradas:** las del encargo; ninguna nueva.
6. **Estado de cifras y datos críticos:** intactas: 10 de 10 bloques de datos iguales y JSON idéntico byte a byte salvo los cuatro colores; en trayectorias.html solo cambian colores
7. **Dudas y pendientes consolidados:** ninguno
8. **Registro de errores:**

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | comando_fuera_de_forma | T1 | sin cita | la medición de las dos copias de partida se corrió con comillas dobles en vez de las simples del encargo; la consola de Windows quitó el acento circunflejo y grep tomó el patrón como una opción | copiar el comando tal como viene en el encargo | llamadas_extra 1 | no_aplica | otro | cambiar las comillas para que cupieran en la función que llama a medir.R | un comando del encargo se pasa a medir.R sin cambiarle las comillas |

9. **Notas para el revisor:** ninguna
10. **Estado de cierre:** en las instrucciones locales del proyecto (sección 11, viñeta «Trayectoria»; archivo ignorado por git), cambiar «Segunda señal: alturas de 7, 13, 19 y 25 px por categoría (7 para «sin categoría»); colores sin cambio.» por «Franjas en peldaños del mismo alto, de Alto a Insuficiente; colores y leyenda según activa/decisiones/20261230_decision_franjas_en_peldanos.md.»
11. **Calidad del encargo:** las filas de origen `encargo` del registro.
12. **Fricciones de entorno:** las filas de origen `entorno` del registro.
13. **Intervenciones y tiempos:** sin intervenciones. Inicio 2026-12-31T08:38:43-03:00, fin 2026-12-31T08:45:10-03:00.

dato: mediciones 29, sin medir.R 0, con resultado 29

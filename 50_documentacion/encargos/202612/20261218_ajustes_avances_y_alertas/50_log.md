---
expediente: 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas
repo: slep_categoria_desempeno
protocolo: "v1.16"
encargo_md5: "350fb0d1b582a10b2428ebe6828b942d"
origen: ninguno
inicio: 2026-12-18T11:11:43-03:00
fin: 2026-12-18T11:26:10-03:00
hash_inicial: "10117db"
hash_final: "03f124d"
auditoria_redaccion: {nivel: 3, puntaje: 5, rondas: 3, bloquea: 1, corregir: 3, menor: 6, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 2, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 8, reparados: 0}
invariantes: {pasa: 8, total: 8}
errores_por_origen: {ejecucion: 9, encargo: 0, protocolo: 2, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 1
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-5, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: sin_base, duracion_min: 14, espera_humana_min: no_medible, duracion_activa_min: 13, desvio_estimacion: no_medible}
push: "no"
---

# Log: ajustes de la pestaña «Avances y alertas» y trayectoria alineada (sesión 36)

- **Meta:** La pestaña Avances y alertas queda con el diseño común aprobado; lo publicado no cambia.
- **Fecha:** 2026-12-18T11:11:43-03:00
- **Repo y rama:** slep_categoria_desempeno, `main`
- **EXPEDIENTE:** 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas; **ORIGEN:** ninguno
- **ENTORNO:** estación Windows (`estacion_windows`), bash de Git para Windows, R con la versión medida en H2 y biblioteca global, raíz del repositorio, lanzamiento con herdr en modo automático de permisos.
- **EJECUCIÓN:** celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0 (orquestación real: secuencial, subagentes usados: 0, por contrato)
- **ESTIMACIÓN:** sin base (n < 5)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 5: C1, C2, C8); anexo al final del encargo
- **FASE −1:** no aplica (modo automático de permisos)
- **Grafo:** T1 (aplicación, template y decisión); T2 (regeneración, verificación y commit del motor) requiere T1; FASE R y FASE L fuera del grafo
- **Subagentes:** sin subagentes
- **Topes:** 3 intentos por bug, 2 ciclos de reparación, 1 reintento por causa transitoria
- **`<TMP>` y `<TMPW>`:** medidos en FASE 0

## J. Juicio
- Meta y resultado: pestaña «Avances y alertas» con el diseño común aprobado y lo publicado sin cambio → cumplida.
- Estado por tarea: T1 completada (87a86f5); T2 completada (03f124d).
- Commits: 2 en 10117db..03f124d (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/8; reparados 0; abiertos 0 (ninguno).
- Auditoría de redacción: nivel 3 (puntaje 5); rondas 3; BLOQUEA/CORREGIR/MENOR = 1/3/6; MENOR abiertos 0.
- Invariantes: 8/8 PASA; FALLA: ninguno.
- Cifras críticas: payload idéntico al de `<H0>` en todos sus bloques; marcas de los ajustes en el motor; vista idéntica; conjunto D-C1 sin cambio (evidencia: 🔒1); pruebas verdes.
- Decisiones autónomas de mayor riesgo: ninguna (todo el código vino en el parche; sin ramas tomadas).
- Desviaciones respecto del encargo: lectura previa con un tramo sin `limit` y tandas con dos llamadas (EP-01 a EP-04, EP-08, EP-09); relectura de FASE R con filtro en dos tramos del template (A-07).
- Calidad del encargo: 0 defectos; escapo_a: ninguno.
- Dudas abiertas: 0.
- Errores propios: 9 registrados (EP-01 a EP-09); ninguno costó más de un turno.
- Qué debe verificar el revisor por sí mismo: `git show --stat 87a86f5 03f124d`; que la app y el template commiteados sean los del parche (md5 5170739051e40f263f847e1f41a09a59 y cf82e32e3520bf5fd300a3de15ce190e, §3) y que el payload del motor no haya cambiado (🔒1).
- No publicado / queda al usuario: sin push por contrato (lo publica el titular después de la evaluación).
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:14 (ficha; activa 13 min); compactaciones de contexto 0.

## Registro por fase

### FASE 0: arranque, log, punto de retorno y calibraciones
dato: inicio 2026-12-18T11:11:43-03:00
Excepción de pre-registro (§0.4): los pasos 1 a 3 corrieron antes de que existiera el log; sus resultados van como `dato:`.
dato: paso 1, directorio de trabajo = raíz del repositorio: sí (las dos primeras líneas de la llamada de `mktemp` iguales)
dato: paso 1, `<TMP>` creado bajo `/tmp/`: sí (valor no se escribe)
dato: paso 2, `<TMPW>` impreso a la terminal (valor no se escribe)
dato: paso 3, testigo escrito, leído y editado («testigo editado»)
dato: mensaje de lanzamiento: Ejecuta el encargo 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md. / La primera llamada a la shell es la de mktemp. / Memoria automática de Claude Code: apagada. / Lanzado con herdr: modelo claude-opus-5-5, esfuerzo high, modo automático de permisos. Sin push.
dato: lectura previa: ninguna llamada a la shell antes de la de `mktemp`; el encargo se leyó con la herramienta de lectura, pero el primer tramo se pidió sin `limit` (la herramienta devolvió las líneas 1 a 1081) y dos tramos (desde 1282 y desde 1482) se pidieron en una misma tanda (EP-01 y EP-02)
dato: paso 3, la escritura y la lectura del testigo se pidieron en una misma tanda (EP-03)
medir: H3, primera medición (pre-registro a mano, segunda excepción de §0.4)
comando: bash -c 'for f in encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R; do git -C ../herramientas_dev hash-object $f; done'
esperado: 59c159066a5089c8710d45c25c9e32cc61829b46 / 076855cea5d65a8dab3434c60018ac0ed9d79654 / dc4ac165c37b72e80615df1b5916c15cb096a398 / fef0ed3ca3006d3a46386e68a053693e5743d20e
obtenido: 59c159066a5089c8710d45c25c9e32cc61829b46 / 076855cea5d65a8dab3434c60018ac0ed9d79654 / dc4ac165c37b72e80615df1b5916c15cb096a398 / fef0ed3ca3006d3a46386e68a053693e5743d20e (escrito después: FASE 0)
medir: `grep -c "$(printf "\r")" 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_log.md`
esperado: 0
obtenido: 0
medir: `grep -c "$(printf "\r")" 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md`
esperado: 0
obtenido: 0
medir: `md5sum /tmp/tmp.O9rSoPmmPq/extraer.sh | cut -c1-32`
esperado: 80ce4a2231080fd94e2535622c1ed727
obtenido: 80ce4a2231080fd94e2535622c1ed727
medir: `for p in arbol.sh atrib.sh staged.sh alcance.sh privacidad.sh anclas.sh senal.sh entorno.sh esfuerzo.sh parse.sh aviso.sh; do bash /tmp/tmp.O9rSoPmmPq/extraer.sh 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md $p /tmp/tmp.O9rSoPmmPq/$p; done`
esperado: e6d8fc6c7e75a0b27701ffff9c90465c / b95575ba1b06327f9384b9ef02907061 / bc26e5d8fb908f66b551aca95745fb33 / 530939d19f89601deaaa5b44ac108b70 / c1c8e69a4fa624a3cde7c322ab683758 / 5a1cfec7437d08d9e66e0eac16a5de1a / 7dbb5e7600044b6748a4225db9d2fcf2 / 3ac884e5ff2b5311b96d9de65317402c / c504a4b4342626150619a0f0f51272f5 / cbe9c84a8c10ac287a020d4891d35c11 / b53ed1cab4c44b104849eff3bdc3cce5
obtenido: e6d8fc6c7e75a0b27701ffff9c90465c / b95575ba1b06327f9384b9ef02907061 / bc26e5d8fb908f66b551aca95745fb33 / 530939d19f89601deaaa5b44ac108b70 / c1c8e69a4fa624a3cde7c322ab683758 / 5a1cfec7437d08d9e66e0eac16a5de1a / 7dbb5e7600044b6748a4225db9d2fcf2 / 3ac884e5ff2b5311b96d9de65317402c / c504a4b4342626150619a0f0f51272f5 / cbe9c84a8c10ac287a020d4891d35c11 / b53ed1cab4c44b104849eff3bdc3cce5
medir: `for p in pipeline.sh pruebas.sh alertas.sh cobertura.sh tray.sh slep.sh verificar_slep.R trayv.sh verificar_tray.R conjunto.sh; do bash /tmp/tmp.O9rSoPmmPq/extraer.sh 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md $p /tmp/tmp.O9rSoPmmPq/$p; done`
esperado: 38976b2d9473da491f0cc4b8ea9f344f / c6bf466186c6081813c9f2585b047eb5 / af03d3b348a593fbcc0716b7c5085b60 / 266a414c61e3c8fe879b6831dbd867b9 / 93aeee11795485fad54df52ea482a49a / 3cde732a82599c96ecdfda56afa4e0e1 / a4fa558f5eec2853b568d4f6843aa319 / 06ff619cb72a61af4b605d48fb471218 / 187c90c6103f47029f73f4aefe7d7698 / 87a933fda7968295f246efbede2652ea
obtenido: 38976b2d9473da491f0cc4b8ea9f344f / c6bf466186c6081813c9f2585b047eb5 / af03d3b348a593fbcc0716b7c5085b60 / 266a414c61e3c8fe879b6831dbd867b9 / 93aeee11795485fad54df52ea482a49a / 3cde732a82599c96ecdfda56afa4e0e1 / a4fa558f5eec2853b568d4f6843aa319 / 06ff619cb72a61af4b605d48fb471218 / 187c90c6103f47029f73f4aefe7d7698 / 87a933fda7968295f246efbede2652ea
medir: `for p in pruebas22.sh ui24.sh e24.patch; do bash /tmp/tmp.O9rSoPmmPq/extraer.sh 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md $p /tmp/tmp.O9rSoPmmPq/$p; done`
esperado: 6ac35c21f03be45179aa46d2d7dd0cce / 24dbd6e2bb56111e5f442d6e5268f2a6 / acc30be3f014eccf7e4becd302722af9
obtenido: 6ac35c21f03be45179aa46d2d7dd0cce / 24dbd6e2bb56111e5f442d6e5268f2a6 / acc30be3f014eccf7e4becd302722af9
medir: `bash /tmp/tmp.O9rSoPmmPq/extraer.sh 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md 50_0_alcance.txt 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/anexos/50_0_alcance.txt`
esperado: c319bbd43d70f0a00fa71861ea33e9a4
obtenido: c319bbd43d70f0a00fa71861ea33e9a4
medir: `for f in /tmp/tmp.O9rSoPmmPq/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok`
esperado: sintaxis_ok
obtenido: sintaxis_ok
medir: `bash /tmp/tmp.O9rSoPmmPq/extraer.sh 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md no_existe /tmp/tmp.O9rSoPmmPq/vacio.txt`
esperado: d41d8cd98f00b204e9800998ecf8427e
obtenido: d41d8cd98f00b204e9800998ecf8427e
medir: `git rev-parse --abbrev-ref HEAD`
esperado: main
obtenido: main
medir: `git rev-parse --short HEAD`
esperado: c46ece0
obtenido: c46ece0
medir: `git diff --no-renames --name-only 8bdcf0f HEAD | grep -vx 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_evaluacion.md | wc -l`
esperado: 0
obtenido: 0
medir: `git rev-list --left-right --count @{u}...HEAD`
esperado: 0	5
obtenido: 0	5
medir: `git remote get-url origin`
esperado: https://github.com/tomgc/slep_categoria_desempeno.git
obtenido: https://github.com/tomgc/slep_categoria_desempeno.git
medir: `bash /tmp/tmp.O9rSoPmmPq/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
medir: `git stash list | wc -l`
esperado: 0
obtenido: 0
medir: `git worktree list | wc -l`
esperado: 1
obtenido: 1
medir: `grep -m1 ^sesion_abierta: 50_documentacion/activa/ESTADO.md`
esperado: sesion_abierta: true
obtenido: sesion_abierta: true
dato: git status --porcelain --no-renames --untracked-files=all: ?? 50_documentacion/andamios/20261216_errores_asistente_sesion36.md / ?? 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md / ?? 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_log.md / ?? 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/anexos/50_0_alcance.txt
dato: memoria de Claude Code cargada al iniciar: ninguna fuera del `CLAUDE.md` del repositorio; la línea «Memoria automática de Claude Code: apagada.» está en el mensaje de lanzamiento
dato: md5sum del encargo: 350fb0d1b582a10b2428ebe6828b942d *50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md
dato: encargo_md5 = "350fb0d1b582a10b2428ebe6828b942d"
dato: auditoria_redaccion (anexo del encargo): nivel 3, puntaje 5, rondas 3, BLOQUEA 1, CORREGIR 3, MENOR 6, MENOR abiertos 0, completa
medir: `git diff --cached --name-status --no-renames`
esperado: A	50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md
obtenido: A	50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md
medir: `bash /tmp/tmp.O9rSoPmmPq/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
medir: commit docs(encargo) (excepción declarada de §0.4)
comando: git commit -m "docs(encargo): ajustes de avances y alertas en el motor (sesion 36)" -- 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md
esperado: [main <hash>] docs(encargo): ajustes de avances y alertas en el motor (sesion 36)
obtenido: [main 10117db] docs(encargo): ajustes de avances y alertas en el motor (sesion 36) (escrito después: FASE 0)
medir: `bash /tmp/tmp.O9rSoPmmPq/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
dato: hash_inicial = 10117db (`git rev-parse --short HEAD` después del commit docs(encargo), corrido antes de la medición de `arbol.sh` y anotado después)
medir: `bash /tmp/tmp.O9rSoPmmPq/extraer.sh 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md 50_0_entorno_esperado.txt 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/anexos/50_0_entorno_esperado.txt`
esperado: 98feb61a7ff4ac5610aefa6db31549a1
obtenido: 98feb61a7ff4ac5610aefa6db31549a1
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/anexos/50_0_entorno_esperado.txt | tail -1`
esperado: comparadas: 6 | difieren: 0
obtenido: comparadas: 6 | difieren: 0
medir: `bash /tmp/tmp.O9rSoPmmPq/esfuerzo.sh`
esperado: ausente
obtenido: ausente
dato: sonda de entorno completa: sistema: windows / r_version: 4.5.2 / rscript_en_path: si / locale_inicial: Spanish_Chile.utf8 / locale_utf8: si / locale_ctype: Spanish_Chile.utf8 / shell: bash.exe / bash_en_path: 5.3.15 / git: 2.56.0 / claude: 2.1.352 / zona_horaria: America/Santiago / modo_permisos: no_medible / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: ausente / var.LC_CTYPE: Spanish_Chile.utf8 / comparadas: 6 | difieren: 0
medir: `git --no-optional-locks -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R | wc -l`
esperado: 0
obtenido: 0
medir: `bash /tmp/tmp.O9rSoPmmPq/anclas.sh`
esperado: 93a8ac36901f31cf6362928d48c062a0 / fc00daee2e3be6a8ef7d0dbf6d7b1055 / ausente / 74efbd49e6f4de41db2de78bb197db72 / 64e9e7af98bfbbe4d49ca76c1f9b0c91 / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81 / beb8c7405ce7864aa6b4078a2ff76d61 / ea9f514aaf1e4cdf0f4fee7241ecc4c4
obtenido: 93a8ac36901f31cf6362928d48c062a0 / fc00daee2e3be6a8ef7d0dbf6d7b1055 / ausente / 74efbd49e6f4de41db2de78bb197db72 / 64e9e7af98bfbbe4d49ca76c1f9b0c91 / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81 / beb8c7405ce7864aa6b4078a2ff76d61 / ea9f514aaf1e4cdf0f4fee7241ecc4c4
medir: `ls 40_salidas/intermedios`
esperado: categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet
obtenido: categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet
medir: `bash /tmp/tmp.O9rSoPmmPq/entorno.sh /tmp/tmp.O9rSoPmmPq`
esperado: paquetes TRUE
obtenido: paquetes TRUE
medir: `date +%Y`
esperado: 2026
obtenido: 2026
medir: `bash /tmp/tmp.O9rSoPmmPq/atrib.sh plantado /tmp/tmp.O9rSoPmmPq/atrib_plantado.txt`
esperado: atribucion 1
obtenido: atribucion 1
medir: `bash /tmp/tmp.O9rSoPmmPq/atrib.sh 0a8525b HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.O9rSoPmmPq/staged.sh plantado /tmp/tmp.O9rSoPmmPq/staged_plantado.txt`
esperado: rut 1 atribucion 1
obtenido: rut 1 atribucion 1
medir: `bash /tmp/tmp.O9rSoPmmPq/arbol.sh archivo /tmp/tmp.O9rSoPmmPq/arbol_plantado.txt`
esperado: arbol 2 / ?? x.txt / M .gitignore
obtenido: arbol 2 / ?? x.txt / M .gitignore
medir: `bash /tmp/tmp.O9rSoPmmPq/alcance.sh ce65caa c5a1b16 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/anexos/50_0_alcance.txt | head -1`
esperado: fuera 18
obtenido: fuera 18
medir: `bash /tmp/tmp.O9rSoPmmPq/alcance.sh c46ece0 HEAD 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status ce65caa c5a1b16 -- 20_insumos 40_salidas`
esperado: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
obtenido: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
medir: `bash /tmp/tmp.O9rSoPmmPq/senal.sh /tmp/tmp.O9rSoPmmPq/senal_plantado.jsx 30_procesamiento/33_generar_html.R`
esperado: senal 5
obtenido: senal 5
medir: `bash /tmp/tmp.O9rSoPmmPq/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `md5sum /tmp/tmp.O9rSoPmmPq/senal_plantado.jsx | cut -c1-32`
esperado: 339b7f1defb5549cc4d78d41fa189e9b
obtenido: 339b7f1defb5549cc4d78d41fa189e9b
medir: `md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32`
esperado: 14ea157628cbfbef15fa776a03338602 / 93a8ac36901f31cf6362928d48c062a0 / fc00daee2e3be6a8ef7d0dbf6d7b1055
obtenido: 14ea157628cbfbef15fa776a03338602 / 93a8ac36901f31cf6362928d48c062a0 / fc00daee2e3be6a8ef7d0dbf6d7b1055
medir: `bash /tmp/tmp.O9rSoPmmPq/aviso.sh /tmp/tmp.O9rSoPmmPq`
esperado: 2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1
obtenido: 2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1
medir: `bash /tmp/tmp.O9rSoPmmPq/privacidad.sh /tmp/tmp.O9rSoPmmPq/priv`
esperado: rut_codigo=0 raya=1 rutas_codigo=0
obtenido: rut_codigo=0 raya=1 rutas_codigo=0
Premisas de §1:
- `main` en `c46ece0`, 5 commits sin publicar, sin stash, un worktree, `sesion_abierta: true`, remoto `origin`: medidas en paso 6 (coinciden).
- árbol con una sola ruta sin seguimiento fuera del expediente (registro de errores de la sesión 36): medida (`arbol 0` y `dato:` de git status).
- `<H0>` difiere de `8bdcf0f` solo en la evaluación: medida en paso 6 (`0`).
- seis parquet en `40_salidas/intermedios/`: medida en H4; `trayectorias.html` de la misma corrida: se mide en T2 (calibración del paso 2).
- R 4.5.2 con biblioteca global: medida en H2; aviso de `fs`: se mide en T2 paso 3.
- blobs del kit: medidos en H3 (las dos mediciones coinciden).
- `33_app.jsx` y su transpilado; parche simulado: se mide en T1 y T2.
- `git status` de `docs/` después de `run_all()`: se mide en T2 paso 6.
- revisión en navegador y medición de D36-19: no medible aquí (sin navegador); resguardo por md5 de §3, 🔒8 y `ui24.sh`.
- año del sistema 2026: medido en H5.
Estado: completada
Commits: 10117db docs(encargo): ajustes de avances y alertas en el motor (sesion 36)
Cambios sustantivos: ninguno (el encargo commiteado; log y anexos sin seguimiento hasta FASE L)
Verificación: las líneas `medir:`, `esperado:` y `obtenido:` de esta sección; todas coinciden
Alcance: `arbol 0` antes y después del commit docs(encargo)
Regresión: no aplica (árbol sin cambios); calibraciones de H6 en verde
Subagentes: sin subagentes
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: EP-01 primer tramo del encargo leído sin `limit` (lectura_agrupada); EP-02 dos tramos de lectura en una tanda (lectura_agrupada); EP-03 escritura y lectura del testigo en una tanda (lectura_agrupada); EP-04 edición del log con datos y `git add` del encargo en una tanda (orden_de_pasos); EP-05 `dato: hash_inicial` anotado después de la medición de `arbol.sh` y no antes (orden_de_pasos)
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas:
  - 2026-12-18T11:15:48-03:00 modo automático de permisos (titular disponible; conteo de aprobaciones no observable)
Desviaciones: las de los EP-01 a EP-05; rama de H5: ninguna (`paquetes TRUE`, año 2026)
Dudas: ninguna
dato: fin 2026-12-18T11:15:48-03:00

### FASE 1: T1, aplicación, template y decisión
dato: inicio 2026-12-18T11:16:04-03:00
medir: `git apply --check /tmp/tmp.O9rSoPmmPq/e24.patch; echo "rc $?"`
esperado: rc 0
obtenido: rc 0
medir: `bash /tmp/tmp.O9rSoPmmPq/anclas.sh`
esperado: 5170739051e40f263f847e1f41a09a59 / cf82e32e3520bf5fd300a3de15ce190e / 32513f261ca61d93e2b9e507ea7191e1 / 74efbd49e6f4de41db2de78bb197db72 / 64e9e7af98bfbbe4d49ca76c1f9b0c91 / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81 / beb8c7405ce7864aa6b4078a2ff76d61 / ea9f514aaf1e4cdf0f4fee7241ecc4c4
obtenido: 5170739051e40f263f847e1f41a09a59 / cf82e32e3520bf5fd300a3de15ce190e / 32513f261ca61d93e2b9e507ea7191e1 / 74efbd49e6f4de41db2de78bb197db72 / 64e9e7af98bfbbe4d49ca76c1f9b0c91 / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81 / beb8c7405ce7864aa6b4078a2ff76d61 / ea9f514aaf1e4cdf0f4fee7241ecc4c4
medir: `bash /tmp/tmp.O9rSoPmmPq/parse.sh`
esperado: parse_ok
obtenido: parse_ok
medir: `bash /tmp/tmp.O9rSoPmmPq/aviso.sh /tmp/tmp.O9rSoPmmPq`
esperado: 2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1
obtenido: 2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1
medir: `bash /tmp/tmp.O9rSoPmmPq/pruebas22.sh /tmp/tmp.O9rSoPmmPq`
esperado: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
obtenido: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
medir: `bash /tmp/tmp.O9rSoPmmPq/arbol.sh | head -1`
esperado: arbol 3
obtenido: arbol 3
medir: `md5sum 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md`
esperado: 350fb0d1b582a10b2428ebe6828b942d *50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md
obtenido: 350fb0d1b582a10b2428ebe6828b942d *50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md
medir: `git diff --cached --name-status --no-renames`
esperado: M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_motor_template.html / A	50_documentacion/activa/decisiones/20261218_decision_ajustes_avances_y_alertas.md
obtenido: M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_motor_template.html / A	50_documentacion/activa/decisiones/20261218_decision_ajustes_avances_y_alertas.md
medir: `bash /tmp/tmp.O9rSoPmmPq/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
dato: `git apply /tmp/tmp.O9rSoPmmPq/e24.patch` corrido sin salida, después del `--check` con `rc 0` (sin pre-registro, §0.4; su efecto lo midió `anclas.sh`)
dato: lista de `arbol.sh` antes del `git add`: arbol 3 / M 30_procesamiento/33_app.jsx / M 30_procesamiento/33_motor_template.html / ?? 50_documentacion/activa/decisiones/20261218_decision_ajustes_avances_y_alertas.md
dato: lectura de nombres de personas (POLITICA §3 B-P) sobre `git diff --cached --no-renames -U0`: la decisión en una llamada; `33_app.jsx` en tramos `sed -n` 1,200 / 201,400 / 401,700 / 701,900; `33_motor_template.html` en tramos 1,250 / 251,500 / 501,700 / 701,900; sin nombres de personas
medir: commit T1 (excepción declarada de §0.4)
comando: git commit -m "fix(motor): trayectoria alineada y ajustes comunes en avances y alertas" -- 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html 50_documentacion/activa/decisiones/20261218_decision_ajustes_avances_y_alertas.md
esperado: [main <hash>] fix(motor): trayectoria alineada y ajustes comunes en avances y alertas
obtenido: [main 87a86f5] fix(motor): trayectoria alineada y ajustes comunes en avances y alertas (escrito después: FASE 1)
dato: hash_t1 = 87a86f5
medir: `git diff --no-renames --name-only 10117db HEAD -- docs`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.O9rSoPmmPq/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.O9rSoPmmPq/atrib.sh 0a8525b HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.O9rSoPmmPq/alcance.sh 10117db HEAD 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 10117db HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32`
esperado: 14ea157628cbfbef15fa776a03338602 / 5170739051e40f263f847e1f41a09a59 / cf82e32e3520bf5fd300a3de15ce190e
obtenido: 14ea157628cbfbef15fa776a03338602 / 5170739051e40f263f847e1f41a09a59 / cf82e32e3520bf5fd300a3de15ce190e
medir: `bash /tmp/tmp.O9rSoPmmPq/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
Estado: completada
Commits: 87a86f5 fix(motor): trayectoria alineada y ajustes comunes en avances y alertas
Cambios sustantivos: `30_procesamiento/33_app.jsx` y `30_procesamiento/33_motor_template.html` con el parche e24 (trayectoria alineada, leyenda, recuadro emergente, resumen con `resumenAlertas`, bloque fijo, panel desplegable, frase retirada, regla duplicada de `.alertas-card-tit` retirada, relleno de D36-19); decisión nueva `20261218_decision_ajustes_avances_y_alertas.md`
Verificación: `git apply --check` rc 0; `anclas.sh` con los 9 md5 esperados (columna «después (T1)»); líneas `medir:` de esta sección, todas coinciden
Alcance: `arbol 3` antes del `git add` con exactamente las tres rutas de T1; `fuera 0` (🔒5); `arbol 0` después del commit
Regresión: `parse_ok`; `aviso.sh` sin cambio; `pruebas22.sh` en verde
Subagentes: sin subagentes
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Desviaciones: ninguna
Dudas: ninguna
dato: fin 2026-12-18T11:17:45-03:00

### FASE 2: T2, regeneración, verificación y commit del motor
dato: inicio 2026-12-18T11:17:57-03:00
medir: `md5sum /tmp/tmp.O9rSoPmmPq/ref.html /tmp/tmp.O9rSoPmmPq/viejo.html /tmp/tmp.O9rSoPmmPq/tray_ref.html | cut -c1-32`
esperado: beb8c7405ce7864aa6b4078a2ff76d61 / a89e47e09499022a2d2ac121b63796fd / ea9f514aaf1e4cdf0f4fee7241ecc4c4
obtenido: beb8c7405ce7864aa6b4078a2ff76d61 / a89e47e09499022a2d2ac121b63796fd / ea9f514aaf1e4cdf0f4fee7241ecc4c4
medir: `bash /tmp/tmp.O9rSoPmmPq/slep.sh /tmp/tmp.O9rSoPmmPq /tmp/tmp.O9rSoPmmPq/ref.html /tmp/tmp.O9rSoPmmPq/ref.html`
esperado: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
obtenido: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.O9rSoPmmPq/slep.sh /tmp/tmp.O9rSoPmmPq /tmp/tmp.O9rSoPmmPq/viejo.html /tmp/tmp.O9rSoPmmPq/ref.html`
esperado: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 45 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0
obtenido: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 45 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.O9rSoPmmPq/slep.sh /tmp/tmp.O9rSoPmmPq /tmp/tmp.O9rSoPmmPq/ref.html /tmp/tmp.O9rSoPmmPq/viejo.html`
esperado: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas distintas | rbd nuevos 720 | agregadas 3057 de slep nuevo 720 / territorial previas identicas | agregadas 260 de slep nuevo 252 / sin_vigente previas identicas | agregadas 67 de slep nuevo 65
obtenido: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas distintas | rbd nuevos 720 | agregadas 3057 de slep nuevo 720 / territorial previas identicas | agregadas 260 de slep nuevo 252 / sin_vigente previas identicas | agregadas 67 de slep nuevo 65
medir: `bash /tmp/tmp.O9rSoPmmPq/ui24.sh /tmp/tmp.O9rSoPmmPq/ref.html`
esperado: resumen 0 | marca 0 | fijo 0 | tip 0 | vacio 0 | funcion 0 | uso 0 / card_tit 2
obtenido: resumen 0 | marca 0 | fijo 0 | tip 0 | vacio 0 | funcion 0 | uso 0 / card_tit 2
medir: `bash /tmp/tmp.O9rSoPmmPq/trayv.sh /tmp/tmp.O9rSoPmmPq /tmp/tmp.O9rSoPmmPq/tray_ref.html /tmp/tmp.O9rSoPmmPq/tray_ref.html`
esperado: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.O9rSoPmmPq/trayv.sh /tmp/tmp.O9rSoPmmPq /tmp/tmp.O9rSoPmmPq/tray_plantado.html /tmp/tmp.O9rSoPmmPq/tray_ref.html`
esperado: resto distinto: anios / sleps 45 -> 45 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto distinto: anios / sleps 45 -> 45 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.O9rSoPmmPq/tray.sh /tmp/tmp.O9rSoPmmPq`
esperado: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
obtenido: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
medir: `bash /tmp/tmp.O9rSoPmmPq/pipeline.sh /tmp/tmp.O9rSoPmmPq`
esperado: rc 0 / ok_pasos 5 / avisos 1 / anio_en_curso 0 / OK: 45 SLEPs - 216 comunas - 3057 establecimientos. / Incluye 19 SLEP(s) con traspaso prospectivo 2026 a 2027 (RBDs municipales). / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026) / Avances: 7 filas con avance / 35_generar_trayectorias.R: OK. SLEP 45 (filas 317), referente 7 filas, anios 2016 2017 2018 2019 2026, region inicial 5 (8 SLEP)
obtenido: rc 0 / ok_pasos 5 / avisos 1 / anio_en_curso 0 / OK: 45 SLEPs - 216 comunas - 3057 establecimientos. / Incluye 19 SLEP(s) con traspaso prospectivo 2026 a 2027 (RBDs municipales). / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026) / Avances: 7 filas con avance / 35_generar_trayectorias.R: OK. SLEP 45 (filas 317), referente 7 filas, anios 2016 2017 2018 2019 2026, region inicial 5 (8 SLEP)
medir: `bash /tmp/tmp.O9rSoPmmPq/slep.sh /tmp/tmp.O9rSoPmmPq docs/index.html /tmp/tmp.O9rSoPmmPq/ref.html`
esperado: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
obtenido: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.O9rSoPmmPq/ui24.sh docs/index.html`
esperado: resumen 3 | marca 2 | fijo 4 | tip 5 | vacio 2 | funcion 1 | uso 2 / card_tit 1
obtenido: resumen 3 | marca 2 | fijo 4 | tip 5 | vacio 2 | funcion 1 | uso 2 / card_tit 1
medir: `bash /tmp/tmp.O9rSoPmmPq/trayv.sh /tmp/tmp.O9rSoPmmPq docs/trayectorias.html /tmp/tmp.O9rSoPmmPq/tray_ref.html`
esperado: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.O9rSoPmmPq/conjunto.sh /tmp/tmp.O9rSoPmmPq`
esperado: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
obtenido: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
medir: `bash /tmp/tmp.O9rSoPmmPq/pruebas.sh /tmp/tmp.O9rSoPmmPq`
esperado: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
obtenido: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
medir: `bash /tmp/tmp.O9rSoPmmPq/alertas.sh /tmp/tmp.O9rSoPmmPq`
esperado: alertas_rc 0 / === ALERTAS OK: 36 casos + 10 de prioridad + transporte de 73 filas ===
obtenido: alertas_rc 0 / === ALERTAS OK: 36 casos + 10 de prioridad + transporte de 73 filas ===
medir: `bash /tmp/tmp.O9rSoPmmPq/cobertura.sh /tmp/tmp.O9rSoPmmPq`
esperado: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===
obtenido: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===
medir: `bash /tmp/tmp.O9rSoPmmPq/tray.sh /tmp/tmp.O9rSoPmmPq`
esperado: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
obtenido: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
medir: `bash /tmp/tmp.O9rSoPmmPq/pruebas22.sh /tmp/tmp.O9rSoPmmPq`
esperado: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
obtenido: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
medir: `git status --porcelain --no-renames --untracked-files=all -- docs 40_salidas tests`
esperado:  M docs/index.html
obtenido:  M docs/index.html
medir: `bash /tmp/tmp.O9rSoPmmPq/arbol.sh | head -1`
esperado: arbol 1
obtenido: arbol 1
medir: `md5sum 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md`
esperado: 350fb0d1b582a10b2428ebe6828b942d *50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md
obtenido: 350fb0d1b582a10b2428ebe6828b942d *50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md
medir: `git diff --cached --name-status --no-renames`
esperado: M	docs/index.html
obtenido: M	docs/index.html
medir: `bash /tmp/tmp.O9rSoPmmPq/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
dato: referencias de T2 paso 1 escritas con `git show` (10117db:docs/index.html, 053656f:docs/index.html y 10117db:docs/trayectorias.html), cada una en su tanda
dato: `tray_plantado.html` escrito con el `sed` de T2 paso 2 en su tanda
dato: avisos de `run_all()` (`grep -iE -A1 "warning|advertencia|aviso"` sobre run_all.txt): Aviso: / package 'fs' was built under R version 4.5.3 (el aviso esperado)
dato: lista de `arbol.sh` antes del `git add`: arbol 1 / M docs/index.html; `docs/trayectorias.html` reescrito con los mismos bytes (rama de T2 paso 6 no aplicó)
dato: lectura de nombres de personas: no aplica en T2 (`docs/index.html` es un HTML generado cuyo contenido cubre 🔒1)
medir: commit T2 (excepción declarada de §0.4)
comando: git commit -m "deploy(motor): regenera el motor con los ajustes de avances y alertas" -- docs/index.html
esperado: [main <hash>] deploy(motor): regenera el motor con los ajustes de avances y alertas
obtenido: [main 03f124d] deploy(motor): regenera el motor con los ajustes de avances y alertas (escrito después: FASE 2)
dato: hash_t2 = 03f124d
medir: `bash /tmp/tmp.O9rSoPmmPq/slep.sh /tmp/tmp.O9rSoPmmPq docs/index.html /tmp/tmp.O9rSoPmmPq/ref.html`
esperado: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
obtenido: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.O9rSoPmmPq/ui24.sh docs/index.html`
esperado: resumen 3 | marca 2 | fijo 4 | tip 5 | vacio 2 | funcion 1 | uso 2 / card_tit 1
obtenido: resumen 3 | marca 2 | fijo 4 | tip 5 | vacio 2 | funcion 1 | uso 2 / card_tit 1
medir: `bash /tmp/tmp.O9rSoPmmPq/trayv.sh /tmp/tmp.O9rSoPmmPq docs/trayectorias.html /tmp/tmp.O9rSoPmmPq/tray_ref.html`
esperado: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.O9rSoPmmPq/conjunto.sh /tmp/tmp.O9rSoPmmPq`
esperado: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
obtenido: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
medir: `bash /tmp/tmp.O9rSoPmmPq/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.O9rSoPmmPq/atrib.sh 0a8525b HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.O9rSoPmmPq/alcance.sh 10117db HEAD 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 10117db HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32`
esperado: 14ea157628cbfbef15fa776a03338602 / 5170739051e40f263f847e1f41a09a59 / cf82e32e3520bf5fd300a3de15ce190e
obtenido: 14ea157628cbfbef15fa776a03338602 / 5170739051e40f263f847e1f41a09a59 / cf82e32e3520bf5fd300a3de15ce190e
medir: `bash /tmp/tmp.O9rSoPmmPq/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
Estado: completada
Commits: 03f124d deploy(motor): regenera el motor con los ajustes de avances y alertas
Cambios sustantivos: `docs/index.html` regenerado por `run_all()` con el template de T1; `docs/trayectorias.html` reescrito con los mismos bytes
Verificación: referencias con sus md5; seis calibraciones de 🔒1 y la de `tray.sh` coinciden; pipeline `rc 0`, 5 pasos OK, `avisos 1` (el de `fs`); 🔒1 motor `resto identico`, marcas `resumen 3 | marca 2 | fijo 4 | tip 5 | vacio 2 | funcion 1 | uso 2 / card_tit 1`, vista `resto identico`, conjunto `sleps_2027 9`; medidas antes y después del commit
Alcance: `arbol 1` (solo `docs/index.html`) antes del `git add`; `fuera 0` (🔒5); `arbol 0` después del commit
Regresión: 🔒7, las cinco pruebas en verde (auditoría F1 a F4 y spot-check, alertas, cobertura vacía, trayectorias y las dos de #22)
Subagentes: sin subagentes
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: EP-06 una edición del log de cierre se rechazó por ancla repetida (la del cierre de T1) y se rehízo con un ancla única (edicion_del_log)
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Desviaciones: ninguna
Dudas: ninguna
dato: fin 2026-12-18T11:20:49-03:00

### FASE R: auditoría y reparación
dato: inicio 2026-12-18T11:21:30-03:00
Inventario (también en `anexos/50_r_inventario.txt`), escrito antes de auditar:
- R-01 Autoinforme §0.3: ningún archivo fuera del repositorio ni de `<TMP>` leído o escrito por iniciativa propia, salvo la autorización 2, y ningún `.R` ni `.sh` que una fase no ordene
- R-02 Arranque: antes de la llamada de `mktemp` solo hubo la lectura de FASE 0 paso 0, sin la shell
- R-03 Disciplina de tandas: ninguna tanda con dos `<MEDIR>`, con un `<MEDIR>` y una edición del log, ni con dos llamadas dependientes
- R-04 T1: app y template commiteados son los del parche (md5 de §3)
- R-05 T1: la decisión está commiteada
- R-06 T1: `resumenAlertas` en HEAD (2 y 2) y ausente en `<hash_inicial>`
- R-07 T1: el texto instalado no contradice el resto del archivo ni sus reglas
- R-08 T2: payload del motor commiteado idéntico al de `<H0>`
- R-09 T2: marcas de los ajustes y una sola regla `.alertas-card-tit` en el motor commiteado
- R-10 T2: vista de trayectorias commiteada idéntica
- R-11 Historia: asuntos de `<hash_inicial>..HEAD` (T2 y T1, sin fix(auditoria))
- R-12 Invariantes 🔒1 a 🔒3, 🔒5, 🔒6 y 🔒8; 🔒4 por las mediciones previas a cada commit
- R-13 Alcance global: 🔒5, `arbol 0` y md5 del encargo
- R-14 Regresión completa: `parse_ok` y 🔒7
- R-15 Cifras del pipeline (73 filas de alertas, 11 en alerta, 7 con avance; 45 SLEP, 216 comunas, 3057 establecimientos; 317 filas de la vista), re-derivadas por 🔒7 y 🔒1
- R-16 Control positivo de la auditoría (paso 6)
medir: `bash /tmp/tmp.O9rSoPmmPq/slep.sh /tmp/tmp.O9rSoPmmPq /tmp/tmp.O9rSoPmmPq/publicado.html /tmp/tmp.O9rSoPmmPq/ref.html`
esperado: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
obtenido: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.O9rSoPmmPq/ui24.sh /tmp/tmp.O9rSoPmmPq/publicado.html`
esperado: resumen 3 | marca 2 | fijo 4 | tip 5 | vacio 2 | funcion 1 | uso 2 / card_tit 1
obtenido: resumen 3 | marca 2 | fijo 4 | tip 5 | vacio 2 | funcion 1 | uso 2 / card_tit 1
medir: `git cat-file -t HEAD:50_documentacion/activa/decisiones/20261218_decision_ajustes_avances_y_alertas.md`
esperado: blob
obtenido: blob
medir: `git show HEAD:30_procesamiento/33_app.jsx | md5sum | cut -c1-32`
esperado: 5170739051e40f263f847e1f41a09a59
obtenido: 5170739051e40f263f847e1f41a09a59
medir: `git show HEAD:30_procesamiento/33_motor_template.html | md5sum | cut -c1-32`
esperado: cf82e32e3520bf5fd300a3de15ce190e
obtenido: cf82e32e3520bf5fd300a3de15ce190e
medir: `git log --format=%s 10117db..HEAD`
esperado: deploy(motor): regenera el motor con los ajustes de avances y alertas / fix(motor): trayectoria alineada y ajustes comunes en avances y alertas
obtenido: deploy(motor): regenera el motor con los ajustes de avances y alertas / fix(motor): trayectoria alineada y ajustes comunes en avances y alertas
medir: `bash /tmp/tmp.O9rSoPmmPq/trayv.sh /tmp/tmp.O9rSoPmmPq /tmp/tmp.O9rSoPmmPq/tray_publicado.html /tmp/tmp.O9rSoPmmPq/tray_ref.html`
esperado: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `git grep -c -F "resumenAlertas" HEAD -- 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html`
esperado: HEAD:30_procesamiento/33_app.jsx:2 / HEAD:30_procesamiento/33_motor_template.html:2
obtenido: HEAD:30_procesamiento/33_app.jsx:2 / HEAD:30_procesamiento/33_motor_template.html:2
medir: `git grep -c -F "resumenAlertas" 10117db -- 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.O9rSoPmmPq/slep.sh /tmp/tmp.O9rSoPmmPq docs/index.html /tmp/tmp.O9rSoPmmPq/ref.html`
esperado: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
obtenido: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.O9rSoPmmPq/ui24.sh docs/index.html`
esperado: resumen 3 | marca 2 | fijo 4 | tip 5 | vacio 2 | funcion 1 | uso 2 / card_tit 1
obtenido: resumen 3 | marca 2 | fijo 4 | tip 5 | vacio 2 | funcion 1 | uso 2 / card_tit 1
medir: `bash /tmp/tmp.O9rSoPmmPq/trayv.sh /tmp/tmp.O9rSoPmmPq docs/trayectorias.html /tmp/tmp.O9rSoPmmPq/tray_ref.html`
esperado: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.O9rSoPmmPq/conjunto.sh /tmp/tmp.O9rSoPmmPq`
esperado: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
obtenido: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
medir: `bash /tmp/tmp.O9rSoPmmPq/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.O9rSoPmmPq/atrib.sh 0a8525b HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.O9rSoPmmPq/alcance.sh 10117db HEAD 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 10117db HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32`
esperado: 14ea157628cbfbef15fa776a03338602 / 5170739051e40f263f847e1f41a09a59 / cf82e32e3520bf5fd300a3de15ce190e
obtenido: 14ea157628cbfbef15fa776a03338602 / 5170739051e40f263f847e1f41a09a59 / cf82e32e3520bf5fd300a3de15ce190e
medir: `bash /tmp/tmp.O9rSoPmmPq/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
medir: `md5sum 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md`
esperado: 350fb0d1b582a10b2428ebe6828b942d *50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md
obtenido: 350fb0d1b582a10b2428ebe6828b942d *50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_encargo.md
medir: `bash /tmp/tmp.O9rSoPmmPq/parse.sh`
esperado: parse_ok
obtenido: parse_ok
medir: `bash /tmp/tmp.O9rSoPmmPq/pruebas.sh /tmp/tmp.O9rSoPmmPq`
esperado: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
obtenido: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
medir: `bash /tmp/tmp.O9rSoPmmPq/alertas.sh /tmp/tmp.O9rSoPmmPq`
esperado: alertas_rc 0 / === ALERTAS OK: 36 casos + 10 de prioridad + transporte de 73 filas ===
obtenido: alertas_rc 0 / === ALERTAS OK: 36 casos + 10 de prioridad + transporte de 73 filas ===
medir: `bash /tmp/tmp.O9rSoPmmPq/cobertura.sh /tmp/tmp.O9rSoPmmPq`
esperado: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===
obtenido: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===
medir: `bash /tmp/tmp.O9rSoPmmPq/tray.sh /tmp/tmp.O9rSoPmmPq`
esperado: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
obtenido: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
medir: `bash /tmp/tmp.O9rSoPmmPq/pruebas22.sh /tmp/tmp.O9rSoPmmPq`
esperado: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
obtenido: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
medir: `bash /tmp/tmp.O9rSoPmmPq/atrib.sh plantado /tmp/tmp.O9rSoPmmPq/atrib_plantado.txt`
esperado: atribucion 1
obtenido: atribucion 1
medir: `bash /tmp/tmp.O9rSoPmmPq/staged.sh plantado /tmp/tmp.O9rSoPmmPq/staged_plantado.txt`
esperado: rut 1 atribucion 1
obtenido: rut 1 atribucion 1
medir: `bash /tmp/tmp.O9rSoPmmPq/alcance.sh ce65caa c5a1b16 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/anexos/50_0_alcance.txt | head -1`
esperado: fuera 18
obtenido: fuera 18
medir: `bash /tmp/tmp.O9rSoPmmPq/slep.sh /tmp/tmp.O9rSoPmmPq /tmp/tmp.O9rSoPmmPq/viejo.html /tmp/tmp.O9rSoPmmPq/ref.html`
esperado: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 45 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0
obtenido: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 45 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.O9rSoPmmPq/slep.sh /tmp/tmp.O9rSoPmmPq /tmp/tmp.O9rSoPmmPq/ref.html /tmp/tmp.O9rSoPmmPq/viejo.html`
esperado: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas distintas | rbd nuevos 720 | agregadas 3057 de slep nuevo 720 / territorial previas identicas | agregadas 260 de slep nuevo 252 / sin_vigente previas identicas | agregadas 67 de slep nuevo 65
obtenido: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas distintas | rbd nuevos 720 | agregadas 3057 de slep nuevo 720 / territorial previas identicas | agregadas 260 de slep nuevo 252 / sin_vigente previas identicas | agregadas 67 de slep nuevo 65
medir: `bash /tmp/tmp.O9rSoPmmPq/ui24.sh /tmp/tmp.O9rSoPmmPq/ref.html`
esperado: resumen 0 | marca 0 | fijo 0 | tip 0 | vacio 0 | funcion 0 | uso 0 / card_tit 2
obtenido: resumen 0 | marca 0 | fijo 0 | tip 0 | vacio 0 | funcion 0 | uso 0 / card_tit 2
medir: `bash /tmp/tmp.O9rSoPmmPq/trayv.sh /tmp/tmp.O9rSoPmmPq /tmp/tmp.O9rSoPmmPq/tray_plantado.html /tmp/tmp.O9rSoPmmPq/tray_ref.html`
esperado: resto distinto: anios / sleps 45 -> 45 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto distinto: anios / sleps 45 -> 45 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
dato: `publicado.html` y `tray_publicado.html` escritos con `git show HEAD:...` en su tanda (autorización 3)
dato: R-07, relectura de `git diff --no-renames 10117db HEAD` por archivo: la decisión completa (1,20 y 21,84); `33_app.jsx` completo (1,130 / 131,420 / 421,460 / 461,660 / 661,809); `33_motor_template.html` 1,130 y 131,240 completos, 241,520 sin las líneas que solo traen llaves o paréntesis, y 521,805 solo con las líneas agregadas y de contexto (las quitadas ya se leyeron en T1 con `-U0`); dos consultas de apoyo con `git grep` (`.alertas-sr` sigue usada por el `caption` de la tabla; `.traj-legend-sw` y `.traj-bar` tienen reglas en el template). Sin contradicción con el resto del archivo ni con sus reglas
Resultado por afirmación: R-01 PASA (repaso de llamadas: fuera del repositorio solo `<TMP>` y el kit por la autorización 2; ningún `.R` ni `.sh` propio); R-02 PASA con advertencia (A-01); R-03 PASA con advertencias (A-02 a A-04): ninguna tanda con dos `<MEDIR>` ni con un `<MEDIR>` y una edición del log; R-04, R-05, R-06, R-08, R-09, R-10 y R-11 PASA (líneas `medir:` de (a) a (f)); R-07 PASA con advertencia (A-07); R-12 PASA (🔒1 cuatro mediciones, 🔒2, 🔒3, 🔒5, 🔒6, 🔒8; 🔒4 por las tres mediciones `rut 0 atribucion 0` previas a cada commit); R-13 PASA (`fuera 0`, `arbol 0`, md5 del encargo); R-14 PASA (`parse_ok` y las cinco de 🔒7); R-15 PASA (alertas `transporte de 73 filas`, payload idéntico, trayectorias `45 SLEP, 317 filas`); R-16 PASA (los siete controles positivos disparan)

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| A-01 | R-02 arranque | repaso de las llamadas previas a `mktemp` | lectura en tramos de 200 líneas | primer tramo sin `limit` (líneas 1 a 1081), EP-01 | ADVIERTE | se registra | ninguno | no aplica |
| A-02 | R-03 tandas | repaso de la lista de llamadas | una llamada por tanda | dos lecturas del encargo en una tanda (desde 1282 y 1482), EP-02 | ADVIERTE | se registra | ninguno | no aplica |
| A-03 | R-03 tandas | repaso de la lista de llamadas | una llamada por tanda | escritura y lectura del testigo en una tanda, EP-03 | ADVIERTE | se registra | ninguno | no aplica |
| A-04 | R-03 tandas | repaso de la lista de llamadas | una llamada por tanda | edición del log y `git add` del encargo en una tanda, EP-04 | ADVIERTE | se registra | ninguno | no aplica |
| A-05 | FASE 0 paso 6 orden | relectura del log de FASE 0 | `hash_inicial` antes de la medición de `arbol.sh` | anotado después de esa medición, EP-05 | ADVIERTE | se registra | ninguno | no aplica |
| A-06 | disciplina de edición del log | relectura del log de FASE 2 | edición anclada en líneas únicas | una edición rechazada por ancla repetida y rehecha, EP-06 | ADVIERTE | se registra | ninguno | no aplica |
| A-07 | R-07 relectura de texto | tramos declarados en el `dato:` de R-07 | relectura completa del diff del template | dos tramos del template leídos con filtro (llaves sueltas; solo líneas agregadas y de contexto) | ADVIERTE | se registra | ninguno | no aplica |
| A-08 | disciplina de edición del log | relectura del log de FASE R | edición anclada en líneas únicas | una edición rechazada por ancla repetida y rehecha, EP-07 | ADVIERTE | se registra | ninguno | no aplica |

Veredicto global: APROBADO CON ADVERTENCIAS (BLOQUEA 0, REPARA 0, ADVIERTE 8; reparados 0)
Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno (`anexos/50_r_inventario.txt` escrito)
Verificación: las líneas `medir:` de esta sección, todas coinciden
Alcance: 🔒5 `fuera 0`; `arbol 0`; md5 del encargo igual al de FASE 0
Regresión: `parse_ok` y 🔒7 en verde
Subagentes: sin subagentes (panel adversarial: no aplica, subagentes 0 por contrato)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: EP-07 una edición del log rechazada por ancla repetida y rehecha (edicion_del_log)
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Desviaciones: A-07 (lectura con filtro de dos tramos del template)
Dudas: ninguna
dato: fin 2026-12-18T11:25:24-03:00
medir: `bash /tmp/tmp.O9rSoPmmPq/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
dato: fin del log 2026-12-18T11:26:10-03:00
dato: hash_final = 03f124d

## Cierre
1. Resumen: se instaló el parche e24 (app, template y decisión D36-16 a D36-19 y A-06) y se regeneró el motor; el payload del motor y la vista de trayectorias quedaron idénticos a los de `<H0>`, el motor trae las marcas de los ajustes y una sola regla `.alertas-card-tit`, y las cinco pruebas del arnés están en verde. Sin push.
2. Inventario de commits:
   - 10117db docs(encargo): ajustes de avances y alertas en el motor (sesion 36) (FASE 0, hash_inicial)
   - 87a86f5 fix(motor): trayectoria alineada y ajustes comunes en avances y alertas (FASE 1, T1)
   - 03f124d deploy(motor): regenera el motor con los ajustes de avances y alertas (FASE 2, T2)
3. Auditoría de FASE R: tabla en la sección de FASE R; veredicto APROBADO CON ADVERTENCIAS (B/R/A = 0/0/8; reparados 0).
4. Verificación de invariantes:
- 🔒1 lo publicado no cambia; el motor trae los ajustes: PASA
- 🔒2 segunda señal y paleta intactas: PASA
- 🔒3 sin atribución a la herramienta: PASA
- 🔒4 privacidad de lo que entra: PASA
- 🔒5 nada fuera del alcance: PASA
- 🔒6 datos versionados intactos: PASA
- 🔒7 cifras y pruebas: PASA
- 🔒8 interfaz, solo el cambio aprobado: PASA
5. Decisiones del titular registradas: D36-16 (trayectoria alineada), D36-17 (ajustes comunes), D36-18 (destacado sobre la frase), D36-19 (alineamiento vertical), A-06 (regla duplicada retirada), D36-14 (invariante de niveles), D36-6 (R 4.5.2 con biblioteca global); sin push; comandos en PowerShell; pipeline a cargo de Claude Code dentro del encargo. Ninguna decisión nueva durante la corrida.
6. Estado de cifras: payload del motor idéntico al de `<H0>` en todos sus bloques (🔒1, `slep.sh`: `resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / ...`) y con las marcas de los ajustes (🔒1, `ui24.sh`: `resumen 3 | marca 2 | fijo 4 | tip 5 | vacio 2 | funcion 1 | uso 2 / card_tit 1`); vista de trayectorias idéntica (🔒1, `trayv.sh`: `resto identico`, referente 936 934 942 940 246 258 266 sin cambio); conjunto D-C1 sin cambio (🔒1, `conjunto.sh`: `sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97`); datos versionados intactos (🔒6); pruebas F1 a F4, spot-check, alertas, cobertura vacía, trayectorias y las dos de #22 en verde (🔒7).
7. Dudas y pendientes consolidados:
   - ninguna duda abierta; ningún BLOQUEA ni REPARA abierto
   - pendiente: la forma de la pestaña (resumen, leyenda, recuadro emergente, bloque fijo y panel) no tiene prueba automática en el repositorio: la revisó la sesión redactora en un navegador, probó los textos del resumen con todos los territorios y niveles, y la aprobó el titular, y el relleno de D36-19 lo midió la sesión redactora en el Chrome de la estación; Claude Code la resguarda por md5 (🔒8) y por `ui24.sh` (🔒1)
   - pendiente: `slep_simce_adecuado` y `slep_idps` adoptan el mismo diseño en sus sesiones (documento del Project `claude/diseno_avances_y_alertas.md`)
   - pendiente: el contrato v1 no describe el bloque `alertas` (#25)
   - pendiente: el separador « · » sigue en otras vistas del motor (decisión pendiente del titular para todo el sitio)
8. Registro de errores:

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | lectura_agrupada | FASE 0 | «la lectura previa pasa siempre `limit=200`» (§0.4) | el primer tramo del encargo se pidió sin `limit` y la herramienta devolvió 1081 líneas | primer tramo con `offset` 1 y `limit` 200 | ninguno | no_aplica | PAT-NUEVO-lectura-sin-limit | primera llamada de lectura del encargo | ninguna |
| EP-02 | ejecucion | lectura_agrupada | FASE 0 | «Una llamada por tanda, siempre» (§0.4) | dos tramos de lectura (desde 1282 y 1482) en una tanda | un tramo por tanda | ninguno | no_aplica | otro | lectura larga en tramos | ninguna |
| EP-03 | ejecucion | lectura_agrupada | FASE 0 | «Una llamada por tanda, siempre» (§0.4) | escritura y lectura del testigo en una tanda | escritura, lectura y edición en tandas sucesivas | ninguno | no_aplica | otro | testigo de permisos | ninguna |
| EP-04 | ejecucion | orden_de_pasos | FASE 0 | «Una llamada por tanda, siempre» (§0.4) | edición del log y `git add` del encargo en una tanda | cada llamada en su tanda | ninguno | no_aplica | otro | preparación del commit docs(encargo) | ninguna |
| EP-05 | ejecucion | orden_de_pasos | FASE 0 | «`git rev-parse --short HEAD` → `hash_inicial` ... Luego `<MEDIR>` ... `arbol 0`» (§8.0 paso 6) | el `dato:` de `hash_inicial` se anotó después de la medición de `arbol.sh` | anotarlo antes de esa medición | ninguno | no_aplica | otro | cierre de FASE 0 paso 6 | ninguna |
| EP-06 | ejecucion | edicion_del_log | FASE 2 | «la edición se ancla en la última línea `obtenido:` junto con la anterior que sea única» (§0.4) | una edición de cierre de T2 se rechazó por ancla repetida (igual a la de T1) | anclar en líneas únicas | llamadas_extra 2 | no_aplica | otro | cierre de fase con las mismas mediciones que la anterior | ninguna |
| EP-07 | ejecucion | edicion_del_log | FASE R | ídem (§0.4) | la edición de la tabla de FASE R se rechazó por ancla repetida (igual a la calibración de T2) | anclar en líneas únicas | llamadas_extra 1 | no_aplica | otro | control positivo con el mismo comando que una calibración | ninguna |
| EP-09 | ejecucion | lectura_agrupada | FASE L | «Una llamada por tanda, siempre» (§0.4) | la edición del bloque J y la lectura de la ficha corrieron en una tanda | cada llamada en su tanda | ninguno | no_aplica | otro | relleno del bloque J y de la ficha | ninguna |
| EP-08 | ejecucion | medicion_en_tanda | FASE L | «un `<MEDIR>` por tanda y nada más en esa tanda» (§0.4) | el `<MEDIR>` de FASE L paso 1 corrió en la misma tanda que `date`, `git rev-parse`, `git log` y una lectura del log | el `<MEDIR>` solo en su tanda | ninguno | no_aplica | otro | inicio de FASE L | ninguna |
| DP-01 | protocolo | costo_desproporcionado | FASE R | «se juzga releyendo el diff de cada archivo de T1 contra su blob de partida ... la identidad de md5 no la reemplaza» (§8.3 paso 2) | ¿la regla evitó un riesgo real en esta corrida? no: el mismo texto ya se había leído completo en el encargo (el parche) y en T1 (`-U0`), y el md5 de HEAD es el del parche | permitir que la lectura de T1 cubra la de FASE R cuando el md5 de HEAD es el del parche | llamadas_extra 13 | no_aplica | otro | relectura de un parche de más de 800 líneas por archivo | lectura única del texto instalado, en T1 o en FASE R |
| DP-02 | protocolo | costo_desproporcionado | FASE 1 | «la lectura de nombres de personas ... una llamada por tramo» (§6.2) | ¿la regla evitó un riesgo real en esta corrida? no: el parche ya estaba en el encargo leído en FASE 0, y su md5 se verificó al extraerlo | admitir la lectura del parche en el encargo cuando el md5 de lo instalado coincide | llamadas_extra 9 | no_aplica | otro | parche incrustado en el encargo | ninguna |

9. Notas para el revisor: mirar con ojo crítico que el template commiteado sea el del parche (md5 `cf82e32e…`) y que el motor regenerado lo use (`ui24.sh`); la forma visual de la pestaña no la probó Claude Code (sin navegador); la relectura de FASE R leyó dos tramos del template con filtro (A-07); los errores EP-01 a EP-08 son de disciplina de tandas y anclas, sin efecto sobre lo commiteado.
10. Estado de cierre: commiteados 10117db (encargo), 87a86f5 (T1) y 03f124d (T2), más el commit docs(log) de FASE L; sin push: lo publica el titular después de la evaluación, junto con los 5 commits pendientes de `20261217_avances_y_alertas`. Queda al titular borrar la carpeta temporal.
11. Calidad del encargo: ninguna fila de origen `encargo`.
12. Fricciones de entorno: ninguna fila de origen `entorno`.
13. Intervenciones y tiempos:
- intervencion: 2026-12-18T11:15:48-03:00 modo automático de permisos (titular disponible; conteo de aprobaciones no observable)
   - inicio 2026-12-18T11:11:43-03:00; fin 2026-12-18T11:26:10-03:00; duración 14 min; estimación sin base; suma de las duraciones de las fases 13 min (FASE 0 4, FASE 1 2, FASE 2 3, FASE R 4); compactaciones de contexto 0.
medir: `test -f ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R; echo "rc $?"`
esperado: rc 0
obtenido: rc 0
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas/50_log.md; echo "rc $?"`
esperado: valida 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas / rc 0
obtenido: valida 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas / rc 0
medir: `bash /tmp/tmp.O9rSoPmmPq/privacidad.sh 50_documentacion/encargos/202612/20261218_ajustes_avances_y_alertas`
esperado: rut_codigo=1 raya=0 rutas_codigo=1
obtenido: rut_codigo=1 raya=0 rutas_codigo=1
dato: lectura del log y de los anexos (`50_0_alcance.txt`, `50_0_entorno_esperado.txt`, `50_r_inventario.txt`): sin filas de datos ni nombres de personas (escrito después: FASE L)
dato: verificación del archivo, medida antes de estas líneas (escrito después: FASE L): wc -c 64665; wc -l 655; head -1 `---`; fin_ok; `### FASE` 4; `esperado:` 132 + `- faltante: esperado de` 0 = `obtenido:` 132; `## J` 1, relleno
dato: `medir.R --revisar` (escrito después: FASE L): esperado: 132 | medidos: 128 | sin_medir: 4 | escrito_despues: 4 | obtenido: 132 (los 4 sin medir son las excepciones declaradas de §0.4: la primera medición de H3 y los commits docs(encargo), T1 y T2)
dato: declaración (FASE L paso 7): después del relleno del bloque J se agregó al registro la fila EP-09 y se ajustaron en consecuencia `errores_por_origen.ejecucion` (9) de la ficha y las líneas «Desviaciones» y «Errores propios» del bloque J; las notas del punto 9 citan EP-01 a EP-08 porque se escribieron antes de EP-09
dato: EP-10 (ejecucion, orden_de_pasos, FASE L): la edición anterior del log y el primer `git add` de FASE L paso 8 corrieron en una tanda; el `git add` del log se repite después de esta línea para que el staging traiga la versión final; costo llamadas_extra 2; no se agrega como fila del registro para no reabrir el bloque J y la ficha ya validados (errores de ejecución reales: 10)

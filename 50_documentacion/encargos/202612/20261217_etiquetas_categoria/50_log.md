---
expediente: 50_documentacion/encargos/202612/20261217_etiquetas_categoria
repo: slep_categoria_desempeno
protocolo: "v1.16"
encargo_md5: "7c9d4b9b1c73f151dc6f668b150480f9"
origen: ninguno
inicio: 2026-12-17T10:10:56-03:00
fin: 2026-12-17T10:23:32-03:00
hash_inicial: "5b4793c"
hash_final: "fff24d3"
auditoria_redaccion: {nivel: 3, puntaje: 5, rondas: 2, bloquea: 1, corregir: 6, menor: 12, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 2, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 5, reparados: 0}
invariantes: {pasa: 8, total: 8}
errores_por_origen: {ejecucion: 5, encargo: 0, protocolo: 2, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 1
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-5, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: sin_base, duracion_min: 13, espera_humana_min: no_medible, duracion_activa_min: 11, desvio_estimacion: no_medible}
push: "no"
---

# Log: etiquetas de categoría en lista cerrada y validaciones que detienen (sesión 36)

- **Meta:** La traducción de etiquetas de categoría tiene una fuente única y cerrada, las validaciones del paso 31 detienen y F3 acepta las categorías en 0; ninguna cifra publicada cambia.
- **Fecha:** 2026-12-17T10:10:56-03:00
- **Repo y rama:** slep_categoria_desempeno, `main`
- **EXPEDIENTE:** 50_documentacion/encargos/202612/20261217_etiquetas_categoria; **ORIGEN:** ninguno
- **ENTORNO:** estación Windows (`estacion_windows`), bash de Git para Windows, R con la versión medida en H2 y biblioteca global, raíz del repositorio, lanzamiento con herdr en modo automático de permisos.
- **EJECUCIÓN:** celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0 (orquestación real: secuencial; subagentes usados: 0, por contrato)
- **ESTIMACIÓN:** sin base (n < 5)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 5: C1, C2, C8); anexo al final del encargo
- FASE −1: no aplica (modo automático de permisos)
- **Grafo:** T1 (traducción de etiquetas, validaciones, auditoría, pruebas y decisión); T2 (regeneración, verificación y commit del motor) requiere T1; FASE R y FASE L fuera del grafo
- Sin subagentes.
- Topes: 3 intentos por bug, 2 ciclos de reparación, 1 reintento por comando transitorio.
- `<TMP>` y `<TMPW>`: medidos en FASE 0.

## J. Juicio
- Meta y resultado: traducción de etiquetas de categoría en lista cerrada, validaciones 6.1 a 6.3 que detienen y F3 con categorías en 0, sin cambiar ninguna cifra publicada → cumplida.
- Estado por tarea: T1 completada (6fab648); T2 completada (fff24d3).
- Commits: 2 en 5b4793c..fff24d3 (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/5; reparados 0; abiertos 0 (ninguno).
- Auditoría de redacción: nivel 3 (puntaje 5); rondas 2; BLOQUEA/CORREGIR/MENOR = 1/6/12; MENOR abiertos 0.
- Invariantes: 8/8 PASA; FALLA: ninguno.
- Cifras críticas: payload del motor y vista idénticos a los de `<H0>`, conjunto D-C1 sin cambio (evidencia: 🔒1); pruebas verdes; pruebas nuevas en rojo con el código de `<H0>` sí.
- Decisiones autónomas de mayor riesgo: 🔒1 de T2 medido una sola vez, antes del commit, sin repetirlo después (alternativa descartada: repetir las tres mediciones; FASE R lo re-derivó sobre el blob commiteado); pre-registro de la primera medición de H3 en la misma escritura que creó el log (alternativa descartada: una edición aparte).
- Desviaciones respecto del encargo: primer tramo de la lectura previa sin `limit=200` (EP-01); dos tandas fuera de forma (EP-02, EP-03).
- Calidad del encargo: 0 defectos; escapo_a: ninguno.
- Dudas abiertas: 0.
- Errores propios: 5 registrados (EP-01 a EP-05); ninguno costó más de un turno.
- Qué debe verificar el revisor por sí mismo: `git show --stat` de 6fab648 y fff24d3, la lista `ETIQUETAS_CATEGORIA` de `10_utils/10_categoria.R` contra la decisión del 2026-12-17, el diff de las validaciones 6.1 a 6.3 del paso 31, y la dependencia de `stringi` (A-04).
- No publicado / queda al usuario: sin push por contrato (lo publica el titular después de la evaluación).
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:13 (ficha; activa 11); compactaciones de contexto 0.

## Registro por fase

### FASE 0: arranque, log, punto de retorno y calibraciones
dato: inicio 2026-12-17T10:10:56-03:00
Excepción de pre-registro declarada (§0.4): los pasos 1 a 3 corrieron antes de que existiera el log y no llevan `esperado:`; sus resultados van como `dato:`.
dato: paso 1, directorio de trabajo = raíz del repositorio: sí
dato: paso 1, `<TMP>` creado bajo `/tmp/`: sí
dato: paso 3, testigo escrito, leído y editado con las herramientas: sí
dato: mensaje de lanzamiento: Ejecuta el encargo 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md. / La primera llamada a la shell es la de mktemp. / Memoria automática de Claude Code: apagada. / Lanzado con herdr: modelo claude-opus-5-5, esfuerzo high, modo automático de permisos. Sin push.
dato: lecturas previas con la shell antes de la llamada de `mktemp`: ninguna
dato: lectura previa del encargo con la herramienta de lectura en cuatro tramos; el primero (líneas 1 a 874) no pasó `limit=200` (EP-01)
dato: paso 3, la escritura, la lectura y la edición del testigo fueron en una misma tanda, dependientes entre sí (EP-02)
comando: bash -c 'for f in encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R; do git -C ../herramientas_dev hash-object $f; done'
esperado: 59c159066a5089c8710d45c25c9e32cc61829b46 / 076855cea5d65a8dab3434c60018ac0ed9d79654 / dc4ac165c37b72e80615df1b5916c15cb096a398 / fef0ed3ca3006d3a46386e68a053693e5743d20e
obtenido: 59c159066a5089c8710d45c25c9e32cc61829b46 / 076855cea5d65a8dab3434c60018ac0ed9d79654 / dc4ac165c37b72e80615df1b5916c15cb096a398 / fef0ed3ca3006d3a46386e68a053693e5743d20e (escrito después: FASE 0)
dato: corrección de la línea de lectura previa: fueron cinco tramos (1 a 874, 875 a 1074, 1075 a 1274, 1275 a 1474 y 1475 a 1633), no cuatro
medir: `grep -c "$(printf "\r")" 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_log.md`
esperado: 0
obtenido: 0
medir: `grep -c "$(printf "\r")" 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md`
esperado: 0
obtenido: 0
medir: `md5sum /tmp/tmp.cWeFYfm9sZ/extraer.sh | cut -c1-32`
esperado: 80ce4a2231080fd94e2535622c1ed727
obtenido: 80ce4a2231080fd94e2535622c1ed727
medir: `for p in arbol.sh atrib.sh staged.sh alcance.sh privacidad.sh anclas.sh senal.sh entorno.sh esfuerzo.sh parse.sh aviso.sh; do bash /tmp/tmp.cWeFYfm9sZ/extraer.sh 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md $p /tmp/tmp.cWeFYfm9sZ/$p; done`
esperado: c1dc74699fa2092b2906cf3fe6592610 / b95575ba1b06327f9384b9ef02907061 / bc26e5d8fb908f66b551aca95745fb33 / 2cb05719f6cb50a2c2a0ce09344ad1f7 / c1c8e69a4fa624a3cde7c322ab683758 / b1681792de4df27501efa88f47b6c097 / 7dbb5e7600044b6748a4225db9d2fcf2 / 3ac884e5ff2b5311b96d9de65317402c / c504a4b4342626150619a0f0f51272f5 / adbc5aec619209a35f798539a091e401 / b53ed1cab4c44b104849eff3bdc3cce5
obtenido: c1dc74699fa2092b2906cf3fe6592610 / b95575ba1b06327f9384b9ef02907061 / bc26e5d8fb908f66b551aca95745fb33 / 2cb05719f6cb50a2c2a0ce09344ad1f7 / c1c8e69a4fa624a3cde7c322ab683758 / b1681792de4df27501efa88f47b6c097 / 7dbb5e7600044b6748a4225db9d2fcf2 / 3ac884e5ff2b5311b96d9de65317402c / c504a4b4342626150619a0f0f51272f5 / adbc5aec619209a35f798539a091e401 / b53ed1cab4c44b104849eff3bdc3cce5
medir: `for p in pipeline.sh pruebas.sh alertas.sh cobertura.sh tray.sh slep.sh verificar_slep.R trayv.sh verificar_tray.R conjunto.sh pruebas22.sh calib22.sh e22.patch; do bash /tmp/tmp.cWeFYfm9sZ/extraer.sh 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md $p /tmp/tmp.cWeFYfm9sZ/$p; done`
esperado: 3fee59bd78b638ecf7d178f616edf5b2 / c6bf466186c6081813c9f2585b047eb5 / af03d3b348a593fbcc0716b7c5085b60 / 266a414c61e3c8fe879b6831dbd867b9 / 93aeee11795485fad54df52ea482a49a / 3cde732a82599c96ecdfda56afa4e0e1 / a4fa558f5eec2853b568d4f6843aa319 / 06ff619cb72a61af4b605d48fb471218 / 187c90c6103f47029f73f4aefe7d7698 / 87a933fda7968295f246efbede2652ea / 6ac35c21f03be45179aa46d2d7dd0cce / 9222989a1632f32627a2525514ba34cc / f1f1d667720ea47ab94a3b428c058abb
obtenido: 3fee59bd78b638ecf7d178f616edf5b2 / c6bf466186c6081813c9f2585b047eb5 / af03d3b348a593fbcc0716b7c5085b60 / 266a414c61e3c8fe879b6831dbd867b9 / 93aeee11795485fad54df52ea482a49a / 3cde732a82599c96ecdfda56afa4e0e1 / a4fa558f5eec2853b568d4f6843aa319 / 06ff619cb72a61af4b605d48fb471218 / 187c90c6103f47029f73f4aefe7d7698 / 87a933fda7968295f246efbede2652ea / 6ac35c21f03be45179aa46d2d7dd0cce / 9222989a1632f32627a2525514ba34cc / f1f1d667720ea47ab94a3b428c058abb
medir: `bash /tmp/tmp.cWeFYfm9sZ/extraer.sh 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md 50_0_alcance.txt 50_documentacion/encargos/202612/20261217_etiquetas_categoria/anexos/50_0_alcance.txt`
esperado: 747f9ad76fc455c407130e2ef6fe6247
obtenido: 747f9ad76fc455c407130e2ef6fe6247
medir: `for f in /tmp/tmp.cWeFYfm9sZ/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok`
esperado: sintaxis_ok
obtenido: sintaxis_ok
medir: `bash /tmp/tmp.cWeFYfm9sZ/extraer.sh 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md no_existe /tmp/tmp.cWeFYfm9sZ/vacio.txt`
esperado: d41d8cd98f00b204e9800998ecf8427e
obtenido: d41d8cd98f00b204e9800998ecf8427e
medir: `git rev-parse --abbrev-ref HEAD`
esperado: main
obtenido: main
medir: `git rev-parse --short HEAD`
esperado: ac21ec3
obtenido: ac21ec3
medir: `git diff --no-renames --name-only 84930c0 HEAD | grep -v 20261216_slep_dc1_cartera/ | grep -vx 50_documentacion/encargos/50_indice_encargos.md | wc -l`
esperado: 0
obtenido: 0
medir: `git rev-list --left-right --count @{u}...HEAD`
esperado: 0	0
obtenido: 0	0
medir: `git remote get-url origin`
esperado: https://github.com/tomgc/slep_categoria_desempeno.git
obtenido: https://github.com/tomgc/slep_categoria_desempeno.git
medir: `bash /tmp/tmp.cWeFYfm9sZ/arbol.sh`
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
dato: `git status --porcelain --no-renames --untracked-files=all` (comando simple): ?? 50_documentacion/andamios/20261216_errores_asistente_sesion36.md / ?? 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md / ?? 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_log.md / ?? 50_documentacion/encargos/202612/20261217_etiquetas_categoria/anexos/50_0_alcance.txt (las tres del expediente más un registro de la sesión 36, como prevé §1)
dato: memoria de Claude Code cargada al iniciar, según el contexto visible: ningún archivo de memoria fuera del `CLAUDE.md` del repositorio; la línea «Memoria automática de Claude Code: apagada.» está en el mensaje de lanzamiento. El entorno inyecta además una sección de instrucciones de memoria persistente (directorio de memoria del proyecto) y el contexto de git y de la cuenta: se declara en «Desviaciones» y no se sigue.
dato: `md5sum <EXP>/50_encargo.md` (forma exacta para §6.3 paso 3): 7c9d4b9b1c73f151dc6f668b150480f9 *50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md
dato: encargo_md5 = "7c9d4b9b1c73f151dc6f668b150480f9"
dato: anexo de auditoría de redacción: nivel 3, puntaje 5, rondas 2, BLOQUEA 1 + 0, CORREGIR 6 + 0, MENOR 10 + 2, MENOR abiertos 0, condición completa
medir: `git diff --cached --name-status --no-renames`
esperado: A	50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md
obtenido: A	50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md
medir: `bash /tmp/tmp.cWeFYfm9sZ/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
comando: git commit -m "docs(encargo): etiquetas de categoria en lista cerrada (sesion 36)" -- 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md
esperado: [main <hash>] docs(encargo): etiquetas de categoria en lista cerrada (sesion 36)
obtenido: [main 5b4793c] docs(encargo): etiquetas de categoria en lista cerrada (sesion 36) (escrito después: FASE 0)
dato: hash_inicial = 5b4793c (`git rev-parse --short HEAD` después del commit `docs(encargo)`)
medir: `bash /tmp/tmp.cWeFYfm9sZ/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
medir: `bash /tmp/tmp.cWeFYfm9sZ/extraer.sh 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md 50_0_entorno_esperado.txt 50_documentacion/encargos/202612/20261217_etiquetas_categoria/anexos/50_0_entorno_esperado.txt`
esperado: 98feb61a7ff4ac5610aefa6db31549a1
obtenido: 98feb61a7ff4ac5610aefa6db31549a1
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=50_documentacion/encargos/202612/20261217_etiquetas_categoria/anexos/50_0_entorno_esperado.txt | tail -1`
esperado: comparadas: 6 | difieren: 0
obtenido: comparadas: 6 | difieren: 0
medir: `bash /tmp/tmp.cWeFYfm9sZ/esfuerzo.sh`
esperado: ausente
obtenido: ausente
dato: sonda de entorno completa (comando simple, sin `tail`): sistema: windows / r_version: 4.5.2 / rscript_en_path: si / locale_inicial: Spanish_Chile.utf8 / locale_utf8: si / locale_ctype: Spanish_Chile.utf8 / shell: bash.exe / bash_en_path: 5.3.15 / git: 2.56.0 / claude: 2.1.351 / zona_horaria: America/Santiago / modo_permisos: no_medible / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: ausente / var.LC_CTYPE: Spanish_Chile.utf8 / comparadas: 6 | difieren: 0
dato: EP-03: la edición de `hash_inicial` en la ficha y el `<MEDIR>` de `arbol.sh` posterior al commit fueron en una misma tanda
medir: `git --no-optional-locks -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R | wc -l`
esperado: 0
obtenido: 0
medir: `bash /tmp/tmp.cWeFYfm9sZ/anclas.sh`
esperado: ausente / 8fdb075639cc85ff317807cb229fb759 / 9b03cc03995e832162aacc686686e07b / ausente / ausente / ausente / 8e2f27c2b80cf8fb15e10963cdfcbbea / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81 / 87e25ae077deb1045dcc088af3915517 / ea9f514aaf1e4cdf0f4fee7241ecc4c4
obtenido: ausente / 8fdb075639cc85ff317807cb229fb759 / 9b03cc03995e832162aacc686686e07b / ausente / ausente / ausente / 8e2f27c2b80cf8fb15e10963cdfcbbea / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81 / 87e25ae077deb1045dcc088af3915517 / ea9f514aaf1e4cdf0f4fee7241ecc4c4
medir: `ls 40_salidas/intermedios`
esperado: categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet
obtenido: categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet
medir: `bash /tmp/tmp.cWeFYfm9sZ/entorno.sh /tmp/tmp.cWeFYfm9sZ`
esperado: paquetes TRUE
obtenido: paquetes TRUE
medir: `date +%Y`
esperado: 2026
obtenido: 2026
medir: `bash /tmp/tmp.cWeFYfm9sZ/atrib.sh plantado /tmp/tmp.cWeFYfm9sZ/atrib_plantado.txt`
esperado: atribucion 1
obtenido: atribucion 1
medir: `bash /tmp/tmp.cWeFYfm9sZ/atrib.sh ac21ec3 HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.cWeFYfm9sZ/staged.sh plantado /tmp/tmp.cWeFYfm9sZ/staged_plantado.txt`
esperado: rut 1 atribucion 1
obtenido: rut 1 atribucion 1
medir: `bash /tmp/tmp.cWeFYfm9sZ/arbol.sh archivo /tmp/tmp.cWeFYfm9sZ/arbol_plantado.txt`
esperado: arbol 2 / ?? x.txt / M .gitignore
obtenido: arbol 2 / ?? x.txt / M .gitignore
medir: `bash /tmp/tmp.cWeFYfm9sZ/alcance.sh ce65caa c5a1b16 50_documentacion/encargos/202612/20261217_etiquetas_categoria/anexos/50_0_alcance.txt | head -1`
esperado: fuera 18
obtenido: fuera 18
medir: `bash /tmp/tmp.cWeFYfm9sZ/alcance.sh ac21ec3 HEAD 50_documentacion/encargos/202612/20261217_etiquetas_categoria/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status ce65caa c5a1b16 -- 20_insumos 40_salidas`
esperado: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
obtenido: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
medir: `bash /tmp/tmp.cWeFYfm9sZ/senal.sh /tmp/tmp.cWeFYfm9sZ/senal_plantado.jsx 30_procesamiento/33_generar_html.R`
esperado: senal 5
obtenido: senal 5
medir: `bash /tmp/tmp.cWeFYfm9sZ/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `md5sum /tmp/tmp.cWeFYfm9sZ/senal_plantado.jsx | cut -c1-32`
esperado: 2fc42e62b0f11644e2c1f6f0dc57f578
obtenido: 2fc42e62b0f11644e2c1f6f0dc57f578
medir: `md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32`
esperado: 14ea157628cbfbef15fa776a03338602 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1
obtenido: 14ea157628cbfbef15fa776a03338602 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1
medir: `bash /tmp/tmp.cWeFYfm9sZ/aviso.sh /tmp/tmp.cWeFYfm9sZ`
esperado: 2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1
obtenido: 2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1
medir: `bash /tmp/tmp.cWeFYfm9sZ/privacidad.sh /tmp/tmp.cWeFYfm9sZ/priv`
esperado: rut_codigo=0 raya=1 rutas_codigo=0
obtenido: rut_codigo=0 raya=1 rutas_codigo=0
Premisas de §1: `main` = `origin/main` = `ac21ec3`, sin stash, un worktree, `sesion_abierta: true`, remoto `origin` correcto: medidas (paso 6). Árbol con una sola ruta sin seguimiento fuera del expediente (registro de errores de la sesión 36): medida (paso 6). `<H0>` difiere de `84930c0` solo en el expediente `20261216_slep_dc1_cartera` y el índice: medida (paso 6). Seis parquet en `40_salidas/intermedios/`: medida (H4); `40_salidas/trayectorias.html` de la misma corrida: se mide en T2 (paso 2). R 4.5.2 con biblioteca global: medida (H2); aviso de `fs` en `run_all()`: se mide en T2. Paso 31 con reglas por prefijo y 3 `warning(`: se mide en T1 (calibración) y en FASE R (f). Nueve insumos de categoría con etiquetas de la lista cerrada: se mide en T2. Simulación del parche en el clon: se mide en T1 y T2. `docs/index.html` cambia solo en la fecha y `docs/trayectorias.html` no cambia: se mide en T2. La traducción nueva no altera la categoría ni el motivo: se mide en T2 (🔒1). Año del sistema 2026: medido (H5).
Rama de H5 que aplicó: ninguna (paquetes TRUE, año 2026).
- Estado: completada
- Commits: 5b4793c docs(encargo): etiquetas de categoria en lista cerrada (sesion 36)
- Cambios sustantivos: encargo commiteado; piezas de §7 extraídas en `<TMP>` y `<A>` con sus md5; precondiciones y calibraciones H2 a H6 en verde.
- Verificación: las líneas `medir:`, `esperado:` y `obtenido:` de esta sección.
- Alcance: `arbol 0` antes y después del commit `docs(encargo)`.
- Regresión: ninguno (no aplica en FASE 0).
- Subagentes: sin subagentes.
- Bugs: ninguno.
- Decisiones autónomas: la primera medición de H3 se pre-registró en la misma escritura que creó el log, y no en una edición aparte (alternativa descartada: una edición separada; reversible, sin efecto en el orden comando-esperado-obtenido).
- Errores propios: EP-01 (primer tramo de la lectura previa de 874 líneas, sin `limit=200`); EP-02 (testigo escrito, leído y editado en una sola tanda de llamadas dependientes); EP-03 (edición de la ficha y `<MEDIR>` de `arbol.sh` en una misma tanda).
- Defectos del encargo: ninguno.
- Fricciones de entorno: ninguno.
- Intervenciones humanas:
  - 2026-12-17T10:14:48-03:00 modo automático de permisos (titular disponible; conteo de aprobaciones no observable)
- Desviaciones: el entorno inyecta una sección de instrucciones de memoria persistente y el contexto de git y de la cuenta en el prompt de sistema (no es falta a §0.3; se declara y no se sigue).
- Dudas: ninguno.
dato: fin 2026-12-17T10:14:48-03:00

### FASE 1: T1, traducción de etiquetas, validaciones, auditoría, pruebas y decisión
dato: inicio 2026-12-17T10:15:04-03:00
medir: `git apply --check /tmp/tmp.cWeFYfm9sZ/e22.patch; echo "rc $?"`
esperado: rc 0
obtenido: rc 0
medir: `bash /tmp/tmp.cWeFYfm9sZ/anclas.sh`
esperado: 652f40c5a51e1810a0f9d43f37d07a37 / 81dace3670eaeabb8ecc76f77b2e7386 / 8d970d0820118c3399d3e9ee5b67abf4 / d38ac357745edab6ccf3cd11c9c2e08c / c966b90c8bd172d9a54e96f0e0217095 / def7d75bfbaa1178fd548fbb674e6295 / 8e2f27c2b80cf8fb15e10963cdfcbbea / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81 / 87e25ae077deb1045dcc088af3915517 / ea9f514aaf1e4cdf0f4fee7241ecc4c4
obtenido: 652f40c5a51e1810a0f9d43f37d07a37 / 81dace3670eaeabb8ecc76f77b2e7386 / 8d970d0820118c3399d3e9ee5b67abf4 / d38ac357745edab6ccf3cd11c9c2e08c / c966b90c8bd172d9a54e96f0e0217095 / def7d75bfbaa1178fd548fbb674e6295 / 8e2f27c2b80cf8fb15e10963cdfcbbea / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81 / 87e25ae077deb1045dcc088af3915517 / ea9f514aaf1e4cdf0f4fee7241ecc4c4
medir: `bash /tmp/tmp.cWeFYfm9sZ/parse.sh`
esperado: parse_ok
obtenido: parse_ok
medir: `bash /tmp/tmp.cWeFYfm9sZ/aviso.sh /tmp/tmp.cWeFYfm9sZ`
esperado: 2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1
obtenido: 2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1
medir: `bash /tmp/tmp.cWeFYfm9sZ/pruebas22.sh /tmp/tmp.cWeFYfm9sZ`
esperado: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
obtenido: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
medir: `bash /tmp/tmp.cWeFYfm9sZ/calib22.sh /tmp/tmp.cWeFYfm9sZ 5b4793c`
esperado: cat_vieja_lineas 17 / categoria_vieja_rc 1 / Error: Caso [SIN CATEGORÍA POR TAMAÑO]: esperado s/i / baja_matricula, obtenido SIN CATEGORÍA POR TAMAÑO / NA. / f3_vieja_rc 1 / Error: F3 con 2 celda(s) nacional(es) en 0: FALLA (2 discrepancias).
obtenido: cat_vieja_lineas 17 / categoria_vieja_rc 1 / Error: Caso [SIN CATEGORÍA POR TAMAÑO]: esperado s/i / baja_matricula, obtenido SIN CATEGORÍA POR TAMAÑO / NA. / f3_vieja_rc 1 / Error: F3 con 2 celda(s) nacional(es) en 0: FALLA (2 discrepancias).
medir: `bash /tmp/tmp.cWeFYfm9sZ/arbol.sh | head -1`
esperado: arbol 6
obtenido: arbol 6
medir: `md5sum 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md`
esperado: 7c9d4b9b1c73f151dc6f668b150480f9 *50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md
obtenido: 7c9d4b9b1c73f151dc6f668b150480f9 *50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md
medir: `git diff --cached --name-status --no-renames`
esperado: A	10_utils/10_categoria.R / M	30_procesamiento/31_leer_normalizar.R / A	50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md / M	tests/auditar_cifras.R / A	tests/test_auditoria_f3.R / A	tests/test_categoria.R
obtenido: A	10_utils/10_categoria.R / M	30_procesamiento/31_leer_normalizar.R / A	50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md / M	tests/auditar_cifras.R / A	tests/test_auditoria_f3.R / A	tests/test_categoria.R
medir: `bash /tmp/tmp.cWeFYfm9sZ/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
dato: paso 2, `git apply /tmp/tmp.cWeFYfm9sZ/e22.patch` sin salida (sin pre-registro, §0.4; su efecto lo mide `anclas.sh`)
dato: `bash arbol.sh` (lista completa, comando simple): arbol 6 / M 30_procesamiento/31_leer_normalizar.R / M tests/auditar_cifras.R / ?? 10_utils/10_categoria.R / ?? 50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md / ?? tests/test_auditoria_f3.R / ?? tests/test_categoria.R (exactamente lo que toca T1)
dato: lectura de nombres de personas (POLITICA §3 B-P) sobre `git diff --cached --no-renames -U0`, en una sola llamada: sin nombres de personas
comando: git commit -m "feat(categoria): lista cerrada de etiquetas y validaciones que detienen (#22)" -- 10_utils/10_categoria.R 30_procesamiento/31_leer_normalizar.R tests/auditar_cifras.R tests/test_categoria.R tests/test_auditoria_f3.R 50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md
esperado: [main <hash>] feat(categoria): lista cerrada de etiquetas y validaciones que detienen (#22)
obtenido: [main 6fab648] feat(categoria): lista cerrada de etiquetas y validaciones que detienen (#22) (escrito después: FASE 1)
dato: hash_t1 = 6fab648
medir: `git diff --no-renames --name-only 5b4793c HEAD -- docs`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.cWeFYfm9sZ/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.cWeFYfm9sZ/atrib.sh ac21ec3 HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.cWeFYfm9sZ/alcance.sh 5b4793c HEAD 50_documentacion/encargos/202612/20261217_etiquetas_categoria/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 5b4793c HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32`
esperado: 14ea157628cbfbef15fa776a03338602 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1
obtenido: 14ea157628cbfbef15fa776a03338602 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1
medir: `bash /tmp/tmp.cWeFYfm9sZ/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
- Estado: completada
- Commits: 6fab648 feat(categoria): lista cerrada de etiquetas y validaciones que detienen (#22)
- Cambios sustantivos: parche de §7 aplicado: `10_utils/10_categoria.R` (nuevo), paso 31 que lo usa con 6.1 a 6.3 en `stop`, F3 corregida en `tests/auditar_cifras.R`, `tests/test_categoria.R` y `tests/test_auditoria_f3.R` (nuevos) y la decisión del 2026-12-17.
- Verificación: `anclas.sh` con los seis md5 «después (T1)» y los cinco de `<H0>`; `pruebas22.sh` en verde (22 reconocidas + 7 detenidas; F3 con 2 celdas en 0 y la plantada detectada); `calib22.sh` en rojo con el código de `<H0>` (las dos con código 1 y las líneas `Error` literales del encargo).
- Alcance: `arbol 6` antes del `git add` (las seis rutas de T1) y `arbol 0` después del commit; 🔒5 `fuera 0`.
- Regresión: `parse.sh` → `parse_ok`; `aviso.sh` → igual a FASE 0; 🔒1 (vacío), 🔒2, 🔒3, 🔒6 (vacío) y 🔒8 en PASA.
- Subagentes: sin subagentes.
- Bugs: ninguno.
- Decisiones autónomas: ninguno.
- Errores propios: ninguno.
- Defectos del encargo: ninguno.
- Fricciones de entorno: ninguno.
- Intervenciones humanas: ninguno.
- Desviaciones: ninguno.
- Dudas: ninguno.
dato: fin 2026-12-17T10:16:30-03:00

### FASE 2: T2, regeneración, verificación y commit del motor
dato: inicio 2026-12-17T10:16:43-03:00
medir: `md5sum /tmp/tmp.cWeFYfm9sZ/ref.html /tmp/tmp.cWeFYfm9sZ/viejo.html /tmp/tmp.cWeFYfm9sZ/tray_ref.html | cut -c1-32`
esperado: 87e25ae077deb1045dcc088af3915517 / a89e47e09499022a2d2ac121b63796fd / ea9f514aaf1e4cdf0f4fee7241ecc4c4
obtenido: 87e25ae077deb1045dcc088af3915517 / a89e47e09499022a2d2ac121b63796fd / ea9f514aaf1e4cdf0f4fee7241ecc4c4
medir: `bash /tmp/tmp.cWeFYfm9sZ/slep.sh /tmp/tmp.cWeFYfm9sZ /tmp/tmp.cWeFYfm9sZ/ref.html /tmp/tmp.cWeFYfm9sZ/ref.html`
esperado: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
obtenido: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.cWeFYfm9sZ/slep.sh /tmp/tmp.cWeFYfm9sZ /tmp/tmp.cWeFYfm9sZ/viejo.html /tmp/tmp.cWeFYfm9sZ/ref.html`
esperado: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 45 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0
obtenido: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 45 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.cWeFYfm9sZ/slep.sh /tmp/tmp.cWeFYfm9sZ /tmp/tmp.cWeFYfm9sZ/ref.html /tmp/tmp.cWeFYfm9sZ/viejo.html`
esperado: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas distintas | rbd nuevos 720 | agregadas 3057 de slep nuevo 720 / territorial previas identicas | agregadas 260 de slep nuevo 252 / sin_vigente previas identicas | agregadas 67 de slep nuevo 65
obtenido: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas distintas | rbd nuevos 720 | agregadas 3057 de slep nuevo 720 / territorial previas identicas | agregadas 260 de slep nuevo 252 / sin_vigente previas identicas | agregadas 67 de slep nuevo 65
medir: `bash /tmp/tmp.cWeFYfm9sZ/trayv.sh /tmp/tmp.cWeFYfm9sZ /tmp/tmp.cWeFYfm9sZ/tray_ref.html /tmp/tmp.cWeFYfm9sZ/tray_ref.html`
esperado: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.cWeFYfm9sZ/trayv.sh /tmp/tmp.cWeFYfm9sZ /tmp/tmp.cWeFYfm9sZ/tray_plantado.html /tmp/tmp.cWeFYfm9sZ/tray_ref.html`
esperado: resto distinto: anios / sleps 45 -> 45 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto distinto: anios / sleps 45 -> 45 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.cWeFYfm9sZ/tray.sh /tmp/tmp.cWeFYfm9sZ`
esperado: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
obtenido: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
medir: `bash /tmp/tmp.cWeFYfm9sZ/pipeline.sh /tmp/tmp.cWeFYfm9sZ`
esperado: rc 0 / ok_pasos 5 / avisos 1 / anio_en_curso 0 / OK: 45 SLEPs - 216 comunas - 3057 establecimientos. / Incluye 19 SLEP(s) con traspaso prospectivo 2026 a 2027 (RBDs municipales). / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026) / 35_generar_trayectorias.R: OK. SLEP 45 (filas 317), referente 7 filas, anios 2016 2017 2018 2019 2026, region inicial 5 (8 SLEP)
obtenido: rc 0 / ok_pasos 5 / avisos 1 / anio_en_curso 0 / OK: 45 SLEPs - 216 comunas - 3057 establecimientos. / Incluye 19 SLEP(s) con traspaso prospectivo 2026 a 2027 (RBDs municipales). / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026) / 35_generar_trayectorias.R: OK. SLEP 45 (filas 317), referente 7 filas, anios 2016 2017 2018 2019 2026, region inicial 5 (8 SLEP)
medir: `bash /tmp/tmp.cWeFYfm9sZ/slep.sh /tmp/tmp.cWeFYfm9sZ docs/index.html /tmp/tmp.cWeFYfm9sZ/ref.html`
esperado: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
obtenido: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.cWeFYfm9sZ/trayv.sh /tmp/tmp.cWeFYfm9sZ docs/trayectorias.html /tmp/tmp.cWeFYfm9sZ/tray_ref.html`
esperado: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.cWeFYfm9sZ/conjunto.sh /tmp/tmp.cWeFYfm9sZ`
esperado: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
obtenido: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
medir: `bash /tmp/tmp.cWeFYfm9sZ/pruebas.sh /tmp/tmp.cWeFYfm9sZ`
esperado: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
obtenido: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
medir: `bash /tmp/tmp.cWeFYfm9sZ/alertas.sh /tmp/tmp.cWeFYfm9sZ`
esperado: alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===
obtenido: alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===
medir: `bash /tmp/tmp.cWeFYfm9sZ/cobertura.sh /tmp/tmp.cWeFYfm9sZ`
esperado: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===
obtenido: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===
medir: `bash /tmp/tmp.cWeFYfm9sZ/tray.sh /tmp/tmp.cWeFYfm9sZ`
esperado: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
obtenido: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
medir: `bash /tmp/tmp.cWeFYfm9sZ/pruebas22.sh /tmp/tmp.cWeFYfm9sZ`
esperado: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
obtenido: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
medir: `git status --porcelain --no-renames --untracked-files=all -- docs 40_salidas tests`
esperado:  M docs/index.html
obtenido:  M docs/index.html
medir: `bash /tmp/tmp.cWeFYfm9sZ/arbol.sh | head -1`
esperado: arbol 1
obtenido: arbol 1
medir: `md5sum 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md`
esperado: 7c9d4b9b1c73f151dc6f668b150480f9 *50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md
obtenido: 7c9d4b9b1c73f151dc6f668b150480f9 *50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md
medir: `git diff --cached --name-status --no-renames`
esperado: M	docs/index.html
obtenido: M	docs/index.html
medir: `bash /tmp/tmp.cWeFYfm9sZ/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
dato: paso 1, `git show` de las tres referencias a `<TMP>` (`ref.html`, `viejo.html`, `tray_ref.html`), cada uno en su tanda, sin salida
dato: paso 2, `tray_plantado.html` escrito con el `sed` del encargo, sin salida
dato: paso 3, `grep -iE -A1 "warning|advertencia|aviso" <TMP>/run_all.txt` (comando simple): Aviso: / package 'fs' was built under R version 4.5.3 (el aviso esperado; ninguna rama aplicó)
dato: `bash arbol.sh` (lista completa, comando simple): arbol 1 / M docs/index.html (exactamente lo que toca T2; `docs/trayectorias.html` sin cambio, la rama del paso 6 no aplicó)
dato: lectura de nombres de personas: no aplica en T2 (`docs/index.html` es un HTML generado cuyo contenido cubre 🔒1)
comando: git commit -m "deploy(motor): regenera el motor con la lista cerrada de etiquetas (#22)" -- docs/index.html
esperado: [main <hash>] deploy(motor): regenera el motor con la lista cerrada de etiquetas (#22)
obtenido: [main fff24d3] deploy(motor): regenera el motor con la lista cerrada de etiquetas (#22) (escrito después: FASE 2)
dato: hash_t2 = fff24d3
medir: `bash /tmp/tmp.cWeFYfm9sZ/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.cWeFYfm9sZ/atrib.sh ac21ec3 HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.cWeFYfm9sZ/alcance.sh 5b4793c HEAD 50_documentacion/encargos/202612/20261217_etiquetas_categoria/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 5b4793c HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32`
esperado: 14ea157628cbfbef15fa776a03338602 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1
obtenido: 14ea157628cbfbef15fa776a03338602 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1
medir: `bash /tmp/tmp.cWeFYfm9sZ/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
- Estado: completada
- Commits: fff24d3 deploy(motor): regenera el motor con la lista cerrada de etiquetas (#22)
- Cambios sustantivos: `run_all()` con el código de T1 (rc 0, 5 pasos OK, solo el aviso de `fs`); `docs/index.html` regenerado y commiteado; `docs/trayectorias.html` reescrito con los mismos bytes.
- Verificación: 🔒1 motor `resto identico / sleps 45 -> 45 | ... previas identicas | rbd nuevos 0 | agregadas 0 ...`; vista `resto identico ... referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266`; conjunto `sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97`; las cinco calibraciones de 🔒1 y la de `tray.sh` antes del pipeline en verde.
- Alcance: `arbol 1` (` M docs/index.html`) antes del `git add` y `arbol 0` después del commit; 🔒5 `fuera 0`.
- Regresión: 🔒7, las cinco pruebas del paso 5 en verde; 🔒2, 🔒3, 🔒6 (vacío) y 🔒8 en PASA después del commit.
- Subagentes: sin subagentes.
- Bugs: ninguno.
- Decisiones autónomas: 🔒1 se midió una sola vez, en el paso 4, sobre el `docs/index.html` del disco antes del commit, y no se repitió después del commit (§6.3: «medidos una sola vez»; alternativa descartada: repetir las tres mediciones después del commit; reversible, FASE R (a) y (e) la re-derivan sobre el blob commiteado).
- Errores propios: EP-04 (una edición del log falló por ancla repetida y se rehízo con un ancla más larga; sin efecto en el log).
- Defectos del encargo: ninguno.
- Fricciones de entorno: ninguno.
- Intervenciones humanas: ninguno.
- Desviaciones: ninguno.
- Dudas: ninguno.
dato: fin 2026-12-17T10:19:12-03:00

### FASE R: auditoría y reparación
dato: inicio 2026-12-17T10:19:46-03:00
Inventario (antes de auditar; copia en `<A>/50_r_inventario.txt`): R-01 §0.3 (lista de llamadas); R-02 arranque sin shell antes de `mktemp`; R-03 disciplina de tandas; R-04 md5 de `10_utils/10_categoria.R` en HEAD; R-05 md5 de `31_leer_normalizar.R` en HEAD; R-06 decisión versionada; R-07 6.1 a 6.3 en `stop` (9 y 0); R-08 texto instalado coherente (diff por archivo); R-09 asuntos de los commits; R-10 🔒1 motor sobre el blob; R-11 🔒1 vista sobre el blob; R-12 🔒1 conjunto D-C1; R-13 🔒2; R-14 🔒3; R-15 🔒4 (líneas previas a cada commit); R-16 🔒5; R-17 🔒6; R-18 🔒7; R-19 🔒8; R-20 alcance global y md5 del encargo; R-21 `parse_ok`; R-22 cifras del pipeline (vía R-10 y R-18); R-23 calibración de las pruebas nuevas; R-24 control positivo de las sondas.
medir: `bash /tmp/tmp.cWeFYfm9sZ/slep.sh /tmp/tmp.cWeFYfm9sZ /tmp/tmp.cWeFYfm9sZ/publicado.html /tmp/tmp.cWeFYfm9sZ/ref.html`
esperado: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
obtenido: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
medir: `git cat-file -t HEAD:50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md`
esperado: blob
obtenido: blob
medir: `git show HEAD:10_utils/10_categoria.R | md5sum | cut -c1-32`
esperado: 652f40c5a51e1810a0f9d43f37d07a37
obtenido: 652f40c5a51e1810a0f9d43f37d07a37
medir: `git show HEAD:30_procesamiento/31_leer_normalizar.R | md5sum | cut -c1-32`
esperado: 81dace3670eaeabb8ecc76f77b2e7386
obtenido: 81dace3670eaeabb8ecc76f77b2e7386
medir: `git log --format=%s 5b4793c..HEAD`
esperado: deploy(motor): regenera el motor con la lista cerrada de etiquetas (#22) / feat(categoria): lista cerrada de etiquetas y validaciones que detienen (#22)
obtenido: deploy(motor): regenera el motor con la lista cerrada de etiquetas (#22) / feat(categoria): lista cerrada de etiquetas y validaciones que detienen (#22)
medir: `bash /tmp/tmp.cWeFYfm9sZ/trayv.sh /tmp/tmp.cWeFYfm9sZ /tmp/tmp.cWeFYfm9sZ/tray_publicado.html /tmp/tmp.cWeFYfm9sZ/tray_ref.html`
esperado: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `git grep -c -F "stop(sprintf" HEAD -- 30_procesamiento/31_leer_normalizar.R`
esperado: HEAD:30_procesamiento/31_leer_normalizar.R:9
obtenido: HEAD:30_procesamiento/31_leer_normalizar.R:9
medir: `git grep -c -F "warning(" HEAD -- 30_procesamiento/31_leer_normalizar.R`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.cWeFYfm9sZ/conjunto.sh /tmp/tmp.cWeFYfm9sZ`
esperado: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
obtenido: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
medir: `bash /tmp/tmp.cWeFYfm9sZ/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.cWeFYfm9sZ/atrib.sh ac21ec3 HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.cWeFYfm9sZ/alcance.sh 5b4793c HEAD 50_documentacion/encargos/202612/20261217_etiquetas_categoria/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 5b4793c HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32`
esperado: 14ea157628cbfbef15fa776a03338602 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1
obtenido: 14ea157628cbfbef15fa776a03338602 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1
medir: `bash /tmp/tmp.cWeFYfm9sZ/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
medir: `md5sum 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md`
esperado: 7c9d4b9b1c73f151dc6f668b150480f9 *50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md
obtenido: 7c9d4b9b1c73f151dc6f668b150480f9 *50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md
medir: `bash /tmp/tmp.cWeFYfm9sZ/parse.sh`
esperado: parse_ok
obtenido: parse_ok
medir: `bash /tmp/tmp.cWeFYfm9sZ/pruebas.sh /tmp/tmp.cWeFYfm9sZ`
esperado: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
obtenido: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
medir: `bash /tmp/tmp.cWeFYfm9sZ/alertas.sh /tmp/tmp.cWeFYfm9sZ`
esperado: alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===
obtenido: alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===
medir: `bash /tmp/tmp.cWeFYfm9sZ/cobertura.sh /tmp/tmp.cWeFYfm9sZ`
esperado: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===
obtenido: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===
medir: `bash /tmp/tmp.cWeFYfm9sZ/tray.sh /tmp/tmp.cWeFYfm9sZ`
esperado: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
obtenido: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
medir: `bash /tmp/tmp.cWeFYfm9sZ/pruebas22.sh /tmp/tmp.cWeFYfm9sZ`
esperado: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
obtenido: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
medir: `bash /tmp/tmp.cWeFYfm9sZ/atrib.sh plantado /tmp/tmp.cWeFYfm9sZ/atrib_plantado.txt`
esperado: atribucion 1
obtenido: atribucion 1
medir: `bash /tmp/tmp.cWeFYfm9sZ/staged.sh plantado /tmp/tmp.cWeFYfm9sZ/staged_plantado.txt`
esperado: rut 1 atribucion 1
obtenido: rut 1 atribucion 1
medir: `bash /tmp/tmp.cWeFYfm9sZ/alcance.sh ce65caa c5a1b16 50_documentacion/encargos/202612/20261217_etiquetas_categoria/anexos/50_0_alcance.txt | head -1`
esperado: fuera 18
obtenido: fuera 18
medir: `bash /tmp/tmp.cWeFYfm9sZ/slep.sh /tmp/tmp.cWeFYfm9sZ /tmp/tmp.cWeFYfm9sZ/viejo.html /tmp/tmp.cWeFYfm9sZ/ref.html`
esperado: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 45 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0
obtenido: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 45 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.cWeFYfm9sZ/slep.sh /tmp/tmp.cWeFYfm9sZ /tmp/tmp.cWeFYfm9sZ/ref.html /tmp/tmp.cWeFYfm9sZ/viejo.html`
esperado: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas distintas | rbd nuevos 720 | agregadas 3057 de slep nuevo 720 / territorial previas identicas | agregadas 260 de slep nuevo 252 / sin_vigente previas identicas | agregadas 67 de slep nuevo 65
obtenido: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas distintas | rbd nuevos 720 | agregadas 3057 de slep nuevo 720 / territorial previas identicas | agregadas 260 de slep nuevo 252 / sin_vigente previas identicas | agregadas 67 de slep nuevo 65
medir: `bash /tmp/tmp.cWeFYfm9sZ/trayv.sh /tmp/tmp.cWeFYfm9sZ /tmp/tmp.cWeFYfm9sZ/tray_plantado.html /tmp/tmp.cWeFYfm9sZ/tray_ref.html`
esperado: resto distinto: anios / sleps 45 -> 45 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto distinto: anios / sleps 45 -> 45 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.cWeFYfm9sZ/calib22.sh /tmp/tmp.cWeFYfm9sZ 5b4793c`
esperado: cat_vieja_lineas 17 / categoria_vieja_rc 1 / Error: Caso [SIN CATEGORÍA POR TAMAÑO]: esperado s/i / baja_matricula, obtenido SIN CATEGORÍA POR TAMAÑO / NA. / f3_vieja_rc 1 / Error: F3 con 2 celda(s) nacional(es) en 0: FALLA (2 discrepancias).
obtenido: cat_vieja_lineas 17 / categoria_vieja_rc 1 / Error: Caso [SIN CATEGORÍA POR TAMAÑO]: esperado s/i / baja_matricula, obtenido SIN CATEGORÍA POR TAMAÑO / NA. / f3_vieja_rc 1 / Error: F3 con 2 celda(s) nacional(es) en 0: FALLA (2 discrepancias).
dato: paso 2, `publicado.html` y `tray_publicado.html` escritos con `git show HEAD:...` (autorización 3), cada uno en su tanda
dato: paso 2, filas de texto: releídos los diffs de los seis archivos de T1 contra `5b4793c`, una llamada por archivo, más una llamada `git diff --stat` de los cuatro archivos nuevos (lectura adicional, sin efecto): los textos instalados no contradicen el resto de sus archivos ni sus reglas; la lista `ETIQUETAS_CATEGORIA` tiene las diez etiquetas de la decisión, con sus categorías y motivos; 6.1 a 6.3 pasan de `warning` a `stop` y 6.2 imprime la muestra antes de detenerse; F3 cambia solo el valor de reemplazo de `n_ee_C` (de -1 a 0).
dato: R-01 (autoinforme §0.3): repasada la lista de llamadas, ningún archivo fuera del repositorio ni de `<TMP>` leído o escrito por iniciativa propia (el kit solo por la autorización 2; las escrituras con la herramienta de archivos fuera del repositorio fueron en `<TMPW>`); ningún `.R` ni `.sh` que una fase no ordene: PASA.
dato: R-02 (arranque): antes de la llamada de `mktemp`, solo la lectura del encargo con la herramienta de lectura, sin la shell: PASA (el primer tramo sin `limit=200` es A-01).
dato: R-03 (tandas): ninguna tanda con dos `<MEDIR>`; dos tandas fuera de forma (A-02 y A-03).
dato: R-15 (🔒4): `rut 0 atribucion 0` antes de los commits `docs(encargo)`, T1 y T2 (líneas de FASE 0, FASE 1 y FASE 2): PASA.
dato: R-22: cifras del pipeline re-derivadas por el payload idéntico (R-10) y las pruebas (R-18): PASA.
Panel adversarial: no aplica (subagentes 0, por contrato).
Control positivo (paso 6): (a) a (g) dispararon como se esperaba.

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| A-01 | R-02: lectura previa en tramos de 200 líneas | repaso de las llamadas de lectura | cinco tramos de 200 o menos | primer tramo de 874 líneas (EP-01) | ADVIERTE | registrar | ninguno | no aplica |
| A-02 | R-03: una llamada por tanda | repaso de la lista de llamadas | testigo escrito, leído y editado en tandas sucesivas | las tres en una tanda (EP-02) | ADVIERTE | registrar | ninguno | no aplica |
| A-03 | R-03: ninguna edición del log en la tanda de un `<MEDIR>` | repaso de la lista de llamadas | tandas separadas | edición de `hash_inicial` en la ficha y `<MEDIR>` de `arbol.sh` en una tanda (EP-03) | ADVIERTE | registrar | ninguno | no aplica |
| A-04 | R-08: el texto instalado no contradice las reglas del proyecto | `git diff --no-renames 5b4793c HEAD -- 10_utils/10_categoria.R` | dependencias declaradas | `clave_etiqueta()` usa `stringi::`, que no está en la lista de paquetes de `entorno.sh` ni se instala explícitamente (llega como dependencia de `stringr`; riesgo no medible aquí) | ADVIERTE | registrar como pendiente; no se edita el código instalado | ninguno | no aplica |
| A-05 | R-08: la prueba de F3 cubre la regla nueva | `git diff --no-renames 5b4793c HEAD -- tests/test_auditoria_f3.R` | un caso de una fila del paso 32 con EE y sin par en el recálculo | la discrepancia plantada suma un EE a una celda con par; el caso «A con EE y C ausente» no tiene prueba propia (la lógica lo marca: `dif = n_ee_A`) | ADVIERTE | registrar como pendiente | ninguno | no aplica |

Veredicto global: APROBADO CON ADVERTENCIAS (B/R/A = 0/0/5; reparados 0; abiertos 0 BLOQUEA y 0 REPARA).
- Estado: completada
- Commits: ninguno
- Cambios sustantivos: ninguno (auditoría sin reparaciones).
- Verificación: las líneas `medir:`, `esperado:` y `obtenido:` de esta sección.
- Alcance: `arbol 0`; 🔒5 `fuera 0`; md5 del encargo igual al de FASE 0.
- Regresión: `parse_ok`; 🔒7, las cinco pruebas en verde.
- Subagentes: sin subagentes.
- Bugs: ninguno.
- Decisiones autónomas: ninguno.
- Errores propios: ninguno nuevo en esta fase.
- Defectos del encargo: ninguno.
- Fricciones de entorno: ninguno.
- Intervenciones humanas: ninguno.
- Desviaciones: ninguno.
- Dudas: ninguno.
dato: fin de FASE R 2026-12-17T10:22:42-03:00
medir: `bash /tmp/tmp.cWeFYfm9sZ/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
dato: fin 2026-12-17T10:23:32-03:00
dato: hash_final = fff24d3

## Cierre
1. Resumen: T1 instaló el parche de §7 (lista cerrada de diez etiquetas en `10_utils/10_categoria.R`, paso 31 con 6.1 a 6.3 en `stop`, F3 corregida, dos pruebas nuevas y la decisión del 2026-12-17); T2 regeneró el motor con `run_all()` y commiteó `docs/index.html`; el payload del motor, la vista de trayectorias y el conjunto D-C1 quedaron idénticos a los de `<H0>`; FASE R: APROBADO CON ADVERTENCIAS (0/0/5). Sin push.
2. Inventario de commits: (`git log 5b4793c..HEAD --oneline`)
   - fff24d3 deploy(motor): regenera el motor con la lista cerrada de etiquetas (#22) (FASE 2, T2)
   - 6fab648 feat(categoria): lista cerrada de etiquetas y validaciones que detienen (#22) (FASE 1, T1)
   - 5b4793c docs(encargo): etiquetas de categoria en lista cerrada (sesion 36) (FASE 0, `hash_inicial`, fuera del rango)
3. Auditoría de FASE R: tabla en `### FASE R: auditoría y reparación` (A-01 a A-05, todas ADVIERTE); veredicto APROBADO CON ADVERTENCIAS.
4. Verificación de invariantes:
- 🔒1 Ninguna cifra publicada cambia: PASA
- 🔒2 Segunda señal y paleta intactas: PASA
- 🔒3 Sin atribución a la herramienta: PASA
- 🔒4 Privacidad de lo que entra: PASA
- 🔒5 Nada fuera del alcance: PASA
- 🔒6 Datos versionados intactos: PASA
- 🔒7 Cifras y pruebas: PASA
- 🔒8 Interfaz sin cambio de forma: PASA
5. Decisiones del titular registradas: D36-10 (#22 parte 1, con especial rigor); D36-11 (6.1 a 6.3 detienen; sin regla para «Sin categoría» sin motivo); D36-6 (R 4.5.2 con biblioteca global); sin push; comandos para el titular en PowerShell; pipeline a cargo de Claude Code dentro de este encargo. Ninguna decisión nueva durante la corrida.
6. Estado de cifras: payload del motor idéntico al de `<H0>` (`resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0`, también sobre el blob commiteado); vista idéntica (`resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266`); conjunto D-C1 sin cambio (`sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97`); datos versionados intactos (🔒6 vacío); auditoría F1 a F4 y spot-check, alertas, cobertura vacía, trayectorias y las dos nuevas en verde (🔒7); las dos nuevas en rojo con el código de `<H0>` (`categoria_vieja_rc 1`, `f3_vieja_rc 1`). Sin nombres de establecimientos.
7. Dudas y pendientes consolidados: ninguna duda abierta; 0 BLOQUEA y 0 REPARA abiertos. Pendientes para el traspaso: segunda parte del #22: cotejar la base nacional 2026 con los archivos de la DEP cargando `10_utils/10_categoria.R`, cuando la Agencia publique la base; una etiqueta nueva de la Agencia entra a `ETIQUETAS_CATEGORIA` solo con su equivalencia medida y la decisión del titular; las validaciones 6.1 a 6.3 del paso 31 no tienen prueba propia con un caso plantado: su cambio de `warning` a `stop` se revisó en el diff (FASE R paso 2); 6.1 queda como defensa redundante, porque la lista cerrada solo devuelve categorías del universo; `stringi` (usado por `clave_etiqueta()`) no figura en la lista de paquetes que se verifica o instala (A-04); F3 no tiene un caso plantado de una fila del paso 32 con EE sin par en el recálculo (A-05).
8. Registro de errores:

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | lectura_agrupada | FASE 0 | «la lectura previa pasa siempre `limit=200`» (§0.4) | el primer tramo de lectura del encargo salió sin `limit` (874 líneas, cortado por el tope de la herramienta) | primer tramo con `offset=1` y `limit=200` | ninguno | no_aplica | otro | primera llamada de la sesión, antes de fijar la disciplina de tramos | ninguna |
| EP-02 | ejecucion | otro | FASE 0 | «Una llamada por tanda, siempre» (§0.4) | escritura, lectura y edición del testigo en una sola tanda, dependientes entre sí | tres tandas sucesivas | ninguno | no_aplica | otro | tres llamadas de herramienta de archivos encadenadas | ninguna |
| EP-03 | ejecucion | medicion_en_tanda | FASE 0 | «ninguna edición del log en la tanda de un `<MEDIR>`» (§0.4) | la edición de `hash_inicial` en la ficha y el `<MEDIR>` de `arbol.sh` fueron en la misma tanda | dos tandas | ninguno | no_aplica | otro | edición de la ficha percibida como ajena al final del log | ninguna |
| EP-04 | ejecucion | edicion_del_log | FASE 2 | «la edición se ancla en las últimas líneas del archivo» (§0.4) | el cierre de T2 se ancló en un bloque repetido de T1 y la edición fue rechazada | ancla con la línea única `dato: hash_t2` | llamadas_extra 1 | no_aplica | otro | invariantes de cierre idénticos en T1 y T2 | ninguna |
| EP-05 | ejecucion | edicion_del_log | FASE R | «la edición se ancla en las últimas líneas del archivo» (§0.4) | el cierre de FASE R se ancló en la medición de `calib22.sh`, repetida desde T1, y la edición fue rechazada | ancla con la medición anterior, única | llamadas_extra 1 | no_aplica | otro | mediciones idénticas en T1 y FASE R | ninguna |
| DP-01 | protocolo | costo_desproporcionado | FASE R | «releyendo el diff de cada archivo de T1 contra su blob de partida, archivo por archivo» (§8.3 paso 2) | la relectura repitió el texto ya leído en la lectura B-P de T1 (mismos blobs: `7608584`, `e0c14de`, `40525ed`, `474c7ae`); ¿evitó un riesgo real en esta corrida? no | permitir citar la lectura de T1 cuando el blob es el mismo | llamadas_extra 6 | no_aplica | otro | sondeo del protocolo | la relectura por archivo puede apoyarse en la lectura B-P de T1 si el índice del blob coincide |
| DP-02 | protocolo | costo_desproporcionado | FASE R | «Regresión completa ... 🔒7 con sus cinco mediciones» (§8.3 paso 5) | entre el cierre de T2 y FASE R no hubo cambio en el repositorio, y FASE R repitió las cinco pruebas y 🔒2, 🔒3, 🔒5, 🔒6 y 🔒8 con el mismo resultado; ¿evitó un riesgo real en esta corrida? no | repetir solo si FASE R hizo una reparación | minutos 1 | no_aplica | otro | sondeo del protocolo | ninguna |

9. Notas para el revisor: mirar la lista `ETIQUETAS_CATEGORIA` contra la decisión del 2026-12-17; el diff de 6.1 a 6.3 (6.2 ahora imprime la muestra antes de detenerse); el cambio de F3 (`n_ee_C` ausente vale 0, `n_ee_A` ausente sigue en -1); la dependencia de `stringi` (A-04); que 🔒1 de T2 se midió una sola vez antes del commit y se re-derivó en FASE R sobre el blob.
10. Estado de cierre: commiteados en `main` el encargo (5b4793c), T1 (6fab648), T2 (fff24d3) y el log con sus anexos y el índice (`docs(log)`); sin push: lo publica el titular después de la evaluación. Queda al titular: el push y el borrado de `<TMP>`.
11. Calidad del encargo: ninguna fila de origen `encargo`.
12. Fricciones de entorno: ninguna fila de origen `entorno`.
13. Intervenciones y tiempos:
- intervencion: 2026-12-17T10:14:48-03:00 modo automático de permisos (titular disponible; conteo de aprobaciones no observable)
   - inicio 2026-12-17T10:10:56-03:00; fin 2026-12-17T10:23:32-03:00; duración 13 min; estimación sin base; suma de fases 11 min (FASE 0 4, FASE 1 1, FASE 2 2, FASE R 3, redondeadas sobre los segundos); compactaciones de contexto: 0.
medir: `test -f ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R; echo "rc $?"`
esperado: rc 0
obtenido: rc 0
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_log.md; echo "rc $?"`
esperado: valida 50_documentacion/encargos/202612/20261217_etiquetas_categoria / rc 0
obtenido: valida 50_documentacion/encargos/202612/20261217_etiquetas_categoria / rc 0
medir: `bash /tmp/tmp.cWeFYfm9sZ/privacidad.sh 50_documentacion/encargos/202612/20261217_etiquetas_categoria`
esperado: rut_codigo=1 raya=0 rutas_codigo=1
obtenido: rut_codigo=1 raya=0 rutas_codigo=1
dato: FASE L paso 6, lectura del log y de los anexos (`50_0_alcance.txt`, `50_0_entorno_esperado.txt`, `50_r_inventario.txt`): sin filas de datos ni nombres de personas (escrito después: FASE L)
dato: FASE L paso 7 (escrito después: FASE L; medido antes de escribir estas líneas): wc -c 61379 / wc -l 592 / head -1 `---` / fin_ok / `^### FASE` 4 / `^esperado:` 122 + `^- faltante: esperado de` 0 = `^obtenido:` 122 / `^## J` 1 / CR 0
dato: `medir.R --revisar` (escrito después: FASE L): esperado: 122 | medidos: 118 | sin_medir: 4 | escrito_despues: 4 | obtenido: 122 (código 1; los 4 `sin_medir` son las excepciones declaradas de §0.4: la primera medición de H3 y los commits `docs(encargo)`, T1 y T2)
dato: errores propios de FASE L: ninguno

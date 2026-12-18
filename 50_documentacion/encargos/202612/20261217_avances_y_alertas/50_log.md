---
expediente: 50_documentacion/encargos/202612/20261217_avances_y_alertas
repo: slep_categoria_desempeno
protocolo: "v1.16"
encargo_md5: "aaa66f424321e9ab1b53d372c54c1049"
origen: ninguno
inicio: 2026-12-18T09:21:54-03:00
fin: 2026-12-18T09:37:41-03:00
hash_inicial: "d65613a"
hash_final: "40522e2"
auditoria_redaccion: {nivel: 3, puntaje: 5, rondas: 3, bloquea: 0, corregir: 8, menor: 13, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 2, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 7, reparados: 0}
invariantes: {pasa: 8, total: 8}
errores_por_origen: {ejecucion: 10, encargo: 1, protocolo: 2, entorno: 2}
dudas_abiertas: 0
intervenciones_humanas: 1
compactaciones_contexto: {n: 1, fases: ["FASE R"]}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-5, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: sin_base, duracion_min: 16, espera_humana_min: no_medible, duracion_activa_min: 14, desvio_estimacion: no_medible}
push: "no"
---

# Log: pestaña «Avances y alertas» con avances, prioridades y la opción «Todos» (sesión 36)

- **Meta:** La pestaña Avances y alertas del motor queda instalada con el diseño aprobado; lo publicado solo cambia en el bloque `alertas`, con sus columnas previas idénticas.
- **Fecha:** 2026-12-18T09:21:54-03:00
- **Repo y rama:** slep_categoria_desempeno, `main`
- **EXPEDIENTE:** 50_documentacion/encargos/202612/20261217_avances_y_alertas; **ORIGEN:** ninguno
- **ENTORNO:** estación Windows (`estacion_windows`), bash de Git para Windows, R con la versión que mide H2 (FASE 0) y biblioteca global, raíz del repositorio, lanzamiento con herdr en modo automático de permisos.
- **EJECUCIÓN:** celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0. Orquestación real: secuencial (subagentes usados: 0, por contrato).
- **ESTIMACIÓN:** sin base (n < 5)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 5: C1, C2, C8); anexo al final del encargo
- FASE −1: no aplica (modo automático de permisos)
- **Grafo:** T1 (avances, prioridades, pestaña, prueba ampliada, README y decisión); T2 (regeneración, verificación y commit del motor) requiere T1; FASE R y FASE L fuera del grafo
- Sin subagentes.
- Topes: 3 intentos por bug; 2 ciclos de reparación en FASE R; 1 reintento por comando con causa transitoria.
- `<TMP>` y `<TMPW>`: medidos en FASE 0.

## J. Juicio
- Meta y resultado: instalar la pestaña «Avances y alertas» con el diseño aprobado, cambiando lo publicado solo en el bloque `alertas` con sus columnas previas idénticas → cumplida.
- Estado por tarea: T1 completada (872588a); T2 completada (40522e2).
- Commits: 2 en d65613a..40522e2 (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/7; reparados 0; abiertos 0 (ninguno).
- Auditoría de redacción: nivel 3 (puntaje 5); rondas 3; BLOQUEA/CORREGIR/MENOR = 0/8/13; MENOR abiertos 0.
- Invariantes: 8/8 PASA; FALLA: ninguno.
- Cifras críticas: payload idéntico al de `<H0>` salvo el bloque `alertas`, con sus columnas previas idénticas, 3/5/3 alertas por prioridad y 2/4/1 avances; vista idéntica; conjunto D-C1 sin cambio (evidencia: 🔒1); pruebas verdes; prueba ampliada en rojo con las reglas de `<H0>` sí.
- Decisiones autónomas de mayor riesgo: (1) leer los diffs grandes de T1 en tramos con `sed -n` en vez de abrir la salida que el arnés guardó fuera del repositorio (descartada: abrir ese archivo, fuera de §0.3); (2) medir 🔒1 en FASE R sobre el disco además de los blobs (descartada: dar el paso 3 por cubierto con los blobs). Ninguna irreversible.
- Desviaciones respecto del encargo: tandas con más de una llamada (EP-02 a EP-06 y EP-08, ADVIERTE A-01 a A-05) y una línea del log anexada con `cat >>` sin relectura con la herramienta de lectura (EP-07); ninguna cambió una medición.
- Calidad del encargo: 1 defecto (ambiguedad_interpretada); escapo_a: conformidad.
- Dudas abiertas: 0.
- Errores propios: 10 registrados; ninguno costó más de un turno (EP-01, EP-09 y EP-10, una llamada extra cada uno).
- Qué debe verificar el revisor por sí mismo: `git show --stat 872588a 40522e2`; las reglas de avances y de prioridad de `10_utils/10_alertas.R` contra la decisión del 2026-12-17; que el template commiteado sea el del parche (md5 `fc00daee2e3be6a8ef7d0dbf6d7b1055`, §3).
- No publicado / queda al usuario: sin push por contrato (lo publica el titular después de la evaluación).
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:16 (ficha; activa 14); compactaciones de contexto 1.

## Registro por fase

### FASE 0: arranque, log, punto de retorno y calibraciones

dato: inicio 2026-12-18T09:21:54-03:00
Excepción de pre-registro (§0.4): los pasos 1 a 3 corrieron antes de que existiera el log y no llevan `esperado:`; sus resultados van como `dato:`.
dato: directorio de trabajo = raíz del repositorio: sí (las dos primeras líneas de la llamada de `mktemp` son iguales)
dato: `<TMP>` creado bajo `/tmp/`: sí
dato: testigo escrito, leído y editado con las herramientas de archivos: sí
dato: mensaje de lanzamiento: Ejecuta el encargo 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md. / La primera llamada a la shell es la de mktemp. / Memoria automática de Claude Code: apagada. / Lanzado con herdr: modelo claude-opus-5-5, esfuerzo high, modo automático de permisos. Sin push.
dato: lectura previa: ninguna llamada a la shell antes de la llamada de `mktemp`. El encargo se leyó con la herramienta de lectura: una primera llamada sin `limit` que la herramienta rechazó por tamaño (sin devolver contenido) y luego 17 tramos con `limit=200` (líneas 1 a 3368, hasta el anexo de auditoría); varios tramos se pidieron juntos en una misma tanda (lecturas independientes).
H3, primera medición, con pre-registro a mano (segunda excepción de §0.4: `medir.R` aún no está verificado):
comando: bash -c 'for f in encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R; do git -C ../herramientas_dev hash-object $f; done'
esperado: 59c159066a5089c8710d45c25c9e32cc61829b46 / 076855cea5d65a8dab3434c60018ac0ed9d79654 / dc4ac165c37b72e80615df1b5916c15cb096a398 / fef0ed3ca3006d3a46386e68a053693e5743d20e
obtenido: 59c159066a5089c8710d45c25c9e32cc61829b46 / 076855cea5d65a8dab3434c60018ac0ed9d79654 / dc4ac165c37b72e80615df1b5916c15cb096a398 / fef0ed3ca3006d3a46386e68a053693e5743d20e (escrito después: FASE 0)
medir: `grep -c "$(printf "\r")" 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_log.md`
esperado: 0
obtenido: 0
medir: `grep -c "$(printf "\r")" 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md`
esperado: 0
obtenido: 0
medir: `md5sum /tmp/tmp.49QoGC2Adx/extraer.sh | cut -c1-32`
esperado: 80ce4a2231080fd94e2535622c1ed727
obtenido: 80ce4a2231080fd94e2535622c1ed727
medir: `for p in arbol.sh atrib.sh staged.sh alcance.sh privacidad.sh anclas.sh senal.sh entorno.sh esfuerzo.sh parse.sh aviso.sh; do bash /tmp/tmp.49QoGC2Adx/extraer.sh 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md $p /tmp/tmp.49QoGC2Adx/$p; done`
esperado: 7f924d6516aaae454a552e7478e2ac53 / b95575ba1b06327f9384b9ef02907061 / bc26e5d8fb908f66b551aca95745fb33 / 7f0d2c57725b0c673ec7e33fc0e9125b / c1c8e69a4fa624a3cde7c322ab683758 / 9f1f85e2b4eb8e8bc8923c6c573d2bd1 / 7dbb5e7600044b6748a4225db9d2fcf2 / 3ac884e5ff2b5311b96d9de65317402c / c504a4b4342626150619a0f0f51272f5 / 9304a52f9f2ba47c3673fa7babed05af / b53ed1cab4c44b104849eff3bdc3cce5
obtenido: 7f924d6516aaae454a552e7478e2ac53 / b95575ba1b06327f9384b9ef02907061 / bc26e5d8fb908f66b551aca95745fb33 / 7f0d2c57725b0c673ec7e33fc0e9125b / c1c8e69a4fa624a3cde7c322ab683758 / 9f1f85e2b4eb8e8bc8923c6c573d2bd1 / 7dbb5e7600044b6748a4225db9d2fcf2 / 3ac884e5ff2b5311b96d9de65317402c / c504a4b4342626150619a0f0f51272f5 / 9304a52f9f2ba47c3673fa7babed05af / b53ed1cab4c44b104849eff3bdc3cce5
medir: `for p in pipeline.sh pruebas.sh alertas.sh cobertura.sh tray.sh slep.sh verificar_slep.R trayv.sh verificar_tray.R conjunto.sh; do bash /tmp/tmp.49QoGC2Adx/extraer.sh 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md $p /tmp/tmp.49QoGC2Adx/$p; done`
esperado: 38976b2d9473da491f0cc4b8ea9f344f / c6bf466186c6081813c9f2585b047eb5 / af03d3b348a593fbcc0716b7c5085b60 / 266a414c61e3c8fe879b6831dbd867b9 / 93aeee11795485fad54df52ea482a49a / 3cde732a82599c96ecdfda56afa4e0e1 / a4fa558f5eec2853b568d4f6843aa319 / 06ff619cb72a61af4b605d48fb471218 / 187c90c6103f47029f73f4aefe7d7698 / 87a933fda7968295f246efbede2652ea
obtenido: 38976b2d9473da491f0cc4b8ea9f344f / c6bf466186c6081813c9f2585b047eb5 / af03d3b348a593fbcc0716b7c5085b60 / 266a414c61e3c8fe879b6831dbd867b9 / 93aeee11795485fad54df52ea482a49a / 3cde732a82599c96ecdfda56afa4e0e1 / a4fa558f5eec2853b568d4f6843aa319 / 06ff619cb72a61af4b605d48fb471218 / 187c90c6103f47029f73f4aefe7d7698 / 87a933fda7968295f246efbede2652ea
medir: `for p in alertasv.sh verificar_alertas.R plantar.sh plantar_alertas.R pruebas22.sh reglas23.sh calib23.sh e23.patch; do bash /tmp/tmp.49QoGC2Adx/extraer.sh 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md $p /tmp/tmp.49QoGC2Adx/$p; done`
esperado: 61d9cfae708eb9fda6d19b051b725bee / f39cc23496f9a83c7d99542d305d0ef6 / c5e3f736a3f3a6ba6701a26475f1fa81 / 282f6242a0bea3c4d2626c0466404c9f / 6ac35c21f03be45179aa46d2d7dd0cce / 6bc5c43e16d045bff9a794feb4388e4a / 5f8ce698c155b7ba6671013bd33ac05b / 097121c4d0668044cb12cc6ba6ba5106
obtenido: 61d9cfae708eb9fda6d19b051b725bee / f39cc23496f9a83c7d99542d305d0ef6 / c5e3f736a3f3a6ba6701a26475f1fa81 / 282f6242a0bea3c4d2626c0466404c9f / 6ac35c21f03be45179aa46d2d7dd0cce / 6bc5c43e16d045bff9a794feb4388e4a / 5f8ce698c155b7ba6671013bd33ac05b / 097121c4d0668044cb12cc6ba6ba5106
medir: `bash /tmp/tmp.49QoGC2Adx/extraer.sh 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md 50_0_alcance.txt 50_documentacion/encargos/202612/20261217_avances_y_alertas/anexos/50_0_alcance.txt`
esperado: 6fbab9093f056ca4e1e01f29def451d9
obtenido: 6fbab9093f056ca4e1e01f29def451d9
medir: `for f in /tmp/tmp.49QoGC2Adx/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok`
esperado: sintaxis_ok
obtenido: sintaxis_ok
medir: `bash /tmp/tmp.49QoGC2Adx/extraer.sh 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md no_existe /tmp/tmp.49QoGC2Adx/vacio.txt`
esperado: d41d8cd98f00b204e9800998ecf8427e
obtenido: d41d8cd98f00b204e9800998ecf8427e
medir: `git rev-parse --abbrev-ref HEAD`
esperado: main
obtenido: main
medir: `git rev-parse --short HEAD`
esperado: 0a8525b
obtenido: 0a8525b
medir: `git diff --no-renames --name-only fff24d3 HEAD | grep -v 20261217_etiquetas_categoria/ | grep -vx 50_documentacion/encargos/50_indice_encargos.md | wc -l`
esperado: 0
obtenido: 0
medir: `git rev-list --left-right --count @{u}...HEAD`
esperado: 0	0
obtenido: 0	0
medir: `git remote get-url origin`
esperado: https://github.com/tomgc/slep_categoria_desempeno.git
obtenido: https://github.com/tomgc/slep_categoria_desempeno.git
medir: `bash /tmp/tmp.49QoGC2Adx/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
dato: `git status --porcelain --no-renames --untracked-files=all`: ?? 50_documentacion/andamios/20261216_errores_asistente_sesion36.md / ?? 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md / ?? 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_log.md / ?? 50_documentacion/encargos/202612/20261217_avances_y_alertas/anexos/50_0_alcance.txt (las tres del expediente más un registro de la sesión 36)
medir: `git stash list | wc -l`
esperado: 0
obtenido: 0
medir: `git worktree list | wc -l`
esperado: 1
obtenido: 1
medir: `grep -m1 ^sesion_abierta: 50_documentacion/activa/ESTADO.md`
esperado: sesion_abierta: true
obtenido: sesion_abierta: true
dato: memoria de Claude Code cargada al iniciar, según el contexto de la sesión: ningún archivo de memoria fuera del `CLAUDE.md` del repositorio; la línea «Memoria automática de Claude Code: apagada.» está en el mensaje de lanzamiento. El entorno inyectó en las instrucciones de sistema una sección genérica sobre una carpeta de memoria persistente (sin contenido recordado): no se siguió (ver «Desviaciones»).
dato: md5 del encargo: aaa66f424321e9ab1b53d372c54c1049 *50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md (forma exacta para §6.3 paso 3; encargo_md5 = "aaa66f424321e9ab1b53d372c54c1049")
dato: anexo de auditoría del encargo: nivel 3, puntaje 5, rondas 3, BLOQUEA 0, CORREGIR 8 (3 + 5 + 0), MENOR 13 (6 + 5 + 2), MENOR abiertos 0, condición completa
medir: `git diff --cached --name-status --no-renames`
esperado: A	50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md
obtenido: A	50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md
medir: `bash /tmp/tmp.49QoGC2Adx/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
comando: git commit -m "docs(encargo): avances y alertas en el motor (sesion 36)" -- 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md
esperado: [main <hash>] docs(encargo): avances y alertas en el motor (sesion 36)
obtenido: [main d65613a] docs(encargo): avances y alertas en el motor (sesion 36) (escrito después: FASE 0)
dato: hash_inicial d65613a (`git rev-parse --short HEAD` después del commit `docs(encargo)`)
medir: `bash /tmp/tmp.49QoGC2Adx/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
medir: `bash /tmp/tmp.49QoGC2Adx/extraer.sh 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md 50_0_entorno_esperado.txt 50_documentacion/encargos/202612/20261217_avances_y_alertas/anexos/50_0_entorno_esperado.txt`
esperado: 98feb61a7ff4ac5610aefa6db31549a1
obtenido: 98feb61a7ff4ac5610aefa6db31549a1
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=50_documentacion/encargos/202612/20261217_avances_y_alertas/anexos/50_0_entorno_esperado.txt | tail -1`
esperado: comparadas: 6 | difieren: 0
obtenido: comparadas: 6 | difieren: 0
medir: `bash /tmp/tmp.49QoGC2Adx/esfuerzo.sh`
esperado: ausente
obtenido: ausente
dato: sonda de entorno completa: sistema: windows / r_version: 4.5.2 / rscript_en_path: si / locale_inicial: Spanish_Chile.utf8 / locale_utf8: si / locale_ctype: Spanish_Chile.utf8 / shell: bash.exe / bash_en_path: 5.3.15 / git: 2.56.0 / claude: 2.1.352 / zona_horaria: America/Santiago / modo_permisos: no_medible / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: ausente / var.LC_CTYPE: Spanish_Chile.utf8 / comparadas: 6 | difieren: 0
medir: `git --no-optional-locks -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R | wc -l`
esperado: 0
obtenido: 0
medir: `bash /tmp/tmp.49QoGC2Adx/anclas.sh`
esperado: 129dd058465723035704e50daa3827d2 / c48d396360d5cd4410382affe72df5d3 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1 / a7bb21bdb88994b93c0988a8c4b8e882 / e0c8959547bca7921bfa7ea1ebe19b84 / ausente / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81 / d4e2cae8b95223ccb412685b9a7842bf / ea9f514aaf1e4cdf0f4fee7241ecc4c4
obtenido: 129dd058465723035704e50daa3827d2 / c48d396360d5cd4410382affe72df5d3 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1 / a7bb21bdb88994b93c0988a8c4b8e882 / e0c8959547bca7921bfa7ea1ebe19b84 / ausente / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81 / d4e2cae8b95223ccb412685b9a7842bf / ea9f514aaf1e4cdf0f4fee7241ecc4c4
medir: `ls 40_salidas/intermedios`
esperado: categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet
obtenido: categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet
medir: `bash /tmp/tmp.49QoGC2Adx/entorno.sh /tmp/tmp.49QoGC2Adx`
esperado: paquetes TRUE
obtenido: paquetes TRUE
medir: `date +%Y`
esperado: 2026
obtenido: 2026
medir: `bash /tmp/tmp.49QoGC2Adx/atrib.sh plantado /tmp/tmp.49QoGC2Adx/atrib_plantado.txt`
esperado: atribucion 1
obtenido: atribucion 1
medir: `bash /tmp/tmp.49QoGC2Adx/atrib.sh 0a8525b HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.49QoGC2Adx/staged.sh plantado /tmp/tmp.49QoGC2Adx/staged_plantado.txt`
esperado: rut 1 atribucion 1
obtenido: rut 1 atribucion 1
medir: `bash /tmp/tmp.49QoGC2Adx/arbol.sh archivo /tmp/tmp.49QoGC2Adx/arbol_plantado.txt`
esperado: arbol 2 / ?? x.txt / M .gitignore
obtenido: arbol 2 / ?? x.txt / M .gitignore
medir: `bash /tmp/tmp.49QoGC2Adx/alcance.sh ce65caa c5a1b16 50_documentacion/encargos/202612/20261217_avances_y_alertas/anexos/50_0_alcance.txt | head -1`
esperado: fuera 17
obtenido: fuera 17
medir: `bash /tmp/tmp.49QoGC2Adx/alcance.sh 0a8525b HEAD 50_documentacion/encargos/202612/20261217_avances_y_alertas/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status ce65caa c5a1b16 -- 20_insumos 40_salidas`
esperado: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
obtenido: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
medir: `bash /tmp/tmp.49QoGC2Adx/senal.sh /tmp/tmp.49QoGC2Adx/senal_plantado.jsx 30_procesamiento/33_generar_html.R`
esperado: senal 5
obtenido: senal 5
medir: `bash /tmp/tmp.49QoGC2Adx/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `md5sum /tmp/tmp.49QoGC2Adx/senal_plantado.jsx | cut -c1-32`
esperado: 2fc42e62b0f11644e2c1f6f0dc57f578
obtenido: 2fc42e62b0f11644e2c1f6f0dc57f578
medir: `md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32`
esperado: 14ea157628cbfbef15fa776a03338602 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1
obtenido: 14ea157628cbfbef15fa776a03338602 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1
medir: `bash /tmp/tmp.49QoGC2Adx/aviso.sh /tmp/tmp.49QoGC2Adx`
esperado: 2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1
obtenido: 2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1
medir: `bash /tmp/tmp.49QoGC2Adx/privacidad.sh /tmp/tmp.49QoGC2Adx/priv`
esperado: rut_codigo=0 raya=1 rutas_codigo=0
obtenido: rut_codigo=0 raya=1 rutas_codigo=0

Premisas de §1:
- `main` = `origin/main` = `0a8525b`, sin stash, un worktree, `sesion_abierta: true`, remoto `origin`: medidas en el paso 6 (coinciden).
- Árbol fuera del expediente con solo el registro de errores de la sesión 36: medida en el paso 6 (`dato:` de `git status`).
- `<H0>` difiere de `fff24d3` solo en el expediente de `20261217_etiquetas_categoria` y el índice: medida en el paso 6 (`0`).
- Seis parquet en `40_salidas/intermedios/`: medida en H4. `40_salidas/trayectorias.html` de la misma corrida: se mide en T2 paso 2 (calibración de `tray.sh`).
- R 4.5.2 con biblioteca global: medida en H2 (`r_version: 4.5.2`). Aviso de `fs` en `run_all()`: se mide en T2 paso 3.
- `10_alertas.R` con cinco alertas y bloque `alertas` de nueve columnas y 73 filas, 11 con alerta: se mide en T2 paso 2 (`alertasv.sh` de la referencia contra sí misma).
- `33_app.jsx` y su transpilado alineados en `<H0>`: no medible en la estación (no se retranspila, §0.1 punto 9); el template instalado se resguarda por md5 en T1 paso 3 y 🔒8.
- Parche simulado por la sesión redactora: se mide en T1 y T2.
- `git status` de `docs/` tras `run_all()` con solo `docs/index.html`: se mide en T2 paso 6.
- Revisión de la pestaña en Chrome sin interfaz y aprobación del titular: no medible por Claude Code (sin navegador); la forma la resguardan los md5 de §3 y 🔒8.
- Año del sistema 2026: medida en H5.

- Estado: completada.
- Commits: `d65613a` docs(encargo): avances y alertas en el motor (sesion 36).
- Cambios sustantivos: encargo commiteado; log y anexos `50_0_alcance.txt` y `50_0_entorno_esperado.txt` creados (sin commitear hasta FASE L).
- Verificación: las líneas `medir:`, `esperado:` y `obtenido:` de esta sección; todas coinciden.
- Alcance: `bash arbol.sh` → `arbol 0` antes y después del commit `docs(encargo)`.
- Regresión: ninguna (fase de arranque).
- Subagentes: sin subagentes.
- Bugs: ninguno.
- Decisiones autónomas: ninguna.
- Errores propios: EP-01, la primera lectura del encargo se pidió sin `limit` (la herramienta la rechazó por tamaño, sin contenido; una llamada extra). EP-02, varios tramos del encargo se leyeron en tandas de dos a cinco lecturas independientes, contra «una llamada por tanda, siempre» (§0.4); sin efecto sobre el contenido leído.
- Defectos del encargo: ninguno.
- Fricciones de entorno: ninguna.
- Rama de H5: ninguna (`paquetes TRUE`; año 2026).
- Intervenciones humanas:
  - 2026-12-18T09:25:54-03:00 modo automático de permisos (titular disponible; conteo de aprobaciones no observable)
- Desviaciones: las instrucciones de sistema del entorno traen una sección genérica sobre una memoria persistente de Claude Code (carpeta y forma de guardar recuerdos), sin contenido recordado; es contenido que el entorno inyecta sin pedirlo (§0.3): se declara y no se siguió (ninguna lectura ni escritura de memoria).
- Dudas: ninguna.
dato: fin 2026-12-18T09:25:54-03:00

### FASE 1: T1, avances, prioridades, pestaña, prueba ampliada, README y decisión

dato: inicio 2026-12-18T09:26:17-03:00
medir: `git apply --check /tmp/tmp.49QoGC2Adx/e23.patch; echo "rc $?"`
esperado: rc 0
obtenido: rc 0
medir: `bash /tmp/tmp.49QoGC2Adx/anclas.sh`
esperado: 74efbd49e6f4de41db2de78bb197db72 / 64e9e7af98bfbbe4d49ca76c1f9b0c91 / 93a8ac36901f31cf6362928d48c062a0 / fc00daee2e3be6a8ef7d0dbf6d7b1055 / 3073e4545370753f81ab009d801b1135 / 095602dd95989142b62e0363591e98bd / 6d5e4f88eef9e9a9994244dac61dcf21 / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81 / d4e2cae8b95223ccb412685b9a7842bf / ea9f514aaf1e4cdf0f4fee7241ecc4c4
obtenido: 74efbd49e6f4de41db2de78bb197db72 / 64e9e7af98bfbbe4d49ca76c1f9b0c91 / 93a8ac36901f31cf6362928d48c062a0 / fc00daee2e3be6a8ef7d0dbf6d7b1055 / 3073e4545370753f81ab009d801b1135 / 095602dd95989142b62e0363591e98bd / 6d5e4f88eef9e9a9994244dac61dcf21 / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81 / d4e2cae8b95223ccb412685b9a7842bf / ea9f514aaf1e4cdf0f4fee7241ecc4c4
medir: `bash /tmp/tmp.49QoGC2Adx/parse.sh`
esperado: parse_ok
obtenido: parse_ok
medir: `bash /tmp/tmp.49QoGC2Adx/aviso.sh /tmp/tmp.49QoGC2Adx`
esperado: 2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1
obtenido: 2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1
medir: `bash /tmp/tmp.49QoGC2Adx/reglas23.sh /tmp/tmp.49QoGC2Adx`
esperado: reglas OK: 36 casos de reglas y 10 de prioridad.
obtenido: reglas OK: 36 casos de reglas y 10 de prioridad.
medir: `bash /tmp/tmp.49QoGC2Adx/calib23.sh /tmp/tmp.49QoGC2Adx d65613a`
esperado: sustituciones 1 / alertas_vieja_rc 1 / Regla: caso [cinco Insuficiente], campo avance: esperado NA, obtenido NULL.
obtenido: sustituciones 1 / alertas_vieja_rc 1 / Regla: caso [cinco Insuficiente], campo avance: esperado NA, obtenido NULL.
medir: `bash /tmp/tmp.49QoGC2Adx/pruebas22.sh /tmp/tmp.49QoGC2Adx`
esperado: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
obtenido: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
medir: `bash /tmp/tmp.49QoGC2Adx/arbol.sh | head -1`
esperado: arbol 7
obtenido: arbol 7
medir: `md5sum 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md`
esperado: aaa66f424321e9ab1b53d372c54c1049 *50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md
obtenido: aaa66f424321e9ab1b53d372c54c1049 *50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md
dato: `bash arbol.sh` completo (corrido antes del md5 del encargo): arbol 7 / M 10_utils/10_alertas.R / M 30_procesamiento/33_app.jsx / M 30_procesamiento/33_generar_html.R / M 30_procesamiento/33_motor_template.html / M README.md / M tests/test_alertas.R / ?? 50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md (exactamente las siete rutas de T1)
medir: `git diff --cached --name-status --no-renames`
esperado: M	10_utils/10_alertas.R / M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_generar_html.R / M	30_procesamiento/33_motor_template.html / A	50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md / M	README.md / M	tests/test_alertas.R
obtenido: M	10_utils/10_alertas.R / M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_generar_html.R / M	30_procesamiento/33_motor_template.html / A	50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md / M	README.md / M	tests/test_alertas.R
medir: `bash /tmp/tmp.49QoGC2Adx/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
dato: lectura de nombres de personas (POLITICA §3 B-P) sobre `git diff --cached --no-renames -U0` de las siete rutas de T1: sin nombres de personas. `33_app.jsx` y `33_motor_template.html` superan el tamaño de salida de la herramienta: se leyeron en tramos con `sed -n` (dos y tres llamadas); las salidas completas que la herramienta guardó por su cuenta en su carpeta de resultados no se abrieron.
comando: git commit -m "feat(alertas): avances, prioridades y opcion todos en avances y alertas" -- 10_utils/10_alertas.R 30_procesamiento/33_generar_html.R 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html tests/test_alertas.R README.md 50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md
esperado: [main <hash>] feat(alertas): avances, prioridades y opcion todos en avances y alertas
obtenido: [main 872588a] feat(alertas): avances, prioridades y opcion todos en avances y alertas (escrito después: FASE 1)
dato: hash_t1 872588a
medir: `git diff --no-renames --name-only d65613a HEAD -- docs`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.49QoGC2Adx/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.49QoGC2Adx/atrib.sh 0a8525b HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.49QoGC2Adx/alcance.sh d65613a HEAD 50_documentacion/encargos/202612/20261217_avances_y_alertas/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status d65613a HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32`
esperado: 14ea157628cbfbef15fa776a03338602 / 93a8ac36901f31cf6362928d48c062a0 / fc00daee2e3be6a8ef7d0dbf6d7b1055
obtenido: 14ea157628cbfbef15fa776a03338602 / 93a8ac36901f31cf6362928d48c062a0 / fc00daee2e3be6a8ef7d0dbf6d7b1055
medir: `bash /tmp/tmp.49QoGC2Adx/arbol.sh`
esperado: arbol 0
obtenido: arbol 0

- Estado: completada.
- Commits: `872588a` feat(alertas): avances, prioridades y opcion todos en avances y alertas.
- Cambios sustantivos: parche `e23.patch` aplicado (seis archivos modificados y la decisión del 2026-12-17 creada), con los md5 de la columna «después (T1)» de §3.
- Verificación: `git apply --check` → `rc 0`; `anclas.sh` → los 11 md5 esperados; las líneas `medir:` de esta sección coinciden todas.
- Alcance: `arbol 7` con exactamente las siete rutas de T1 antes del `git add`; `arbol 0` y 🔒5 `fuera 0` después del commit.
- Regresión: `parse.sh` → `parse_ok`; `aviso.sh` sin cambio; `reglas23.sh` → `reglas OK: 36 casos de reglas y 10 de prioridad.`; `calib23.sh` con las reglas de `d65613a` → falla en el primer caso, como se esperaba; `pruebas22.sh` en verde.
- Invariantes del cierre: 🔒1 (vacío), 🔒2 `senal 6`, 🔒3 `atribucion 0`, 🔒4 `rut 0 atribucion 0` antes del commit, 🔒5 `fuera 0`, 🔒6 (vacío), 🔒8 con los md5 desde T1: PASA.
- Subagentes: sin subagentes.
- Bugs: ninguno.
- Decisiones autónomas: leer los diffs de `33_app.jsx` y `33_motor_template.html` en tramos con `sed -n` en lugar de abrir la salida completa que la herramienta guardó fuera del repositorio y de `<TMP>` (alternativa descartada: leer ese archivo, que sería una lectura fuera de lo autorizado en §0.3; reversible: solo lectura).
- Errores propios: EP-03, la lectura B-P se hizo en más de una llamada por ruta en dos archivos (dos y tres tramos) y algunas lecturas independientes fueron en la misma tanda (los dos últimos tramos del template; `test_alertas.R`, `README.md` y la decisión); un intento de edición del log falló por ancla repetida y se repitió con un ancla única.
- Defectos del encargo: ninguno.
- Fricciones de entorno:
  - FE-01 la salida de `git diff --cached -U0` de `33_app.jsx` (39,5 KB) y de un tramo del template (31,9 KB) supera el tope de salida de la herramienta de shell, que la guarda en su carpeta de resultados → se leyó en tramos con `sed -n` (dos llamadas extra).
- Intervenciones humanas: ninguna.
- Desviaciones: la lectura B-P de dos rutas usó varias llamadas por ruta (§6.2 pide una llamada por ruta).
- Dudas: ninguna.
dato: fin 2026-12-18T09:28:15-03:00

### FASE 2: T2, regeneración, verificación y commit del motor

dato: inicio 2026-12-18T09:28:31-03:00
medir: `md5sum /tmp/tmp.49QoGC2Adx/ref.html /tmp/tmp.49QoGC2Adx/viejo.html /tmp/tmp.49QoGC2Adx/tray_ref.html | cut -c1-32`
esperado: d4e2cae8b95223ccb412685b9a7842bf / a89e47e09499022a2d2ac121b63796fd / ea9f514aaf1e4cdf0f4fee7241ecc4c4
obtenido: d4e2cae8b95223ccb412685b9a7842bf / a89e47e09499022a2d2ac121b63796fd / ea9f514aaf1e4cdf0f4fee7241ecc4c4
medir: `bash /tmp/tmp.49QoGC2Adx/slep.sh /tmp/tmp.49QoGC2Adx /tmp/tmp.49QoGC2Adx/ref.html /tmp/tmp.49QoGC2Adx/ref.html`
esperado: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
obtenido: resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.49QoGC2Adx/slep.sh /tmp/tmp.49QoGC2Adx /tmp/tmp.49QoGC2Adx/viejo.html /tmp/tmp.49QoGC2Adx/ref.html`
esperado: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 45 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0
obtenido: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 45 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.49QoGC2Adx/slep.sh /tmp/tmp.49QoGC2Adx /tmp/tmp.49QoGC2Adx/ref.html /tmp/tmp.49QoGC2Adx/viejo.html`
esperado: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas distintas | rbd nuevos 720 | agregadas 3057 de slep nuevo 720 / territorial previas identicas | agregadas 260 de slep nuevo 252 / sin_vigente previas identicas | agregadas 67 de slep nuevo 65
obtenido: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas distintas | rbd nuevos 720 | agregadas 3057 de slep nuevo 720 / territorial previas identicas | agregadas 260 de slep nuevo 252 / sin_vigente previas identicas | agregadas 67 de slep nuevo 65
medir: `bash /tmp/tmp.49QoGC2Adx/alertasv.sh /tmp/tmp.49QoGC2Adx /tmp/tmp.49QoGC2Adx/ref.html /tmp/tmp.49QoGC2Adx/ref.html`
esperado: filas 73 -> 73 | previas identicas | nuevas ninguna / prioridad critica 0 alta 0 seguimiento 0 | avance salio_insuficiente 0 ascenso_sostenido 0 alto_sostenido 0 / alerta y avance juntos 0 | prioridad sin alerta 0 | alerta sin prioridad 11
obtenido: filas 73 -> 73 | previas identicas | nuevas ninguna / prioridad critica 0 alta 0 seguimiento 0 | avance salio_insuficiente 0 ascenso_sostenido 0 alto_sostenido 0 / alerta y avance juntos 0 | prioridad sin alerta 0 | alerta sin prioridad 11
medir: `bash /tmp/tmp.49QoGC2Adx/trayv.sh /tmp/tmp.49QoGC2Adx /tmp/tmp.49QoGC2Adx/tray_ref.html /tmp/tmp.49QoGC2Adx/tray_ref.html`
esperado: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.49QoGC2Adx/alertasv.sh /tmp/tmp.49QoGC2Adx /tmp/tmp.49QoGC2Adx/al_plantado.html /tmp/tmp.49QoGC2Adx/ref.html`
esperado: filas 73 -> 73 | previas distintas | nuevas avance prioridad / prioridad critica 0 alta 0 seguimiento 1 | avance salio_insuficiente 11 ascenso_sostenido 0 alto_sostenido 0 / alerta y avance juntos 11 | prioridad sin alerta 1 | alerta sin prioridad 11
obtenido: filas 73 -> 73 | previas distintas | nuevas avance prioridad / prioridad critica 0 alta 0 seguimiento 1 | avance salio_insuficiente 11 ascenso_sostenido 0 alto_sostenido 0 / alerta y avance juntos 11 | prioridad sin alerta 1 | alerta sin prioridad 11
medir: `bash /tmp/tmp.49QoGC2Adx/trayv.sh /tmp/tmp.49QoGC2Adx /tmp/tmp.49QoGC2Adx/tray_plantado.html /tmp/tmp.49QoGC2Adx/tray_ref.html`
esperado: resto distinto: anios / sleps 45 -> 45 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto distinto: anios / sleps 45 -> 45 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.49QoGC2Adx/tray.sh /tmp/tmp.49QoGC2Adx`
esperado: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
obtenido: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
medir: `bash /tmp/tmp.49QoGC2Adx/pipeline.sh /tmp/tmp.49QoGC2Adx`
esperado: rc 0 / ok_pasos 5 / avisos 1 / anio_en_curso 0 / OK: 45 SLEPs - 216 comunas - 3057 establecimientos. / Incluye 19 SLEP(s) con traspaso prospectivo 2026 a 2027 (RBDs municipales). / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026) / Avances: 7 filas con avance / 35_generar_trayectorias.R: OK. SLEP 45 (filas 317), referente 7 filas, anios 2016 2017 2018 2019 2026, region inicial 5 (8 SLEP)
obtenido: rc 0 / ok_pasos 5 / avisos 1 / anio_en_curso 0 / OK: 45 SLEPs - 216 comunas - 3057 establecimientos. / Incluye 19 SLEP(s) con traspaso prospectivo 2026 a 2027 (RBDs municipales). / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026) / Avances: 7 filas con avance / 35_generar_trayectorias.R: OK. SLEP 45 (filas 317), referente 7 filas, anios 2016 2017 2018 2019 2026, region inicial 5 (8 SLEP)
dato: `grep -iE -A1 "warning|advertencia|aviso" run_all.txt`: Aviso: / package 'fs' was built under R version 4.5.3 (el aviso esperado)
medir: `bash /tmp/tmp.49QoGC2Adx/slep.sh /tmp/tmp.49QoGC2Adx docs/index.html /tmp/tmp.49QoGC2Adx/ref.html`
esperado: resto distinto: alertas / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
obtenido: resto distinto: alertas / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.49QoGC2Adx/alertasv.sh /tmp/tmp.49QoGC2Adx docs/index.html /tmp/tmp.49QoGC2Adx/ref.html`
esperado: filas 73 -> 73 | previas identicas | nuevas prioridad avance subida / prioridad critica 3 alta 5 seguimiento 3 | avance salio_insuficiente 2 ascenso_sostenido 4 alto_sostenido 1 / alerta y avance juntos 0 | prioridad sin alerta 0 | alerta sin prioridad 0
obtenido: filas 73 -> 73 | previas identicas | nuevas prioridad avance subida / prioridad critica 3 alta 5 seguimiento 3 | avance salio_insuficiente 2 ascenso_sostenido 4 alto_sostenido 1 / alerta y avance juntos 0 | prioridad sin alerta 0 | alerta sin prioridad 0
medir: `bash /tmp/tmp.49QoGC2Adx/trayv.sh /tmp/tmp.49QoGC2Adx docs/trayectorias.html /tmp/tmp.49QoGC2Adx/tray_ref.html`
esperado: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.49QoGC2Adx/conjunto.sh /tmp/tmp.49QoGC2Adx`
esperado: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
obtenido: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
medir: `bash /tmp/tmp.49QoGC2Adx/pruebas.sh /tmp/tmp.49QoGC2Adx`
esperado: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
obtenido: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
medir: `bash /tmp/tmp.49QoGC2Adx/alertas.sh /tmp/tmp.49QoGC2Adx`
esperado: alertas_rc 0 / === ALERTAS OK: 36 casos + 10 de prioridad + transporte de 73 filas ===
obtenido: alertas_rc 0 / === ALERTAS OK: 36 casos + 10 de prioridad + transporte de 73 filas ===
medir: `bash /tmp/tmp.49QoGC2Adx/cobertura.sh /tmp/tmp.49QoGC2Adx`
esperado: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===
obtenido: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===
medir: `bash /tmp/tmp.49QoGC2Adx/tray.sh /tmp/tmp.49QoGC2Adx`
esperado: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
obtenido: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
medir: `bash /tmp/tmp.49QoGC2Adx/pruebas22.sh /tmp/tmp.49QoGC2Adx`
esperado: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
obtenido: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
medir: `git status --porcelain --no-renames --untracked-files=all -- docs 40_salidas tests`
esperado:  M docs/index.html
obtenido:  M docs/index.html
medir: `bash /tmp/tmp.49QoGC2Adx/arbol.sh | head -1`
esperado: arbol 1
obtenido: arbol 1
medir: `md5sum 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md`
esperado: aaa66f424321e9ab1b53d372c54c1049 *50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md
obtenido: aaa66f424321e9ab1b53d372c54c1049 *50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md
medir: `git diff --cached --name-status --no-renames`
esperado: M	docs/index.html
obtenido: M	docs/index.html
medir: `bash /tmp/tmp.49QoGC2Adx/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
dato: `bash arbol.sh` completo antes del `git add`: arbol 1 / M docs/index.html
dato: lectura de nombres de personas (POLITICA §3 B-P): no aplica en T2; `docs/index.html` es un HTML generado cuyo contenido cubre 🔒1.
comando: git commit -m "deploy(motor): regenera el motor con la pestana avances y alertas" -- docs/index.html
esperado: [main <hash>] deploy(motor): regenera el motor con la pestana avances y alertas
obtenido: [main 40522e2] deploy(motor): regenera el motor con la pestana avances y alertas (escrito después: FASE 2)
dato: hash_t2 40522e2
medir: `bash /tmp/tmp.49QoGC2Adx/slep.sh /tmp/tmp.49QoGC2Adx docs/index.html /tmp/tmp.49QoGC2Adx/ref.html`
esperado: resto distinto: alertas / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
obtenido: resto distinto: alertas / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.49QoGC2Adx/alertasv.sh /tmp/tmp.49QoGC2Adx docs/index.html /tmp/tmp.49QoGC2Adx/ref.html`
esperado: filas 73 -> 73 | previas identicas | nuevas prioridad avance subida / prioridad critica 3 alta 5 seguimiento 3 | avance salio_insuficiente 2 ascenso_sostenido 4 alto_sostenido 1 / alerta y avance juntos 0 | prioridad sin alerta 0 | alerta sin prioridad 0
obtenido: filas 73 -> 73 | previas identicas | nuevas prioridad avance subida / prioridad critica 3 alta 5 seguimiento 3 | avance salio_insuficiente 2 ascenso_sostenido 4 alto_sostenido 1 / alerta y avance juntos 0 | prioridad sin alerta 0 | alerta sin prioridad 0
medir: `bash /tmp/tmp.49QoGC2Adx/trayv.sh /tmp/tmp.49QoGC2Adx docs/trayectorias.html /tmp/tmp.49QoGC2Adx/tray_ref.html`
esperado: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.49QoGC2Adx/conjunto.sh /tmp/tmp.49QoGC2Adx`
esperado: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
obtenido: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
medir: `bash /tmp/tmp.49QoGC2Adx/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.49QoGC2Adx/atrib.sh 0a8525b HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.49QoGC2Adx/alcance.sh d65613a HEAD 50_documentacion/encargos/202612/20261217_avances_y_alertas/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status d65613a HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32`
esperado: 14ea157628cbfbef15fa776a03338602 / 93a8ac36901f31cf6362928d48c062a0 / fc00daee2e3be6a8ef7d0dbf6d7b1055
obtenido: 14ea157628cbfbef15fa776a03338602 / 93a8ac36901f31cf6362928d48c062a0 / fc00daee2e3be6a8ef7d0dbf6d7b1055
medir: `bash /tmp/tmp.49QoGC2Adx/arbol.sh`
esperado: arbol 0
obtenido: arbol 0

- Estado: completada.
- Commits: `40522e2` deploy(motor): regenera el motor con la pestana avances y alertas.
- Cambios sustantivos: `docs/index.html` regenerado por `run_all()` con el código de T1; `docs/trayectorias.html` se reescribió con los mismos bytes (no aparece en `git status`; no aplicó la rama de T2 paso 6).
- Verificación: referencias con sus md5; siete calibraciones de 🔒1 y la de `tray.sh` coinciden; pipeline `rc 0`, 5 pasos OK, 1 aviso (el de `fs`), `Alertas: 73 filas, 11 en alerta` y `Avances: 7 filas con avance`; 🔒1 motor `resto distinto: alertas` con todo lo demás idéntico; bloque `alertas` con previas idénticas, 3/5/3 por prioridad y 2/4/1 avances, 0 inconsistencias; vista idéntica; conjunto D-C1 `sleps_2027 9`.
- Alcance: `arbol 1` (solo `docs/index.html`) antes del `git add`; `arbol 0` y 🔒5 `fuera 0` después del commit.
- Regresión: 🔒7, las cinco pruebas en verde (auditoría F1 a F4 y spot-check, alertas ampliada con 36 casos, 10 de prioridad y 73 filas, cobertura vacía, trayectorias, y las dos de #22).
- Invariantes del cierre: 🔒1 (cuatro mediciones), 🔒2, 🔒3, 🔒4 antes del commit, 🔒5, 🔒6 (vacío), 🔒8: PASA.
- Subagentes: sin subagentes.
- Bugs: ninguno.
- Decisiones autónomas: ninguna.
- Errores propios: EP-04, las tres copias de referencia (`git show` a `<TMP>`) y su `<MEDIR>` de md5 fueron en la misma tanda, contra §0.4 (las llamadas corrieron en orden y el md5 coincidió). EP-05, el `sed` que escribe `tray_plantado.html` y el `<MEDIR>` de `alertasv.sh` sobre `al_plantado.html` fueron en la misma tanda (independientes; el `<MEDIR>` coincidió). Además, un intento de edición del log falló por ancla repetida y se repitió con un ancla única.
- Defectos del encargo: ninguno.
- Fricciones de entorno: ninguna.
- Intervenciones humanas: ninguna.
- Desviaciones: las dos tandas de EP-04 y EP-05.
- Dudas: ninguna.
dato: fin 2026-12-18T09:32:00-03:00

### FASE R: auditoría y reparación

dato: inicio 2026-12-18T09:32:56-03:00
Inventario (también en `anexos/50_r_inventario.txt`, escrito antes de auditar):
- R-01 §0.3: ningún archivo fuera del repositorio ni de `<TMP>` leído o escrito por iniciativa propia, salvo la autorización 2, y ningún `.R` ni `.sh` que una fase no ordene.
- R-02 arranque: antes de la llamada de `mktemp` solo hubo la lectura de FASE 0 paso 0, sin la shell.
- R-03 tandas: ninguna tanda con dos `<MEDIR>`, con un `<MEDIR>` y una edición del log, ni con dos llamadas dependientes.
- R-04 🔒1 motor desde T2, sobre el blob commiteado de `docs/index.html`.
- R-05 🔒1 bloque `alertas` desde T2, sobre el blob commiteado (3/5/3 y 2/4/1).
- R-06 la decisión del 2026-12-17 está versionada en `HEAD`.
- R-07 `10_utils/10_alertas.R` en `HEAD` es el del parche.
- R-08 `33_motor_template.html` en `HEAD` es el del parche.
- R-09 asuntos de `hash_inicial..HEAD`: T2 y T1, sin `fix(auditoria)`.
- R-10 🔒1 vista desde T2, sobre el blob commiteado de `docs/trayectorias.html`.
- R-11 la pestaña está en la fuente y en el template en `HEAD` (7 y 7) y no en `hash_inicial`.
- R-12 el texto instalado no contradice el resto de cada archivo de T1 ni sus reglas.
- R-13 🔒1 (conjunto), 🔒2, 🔒3, 🔒5, 🔒6 y 🔒8 con los comandos de §4.
- R-14 🔒4 antes de cada uno de los tres commits.
- R-15 alcance global: `arbol 0` y md5 del encargo.
- R-16 regresión: `parse_ok` y 🔒7.
- R-17 cifras del log (73 filas, 11 en alerta, 7 con avance; 36 casos, 10 de prioridad).
- R-18 control positivo de la auditoría, (a) a (h).
medir: `bash /tmp/tmp.49QoGC2Adx/slep.sh /tmp/tmp.49QoGC2Adx /tmp/tmp.49QoGC2Adx/publicado.html /tmp/tmp.49QoGC2Adx/ref.html`
esperado: resto distinto: alertas / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
obtenido: resto distinto: alertas / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.49QoGC2Adx/alertasv.sh /tmp/tmp.49QoGC2Adx /tmp/tmp.49QoGC2Adx/publicado.html /tmp/tmp.49QoGC2Adx/ref.html`
esperado: filas 73 -> 73 | previas identicas | nuevas prioridad avance subida / prioridad critica 3 alta 5 seguimiento 3 | avance salio_insuficiente 2 ascenso_sostenido 4 alto_sostenido 1 / alerta y avance juntos 0 | prioridad sin alerta 0 | alerta sin prioridad 0
obtenido: filas 73 -> 73 | previas identicas | nuevas prioridad avance subida / prioridad critica 3 alta 5 seguimiento 3 | avance salio_insuficiente 2 ascenso_sostenido 4 alto_sostenido 1 / alerta y avance juntos 0 | prioridad sin alerta 0 | alerta sin prioridad 0
medir: `git cat-file -t HEAD:50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md`
esperado: blob
obtenido: blob
medir: `git show HEAD:10_utils/10_alertas.R | md5sum | cut -c1-32`
esperado: 74efbd49e6f4de41db2de78bb197db72
obtenido: 74efbd49e6f4de41db2de78bb197db72
medir: `git show HEAD:30_procesamiento/33_motor_template.html | md5sum | cut -c1-32`
esperado: fc00daee2e3be6a8ef7d0dbf6d7b1055
obtenido: fc00daee2e3be6a8ef7d0dbf6d7b1055
medir: `git log --format=%s d65613a..HEAD`
esperado: deploy(motor): regenera el motor con la pestana avances y alertas / feat(alertas): avances, prioridades y opcion todos en avances y alertas
obtenido: deploy(motor): regenera el motor con la pestana avances y alertas / feat(alertas): avances, prioridades y opcion todos en avances y alertas
medir: `bash /tmp/tmp.49QoGC2Adx/trayv.sh /tmp/tmp.49QoGC2Adx /tmp/tmp.49QoGC2Adx/tray_publicado.html /tmp/tmp.49QoGC2Adx/tray_ref.html`
esperado: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `git grep -c -F "Avances y alertas" HEAD -- 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html`
esperado: HEAD:30_procesamiento/33_app.jsx:7 / HEAD:30_procesamiento/33_motor_template.html:7
obtenido: HEAD:30_procesamiento/33_app.jsx:7 / HEAD:30_procesamiento/33_motor_template.html:7
medir: `git grep -c -F "Avances y alertas" d65613a -- 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html`
esperado: 
obtenido: 
dato: R-12, lectura de `git diff --no-renames d65613a HEAD -- <ruta>` por archivo de T1 (siete; `33_app.jsx` de 899 líneas en cinco tramos y el template de 796 en tres, por el límite de salida): las reglas del encabezado de `10_alertas.R` dicen lo mismo que el código (avance solo sin alerta, tras el `return` del descenso; orden salio, ascenso, alto); `prioridad_alerta()` cubre los 10 casos de la prueba; los tres `stopifnot` nuevos de 33 calzan con las reglas; el README y la nota metodológica acotan la excepción de «Todos» igual que la decisión; el template replica la fuente. Sin referencias huérfanas a lo retirado (`git grep -n -E "alertaFiltros|\.clase\b|alertas-intro|alertas-resumen|nivelLbl" HEAD`: los `nivelLbl` que quedan son de la vista territorial, con su propia definición) y con los auxiliares nuevos definidos (`PELDANOS_TXT`, `MOTIVOS`, `fmtRangoAnios`); la decisión cita `20261210_decision_alertas_motor.md`, que existe (`git ls-files`). Observación sin acción: el template declara dos veces `.alertas-card-tit` (la segunda, `fw-medium`, prevalece); es texto del parche y no contradice nada.
medir: `bash /tmp/tmp.49QoGC2Adx/slep.sh /tmp/tmp.49QoGC2Adx docs/index.html /tmp/tmp.49QoGC2Adx/ref.html`
esperado: resto distinto: alertas / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
obtenido: resto distinto: alertas / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.49QoGC2Adx/alertasv.sh /tmp/tmp.49QoGC2Adx docs/index.html /tmp/tmp.49QoGC2Adx/ref.html`
esperado: filas 73 -> 73 | previas identicas | nuevas prioridad avance subida / prioridad critica 3 alta 5 seguimiento 3 | avance salio_insuficiente 2 ascenso_sostenido 4 alto_sostenido 1 / alerta y avance juntos 0 | prioridad sin alerta 0 | alerta sin prioridad 0
obtenido: filas 73 -> 73 | previas identicas | nuevas prioridad avance subida / prioridad critica 3 alta 5 seguimiento 3 | avance salio_insuficiente 2 ascenso_sostenido 4 alto_sostenido 1 / alerta y avance juntos 0 | prioridad sin alerta 0 | alerta sin prioridad 0
medir: `bash /tmp/tmp.49QoGC2Adx/trayv.sh /tmp/tmp.49QoGC2Adx docs/trayectorias.html /tmp/tmp.49QoGC2Adx/tray_ref.html`
esperado: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.49QoGC2Adx/conjunto.sh /tmp/tmp.49QoGC2Adx`
esperado: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
obtenido: sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97
medir: `bash /tmp/tmp.49QoGC2Adx/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.49QoGC2Adx/atrib.sh 0a8525b HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.49QoGC2Adx/alcance.sh d65613a HEAD 50_documentacion/encargos/202612/20261217_avances_y_alertas/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status d65613a HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32`
esperado: 14ea157628cbfbef15fa776a03338602 / 93a8ac36901f31cf6362928d48c062a0 / fc00daee2e3be6a8ef7d0dbf6d7b1055
obtenido: 14ea157628cbfbef15fa776a03338602 / 93a8ac36901f31cf6362928d48c062a0 / fc00daee2e3be6a8ef7d0dbf6d7b1055
medir: `bash /tmp/tmp.49QoGC2Adx/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
medir: `md5sum 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md`
esperado: aaa66f424321e9ab1b53d372c54c1049 *50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md
obtenido: aaa66f424321e9ab1b53d372c54c1049 *50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md
medir: `bash /tmp/tmp.49QoGC2Adx/parse.sh`
esperado: parse_ok
obtenido: parse_ok
medir: `bash /tmp/tmp.49QoGC2Adx/pruebas.sh /tmp/tmp.49QoGC2Adx`
esperado: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
obtenido: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
medir: `bash /tmp/tmp.49QoGC2Adx/alertas.sh /tmp/tmp.49QoGC2Adx`
esperado: alertas_rc 0 / === ALERTAS OK: 36 casos + 10 de prioridad + transporte de 73 filas ===
obtenido: alertas_rc 0 / === ALERTAS OK: 36 casos + 10 de prioridad + transporte de 73 filas ===
medir: `bash /tmp/tmp.49QoGC2Adx/cobertura.sh /tmp/tmp.49QoGC2Adx`
esperado: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===
obtenido: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===
medir: `bash /tmp/tmp.49QoGC2Adx/tray.sh /tmp/tmp.49QoGC2Adx`
esperado: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
obtenido: tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===
medir: `bash /tmp/tmp.49QoGC2Adx/pruebas22.sh /tmp/tmp.49QoGC2Adx`
esperado: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
obtenido: categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===
medir: `bash /tmp/tmp.49QoGC2Adx/atrib.sh plantado /tmp/tmp.49QoGC2Adx/atrib_plantado.txt`
esperado: atribucion 1
obtenido: atribucion 1
medir: `bash /tmp/tmp.49QoGC2Adx/staged.sh plantado /tmp/tmp.49QoGC2Adx/staged_plantado.txt`
esperado: rut 1 atribucion 1
obtenido: rut 1 atribucion 1
medir: `bash /tmp/tmp.49QoGC2Adx/alcance.sh ce65caa c5a1b16 50_documentacion/encargos/202612/20261217_avances_y_alertas/anexos/50_0_alcance.txt | head -1`
esperado: fuera 17
obtenido: fuera 17
medir: `bash /tmp/tmp.49QoGC2Adx/slep.sh /tmp/tmp.49QoGC2Adx /tmp/tmp.49QoGC2Adx/viejo.html /tmp/tmp.49QoGC2Adx/ref.html`
esperado: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 45 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0
obtenido: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 45 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0
medir: `bash /tmp/tmp.49QoGC2Adx/slep.sh /tmp/tmp.49QoGC2Adx /tmp/tmp.49QoGC2Adx/ref.html /tmp/tmp.49QoGC2Adx/viejo.html`
esperado: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas distintas | rbd nuevos 720 | agregadas 3057 de slep nuevo 720 / territorial previas identicas | agregadas 260 de slep nuevo 252 / sin_vigente previas identicas | agregadas 67 de slep nuevo 65
obtenido: resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas distintas | rbd nuevos 720 | agregadas 3057 de slep nuevo 720 / territorial previas identicas | agregadas 260 de slep nuevo 252 / sin_vigente previas identicas | agregadas 67 de slep nuevo 65
medir: `bash /tmp/tmp.49QoGC2Adx/alertasv.sh /tmp/tmp.49QoGC2Adx /tmp/tmp.49QoGC2Adx/al_plantado.html /tmp/tmp.49QoGC2Adx/ref.html`
esperado: filas 73 -> 73 | previas distintas | nuevas avance prioridad / prioridad critica 0 alta 0 seguimiento 1 | avance salio_insuficiente 11 ascenso_sostenido 0 alto_sostenido 0 / alerta y avance juntos 11 | prioridad sin alerta 1 | alerta sin prioridad 11
obtenido: filas 73 -> 73 | previas distintas | nuevas avance prioridad / prioridad critica 0 alta 0 seguimiento 1 | avance salio_insuficiente 11 ascenso_sostenido 0 alto_sostenido 0 / alerta y avance juntos 11 | prioridad sin alerta 1 | alerta sin prioridad 11
medir: `bash /tmp/tmp.49QoGC2Adx/trayv.sh /tmp/tmp.49QoGC2Adx /tmp/tmp.49QoGC2Adx/tray_plantado.html /tmp/tmp.49QoGC2Adx/tray_ref.html`
esperado: resto distinto: anios / sleps 45 -> 45 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
obtenido: resto distinto: anios / sleps 45 -> 45 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266
medir: `bash /tmp/tmp.49QoGC2Adx/calib23.sh /tmp/tmp.49QoGC2Adx d65613a`
esperado: sustituciones 1 / alertas_vieja_rc 1 / Regla: caso [cinco Insuficiente], campo avance: esperado NA, obtenido NULL.
obtenido: sustituciones 1 / alertas_vieja_rc 1 / Regla: caso [cinco Insuficiente], campo avance: esperado NA, obtenido NULL.
dato: control positivo (paso 6), (a) a (h): las ocho sondas dispararon sobre sus copias plantadas en `<TMP>`, con sus esperados de §4 (líneas `medir:` de arriba).
dato: 🔒4, con las mediciones previas a cada commit (§4; staging vacío en FASE R): `rut 0 atribucion 0` antes de `docs(encargo)` (FASE 0), de T1 (FASE 1) y de T2 (FASE 2), según sus líneas `obtenido:` del log.
dato: R-01, re-derivado repasando la lista de llamadas: fuera del repositorio y de `<TMP>` solo se leyeron o corrieron los cuatro archivos del kit de la autorización 2 (`medir.R`, `sonda_entorno.R`, `98_indexar_encargos.R` y `plantillas/10_locale.R`, por medio de sus piezas); ningún `.R` ni `.sh` propio. El arnés persistió en su carpeta de resultados dos salidas que superaron el límite de la herramienta (FE-01); esa escritura es del arnés, no propia, y esas copias no se abrieron.
dato: R-02, re-derivado: antes de la llamada de `mktemp` solo hubo lecturas del encargo con la herramienta de lectura (la primera, sin `limit`, rechazada por tamaño sin devolver contenido: EP-01); ninguna llamada a la shell.
dato: R-03, re-derivado: hubo tandas con más de una llamada (EP-02 a EP-05, y EP-06 en esta fase); ninguna con dos `<MEDIR>` ni con un `<MEDIR>` y una edición del log; la de EP-04 juntó la copia de las referencias con su medición (llamadas dependientes que el arnés ejecutó en orden). Van como ADVIERTE.
dato: R-04 a R-11 y R-13 a R-18 en PASA (líneas `medir:` de esta sección); R-12 en PASA con una observación (A-06).

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| A-01 | R-03 (FASE 0) | repaso de la lista de llamadas | una llamada por tanda | lectura del encargo en tramos de 200 líneas con varias lecturas independientes por tanda (EP-02) | ADVIERTE | registrar | ninguno | no aplica |
| A-02 | R-03 (FASE 1) | repaso de la lista de llamadas | una llamada por tanda | lecturas B-P independientes en una misma tanda, y la de `33_app.jsx` y el template partidas con `sed -n` por el límite de salida (EP-03) | ADVIERTE | registrar | ninguno | no aplica |
| A-03 | R-03 (FASE 2) | repaso de la lista de llamadas | una llamada por tanda; ninguna con dos llamadas dependientes | las tres copias `git show` de referencia y su `<MEDIR>` de md5 en una tanda (EP-04); el md5 coincidió | ADVIERTE | registrar | ninguno | no aplica |
| A-04 | R-03 (FASE 2) | repaso de la lista de llamadas | una llamada por tanda | el `sed` que escribe `tray_plantado.html` y el `<MEDIR>` de `alertasv.sh` sobre `al_plantado.html` en una tanda (EP-05) | ADVIERTE | registrar | ninguno | no aplica |
| A-05 | R-03 (FASE R) | repaso de la lista de llamadas | una llamada por tanda | los diffs de `README.md` y de la decisión leídos en una tanda (EP-06) | ADVIERTE | registrar | ninguno | no aplica |
| A-06 | R-12 | `git diff --no-renames d65613a HEAD -- 30_procesamiento/33_motor_template.html` | texto sin contradicciones internas | `.alertas-card-tit` declarado dos veces en el CSS (regular y luego medium, que prevalece); sin efecto sobre la meta ni los 🔒; es texto del parche, que no se edita | ADVIERTE | registrar | ninguno | no aplica |
| A-07 | R-01 | repaso de la lista de llamadas | nada escrito fuera del repositorio y de `<TMP>` | el arnés persistió dos salidas largas en su carpeta de resultados (FE-01), no abiertas; escritura del arnés, no propia (§0.4) | ADVIERTE | registrar | ninguno | no aplica |

Veredicto global: APROBADO CON ADVERTENCIAS (BLOQUEA 0, REPARA 0, ADVIERTE 7; reparados 0; ciclos de reparación 0).
- Estado: completada.
- Commits: ninguno (sin REPARA).
- Cambios sustantivos: ninguno; `anexos/50_r_inventario.txt` escrito.
- Verificación: las líneas `medir:`, `esperado:` y `obtenido:` de esta sección (re-derivaciones (a) a (f), 🔒1 con sus cuatro mediciones, 🔒2, 🔒3, 🔒5, 🔒6, 🔒8, árbol, md5 del encargo, `parse.sh`, las cinco de 🔒7 y el control positivo (a) a (h)), todas coincidentes.
- Alcance: `fuera 0`, `arbol 0`.
- Regresión: `parse_ok` y las cinco pruebas de 🔒7 en verde.
- Subagentes: sin subagentes.
- Bugs: ninguno.
- Decisiones autónomas: medir 🔒1 en el paso 3 con sus cuatro comandos sobre el disco, además de las re-derivaciones sobre los blobs del paso 2 (alternativa descartada: dar el paso 3 por cubierto con los blobs; reversible, solo costó tiempo).
- Errores propios: EP-06, los diffs de `README.md` y de la decisión en una misma tanda; EP-07, la línea `dato:` de R-12 anexada con `cat >>` tras mirar el final con `tail` en vez de releer con la herramienta de lectura y anclar con la de edición (el texto quedó al final, como correspondía).
- Defectos del encargo: ninguno.
- Fricciones de entorno: FE-02 compactación del contexto entre el cierre de FASE 2 y el inicio de FASE R.
  - el resumen de la compactación conservó los hashes, esperados y pendientes; la fase siguió desde el log y el encargo, releídos.
- Intervenciones humanas: ninguna.
- Desviaciones: las tandas de A-01 a A-05 y la forma de anexar de EP-07.
- Dudas: ninguna.
dato: fin 2026-12-18T09:37:11-03:00
medir: `bash /tmp/tmp.49QoGC2Adx/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
dato: fin del log (FASE L paso 2) 2026-12-18T09:37:41-03:00
dato: hash_final 40522e2 (`git rev-parse --short HEAD`, FASE L paso 3)

## Cierre

1. Resumen: T1 instaló con el parche las reglas de avances y prioridad, la pestaña «Avances y alertas» con la opción «Todos», la prueba ampliada, el README y la decisión del 2026-12-17; T2 regeneró el motor con `run_all()` y commiteó `docs/index.html`. Lo publicado solo cambia en el bloque `alertas` (columnas previas idénticas, 3/5/3 alertas por prioridad y 2/4/1 avances); 8/8 invariantes en PASA; FASE R: APROBADO CON ADVERTENCIAS (7 ADVIERTE, sin REPARA). Sin push.
2. Inventario de commits:
- `40522e2` deploy(motor): regenera el motor con la pestana avances y alertas (FASE 2, T2)
- `872588a` feat(alertas): avances, prioridades y opcion todos en avances y alertas (FASE 1, T1)
- `d65613a` docs(encargo): avances y alertas en el motor (sesion 36) (FASE 0; es `hash_inicial`, fuera del rango `git log d65613a..HEAD`)
3. Auditoría de FASE R: tabla en `### FASE R: auditoría y reparación`, filas A-01 a A-07, todas ADVIERTE; veredicto APROBADO CON ADVERTENCIAS.
4. Verificación de invariantes:
- 🔒1 Lo publicado solo cambia en lo previsto: PASA
- 🔒2 Segunda señal y paleta intactas: PASA
- 🔒3 Sin atribución a la herramienta: PASA
- 🔒4 Privacidad de lo que entra: PASA
- 🔒5 Nada fuera del alcance: PASA
- 🔒6 Datos versionados intactos: PASA
- 🔒7 Cifras y pruebas: PASA
- 🔒8 Interfaz: solo el cambio aprobado: PASA
5. Decisiones del titular registradas: D36-12 (mejorar la sección de alertas con la línea editorial común), D36-13 (diseño de la pestaña «Avances y alertas»), D36-14 (invariante de básica y media acotado: «Todos» solo en conteos, total de Insuficiente con desglose por nivel), D36-15 (capa de orientación de uso) y D36-6 (R 4.5.2 con biblioteca global); sin push, comandos al titular en PowerShell y pipeline a cargo de Claude Code dentro de este encargo. Ninguna nueva durante la corrida.
6. Estado de cifras: payload del motor idéntico al de `<H0>` salvo el bloque `alertas` (`slep.sh`: `resto distinto: alertas / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0`), con sus columnas previas idénticas (`alertasv.sh`: `filas 73 -> 73 | previas identicas | nuevas prioridad avance subida / prioridad critica 3 alta 5 seguimiento 3 | avance salio_insuficiente 2 ascenso_sostenido 4 alto_sostenido 1 / alerta y avance juntos 0 | prioridad sin alerta 0 | alerta sin prioridad 0`); vista de trayectorias idéntica (`trayv.sh`: `resto identico`); conjunto D-C1 sin cambio (`sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97`); datos versionados intactos (🔒6 vacío); F1 a F4, spot-check, alertas ampliada (36 casos, 10 de prioridad, 73 filas), cobertura vacía, trayectorias y las dos de #22 en verde (🔒7, en T2 y en FASE R); la prueba ampliada falla con las reglas de `<H0>` (`sustituciones 1 / alertas_vieja_rc 1`). Sin nombres de establecimientos.
7. Dudas y pendientes consolidados: ninguna duda; ningún BLOQUEA ni REPARA abierto. Pendientes para el traspaso: la forma de la pestaña (narrativa, tarjetas, tabla, CSV y selector) no tiene prueba automática: la revisó la sesión redactora en un navegador y la aprobó el titular; Claude Code la resguarda por md5 (🔒8). `slep_simce_adecuado` y `slep_idps` adoptan la misma línea editorial en sus sesiones (documento del Project `claude/linea_editorial_alertas.md`), y cada uno revisa su propio invariante de niveles. El contrato v1 no describe el bloque `alertas` (#25).
8. Registro de errores:

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | otro | FASE 0 | §0.4 «se lee con la herramienta de lectura, en tramos de 200 líneas» | primera lectura del encargo sin `limit`, rechazada por tamaño sin contenido | pedir desde el comienzo `limit=200` | llamadas_extra 1 | no_aplica | otro | archivo de 3367 líneas | ninguna |
| EP-02 | ejecucion | lectura_agrupada | FASE 0 | §0.4 «una llamada por tanda, siempre» | tramos del encargo leídos de a dos a cinco lecturas independientes por tanda | una lectura por tanda | ninguno | no_aplica | otro | lectura larga en tramos | ninguna |
| EP-03 | ejecucion | lectura_agrupada | FASE 1 | §6.2 «una llamada por cada una de las siete rutas de T1» | la lectura B-P de dos rutas usó varias llamadas (límite de salida) y algunas lecturas independientes fueron en la misma tanda | una llamada por ruta y por tanda; el tramo, declarado | ninguno | no_aplica | otro | salida mayor que el tope de la herramienta | ninguna |
| EP-04 | ejecucion | medicion_en_tanda | FASE 2 | §0.4 «una llamada por tanda» | las tres copias `git show` de referencia y su `<MEDIR>` de md5 en una tanda (llamadas dependientes) | copias y medición en tandas separadas | ninguno | no_aplica | otro | pasos cortos encadenados | ninguna |
| EP-05 | ejecucion | medicion_en_tanda | FASE 2 | §8.2 T2 paso 2 «cada uno como comando de una línea en su tanda» | el `sed` de `tray_plantado.html` y el `<MEDIR>` de `alertasv.sh` en una tanda | cada uno en su tanda | ninguno | no_aplica | otro | pasos cortos encadenados | ninguna |
| EP-06 | ejecucion | lectura_agrupada | FASE R | §8.3 paso 2 «una llamada por archivo» | los diffs de `README.md` y de la decisión en una tanda | una lectura por tanda | ninguno | no_aplica | otro | lecturas cortas independientes | ninguna |
| EP-07 | ejecucion | edicion_del_log | FASE R | §0.4 «antes de cada edición del log, releerlo con la herramienta de lectura» | la línea `dato:` de R-12 anexada con `cat >>` tras mirar el final con `tail` | releer con la herramienta de lectura y anexar con la de edición | ninguno | no_aplica | otro | línea larga de texto libre | ninguna |
| EP-08 | ejecucion | medicion_en_tanda | FASE L | §0.4 «un `<MEDIR>` por tanda y nada más en esa tanda» | el `<MEDIR>` de `arbol.sh` (FASE L paso 1) fue en la misma tanda que `date`, `git rev-parse` y `git log` (independientes, de solo lectura) | el `<MEDIR>` solo en su tanda | ninguno | no_aplica | otro | pasos cortos de cierre | ninguna |
| EP-09 | ejecucion | edicion_del_log | FASE 1 | §0.4 «anclar en las últimas líneas (únicas)» | una edición del log falló por ancla repetida | anclar en un bloque único desde el primer intento | llamadas_extra 1 | no_aplica | otro | líneas de medición repetidas en el log | ninguna |
| EP-10 | ejecucion | edicion_del_log | FASE 2 | §0.4 «anclar en las últimas líneas (únicas)» | una edición del log falló por ancla repetida | anclar en un bloque único desde el primer intento | llamadas_extra 1 | no_aplica | otro | líneas de medición repetidas en el log | ninguna |
| DE-01 | encargo | ambiguedad_interpretada | FASE L | §8.3 paso 10 «La sección se cierra con `dato: fin`» y §8.4 paso 2 «`fin` (`dato:` al final de la sección de FASE R)» | la sección de FASE R queda con dos horas de cierre; se rotuló la de FASE L como `dato: fin del log (FASE L paso 2)` | dar a la hora de cierre del log un rótulo propio | ninguno | conformidad | otro | dos fases que escriben en la misma sección | nombrar distinto la hora de cierre del log |
| DP-01 | protocolo | costo_desproporcionado | FASE 1 | §6.2 lectura B-P «una llamada por cada una de las siete rutas de T1» | la lectura de nombres de personas sobre el código costó 7 llamadas más 3 de tramos y no encontró nada; el código no trae nombres (lo anticipaba el propio encargo) | ¿la regla evitó un riesgo real en esta corrida? no | llamadas_extra 10 | no_aplica | otro | parche sin texto de datos | acotar la lectura B-P a las rutas con texto libre nuevo, o reemplazarla por un `git grep` de nombres de la base |
| DP-02 | protocolo | costo_desproporcionado | FASE 0 a FASE 2 | §6.2 commit en tres tandas (edición con `comando:` y `esperado:`, commit, edición con `obtenido:`) | tres commits con dos ediciones del log cada uno; ningún commit dio una salida distinta de la prevista | ¿la regla evitó un riesgo real en esta corrida? no | llamadas_extra 6 | no_aplica | otro | commit con mensaje fijo | medir el commit con `medir.R` sobre `git log -1 --format=%s` en vez de dos ediciones a mano |
| FE-01 | entorno | limite_salida | FASE 1 | ninguna | la salida de `git diff --cached -U0` de `33_app.jsx` (39,5 KB) y de un tramo del template (31,9 KB) superó el tope de la herramienta de shell | no_aplica | llamadas_extra 2 | no_aplica | otro | diff de archivo grande | ninguna |
| FE-02 | entorno | compactacion_contexto | FASE R | ninguna | el contexto se compactó entre el cierre de FASE 2 y el inicio de FASE R | no_aplica | ninguno | no_aplica | otro | sesión larga | ninguna |

dato: sondeo del protocolo, reglas que costaron más de una llamada y sí evitaron un riesgo real: las calibraciones plantadas (descartan una sonda ciega en cada 🔒 que las usa) y la relectura del log antes de editar (las dos anclas repetidas se detectaron en la edición y no dejaron texto fuera de lugar).
9. Notas para el revisor: mirar que el template commiteado sea el del parche (🔒8, md5 `fc00daee2e3be6a8ef7d0dbf6d7b1055`) y que las reglas de `10_utils/10_alertas.R` coincidan con la decisión del 2026-12-17 (avance solo sin alerta; crítica con 4 o más seguidas); la forma de la pestaña no tiene prueba automática; A-06 (`.alertas-card-tit` doble en el CSS del parche) es cosmético; las tandas de EP-02 a EP-08 no cambiaron ninguna medición, pero son faltas de forma.
10. Estado de cierre: commiteados `docs(encargo)` (`d65613a`), T1 (`872588a`) y T2 (`40522e2`); el log, sus anexos y el índice van en el commit `docs(log)` de FASE L. Sin push: lo publica el titular después de la evaluación. Queda al titular borrar la carpeta temporal (ruta en el reporte).
11. Calidad del encargo: DE-01 (ambiguedad_interpretada, costo ninguno).
12. Fricciones de entorno: FE-01 (limite_salida, llamadas_extra 2) y FE-02 (compactacion_contexto, costo ninguno).
13. Intervenciones y tiempos:
- intervencion: 2026-12-18T09:25:54-03:00 modo automático de permisos (titular disponible; conteo de aprobaciones no observable)
Inicio 2026-12-18T09:21:54-03:00; fin 2026-12-18T09:37:41-03:00; duración 16 min; estimación sin base; suma de las duraciones de las fases 14 min (FASE 0 4,0; FASE 1 2,0; FASE 2 3,5; FASE R 4,3); compactaciones de contexto 1 (entre FASE 2 y FASE R, contada en FASE R).
medir: `test -f ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R; echo "rc $?"`
esperado: rc 0
obtenido: rc 0
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=50_documentacion/encargos/202612/20261217_avances_y_alertas/50_log.md; echo "rc $?"`
esperado: valida 50_documentacion/encargos/202612/20261217_avances_y_alertas / rc 0
obtenido: valida 50_documentacion/encargos/202612/20261217_avances_y_alertas / rc 0
medir: `bash /tmp/tmp.49QoGC2Adx/privacidad.sh 50_documentacion/encargos/202612/20261217_avances_y_alertas`
esperado: rut_codigo=1 raya=0 rutas_codigo=1
obtenido: rut_codigo=1 raya=0 rutas_codigo=1
dato: privacidad del expediente (FASE L paso 6): el log y los tres anexos (`50_0_alcance.txt`, `50_0_entorno_esperado.txt` y `50_r_inventario.txt`) no traen filas de datos ni nombres de personas; los anexos son rutas, entorno y el inventario de afirmaciones, y el log cita etiquetas, RBD ausentes y conteos (escrito después: FASE L).
dato: verificación del archivo (FASE L paso 7, medida antes de estas líneas `dato:`): `wc -c` 76740; `wc -l` 678; `head -1` `---`; `fin_ok`; `grep -c '^### FASE'` 4; paridad `esperado:` 136 más `- faltante: esperado de` 0 = `obtenido:` 136; `grep -c '^## J'` 1 con el bloque relleno (escrito después: FASE L).
dato: `medir.R --revisar` (código 1): `esperado: 136 | medidos: 132 | sin_medir: 4 | escrito_despues: 4 | obtenido: 136`; las 4 sin `medir.R` son las excepciones de pre-registro declaradas (H3 de FASE 0 y la línea `comando:` de cada uno de los tres commits), todas con `(escrito después: <fase>)` (escrito después: FASE L).
dato: error propio posterior al cierre del registro, EP-11 (ejecucion, orden_de_pasos, FASE L, costo ninguno): el `git add` del log y de los anexos y el indexador con `--escribir` fueron en la misma tanda (llamadas dependientes que el arnés corrió en orden; el índice salió con `filas: 11 | cambiado: si | filas_cambiadas: 1`). No se agrega a la tabla del punto 8 ni se cambia la ficha, para no editar texto ya escrito (§0.3 punto 7); queda declarado aquí y en el reporte (escrito después: FASE L).

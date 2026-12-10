---
expediente: 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central
repo: slep_categoria_desempeno
protocolo: "v1.16"
encargo_md5: "435a2a0ce4b39f8c09b8a350882d184b"
origen: ninguno
inicio: 2026-12-10T10:52:10-03:00
fin: 2026-12-10T11:08:14-03:00
hash_inicial: "053656f"
hash_final: "3b4c4ae"
auditoria_redaccion: {nivel: 3, puntaje: 5, rondas: 1, bloquea: 0, corregir: 6, menor: 12, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 3, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 1, reparados: 0}
invariantes: {pasa: 7, total: 7}
errores_por_origen: {ejecucion: 6, encargo: 0, protocolo: 0, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 2
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-5, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: sin_base, duracion_min: 16, espera_humana_min: no_medible, duracion_activa_min: 13, desvio_estimacion: no_medible}
push: "no"
---

# Log: Categoría de Desempeño 2026 de Costa Central (sesión 34)

Motor con año vigente por territorio y 2026 de Costa Central, resto del país sin cambio (D-S33-9, opción A)

- Fecha: 2026-12-10T10:52:10-03:00
- Repo y rama: slep_categoria_desempeno, `main`
- EXPEDIENTE: 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central; ORIGEN: ninguno
- ENTORNO: estación Windows (`estacion_windows`), bash de Git para Windows, R 4.6 con biblioteca global (`Rscript --no-init-file`), Node y npx, raíz del repositorio
- EJECUCIÓN: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0 (subagentes usados: 0, por contrato)
- ESTIMACIÓN: sin base (n < 5)
- AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 5: C1, C2, C8); anexo al final del encargo
- FASE −1: no aplica (titular presente durante toda la corrida)
- **Grafo:** T1 (código del motor); T2 (insumos 2026) requiere T1; T3 (regeneración y commit del motor) requiere T2; FASE R y FASE L fuera del grafo
- Sin subagentes.
- Topes: 3 intentos por bug, 2 ciclos de reparación en FASE R, 1 reintento por causa transitoria.
- `<TMP>` y `<TMPW>`: medidos en FASE 0.

## J. Juicio
- Meta y resultado: publicar en el motor la Categoría de Desempeño 2026 del SLEP Costa Central con año vigente por territorio, resto del país sin cambio → cumplida.
- Estado por tarea: T1 completada (14ba0cc); T2 completada (dc460a7); T3 completada (3b4c4ae).
- Commits: 3 en 053656f..3b4c4ae (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/1; reparados 0; abiertos 0 (ninguno).
- Auditoría de redacción: nivel 3 (puntaje 5); rondas 1; BLOQUEA/CORREGIR/MENOR = 0/6/12; MENOR abiertos 0.
- Invariantes: 7/7 PASA; FALLA: ninguno.
- Cifras críticas: resto del país idéntico (evidencia: 🔒1); agregadas 8/2/73; vigente nacional 2019; pruebas verdes; M-DERIVA medida.
- Decisiones autónomas de mayor riesgo: R-21 juzgado ADVIERTE en vez de REPARA (alternativa descartada: reparar faltas de forma ya ocurridas, que exigiría editar evidencia del log; reversible por la sesión redactora).
- Desviaciones respecto del encargo: modo de permisos automático desde 10:55:10 por decisión del titular (el encargo preveía `default`); faltas de forma EP-01 a EP-06 (tandas y lectura), sin efecto en la meta ni en los invariantes.
- Calidad del encargo: 0 defectos; escapo_a: ninguno.
- Dudas abiertas: 0.
- Errores propios: 6 registrados (EP-01 a EP-06); ninguno costó más de un turno.
- Qué debe verificar el revisor por sí mismo: `git show --stat` de 14ba0cc, dc460a7 y 3b4c4ae, y el sitio local `docs/index.html` en el SLEP Costa Central, en Viña del Mar y en la comparación.
- No publicado / queda al usuario: sin push por contrato (lo publica el titular después de la evaluación); la revisión visual; el contrato v2.
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:16 (ficha; activa 13); compactaciones de contexto 0.

## Registro por fase

### FASE 0: arranque, log, punto de retorno y calibraciones

dato: inicio 2026-12-10T10:52:10-03:00
dato: excepción de pre-registro (§0.4): los pasos 1 a 3 corrieron antes de que existiera el log; sus resultados se copian aquí como `dato:`, sin `esperado:`.
dato: paso 1, directorio de trabajo = raíz del repositorio: sí (las dos primeras líneas de la llamada de `mktemp` coinciden)
dato: paso 1, `<TMP>` creado bajo `/tmp/`: sí
dato: paso 2, `<TMPW>` impreso a la terminal (no se escribe aquí)
dato: paso 3, testigo `00_testigo.txt` escrito, leído y editado con las herramientas de archivos: sí
dato: línea de lanzamiento (§12) presente en el mensaje del titular: «Ejecuta el encargo 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md.» / «Memoria automática de Claude Code: apagada.» / «Estoy presente durante toda la corrida: apruebo cada diálogo de permisos cuando aparezca. Sin push.»
dato: lecturas previas: solo el encargo con la herramienta de lectura (tramos de 200 líneas salvo el primero, de 270 por el tope de la herramienta), sin la shell
dato: paso 4, `mkdir -p <A>`: hecho

comando: bash -c 'for f in encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R; do git -C ../herramientas_dev hash-object $f; done'
esperado: 59c159066a5089c8710d45c25c9e32cc61829b46 / 076855cea5d65a8dab3434c60018ac0ed9d79654 / dc4ac165c37b72e80615df1b5916c15cb096a398 / fef0ed3ca3006d3a46386e68a053693e5743d20e
obtenido: 59c159066a5089c8710d45c25c9e32cc61829b46 / 076855cea5d65a8dab3434c60018ac0ed9d79654 / dc4ac165c37b72e80615df1b5916c15cb096a398 / fef0ed3ca3006d3a46386e68a053693e5743d20e (escrito después: FASE 0)
dato: intervención del titular 2026-12-10T10:55:10-03:00: cambió el modo de permisos de la sesión a automático (mensaje durante la corrida: «Cambié a modo automático de permisos; anótalo como intervención del titular con su hora y sigue.»). Hora medida con `date -Iseconds` al recibir el mensaje.
medir: `grep -c "$(printf "\r")" 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_log.md`
esperado: 0
obtenido: 0
medir: `grep -c "$(printf "\r")" 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md`
esperado: 0
obtenido: 0
medir: `md5sum /tmp/tmp.jr3RYSGk26/extraer.sh | cut -c1-32`
esperado: 80ce4a2231080fd94e2535622c1ed727
obtenido: 80ce4a2231080fd94e2535622c1ed727
medir: `for p in arbol.sh atrib.sh staged.sh alcance.sh privacidad.sh anclas.sh senal.sh mderiva.sh babel.sh entorno.sh parse.sh pipeline.sh pruebas.sh payload.sh xlsx.sh; do bash /tmp/tmp.jr3RYSGk26/extraer.sh 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md $p /tmp/tmp.jr3RYSGk26/$p; done`
esperado: 983543f07c2dd53f042740ab9d9eb823 / b95575ba1b06327f9384b9ef02907061 / bc26e5d8fb908f66b551aca95745fb33 / ea1c224060f6ac09be978d47bc44a290 / c1c8e69a4fa624a3cde7c322ab683758 / a1ed633e12e401d982af1a0fac535555 / 7dbb5e7600044b6748a4225db9d2fcf2 / db687a4ee710475e7e7eeaa5af9f8aa1 / d54c293e1a315d9f368fa251f4658c2c / 4996a3b3faf2fd74cbf2a63834bd44d9 / fbbe8639c6f806af816d450bad6b4782 / c5cfae4bef4bf88d42457c906c9db066 / c6bf466186c6081813c9f2585b047eb5 / 0dab64a30a2f8da11d117a4acb02bd65 / 9de80d21f0ce228b245b8d03d6e2b14b
obtenido: 983543f07c2dd53f042740ab9d9eb823 / b95575ba1b06327f9384b9ef02907061 / bc26e5d8fb908f66b551aca95745fb33 / ea1c224060f6ac09be978d47bc44a290 / c1c8e69a4fa624a3cde7c322ab683758 / a1ed633e12e401d982af1a0fac535555 / 7dbb5e7600044b6748a4225db9d2fcf2 / db687a4ee710475e7e7eeaa5af9f8aa1 / d54c293e1a315d9f368fa251f4658c2c / 4996a3b3faf2fd74cbf2a63834bd44d9 / fbbe8639c6f806af816d450bad6b4782 / c5cfae4bef4bf88d42457c906c9db066 / c6bf466186c6081813c9f2585b047eb5 / 0dab64a30a2f8da11d117a4acb02bd65 / 9de80d21f0ce228b245b8d03d6e2b14b
medir: `for p in verificar_payload.R universo_xlsx.R babel.config.json motor.patch datos.patch; do bash /tmp/tmp.jr3RYSGk26/extraer.sh 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md $p /tmp/tmp.jr3RYSGk26/$p; done`
esperado: 5f80e76ffe656718df7d484954ddc5ab / 4c06e8f56042f0062b0f8f9f50646a58 / deba4b98f27f9c1db7b19787a7762bc1 / a30852cf12d17f0f6743dbb2d20a1772 / 23076f004096c8091952cb666cf2286a
obtenido: 5f80e76ffe656718df7d484954ddc5ab / 4c06e8f56042f0062b0f8f9f50646a58 / deba4b98f27f9c1db7b19787a7762bc1 / a30852cf12d17f0f6743dbb2d20a1772 / 23076f004096c8091952cb666cf2286a
medir: `bash /tmp/tmp.jr3RYSGk26/extraer.sh 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md 50_0_alcance.txt 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/anexos/50_0_alcance.txt`
esperado: 903dd671fe8743592aa609b2c55e695a
obtenido: 903dd671fe8743592aa609b2c55e695a
medir: `for f in /tmp/tmp.jr3RYSGk26/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok`
esperado: sintaxis_ok
obtenido: sintaxis_ok
medir: `bash /tmp/tmp.jr3RYSGk26/extraer.sh 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md no_existe /tmp/tmp.jr3RYSGk26/vacio.txt`
esperado: d41d8cd98f00b204e9800998ecf8427e
obtenido: d41d8cd98f00b204e9800998ecf8427e
medir: `git rev-parse --abbrev-ref HEAD`
esperado: main
obtenido: main
medir: `git rev-parse --short HEAD`
esperado: ce65caa
obtenido: ce65caa
medir: `git rev-list --left-right --count @{u}...HEAD`
esperado: 0	0
obtenido: 0	0
medir: `git remote get-url origin`
esperado: https://github.com/tomgc/slep_categoria_desempeno.git
obtenido: https://github.com/tomgc/slep_categoria_desempeno.git
medir: `bash /tmp/tmp.jr3RYSGk26/arbol.sh`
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
dato: `git status --porcelain --no-renames --untracked-files=all` (salida completa): ?? 50_documentacion/andamios/20261210_errores_asistente_sesion34.md / ?? 50_documentacion/andamios/20261210_pendientes_sesion34.md / ?? 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md / ?? 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_log.md / ?? 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/anexos/50_0_alcance.txt (las tres del expediente más los dos registros de la sesión 34)
dato: archivos de memoria de Claude Code cargados al iniciar, según el contexto de la sesión: ninguno; la línea «Memoria automática de Claude Code: apagada.» está presente en el mensaje de lanzamiento. El contexto sí trae el `CLAUDE.md` del proyecto (contrato operativo, §0.4) y un recordatorio del entorno con datos de la cuenta; no se siguen como reglas del encargo.
dato: encargo_md5, forma exacta de `md5sum <EXP>/50_encargo.md`: `435a2a0ce4b39f8c09b8a350882d184b *50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md`
dato: auditoria_redaccion del anexo del encargo: nivel 3, puntaje 5, rondas 1, BLOQUEA 0, CORREGIR 6, MENOR 12, MENOR abiertos 0, condición completa
medir: `git diff --cached --name-status --no-renames`
esperado: A	50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md
obtenido: A	50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md
medir: `bash /tmp/tmp.jr3RYSGk26/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
comando: git commit -m "docs(encargo): categoria 2026 de costa central (sesion 34)" -- 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md
esperado: [main <hash>] docs(encargo): categoria 2026 de costa central (sesion 34)
obtenido: [main 053656f] docs(encargo): categoria 2026 de costa central (sesion 34) (escrito después: FASE 0)
dato: hash_inicial 053656f (`git rev-parse --short HEAD` después del commit `docs(encargo)`)
medir: `bash /tmp/tmp.jr3RYSGk26/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
medir: `bash /tmp/tmp.jr3RYSGk26/extraer.sh 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md 50_0_entorno_esperado.txt 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/anexos/50_0_entorno_esperado.txt`
esperado: 31723e27dbf5cc6d220a78f9b1ac62ba
obtenido: 31723e27dbf5cc6d220a78f9b1ac62ba
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/anexos/50_0_entorno_esperado.txt | tail -1`
esperado: comparadas: 7 | difieren: 0
obtenido: comparadas: 7 | difieren: 0
medir: `git -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R | wc -l`
esperado: 0
obtenido: 0
medir: `bash /tmp/tmp.jr3RYSGk26/anclas.sh`
esperado: a7f35c4be1a66a582f9f9b97de31b1da / e426f50d6186e728706c80491841e3c6 / 707fcdfdc040dd0176f77de3d2d4f116 / 09e297abf64bd959ec059275f13f086d / 10e63e69293ae5122b4ffd781c539054 / ac828eb65b82654b9eee5c1a1c7d4f1b / a1b5fe268366fc3b204af94a8371dcb7 / 06838f335ccb893380908cde88ca85a0 / 485ca505db06bdfbd234931810d08250 / dcb1e353094f265bae9c7e0f696fbc98 / 17312acd73a411fa630e1c0bda4c30eb / ausente / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81
obtenido: a7f35c4be1a66a582f9f9b97de31b1da / e426f50d6186e728706c80491841e3c6 / 707fcdfdc040dd0176f77de3d2d4f116 / 09e297abf64bd959ec059275f13f086d / 10e63e69293ae5122b4ffd781c539054 / ac828eb65b82654b9eee5c1a1c7d4f1b / a1b5fe268366fc3b204af94a8371dcb7 / 06838f335ccb893380908cde88ca85a0 / 485ca505db06bdfbd234931810d08250 / dcb1e353094f265bae9c7e0f696fbc98 / 17312acd73a411fa630e1c0bda4c30eb / ausente / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81
medir: `git check-ignore -v 20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx`
esperado: .gitignore:31:*.xlsx	20_insumos/cdb_2026.xlsx / .gitignore:31:*.xlsx	20_insumos/cdm_2026.xlsx
obtenido: .gitignore:31:*.xlsx	20_insumos/cdb_2026.xlsx / .gitignore:31:*.xlsx	20_insumos/cdm_2026.xlsx
medir: `bash /tmp/tmp.jr3RYSGk26/entorno.sh /tmp/tmp.jr3RYSGk26`
esperado: paquetes TRUE / node si / npx si
obtenido: paquetes TRUE / node si / npx si
medir: `bash /tmp/tmp.jr3RYSGk26/babel.sh /tmp/tmp.jr3RYSGk26`
esperado: rc 0
obtenido: rc 0
medir: `bash /tmp/tmp.jr3RYSGk26/mderiva.sh /tmp/tmp.jr3RYSGk26/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html`
esperado: template 96e583b258e65830da3f60fdf4326f7a 1635 | retrans 96e583b258e65830da3f60fdf4326f7a 1635 | distintas 0
obtenido: template 96e583b258e65830da3f60fdf4326f7a 1635 | retrans 96e583b258e65830da3f60fdf4326f7a 1635 | distintas 0
medir: `bash /tmp/tmp.jr3RYSGk26/atrib.sh plantado /tmp/tmp.jr3RYSGk26/atrib_plantado.txt`
esperado: atribucion 1
obtenido: atribucion 1
medir: `bash /tmp/tmp.jr3RYSGk26/atrib.sh ce65caa HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.jr3RYSGk26/staged.sh plantado /tmp/tmp.jr3RYSGk26/staged_plantado.txt`
esperado: rut 1 atribucion 1
obtenido: rut 1 atribucion 1
medir: `bash /tmp/tmp.jr3RYSGk26/arbol.sh archivo /tmp/tmp.jr3RYSGk26/arbol_plantado.txt`
esperado: arbol 2 / ?? x.txt / M .gitignore
obtenido: arbol 2 / ?? x.txt / M .gitignore
medir: `bash /tmp/tmp.jr3RYSGk26/alcance.sh 05a470e ce65caa 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/anexos/50_0_alcance.txt | head -1`
esperado: fuera 41
obtenido: fuera 41
medir: `bash /tmp/tmp.jr3RYSGk26/alcance.sh 053656f HEAD 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 05a470e ce65caa -- 20_insumos 40_salidas`
esperado: D	20_insumos/auxiliares/202602_Listado_SLEP_2026_vf.xlsx / A	20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx
obtenido: D	20_insumos/auxiliares/202602_Listado_SLEP_2026_vf.xlsx / A	20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx
medir: `bash /tmp/tmp.jr3RYSGk26/senal.sh /tmp/tmp.jr3RYSGk26/senal_plantado.jsx 30_procesamiento/33_generar_html.R`
esperado: senal 5
obtenido: senal 5
medir: `bash /tmp/tmp.jr3RYSGk26/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.jr3RYSGk26/xlsx.sh /tmp/tmp.jr3RYSGk26 /tmp/tmp.jr3RYSGk26/xlsx_plantado.csv`
esperado: xlsx_plantado.csv celdas 6 rut 1 cols 1 rbd 1 excluidos 1
obtenido: xlsx_plantado.csv celdas 6 rut 1 cols 1 rbd 1 excluidos 1
medir: `bash /tmp/tmp.jr3RYSGk26/privacidad.sh /tmp/tmp.jr3RYSGk26/priv`
esperado: rut_codigo=0 raya=1 rutas_codigo=0
obtenido: rut_codigo=0 raya=1 rutas_codigo=0
dato: H2, claves completas de la sonda (segunda corrida, sin `tail`): sistema: windows / r_version: 4.6.2 / rscript_en_path: si / locale_inicial: Spanish_Chile.utf8 / locale_utf8: si / locale_ctype: Spanish_Chile.utf8 / shell: bash.exe / bash_en_path: 5.3.15 / git: 2.56.0 / claude: 2.1.341 / zona_horaria: America/Santiago / modo_permisos: no_medible / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: ausente / var.LC_CTYPE: Spanish_Chile.utf8 / comparadas: 7 | difieren: 0
dato: rama de H5 aplicada: ninguna (paquetes TRUE, node si, npx si, Babel `rc 0`, M-DERIVA de partida `distintas 0`)
dato: H6, archivos plantados `atrib_plantado.txt` y `arbol_plantado.txt` escritos con la herramienta de escritura en `<TMPW>`; `staged_plantado.txt`, `xlsx_plantado.csv`, `senal_plantado.jsx` y el expediente plantado `priv/` con los comandos de una línea del paso 11

Premisas de §1:
- `main` = `ce65caa`, `0	0` con `@{u}`, sin stash, un worktree, remoto `tomgc/slep_categoria_desempeno`: medidas (paso 6), iguales.
- Sin seguimiento fuera del expediente solo los dos registros de la sesión 34: medida (paso 6, `arbol 0` y el `dato:` del `git status`).
- md5 de los dos insumos 2026 e ignorados por `.gitignore:31:*.xlsx`: medidas (H4), iguales.
- Celdas, RBD, RUT y RBD excluidos de los insumos: se mide en T2 paso 1.
- R 4.6.2 con los 13 paquetes, Node y npx: medidas (H2 y H5); la versión de arrow no se midió (no la pide ninguna medición).
- El código de `<H0>` tomaría 2026 como vigente nacional: lectura de la sesión redactora; no se mide (T1 lo reemplaza).
- Simulación del redactor (run_all, payload, pruebas, M-DERIVA, `senal 6`): se mide en T1 y T3; `senal 6` sobre `<H0>` medido en H6.
- Payload de la estación idéntico en el resto: se mide en T3 (🔒1).
- Costa Central `503`, 73 RBD en `sleps_chile.parquet`, 67 RBD en 2026: se mide en T3 (líneas de `pipeline.sh` y `agregadas 8 2 73`).
- Seis RBD de especial y adultos fuera de los insumos: se mide en T2 paso 1 (🔒7).
- `trayectoria_2019_2026` sin destino en el motor: no se mide (fuera de alcance, §11).
- `run_all()` no corre `34_exportar_contrato_categoria.R`: no se mide aquí (lectura del redactor); `pipeline.sh` corre solo `run_all()`.

- Estado: completada
- Commits: 053656f docs(encargo): categoria 2026 de costa central (sesion 34)
- Cambios sustantivos: encargo commiteado; log y anexos `50_0_alcance.txt` y `50_0_entorno_esperado.txt` creados; 22 piezas extraídas a `<TMP>`; Babel 8.1.5 instalado en `<TMP>/babel`.
- Verificación: las líneas `medir:`, `esperado:` y `obtenido:` de arriba; todas coinciden.
- Alcance: `arbol 0` antes y después del commit `docs(encargo)`.
- Regresión: no aplica (FASE 0 no toca código).
- Subagentes: sin subagentes.
- Bugs: ninguno.
- Decisiones autónomas: ninguna.
- Errores propios: EP-01: antes de la edición de cierre de esta sección leí el final del log con `tail` por la shell en vez de la herramienta de lectura (§0.4); lo corregí releyendo con la herramienta de lectura antes de editar; costo 1 llamada extra. EP-02: la primera lectura del encargo (paso 0) no llevó `limit` y la herramienta devolvió 270 líneas en vez de 200; sin efecto.
- Defectos del encargo: ninguno.
- Fricciones de entorno: ninguna.
- Intervenciones humanas:
  - 2026-12-10T10:55:10-03:00 el titular cambió el modo de permisos de la sesión a automático y pidió anotarlo (decisión durante la corrida); desde ahí los diálogos de permisos dejan de aparecer para la mayoría de los comandos.
  - aprobaciones de permisos del titular (presente; conteo no observable) hasta el cambio de modo.
- Desviaciones: el modo de permisos de la sesión pasó de `default` (lanzamiento, §12) a automático a las 10:55:10 por decisión del titular; no cambia ninguna regla del encargo. El contexto inyectado trae el `CLAUDE.md` del proyecto y un recordatorio del entorno con datos de la cuenta y una indicación de atribución en commits si la hubiera; no se siguen (prima §0.1 punto 9).
- Dudas: ninguna.
dato: fin 2026-12-10T10:58:18-03:00

### FASE 1: T1, código del motor

dato: inicio 2026-12-10T10:58:52-03:00
medir: `git apply --check /tmp/tmp.jr3RYSGk26/motor.patch; echo "rc $?"`
esperado: rc 0
obtenido: rc 0
medir: `bash /tmp/tmp.jr3RYSGk26/anclas.sh`
esperado: a7f35c4be1a66a582f9f9b97de31b1da / e3c341e2a49b3da6bb1244dfdde9a24b / 8fdb075639cc85ff317807cb229fb759 / 31b336d9dd5d6eee45e66d2966cf1ef8 / 121e1251a629b48bdc331c708da40b51 / b485008462c952f66247f417639e5d32 / d300c1a3a02c2fc08e5168a1a0cc1687 / 9b03cc03995e832162aacc686686e07b / 94f894ed4d0c392b9fb2fa750ebb22dc / 3d1928ea1050f4f989d08b9a19cfc7ff / 17312acd73a411fa630e1c0bda4c30eb / f482afc59a740eee18e83e30b1a713a3 / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81
obtenido: a7f35c4be1a66a582f9f9b97de31b1da / e3c341e2a49b3da6bb1244dfdde9a24b / 8fdb075639cc85ff317807cb229fb759 / 31b336d9dd5d6eee45e66d2966cf1ef8 / 121e1251a629b48bdc331c708da40b51 / b485008462c952f66247f417639e5d32 / d300c1a3a02c2fc08e5168a1a0cc1687 / 9b03cc03995e832162aacc686686e07b / 94f894ed4d0c392b9fb2fa750ebb22dc / 3d1928ea1050f4f989d08b9a19cfc7ff / 17312acd73a411fa630e1c0bda4c30eb / f482afc59a740eee18e83e30b1a713a3 / 9adf40d54b5a3766d26927a6652e084e / 230254e9183e0a9ceb31deb2f4250b81
medir: `bash /tmp/tmp.jr3RYSGk26/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.jr3RYSGk26/parse.sh`
esperado: parse_ok
obtenido: parse_ok
medir: `bash /tmp/tmp.jr3RYSGk26/mderiva.sh /tmp/tmp.jr3RYSGk26/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html`
esperado: template b2e3a0a90ab788fa9d9ab159f04be706 1717 | retrans b2e3a0a90ab788fa9d9ab159f04be706 1717 | distintas 0
obtenido: template b2e3a0a90ab788fa9d9ab159f04be706 1717 | retrans b2e3a0a90ab788fa9d9ab159f04be706 1717 | distintas 0
medir: `bash /tmp/tmp.jr3RYSGk26/mderiva.sh /tmp/tmp.jr3RYSGk26/babel /tmp/tmp.jr3RYSGk26/app_viejo.jsx 30_procesamiento/33_motor_template.html`
esperado: template b2e3a0a90ab788fa9d9ab159f04be706 1717 | retrans 96e583b258e65830da3f60fdf4326f7a 1635 | distintas 146
obtenido: template b2e3a0a90ab788fa9d9ab159f04be706 1717 | retrans 96e583b258e65830da3f60fdf4326f7a 1635 | distintas 146
medir: `bash /tmp/tmp.jr3RYSGk26/arbol.sh | head -1`
esperado: arbol 10
obtenido: arbol 10
medir: `md5sum 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md`
esperado: 435a2a0ce4b39f8c09b8a350882d184b *50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md
obtenido: 435a2a0ce4b39f8c09b8a350882d184b *50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md
medir: `git diff --cached --name-status --no-renames`
esperado: M	10_utils/10_configuracion.R / M	30_procesamiento/31_leer_normalizar.R / M	30_procesamiento/32_agregar_territorial.R / M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_generar_html.R / M	30_procesamiento/33_motor_template.html / A	50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md / M	tests/auditar_cifras.R / M	tests/auditar_cifras_helpers.R / M	tests/spot_check_publicado.R
obtenido: M	10_utils/10_configuracion.R / M	30_procesamiento/31_leer_normalizar.R / M	30_procesamiento/32_agregar_territorial.R / M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_generar_html.R / M	30_procesamiento/33_motor_template.html / A	50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md / M	tests/auditar_cifras.R / M	tests/auditar_cifras_helpers.R / M	tests/spot_check_publicado.R
medir: `bash /tmp/tmp.jr3RYSGk26/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
dato: `git apply /tmp/tmp.jr3RYSGk26/motor.patch` corrido después del `--check` (sin pre-registro, §0.4): `rc 0`
dato: `git show 053656f:30_procesamiento/33_app.jsx > <TMP>/app_viejo.jsx` (autorización 3) antes de la calibración de M-DERIVA
dato: lista completa de `bash <TMP>/arbol.sh` antes del `git add`: M 10_utils/10_configuracion.R / M 30_procesamiento/31_leer_normalizar.R / M 30_procesamiento/32_agregar_territorial.R / M 30_procesamiento/33_app.jsx / M 30_procesamiento/33_generar_html.R / M 30_procesamiento/33_motor_template.html / M tests/auditar_cifras.R / M tests/auditar_cifras_helpers.R / M tests/spot_check_publicado.R / ?? 50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md (exactamente los diez de T1)
dato: lectura B-P (POLITICA §3) de `git diff --cached --no-renames -U0 -- <ruta>`, una llamada por cada uno de los diez archivos: sin nombres de personas (solo nombres de SLEP, Costa Central y Marga Marga, que son territorios)
comando: git commit -m "feat(motor): anio vigente por territorio y cobertura parcial 2026 (D-S33-9)" -- 10_utils/10_configuracion.R 30_procesamiento/31_leer_normalizar.R 30_procesamiento/32_agregar_territorial.R 30_procesamiento/33_generar_html.R 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html tests/auditar_cifras.R tests/auditar_cifras_helpers.R tests/spot_check_publicado.R 50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md
esperado: [main <hash>] feat(motor): anio vigente por territorio y cobertura parcial 2026 (D-S33-9)
obtenido: [main 14ba0cc] feat(motor): anio vigente por territorio y cobertura parcial 2026 (D-S33-9) (escrito después: FASE 1)
dato: hash_t1 14ba0cc
medir: `git diff --no-renames --name-only 053656f HEAD -- docs`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.jr3RYSGk26/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.jr3RYSGk26/atrib.sh ce65caa HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.jr3RYSGk26/alcance.sh 053656f HEAD 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 053656f HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.jr3RYSGk26/arbol.sh`
esperado: arbol 0
obtenido: arbol 0

- Estado: completada
- Commits: 14ba0cc feat(motor): anio vigente por territorio y cobertura parcial 2026 (D-S33-9)
- Cambios sustantivos: `motor.patch` aplicado sin editar: `ANIO_VIGENTE_NACIONAL` y `COBERTURA_PARCIAL` en `10_configuracion.R`; guardas nuevas en 31 (años no declarados, 6.6) y 32 (`filtrar_cobertura()`, 6.4 y 6.5 con `NA`, 6.6); `meta.cobertura_parcial` y vigente nacional constante en 33; motor con año vigente por entidad, aviso de cobertura y notas metodológicas; pruebas con los años parciales; decisión nueva `20261210_decision_vigencia_por_territorio.md`.
- Verificación: `anclas.sh` con los 14 md5 de §3 (diez «después (T1)»), `senal 6`, `parse_ok`, M-DERIVA `distintas 0` y su calibración `distintas 146`; líneas `medir:` de arriba.
- Alcance: `arbol 10` antes del `git add` (exactamente los diez de T1); `fuera 0` y `arbol 0` después del commit.
- Regresión: `parse_ok` y M-DERIVA `distintas 0`.
- Subagentes: sin subagentes.
- Bugs: ninguno.
- Decisiones autónomas: ninguna.
- Errores propios: EP-03 (ocurrido en FASE 0, detectado al cerrarla): varios `<MEDIR>` se enviaron en la misma tanda de llamadas (pasos 6, 9, 10 y 11, y la apertura de H2), contra «un `<MEDIR>` por tanda» de §0.4; el log muestra sus líneas en orden y todas coinciden, así que no hubo mezcla; desde T1 va uno por tanda. EP-04: la edición del log con el `esperado:` del commit T1 y el `git commit` fueron en la misma tanda (§0.4 pide llamadas sucesivas); la edición corrió primero y el commit coincidió; sin efecto.
- Defectos del encargo: ninguno.
- Fricciones de entorno: ninguna.
- Intervenciones humanas: ninguna (modo de permisos automático desde FASE 0).
- Desviaciones: ninguna.
- Dudas: ninguna.
dato: fin 2026-12-10T11:00:51-03:00

### FASE 2: T2, insumos 2026 versionados

dato: inicio 2026-12-10T11:01:16-03:00
medir: `bash /tmp/tmp.jr3RYSGk26/xlsx.sh /tmp/tmp.jr3RYSGk26 20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx`
esperado: cdb_2026.xlsx celdas 366 rut 0 cols 0 rbd 60 excluidos 0 / cdm_2026.xlsx celdas 84 rut 0 cols 0 rbd 13 excluidos 0
obtenido: cdb_2026.xlsx celdas 366 rut 0 cols 0 rbd 60 excluidos 0 / cdm_2026.xlsx celdas 84 rut 0 cols 0 rbd 13 excluidos 0
medir: `git apply --check /tmp/tmp.jr3RYSGk26/datos.patch; echo "rc $?"`
esperado: rc 0
obtenido: rc 0
medir: `md5sum .gitignore 50_documentacion/activa/50_datos_versionados_autorizados.md | cut -c1-32`
esperado: 4fcc3c25aaee8ded5ee7d2abd3f39110 / 94d8cf0aae5e60a0c6534f5c9b0e9e1f
obtenido: 4fcc3c25aaee8ded5ee7d2abd3f39110 / 94d8cf0aae5e60a0c6534f5c9b0e9e1f
medir: `for f in 20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx 20_insumos/otro_2026.xlsx; do git check-ignore -q --no-index $f && echo "ignorado $f" || echo "abierto $f"; done`
esperado: abierto 20_insumos/cdb_2026.xlsx / abierto 20_insumos/cdm_2026.xlsx / ignorado 20_insumos/otro_2026.xlsx
obtenido: abierto 20_insumos/cdb_2026.xlsx / abierto 20_insumos/cdm_2026.xlsx / ignorado 20_insumos/otro_2026.xlsx
medir: `bash /tmp/tmp.jr3RYSGk26/arbol.sh | head -1`
esperado: arbol 4
obtenido: arbol 4
medir: `md5sum 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md`
esperado: 435a2a0ce4b39f8c09b8a350882d184b *50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md
obtenido: 435a2a0ce4b39f8c09b8a350882d184b *50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md
medir: `git diff --cached --name-status --no-renames`
esperado: M	.gitignore / A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx / M	50_documentacion/activa/50_datos_versionados_autorizados.md
obtenido: M	.gitignore / A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx / M	50_documentacion/activa/50_datos_versionados_autorizados.md
medir: `bash /tmp/tmp.jr3RYSGk26/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
dato: `git apply /tmp/tmp.jr3RYSGk26/datos.patch` corrido después del `--check` (sin pre-registro, §0.4): `rc 0`
dato: manifiesto, `git hash-object 20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx`: c30f27bdfdae9e06d3516966fc6175ca252984a8 / 4c5e186795416bee1cd1e061c6d8e514d5793e12
dato: lista completa de `bash <TMP>/arbol.sh` antes del `git add`: M .gitignore / M 50_documentacion/activa/50_datos_versionados_autorizados.md / ?? 20_insumos/cdb_2026.xlsx / ?? 20_insumos/cdm_2026.xlsx (exactamente los cuatro de T2)
comando: git commit -m "chore(datos): insumos 2026 de costa central versionados (D-S33-9)" -- .gitignore 50_documentacion/activa/50_datos_versionados_autorizados.md 20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx
esperado: [main <hash>] chore(datos): insumos 2026 de costa central versionados (D-S33-9)
obtenido: [main dc460a7] chore(datos): insumos 2026 de costa central versionados (D-S33-9) (escrito después: FASE 2)
dato: hash_t2 dc460a7
medir: `git diff --no-renames --name-only 053656f HEAD -- docs`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.jr3RYSGk26/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.jr3RYSGk26/atrib.sh ce65caa HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.jr3RYSGk26/alcance.sh 053656f HEAD 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 053656f HEAD -- 20_insumos 40_salidas`
esperado: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
obtenido: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
medir: `bash /tmp/tmp.jr3RYSGk26/arbol.sh`
esperado: arbol 0
obtenido: arbol 0

- Estado: completada
- Commits: dc460a7 chore(datos): insumos 2026 de costa central versionados (D-S33-9)
- Cambios sustantivos: `datos.patch` aplicado sin editar: dos líneas `!` en el bloque local del `.gitignore` y dos filas en `50_datos_versionados_autorizados.md`; `cdb_2026.xlsx` y `cdm_2026.xlsx` pasan a versionarse sin cambiar su contenido (md5 de §3 en H4).
- Verificación: 🔒7 `cdb_2026.xlsx celdas 366 rut 0 cols 0 rbd 60 excluidos 0 / cdm_2026.xlsx celdas 84 rut 0 cols 0 rbd 13 excluidos 0`; md5 de los dos archivos parchados; reapertura con control (`otro_2026.xlsx` sigue ignorado).
- Alcance: `arbol 4` antes del `git add` (exactamente los cuatro de T2); `fuera 0` y `arbol 0` después del commit.
- Regresión: no tocó código.
- Subagentes: sin subagentes.
- Bugs: ninguno.
- Decisiones autónomas: ninguna.
- Errores propios: ninguno.
- Defectos del encargo: ninguno.
- Fricciones de entorno: ninguna.
- Intervenciones humanas: ninguna.
- Desviaciones: ninguna.
- Dudas: ninguna.
dato: fin 2026-12-10T11:02:46-03:00

### FASE 3: T3, regeneración, verificación y commit del motor

dato: inicio 2026-12-10T11:02:59-03:00
medir: `md5sum /tmp/tmp.jr3RYSGk26/ref.html | cut -c1-32`
esperado: a89e47e09499022a2d2ac121b63796fd
obtenido: a89e47e09499022a2d2ac121b63796fd
medir: `bash /tmp/tmp.jr3RYSGk26/pipeline.sh /tmp/tmp.jr3RYSGk26`
esperado: rc 0 / ok_pasos 4 / avisos 0 / OK: anio 2026 con cobertura parcial: 67 RBD, todos en los SLEP declarados (503). / OK: anios parciales (2026) publicados solo en los SLEP declarados. / Cobertura parcial: 2026 en Costa Central
obtenido: rc 0 / ok_pasos 4 / avisos 0 / OK: anio 2026 con cobertura parcial: 67 RBD, todos en los SLEP declarados (503). / OK: anios parciales (2026) publicados solo en los SLEP declarados. / Cobertura parcial: 2026 en Costa Central
medir: `bash /tmp/tmp.jr3RYSGk26/payload.sh /tmp/tmp.jr3RYSGk26 docs/index.html /tmp/tmp.jr3RYSGk26/ref.html 2026`
esperado: resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central
obtenido: resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central
medir: `bash /tmp/tmp.jr3RYSGk26/payload.sh /tmp/tmp.jr3RYSGk26 docs/index.html /tmp/tmp.jr3RYSGk26/ref.html 2018`
esperado: resto distinto: meta territorial sin_vigente rbd / agregadas 3072 480 10959 / vigente 2019 / parcial 2026 503 Costa Central
obtenido: resto distinto: meta territorial sin_vigente rbd / agregadas 3072 480 10959 / vigente 2019 / parcial 2026 503 Costa Central
medir: `bash /tmp/tmp.jr3RYSGk26/pruebas.sh /tmp/tmp.jr3RYSGk26`
esperado: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
obtenido: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
medir: `git status --porcelain --no-renames --untracked-files=all -- docs 40_salidas tests`
esperado:  M docs/index.html
obtenido:  M docs/index.html
medir: `bash /tmp/tmp.jr3RYSGk26/arbol.sh | head -1`
esperado: arbol 1
obtenido: arbol 1
medir: `md5sum 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md`
esperado: 435a2a0ce4b39f8c09b8a350882d184b *50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md
obtenido: 435a2a0ce4b39f8c09b8a350882d184b *50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md
medir: `git diff --cached --name-status --no-renames`
esperado: M	docs/index.html
obtenido: M	docs/index.html
medir: `bash /tmp/tmp.jr3RYSGk26/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
dato: `git show 053656f:docs/index.html > <TMP>/ref.html` (autorización 3) antes de su md5
dato: lista completa de `bash <TMP>/arbol.sh` antes del `git add`: M docs/index.html (exactamente el de T3)
comando: git commit -m "deploy(motor): publica la categoria 2026 de costa central (D-S33-9)" -- docs/index.html
esperado: [main <hash>] deploy(motor): publica la categoria 2026 de costa central (D-S33-9)
obtenido: [main 3b4c4ae] deploy(motor): publica la categoria 2026 de costa central (D-S33-9) (escrito después: FASE 3)
dato: hash_t3 3b4c4ae
medir: `bash /tmp/tmp.jr3RYSGk26/payload.sh /tmp/tmp.jr3RYSGk26 docs/index.html /tmp/tmp.jr3RYSGk26/ref.html 2026`
esperado: resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central
obtenido: resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central
medir: `bash /tmp/tmp.jr3RYSGk26/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.jr3RYSGk26/atrib.sh ce65caa HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.jr3RYSGk26/alcance.sh 053656f HEAD 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 053656f HEAD -- 20_insumos 40_salidas`
esperado: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
obtenido: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
medir: `bash /tmp/tmp.jr3RYSGk26/arbol.sh`
esperado: arbol 0
obtenido: arbol 0

- Estado: completada
- Commits: 3b4c4ae deploy(motor): publica la categoria 2026 de costa central (D-S33-9)
- Cambios sustantivos: `run_all()` (pasos 30 a 33) regeneró `docs/index.html` con 2026 en el SLEP Costa Central (`503`) y vigente nacional 2019; las salidas de `40_salidas/` y `tests/reportes/` quedaron ignoradas.
- Verificación: pipeline `rc 0`, 4 pasos OK, 0 avisos y las tres líneas de cobertura parcial (67 RBD en 2026, todos del SLEP `503`); 🔒1 `resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central` antes y después del commit, con su calibración (año 2018) disparando; pruebas F1 a F4 y spot-check 8 más 2 en verde.
- Alcance: `arbol 1` antes del `git add` (solo `docs/index.html`); `fuera 0` y `arbol 0` después del commit.
- Regresión: `pruebas.sh` en verde (`auditoria_rc 0`, `spot_rc 0`).
- Subagentes: sin subagentes.
- Bugs: ninguno.
- Decisiones autónomas: ninguna.
- Errores propios: EP-05: un intento de edición del log con un texto de reemplazo provisional (`PLACEHOLDER_NO_USAR`) falló por no encontrar el ancla y no cambió nada; si hubiera encontrado el ancla habría borrado líneas del log; costo 1 llamada extra.
- Defectos del encargo: ninguno.
- Fricciones de entorno: ninguna.
- Intervenciones humanas: ninguna.
- Desviaciones: ninguna.
- Dudas: ninguna.
dato: fin 2026-12-10T11:04:45-03:00

### FASE R: auditoría y reparación

dato: inicio 2026-12-10T11:05:15-03:00
dato: inventario (paso 1) escrito en `<A>/50_r_inventario.txt` antes de auditar; los mismos ids:
- R-01 §0.3: ningún archivo fuera del repositorio ni de `<TMP>` leído o escrito por iniciativa propia, salvo las autorizaciones 2 y 4, y ningún `.R` ni `.sh` que una fase no ordene.
- R-02 Arranque: antes de la llamada de `mktemp` solo hubo la lectura de FASE 0 paso 0, sin la shell.
- R-03 T1: md5 «después (T1)» de lo instalado.
- R-04 T1: M-DERIVA `distintas 0`.
- R-05 T2: insumos sin RUT, sin columnas de identificación, 60 y 13 RBD, 0 excluidos.
- R-06 T2: dos insumos 2026 versionados.
- R-07 T1: decisión nueva commiteada.
- R-08 T3: pipeline `rc 0`, 4 pasos OK, 0 avisos, 67 RBD 2026 en el SLEP 503.
- R-09 T3: payload del resto idéntico, agregadas 8 2 73, vigente 2019, parcial 2026 503 Costa Central.
- R-10 T3: pruebas F1 a F4 y spot-check 8 más 2 en verde.
- R-11 Commits T1, T2 y T3 con los asuntos de §6.2.
- R-12 a R-18: 🔒1 a 🔒7.
- R-19 Alcance global: `arbol 0` y md5 del encargo.
- R-20 Regresión: `parse_ok`.
- R-21 Errores propios EP-01 a EP-05.
dato: R-01, re-derivado repasando la lista de llamadas: fuera del repositorio y de `<TMP>` solo se corrieron los cuatro archivos del kit (`medir.R` en cada medición, `sonda_entorno.R` en H2; `10_locale.R` lo cargan ellos; `98_indexar_encargos.R` queda para FASE L), los `git -C ../herramientas_dev hash-object` y `status` de H3 (lectura), y la instalación de npm de la autorización 4 (más su caché); ningún `.R` ni `.sh` escrito fuera de las piezas de §7; los archivos escritos en `<TMPW>` son los de H6 y el testigo. PASA.
dato: R-02, re-derivado repasando la lista de llamadas: antes de la llamada de `mktemp` hubo solo lecturas del encargo con la herramienta de lectura, ninguna llamada a la shell ni escritura. PASA.
medir: `bash /tmp/tmp.jr3RYSGk26/payload.sh /tmp/tmp.jr3RYSGk26 /tmp/tmp.jr3RYSGk26/publicado.html /tmp/tmp.jr3RYSGk26/ref.html 2026`
esperado: resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central
obtenido: resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central
medir: `git ls-tree -r --name-only HEAD -- 20_insumos | grep -c _2026.xlsx`
esperado: 2
obtenido: 2
medir: `git cat-file -t HEAD:50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md`
esperado: blob
obtenido: blob
medir: `git show HEAD:30_procesamiento/33_app.jsx | md5sum | cut -c1-32`
esperado: b485008462c952f66247f417639e5d32
obtenido: b485008462c952f66247f417639e5d32
medir: `git log --format=%s 053656f..HEAD`
esperado: deploy(motor): publica la categoria 2026 de costa central (D-S33-9) / chore(datos): insumos 2026 de costa central versionados (D-S33-9) / feat(motor): anio vigente por territorio y cobertura parcial 2026 (D-S33-9)
obtenido: deploy(motor): publica la categoria 2026 de costa central (D-S33-9) / chore(datos): insumos 2026 de costa central versionados (D-S33-9) / feat(motor): anio vigente por territorio y cobertura parcial 2026 (D-S33-9)
medir: `bash /tmp/tmp.jr3RYSGk26/payload.sh /tmp/tmp.jr3RYSGk26 docs/index.html /tmp/tmp.jr3RYSGk26/ref.html 2026`
esperado: resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central
obtenido: resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central
medir: `bash /tmp/tmp.jr3RYSGk26/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.jr3RYSGk26/atrib.sh ce65caa HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.jr3RYSGk26/alcance.sh 053656f HEAD 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 053656f HEAD -- 20_insumos 40_salidas`
esperado: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
obtenido: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
medir: `bash /tmp/tmp.jr3RYSGk26/xlsx.sh /tmp/tmp.jr3RYSGk26 20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx`
esperado: cdb_2026.xlsx celdas 366 rut 0 cols 0 rbd 60 excluidos 0 / cdm_2026.xlsx celdas 84 rut 0 cols 0 rbd 13 excluidos 0
obtenido: cdb_2026.xlsx celdas 366 rut 0 cols 0 rbd 60 excluidos 0 / cdm_2026.xlsx celdas 84 rut 0 cols 0 rbd 13 excluidos 0
medir: `bash /tmp/tmp.jr3RYSGk26/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
medir: `md5sum 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md`
esperado: 435a2a0ce4b39f8c09b8a350882d184b *50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md
obtenido: 435a2a0ce4b39f8c09b8a350882d184b *50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md
medir: `bash /tmp/tmp.jr3RYSGk26/parse.sh`
esperado: parse_ok
obtenido: parse_ok
medir: `bash /tmp/tmp.jr3RYSGk26/pruebas.sh /tmp/tmp.jr3RYSGk26`
esperado: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
obtenido: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
medir: `bash /tmp/tmp.jr3RYSGk26/atrib.sh plantado /tmp/tmp.jr3RYSGk26/atrib_plantado.txt`
esperado: atribucion 1
obtenido: atribucion 1
medir: `bash /tmp/tmp.jr3RYSGk26/staged.sh plantado /tmp/tmp.jr3RYSGk26/staged_plantado.txt`
esperado: rut 1 atribucion 1
obtenido: rut 1 atribucion 1
medir: `bash /tmp/tmp.jr3RYSGk26/alcance.sh 05a470e ce65caa 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/anexos/50_0_alcance.txt | head -1`
esperado: fuera 41
obtenido: fuera 41
medir: `bash /tmp/tmp.jr3RYSGk26/payload.sh /tmp/tmp.jr3RYSGk26 /tmp/tmp.jr3RYSGk26/publicado.html /tmp/tmp.jr3RYSGk26/ref.html 2018`
esperado: resto distinto: meta territorial sin_vigente rbd / agregadas 3072 480 10959 / vigente 2019 / parcial 2026 503 Costa Central
obtenido: resto distinto: meta territorial sin_vigente rbd / agregadas 3072 480 10959 / vigente 2019 / parcial 2026 503 Costa Central
dato: `git show HEAD:docs/index.html > <TMP>/publicado.html` (autorización 3) antes de la re-derivación (a)
dato: 🔒4 en FASE R, desde las mediciones previas a cada commit (staging vacío): `rut 0 atribucion 0` antes de `docs(encargo)`, T1, T2 y T3 (cuatro líneas `obtenido:` del log); sin `fix(auditoria)`.

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | §0.3 sin lecturas ni escrituras fuera de lo autorizado | repaso de la lista de llamadas | sin faltas | sin faltas | ninguna | ninguna | ninguno | no aplica |
| R-02 | arranque sin shell antes de `mktemp` | repaso de la lista de llamadas | solo lectura del encargo | solo lectura del encargo | ninguna | ninguna | ninguno | no aplica |
| R-03 | md5 «después (T1)» de lo instalado | `git show HEAD:30_procesamiento/33_app.jsx \| md5sum` | b485008462c952f66247f417639e5d32 | b485008462c952f66247f417639e5d32 | ninguna | ninguna | ninguno | no aplica |
| R-04 | M-DERIVA `distintas 0` | medición de T1 paso 5 y su calibración `distintas 146` | distintas 0 | distintas 0 | ninguna | ninguna | ninguno | no aplica |
| R-05 | insumos sin RUT ni excluidos | `xlsx.sh` (🔒7) de nuevo | rut 0 cols 0 rbd 60 y 13 excluidos 0 | igual | ninguna | ninguna | ninguno | no aplica |
| R-06 | dos insumos 2026 versionados | `git ls-tree -r --name-only HEAD -- 20_insumos \| grep -c _2026.xlsx` | 2 | 2 | ninguna | ninguna | ninguno | no aplica |
| R-07 | decisión nueva commiteada | `git cat-file -t HEAD:<decisión>` | blob | blob | ninguna | ninguna | ninguno | no aplica |
| R-08 | pipeline `rc 0`, 4 OK, 0 avisos, 67 RBD | medición de T3 paso 2 y R-09 (el payload commiteado lo refleja) | rc 0 / ok_pasos 4 / avisos 0 | igual | ninguna | ninguna | ninguno | no aplica |
| R-09 | resto del país idéntico | `payload.sh` sobre `git show HEAD:docs/index.html` | resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central | igual | ninguna | ninguna | ninguno | no aplica |
| R-10 | pruebas en verde | `pruebas.sh` de nuevo | auditoria_rc 0 y spot_rc 0, 8 más 2 | igual | ninguna | ninguna | ninguno | no aplica |
| R-11 | asuntos de T1, T2 y T3 | `git log --format=%s 053656f..HEAD` | los tres de §6.2 | igual | ninguna | ninguna | ninguno | no aplica |
| R-12 | 🔒1 | `payload.sh ... 2026` | resto identico ... | igual | ninguna | ninguna | ninguno | no aplica |
| R-13 | 🔒2 | `senal.sh` | senal 6 | senal 6 | ninguna | ninguna | ninguno | no aplica |
| R-14 | 🔒3 | `atrib.sh ce65caa HEAD` | atribucion 0 | atribucion 0 | ninguna | ninguna | ninguno | no aplica |
| R-15 | 🔒4 | líneas del log previas a cada commit | rut 0 atribucion 0 (x4) | igual (x4) | ninguna | ninguna | ninguno | no aplica |
| R-16 | 🔒5 | `alcance.sh 053656f HEAD` | fuera 0 | fuera 0 | ninguna | ninguna | ninguno | no aplica |
| R-17 | 🔒6 | `git diff --name-status 053656f HEAD -- 20_insumos 40_salidas` | dos líneas A | dos líneas A | ninguna | ninguna | ninguno | no aplica |
| R-18 | 🔒7 | `xlsx.sh` | rut 0 cols 0 excluidos 0 | igual | ninguna | ninguna | ninguno | no aplica |
| R-19 | alcance global | `arbol.sh` y `md5sum` del encargo | arbol 0 y encargo_md5 | igual | ninguna | ninguna | ninguno | no aplica |
| R-20 | sintaxis | `parse.sh` | parse_ok | parse_ok | ninguna | ninguna | ninguno | no aplica |
| R-21 | forma de ejecución (EP-01 a EP-05) | repaso del log | sin faltas de forma | cinco faltas de forma sin efecto sobre la meta ni los invariantes | ADVIERTE | se registra | ninguno | no aplica |

dato: control positivo (paso 6): (a) `atribucion 1`, (b) `rut 1 atribucion 1`, (c) `fuera 41`, (d) `resto distinto: meta territorial sin_vigente rbd / ...`; los cuatro disparan.
dato: hallazgos B/R/A = 0/0/1; reparados 0; ciclos de reparación 0.
Veredicto global: APROBADO CON ADVERTENCIAS

- Estado: completada
- Commits: ninguno (sin `fix(auditoria)`)
- Cambios sustantivos: anexo `<A>/50_r_inventario.txt`.
- Verificación: las líneas `medir:` de esta sección y la tabla.
- Alcance: `arbol 0`, `fuera 0` y md5 del encargo sin cambio.
- Regresión: `parse_ok`; pruebas en verde.
- Subagentes: sin subagentes.
- Bugs: ninguno.
- Decisiones autónomas: R-21 se juzga ADVIERTE y no REPARA (son faltas de forma ya ocurridas; repararlas exigiría editar evidencia del log, que §8.4 paso 9 prohíbe); reversible: la sesión redactora puede reclasificarlas.
- Errores propios: ninguno nuevo.
- Defectos del encargo: ninguno.
- Fricciones de entorno: ninguna.
- Intervenciones humanas: ninguna.
- Desviaciones: ninguna.
- Dudas: ninguna.
dato: fin 2026-12-10T11:07:13-03:00
medir: `bash /tmp/tmp.jr3RYSGk26/arbol.sh`
esperado: arbol 0
obtenido: arbol 0

## Cierre

1. Resumen: T1, T2 y T3 completadas; el motor publica la Categoría de Desempeño 2026 del SLEP Costa Central con año vigente por territorio (2026 en el SLEP 503 y sus establecimientos, 2019 en el resto) y aviso de cobertura parcial; resto del país idéntico (🔒1); FASE R APROBADO CON ADVERTENCIAS; sin push.
2. Inventario de commits: (`git log 053656f..HEAD --oneline`)
   - 3b4c4ae deploy(motor): publica la categoria 2026 de costa central (D-S33-9) (FASE 3, T3)
   - dc460a7 chore(datos): insumos 2026 de costa central versionados (D-S33-9) (FASE 2, T2)
   - 14ba0cc feat(motor): anio vigente por territorio y cobertura parcial 2026 (D-S33-9) (FASE 1, T1)
   - hash_inicial 053656f docs(encargo) (FASE 0); el `docs(log)` de FASE L va en el reporte.
3. Auditoría de FASE R: tabla en la sección `### FASE R`; veredicto APROBADO CON ADVERTENCIAS; B/R/A = 0/0/1 (R-21, ADVIERTE); reparados 0.
4. Verificación de invariantes:
- 🔒1 Cifras 2016-2019 y resto del país sin cambio: PASA
- 🔒2 Segunda señal y paleta intactas: PASA
- 🔒3 Sin atribución a la herramienta: PASA
- 🔒4 Privacidad de lo que entra: PASA
- 🔒5 Nada fuera del alcance: PASA
- 🔒6 Datos versionados de 2016-2019 intactos: PASA
- 🔒7 Universo y privacidad de los insumos 2026: PASA
5. Decisiones del titular registradas: D-S33-9 (año vigente por territorio); opción A (2026 vigente en el SLEP Costa Central y sus establecimientos, 2019 en comunas, regiones y país); pipeline a cargo de Claude Code (T3); publicación de Costa Central sin esperar al resto del país (commit T3; push del titular después de la evaluación); durante la corrida, el cambio del modo de permisos a automático (10:55:10).
6. Estado de cifras: resto del país idéntico (🔒1: `resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central`, sobre el disco y sobre el blob commiteado); filas agregadas 8 territoriales, 2 de sin categoría y 73 por establecimiento; vigente nacional 2019; datos de 2016-2019 intactos (🔒6: solo las dos líneas `A` de los insumos 2026); auditoría F1 a F4 en verde y spot-check 8 más 2; M-DERIVA medida (`distintas 0` en `<H0>` y después de T1, calibración `distintas 146`).
7. Dudas y pendientes consolidados: sin dudas abiertas; sin BLOQUEA ni REPARA abiertos. Pendientes para el traspaso:
   - revisión visual del aviso de cobertura parcial, de la trayectoria con 2026 y de la comparación con año por columna, en escritorio y en iPhone;
   - contrato `categoria_rbd_contrato.parquet`: v1 declara 2016-2019 y `34_exportar_contrato_categoria.R` ya leería 2026; decidir una v2 antes de regenerarlo;
   - la suite de documentación (`50_documentacion/suite/documentar.R`) y `gobernanza_datos.md` siguen diciendo 2016-2019;
   - D-S33-10 (`trayectoria_2019_2026`) sin destino en el motor.
8. Registro de errores:

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | otro | FASE 0 | §0.4 «Antes de cada edición del log, la herramienta de lectura lo vuelve a leer» | leí el final del log con `tail` por la shell antes de una edición | releer con la herramienta de lectura | llamadas_extra 1 | no_aplica | otro | prisa al cerrar la fase | ninguna |
| EP-02 | ejecucion | lectura_agrupada | FASE 0 | §8.0 paso 0 «tramos de 200 líneas» | la primera lectura del encargo, sin `limit`, devolvió 270 líneas | primera lectura con `limit` 200 | ninguno | no_aplica | otro | omisión del parámetro | ninguna |
| EP-03 | ejecucion | medicion_en_tanda | FASE 0 | §0.4 «Un `<MEDIR>` por tanda, nunca dos en paralelo» | varios `<MEDIR>` en la misma tanda (pasos 6, 9, 10, 11 y H2); las líneas del log salieron en orden y coincidieron | un `<MEDIR>` por tanda | ninguno | no_aplica | otro | agrupar llamadas independientes por defecto | ninguna |
| EP-04 | ejecucion | orden_de_pasos | FASE 1 | §0.4 «la edición con el esperado de un commit y el commit van en llamadas sucesivas, nunca en la misma tanda» | edición del esperado y `git commit` de T1 en la misma tanda; la edición corrió primero | dos tandas sucesivas | ninguno | no_aplica | otro | agrupar llamadas por defecto | ninguna |
| EP-05 | ejecucion | edicion_del_log | FASE 3 | §0.3 autorización 8 «Ninguna otra edición de texto ya escrito» | un intento de edición con reemplazo provisional falló por ancla inexistente y no cambió nada | anclar en el texto final y anexar | llamadas_extra 1 | no_aplica | otro | ancla ambigua tras dos ediciones fallidas | ninguna |
| EP-06 | ejecucion | medicion_en_tanda | FASE R | §0.4 «ninguna edición del log en la tanda de un `<MEDIR>`» | el cierre de la sección de FASE R y el `<MEDIR>` de FASE L paso 1 fueron en la misma tanda; la edición corrió primero | tandas separadas | ninguno | no_aplica | otro | agrupar llamadas por defecto | ninguna |

   Sondeo del protocolo: las reglas que costaron más de una llamada fueron la relectura del log antes de cada edición (evitó un riesgo real: dos ediciones fallaron por anclas repetidas y la relectura permitió anclar sin tocar evidencia), la edición del esperado de cada commit en una llamada aparte (sí: asegura el pre-registro antes del resultado) y la lectura del encargo en tramos (sí: el archivo supera el tope de una lectura). Ninguna fila de origen `protocolo`.
9. Notas para el revisor: mirar el sitio local `docs/index.html` en el SLEP Costa Central (aviso, trayectoria 2016-2019 y 2026, vigente 2026), en una comuna como Viña del Mar (vigente 2019, sin 2026) y en la comparación (año bajo cada columna); el modo de permisos fue automático desde 10:55:10, así que las aprobaciones posteriores no pasaron por diálogo; las faltas de forma EP-03, EP-04 y EP-06 (tandas) no alteraron el orden del log, pero conviene verificar que cada `obtenido:` sigue a su `esperado:`.
10. Estado de cierre: commiteados `docs(encargo)`, T1, T2, T3 y el `docs(log)` de FASE L, en `main`, sin push (lo publica el titular después de la evaluación); quedan al titular el push, la revisión visual, el contrato v2 y borrar la carpeta temporal.
11. Calidad del encargo: sin filas de origen `encargo`.
12. Fricciones de entorno: sin filas de origen `entorno`.
13. Intervenciones y tiempos:
- intervencion: 2026-12-10T10:58:18-03:00 aprobaciones de permisos del titular (presente; conteo no observable)
- intervencion: 2026-12-10T10:55:10-03:00 decisión modo-permisos-automatico (el titular cambió el modo de permisos de la sesión a automático y pidió anotarlo)
   - inicio 2026-12-10T10:52:10-03:00; fin en la ficha; estimación sin base; suma de las duraciones de las fases: FASE 0 6 min, FASE 1 2 min, FASE 2 2 min, FASE 3 2 min, FASE R 2 min, total 13 min (de las horas `dato: inicio` y `dato: fin`, redondeado); compactaciones de contexto: 0.
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_log.md; echo "rc $?"`
esperado: valida 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central / rc 0
obtenido: valida 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central / rc 0
medir: `bash /tmp/tmp.jr3RYSGk26/privacidad.sh 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central`
esperado: rut_codigo=1 raya=0 rutas_codigo=1
obtenido: rut_codigo=1 raya=0 rutas_codigo=1
dato: verificación del archivo (FASE L paso 7, antes de estas líneas): `wc -c` 57836; `wc -l` 637; `head -1` = `---`; `grep -c '^### FASE'` = 5; `^esperado:` 111 más `^- faltante: esperado de` 0 = `^obtenido:` 111 (paridad); `grep -c '^## J'` = 1, con el bloque relleno
dato: `medir.R --revisar`: esperado: 111 | medidos: 106 | sin_medir: 5 | escrito_despues: 5 | obtenido: 111 (los 5 sin medir son los cuatro commits y la primera medición de H3, la excepción declarada de §0.4)

---
expediente: 50_documentacion/encargos/202612/20261211_pulido_motor
repo: slep_categoria_desempeno
protocolo: "v1.16"
encargo_md5: "9ffb7b0629b7b8467aa760e260ea840f"
origen: ninguno
inicio: 2026-12-11T11:47:20-03:00
fin: 2026-12-11T11:59:44-03:00
hash_inicial: "7acb5a9"
hash_final: "837ac75"
auditoria_redaccion: {nivel: 3, puntaje: 5, rondas: 1, bloquea: 0, corregir: 10, menor: 17, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 2, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 2, reparados: 0}
invariantes: {pasa: 7, total: 7}
errores_por_origen: {ejecucion: 3, encargo: 0, protocolo: 1, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 1
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-5, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: sin_base, duracion_min: 12, espera_humana_min: no_medible, duracion_activa_min: 12, desvio_estimacion: no_medible}
push: "no"
---

# Log: pulido del motor (sesión 35)

Regiones con nombre canónico, trayectoria por nivel, tope de la tabla de Alertas y paso 32 con cobertura vacía, resto del payload sin cambio (#24)

- **Fecha:** 2026-12-11T11:47:20-03:00
- **Repo y rama:** slep_categoria_desempeno, `main`
- **EXPEDIENTE:** 50_documentacion/encargos/202612/20261211_pulido_motor; **ORIGEN:** ninguno
- **ENTORNO:** estación Windows (`estacion_windows`), bash de Git para Windows, R 4.6 con biblioteca global (`Rscript --no-init-file`), Node y npx, raíz del repositorio, lanzamiento con herdr en modo automático de permisos
- **EJECUCIÓN:** celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0 (subagentes usados: 0, por contrato)
- **ESTIMACIÓN:** sin base (n < 5)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 5: C1, C2, C8); anexo al final
- FASE −1: no aplica (modo automático de permisos)
- **Grafo:** T1 (código, decisiones y prueba); T2 (regeneración, verificación y commit del motor) requiere T1; FASE R y FASE L fuera del grafo
- Sin subagentes
- Topes: 3 intentos por bug, 2 ciclos de reparación, 1 reintento por causa transitoria
- `<TMP>` y `<TMPW>`: medidos en FASE 0

## J. Juicio
- Meta y resultado: pulido del motor (#24: regiones canónicas, trayectoria por nivel, tope de Alertas, paso 32 con cobertura vacía y decisiones) instalado y publicado en local con solo los nombres de región cambiados en el payload → cumplida.
- Estado por tarea: T1 completada (4e223f1); T2 completada (837ac75).
- Commits: 2 en 7acb5a9..837ac75 (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/2; reparados 0; abiertos 0 (R-02 y R-03 son ADVIERTE registrados).
- Auditoría de redacción: nivel 3 (puntaje 5); rondas 1; BLOQUEA/CORREGIR/MENOR = 0/10/17; MENOR abiertos 0.
- Invariantes: 7/7 PASA; FALLA: ninguno.
- Cifras críticas: payload idéntico fuera de los nombres de región, con 16 regiones y 345 comunas con región canónica (evidencia: 🔒1); pruebas verdes; M-DERIVA medida.
- Decisiones autónomas de mayor riesgo: ninguna (el código vino del parche; la única elección fue tomar la forma de `md5sum` con asterisco como forma de §6.3, alternativa descartada: quitarlo; reversible).
- Desviaciones respecto del encargo: lecturas previas con la shell antes de la llamada de `mktemp` (EP-01) y tandas con varias llamadas en FASE 0 (EP-02); ninguna sobre el producto.
- Calidad del encargo: 0 defectos; escapo_a: ninguno.
- Dudas abiertas: 0.
- Errores propios: 3 registrados (EP-01, EP-02, EP-03); ninguno costó más de un turno.
- Qué debe verificar el revisor por sí mismo: `git show --stat 4e223f1` y `git show --stat 837ac75`, y el sitio local `docs/index.html`: el selector de regiones, la trayectoria de Educación Media y la pestaña Alertas.
- No publicado / queda al usuario: sin push por contrato (lo publica el titular después de la evaluación); la revisión visual.
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:12 (ficha; activa 12); compactaciones de contexto 0.

## Registro por fase

### FASE 0: arranque, log, punto de retorno y calibraciones

dato: inicio 2026-12-11T11:47:20-03:00
Excepción de pre-registro declarada (§0.4): los pasos 1 a 3 corren antes de que exista el log y sus resultados quedan como `dato:`.
dato: lectura previa con la shell antes de la llamada de `mktemp`: una llamada con `ls -la` del expediente y `cat` de `50_encargo.md` (dos comandos en una llamada; la salida se truncó por tamaño)
dato: lectura previa con la shell antes de la llamada de `mktemp`: una llamada con `wc -l` de `50_encargo.md` y `grep -n` de sus encabezados (dos comandos en una llamada)
dato: lectura previa del encargo con la herramienta de lectura, completa, en tramos de 200 líneas (FASE 0 paso 0)
dato: directorio de trabajo = raíz del repositorio: sí (las dos primeras líneas de la llamada de `mktemp` iguales)
dato: `<TMP>` creado bajo `/tmp/`: sí
dato: testigo escrito, leído y editado con las herramientas de archivos: sí
dato: línea de lanzamiento de §12 recibida literal: «Ejecuta el encargo 50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md. / Memoria automática de Claude Code: apagada. / Lanzado con herdr: modelo claude-opus-5-5, esfuerzo high, modo automático de permisos. Sin push.»
medir: H3 primera medición (pre-registro a mano, segunda excepción de §0.4)
comando: bash -c 'for f in encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R; do git -C ../herramientas_dev hash-object $f; done'
esperado: 59c159066a5089c8710d45c25c9e32cc61829b46 / 076855cea5d65a8dab3434c60018ac0ed9d79654 / dc4ac165c37b72e80615df1b5916c15cb096a398 / fef0ed3ca3006d3a46386e68a053693e5743d20e
obtenido: 59c159066a5089c8710d45c25c9e32cc61829b46 / 076855cea5d65a8dab3434c60018ac0ed9d79654 / dc4ac165c37b72e80615df1b5916c15cb096a398 / fef0ed3ca3006d3a46386e68a053693e5743d20e (escrito después: FASE 0)
medir: `grep -c "$(printf "\r")" 50_documentacion/encargos/202612/20261211_pulido_motor/50_log.md`
esperado: 0
obtenido: 0
medir: `grep -c "$(printf "\r")" 50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md`
esperado: 0
obtenido: 0
medir: `md5sum /tmp/tmp.hItKhskExb/extraer.sh | cut -c1-32`
esperado: 80ce4a2231080fd94e2535622c1ed727
obtenido: 80ce4a2231080fd94e2535622c1ed727
medir: `for p in arbol.sh atrib.sh staged.sh alcance.sh privacidad.sh anclas.sh senal.sh mderiva.sh babel.sh entorno.sh esfuerzo.sh parse.sh pipeline.sh; do bash /tmp/tmp.hItKhskExb/extraer.sh 50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md $p /tmp/tmp.hItKhskExb/$p; done`
esperado: 1cef577fcfc21b5b473d01cd23ce155c / b95575ba1b06327f9384b9ef02907061 / bc26e5d8fb908f66b551aca95745fb33 / 49357e88c73c4728e78326d494e85915 / c1c8e69a4fa624a3cde7c322ab683758 / 7ed2ca0d19e4e32a36f5e534726fdfcd / 7dbb5e7600044b6748a4225db9d2fcf2 / db687a4ee710475e7e7eeaa5af9f8aa1 / d54c293e1a315d9f368fa251f4658c2c / 4996a3b3faf2fd74cbf2a63834bd44d9 / c504a4b4342626150619a0f0f51272f5 / 6f8673c712c225aa5c8b40a92a901b14 / db26382d2b923e7e1ee5f189353856ec
obtenido: 1cef577fcfc21b5b473d01cd23ce155c / b95575ba1b06327f9384b9ef02907061 / bc26e5d8fb908f66b551aca95745fb33 / 49357e88c73c4728e78326d494e85915 / c1c8e69a4fa624a3cde7c322ab683758 / 7ed2ca0d19e4e32a36f5e534726fdfcd / 7dbb5e7600044b6748a4225db9d2fcf2 / db687a4ee710475e7e7eeaa5af9f8aa1 / d54c293e1a315d9f368fa251f4658c2c / 4996a3b3faf2fd74cbf2a63834bd44d9 / c504a4b4342626150619a0f0f51272f5 / 6f8673c712c225aa5c8b40a92a901b14 / db26382d2b923e7e1ee5f189353856ec
medir: `for p in pruebas.sh alertas.sh cobertura.sh regiones.sh verificar_regiones.R babel.config.json motor.patch; do bash /tmp/tmp.hItKhskExb/extraer.sh 50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md $p /tmp/tmp.hItKhskExb/$p; done`
esperado: c6bf466186c6081813c9f2585b047eb5 / af03d3b348a593fbcc0716b7c5085b60 / f0e013f7464d1175ae28d659319f7fa6 / 7084c16e38115992c885f2e1cd283312 / afd5a5b073c2a74b4a7e669ad65b8516 / deba4b98f27f9c1db7b19787a7762bc1 / 0cd72e23f6a367932f589f7115750ca3
obtenido: c6bf466186c6081813c9f2585b047eb5 / af03d3b348a593fbcc0716b7c5085b60 / f0e013f7464d1175ae28d659319f7fa6 / 7084c16e38115992c885f2e1cd283312 / afd5a5b073c2a74b4a7e669ad65b8516 / deba4b98f27f9c1db7b19787a7762bc1 / 0cd72e23f6a367932f589f7115750ca3
medir: `bash /tmp/tmp.hItKhskExb/extraer.sh 50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md 50_0_alcance.txt 50_documentacion/encargos/202612/20261211_pulido_motor/anexos/50_0_alcance.txt`
esperado: cd14e7d57c7c6af72c68049de3538043
obtenido: cd14e7d57c7c6af72c68049de3538043
medir: `for f in /tmp/tmp.hItKhskExb/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok`
esperado: sintaxis_ok
obtenido: sintaxis_ok
medir: `bash /tmp/tmp.hItKhskExb/extraer.sh 50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md no_existe /tmp/tmp.hItKhskExb/vacio.txt`
esperado: d41d8cd98f00b204e9800998ecf8427e
obtenido: d41d8cd98f00b204e9800998ecf8427e
medir: `git rev-parse --abbrev-ref HEAD`
esperado: main
obtenido: main
medir: `git rev-parse --short HEAD`
esperado: 829881e
obtenido: 829881e
medir: `git rev-list --left-right --count @{u}...HEAD`
esperado: 0	0
obtenido: 0	0
medir: `git remote get-url origin`
esperado: https://github.com/tomgc/slep_categoria_desempeno.git
obtenido: https://github.com/tomgc/slep_categoria_desempeno.git
medir: `bash /tmp/tmp.hItKhskExb/arbol.sh`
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
dato: `git status --porcelain --no-renames --untracked-files=all` = `?? 50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md / ?? 50_documentacion/encargos/202612/20261211_pulido_motor/50_log.md / ?? 50_documentacion/encargos/202612/20261211_pulido_motor/anexos/50_0_alcance.txt` (las tres del expediente; 0 registros de la sesión 35)
dato: memoria de Claude Code cargada al iniciar: ninguna fuera del `CLAUDE.md` del repositorio; la línea «Memoria automática de Claude Code: apagada.» está en el mensaje de lanzamiento
dato: `md5sum <EXP>/50_encargo.md` = `9ffb7b0629b7b8467aa760e260ea840f *50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md` (forma exacta para §6.3 paso 3; con el asterisco de modo binario de Git Bash)
dato: auditoría de redacción del anexo: nivel 3, puntaje 5, rondas 1, BLOQUEA/CORREGIR/MENOR = 0/10/17, MENOR abiertos 0, completa
medir: `git diff --cached --name-status --no-renames`
esperado: A	50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md
obtenido: A	50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md
medir: `bash /tmp/tmp.hItKhskExb/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
medir: commit docs(encargo) (pre-registro a mano, excepción de §0.4)
comando: git commit -m "docs(encargo): pulido del motor (sesion 35)" -- 50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md
esperado: [main <hash>] docs(encargo): pulido del motor (sesion 35)
obtenido: [main 7acb5a9] docs(encargo): pulido del motor (sesion 35) (escrito después: FASE 0)
dato: hash_inicial 7acb5a9
medir: `bash /tmp/tmp.hItKhskExb/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
medir: `bash /tmp/tmp.hItKhskExb/extraer.sh 50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md 50_0_entorno_esperado.txt 50_documentacion/encargos/202612/20261211_pulido_motor/anexos/50_0_entorno_esperado.txt`
esperado: d50ecc37a6273a40759200b981d9c0c7
obtenido: d50ecc37a6273a40759200b981d9c0c7
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=50_documentacion/encargos/202612/20261211_pulido_motor/anexos/50_0_entorno_esperado.txt | tail -1`
esperado: comparadas: 6 | difieren: 0
obtenido: comparadas: 6 | difieren: 0
medir: `bash /tmp/tmp.hItKhskExb/esfuerzo.sh`
esperado: ausente
obtenido: ausente
dato: sonda de entorno completa: sistema windows; r_version 4.6.2; rscript_en_path si; locale_inicial Spanish_Chile.utf8; locale_utf8 si; locale_ctype Spanish_Chile.utf8; shell bash.exe; bash_en_path 5.3.15; git 2.56.0; claude 2.1.345; zona_horaria America/Santiago; modo_permisos no_medible; var.HERRAMIENTAS_DEV_PATH valida; var.CLAUDE_CODE_EFFORT_LEVEL ausente; var.CLAUDE_CODE_SUBAGENT_MODEL ausente; var.LC_CTYPE Spanish_Chile.utf8
medir: `git --no-optional-locks -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R | wc -l`
esperado: 0
obtenido: 0
medir: `bash /tmp/tmp.hItKhskExb/anclas.sh`
esperado: 5c7c604e7027aefefd078aeff1b88455 / 31b336d9dd5d6eee45e66d2966cf1ef8 / 8189d17ef86742d77397fcdec2313598 / 0ce0f3d5bf2eea39bca4bc2e23988e19 / 18d5edd5142a83e3c5c3e696dfb54253 / ausente / 166f9ed01d71a41f7812284f6b6131ac / ausente / 52602cd9bc9b5acddeffe8c02589e6f7 / 5f39b9fb98261d06aff6a6679eeaacf8
obtenido: 5c7c604e7027aefefd078aeff1b88455 / 31b336d9dd5d6eee45e66d2966cf1ef8 / 8189d17ef86742d77397fcdec2313598 / 0ce0f3d5bf2eea39bca4bc2e23988e19 / 18d5edd5142a83e3c5c3e696dfb54253 / ausente / 166f9ed01d71a41f7812284f6b6131ac / ausente / 52602cd9bc9b5acddeffe8c02589e6f7 / 5f39b9fb98261d06aff6a6679eeaacf8
medir: `ls 40_salidas/intermedios`
esperado: categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet
obtenido: categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet
medir: `bash /tmp/tmp.hItKhskExb/entorno.sh /tmp/tmp.hItKhskExb`
esperado: paquetes TRUE / node si / npx si
obtenido: paquetes TRUE / node si / npx si
medir: `bash /tmp/tmp.hItKhskExb/babel.sh /tmp/tmp.hItKhskExb`
esperado: rc 0
obtenido: rc 0
medir: `bash /tmp/tmp.hItKhskExb/mderiva.sh /tmp/tmp.hItKhskExb/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html`
esperado: template 90211aba958f8051eff9733c90ac0919 1989 | retrans 90211aba958f8051eff9733c90ac0919 1989 | distintas 0
obtenido: template 90211aba958f8051eff9733c90ac0919 1989 | retrans 90211aba958f8051eff9733c90ac0919 1989 | distintas 0
medir: `bash /tmp/tmp.hItKhskExb/atrib.sh plantado /tmp/tmp.hItKhskExb/atrib_plantado.txt`
esperado: atribucion 1
obtenido: atribucion 1
medir: `bash /tmp/tmp.hItKhskExb/atrib.sh 829881e HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.hItKhskExb/staged.sh plantado /tmp/tmp.hItKhskExb/staged_plantado.txt`
esperado: rut 1 atribucion 1
obtenido: rut 1 atribucion 1
medir: `bash /tmp/tmp.hItKhskExb/arbol.sh archivo /tmp/tmp.hItKhskExb/arbol_plantado.txt`
esperado: arbol 2 / ?? x.txt / M .gitignore
obtenido: arbol 2 / ?? x.txt / M .gitignore
medir: `bash /tmp/tmp.hItKhskExb/alcance.sh ce65caa c5a1b16 50_documentacion/encargos/202612/20261211_pulido_motor/anexos/50_0_alcance.txt | head -1`
esperado: fuera 17
obtenido: fuera 17
medir: `bash /tmp/tmp.hItKhskExb/alcance.sh 829881e HEAD 50_documentacion/encargos/202612/20261211_pulido_motor/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status ce65caa c5a1b16 -- 20_insumos 40_salidas`
esperado: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
obtenido: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
medir: `bash /tmp/tmp.hItKhskExb/senal.sh /tmp/tmp.hItKhskExb/senal_plantado.jsx 30_procesamiento/33_generar_html.R`
esperado: senal 5
obtenido: senal 5
medir: `bash /tmp/tmp.hItKhskExb/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.hItKhskExb/privacidad.sh /tmp/tmp.hItKhskExb/priv`
esperado: rut_codigo=0 raya=1 rutas_codigo=0
obtenido: rut_codigo=0 raya=1 rutas_codigo=0
dato: premisas de §1: `main` = `829881e`, sin stash, un worktree, árbol limpio, `sesion_abierta: true` y remoto `origin` medidos (paso 6, iguales); registros de la sesión 35 en andamios: 0 (paso 6); seis parquet en `40_salidas/intermedios/` medidos (H4, iguales); R 4.6.2 con los paquetes, Node, npx y Babel 8.1.5 con M-DERIVA `distintas 0` medidos (H2 y H5, iguales); regiones sin tilde de hoy: se mide en T2 paso 2; trayectoria de media con 2016, tabla sin tope y paso 32 sin tolerancia a la lista vacía: se miden en T2 pasos 2, 3 y 6; parche aplicable y simulado: se mide en T1; payload reproducible: se mide en T2 paso 4 (🔒1); `auditar_cifras_helpers.R` sin efecto por nombre: se mide en T2 paso 5 (🔒7)
dato: rama de H5 aplicada: ninguna (paquetes TRUE, node si, npx si, Babel rc 0, M-DERIVA de partida distintas 0)
Estado: completada
Commits: 7acb5a9 docs(encargo): pulido del motor (sesion 35)
Cambios sustantivos: commit del encargo; log y anexos `50_0_alcance.txt` y `50_0_entorno_esperado.txt` creados (sin seguimiento hasta FASE L)
Verificación: las líneas `medir:`, `esperado:` y `obtenido:` de esta sección, todas coincidentes
Alcance: `arbol 0` antes y después del commit `docs(encargo)`
Regresión: no aplica en FASE 0 (calibraciones de H6 en verde: atrib, staged, arbol, alcance, 🔒6, senal y privacidad disparan y no disparan en falso)
Subagentes: sin subagentes
Bugs: ninguno
Decisiones autónomas: la forma exacta de `md5sum` (con el asterisco de modo binario) se toma tal cual como la forma de §6.3 paso 3; alternativa descartada: quitar el asterisco, que cambiaría la forma medida; reversible
Errores propios: EP-01 lecturas previas con la shell antes de la llamada de `mktemp` (dos llamadas, cada una con dos comandos), contra §0.4; EP-02 tandas con más de una llamada en FASE 0: el testigo escrito y leído en la misma tanda; y cinco tandas con varias llamadas después de crear el log (una edición del log con cuatro `<MEDIR>` de H2 y la sonda completa; una edición del log con los `<MEDIR>` de H3, H4 y H5; las escrituras plantadas de H6 con siete `<MEDIR>` que las usan; dos `<MEDIR>` de 🔒2, el `mkdir` de `priv` y su `<MEDIR>`, `date` y una lectura del log; y tres ediciones de la ficha con una lectura del log), contra «una llamada por tanda» de §0.4; todas las mediciones coincidieron
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas:
  - 11:47 modo automático de permisos (titular disponible; conteo de aprobaciones no observable)
Desviaciones: EP-01 y EP-02 (arriba); ninguna otra
Dudas: ninguna
dato: fin 2026-12-11T11:51:23-03:00

### FASE 1: T1, código, decisiones y prueba

dato: inicio 2026-12-11T11:51:23-03:00
medir: `git apply --check /tmp/tmp.hItKhskExb/motor.patch; echo "rc $?"`
esperado: rc 0
obtenido: rc 0
medir: `bash /tmp/tmp.hItKhskExb/anclas.sh`
esperado: 118e2373f7e495ba7c5f7d9b803e1baa / 015fb5edca6240400968d1dd89a71fef / 845a5d82d2781dd088514e0e548d8f2f / 8bc96c248d05ec8fdf7683f0d00b5be5 / f5503c262b480bb6f7ce94e64566259c / 829549d317732c1e9369c251add9fab4 / b9c824b166f06365b92e9a377b643add / 092fa2320840f3c6401caec5360b1ad9 / 52602cd9bc9b5acddeffe8c02589e6f7 / 5f39b9fb98261d06aff6a6679eeaacf8
obtenido: 118e2373f7e495ba7c5f7d9b803e1baa / 015fb5edca6240400968d1dd89a71fef / 845a5d82d2781dd088514e0e548d8f2f / 8bc96c248d05ec8fdf7683f0d00b5be5 / f5503c262b480bb6f7ce94e64566259c / 829549d317732c1e9369c251add9fab4 / b9c824b166f06365b92e9a377b643add / 092fa2320840f3c6401caec5360b1ad9 / 52602cd9bc9b5acddeffe8c02589e6f7 / 5f39b9fb98261d06aff6a6679eeaacf8
medir: `bash /tmp/tmp.hItKhskExb/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.hItKhskExb/parse.sh`
esperado: parse_ok
obtenido: parse_ok
medir: `bash /tmp/tmp.hItKhskExb/mderiva.sh /tmp/tmp.hItKhskExb/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html`
esperado: template 5aadb12ff4803d73a45ffb1761b9ce54 2016 | retrans 5aadb12ff4803d73a45ffb1761b9ce54 2016 | distintas 0
obtenido: template 5aadb12ff4803d73a45ffb1761b9ce54 2016 | retrans 5aadb12ff4803d73a45ffb1761b9ce54 2016 | distintas 0
medir: `bash /tmp/tmp.hItKhskExb/mderiva.sh /tmp/tmp.hItKhskExb/babel /tmp/tmp.hItKhskExb/app_viejo.jsx 30_procesamiento/33_motor_template.html`
esperado: template 5aadb12ff4803d73a45ffb1761b9ce54 2016 | retrans 90211aba958f8051eff9733c90ac0919 1989 | distintas 45
obtenido: template 5aadb12ff4803d73a45ffb1761b9ce54 2016 | retrans 90211aba958f8051eff9733c90ac0919 1989 | distintas 45
medir: `bash /tmp/tmp.hItKhskExb/arbol.sh | head -1`
esperado: arbol 8
obtenido: arbol 8
medir: `md5sum 50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md`
esperado: 9ffb7b0629b7b8467aa760e260ea840f *50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md
obtenido: 9ffb7b0629b7b8467aa760e260ea840f *50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md
medir: `git diff --cached --name-status --no-renames`
esperado: M	30_procesamiento/30_construir_auxiliares.R / M	30_procesamiento/32_agregar_territorial.R / M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_motor_template.html / M	50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md / A	50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md / M	README.md / A	tests/test_cobertura_vacia.R
obtenido: M	30_procesamiento/30_construir_auxiliares.R / M	30_procesamiento/32_agregar_territorial.R / M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_motor_template.html / M	50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md / A	50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md / M	README.md / A	tests/test_cobertura_vacia.R
medir: `bash /tmp/tmp.hItKhskExb/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
dato: lista completa de `arbol.sh` antes del `git add`: `arbol 8 / M 30_procesamiento/30_construir_auxiliares.R / M 30_procesamiento/32_agregar_territorial.R / M 30_procesamiento/33_app.jsx / M 30_procesamiento/33_motor_template.html / M 50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md / M README.md / ?? 50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md / ?? tests/test_cobertura_vacia.R` (exactamente los ocho archivos de T1)
dato: lectura de POLITICA §3 B-P sobre `git diff --cached --no-renames -U0` (una llamada): sin nombres de personas (los nombres oficiales de región que llevan el nombre de un personaje histórico no son datos de personas)
medir: commit T1 (pre-registro a mano, excepción de §0.4)
comando: git commit -m "feat(motor): regiones canonicas, trayectoria por nivel, tope de alertas y cobertura vacia (#24)" -- 30_procesamiento/30_construir_auxiliares.R 30_procesamiento/32_agregar_territorial.R 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html 50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md 50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md README.md tests/test_cobertura_vacia.R
esperado: [main <hash>] feat(motor): regiones canonicas, trayectoria por nivel, tope de alertas y cobertura vacia (#24)
obtenido: [main 4e223f1] feat(motor): regiones canonicas, trayectoria por nivel, tope de alertas y cobertura vacia (#24) (escrito después: FASE 1)
dato: hash_t1 4e223f1
medir: `git diff --no-renames --name-only 7acb5a9 HEAD -- docs`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.hItKhskExb/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.hItKhskExb/atrib.sh 829881e HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.hItKhskExb/alcance.sh 7acb5a9 HEAD 50_documentacion/encargos/202612/20261211_pulido_motor/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 7acb5a9 HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.hItKhskExb/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
Estado: completada
Commits: 4e223f1 feat(motor): regiones canonicas, trayectoria por nivel, tope de alertas y cobertura vacia (#24)
Cambios sustantivos: parche de §7 instalado con `git apply` (ocho archivos: pasos 30 y 32, `33_app.jsx` y su template, la decisión de alertas, la decisión nueva, `README.md` y `tests/test_cobertura_vacia.R`), sin edición a mano
Verificación: `git apply --check` rc 0; md5 de los ocho archivos iguales a la columna «después (T1)» de §3 y el auxiliar y `docs/index.html` sin cambio; M-DERIVA `distintas 0` (2016 líneas) con su calibración `distintas 45`
Alcance: `arbol 8` antes del commit con exactamente los ocho archivos; 🔒5 `fuera 0`; `arbol 0` después
Regresión: `parse_ok` y M-DERIVA (pasos 4 y 5)
Subagentes: sin subagentes
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Desviaciones: ninguna
Dudas: ninguna
dato: fin 2026-12-11T11:53:06-03:00

### FASE 2: T2, regeneración, verificación y commit del motor

dato: inicio 2026-12-11T11:53:06-03:00
medir: `md5sum /tmp/tmp.hItKhskExb/ref.html /tmp/tmp.hItKhskExb/viejo.html | cut -c1-32`
esperado: 5f39b9fb98261d06aff6a6679eeaacf8 / a89e47e09499022a2d2ac121b63796fd
obtenido: 5f39b9fb98261d06aff6a6679eeaacf8 / a89e47e09499022a2d2ac121b63796fd
medir: `bash /tmp/tmp.hItKhskExb/regiones.sh /tmp/tmp.hItKhskExb /tmp/tmp.hItKhskExb/ref.html /tmp/tmp.hItKhskExb/ref.html`
esperado: resto identico / regiones 16 canon 6 cod iguales / comunas 345 reg_canon 97 otros_campos iguales
obtenido: resto identico / regiones 16 canon 6 cod iguales / comunas 345 reg_canon 97 otros_campos iguales
medir: `bash /tmp/tmp.hItKhskExb/regiones.sh /tmp/tmp.hItKhskExb /tmp/tmp.hItKhskExb/viejo.html /tmp/tmp.hItKhskExb/ref.html`
esperado: resto distinto: meta sleps establecimientos territorial sin_vigente rbd alertas / regiones 16 canon 6 cod iguales / comunas 345 reg_canon 97 otros_campos distintos
obtenido: resto distinto: meta sleps establecimientos territorial sin_vigente rbd alertas / regiones 16 canon 6 cod iguales / comunas 345 reg_canon 97 otros_campos distintos
medir: `bash /tmp/tmp.hItKhskExb/alertas.sh /tmp/tmp.hItKhskExb /tmp/tmp.hItKhskExb/test_plantado.R`
esperado: alertas_rc 1 / Regla: caso [dos seguidas], campo seg: esperado 3, obtenido 2.
obtenido: alertas_rc 1 / Regla: caso [dos seguidas], campo seg: esperado 3, obtenido 2.
medir: `grep -c "const ALERTAS_PASO = 50;" /tmp/tmp.hItKhskExb/ref.html`
esperado: 0
obtenido: 0
medir: `grep -c "aniosDe(entity, nivel)" /tmp/tmp.hItKhskExb/ref.html`
esperado: 0
obtenido: 0
medir: `md5sum /tmp/tmp.hItKhskExb/viejo/32_agregar_territorial.R | cut -c1-32`
esperado: 31b336d9dd5d6eee45e66d2966cf1ef8
obtenido: 31b336d9dd5d6eee45e66d2966cf1ef8
medir: `bash /tmp/tmp.hItKhskExb/pipeline.sh /tmp/tmp.hItKhskExb`
esperado: rc 0 / ok_pasos 4 / avisos 0 / OK: 346 comunas, 16 regiones y 73 establecimientos de Costa Central con nombre canonico. / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026)
obtenido: rc 0 / ok_pasos 4 / avisos 0 / OK: 346 comunas, 16 regiones y 73 establecimientos de Costa Central con nombre canonico. / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026)
medir: `bash /tmp/tmp.hItKhskExb/cobertura.sh /tmp/tmp.hItKhskExb /tmp/tmp.hItKhskExb/viejo`
esperado: cobertura_rc 1 / Paso 32 con COBERTURA_PARCIAL vacia / causa 1
obtenido: cobertura_rc 1 / Paso 32 con COBERTURA_PARCIAL vacia / causa 1
medir: `bash /tmp/tmp.hItKhskExb/regiones.sh /tmp/tmp.hItKhskExb docs/index.html /tmp/tmp.hItKhskExb/ref.html`
esperado: resto identico / regiones 16 canon 16 cod iguales / comunas 345 reg_canon 345 otros_campos iguales
obtenido: resto identico / regiones 16 canon 16 cod iguales / comunas 345 reg_canon 345 otros_campos iguales
medir: `bash /tmp/tmp.hItKhskExb/pruebas.sh /tmp/tmp.hItKhskExb`
esperado: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
obtenido: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
medir: `bash /tmp/tmp.hItKhskExb/alertas.sh /tmp/tmp.hItKhskExb`
esperado: alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===
obtenido: alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===
medir: `bash /tmp/tmp.hItKhskExb/cobertura.sh /tmp/tmp.hItKhskExb`
esperado: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas === / causa 0
obtenido: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas === / causa 0
medir: `grep -c "const ALERTAS_PASO = 50;" docs/index.html`
esperado: 1
obtenido: 1
medir: `grep -c "aniosDe(entity, nivel)" docs/index.html`
esperado: 4
obtenido: 4
medir: `git status --porcelain --no-renames --untracked-files=all -- docs 40_salidas tests`
esperado:  M docs/index.html
obtenido:  M docs/index.html
medir: `bash /tmp/tmp.hItKhskExb/arbol.sh | head -1`
esperado: arbol 1
obtenido: arbol 1
medir: `md5sum 50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md`
esperado: 9ffb7b0629b7b8467aa760e260ea840f *50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md
obtenido: 9ffb7b0629b7b8467aa760e260ea840f *50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md
medir: `git diff --cached --name-status --no-renames`
esperado: M	docs/index.html
obtenido: M	docs/index.html
medir: `bash /tmp/tmp.hItKhskExb/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
dato: lista completa de `arbol.sh` antes del `git add`: `arbol 1 / M docs/index.html` (exactamente el archivo de T2)
medir: commit T2 (pre-registro a mano, excepción de §0.4)
comando: git commit -m "deploy(motor): publica el pulido del motor (#24)" -- docs/index.html
esperado: [main <hash>] deploy(motor): publica el pulido del motor (#24)
obtenido: [main 837ac75] deploy(motor): publica el pulido del motor (#24) (escrito después: FASE 2)
dato: hash_t2 837ac75
medir: `bash /tmp/tmp.hItKhskExb/regiones.sh /tmp/tmp.hItKhskExb docs/index.html /tmp/tmp.hItKhskExb/ref.html`
esperado: resto identico / regiones 16 canon 16 cod iguales / comunas 345 reg_canon 345 otros_campos iguales
obtenido: resto identico / regiones 16 canon 16 cod iguales / comunas 345 reg_canon 345 otros_campos iguales
medir: `bash /tmp/tmp.hItKhskExb/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.hItKhskExb/atrib.sh 829881e HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.hItKhskExb/alcance.sh 7acb5a9 HEAD 50_documentacion/encargos/202612/20261211_pulido_motor/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 7acb5a9 HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.hItKhskExb/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
Estado: completada
Commits: 837ac75 deploy(motor): publica el pulido del motor (#24)
Cambios sustantivos: `run_all()` regeneró `docs/index.html` (y las salidas ignoradas de `40_salidas/` y `tests/reportes/`); del payload solo cambian los nombres de región (16 regiones y 345 comunas con región canónica)
Verificación: referencias con md5 esperados; calibraciones de 🔒1 (`canon 6`, `reg_canon 97`; `resto distinto`, `otros_campos distintos`), de alertas (`alertas_rc 1`) y de cobertura vacía (`cobertura_rc 1`, `causa 1`) disparan; los dos `grep` del motor de partida dan 0; pipeline `rc 0`, 4 pasos OK, 0 avisos, 16 regiones canónicas, 73 filas de alertas con 11 en alerta; 🔒1 `resto identico / canon 16 / reg_canon 345`; motor publicado con `ALERTAS_PASO` (1) y `aniosDe(entity, nivel)` (4)
Alcance: `arbol 1` antes del commit con exactamente `docs/index.html`; 🔒5 `fuera 0`; `arbol 0` después
Regresión: 🔒7: auditoría F1 a F4 en verde, spot-check 8 + 2, alertas 24 casos + transporte de 73 filas, cobertura vacía con 5 años nacionales y 73 filas de alertas
Subagentes: sin subagentes
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Desviaciones: ninguna
Dudas: ninguna
dato: fin 2026-12-11T11:55:44-03:00

### FASE R: auditoría y reparación

dato: inicio 2026-12-11T11:55:44-03:00
Inventario (paso 1), escrito antes de auditar; copia en `<A>/50_r_inventario.txt`:
- R-01 autoinforme §0.3 (lecturas y escrituras fuera del repositorio y de `<TMP>`; `.R` o `.sh` no ordenados)
- R-02 arranque: antes de la llamada de `mktemp`, solo la lectura del paso 0 sin la shell
- R-03 disciplina de tandas
- R-04 FASE 0: H2 a H6 y piezas coinciden
- R-05 T1: el texto instalado es el auditado (md5)
- R-06 T1: el texto instalado no contradice el resto de cada archivo ni sus reglas (diff por archivo)
- R-07 T1: M-DERIVA `distintas 0`
- R-08 T2: pipeline `rc 0`, 4 pasos OK, 0 avisos, 16 regiones, 73 filas de alertas con 11 en alerta
- R-09 🔒1 sobre el blob commiteado
- R-10 🔒2
- R-11 🔒3
- R-12 🔒4 (líneas del log antes de cada commit)
- R-13 🔒5
- R-14 🔒6
- R-15 🔒7
- R-16 alcance global y md5 del encargo
- R-17 historia de `7acb5a9..HEAD`
- R-18 decisión nueva como blob en HEAD
- R-19 regresión de sintaxis (`parse_ok`)
medir: `bash /tmp/tmp.hItKhskExb/regiones.sh /tmp/tmp.hItKhskExb /tmp/tmp.hItKhskExb/publicado.html /tmp/tmp.hItKhskExb/ref.html`
esperado: resto identico / regiones 16 canon 16 cod iguales / comunas 345 reg_canon 345 otros_campos iguales
obtenido: resto identico / regiones 16 canon 16 cod iguales / comunas 345 reg_canon 345 otros_campos iguales
medir: `git cat-file -t HEAD:50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md`
esperado: blob
obtenido: blob
medir: `git show HEAD:30_procesamiento/32_agregar_territorial.R | md5sum | cut -c1-32`
esperado: 015fb5edca6240400968d1dd89a71fef
obtenido: 015fb5edca6240400968d1dd89a71fef
medir: `git show HEAD:tests/test_cobertura_vacia.R | md5sum | cut -c1-32`
esperado: 092fa2320840f3c6401caec5360b1ad9
obtenido: 092fa2320840f3c6401caec5360b1ad9
medir: `git log --format=%s 7acb5a9..HEAD`
esperado: deploy(motor): publica el pulido del motor (#24) / feat(motor): regiones canonicas, trayectoria por nivel, tope de alertas y cobertura vacia (#24)
obtenido: deploy(motor): publica el pulido del motor (#24) / feat(motor): regiones canonicas, trayectoria por nivel, tope de alertas y cobertura vacia (#24)
medir: `bash /tmp/tmp.hItKhskExb/regiones.sh /tmp/tmp.hItKhskExb docs/index.html /tmp/tmp.hItKhskExb/ref.html`
esperado: resto identico / regiones 16 canon 16 cod iguales / comunas 345 reg_canon 345 otros_campos iguales
obtenido: resto identico / regiones 16 canon 16 cod iguales / comunas 345 reg_canon 345 otros_campos iguales
medir: `bash /tmp/tmp.hItKhskExb/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.hItKhskExb/atrib.sh 829881e HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.hItKhskExb/alcance.sh 7acb5a9 HEAD 50_documentacion/encargos/202612/20261211_pulido_motor/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 7acb5a9 HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.hItKhskExb/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
medir: `md5sum 50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md`
esperado: 9ffb7b0629b7b8467aa760e260ea840f *50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md
obtenido: 9ffb7b0629b7b8467aa760e260ea840f *50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md
medir: `bash /tmp/tmp.hItKhskExb/parse.sh`
esperado: parse_ok
obtenido: parse_ok
medir: `bash /tmp/tmp.hItKhskExb/pruebas.sh /tmp/tmp.hItKhskExb`
esperado: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
obtenido: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
medir: `bash /tmp/tmp.hItKhskExb/alertas.sh /tmp/tmp.hItKhskExb`
esperado: alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===
obtenido: alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===
medir: `bash /tmp/tmp.hItKhskExb/cobertura.sh /tmp/tmp.hItKhskExb`
esperado: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas === / causa 0
obtenido: cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas === / causa 0
medir: `bash /tmp/tmp.hItKhskExb/atrib.sh plantado /tmp/tmp.hItKhskExb/atrib_plantado.txt`
esperado: atribucion 1
obtenido: atribucion 1
medir: `bash /tmp/tmp.hItKhskExb/staged.sh plantado /tmp/tmp.hItKhskExb/staged_plantado.txt`
esperado: rut 1 atribucion 1
obtenido: rut 1 atribucion 1
medir: `bash /tmp/tmp.hItKhskExb/alcance.sh ce65caa c5a1b16 50_documentacion/encargos/202612/20261211_pulido_motor/anexos/50_0_alcance.txt | head -1`
esperado: fuera 17
obtenido: fuera 17
medir: `bash /tmp/tmp.hItKhskExb/regiones.sh /tmp/tmp.hItKhskExb /tmp/tmp.hItKhskExb/viejo.html /tmp/tmp.hItKhskExb/ref.html`
esperado: resto distinto: meta sleps establecimientos territorial sin_vigente rbd alertas / regiones 16 canon 6 cod iguales / comunas 345 reg_canon 97 otros_campos distintos
obtenido: resto distinto: meta sleps establecimientos territorial sin_vigente rbd alertas / regiones 16 canon 6 cod iguales / comunas 345 reg_canon 97 otros_campos distintos
medir: `bash /tmp/tmp.hItKhskExb/alertas.sh /tmp/tmp.hItKhskExb /tmp/tmp.hItKhskExb/test_plantado.R`
esperado: alertas_rc 1 / Regla: caso [dos seguidas], campo seg: esperado 3, obtenido 2.
obtenido: alertas_rc 1 / Regla: caso [dos seguidas], campo seg: esperado 3, obtenido 2.
medir: `bash /tmp/tmp.hItKhskExb/cobertura.sh /tmp/tmp.hItKhskExb /tmp/tmp.hItKhskExb/viejo`
esperado: cobertura_rc 1 / Paso 32 con COBERTURA_PARCIAL vacia / causa 1
obtenido: cobertura_rc 1 / Paso 32 con COBERTURA_PARCIAL vacia / causa 1
dato: control positivo (paso 6): los seis casos plantados disparan (atrib, staged, alcance, regiones con el motor de `053656f`, alertas plantada, cobertura con el paso 32 de `<H0>`)
dato: filas de texto (paso 2): releídos los diffs de los ocho archivos de T1 contra `7acb5a9`, una llamada por archivo; sin contradicción con el resto de cada archivo ni con sus reglas; todas las llamadas a `aniosDe` del JSX pasan `nivel` (`git grep -n "aniosDe(" HEAD -- 30_procesamiento/33_app.jsx`: definición y tres usos)
dato: 🔒4 (paso 3): se reporta con las mediciones de `staged.sh` antes de cada commit (FASE 0, T1 y T2: `rut 0 atribucion 0` las tres), sin volver a correrlo
dato: panel adversarial: no aplica (subagentes 0, por contrato)

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | autoinforme §0.3: nada fuera del repositorio ni de `<TMP>` por iniciativa propia, salvo autorizaciones 2 y 4; ningún `.R` ni `.sh` no ordenado | repaso de la lista de llamadas | sin faltas | sin faltas: fuera del repositorio solo el kit (por `medir.R`, la sonda, `hash-object`, `status`, autorización 2) y npm en `<TMP>/babel` (autorización 4); escrituras solo en el repositorio y en `<TMP>`; ningún `.R` ni `.sh` propio | ninguna | ninguna | ninguno | no aplica |
| R-02 | arranque: antes de la llamada de `mktemp`, solo la lectura del paso 0 sin la shell | repaso de la lista de llamadas | 0 llamadas a la shell | 2 llamadas a la shell de solo lectura (`ls`+`cat` y `wc`+`grep` del encargo), sin escritura (EP-01) | ADVIERTE | registrada | ninguno | no aplica |
| R-03 | disciplina de tandas | repaso de la lista de llamadas | ninguna tanda con dos llamadas | FASE 0: testigo escrito y leído en una tanda y cinco tandas con varias llamadas (EP-02); FASE 2: un intento de edición del log con un ancla inexistente que la herramienta rechazó sin efecto (EP-03); desde FASE 1, una llamada por tanda | ADVIERTE | registrada | ninguno | no aplica |
| R-04 | FASE 0: H2 a H6 y piezas | líneas del log de FASE 0 | coinciden | coinciden (23 piezas, kit, anclas, entorno, Babel, M-DERIVA de partida, calibraciones) | ninguna | ninguna | ninguno | no aplica |
| R-05 | T1: texto instalado = auditado | `git show HEAD:<ruta> \| md5sum` (paso 32 y prueba) | `015fb5ed...` y `092fa232...` | iguales | ninguna | ninguna | ninguno | no aplica |
| R-06 | T1: texto instalado coherente | `git diff --no-renames 7acb5a9 HEAD -- <ruta>`, ocho llamadas | sin contradicción | sin contradicción | ninguna | ninguna | ninguno | no aplica |
| R-07 | M-DERIVA | `mderiva.sh` de T1 paso 5 | `distintas 0` | `distintas 0` (2016 líneas); calibración `distintas 45` | ninguna | ninguna | ninguno | no aplica |
| R-08 | pipeline | `pipeline.sh` (T2 paso 3) | `rc 0 / ok_pasos 4 / avisos 0 / 16 regiones / 73 filas, 11 en alerta` | igual | ninguna | ninguna | ninguno | no aplica |
| R-09 | 🔒1 | `regiones.sh` sobre `HEAD:docs/index.html` y sobre el disco | `resto identico / canon 16 / reg_canon 345` | igual en los dos | ninguna | ninguna | ninguno | no aplica |
| R-10 | 🔒2 | `senal.sh` | `senal 6` | `senal 6` | ninguna | ninguna | ninguno | no aplica |
| R-11 | 🔒3 | `atrib.sh 829881e HEAD` | `atribucion 0` | `atribucion 0` | ninguna | ninguna | ninguno | no aplica |
| R-12 | 🔒4 | líneas del log antes de cada commit | `rut 0 atribucion 0` x3 | igual x3 | ninguna | ninguna | ninguno | no aplica |
| R-13 | 🔒5 | `alcance.sh 7acb5a9 HEAD` | `fuera 0` | `fuera 0` | ninguna | ninguna | ninguno | no aplica |
| R-14 | 🔒6 | `git diff --name-status 7acb5a9 HEAD -- 20_insumos 40_salidas` | vacío | vacío | ninguna | ninguna | ninguno | no aplica |
| R-15 | 🔒7 | `pruebas.sh`, `alertas.sh`, `cobertura.sh` | verdes | verdes | ninguna | ninguna | ninguno | no aplica |
| R-16 | alcance global | `arbol.sh`; `md5sum` del encargo | `arbol 0`; forma de FASE 0 | igual | ninguna | ninguna | ninguno | no aplica |
| R-17 | historia | `git log --format=%s 7acb5a9..HEAD` | asuntos de T2 y T1 | igual | ninguna | ninguna | ninguno | no aplica |
| R-18 | decisión nueva | `git cat-file -t` | `blob` | `blob` | ninguna | ninguna | ninguno | no aplica |
| R-19 | sintaxis | `parse.sh` | `parse_ok` | `parse_ok` | ninguna | ninguna | ninguno | no aplica |

Veredicto global: APROBADO CON ADVERTENCIAS (BLOQUEA 0, REPARA 0, ADVIERTE 2: R-02 y R-03; reparados 0; ciclos de reparación 0)
Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno (solo auditoría)
Verificación: las líneas `medir:`, `esperado:` y `obtenido:` de esta sección, todas coincidentes
Alcance: 🔒5 `fuera 0`; `arbol 0`; md5 del encargo sin cambio
Regresión: `parse_ok`; 🔒7 en verde
Subagentes: sin subagentes
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: EP-03 (FASE 2): un intento de edición del log anclado en un texto que no existía, con un reemplazo que habría borrado evidencia; la herramienta lo rechazó sin efecto y la edición se rehízo con el ancla correcta
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Desviaciones: ninguna en esta fase
Dudas: ninguna
dato: fin 2026-12-11T11:58:50-03:00
medir: `bash /tmp/tmp.hItKhskExb/arbol.sh`
esperado: arbol 0
obtenido: arbol 0

## Cierre

1. Resumen: T1 instaló el parche de §7 (regiones desde `nombre_region`, trayectoria por nivel, tope de 50 filas con «Mostrar 50 más», paso 32 tolerante a `COBERTURA_PARCIAL` vacía con su prueba, y las dos decisiones) y T2 regeneró el motor; del payload solo cambian los nombres de región; 7 de 7 invariantes en PASA; FASE R APROBADO CON ADVERTENCIAS (2 ADVIERTE de disciplina de ejecución, sin efecto sobre la meta). Sin push.
2. Inventario de commits:
   - 837ac75 deploy(motor): publica el pulido del motor (#24) (FASE 2, T2)
   - 4e223f1 feat(motor): regiones canonicas, trayectoria por nivel, tope de alertas y cobertura vacia (#24) (FASE 1, T1)
   - 7acb5a9 docs(encargo): pulido del motor (sesion 35) (FASE 0, hash_inicial)
3. Auditoría de FASE R: tabla en la sección `### FASE R`; veredicto APROBADO CON ADVERTENCIAS (B/R/A = 0/0/2: R-02 y R-03).
4. Verificación de invariantes:
- 🔒1 solo cambian los nombres de región, y al canónico: PASA
- 🔒2 segunda señal y paleta intactas: PASA
- 🔒3 sin atribución a la herramienta: PASA
- 🔒4 privacidad de lo que entra: PASA
- 🔒5 nada fuera del alcance: PASA
- 🔒6 datos versionados intactos: PASA
- 🔒7 cifras, alertas y cobertura vacía: PASA
5. Decisiones del titular registradas: #24 precisiones de Alertas confirmadas; #24 regiones desde `nombre_region` con los cuatro nombres largos oficiales; #24 tabla con 50 filas y «Mostrar 50 más»; #24 trayectoria de media sin 2016; #24 paso 32 con `COBERTURA_PARCIAL` vacía probado antes de #22; pipeline y pruebas a cargo de Claude Code. Ninguna decisión nueva durante la corrida.
6. Estado de cifras: 🔒1 `resto identico / regiones 16 canon 16 cod iguales / comunas 345 reg_canon 345 otros_campos iguales` (en el disco y en el blob commiteado); 🔒6 vacío; 🔒7 auditoría F1 a F4 en verde, spot-check 8 celdas de presencia + 2 de ausencia, alertas 24 casos + transporte de 73 filas, cobertura vacía con celdas nacionales en 5 años y 73 filas de alertas; M-DERIVA medida (`distintas 0`, 2016 líneas). Pipeline: 346 comunas, 16 regiones y 73 establecimientos de Costa Central con nombre canónico; alertas 73 filas, 11 en alerta. Sin nombres de establecimientos.
7. Dudas y pendientes consolidados: ninguna duda; ningún BLOQUEA ni REPARA abierto. Pendientes para el traspaso: «revisión visual del titular en el sitio publicado, en escritorio y en iPhone: nombres de región con tilde en el selector y en la comparación, trayectoria de Educación Media sin 2016, tabla de Alertas y su botón «Mostrar 50 más» (con los datos de hoy Costa Central tiene menos de 50 alertas, así que el botón se verá con la base nacional), y el detalle de un establecimiento de media sin 2016»; «`tests/auditar_cifras_helpers.R` conserva un mapa de regiones sin tildes que no entra en ninguna comparación».
8. Registro de errores:

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | lectura_agrupada | FASE 0 | §0.4 «Ninguna llamada a la shell antes de la llamada de `mktemp`» | dos llamadas a la shell de solo lectura (`ls`+`cat`, `wc`+`grep`) del encargo antes de la llamada de `mktemp`, cada una con dos comandos | leer el encargo solo con la herramienta de lectura | llamadas_extra 2 | no_aplica | otro | archivo de 160 KB; reflejo de abrirlo con la shell antes de leer su contrato | ninguna |
| EP-02 | ejecucion | medicion_en_tanda | FASE 0 | §0.4 «Una llamada por tanda, siempre» | el testigo escrito y leído en una tanda, y cinco tandas con varias llamadas (ediciones del log con `<MEDIR>`, escrituras plantadas con los `<MEDIR>` que las usan, varias ediciones de la ficha); todas las mediciones coincidieron | un `<MEDIR>` por tanda y nada más; escrituras en su propia tanda | ninguno | no_aplica | otro | paso con muchas mediciones independientes en apariencia | ninguna |
| EP-03 | ejecucion | edicion_del_log | FASE 2 | §0.4 «la edición se ancla en las últimas líneas del archivo» | un intento de edición anclado en un texto inexistente y con un reemplazo que habría borrado evidencia; la herramienta lo rechazó sin efecto | anclar en las últimas líneas leídas y agregar sin reemplazar | llamadas_extra 1 | no_aplica | otro | ancla escrita de memoria | ninguna |
| DP-01 | protocolo | costo_desproporcionado | FASE R | §8.3 paso 2 «releyendo el diff de cada archivo de T1 contra su blob de partida, archivo por archivo» | ocho llamadas que releyeron el mismo contenido ya leído entero en la lectura B-P de T1 (blobs idénticos por md5); no aportaron hallazgos | permitir que la lectura B-P de T1 cuente como relectura cuando los md5 instalados coinciden, o pedir una sola llamada con el diff completo | llamadas_extra 8 | no_aplica | otro | regla de filas de texto | una sola llamada con el diff completo de T1 cuando la lectura B-P ya lo cubrió y los md5 coinciden |

9. Notas para el revisor: la conducta en navegador (ANIOS_NIVEL leído de `DATA.territorial`, el botón y el estado de la tabla) no se ejerció en esta estación: solo se midió su presencia en el motor (`grep`) y su derivación (M-DERIVA); la prueba en Chrome sin interfaz fue de la sesión redactora. `nombres_region` del paso 32 se arma desde `comunas_chile.parquet`, así que una región sin comunas con establecimientos activos quedaría sin nombre (hoy las 16 están). Las advertencias R-02 y R-03 son de disciplina de ejecución, no del producto.
10. Estado de cierre: commiteados `docs(encargo)`, T1, T2 y el `docs(log)` de FASE L, todo en `main` local; sin push: lo publica el titular después de la evaluación. Queda al titular: el push y la revisión visual.
11. Calidad del encargo: ninguna fila de origen `encargo`.
12. Fricciones de entorno: ninguna fila de origen `entorno`.
13. Intervenciones y tiempos:
- intervencion: 11:51 modo automático de permisos (titular disponible; conteo de aprobaciones no observable)
   - inicio 2026-12-11T11:47:20-03:00; fin: el de la ficha; estimación sin base; suma de las duraciones de las fases 690 s (FASE 0 243, FASE 1 103, FASE 2 158, FASE R 186; fuente: `date -d` sobre las horas de `dato: inicio` y `dato: fin`); compactaciones de contexto: 0.
medir: `test -f ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R; echo "rc $?"`
esperado: rc 0
obtenido: rc 0
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=50_documentacion/encargos/202612/20261211_pulido_motor/50_log.md; echo "rc $?"`
esperado: valida 50_documentacion/encargos/202612/20261211_pulido_motor / rc 0
obtenido: valida 50_documentacion/encargos/202612/20261211_pulido_motor / rc 0
medir: `bash /tmp/tmp.hItKhskExb/privacidad.sh 50_documentacion/encargos/202612/20261211_pulido_motor`
esperado: rut_codigo=1 raya=0 rutas_codigo=1
obtenido: rut_codigo=1 raya=0 rutas_codigo=1
dato: lectura del log y de los anexos (`50_0_alcance.txt`, `50_0_entorno_esperado.txt`, `50_r_inventario.txt`): sin filas de datos ni nombres de personas; ningún RUT reemplazado; ninguna ruta personal (escrito después: FASE L)
dato: verificación del archivo (FASE L paso 7, medida antes de escribir estas líneas; escrito después: FASE L): `ls -l` 51101 bytes (propietario omitido: es la cuenta del titular); `wc -l` 580; `head -1` = `---`; `fin_ok`; `grep -c '^### FASE'` = 4; paridad `esperado:` 110 + `- faltante: esperado de` 0 = `obtenido:` 110; `grep -c '^## J'` = 1 con el bloque relleno
dato: `medir.R --revisar` (escrito después: FASE L): `esperado: 110 | medidos: 106 | sin_medir: 4 | escrito_despues: 4 | obtenido: 110`; los 4 `sin_medir` son las excepciones declaradas de §0.4 (primera medición de H3 y los commits `docs(encargo)`, T1 y T2); ningún `esperado:` fuera de `medir.R` sin declarar
dato: ficha validada en el primer intento; ninguna clave corregida

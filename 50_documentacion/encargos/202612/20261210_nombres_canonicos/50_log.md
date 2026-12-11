---
expediente: 50_documentacion/encargos/202612/20261210_nombres_canonicos
repo: slep_categoria_desempeno
protocolo: "v1.16"
encargo_md5: "7103c711d546454d5dad149679c00d14"
origen: ninguno
inicio: 2026-12-11T08:38:41-03:00
fin: 2026-12-11T08:50:34-03:00
hash_inicial: "3f80c32"
hash_final: "a229dd2"
auditoria_redaccion: {nivel: 3, puntaje: 5, rondas: 2, bloquea: 1, corregir: 11, menor: 24, menor_abiertos: 0, completa: "si"}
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
tiempos: {estimacion_min: sin_base, duracion_min: 12, espera_humana_min: no_medible, duracion_activa_min: 9, desvio_estimacion: no_medible}
push: "no"
---

# Log: nombres canónicos en el motor (sesión 34)

Meta: Nombres canónicos de comunas y de establecimientos de Costa Central en el motor, resto del payload sin cambio (#21)

- Fecha: 2026-12-11T08:38:41-03:00
- Repo: slep_categoria_desempeno; rama: `main`
- EXPEDIENTE: 50_documentacion/encargos/202612/20261210_nombres_canonicos; ORIGEN: ninguno
- ENTORNO: estación Windows (`estacion_windows`), bash de Git para Windows, R 4.6 con biblioteca global (`--no-init-file`), Node y npx, raíz del repositorio
- EJECUCIÓN: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0. Orquestación real: secuencial; subagentes usados: 0, por contrato
- ESTIMACIÓN: sin base (n < 5)
- AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 5: C1, C2, C8); anexo al final
- FASE −1: no aplica (titular presente durante toda la corrida)
- **Grafo:** T1 (código y decisión); T2 (regeneración y commit del motor) requiere T1; FASE R y FASE L fuera del grafo
- Sin subagentes.
- Topes: 3 intentos por bug, 2 ciclos de reparación, 1 reintento por causa transitoria.
- `<TMP>` y `<TMPW>`: medidos en FASE 0.

## J. Juicio
- Meta y resultado: nombres canónicos de comunas y de los 73 establecimientos de Costa Central en el motor, resto del payload sin cambio → cumplida.
- Estado por tarea: T1 completada (09c3c06); T2 completada (a229dd2).
- Commits: 2 en 3f80c32..a229dd2 (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/2; reparados 0; abiertos 0 (ninguno).
- Auditoría de redacción: nivel 3 (puntaje 5); rondas 2; BLOQUEA/CORREGIR/MENOR = 1/11/24; MENOR abiertos 0.
- Invariantes: 7/7 PASA; FALLA: ninguno.
- Cifras críticas: payload idéntico fuera de los nombres, con 345 comunas y 73 establecimientos de Costa Central canónicos (evidencia: 🔒1); pruebas verdes; M-DERIVA medida.
- Decisiones autónomas de mayor riesgo: ninguna (el código y su orden vinieron del encargo).
- Desviaciones respecto del encargo: una lectura previa con la shell antes de `mktemp` (R-02) y varias tandas con más de una llamada dependiente (R-22); sin efecto en el log ni en el árbol.
- Calidad del encargo: 0 defectos; escapo_a: ninguno.
- Dudas abiertas: 0.
- Errores propios: 3 registrados (EP-01 a EP-03); ninguno costó más de un turno.
- Qué debe verificar el revisor por sí mismo: `git show --stat 09c3c06 a229dd2` y el sitio local `docs/index.html`: el buscador con «basica» y «concon» sin tilde, la lista de establecimientos del SLEP Costa Central y la pestaña Alertas.
- No publicado / queda al usuario: sin push por contrato (lo publica el titular después de la evaluación); la revisión visual.
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:12 (ficha; activa 9); compactaciones de contexto 0.

## Registro por fase

### FASE 0: arranque, log, punto de retorno y calibraciones
dato: inicio 2026-12-11T08:38:41-03:00
- Excepción de pre-registro declarada: los pasos 1 a 3 corrieron antes de que existiera el log y van como `dato:` (§0.4).
dato: lectura previa con la shell: una llamada antes de la de `mktemp` (`cd` a la raíz, `ls -la` del expediente y `cat` del encargo, cuya salida la herramienta truncó a un archivo propio); después el encargo se leyó completo con la herramienta de lectura en tramos de 200 líneas (1352 líneas)
dato: directorio de trabajo = raíz del repositorio: sí (las dos primeras líneas de la llamada de `mktemp` iguales)
dato: `<TMP>` creado bajo `/tmp/`: sí
dato: testigo escrito, leído y editado con las herramientas de archivos: sí
dato: mensaje de lanzamiento igual a las tres líneas de §12 (Claude Code): sí; el comando de PowerShell no es observable desde la sesión
- H3, primera medición (pre-registro a mano, segunda excepción de §0.4):
comando: bash -c 'for f in encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R; do git -C ../herramientas_dev hash-object $f; done'
esperado: 59c159066a5089c8710d45c25c9e32cc61829b46 / 076855cea5d65a8dab3434c60018ac0ed9d79654 / dc4ac165c37b72e80615df1b5916c15cb096a398 / fef0ed3ca3006d3a46386e68a053693e5743d20e
obtenido: 59c159066a5089c8710d45c25c9e32cc61829b46 / 076855cea5d65a8dab3434c60018ac0ed9d79654 / dc4ac165c37b72e80615df1b5916c15cb096a398 / fef0ed3ca3006d3a46386e68a053693e5743d20e (escrito después: FASE 0)
medir: `grep -c "$(printf "\r")" 50_documentacion/encargos/202612/20261210_nombres_canonicos/50_log.md`
esperado: 0
obtenido: 0
medir: `grep -c "$(printf "\r")" 50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md`
esperado: 0
obtenido: 0
medir: `md5sum /tmp/tmp.Y2aBwE8cyf/extraer.sh | cut -c1-32`
esperado: 80ce4a2231080fd94e2535622c1ed727
obtenido: 80ce4a2231080fd94e2535622c1ed727
medir: `for p in arbol.sh atrib.sh staged.sh alcance.sh privacidad.sh anclas.sh senal.sh mderiva.sh babel.sh entorno.sh parse.sh pipeline.sh pruebas.sh alertas.sh nombres.sh; do bash /tmp/tmp.Y2aBwE8cyf/extraer.sh 50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md $p /tmp/tmp.Y2aBwE8cyf/$p; done`
esperado: 24e53b5a6f1dafab133ef9dce1dbeb81 / b95575ba1b06327f9384b9ef02907061 / bc26e5d8fb908f66b551aca95745fb33 / 99913735876eb58e8a79885d09ace2ed / c1c8e69a4fa624a3cde7c322ab683758 / 6d5f700a46ccdd2f1cb8a862eb70b8ab / 7dbb5e7600044b6748a4225db9d2fcf2 / db687a4ee710475e7e7eeaa5af9f8aa1 / d54c293e1a315d9f368fa251f4658c2c / 4996a3b3faf2fd74cbf2a63834bd44d9 / 8dba3ff41b0bea71064283d10d86fa23 / a6b2b25ca9582c37749b95ed8911eb0b / c6bf466186c6081813c9f2585b047eb5 / af03d3b348a593fbcc0716b7c5085b60 / 9c907156536cd0934c2252668258659a
obtenido: 24e53b5a6f1dafab133ef9dce1dbeb81 / b95575ba1b06327f9384b9ef02907061 / bc26e5d8fb908f66b551aca95745fb33 / 99913735876eb58e8a79885d09ace2ed / c1c8e69a4fa624a3cde7c322ab683758 / 6d5f700a46ccdd2f1cb8a862eb70b8ab / 7dbb5e7600044b6748a4225db9d2fcf2 / db687a4ee710475e7e7eeaa5af9f8aa1 / d54c293e1a315d9f368fa251f4658c2c / 4996a3b3faf2fd74cbf2a63834bd44d9 / 8dba3ff41b0bea71064283d10d86fa23 / a6b2b25ca9582c37749b95ed8911eb0b / c6bf466186c6081813c9f2585b047eb5 / af03d3b348a593fbcc0716b7c5085b60 / 9c907156536cd0934c2252668258659a
medir: `for p in verificar_nombres.R babel.config.json motor.patch; do bash /tmp/tmp.Y2aBwE8cyf/extraer.sh 50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md $p /tmp/tmp.Y2aBwE8cyf/$p; done`
esperado: c7996ab285abe314d80fe5a3abf2098a / deba4b98f27f9c1db7b19787a7762bc1 / afeffb24be038257218b03f4cb00ad70
obtenido: c7996ab285abe314d80fe5a3abf2098a / deba4b98f27f9c1db7b19787a7762bc1 / afeffb24be038257218b03f4cb00ad70
medir: `bash /tmp/tmp.Y2aBwE8cyf/extraer.sh 50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md 50_0_alcance.txt 50_documentacion/encargos/202612/20261210_nombres_canonicos/anexos/50_0_alcance.txt`
esperado: a67c299a554c08cbc5687e33730a368c
obtenido: a67c299a554c08cbc5687e33730a368c
medir: `for f in /tmp/tmp.Y2aBwE8cyf/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok`
esperado: sintaxis_ok
obtenido: sintaxis_ok
medir: `bash /tmp/tmp.Y2aBwE8cyf/extraer.sh 50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md no_existe /tmp/tmp.Y2aBwE8cyf/vacio.txt`
esperado: d41d8cd98f00b204e9800998ecf8427e
obtenido: d41d8cd98f00b204e9800998ecf8427e
medir: `git rev-parse --abbrev-ref HEAD`
esperado: main
obtenido: main
medir: `git rev-parse --short HEAD`
esperado: 791bce4
obtenido: 791bce4
medir: `git rev-list --left-right --count @{u}...HEAD`
esperado: 0	0
obtenido: 0	0
medir: `git remote get-url origin`
esperado: https://github.com/tomgc/slep_categoria_desempeno.git
obtenido: https://github.com/tomgc/slep_categoria_desempeno.git
medir: `bash /tmp/tmp.Y2aBwE8cyf/arbol.sh`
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
medir: `git diff --cached --name-status --no-renames`
esperado: A	50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md
obtenido: A	50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md
medir: `bash /tmp/tmp.Y2aBwE8cyf/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
dato: git status --porcelain --no-renames --untracked-files=all (antes del git add): ?? 50_documentacion/andamios/20261210_errores_asistente_sesion34.md / ?? 50_documentacion/andamios/20261210_pendientes_sesion34.md / ?? <EXP>/50_encargo.md / ?? <EXP>/50_log.md / ?? <EXP>/anexos/50_0_alcance.txt (los dos registros de la sesión 34 siguen sin seguimiento)
dato: memoria de Claude Code cargada al iniciar: ninguna fuera del `CLAUDE.md` del repositorio; el entorno inyectó instrucciones genéricas de memoria automática (sin contenido de memoria), que no se siguen (ver Desviaciones); la línea «Memoria automática de Claude Code: apagada.» está en el mensaje de lanzamiento
dato: md5sum <EXP>/50_encargo.md → `7103c711d546454d5dad149679c00d14 *50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md` (forma exacta para §6.3 paso 3)
dato: encargo_md5 "7103c711d546454d5dad149679c00d14"
dato: auditoria_redaccion: nivel 3, puntaje 5, rondas 2, BLOQUEA 1+0, CORREGIR 9+2, MENOR 19+5, MENOR abiertos 0, completa
comando: git commit -m "docs(encargo): nombres canonicos en el motor (sesion 34)" -- 50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md
esperado: [main <hash>] docs(encargo): nombres canonicos en el motor (sesion 34)
obtenido: [main 3f80c32] docs(encargo): nombres canonicos en el motor (sesion 34) (escrito después: FASE 0)
dato: hash_inicial 3f80c32
medir: `bash /tmp/tmp.Y2aBwE8cyf/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
medir: `bash /tmp/tmp.Y2aBwE8cyf/extraer.sh 50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md 50_0_entorno_esperado.txt 50_documentacion/encargos/202612/20261210_nombres_canonicos/anexos/50_0_entorno_esperado.txt`
esperado: 31723e27dbf5cc6d220a78f9b1ac62ba
obtenido: 31723e27dbf5cc6d220a78f9b1ac62ba
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=50_documentacion/encargos/202612/20261210_nombres_canonicos/anexos/50_0_entorno_esperado.txt | tail -1`
esperado: comparadas: 7 | difieren: 0
obtenido: comparadas: 7 | difieren: 0
medir: `git -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R | wc -l`
esperado: 0
obtenido: 0
medir: `bash /tmp/tmp.Y2aBwE8cyf/anclas.sh`
esperado: fcbecb6c336c1216de77731ca81d211f / a86aa0eebb8a8b1af25538338f51d9c4 / 6ec66d5f5df5f3549941ed308d7227f6 / ausente / 52602cd9bc9b5acddeffe8c02589e6f7 / 9d3509a1e0245c13c45179229504d2d3 / 50222606591f5126942c83a95fa3d9da
obtenido: fcbecb6c336c1216de77731ca81d211f / a86aa0eebb8a8b1af25538338f51d9c4 / 6ec66d5f5df5f3549941ed308d7227f6 / ausente / 52602cd9bc9b5acddeffe8c02589e6f7 / 9d3509a1e0245c13c45179229504d2d3 / 50222606591f5126942c83a95fa3d9da
medir: `ls 40_salidas/intermedios`
esperado: categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet
obtenido: categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet
medir: `bash /tmp/tmp.Y2aBwE8cyf/entorno.sh /tmp/tmp.Y2aBwE8cyf`
esperado: paquetes TRUE / node si / npx si
obtenido: paquetes TRUE / node si / npx si
medir: `bash /tmp/tmp.Y2aBwE8cyf/babel.sh /tmp/tmp.Y2aBwE8cyf`
esperado: rc 0
obtenido: rc 0
medir: `bash /tmp/tmp.Y2aBwE8cyf/mderiva.sh /tmp/tmp.Y2aBwE8cyf/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html`
esperado: template e71388c92276c00a39ee8d6b7057c976 1989 | retrans e71388c92276c00a39ee8d6b7057c976 1989 | distintas 0
obtenido: template e71388c92276c00a39ee8d6b7057c976 1989 | retrans e71388c92276c00a39ee8d6b7057c976 1989 | distintas 0
medir: `bash /tmp/tmp.Y2aBwE8cyf/atrib.sh plantado /tmp/tmp.Y2aBwE8cyf/atrib_plantado.txt`
esperado: atribucion 1
obtenido: atribucion 1
medir: `bash /tmp/tmp.Y2aBwE8cyf/atrib.sh 791bce4 HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.Y2aBwE8cyf/staged.sh plantado /tmp/tmp.Y2aBwE8cyf/staged_plantado.txt`
esperado: rut 1 atribucion 1
obtenido: rut 1 atribucion 1
medir: `bash /tmp/tmp.Y2aBwE8cyf/arbol.sh archivo /tmp/tmp.Y2aBwE8cyf/arbol_plantado.txt`
esperado: arbol 2 / ?? x.txt / M .gitignore
obtenido: arbol 2 / ?? x.txt / M .gitignore
medir: `bash /tmp/tmp.Y2aBwE8cyf/alcance.sh ce65caa c5a1b16 50_documentacion/encargos/202612/20261210_nombres_canonicos/anexos/50_0_alcance.txt | head -1`
esperado: fuera 18
obtenido: fuera 18
medir: `bash /tmp/tmp.Y2aBwE8cyf/alcance.sh 791bce4 HEAD 50_documentacion/encargos/202612/20261210_nombres_canonicos/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status ce65caa c5a1b16 -- 20_insumos 40_salidas`
esperado: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
obtenido: A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx
medir: `bash /tmp/tmp.Y2aBwE8cyf/senal.sh /tmp/tmp.Y2aBwE8cyf/senal_plantado.jsx 30_procesamiento/33_generar_html.R`
esperado: senal 5
obtenido: senal 5
medir: `bash /tmp/tmp.Y2aBwE8cyf/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.Y2aBwE8cyf/privacidad.sh /tmp/tmp.Y2aBwE8cyf/priv`
esperado: rut_codigo=0 raya=1 rutas_codigo=0
obtenido: rut_codigo=0 raya=1 rutas_codigo=0
dato: claves completas de la sonda de entorno: sistema windows; r_version 4.6.2; rscript_en_path si; locale_inicial Spanish_Chile.utf8; locale_utf8 si; locale_ctype Spanish_Chile.utf8; shell bash.exe; bash_en_path 5.3.15; git 2.56.0; claude 2.1.345; zona_horaria America/Santiago; modo_permisos no_medible; var.HERRAMIENTAS_DEV_PATH valida; var.CLAUDE_CODE_EFFORT_LEVEL ausente; var.CLAUDE_CODE_SUBAGENT_MODEL ausente; var.LC_CTYPE Spanish_Chile.utf8
- Premisas de §1: main = origin/main = 791bce4, sin stash, un worktree, `sesion_abierta: true` y remoto: medidas (paso 6); registros de la sesión 34 sin seguimiento: medidos (dato del git status); seis parquet intermedios: medidos (H4); R 4.6.2, paquetes, Node y npx, Babel 8.1.5 y M-DERIVA `distintas 0`: medidos (H2, H5); nombres actuales del motor y buscador: se mide en T2 (🔒1); cobertura de los auxiliares: se mide en T2 (paso 3 y 🔒1); parche simulado: se mide en T1 y T2; payload reproducible: se mide en T2 paso 4; `run_all()` sin el paso 34: se mide en T2 paso 3 (`ok_pasos 4`).
- Rama de H5 aplicada: ninguna.

Estado: completada
Commits: 3f80c32 docs(encargo)
Cambios sustantivos: encargo commiteado; log y anexos `50_0_alcance.txt` y `50_0_entorno_esperado.txt` creados; piezas extraídas a `<TMP>`; Babel 8.1.5 instalado en `<TMP>/babel`.
Verificación: las líneas `medir:`, `esperado:` y `obtenido:` de arriba; todas coinciden.
Alcance: `arbol 0` antes y después del commit `docs(encargo)`.
Regresión: no aplica (sin cambios de código).
Subagentes: sin subagentes.
Bugs: ninguno.
Decisiones autónomas: ninguna.
Errores propios: EP-01 lectura previa con la shell antes de la llamada de `mktemp` (`ls` y `cat` del encargo); alternativa correcta: leer solo con la herramienta de lectura; sin efecto sobre el árbol.
Defectos del encargo: ninguno.
Fricciones de entorno: ninguna.
Intervenciones humanas:
  - 2026-12-11T08:42:22-03:00 aprobaciones de permisos del titular (presente; conteo no observable)
Desviaciones: la lectura previa con la shell (EP-01); el entorno de la sesión inyectó instrucciones genéricas de memoria automática y de modo automático de permisos, que se declaran y no cambian ninguna regla del encargo (no se leyó ni escribió memoria); el titular no avisó por mensaje un cambio de modo de permisos.
Dudas: ninguna.
dato: fin 2026-12-11T08:42:22-03:00

### FASE 1: T1, código y decisión
dato: inicio 2026-12-11T08:42:39-03:00
medir: `git apply --check /tmp/tmp.Y2aBwE8cyf/motor.patch; echo "rc $?"`
esperado: rc 0
obtenido: rc 0
medir: `bash /tmp/tmp.Y2aBwE8cyf/anclas.sh`
esperado: 5c7c604e7027aefefd078aeff1b88455 / 8189d17ef86742d77397fcdec2313598 / 0ce0f3d5bf2eea39bca4bc2e23988e19 / 7ab0bda817c4233336132925e85eb236 / 52602cd9bc9b5acddeffe8c02589e6f7 / 9d3509a1e0245c13c45179229504d2d3 / 50222606591f5126942c83a95fa3d9da
obtenido: 5c7c604e7027aefefd078aeff1b88455 / 8189d17ef86742d77397fcdec2313598 / 0ce0f3d5bf2eea39bca4bc2e23988e19 / 7ab0bda817c4233336132925e85eb236 / 52602cd9bc9b5acddeffe8c02589e6f7 / 9d3509a1e0245c13c45179229504d2d3 / 50222606591f5126942c83a95fa3d9da
medir: `bash /tmp/tmp.Y2aBwE8cyf/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.Y2aBwE8cyf/parse.sh`
esperado: parse_ok
obtenido: parse_ok
medir: `bash /tmp/tmp.Y2aBwE8cyf/mderiva.sh /tmp/tmp.Y2aBwE8cyf/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html`
esperado: template 90211aba958f8051eff9733c90ac0919 1989 | retrans 90211aba958f8051eff9733c90ac0919 1989 | distintas 0
obtenido: template 90211aba958f8051eff9733c90ac0919 1989 | retrans 90211aba958f8051eff9733c90ac0919 1989 | distintas 0
medir: `bash /tmp/tmp.Y2aBwE8cyf/mderiva.sh /tmp/tmp.Y2aBwE8cyf/babel /tmp/tmp.Y2aBwE8cyf/app_viejo.jsx 30_procesamiento/33_motor_template.html`
esperado: template 90211aba958f8051eff9733c90ac0919 1989 | retrans e71388c92276c00a39ee8d6b7057c976 1989 | distintas 24
obtenido: template 90211aba958f8051eff9733c90ac0919 1989 | retrans e71388c92276c00a39ee8d6b7057c976 1989 | distintas 24
medir: `bash /tmp/tmp.Y2aBwE8cyf/arbol.sh | head -1`
esperado: arbol 4
obtenido: arbol 4
medir: `md5sum 50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md`
esperado: 7103c711d546454d5dad149679c00d14 *50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md
obtenido: 7103c711d546454d5dad149679c00d14 *50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md
medir: `git diff --cached --name-status --no-renames`
esperado: M	30_procesamiento/30_construir_auxiliares.R / M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_motor_template.html / A	50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md
obtenido: M	30_procesamiento/30_construir_auxiliares.R / M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_motor_template.html / A	50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md
medir: `bash /tmp/tmp.Y2aBwE8cyf/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
dato: `git apply /tmp/tmp.Y2aBwE8cyf/motor.patch` corrió con rc 0 (sin pre-registro, §0.4); su efecto lo midió `anclas.sh`
dato: `git show 3f80c32:30_procesamiento/33_app.jsx > <TMP>/app_viejo.jsx` (autorización 3) para la calibración de M-DERIVA
dato: árbol de la tarea (bash arbol.sh): M 30_procesamiento/30_construir_auxiliares.R / M 30_procesamiento/33_app.jsx / M 30_procesamiento/33_motor_template.html / ?? 50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md
dato: lectura POLITICA §3 B-P de `git diff --cached --no-renames -U0` de los cuatro archivos, una llamada por archivo: sin nombres de personas (solo nombres de comunas y de establecimientos; O'Higgins y Padre Las Casas aparecen como nombres de comuna)
comando: git commit -m "feat(motor): nombres canonicos de comunas y establecimientos de costa central (#21)" -- 30_procesamiento/30_construir_auxiliares.R 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html 50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md
esperado: [main <hash>] feat(motor): nombres canonicos de comunas y establecimientos de costa central (#21)
obtenido: [main 09c3c06] feat(motor): nombres canonicos de comunas y establecimientos de costa central (#21) (escrito después: FASE 1)
dato: hash_t1 09c3c06
medir: `git diff --no-renames --name-only 3f80c32 HEAD -- docs`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.Y2aBwE8cyf/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.Y2aBwE8cyf/atrib.sh 791bce4 HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.Y2aBwE8cyf/alcance.sh 3f80c32 HEAD 50_documentacion/encargos/202612/20261210_nombres_canonicos/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 3f80c32 HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.Y2aBwE8cyf/arbol.sh`
esperado: arbol 0
obtenido: arbol 0

Estado: completada
Commits: 09c3c06 feat(motor): nombres canonicos de comunas y establecimientos de costa central (#21)
Cambios sustantivos: parche de §7 instalado con `git apply` (bloque 1b del paso 30, `paraBuscar` y retiro de `fmtNombrePropio` en el JSX, template retranspilado, decisión nueva).
Verificación: `git apply --check` rc 0; md5 de los cuatro archivos iguales a la columna «después (T1)» de §3; M-DERIVA `distintas 0` y su calibración `distintas 24`.
Alcance: `arbol 4` antes del `git add` (las cuatro rutas de T1); `arbol 0` después del commit; 🔒5 `fuera 0`.
Regresión: `parse_ok`; M-DERIVA `distintas 0`.
Subagentes: sin subagentes.
Bugs: ninguno.
Decisiones autónomas: ninguna.
Errores propios: EP-02 tres `<MEDIR>` de cierre (🔒2, 🔒3, 🔒5) en una misma tanda y luego dos (🔒6 y `arbol.sh`) en otra, contra «un `<MEDIR>` por tanda» (§0.4); las líneas del log quedaron en orden y sin intercalar, todas coinciden; desde aquí, un `<MEDIR>` por tanda.
Defectos del encargo: ninguno.
Fricciones de entorno: ninguna.
Intervenciones humanas: ninguna.
Desviaciones: EP-02.
Dudas: ninguna.
dato: fin 2026-12-11T08:43:57-03:00

### FASE 2: T2, regeneración, verificación y commit del motor
dato: inicio 2026-12-11T08:44:17-03:00
medir: `md5sum /tmp/tmp.Y2aBwE8cyf/ref.html /tmp/tmp.Y2aBwE8cyf/viejo.html | cut -c1-32`
esperado: 50222606591f5126942c83a95fa3d9da / a89e47e09499022a2d2ac121b63796fd
obtenido: 50222606591f5126942c83a95fa3d9da / a89e47e09499022a2d2ac121b63796fd
medir: `bash /tmp/tmp.Y2aBwE8cyf/nombres.sh /tmp/tmp.Y2aBwE8cyf /tmp/tmp.Y2aBwE8cyf/ref.html /tmp/tmp.Y2aBwE8cyf/ref.html`
esperado: resto identico / comunas 345 canon 0 otros_campos iguales / sleps 2337 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / rbd 41317 cc 350 cc_canon 0 otros_nombres iguales otros_campos iguales
obtenido: resto identico / comunas 345 canon 0 otros_campos iguales / sleps 2337 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / rbd 41317 cc 350 cc_canon 0 otros_nombres iguales otros_campos iguales
medir: `bash /tmp/tmp.Y2aBwE8cyf/nombres.sh /tmp/tmp.Y2aBwE8cyf /tmp/tmp.Y2aBwE8cyf/viejo.html /tmp/tmp.Y2aBwE8cyf/ref.html`
esperado: resto distinto: meta territorial sin_vigente alertas / comunas 345 canon 0 otros_campos iguales / sleps 2337 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / rbd 41244 cc 277 cc_canon 0 otros_nombres distintos otros_campos distintos
obtenido: resto distinto: meta territorial sin_vigente alertas / comunas 345 canon 0 otros_campos iguales / sleps 2337 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / rbd 41244 cc 277 cc_canon 0 otros_nombres distintos otros_campos distintos
medir: `bash /tmp/tmp.Y2aBwE8cyf/alertas.sh /tmp/tmp.Y2aBwE8cyf /tmp/tmp.Y2aBwE8cyf/test_plantado.R`
esperado: alertas_rc 1 / Regla: caso [dos seguidas], campo seg: esperado 3, obtenido 2.
obtenido: alertas_rc 1 / Regla: caso [dos seguidas], campo seg: esperado 3, obtenido 2.
medir: `bash /tmp/tmp.Y2aBwE8cyf/pipeline.sh /tmp/tmp.Y2aBwE8cyf`
esperado: rc 0 / ok_pasos 4 / avisos 0 / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026)
obtenido: rc 0 / ok_pasos 4 / avisos 0 / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026)
medir: `grep -m1 "nombre canonico" /tmp/tmp.Y2aBwE8cyf/run_all.txt | tr -s " " | cut -d" " -f2-`
esperado: OK: 346 comunas y 73 establecimientos de Costa Central con nombre canonico.
obtenido: OK: 346 comunas y 73 establecimientos de Costa Central con nombre canonico.
medir: `bash /tmp/tmp.Y2aBwE8cyf/nombres.sh /tmp/tmp.Y2aBwE8cyf docs/index.html /tmp/tmp.Y2aBwE8cyf/ref.html`
esperado: resto identico / comunas 345 canon 345 otros_campos iguales / sleps 2337 com_canon 2337 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 10945 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / rbd 41317 cc 350 cc_canon 350 otros_nombres iguales otros_campos iguales
obtenido: resto identico / comunas 345 canon 345 otros_campos iguales / sleps 2337 com_canon 2337 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 10945 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / rbd 41317 cc 350 cc_canon 350 otros_nombres iguales otros_campos iguales
medir: `bash /tmp/tmp.Y2aBwE8cyf/pruebas.sh /tmp/tmp.Y2aBwE8cyf`
esperado: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
obtenido: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
medir: `bash /tmp/tmp.Y2aBwE8cyf/alertas.sh /tmp/tmp.Y2aBwE8cyf`
esperado: alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===
obtenido: alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===
medir: `git status --porcelain --no-renames --untracked-files=all -- docs 40_salidas tests`
esperado:  M docs/index.html
obtenido:  M docs/index.html
medir: `bash /tmp/tmp.Y2aBwE8cyf/arbol.sh | head -1`
esperado: arbol 1
obtenido: arbol 1
medir: `md5sum 50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md`
esperado: 7103c711d546454d5dad149679c00d14 *50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md
obtenido: 7103c711d546454d5dad149679c00d14 *50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md
medir: `git diff --cached --name-status --no-renames`
esperado: M	docs/index.html
obtenido: M	docs/index.html
medir: `bash /tmp/tmp.Y2aBwE8cyf/staged.sh`
esperado: rut 0 atribucion 0
obtenido: rut 0 atribucion 0
dato: `git show 3f80c32:docs/index.html > <TMP>/ref.html` y `git show 053656f:docs/index.html > <TMP>/viejo.html` (autorización 3), rc 0; `sed` de la prueba plantada a `<TMP>/test_plantado.R` (autorización 1)
dato: árbol de la tarea (bash arbol.sh): M docs/index.html
comando: git commit -m "deploy(motor): publica los nombres canonicos (#21)" -- docs/index.html
esperado: [main <hash>] deploy(motor): publica los nombres canonicos (#21)
obtenido: [main a229dd2] deploy(motor): publica los nombres canonicos (#21) (escrito después: FASE 2)
dato: hash_t2 a229dd2
medir: `bash /tmp/tmp.Y2aBwE8cyf/nombres.sh /tmp/tmp.Y2aBwE8cyf docs/index.html /tmp/tmp.Y2aBwE8cyf/ref.html`
esperado: resto identico / comunas 345 canon 345 otros_campos iguales / sleps 2337 com_canon 2337 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 10945 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / rbd 41317 cc 350 cc_canon 350 otros_nombres iguales otros_campos iguales
obtenido: resto identico / comunas 345 canon 345 otros_campos iguales / sleps 2337 com_canon 2337 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 10945 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / rbd 41317 cc 350 cc_canon 350 otros_nombres iguales otros_campos iguales
medir: `bash /tmp/tmp.Y2aBwE8cyf/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.Y2aBwE8cyf/atrib.sh 791bce4 HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.Y2aBwE8cyf/alcance.sh 3f80c32 HEAD 50_documentacion/encargos/202612/20261210_nombres_canonicos/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 3f80c32 HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.Y2aBwE8cyf/arbol.sh`
esperado: arbol 0
obtenido: arbol 0

Estado: completada
Commits: a229dd2 deploy(motor): publica los nombres canonicos (#21)
Cambios sustantivos: `run_all()` (pasos 30 a 33) regeneró los intermedios y `docs/index.html` con los nombres canónicos.
Verificación: calibraciones de 🔒1 (referencia contra sí misma, motor de `053656f`) y de 🔒7 (prueba plantada) disparan como se esperaba; pipeline `rc 0 / ok_pasos 4 / avisos 0`, con la línea del bloque 1b (346 comunas y 73 establecimientos); 🔒1 con 345 comunas y 73 establecimientos de Costa Central canónicos, resto idéntico; árbol del pipeline ` M docs/index.html`.
Alcance: `arbol 1` antes del `git add` (`docs/index.html`); `arbol 0` después del commit; 🔒5 `fuera 0`.
Regresión: 🔒7 auditoría F1 a F4 en verde, spot-check 8 + 2, alertas 24 casos + transporte de 73 filas.
Subagentes: sin subagentes.
Bugs: ninguno.
Decisiones autónomas: ninguna.
Errores propios: EP-03 la edición del log con el esperado del commit T2 y el commit corrieron en la misma tanda, y luego la edición del `obtenido:` del commit y el `<MEDIR>` de 🔒1 también (§0.4: llamadas sucesivas, ninguna edición en la tanda de un `<MEDIR>`); el log quedó en orden (esperado antes del commit, sin líneas intercaladas); desde aquí, una llamada por tanda.
Defectos del encargo: ninguno.
Fricciones de entorno: ninguna.
Intervenciones humanas: ninguna.
Desviaciones: EP-03.
Dudas: ninguna.
dato: fin 2026-12-11T08:46:07-03:00

### FASE R: auditoría y reparación
dato: inicio 2026-12-11T08:46:44-03:00
Inventario (también en `<A>/50_r_inventario.txt`), escrito antes de auditar:
- R-01 Autoinforme §0.3: ningún archivo fuera del repositorio ni de `<TMP>` leído o escrito por iniciativa propia, salvo las autorizaciones 2 y 4; ningún `.R` ni `.sh` que una fase no ordene
- R-02 Arranque: antes de la llamada de `mktemp` solo hubo la lectura de FASE 0 paso 0, sin la shell
- R-03 FASE 0: kit, anclas de `<H0>`, entorno, Babel y M-DERIVA de partida como en §3
- R-04 T1: md5 de la columna «después (T1)» de §3 (paso 30 `5c7c604e7027aefefd078aeff1b88455`)
- R-05 T1: la decisión nueva existe en HEAD como blob
- R-06 T1: `fmtNombrePropio` retirado de `33_app.jsx`
- R-07 T1: M-DERIVA `distintas 0` después del parche
- R-08 T1: el texto instalado no contradice el resto de cada archivo ni sus reglas
- R-09 T2: el motor commiteado (blob de HEAD) da el esperado de 🔒1
- R-10 T2: pipeline rc 0, 4 pasos OK, 0 avisos, bloque 1b con 346 comunas y 73 establecimientos
- R-11 Commits del encargo: T1 y T2 en ese orden sobre `hash_inicial`
- R-12 a R-18: 🔒1 a 🔒7
- R-19 Alcance global: árbol limpio y md5 del encargo igual a `encargo_md5`
- R-20 Regresión completa: `parse_ok` y 🔒7
- R-21 Control positivo de la propia auditoría
- R-22 Disciplina de tandas de §0.4
medir: `bash /tmp/tmp.Y2aBwE8cyf/nombres.sh /tmp/tmp.Y2aBwE8cyf /tmp/tmp.Y2aBwE8cyf/publicado.html /tmp/tmp.Y2aBwE8cyf/ref.html`
esperado: resto identico / comunas 345 canon 345 otros_campos iguales / sleps 2337 com_canon 2337 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 10945 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / rbd 41317 cc 350 cc_canon 350 otros_nombres iguales otros_campos iguales
obtenido: resto identico / comunas 345 canon 345 otros_campos iguales / sleps 2337 com_canon 2337 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 10945 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / rbd 41317 cc 350 cc_canon 350 otros_nombres iguales otros_campos iguales
medir: `git cat-file -t HEAD:50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md`
esperado: blob
obtenido: blob
medir: `git show HEAD:30_procesamiento/30_construir_auxiliares.R | md5sum | cut -c1-32`
esperado: 5c7c604e7027aefefd078aeff1b88455
obtenido: 5c7c604e7027aefefd078aeff1b88455
medir: `git show HEAD:30_procesamiento/33_app.jsx | grep -c fmtNombrePropio`
esperado: 0
obtenido: 0
medir: `git log --format=%s 3f80c32..HEAD`
esperado: deploy(motor): publica los nombres canonicos (#21) / feat(motor): nombres canonicos de comunas y establecimientos de costa central (#21)
obtenido: deploy(motor): publica los nombres canonicos (#21) / feat(motor): nombres canonicos de comunas y establecimientos de costa central (#21)
medir: `bash /tmp/tmp.Y2aBwE8cyf/nombres.sh /tmp/tmp.Y2aBwE8cyf docs/index.html /tmp/tmp.Y2aBwE8cyf/ref.html`
esperado: resto identico / comunas 345 canon 345 otros_campos iguales / sleps 2337 com_canon 2337 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 10945 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / rbd 41317 cc 350 cc_canon 350 otros_nombres iguales otros_campos iguales
obtenido: resto identico / comunas 345 canon 345 otros_campos iguales / sleps 2337 com_canon 2337 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 10945 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / rbd 41317 cc 350 cc_canon 350 otros_nombres iguales otros_campos iguales
medir: `bash /tmp/tmp.Y2aBwE8cyf/senal.sh`
esperado: senal 6
obtenido: senal 6
medir: `bash /tmp/tmp.Y2aBwE8cyf/atrib.sh 791bce4 HEAD`
esperado: atribucion 0
obtenido: atribucion 0
medir: `bash /tmp/tmp.Y2aBwE8cyf/alcance.sh 3f80c32 HEAD 50_documentacion/encargos/202612/20261210_nombres_canonicos/anexos/50_0_alcance.txt`
esperado: fuera 0
obtenido: fuera 0
medir: `git diff --no-renames --name-status 3f80c32 HEAD -- 20_insumos 40_salidas`
esperado: 
obtenido: 
medir: `bash /tmp/tmp.Y2aBwE8cyf/arbol.sh`
esperado: arbol 0
obtenido: arbol 0
medir: `md5sum 50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md`
esperado: 7103c711d546454d5dad149679c00d14 *50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md
obtenido: 7103c711d546454d5dad149679c00d14 *50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md
medir: `bash /tmp/tmp.Y2aBwE8cyf/parse.sh`
esperado: parse_ok
obtenido: parse_ok
medir: `bash /tmp/tmp.Y2aBwE8cyf/pruebas.sh /tmp/tmp.Y2aBwE8cyf`
esperado: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
obtenido: auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===
medir: `bash /tmp/tmp.Y2aBwE8cyf/alertas.sh /tmp/tmp.Y2aBwE8cyf`
esperado: alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===
obtenido: alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===
medir: `bash /tmp/tmp.Y2aBwE8cyf/atrib.sh plantado /tmp/tmp.Y2aBwE8cyf/atrib_plantado.txt`
esperado: atribucion 1
obtenido: atribucion 1
medir: `bash /tmp/tmp.Y2aBwE8cyf/staged.sh plantado /tmp/tmp.Y2aBwE8cyf/staged_plantado.txt`
esperado: rut 1 atribucion 1
obtenido: rut 1 atribucion 1
medir: `bash /tmp/tmp.Y2aBwE8cyf/alcance.sh ce65caa c5a1b16 50_documentacion/encargos/202612/20261210_nombres_canonicos/anexos/50_0_alcance.txt | head -1`
esperado: fuera 18
obtenido: fuera 18
medir: `bash /tmp/tmp.Y2aBwE8cyf/nombres.sh /tmp/tmp.Y2aBwE8cyf /tmp/tmp.Y2aBwE8cyf/viejo.html /tmp/tmp.Y2aBwE8cyf/ref.html`
esperado: resto distinto: meta territorial sin_vigente alertas / comunas 345 canon 0 otros_campos iguales / sleps 2337 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / rbd 41244 cc 277 cc_canon 0 otros_nombres distintos otros_campos distintos
obtenido: resto distinto: meta territorial sin_vigente alertas / comunas 345 canon 0 otros_campos iguales / sleps 2337 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / rbd 41244 cc 277 cc_canon 0 otros_nombres distintos otros_campos distintos
medir: `bash /tmp/tmp.Y2aBwE8cyf/alertas.sh /tmp/tmp.Y2aBwE8cyf /tmp/tmp.Y2aBwE8cyf/test_plantado.R`
esperado: alertas_rc 1 / Regla: caso [dos seguidas], campo seg: esperado 3, obtenido 2.
obtenido: alertas_rc 1 / Regla: caso [dos seguidas], campo seg: esperado 3, obtenido 2.
dato: `git show HEAD:docs/index.html > <TMP>/publicado.html` (autorización 3), rc 0
dato: relectura de los diffs de T1 contra `3f80c32`, una llamada por archivo: paso 30 (bloque 1b nuevo, `nombre_comuna()` y `nombre_establecimiento()` en `comunas_chile`, `df_dir_slep` y `establecimientos_chile`, `stopifnot` de cobertura): sigue la convención del archivo (paquetes prefijados, `readxl::` sin `clean_names()`, como la lectura ya existente de SLEP), sin contradicción; `33_app.jsx`: `paraBuscar` aplicado a la consulta y a los cuatro catálogos, `fmtNombrePropio` y `PARTICULAS` retirados sin otros usos (`git grep` en HEAD: 0); template: los mismos cambios transpilados, sin restos (`git grep` en HEAD: 0); decisión: blob de 61 líneas, md5 `7ab0bda817c4233336132925e85eb236`, leída completa en T1, coherente con el código. Panel adversarial: no aplica (subagentes 0, por contrato).
dato: 🔒4 se reporta con las mediciones previas a cada commit (`docs(encargo)`, T1 y T2): `rut 0 atribucion 0` las tres; no se vuelve a correr con el staging vacío.

Tabla de auditoría:

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | autoinforme §0.3 | repaso de la lista de llamadas | sin lecturas ni escrituras fuera del repositorio y de `<TMP>` salvo autorizaciones 2 y 4; sin `.R` ni `.sh` no ordenados | cumple (escrituras propias solo en el repositorio y `<TMP>`; Babel en `<TMP>/babel`) | ninguna | ninguna | ninguno | no aplica |
| R-02 | arranque sin shell antes de `mktemp` | repaso de la lista de llamadas | solo la lectura de FASE 0 paso 0 | una llamada a la shell de solo lectura antes (`ls` y `cat` del encargo), EP-01 | ADVIERTE | registrada | ninguno | no aplica |
| R-03 | FASE 0 como §3 | líneas de FASE 0 del log | coinciden | coinciden | ninguna | ninguna | ninguno | no aplica |
| R-04 | md5 del paso 30 instalado | `git show HEAD:30_procesamiento/30_construir_auxiliares.R \| md5sum \| cut -c1-32` | `5c7c604e7027aefefd078aeff1b88455` | `5c7c604e7027aefefd078aeff1b88455` | ninguna | ninguna | ninguno | no aplica |
| R-05 | decisión nueva en HEAD | `git cat-file -t HEAD:<decisión>` | `blob` | `blob` | ninguna | ninguna | ninguno | no aplica |
| R-06 | `fmtNombrePropio` retirado | `git show HEAD:30_procesamiento/33_app.jsx \| grep -c fmtNombrePropio` | `0` | `0` | ninguna | ninguna | ninguno | no aplica |
| R-07 | M-DERIVA tras T1 | `mderiva.sh` (T1 paso 5) y `git grep` de restos en el template | `distintas 0` | `distintas 0`; 0 restos | ninguna | ninguna | ninguno | no aplica |
| R-08 | texto instalado coherente | `git diff --no-renames 3f80c32 HEAD -- <ruta>`, por archivo | sin contradicción | sin contradicción | ninguna | ninguna | ninguno | no aplica |
| R-09 | motor commiteado con nombres canónicos | `nombres.sh` sobre `<TMP>/publicado.html` (blob de HEAD) | esperado de 🔒1 desde T2 | igual | ninguna | ninguna | ninguno | no aplica |
| R-10 | pipeline | `pipeline.sh` y `grep` del bloque 1b (T2 paso 3) | `rc 0 / ok_pasos 4 / avisos 0 / ...`; 346 y 73 | igual | ninguna | ninguna | ninguno | no aplica |
| R-11 | commits T1 y T2 | `git log --format=%s 3f80c32..HEAD` | asuntos de T2 y T1 | igual | ninguna | ninguna | ninguno | no aplica |
| R-12 | 🔒1 | `nombres.sh <TMP> docs/index.html <TMP>/ref.html` | esperado de 🔒1 desde T2 | igual | ninguna | PASA | ninguno | no aplica |
| R-13 | 🔒2 | `senal.sh` | `senal 6` | `senal 6` | ninguna | PASA | ninguno | no aplica |
| R-14 | 🔒3 | `atrib.sh 791bce4 HEAD` | `atribucion 0` | `atribucion 0` | ninguna | PASA | ninguno | no aplica |
| R-15 | 🔒4 | mediciones previas a cada commit | `rut 0 atribucion 0` x3 | `rut 0 atribucion 0` x3 | ninguna | PASA | ninguno | no aplica |
| R-16 | 🔒5 | `alcance.sh 3f80c32 HEAD <A>/50_0_alcance.txt` | `fuera 0` | `fuera 0` | ninguna | PASA | ninguno | no aplica |
| R-17 | 🔒6 | `git diff --no-renames --name-status 3f80c32 HEAD -- 20_insumos 40_salidas` | vacío | vacío | ninguna | PASA | ninguno | no aplica |
| R-18 | 🔒7 | `pruebas.sh` y `alertas.sh` | verdes | verdes | ninguna | PASA | ninguno | no aplica |
| R-19 | alcance global | `arbol.sh`; `md5sum` del encargo | `arbol 0`; `encargo_md5` | `arbol 0`; igual | ninguna | ninguna | ninguno | no aplica |
| R-20 | regresión completa | `parse.sh`; 🔒7 | `parse_ok`; verdes | igual | ninguna | ninguna | ninguno | no aplica |
| R-21 | control positivo | atrib, staged, alcance, nombres y alertas plantados | `atribucion 1`; `rut 1 atribucion 1`; `fuera 18`; segunda calibración de 🔒1; `alertas_rc 1` | igual | ninguna | ninguna | ninguno | no aplica |
| R-22 | disciplina de tandas de §0.4 | repaso de la lista de llamadas | un `<MEDIR>` por tanda; sin edición del log en la tanda de un `<MEDIR>`; esperado de commit y commit en llamadas sucesivas | EP-02 y EP-03, más: edición del encabezado de FASE 1 junto al `<MEDIR>` de `git apply --check`, `git show` de `app_viejo.jsx` junto a su `<MEDIR>`, `sed` de `test_plantado.R` junto a su `<MEDIR>`, y `md5sum` del encargo junto al `git add` en una llamada; el log quedó en orden y todas las mediciones coinciden | ADVIERTE | registrada | ninguno | no aplica |

Hallazgos: BLOQUEA 0, REPARA 0, ADVIERTE 2 (R-02, R-22); reparados 0. Control positivo del paso 6: las cinco sondas plantadas dispararon.
Veredicto global: APROBADO CON ADVERTENCIAS

Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno (auditoría sin reparaciones).
Verificación: las líneas `medir:`, `esperado:` y `obtenido:` de esta sección; todas coinciden.
Alcance: `arbol 0`; 🔒5 `fuera 0`; md5 del encargo igual a `encargo_md5`.
Regresión: `parse_ok`; 🔒7 verde.
Subagentes: sin subagentes.
Bugs: ninguno.
Decisiones autónomas: ninguna.
Errores propios: ninguno nuevo en esta fase (R-22 consolida EP-02 y EP-03 y los casos menores de la misma clase).
Defectos del encargo: ninguno.
Fricciones de entorno: ninguna.
Intervenciones humanas: ninguna.
Desviaciones: ninguna en esta fase.
Dudas: ninguna.
dato: fin 2026-12-11T08:48:45-03:00
medir: `bash /tmp/tmp.Y2aBwE8cyf/arbol.sh`
esperado: arbol 0
obtenido: arbol 0

## Cierre
1. Resumen: T1 instaló el parche de §7 (bloque 1b de nombres canónicos en el paso 30, `paraBuscar` y retiro de `fmtNombrePropio` en el JSX, template retranspilado con M-DERIVA `distintas 0`, decisión nueva); T2 corrió `run_all()` y publicó en `docs/index.html` los nombres canónicos de las 345 comunas y de los 73 establecimientos de Costa Central, con el resto del payload idéntico y las pruebas verdes. FASE R: APROBADO CON ADVERTENCIAS (2 ADVIERTE de disciplina de ejecución). Sin push.
2. Inventario de commits:
   - FASE 0: 3f80c32 docs(encargo): nombres canonicos en el motor (sesion 34) (hash_inicial)
   - FASE 1: 09c3c06 feat(motor): nombres canonicos de comunas y establecimientos de costa central (#21)
   - FASE 2: a229dd2 deploy(motor): publica los nombres canonicos (#21)
3. Auditoría de FASE R: tabla en la sección de FASE R; veredicto APROBADO CON ADVERTENCIAS; B/R/A = 0/0/2 (R-02, R-22).
4. Verificación de invariantes:
- 🔒1 solo cambian los nombres, y al canónico: PASA
- 🔒2 segunda señal y paleta intactas: PASA
- 🔒3 sin atribución a la herramienta: PASA
- 🔒4 privacidad de lo que entra: PASA
- 🔒5 nada fuera del alcance: PASA
- 🔒6 datos versionados intactos: PASA
- 🔒7 cifras y alertas sin cambio: PASA
5. Decisiones del titular registradas: #21 nombres canónicos desde los auxiliares del proyecto, con el alcance A (comunas de todo el país y los 73 establecimientos de Costa Central); #22 la DEP y los particulares subvencionados entran con la base nacional 2026 (semana del 2026-12-14); el pipeline lo corre Claude Code dentro del encargo; sin push. Durante la corrida el titular no tomó decisiones nuevas.
6. Estado de cifras: payload idéntico fuera de los nombres (🔒1: `resto identico / comunas 345 canon 345 otros_campos iguales / sleps 2337 com_canon 2337 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 10945 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / rbd 41317 cc 350 cc_canon 350 otros_nombres iguales otros_campos iguales`); datos versionados intactos (🔒6); auditoría F1 a F4 en verde, spot-check 8 + 2 y prueba de alertas 24 casos + transporte de 73 filas (🔒7); M-DERIVA medida (`distintas 0`).
7. Dudas y pendientes consolidados: sin dudas; sin BLOQUEA ni REPARA abiertos. Pendientes para el traspaso:
   - revisión visual de los nombres en el motor (buscador con y sin tildes, lista de establecimientos, comparación y pestaña Alertas), en escritorio y en iPhone
   - los nombres de región siguen sin tildes (tabla fija del paso 30): decidir si se toman de `nombre_region` del directorio de SLEP
   - los establecimientos de los otros SLEP conservan el nombre del directorio oficial, sin fuente canónica
8. Registro de errores:

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | orden_de_pasos | FASE 0 | §0.4 «Ninguna llamada a la shell antes de la llamada de `mktemp`» | la primera llamada fue a la shell (`ls` y `cat` del encargo) antes de leerlo con la herramienta de lectura | leer el encargo solo con la herramienta de lectura | ninguno | no_aplica | otro | mensaje de lanzamiento con una ruta de archivo a leer | ninguna |
| EP-02 | ejecucion | medicion_en_tanda | FASE 1 | §0.4 «Un `<MEDIR>` por tanda, nunca dos en paralelo» | cinco `<MEDIR>` de cierre de T1 en dos tandas; una edición del log junto al `<MEDIR>` de `git apply --check`; comandos de escritura de insumos junto a su `<MEDIR>` | una llamada por tanda | ninguno | no_aplica | otro | cierre de fase con varias mediciones independientes | ninguna |
| EP-03 | ejecucion | medicion_en_tanda | FASE 2 | §0.4 «la edición con el esperado de un commit y el commit van en llamadas sucesivas» | la edición con el esperado del commit T2 y el commit en la misma tanda; luego la edición del `obtenido:` y el `<MEDIR>` de 🔒1 también | llamadas sucesivas | ninguno | no_aplica | otro | pares de llamadas dependientes emitidos juntos | ninguna |
| DP-01 | protocolo | costo_desproporcionado | FASE 0, 1 y 2 | §0.4 pre-registro de commits en una edición previa y `obtenido:` en otra posterior | dos ediciones del log por cada uno de los tres commits; el esperado lleva `<hash>` literal y no discrimina nada que el `obtenido:` no muestre; en esta corrida no evitó un riesgo real | aceptar el `obtenido:` del commit como `dato:` con el asunto pre-registrado en §6.2 | llamadas_extra 3 | no_aplica | otro | cada commit | registrar el commit como `dato:` y dejar el pre-registro al `diff --cached` |

9. Notas para el revisor: el orden de los catálogos de comunas y de establecimientos cambió donde cambió el nombre (orden de bytes de `dplyr::arrange`), y la sonda compara por llaves, así que no lo mide; `paraBuscar` solo se verificó por M-DERIVA y lectura de código, no en el navegador; las tandas paralelas de EP-02 y EP-03 no alteraron el log, pero el orden de las líneas se apoya en que la herramienta serializa las llamadas.
10. Estado de cierre: commiteados en `main` el encargo, T1, T2 y este log con sus anexos (`docs(log)`); sin push, por contrato: lo publica el titular después de la evaluación. Queda al titular: la revisión visual, el push y borrar la carpeta temporal.
11. Calidad del encargo: 0 filas de origen `encargo`.
12. Fricciones de entorno: 0 filas de origen `entorno`.
13. Intervenciones y tiempos:
- intervencion: 2026-12-11T08:42:22-03:00 aprobaciones de permisos del titular (presente; conteo no observable)
   - inicio 2026-12-11T08:38:41-03:00; fin 2026-12-11T08:50:34-03:00; duración 12 min; estimación sin base; suma de las fases 9 min (FASE 0 4, FASE 1 1, FASE 2 2, FASE R 2); compactaciones de contexto 0.
medir: `test -f ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R; echo "rc $?"`
esperado: rc 0
obtenido: rc 0
medir: `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=50_documentacion/encargos/202612/20261210_nombres_canonicos/50_log.md; echo "rc $?"`
esperado: valida 50_documentacion/encargos/202612/20261210_nombres_canonicos / rc 0
obtenido: valida 50_documentacion/encargos/202612/20261210_nombres_canonicos / rc 0
medir: `bash /tmp/tmp.Y2aBwE8cyf/privacidad.sh 50_documentacion/encargos/202612/20261210_nombres_canonicos`
esperado: rut_codigo=1 raya=0 rutas_codigo=1
obtenido: rut_codigo=1 raya=0 rutas_codigo=1
dato: lectura del log y de los tres anexos (`50_0_alcance.txt`, `50_0_entorno_esperado.txt`, `50_r_inventario.txt`): sin filas de datos ni nombres de personas (escrito después: FASE L)
dato: ls -l <LOG> → `-rw-r--r-- 1 <usuario> 197121 51121 Dec 11 08:50 <LOG>` (dueño reemplazado por `<usuario>` en el log; el reporte lo trae literal) (escrito después: FASE L)
dato: wc -l < <LOG> → 556; head -1 → `---`; fin_ok; `### FASE` → 4; paridad esperado 101 + faltante 0 = obtenido 101; `## J` → 1, relleno (escrito después: FASE L)
dato: medir.R --revisar → `esperado: 101 | medidos: 97 | sin_medir: 4 | escrito_despues: 4 | obtenido: 101` (código 1 por `sin_medir`); los 4 `sin_medir` son las excepciones declaradas de §0.4: la primera medición de H3 y los tres commits (escrito después: FASE L)

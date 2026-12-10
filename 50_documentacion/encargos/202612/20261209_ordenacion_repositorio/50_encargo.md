# Encargo: ordenación del repositorio, bloques 0 a 6 y cierre (sesión 33)

> Patrón: `encargos_autonomos/encargo_autonomo_claude_code_v1.md` (v1.16) del
> kit `herramientas_dev`, con el núcleo de `prompts/prompt_ordenacion_repositorio_v4.md`
> (SETTINGS §4.7, v53). Este encargo transcribe lo que Claude Code necesita del
> patrón (arranque, ficha, bloque J, FASE R, FASE L y reporte): no hace falta
> abrirlo. Léelo completo con la herramienta de lectura, en tramos de 200 líneas
> con `offset` y `limit`, hasta el anexo de auditoría, antes de la llamada de
> `mktemp` (§8.0 paso 1). Redactado por el asistente de análisis en la sesión 33
> (2026-12-09), sobre `main` en `2898ef6`, igual a `origin/main`.
> Destino: `50_documentacion/encargos/202612/20261209_ordenacion_repositorio/50_encargo.md`.

```text
EXPEDIENTE: 50_documentacion/encargos/202612/20261209_ordenacion_repositorio; ORIGEN: ninguno
EJECUCIÓN: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0
ESTIMACIÓN: sin base (n < 5)
AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 6: C2, C5, C6, C8); anexo al final
```

---

## 0. Encabezado de contrato

- **Meta:** ordenar `slep_categoria_desempeno` según SETTINGS §4.7 (v53) con las decisiones del titular de la sesión 33: el censo de estructura termina con `estructurales: 0` y `menores: 0`, el inventario de versionado termina sin desvíos propios, la I10 del verificador de cierre da `PASA`, y el marcador `50_documentacion/activa/50_ordenacion_repositorio.md` registra el bloque 6. Tres commits de trabajo (bloque 5, bloque 6 y cierre), sin push: lo publica el cierre de la sesión (fuente: SETTINGS §4.7, el prompt v4 y las decisiones D-S33-1 a D-S33-7 de §2, leídos en la sesión redactora).
- **Modo y disciplina:** modo autónomo, todo en este turno. Subagentes: **no se admiten** (`Subagentes: 0` en cada tarea; tampoco los que la herramienta lance por su cuenta para revisar su trabajo). Si la sesión quedó en `ultracode`, el encargo manda: 0 subagentes, y el encabezado del log lo declara.
- **Abreviaturas.** `<EXP>` es `50_documentacion/encargos/202612/20261209_ordenacion_repositorio`; `<A>` es `<EXP>/anexos`; `<LOG>` es `<EXP>/50_log.md`; `<KIT>` es `../herramientas_dev`, el kit, hermano del repositorio en la estación; `<TMP>` es la carpeta que crea `mktemp -d -p /tmp` en FASE 0 paso 1, en su forma de Git Bash (`/tmp/tmp.<sufijo>`), que es la que va en los comandos; `<TMPW>` es la misma carpeta en la forma que imprime `cygpath -m`, la que usan las herramientas de lectura, escritura y edición; `<H0>` es `2898ef6`, el `HEAD` de partida. `<TMPW>` lleva la carpeta personal del titular: **nunca** se escribe en el log ni en `<A>`.
- **MEDIR.** Toda medición con valor esperado, desde que existe el log (FASE 0 paso 4), corre con
  `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --log=<LOG> --esperado='<esperado>' --comando='<comando>'`,
  que escribe `medir:`, `esperado:` y `obtenido:` en ese orden, corre el comando con el bash de Git para Windows desde la raíz y devuelve su código (forma `<MEDIR>`). Las corridas largas (inventario, escáner) agregan `--timeout=560`, y la herramienta de shell se llama con un plazo de 600000 ms. Ningún `--comando` de este encargo lleva comillas dobles internas con `|` o `^`.
- **Un esperado literal por medición, de 20 líneas o menos.** `medir.R` manda a un anexo toda salida de más de 20 líneas y entonces su `obtenido:` no puede coincidir: ninguna medición de este encargo con esperado literal pasa de 20 líneas.
- **Esperado literal, sin alternativas.** Cada `esperado:` es una sola salida literal. Donde el encargo prevé otra salida legítima, la nombra junto a la medición como **rama**: el ejecutor no reescribe el esperado; deja el `obtenido:` como salió, anota en un `dato:` qué rama aplica y sigue la regla de la rama.

### 0.1 Contrato de entorno

1. **ENTORNO:** Claude Code en la estación Windows del titular (`estacion_windows`), con la herramienta de shell en el bash de Git para Windows, lanzado con el directorio de trabajo en la raíz del repositorio `slep_categoria_desempeno` (se comprueba en FASE 0 paso 1) y con `claude --model claude-opus-5-5 --effort high --permission-mode default` (§12). R es 4.6 con la **biblioteca global** del usuario: la biblioteca de renv del proyecto no está restaurada en esta estación, por eso todo `Rscript` de este encargo lleva `--no-init-file` (el `.Rprofile` del repositorio activa renv). **Presencia del titular:** presente de punta a punta; aprueba cada diálogo de permisos; por eso no hay FASE −1. **Red:** solo la instalación de `fs` de la autorización 5, si falta. Sin `git fetch` y sin push. Todo bloque de más de una línea va en un `.sh` de §7; `bash -c '...'` queda para un comando de una línea; nunca un heredoc. **Archivos que escribe la herramienta de escritura en Windows:** pueden salir con CRLF; por eso todo archivo que se instala en el repositorio se extrae de este encargo con `extraer.sh` (sale con LF) y se verifica por md5.
2. **INSUMOS:** este archivo; el repositorio en `<H0>`; las piezas de §7, extraídas de este encargo en FASE 0 paso 5; del kit, `encargos_autonomos/medir.R`, `encargos_autonomos/sonda_entorno.R`, `encargos_autonomos/98_indexar_encargos.R`, `plantillas/95_censar_estructura.R`, `plantillas/95_inventariar_versionado.R` y `plantillas/95_verificar_cierre.R`, con sus blobs fijados en H3 (§3), y, solo para leerlos, `gobernanza/POLITICA_PROYECTO.md`, `gobernanza/SETTINGS_Y_PROMPTS_OPERACIONALES.md` (T1 paso 2), `plantillas/gitignore_cartera.txt` (T3 paso 1); `plantillas/10_locale.R` lo ejecutan `medir.R` y `sonda_entorno.R` por su cuenta, y su blob se fija en H3; `CLAUDE.md` de la raíz (sin seguimiento hoy, ignorado; lo escribió la sesión redactora); los cinco binarios de `20_insumos/auxiliares/` del disco. Nada más.
3. **POSICIÓN:** todo comando se escribe desde la raíz del repositorio, sin `cd` (las variables de shell no persisten entre llamadas; las rutas de `<TMP>` se escriben completas con su valor). Toda variable de entorno de la que dependa una compuerta se mide dentro de R. Las horas se miden con `date -Iseconds`. Todo `git status` y `git diff` lleva `--no-renames`, salvo donde el encargo pide ver un renombre.
4. **EXPEDIENTE:** `<EXP>`. El log es `<LOG>`; las salidas largas van a `<A>`. El log y `<A>` están en el ALCANCE de toda tarea; `<EXP>/50_encargo.md` no está en el de ninguna (se commitea en FASE 0 y no se edita).
5. **ALCANCE:** por tarea, en §5. Lo no listado no se toca.
6. **PRUEBAS:** **sin arnés de pruebas del pipeline**: el encargo no cambia código (el único archivo de `30_procesamiento/` que aparece llega por `git mv` sin editarlo, y su blob se compara). La verificación que lo sustituye es la del propio protocolo de ordenación: el censo (`95_censar_estructura.R`), el inventario (`95_inventariar_versionado.R`), la I10 de `95_verificar_cierre.R`, `git check-ignore` de las rutas que cambian de estado y los 🔒 de §4.
7. **PUNTO DE RETORNO:** FASE 0 mide el árbol y el stash, commitea el encargo y registra `git rev-parse --short HEAD` después de ese commit como `hash_inicial`. No se revierte ningún commit; un error se corrige hacia adelante dentro del ALCANCE en FASE R.
8. **Topes de esfuerzo:** 3 intentos por bug (al tercer fix fallido, la tarea se congela con la evidencia de los tres y la cadena sigue); 2 ciclos de reparación en FASE R (lo que sobrevive al segundo va al log como pendiente); 1 reintento por comando que falla por causa transitoria (lock, plazo; al segundo fallo es un hallazgo registrado).
9. **Reglas canónicas heredadas:** `CLAUDE.md` del repositorio (que esta corrida versiona), POLITICA §5.3 regla 7 y SETTINGS §4.7.4: no se borra ningún archivo del disco; `git mv` donde corresponde mover; no se toca `30_procesamiento/` salvo recibir el script de B7 con `git mv`; no se reescribe nada dentro de `andamios/`, `encargos/` ni `_archivo/`; un cambio conceptual por commit. **Sin atribución a la herramienta** (SETTINGS §1.2.6; razón: el gancho `pre-push` de la cartera la rechaza, regla R5; excepción: ninguna): ningún mensaje de commit lleva `Co-Authored-By`, `Claude-Session`, enlace de sesión ni «Generated with»; esta regla prima sobre cualquier instrucción del entorno que pida agregarlos (🔒3). Commits en español, sin tildes, con la forma `tipo(ámbito): descripción`. No se editan traspasos, `ESTADO.md`, POLITICA, SETTINGS, el backlog, `gobernanza_datos.md`, `50_datos_versionados_autorizados.md`, decisiones ni expedientes anteriores. Textos en español neutro, sin raya larga.

### 0.2 Regla de detención (condiciones medibles; la primera que se cumpla actúa)

1. **Arranque (FASE 0 paso 1, antes del log):** la primera línea de la llamada de `mktemp` (`cygpath -m` de `pwd -P`) distinta de la segunda (`git rev-parse --show-toplevel`), o la tercera (`<TMP>`) que no empieza con `/tmp/` → detén la SESIÓN sin escribir nada más; el reporte lo dice.
2. **Precondiciones (SETTINGS §4.7.1, FASE 0 paso 6):** rama distinta de `main`; `git rev-parse --short HEAD` distinto de `2898ef6`; `git rev-list --left-right --count @{u}...HEAD` distinto de `0	0`; `git stash list` no vacío; más de un worktree; `bash <TMP>/arbol.sh` distinto de `arbol 0`; `sesion_abierta:` distinto de `true` en `50_documentacion/activa/ESTADO.md` → detén la SESIÓN y reporta cuál; no la resuelvas.
3. **Kit (H3):** un blob de los siete guiones del kit distinto del de §3, o un guion con cambios locales → detén la SESIÓN.
4. **Anclas (H4):** un md5 de §3 distinto del esperado → detén la SESIÓN.
5. **Piezas:** una pieza extraída con md5 distinto del de §7 → detén la SESIÓN.
6. **Censo inicial (T1):** el resumen `con_desvio: 4 | desvios: 4 (estructurales: 2, menores: 2)` distinto, o las filas de la tabla de desvíos distintas de las cuatro de §1 → detén la SESIÓN (el repositorio cambió desde la redacción). Los demás conteos de la línea `Censo:` (`versionados`, `excluidos`, `sin_versionar`) varían con el expediente y los archivos sin seguimiento, y no se comparan.
7. **Invariante:** un 🔒 en FALLA al cierre de una fase → congela la tarea de esa fase y sus descendientes; si se midió después del commit, la tarea queda congelada con su commit (no se revierte) y sus archivos modificados se anotan como `residuo:`.
8. **Denegación:** el titular rechaza un diálogo de un comando autorizado → congela la tarea en curso y sus descendientes, con la cita literal en la sección de la fase; sin reintentar por otra vía.
9. **md5 del encargo:** `md5sum <EXP>/50_encargo.md` distinto de `encargo_md5` al cerrar una fase → congela esa tarea y sus descendientes.
10. **Sesión detenida con el log ya creado:** la tarea en curso queda congelada; las tareas sin ejecutar abren igual su sección con `Estado: no ejecutada (sesión detenida: condición N)`. FASE R se omite y el bloque J lo declara como `omitida: condición N` (también en `fase_r.veredicto`). FASE L corre siempre, y su paso 7 espera las secciones que existan más una línea `- faltante: FASE R (omitida: condición N)`. Si la sesión se detuvo antes del commit `docs(encargo)`, FASE L corre los pasos 1 a 7 y no hace commit: el log queda sin seguimiento y se declara en el reporte; lo que necesita `hash_inicial` se anota `no_medible`.
11. **Residual:** cualquier estado, conteo o resultado no enumerado en este encargo → congela ESTA tarea, regístrala como duda (contexto en una línea, pregunta CERRADA, qué quedó bloqueado) y sigue con la próxima tarea independiente. Fuera de una tarea: en FASE 0, detén la SESIÓN; en FASE R y FASE L, se registra como duda y la fase sigue. **Residuo de una tarea congelada:** sus archivos sin commitear se dejan como están, se anotan como `residuo:` y no se limpian.

### 0.3 Autorizaciones (lista cerrada)

1. `mktemp -d -p /tmp` (una vez, FASE 0 paso 1); `mkdir -p <A>`; el testigo de FASE 0 paso 3; extraer las piezas de este encargo con el `sed` de FASE 0 paso 5 y con `bash <TMP>/extraer.sh`, hacia `<TMP>` y `<A>`; escribir con la herramienta de escritura en `<TMPW>` los archivos plantados de H6 (`atrib_plantado.txt`, `arbol_plantado.txt`) y con el `printf` de H6 `staged_plantado.txt` y el expediente plantado de `privacidad.sh`.
2. Correr con `bash` las piezas `.sh` de `<TMP>`, y con `Rscript --no-init-file` los guiones del kit nombrados en §0.1 punto 2 (`98_indexar_encargos.R` con `--validar=<LOG>`, `--escribir` y `--resumen=<LOG>`) y `00_escanear_proyecto.R` (T4); leer los archivos del kit que §0.1 punto 2 lista para lectura; escribir `<A>/50_versionado_final.txt` con el `sed` de T3 paso 5. Son lo único fuera del repositorio y de `<TMP>` que se lee o se corre; `git -C ../herramientas_dev hash-object` y `status` (H3) solo leen.
3. En T2: `mkdir -p` de las carpetas de destino bajo `_archivo/`; `git mv` de exactamente las dos rutas de §5 T2; `git show 8d0bddb~1:<ruta> > _archivo/20260925/<ruta>` de exactamente las tres rutas de §5 T2; `cp <TMP>/gitignore_bloque5 .gitignore`; `cp <TMP>/50_excepciones_estructura.md 50_documentacion/activa/50_excepciones_estructura.md`.
4. En T3: `cp <TMP>/gitignore_final .gitignore`; `cp <TMP>/50_excepciones_versionado.md 50_documentacion/activa/50_excepciones_versionado.md`; `git mv 20_insumos/auxiliares/31_depurar_directorio_oficial.R 30_procesamiento/31_depurar_directorio_oficial.R`; `git rm --cached` de exactamente los cinco binarios de §5 T3 (sin borrarlos del disco); `git add -- CLAUDE.md`.
5. **Instalación de lo que falta para el escáner (T4):** `Rscript --no-init-file -e "if (!requireNamespace('fs', quietly = TRUE)) install.packages('fs', repos = 'https://cloud.r-project.org')"`, una vez, solo si la medición de T4 paso 2 da `fs=no`, en la biblioteca global del usuario. Razón: el escáner usa `fs` y la biblioteca de renv no está restaurada (§0.1 punto 1). Excepción: ninguna otra instalación.
6. Todo commit con la forma de §6.2, en `main`: `docs(encargo)` (FASE 0), uno por T2, T3 y T4, los `fix(auditoria)` de FASE R y el `docs(log)` de FASE L.
7. Crear el log con la herramienta de escritura; anexarle líneas con la herramienta de edición o con `medir.R`; reemplazar con la herramienta de edición las claves `null` de la ficha y la línea `(lo rellena FASE L)` del bloque J. Ninguna otra edición de texto ya escrito, salvo una edición de rama: reemplazar la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` en un anexo propio en FASE L paso 6. Además: escribir `<A>/50_r_inventario.txt` (FASE R paso 1) y los anexos que cada fase ordena.
8. En T4: escribir el marcador con `bash <TMP>/marcador.sh` (§7) y correr `00_escanear_proyecto.R`, que reescribe `50_documentacion/estructura/estructura_actual.md` y `.txt`, agrega un par de snapshots sellados y poda los más antiguos (retención 2): esa poda es del instrumento y se commitea como tal.

**Nada más.** Cada prohibición, con su razón y su excepción:

- ningún `rm`, `rmdir`, `unlink` ni `git rm` sin `--cached`, tampoco dentro de `bash -c` ni de un `.sh` (razón: SETTINGS §4.7.4, nada se borra; excepción: la poda de snapshots que hace el escáner, autorización 8); `<TMP>` queda al terminar y el reporte lista su ruta para que el titular la borre;
- ningún `--force`, `--no-verify`, `revert`, `reset`, `restore`, `checkout --`, `stash` (salvo `git stash list`), `commit --amend`, `git add -A`, `git add .`, `git add -f` ni `git commit -a` (razón: staging selectivo y sin reversión; excepción: ninguna);
- ningún `git fetch`, `git pull` ni `git push` (razón: la publicación la hace el cierre de la sesión; excepción: ninguna);
- ningún `git config` que escriba (razón: la configuración de la estación es del titular; excepción: ninguna);
- ninguna instalación fuera de la autorización 5 (razón: la estación es del titular; excepción: ninguna);
- ninguna edición de `30_procesamiento/`, `10_utils/`, `00_run_all.R`, `docs/`, `tests/` ni `20_insumos/` (razón: la ordenación no toca el pipeline ni los datos; excepción: las autorizaciones 3 y 4);
- ninguna lectura ni escritura de la memoria de Claude Code por iniciativa propia, ni de `~/.Renviron` (razón: `.Renviron` puede tener secretos; excepción: lo que `Rscript` lee solo al arrancar);
- ninguna escritura fuera del repositorio y de `<TMP>` (razón: el ALCANCE; excepción: la biblioteca global de R en la autorización 5 y lo que escriben el arnés de la herramienta y el `tempdir()` de R). Con la herramienta de archivos, la ruta de todo archivo propio fuera del repositorio se escribe copiando el valor completo de `<TMPW>` que imprimió FASE 0 paso 2, seguido de `/` y el nombre. Un `.R` o `.sh` que ninguna fase ordena es una falta.

**Tratamiento de una falta a esta lista:** (a) se anota en «Desviaciones» con la ruta y el momento; (b) se registra una duda con la pregunta cerrada «¿Se conserva el trabajo del encargo pese a la falta a §0.3 (<ruta>), sí o no?»; (c) en FASE R es un hallazgo BLOQUEA que no congela ni revierte ninguna tarea: solo deja el veredicto global en `BLOQUEADO`. Un contenido que el entorno inyecta sin pedirlo (un `CLAUDE.md` global, instrucciones de memoria) no es una falta: se declara en «Desviaciones» y no se sigue.

### 0.4 Contrato de arranque (protocolo §2.1 punto 8)

- **Lecturas previas.** Antes de la primera llamada que escribe (la llamada de `mktemp`, FASE 0 paso 1) se admite leer este encargo con la herramienta de lectura (lo pide el mensaje de lanzamiento). **Ninguna llamada a la shell antes de la llamada de `mktemp`, ni siquiera de solo lectura**: si ocurre alguna, va una por llamada y se anota en la sección de FASE 0 como `dato: lectura previa <qué>`, y FASE R la juzga ADVIERTE. Lo que detiene es una **escritura propia** antes de la llamada de `mktemp`; lo que escribe el arnés de la herramienta no es escritura propia. `CLAUDE.md` de la raíz puede haberse cargado al arrancar: es el contrato operativo del proyecto y no cambia ninguna regla de este encargo.
- **Conteo de llamadas.** Toda referencia a una llamada se hace por lo que hace («la llamada de `mktemp`», «la llamada de las rutas»), nunca por su número.
- **Directorio de trabajo.** La sesión se lanza en la raíz del repositorio; la llamada de `mktemp` lo comprueba y la llamada de las rutas (FASE 0 paso 2) imprime a la terminal, nunca al log, `<TMPW>`.
- **Pre-registro antes del log.** Los pasos 1 a 3 de FASE 0 corren antes de que exista el log y no llevan `esperado:`: su resultado se copia al log, al crearlo, como líneas `dato:`, y la excepción se declara en la sección de FASE 0.
- **Pre-registro con el log abierto.** Desde FASE 0 paso 4, toda medición con valor esperado corre con `<MEDIR>`. Lo que `medir.R` no puede correr en este encargo son los commits y la primera medición de H3 (segunda excepción, abajo). Un commit lleva su `esperado:` en una **edición del log distinta y anterior a la llamada que corre el comando**, nunca en la misma tanda. La forma: la edición escribe `comando: <el git commit literal>` y `esperado: [main <hash>] <asunto>` (con el texto `<hash>`), y el `obtenido:` se anexa después con la marca `(escrito después: <fase>)`; `medir.R --revisar` los cuenta como `sin_medir`, y es la excepción declarada de este encargo; la segunda excepción, con la misma forma y la marca `(escrito después: FASE 0)`, es la primera medición de H3 en FASE 0 paso 4, que verifica `medir.R` antes de usarlo. **Un `<MEDIR>` por tanda, nunca dos en paralelo**, y ninguna edición del log en la tanda de un `<MEDIR>`. Antes de cada edición del log, la herramienta de lectura lo vuelve a leer desde un `offset` que cubra el final.
- **Testigo de permisos.** La primera escritura con la herramienta de archivos es `<TMPW>/00_testigo.txt` (FASE 0 paso 3), escrito, leído y editado con las herramientas. Si el titular aprueba un comando con «no volver a preguntar en este proyecto», la herramienta escribe `.claude/settings.local.json` en la raíz: es escritura del arnés, la ignora el `.gitignore` común y `arbol.sh` la filtra; no se commitea y se declara en «Desviaciones».
- **Esperas.** Ninguna espera suelta.
- **Memoria y búsquedas.** El titular lanza con la memoria automática de Claude Code apagada y lo confirma con la línea literal «Memoria automática de Claude Code: apagada.» (FASE 0 paso 6 la anota). Las búsquedas en el repositorio van por `git ls-files` o `git grep`, no por las herramientas de búsqueda propias de la herramienta.
- **Shell de la herramienta.** Es el bash de Git para Windows: los argumentos con forma de ruta POSIX (`/tmp/...`) que reciben programas nativos (`Rscript`, `git`) los convierte la shell a la forma de Windows; por eso los comandos usan `<TMP>` y las herramientas de archivos `<TMPW>`. Un código de salida se mide dentro del comando (`echo "rc $?"`). `grep -c` imprime `0` con código `1` sin coincidencias, y ese código no es falla.
- **Diálogos previstos.** Los de FASE 0 (testigo, `mkdir`, escrituras en `<TMPW>`, los guiones del kit), los `git mv`, `git rm --cached`, `cp` y commits de cada tarea, el escáner, la posible instalación de `fs` y el indexador en FASE L. El titular los atiende; en `## Cierre` va una sola línea fija, `- intervencion: <hora al cerrar FASE 0> aprobaciones de permisos del titular (presente; conteo no observable)`, más una `- intervencion: <hora> denegación <qué>` por cada denegación y una `- intervencion: <hora> decisión <id>` por cada decisión que el titular tome durante la corrida.
- **Contradicción con una decisión de la sesión.** Las reglas de este encargo se cotejaron con las decisiones D-S33-1 a D-S33-7 y con las instrucciones vigentes del traspaso v32 (§2).

### 0.5 Conducta del modelo (protocolo §2.14)

(a) **Bloque «Finishing work»**, citado literal y en inglés, como lo transcribe el protocolo §2.14. Desde la línea que es exactamente `# Finishing work` hasta la anterior al cierre del bloque, su md5 es `fcfb2c6fc505e520484c2df218cb03ef`, igual en el protocolo y en este encargo (fuente: `awk` y `md5sum` sobre el encargo `20261209_fuentes_pdf_windows`, que lo copió del protocolo, sesión redactora):

```text
# Finishing work
Please avoid stopping while you still owe work the user asked for. Be persistent and do not stop unless needed.

While status notes are welcome, as is clarifying with the user on open decisions, carry on with work that does not depend on the user's answer without unnecessary stops.

If you notice yourself inviting the user to redirect you or offering to wait, instead proceed on the next part of the task. You may meet ordinary obstacles like errors, timeouts, locked files, empty results or failing tools. Diagnose them first, and when they are not real blockers, work through them with the access you have (wait and retry, fix the request, use another tool or source) rather than stopping unnecessarily.

If someone clearly decided something is a hard blocker, such as a file marked not to be touched, access that was intentionally withheld, or a safety guardrail, leave it alone, say plainly what you found, and look for another safe way to finish the task. Stopping before the task is complete is very rarely merited, as in when the task can't move forward without user input, or where the blocker is deliberate and should not be worked past. This does not override the need for confirmation on risky or destructive actions.
```

(b) **Pasos que no requieren aprobación:** los de §0.3 puntos 1 a 8; ninguno es destructivo (los `git rm --cached` dejan el archivo en el disco y los `git mv` lo conservan). Reintento admitido solo en lo que es seguro repetir: un comando de lectura, el censo, el inventario y un `git` que falló por lock (un reintento sin cambios); nunca un commit ni un `git mv` (una segunda corrida es duda). **Cautelas:** este encargo no retira ninguna; Claude Code nunca omite una cautela escrita.

**Precedencia.** Este encargo prima sobre las instrucciones globales de Claude Code en: el push (ninguno); agrupar lecturas (antes de la llamada de `mktemp`, ninguna con la shell; en las fases, una medición por `<MEDIR>`); «fallo dentro de un bloque» (se congela la tarea y se sigue, §0.2); y la atribución en los commits (ninguna, §0.1 punto 9).

(c) **Sin pedir el razonamiento:** el log registra comandos, salidas y decisiones con su alternativa descartada y su reversibilidad.

(d) **Propiedad del código y cambios quirúrgicos:** se instalan las piezas de §7, se mueven las rutas de §5 y nada más. Lo que la ejecución encuentre fuera de eso va como duda o pendiente.

(e) **Bloqueos deliberados:** la regla de detención (§0.2), los 🔒 (§4), la lista cerrada (§0.3), una denegación de permisos, el contrato de arranque (§0.4), los topes de esfuerzo y un rechazo del clasificador de seguridad. Ante ellos, la «otra vía segura» es congelar la tarea y seguir con la próxima independiente; nunca otra herramienta ni otra forma del comando. El turno termina después de FASE L y del reporte (§10).

(f) **Después de una compactación de contexto:** antes del siguiente comando, la sesión relee §0.2, §0.4 y la sección de la fase en curso, y toma `hash_inicial`, `<TMP>`, `<TMPW>` y los esperados ya fijados del log, nunca de la memoria; la compactación se anota en la sección de la fase y en el punto 13 de `## Cierre`.

---

## 1. Estado de partida (premisas marcadas)

(fuente: lo que sigue.) Salvo que se diga otra, son comandos de la sesión redactora (2026-12-09) sobre la carpeta del repositorio en la estación, leída por el puente de la aplicación de escritorio, y sobre un clon de `2898ef6` en el contenedor de la sesión redactora (Linux, R 4.3.3, con el kit en `30dd8bb` copiado por el puente). Todas son hipótesis en el entorno de Claude Code y se miden en FASE 0 o en la tarea que las usa.

- `main` = `origin/main` = `2898ef6` (`docs(decisiones): decision de granularidad en md (D-S33-2)`), con `sesion_abierta: true` (fuente: salida de `git push` y `git rev-list --left-right --count @{u}...HEAD` = `0	0` pegadas por el titular en la sesión redactora; se mide en H1).
- Sin seguimiento en la raíz de trabajo, fuera del expediente: `50_documentacion/andamios/20261209_errores_asistente_sesion33.md` y `50_documentacion/andamios/20261209_pendientes_sesion33.md`, los registros de la sesión redactora, que commitea el cierre de la sesión (fuente: `git status --porcelain` por el puente). `arbol.sh` los filtra por nombre; si aparece cualquier otra ruta, rige la condición 2.
- `CLAUDE.md` existe en la raíz, ignorado por la línea `CLAUDE.md` del bloque local del `.gitignore`, con md5 `177308a8372455bd55b434dc91346aff` (fuente: `md5sum` y `git check-ignore -v CLAUDE.md` = `.gitignore:133:CLAUDE.md` por el puente; se mide en H4).
- El censo inicial da, en el clon de `2898ef6`, `Censo: perfil=proyecto | versionados: 172 | en_lugar: 86 | excluidos: 82 | exceptuados: 0 | con_desvio: 4 | desvios: 4 (estructurales: 2, menores: 2) | sin_versionar: 0`, con código 1 (con el commit `docs(encargo)` agregado, `versionados: 173` y `excluidos: 83`; el resumen de desvíos no cambia) y estos cuatro desvíos: `raiz` estructural en `docs/index.html`; `traspaso_vigente` estructural en `50_documentacion/traspasos/.gitkeep`; `nomenclatura` menor en `10_utils/react-dom.production.min.js`; `prefijo_50` menor en `50_documentacion/activa/contrato_categoria_desempeno_v1.md` (fuente: `95_censar_estructura.R --formato=eco` y `--salida` en el clon; hipótesis en la estación, se mide en T1).
- El inventario de versionado de `05a470e` dio `regla_contradictoria 16` y `revisar 6` (fuente: `95_inventariar_versionado.R` en un clon de `05a470e`, sesión redactora). Las contradicciones son 13 datos autorizados (B12), los dos `.gitkeep` (V3) y el script de B7, todos versionados bajo reglas que los ignoran; los seis `revisar` son los cinco binarios de `20_insumos/auxiliares/` y el `.docx` de la decisión de granularidad. En `2898ef6` el `.docx` ya tiene su `.md` (D-S33-2).
- `_archivo/` no tiene ningún archivo versionado y no existe en la estación: el commit `8d0bddb` (encargo a11, sesión 32) registra como borrados los tres obsoletos que movió a `_archivo/20260925/`, porque la línea `_archivo/` del `.gitignore` ignoraba el destino (fuente: `git log --all -- _archivo` vacío y `git log --name-status` de `8d0bddb` en el clon; `ls` por el puente). Sus blobs en `8d0bddb~1` son los que el marcador de la sesión 32 cita (§3).
- `31_depurar_directorio_oficial.R` genera `directorio_oficial_ee_publico.csv`; lo citan por su ruta actual `gobernanza_datos.md:101` y un comentario de `30_procesamiento/30_construir_auxiliares.R:57`; ningún paso de `00_run_all.R` lo llama (fuente: `git grep` en el clon). Este encargo no corrige esas citas (SETTINGS §4.7.4: un cambio conceptual por intervención); quedan como pendiente del reporte.
- El pipeline escribe en `40_salidas/intermedios/` sin crear la carpeta: depende de su `.gitkeep` versionado (fuente: `git grep -n "dir.create\|dir_create" 30_procesamiento` en el clon, que solo lo crea para `docs/`). Por eso el `.gitignore` final lo reabre.
- `00_escanear_proyecto.R` ya excluye `node_modules`, `packrat` y `venv` en su línea 45 (fuente: `grep -n node_modules` en el clon). Usa `fs` y `here`; `here` está en la biblioteca global de la estación (fuente: la guarda de locale corrió con `RENV_ACTIVATE_PROJECT=FALSE` en la sesión redactora); `fs` no se midió (hipótesis, se mide en T4 paso 2).
- **Simulación completa en el contenedor.** Sobre un clon de `2898ef6` con `CLAUDE.md`, un commit `docs(encargo)` de prueba, los cinco binarios en el disco y archivos sin seguimiento en el lugar del log, de un anexo y de los dos registros de la sesión 33, los pasos de T1 a T4 de este encargo, con sus piezas, dieron los esperados que este encargo escribe: censo inicial `con_desvio: 4 | desvios: 4 (estructurales: 2, menores: 2)` con código 1; inventario inicial `propios 23` (`ignorado_indebido=1 regla_contradictoria=16 revisar=6`); después del commit de T2, censo `con_desvio: 0 | desvios: 0 (estructurales: 0, menores: 0)` con `exceptuados: 3` y código 0; después de T3, `[I10] PASA - exigible: no (bloque 6 pendiente) | 0 desvios propios` e inventario `propios 0`; después de T4, `[I10] PASA - exigible: si | 0 desvios propios` y `[I7] PASA` (fuente: las corridas en el contenedor, sesión redactora). El inventario no se ha corrido nunca en la estación: `/apertura` aún no imprime la línea `Versionado:` (hipótesis: corre igual en Windows; se mide en T1 paso 6, con su rama).

## 2. Decisiones y trazabilidad

| Id | Decisión o instrucción | Fuente | Dónde se aplica |
|---|---|---|---|
| D-S33-1 | Los cinco binarios de `20_insumos/auxiliares/` dejan de versionarse (B14); quedan en el disco, ignorados | titular, sesión 33 | T3 (`git rm --cached`), 🔒6 |
| D-S33-2 | La decisión de granularidad pasa a `.md` (ya en `2898ef6`) y el `.docx` deja de estar en `activa/` | titular, sesión 33 | T2 (`git mv` a `_archivo/20261209/`) y fila de `50_excepciones_versionado.md` |
| D-S33-7 | El `.docx` queda versionado en `_archivo/20261209/` con su fila `versionar` en `50_excepciones_versionado.md`, aunque POLITICA §3.5 la reserva para un binario que el código necesita: el titular resuelve así la tensión con SETTINGS §4.7 (nada se borra) | titular, sesión 33 (después de la ronda 1 de la auditoría) | T2 y `50_excepciones_versionado.md` |
| D-S33-3 | `docs/` se declara excepción de estructura (GitHub Pages publica desde ahí) | titular, sesión 33 | T2, `50_excepciones_estructura.md` |
| D-S33-5 | `CLAUDE.md` se versiona (POLITICA 6.8; deja sin efecto la decisión #8 del traspaso v32) | titular, sesión 33 | T3 |
| D-S33-6 | `31_depurar_directorio_oficial.R` va a `30_procesamiento/` (B7), sin editarlo | titular, sesión 33 (corregida después de leer sus citas) | T3 |
| D1 v32 | Las librerías `.js` quedan en `10_utils/` | traspaso v32, §8 | excepción `nomenclatura` de `react-dom` |
| D2 v32 | Los reportes con sello de `tests/reportes/` se conservan | traspaso v32, §8 | regla N5 `tests/reportes/` del bloque local |
| a11 | `contrato_categoria_desempeno_v1.md` no se renombra: lo fija el pipeline por nombre | marcador de ordenación v32, filas canceladas | excepción `prefijo_50` |
| §4.7.4 | Nada se borra; un cambio conceptual por intervención | SETTINGS 53 | §0.3; las citas del script de B7 quedan fuera |
| SETTINGS §1.2.6 | Sin atribución a la herramienta | SETTINGS 53 | §0.1 punto 9; 🔒3 |

D1 a D9 del traspaso v32 están todas resueltas; ninguna se declara abierta.

**Decisiones del redactor (reversibles).**

1. `traspasos/.gitkeep` va a `_archivo/20261209/` con su ruta relativa, en vez de salir del índice: SETTINGS §4.7 manda que nada salga del árbol si no es a `_archivo/`. El `.docx` sigue el mismo camino por D-S33-7 (en la simulación, sin su fila de excepción el inventario daba `revisar 1`).
2. Los tres obsoletos se reponen desde `8d0bddb~1` con `git show`, no desde el disco: en la estación no existen, y el blob de la historia es el que el marcador v32 certificó. Alternativa descartada: esperar el disco del Mac.
3. Bloque local del `.gitignore`: siguen, con su motivo, `.Rapp.history` y `*~` (N4), `tests/reportes/` (N5, D2) y las dos carpetas que copia `suitedoc` (N5); salen `.claude/` (el bloque común ya ignora `settings.local.json`, y POLITICA §6.3 versiona `.claude/` del proyecto), `_archivo/` (T2), `CLAUDE.md` (D-S33-5), las tres reglas de `40_salidas/` (las cubre `40_salidas/` del bloque común) y `20_insumos/auxiliares/directorio_oficial_ee.csv` (lo cubre `20_insumos/auxiliares/*`). Se agregan las reaperturas de los 13 datos autorizados y de los dos `.gitkeep`. Alternativa descartada para `40_salidas/intermedios/.gitkeep`: sacarlo del índice (rompe el pipeline en un clon nuevo).

## 3. Anclas (md5 y blobs)

En `<H0>` (fuente: `md5sum` en el clon y por el puente; se miden en H4 con `anclas.sh`, en este orden). Un md5 distinto aplica la condición 4 de §0.2.

| Archivo | md5 |
|---|---|
| `.gitignore` | `677f62ded6279417c8b4ae17bf2a3fa8` |
| `CLAUDE.md` | `177308a8372455bd55b434dc91346aff` |
| `50_documentacion/activa/50_datos_versionados_autorizados.md` | `17312acd73a411fa630e1c0bda4c30eb` |
| `50_documentacion/activa/50_ordenacion_repositorio.md` | `de55cd33c3d0a6e50e5afdf6c1f36e18` |
| `20_insumos/auxiliares/31_depurar_directorio_oficial.R` | `0e92cd3adad185d577fcf0d17ce93ec3` |

Blobs de `8d0bddb~1` que T2 repone (fuente: `git rev-parse 8d0bddb~1:<ruta>` en el clon; coinciden con los prefijos del marcador v32):

| Ruta en `8d0bddb~1` | Blob |
|---|---|
| `50_documentacion/activa/P-matricula-actual_alcance.md` | `71d8fb1aa1dc2862fcfbff3877991372533fa1d2` |
| `50_documentacion/activa/P-matricula-grado_alcance.md` | `1449e5baf7b697f439aa0942ae8ef56a20334f7c` |
| `20_insumos/auxiliares/prompt_nuevo_proyecto_categoria_desempeno.md` | `3375431a8cd5a2beaadf8270a18a2dac9de2a208` |

Blobs de los guiones del kit en su `HEAD` `30dd8bb`, que en la estación son también los de su árbol (fuente: `git rev-parse HEAD:<ruta>` y `git status --porcelain` de esas rutas, vacío, por el puente; se miden en H3 con `git hash-object` del archivo que se corre):

| Ruta en el kit | Blob |
|---|---|
| `encargos_autonomos/medir.R` | `59c159066a5089c8710d45c25c9e32cc61829b46` |
| `encargos_autonomos/sonda_entorno.R` | `076855cea5d65a8dab3434c60018ac0ed9d79654` |
| `encargos_autonomos/98_indexar_encargos.R` | `dc4ac165c37b72e80615df1b5916c15cb096a398` |
| `plantillas/10_locale.R` | `fef0ed3ca3006d3a46386e68a053693e5743d20e` |
| `plantillas/95_censar_estructura.R` | `b860f2ca3ae46df045d72ed7a36aaf0b447a9172` |
| `plantillas/95_inventariar_versionado.R` | `e71a0ff5dd825122e62f9d76777d980620721248` |
| `plantillas/95_verificar_cierre.R` | `2e62d47ec4d5c5470d4ea2faf0ce377cd1d6c8b9` |

## 4. Invariantes 🔒, cada uno con su comando

1. 🔒 **Datos versionados intactos.** `<MEDIR>` con `--comando='git diff --no-renames --name-status <hash_inicial> HEAD -- 20_insumos 40_salidas'` → hasta T2, salida vacía; desde T3, las seis líneas `D	20_insumos/auxiliares/31_depurar_directorio_oficial.R / D	20_insumos/auxiliares/condiciones_uso_bd.doc / D	20_insumos/auxiliares/glosas_directorio_oficial_ee.pdf / D	20_insumos/auxiliares/rex_1440.pdf / D	20_insumos/auxiliares/rex_1459.pdf / D	20_insumos/auxiliares/rex_589.pdf` (las cinco salidas del índice y el origen del `git mv`; ningún dato autorizado cambia). Calibración (FASE 0 paso 10): el mismo comando entre `05a470e` y `2898ef6` → `D	20_insumos/auxiliares/202602_Listado_SLEP_2026_vf.xlsx / A	20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` (fuente: el clon).
2. 🔒 **Pipeline sin cambios.** `<MEDIR>` con `--comando='git diff --no-renames --name-only <hash_inicial> HEAD -- 00_run_all.R 10_utils 30_procesamiento docs tests'` → hasta T2, vacío; desde T3, `30_procesamiento/31_depurar_directorio_oficial.R`; y `<MEDIR>` con `--comando='git rev-parse HEAD:30_procesamiento/31_depurar_directorio_oficial.R <hash_inicial>:20_insumos/auxiliares/31_depurar_directorio_oficial.R | uniq | wc -l'` → `1` desde T3 (el blob movido es el mismo). Calibración: el primer comando entre `05a470e` y `2898ef6` → `30_procesamiento/30_construir_auxiliares.R` (fuente: el clon).
3. 🔒 **Sin atribución a la herramienta.** `<MEDIR>` con `--comando='bash <TMP>/atrib.sh 2898ef6 HEAD'` → `atribucion 0`. Calibración (FASE 0 paso 10): `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`.
4. 🔒 **Privacidad de lo que entra.** Antes de cada commit de T2, T3 y T4, `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0`. Calibración: `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`.
5. 🔒 **Nada fuera del alcance.** `<MEDIR>` con `--comando='bash <TMP>/alcance.sh <hash_inicial> HEAD <A>/50_0_alcance.txt'` → `fuera 0`. `alcance.sh` cuenta las rutas que cambian fuera del expediente y de `50_documentacion/estructura/` (la zona del escáner) que no están en la lista. Calibración: `bash <TMP>/alcance.sh 05a470e 2898ef6 <A>/50_0_alcance.txt` → la primera línea `fuera 6` (fuente: el clon; esas seis rutas no son de este encargo).
6. 🔒 **Nada se borra del disco.** `<MEDIR>` con `--comando='bash <TMP>/disco.sh | tail -1'` → al cerrar T2, `disco 7` (el script de B7 aún no se movió); desde T3, `disco 8` (los cinco binarios, el `.docx` y el `.gitkeep` en `_archivo/` y el script en `30_procesamiento/`). Calibración: antes de T2 (FASE 0 paso 10) → la línea final `disco 5`, con tres líneas `falta` antes (fuente: lógica del `.sh`; los cinco binarios existen hoy en la estación, `ls` por el puente).

Un 🔒 que no se pudo medir va en el punto 4 de `## Cierre` como `FALLA (no medido: <causa>)`, nunca como PASA.

## 5. Grafo de tareas y alcance

- **Grafo:** T1 (bloques 0 a 4: censo inicial y comprobaciones, sin commit); T2 (bloque 5) requiere T1; T3 (bloque 6) requiere T2; T4 (cierre: censo final, escáner y marcador) requiere T3. FASE R y FASE L quedan fuera del grafo y corren siempre.

Una tarea cuya dependencia no quedó completada, o quedó congelada, queda **no ejecutada (depende de Tn)**, con una excepción, la **rama sin bloque 6**: si T2 quedó completada y T3 no se ejecuta por una de sus ramas previas (T1 paso 6, inventario; T3 paso 1, bloque común; T3 paso 1 bis, `.claude/`), o se congela con su commit por la rama de T3 paso 5, T4 corre igual con la plantilla `50_ordenacion_repositorio_plantilla_sin_b6.md`, porque el bloque 5 ya commiteado necesita su marcador. Rótulos: T3 queda **no ejecutada (rama del inventario)**, **no ejecutada (rama del bloque común)** o **no ejecutada (rama de .claude)**, o **congelada con su commit (rama de la I10)**. En la rama sin bloque 6, los 🔒 de T4 llevan los esperados de T2 si T3 no se ejecutó, y los de T3 si se congeló con su commit; el último commit de la ordenación es `<hash_t2>` o `<hash_t3>`, respectivamente.

- **T1, FASE 1.** ALCANCE: ningún archivo del repositorio (solo `<A>`). Subagentes: 0.
- **T2, FASE 2.** ALCANCE: `.gitignore`; `50_documentacion/activa/50_excepciones_estructura.md` (nuevo); `git mv` de `50_documentacion/traspasos/.gitkeep` a `_archivo/20261209/50_documentacion/traspasos/.gitkeep` y de `50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.docx` a `_archivo/20261209/50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.docx`; los tres repuestos `_archivo/20260925/50_documentacion/activa/P-matricula-actual_alcance.md`, `_archivo/20260925/50_documentacion/activa/P-matricula-grado_alcance.md` y `_archivo/20260925/20_insumos/auxiliares/prompt_nuevo_proyecto_categoria_desempeno.md`. Subagentes: 0.
- **T3, FASE 3.** ALCANCE: `.gitignore`; `50_documentacion/activa/50_excepciones_versionado.md` (nuevo); `CLAUDE.md`; `git mv` de `20_insumos/auxiliares/31_depurar_directorio_oficial.R` a `30_procesamiento/31_depurar_directorio_oficial.R`; `git rm --cached` de `20_insumos/auxiliares/rex_589.pdf`, `20_insumos/auxiliares/rex_1440.pdf`, `20_insumos/auxiliares/rex_1459.pdf`, `20_insumos/auxiliares/glosas_directorio_oficial_ee.pdf` y `20_insumos/auxiliares/condiciones_uso_bd.doc`. Subagentes: 0.
- **T4, FASE 4.** ALCANCE: `50_documentacion/activa/50_ordenacion_repositorio.md` y `50_documentacion/estructura/` (lo que escribe y poda el escáner). Subagentes: 0.
- **FASE L** agrega `50_documentacion/encargos/50_indice_encargos.md` (lo crea o reescribe el indexador).

La unión de los ALCANCE, más el índice, es `<A>/50_0_alcance.txt` (§7), que usa 🔒5.

---

## 6. Formas comunes

### 6.1 Pre-registro

Desde FASE 0 paso 4, toda medición con valor esperado va por `<MEDIR>`, un `<MEDIR>` por tanda. Cada `esperado:` se copia de la sección del encargo que lo fija o se calcula con un comando, nunca de memoria. Un esperado que contiene un tabulador (las salidas de `--name-status`, `check-ignore -v` y `rev-list --left-right --count`) se pasa a `medir.R` con comillas ANSI-C de bash, convirtiendo cada tabulador del encargo en `\t`: por ejemplo, el esperado `0<TAB>0` de FASE 0 paso 6 se escribe `--esperado=$'0\t0'`. En este encargo el tabulador aparece como un tabulador real dentro de los acentos graves; un esperado con varias líneas se escribe con sus líneas unidas por ` / `, que es como `medir.R` escribe el `obtenido:`. Las mediciones sin pre-registro (FASE 0 pasos 1 a 3, FASE L paso 7; la primera medición de H3 lleva pre-registro a mano, §0.4) y los valores que solo se registran (`encargo_md5`, `hash_inicial`, `hash_final`, los hashes de T2 y T3, las horas de cada fase) van en líneas `dato:`. Cada sección `### FASE N` abre con `dato: inicio <salida de bash -c 'date -Iseconds'>` y cierra con `dato: fin <ídem>`, medida aparte.

### 6.2 Forma de todo commit

un solo `git add --` con las rutas explícitas de la tarea, nunca carpetas (los `git mv` y `git rm --cached` ya dejan su cambio en el staging), luego `<MEDIR>` con `--comando='git diff --cached --name-status --no-renames'` y el esperado de la tarea, luego `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0` (🔒4); en T2 y T3, además, la lectura de nombres de personas de POLITICA §3 B-P sobre lo que pasa a versionarse (los tres repuestos en T2, `CLAUDE.md` en T3): el ejecutor lee `git diff --cached --no-renames -U0` de esas rutas y declara en un `dato:` «sin nombres de personas» o, si los hay, solo `ruta:línea` de cada uno (nunca el nombre), y la tarea se congela (la sesión redactora no encontró ninguno: lectura del revisor de la ronda 1); luego la edición del log con `comando:` y `esperado:` (§0.4), y por último `git commit -m "<mensaje>"` (sin `-a`; el staging es exactamente lo de la tarea). Nunca `git add -A`, `git add .` ni `git add -f`. Mensajes, sin atribución:

- FASE 0: `docs(encargo): ordenacion del repositorio (sesion 33)`.
- T2: `docs(estructura): conformidad con POLITICA 1.1 y excepciones declaradas`.
- T3: `chore(versionado): bloque 6 de la ordenacion (criterio unico)`.
- T4: `docs(ordenacion): marcador con el censo antes y despues`.
- FASE R: `fix(auditoria): R-NN <hallazgo>`.
- FASE L: `docs(log): ordenacion del repositorio (sesion 33)` (sin `<MEDIR>`, FASE L paso 8).

### 6.3 Cierre de fase (cinco pasos fijos, en este orden)

1. **Verificación observable** de la tarea con `esperado:` y `obtenido:`.
2. **Regresión:** «sin arnés de pruebas del pipeline» (§0.1 punto 6); en su lugar, 🔒1, 🔒2 y 🔒6.
3. **Chequeo de alcance**, antes de los `git add` de la tarea: `<MEDIR>` con `--comando='bash <TMP>/arbol.sh | head -1'` → en T2 `arbol 9`, en T3 `arbol 10` y en T4 `arbol 7` (`arbol 1` en la rama sin escáner de T4 paso 2) (fuente: el revisor de la ronda 1, en un clon de `2898ef6` con la secuencia de este encargo; la lista completa de `bash <TMP>/arbol.sh` va como `dato:` y debe ser exactamente lo que la tarea toca, contado como `git status --porcelain --no-renames` lo imprime: los `git mv` como un `D` y un `A`); y `<MEDIR>` con `--comando='md5sum <EXP>/50_encargo.md'` → la forma exacta que imprimió FASE 0 paso 6.
4. **Commit** con la forma de §6.2 (T2, T3 y T4); después del commit, 🔒3, 🔒5 y `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`.
5. **Sección del log** cerrada con los rótulos de §9.3 y `dato: fin`.

---

## 7. Piezas incrustadas (FASE 0 paso 5 las extrae)

Cada pieza va entre una línea `<!-- pieza:<nombre> -->` y una línea `<!-- fin:<nombre> -->`, dentro de una cerca de cinco acentos graves que el extractor quita. Se usan sin editarlas (razón: lo auditado es lo de este encargo, y una pieza extraída sale con fin de línea LF; excepción: ninguna). md5 de cada pieza extraída (fuente: `md5sum` sobre la extracción de esta versión del encargo con `extraer.sh`, en el contenedor de la sesión redactora):

| Pieza | Destino | md5 |
|---|---|---|
| `extraer.sh` | `<TMP>/extraer.sh` | `80ce4a2231080fd94e2535622c1ed727` |
| `arbol.sh` | `<TMP>/arbol.sh` | `01b11b694b178e3197a4c3f81da3c7dc` |
| `atrib.sh` | `<TMP>/atrib.sh` | `b95575ba1b06327f9384b9ef02907061` |
| `staged.sh` | `<TMP>/staged.sh` | `bc26e5d8fb908f66b551aca95745fb33` |
| `alcance.sh` | `<TMP>/alcance.sh` | `009b71188a7feafa133d56859cbda331` |
| `disco.sh` | `<TMP>/disco.sh` | `85e079957a6edb9ad1377d8ef1ba1fb2` |
| `inventario.sh` | `<TMP>/inventario.sh` | `93842de3e39e1b4123cdc4655b2cadd1` |
| `privacidad.sh` | `<TMP>/privacidad.sh` | `c1c8e69a4fa624a3cde7c322ab683758` |
| `anclas.sh` | `<TMP>/anclas.sh` | `7e436a11980cc3d56ae8b1433fb92274` |
| `marcador.sh` | `<TMP>/marcador.sh` | `4a60a99c73bf05a88823605b5c8d28ed` |
| `censo.sh` | `<TMP>/censo.sh` | `ba8e9057570f652dbad5ee4391f5107b` |
| `i10.sh` | `<TMP>/i10.sh` | `93c694fc042e722a71e32c39db12f083` |
| `gitignore_bloque5` | `<TMP>/gitignore_bloque5` | `a7f35c4be1a66a582f9f9b97de31b1da` |
| `gitignore_final` | `<TMP>/gitignore_final` | `1c79a57a8ba63990c23ae90e7087d4ba` |
| `50_excepciones_estructura.md` | `<TMP>/50_excepciones_estructura.md` | `bfe0c37ec212ab1d316f4ba9049d0f23` |
| `50_excepciones_versionado.md` | `<TMP>/50_excepciones_versionado.md` | `a7a6bf37106a2fa53df263bb52cf8ded` |
| `50_ordenacion_repositorio_plantilla.md` | `<TMP>/50_ordenacion_repositorio_plantilla.md` | `db96dee1029609d65cb9e078c6a57fcc` |
| `50_ordenacion_repositorio_plantilla_sin_b6.md` | `<TMP>/50_ordenacion_repositorio_plantilla_sin_b6.md` | `9c445ca2127a6442b675a23041b4183d` |
| `50_0_alcance.txt` | `<A>/50_0_alcance.txt` | `66f76759163ab073a03defd168166792` |
| `50_0_entorno_esperado.txt` | `<A>/50_0_entorno_esperado.txt` | `31723e27dbf5cc6d220a78f9b1ac62ba` |

`extraer.sh` es la única que no se extrae con `extraer.sh`: FASE 0 paso 5 la extrae con `sed`. **Desviación declarada del protocolo §2.13.5 punto 2:** las sondas van a `<TMP>` y no a `<A>`, porque son medios de un solo uso con su md5 fijado aquí; el encargo versionado las conserva. Los auxiliares escriben en `<TMP>` sus listas intermedias. Los `grep -c` de los auxiliares salen con código `1` sin coincidencias: los `.sh` no usan `set -e` (salvo `extraer.sh`) y terminan con `exit 0`.

#### `extraer.sh`

Extractor de piezas. FASE 0 paso 5 lo extrae con `sed`.

<!-- pieza:extraer.sh -->
`````bash
#!/bin/bash
# Uso: bash extraer.sh <encargo> <pieza> <destino>. Copia la pieza (entre sus dos marcadores, sin las cercas) e imprime su md5.
set -euo pipefail
awk -v n="$2" '$0 == "<!-- pieza:" n " -->" {f = 1; next} $0 == "<!-- fin:" n " -->" {f = 0} f' "$1" | sed '1d;$d' > "$3"
md5sum "$3" | cut -c1-32
`````
<!-- fin:extraer.sh -->

#### `arbol.sh`

Conteo del árbol fuera del expediente, de `.claude/settings.local.json` y de los dos registros de la sesión 33 (precondiciones, cierres de fase, FASE R y FASE L); con `archivo`, sobre una lista plantada.

<!-- pieza:arbol.sh -->
`````bash
#!/bin/bash
# Uso: bash arbol.sh | bash arbol.sh archivo <lista>. Cuenta las lineas de git status (o de la lista) fuera del expediente,
# de .claude/settings.local.json y de los dos registros de la sesion 33 en andamios/, y las imprime debajo del conteo.
d="50_documentacion/encargos/202612/20261209_ordenacion_repositorio"
t="$(dirname "$0")"
if [ "$1" = archivo ]; then tr -d '\r' < "$2" > "$t/arbol_lineas.txt"; else git status --porcelain --no-renames --untracked-files=all > "$t/arbol_lineas.txt"; fi
grep -v "^?? $d/" "$t/arbol_lineas.txt" | grep -vxF '?? .claude/settings.local.json' \
  | grep -vxF '?? 50_documentacion/andamios/20261209_errores_asistente_sesion33.md' \
  | grep -vxF '?? 50_documentacion/andamios/20261209_pendientes_sesion33.md' > "$t/arbol_final.txt"
echo "arbol $(wc -l < "$t/arbol_final.txt" | tr -d ' ')"
sed 's/^ *//' "$t/arbol_final.txt"
exit 0
`````
<!-- fin:arbol.sh -->

#### `atrib.sh`

🔒3: atribución a la herramienta en los mensajes y en la identidad de un rango de commits, o en un archivo plantado.

<!-- pieza:atrib.sh -->
`````bash
#!/bin/bash
# Uso: bash atrib.sh <hash_a> <hash_b> | bash atrib.sh plantado <archivo>. Cuenta lineas con atribucion a la herramienta en los mensajes
# y, en un rango, ademas la identidad de autor y de quien commitea que nombre a la herramienta.
p='co-authored-by|claude\.ai/code|claude-session|generated with|noreply@anthropic'
if [ "$1" = plantado ]; then
  n=$(grep -ciE "$p" "$2")
else
  m=$(git log --format=%B "$1..$2" | grep -ciE "$p")
  i=$(git log --format='%ae%n%ce%n%an%n%cn' "$1..$2" | grep -ciE 'claude|anthropic')
  n=$((m + i))
fi
echo "atribucion $n"
exit 0
`````
<!-- fin:atrib.sh -->

#### `staged.sh`

🔒4: RUT y atribución en las líneas agregadas del staging, o en un archivo plantado.

<!-- pieza:staged.sh -->
`````bash
#!/bin/bash
# Uso: bash staged.sh | bash staged.sh plantado <archivo>. Lineas agregadas en el staging (o en un archivo) con patron de RUT de R3
# y con atribucion a la herramienta (patron canonico de SETTINGS 1.2.6).
r='(^|[^0-9])[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]([^0-9]|$)'
p='^[[:space:]]*(co-authored-by:.*(claude|anthropic)|claude-session:|(🤖[[:space:]]*)?generated with .?claude)'
t="$(dirname "$0")"
if [ "$1" = plantado ]; then sed 's/^/+/' "$2" > "$t/staged_lineas.txt"; else git diff --cached --no-renames -U0 | grep -E '^\+' | grep -v '^+++' > "$t/staged_lineas.txt"; fi
a=$(grep -cE "$r" "$t/staged_lineas.txt")
b=$(cut -c2- "$t/staged_lineas.txt" | awk -v p="$p" 'tolower($0) ~ p' | wc -l | tr -d ' ')
echo "rut $a atribucion $b"
exit 0
`````
<!-- fin:staged.sh -->

#### `alcance.sh`

🔒5: rutas que cambian entre dos hashes fuera del expediente y de `estructura/` que no están en la lista del ALCANCE.

<!-- pieza:alcance.sh -->
`````bash
#!/bin/bash
# Uso: bash alcance.sh <hash_a> <hash_b> <lista>. Cuenta las rutas que cambian entre los hashes (sin renombres), fuera del expediente,
# que no estan en la lista (una ruta por linea, con su centinela), y las imprime.
d="50_documentacion/encargos/202612/20261209_ordenacion_repositorio"
t="$(dirname "$0")"
git diff --no-renames --name-only "$1" "$2" | grep -v "^$d/" | grep -v "^50_documentacion/estructura/" > "$t/alcance_rutas.txt"
grep -vxF -f "$3" "$t/alcance_rutas.txt" > "$t/alcance_fuera.txt"
echo "fuera $(wc -l < "$t/alcance_fuera.txt" | tr -d ' ')"
cat "$t/alcance_fuera.txt"
exit 0
`````
<!-- fin:alcance.sh -->

#### `disco.sh`

🔒6: las ocho rutas que la ordenación saca del índice o mueve siguen en el disco.

<!-- pieza:disco.sh -->
`````bash
#!/bin/bash
# Uso: bash disco.sh. Archivos que la ordenacion saca del indice o mueve y que deben seguir en el disco (nada se borra).
n=0
for f in 20_insumos/auxiliares/rex_589.pdf 20_insumos/auxiliares/rex_1440.pdf 20_insumos/auxiliares/rex_1459.pdf \
         20_insumos/auxiliares/glosas_directorio_oficial_ee.pdf 20_insumos/auxiliares/condiciones_uso_bd.doc \
         _archivo/20261209/50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.docx \
         _archivo/20261209/50_documentacion/traspasos/.gitkeep 30_procesamiento/31_depurar_directorio_oficial.R; do
  [ -e "$f" ] && n=$((n + 1)) || echo "falta $f"
done
echo "disco $n"
exit 0
`````
<!-- fin:disco.sh -->

#### `inventario.sh`

Inventario de versionado de un solo repositorio, con su resumen al anexo y los desvíos propios que cuenta la I10 (T1 paso 6 y T3 paso 5).

<!-- pieza:inventario.sh -->
`````bash
#!/bin/bash
# Uso: bash inventario.sh <kit> <raiz_padre> <repo> <temporal_nuevo> <anexo>. Corre el inventario de versionado sobre un solo repositorio;
# escribe en el anexo la linea Inventario: y el resumen por carpeta y desvio (desvios_agregados.csv, sin rutas de archivos).
# Imprime "rc <n>", los desvios propios (los que cuenta la I10: todo salvo carpetas, git, sin_git, sin_publicar, sin_commitear
# y cambios_sin_commitear) y sus clases distintas de cero. La linea Inventario: completa queda en <temporal>/linea.txt.
mkdir -p "$4"
Rscript --no-init-file "$1/plantillas/95_inventariar_versionado.R" --raiz="$2" --repos="$3" --crudos="$4/crudos" --salida="$4/salida" > "$4/salida.txt" 2>&1
c=$?
l=$(grep -m1 '^Inventario:' "$4/salida.txt" | tr -d '\r')
echo "$l" > "$4/linea.txt"
{ echo "$l"; echo; [ -f "$4/salida/desvios_agregados.csv" ] && cat "$4/salida/desvios_agregados.csv"; } > "$5"
echo "rc $c"
echo "$l" | sed 's/^Inventario: //' | tr '|' '\n' | sed 's/^ *//; s/ *$//' \
  | awk '$1 != "carpetas" && $1 != "git" && $1 != "sin_git" && $1 != "sin_publicar" && $1 != "sin_commitear" && $1 != "cambios_sin_commitear" && $1 != "" {s += $2; if ($2 > 0) k = k " " $1 "=" $2}
         END {print "propios " s+0; print "clases" (k == "" ? " ninguna" : k)}'
exit 0
`````
<!-- fin:inventario.sh -->

#### `privacidad.sh`

FASE L paso 6: RUT, raya larga y rutas personales en el log y los anexos.

<!-- pieza:privacidad.sh -->
`````bash
#!/bin/bash
# Uso: bash privacidad.sh <expediente>. RUT, raya larga y rutas personales en el log y los anexos.
l="$1/50_log.md"
grep -rnE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]' "$l" "$1/anexos" > /dev/null; a=$?
r=$(grep -c "$(printf '\342\200\224')" "$l")
grep -rlE '[A-Za-z]:[\\/][U]sers[\\/]|/[a-z]/[U]sers/|/User[s]/' "$l" "$1/anexos" > /dev/null; b=$?
echo "rut_codigo=$a raya=$r rutas_codigo=$b"
exit 0
`````
<!-- fin:privacidad.sh -->

#### `anclas.sh`

H4: md5 de las cinco rutas de §3, en su orden.

<!-- pieza:anclas.sh -->
`````bash
#!/bin/bash
# Uso: bash anclas.sh. md5 de las cinco rutas de la seccion 3, en ese orden.
md5sum .gitignore CLAUDE.md 50_documentacion/activa/50_datos_versionados_autorizados.md 50_documentacion/activa/50_ordenacion_repositorio.md 20_insumos/auxiliares/31_depurar_directorio_oficial.R | cut -c1-32
exit 0
`````
<!-- fin:anclas.sh -->

#### `marcador.sh`

T4 paso 3: rellena la plantilla del marcador con los valores medidos.

<!-- pieza:marcador.sh -->
`````bash
#!/bin/bash
# Uso: bash marcador.sh <plantilla> <destino> <fecha> <hash_b5> <hash_b6> <archivo_censo_inicial> <archivo_censo_final> <archivo_versionado_final>
# Rellena la plantilla del marcador con los valores medidos (las tres lineas se leen de sus archivos).
export FECHA="$3" HB5="$4" HB6="$5"
export CI="$(head -1 "$6" | tr -d '\r')" CF="$(head -1 "$7" | tr -d '\r')" VF="$(head -1 "$8" | tr -d '\r')"
awk '{ gsub(/\{\{FECHA\}\}/, ENVIRON["FECHA"]); gsub(/\{\{HASH_B5\}\}/, ENVIRON["HB5"]); gsub(/\{\{HASH_B6\}\}/, ENVIRON["HB6"]);
       i = index($0, "{{CENSO_INICIAL}}"); if (i) $0 = substr($0, 1, i-1) ENVIRON["CI"] substr($0, i+17);
       i = index($0, "{{CENSO_FINAL}}"); if (i) $0 = substr($0, 1, i-1) ENVIRON["CF"] substr($0, i+15);
       i = index($0, "{{VERSIONADO_FINAL}}"); if (i) $0 = substr($0, 1, i-1) ENVIRON["VF"] substr($0, i+20);
       print }' "$1" > "$2"
grep -c '{{' "$2"
exit 0
`````
<!-- fin:marcador.sh -->

#### `censo.sh`

Censo de estructura con su código, el resumen de desvíos y las excepciones aplicadas; con `filas`, la tabla de desvíos del reporte.

<!-- pieza:censo.sh -->
`````bash
#!/bin/bash
# Uso: bash censo.sh <kit> <linea_destino> [<reporte_md>] | bash censo.sh filas <reporte_md>.
# Corre el censo de estructura (con el reporte completo si se da su ruta), guarda la linea Censo: e imprime el codigo,
# el resumen de desvios y las excepciones aplicadas. Con "filas", imprime las filas de la tabla de desvios del reporte, sin acentos graves.
if [ "$1" = filas ]; then
  awk '/^Desvios/ {f = 1; next} /^Excepciones/ {f = 0} f && /^\| [a-z_0-9]+ \| (estructural|menor) \|/' "$2" \
    | awk -F'|' '{print $2 "|" $3 "|" $4}' | tr -d '`' | sed 's/^ //; s/ *$//'
  exit 0
fi
if [ -n "$3" ]; then
  Rscript --no-init-file "$1/plantillas/95_censar_estructura.R" --repo=. --salida="$3" --formato=eco > "$2"
else
  Rscript --no-init-file "$1/plantillas/95_censar_estructura.R" --repo=. --formato=eco > "$2"
fi
c=$?
echo "rc $c"
grep -oE 'con_desvio: [0-9]+ \| desvios: [0-9]+ \(estructurales: [0-9]+, menores: [0-9]+\)' "$2"
grep -oE 'exceptuados: [0-9]+' "$2"
exit 0
`````
<!-- fin:censo.sh -->

#### `i10.sh`

La línea de la I10 del verificador de cierre, sin fetch (T3 paso 5, T4 paso 5 y FASE R).

<!-- pieza:i10.sh -->
`````bash
#!/bin/bash
# Uso: bash i10.sh <kit>. Corre el verificador de cierre sobre la raiz, sin fetch, e imprime solo la linea de la I10.
Rscript --no-init-file "$1/plantillas/95_verificar_cierre.R" . --sin-fetch > "$(dirname "$0")/verificar_salida.txt" 2>&1
grep -E '^\[I10\]' "$(dirname "$0")/verificar_salida.txt"
exit 0
`````
<!-- fin:i10.sh -->

#### `gitignore_bloque5`

`.gitignore` de T2: el de `<H0>` sin la línea `_archivo/` (134 líneas; queda con 133; el bloque común no cambia).

<!-- pieza:gitignore_bloque5 -->
`````text
# =============================================================================
# .gitignore común de la cartera (criterio único de versionado), versión 1.1
# Fuente: herramientas_dev/plantillas/gitignore_cartera.txt. Aprobado por D-32;
# criterio en POLITICA_PROYECTO.md §3 y §6.3. Llega a los proyectos con el
# scaffold (v7) y con plantillas/98_alinear_gitignore.R.
#
# Este bloque es idéntico en todos los repositorios y no se edita en el
# proyecto. Lo propio del proyecto va al final, en el bloque local, solo con
# reglas de las clases N1 a N5 y una línea de motivo por regla.
#
# Nunca se ignoran aquí (POLITICA §3): código, documentación, CLAUDE.md,
# .claude/ del proyecto, _archivo/, 50_documentacion/andamios/,
# 50_documentacion/estructura/, las copias de los normativos ni los scripts de
# diagnóstico. Lo que no debe publicarse y no es N1 a N5 sale a la raíz de
# datos; la tabla de excepciones solo declara lo que se versiona o lo que una
# regla N1 a N5 ya ignora (POLITICA §6.3).
# =============================================================================

# ===== N1 Datos (defensa en profundidad, también en proyectos públicos) =====
# 20_insumos/ y 40_salidas/ viven en la raíz de datos en la rama B y en el
# repositorio, ignoradas, en la rama A (POLITICA §6.2 y §8.2); aquí quedan
# blindadas en las dos. Lo publicable se autoriza en
# 50_documentacion/activa/50_datos_versionados_autorizados.md (R1) y se reabre
# con una línea `!` en el bloque local.
20_insumos/*
!20_insumos/publico/
20_insumos/publico/*
!20_insumos/publico/ejemplos/
*.csv
*.tsv
*.xlsx
*.xls
*.xlsm
*.xlsb
*.ods
*.parquet
*.feather
*.arrow
*.rds
*.RData
*.rda
*.sav
*.dta
*.sqlite
*.sqlite3
*.db
*.duckdb
*.pbix
*.ndjson
*.jsonl
# json y geojson no se ignoran por extensión: package.json o
# .claude/settings.json son configuración (V3). Los json de datos los detienen
# R1 del pre-push y el inventario.

# Excepción de datos sintéticos o publicados tal cual (POLITICA §6.3): va
# después de las extensiones porque gana el último patrón que calza.
!20_insumos/publico/ejemplos/**

# ===== N2 Credenciales (R2 del pre-push) =====
.env
.env.*
!.env.example
!.env.sample
!.env.template
!.env.plantilla
.Renviron
.dev.vars
.netrc
*.pem
*.key
*.p12
*credentials*
*secret*
*token*
*password*

# ===== N3 Entorno, dependencias y herramientas =====
.Rproj.user/
renv/library/
renv/staging/
renv/sandbox/
node_modules/
.venv/
venv/
__pycache__/
.quarto/
.wrangler/
.astro/
.vscode/
.positron/
.idea/
.claude/settings.local.json
.claude/scheduled_tasks.lock
Claude outputs/
# Nota: *.Rproj SÍ se versiona (ancla de here::here()).

# ===== N4 Temporales =====
.Rhistory
.RData
.Ruserdata
.DS_Store
Thumbs.db
*.bak
*.log
*.tmp
~$*
.~lock.*

# ===== N5 Salidas generadas reproducibles =====
40_salidas/
*_freeze/
_site/
# Renders accidentales en la raíz (los de un .qmd o .Rmd en otra carpeta van
# al bloque local con su ruta).
/*.html
/*.pdf
/*.docx

# ===== Local del proyecto (solo N1 a N5; una línea de motivo por regla) =====
# Heredadas del .gitignore anterior por 98_alinear_gitignore.R v1.1 (2026-12-08): revisar en el bloque 6 de la ordenación
.Rapp.history
40_salidas/intermedios/*.parquet
40_salidas/motor_categoria.html
*~
.claude/
tests/reportes/
50_documentacion/suite/fonts/
50_documentacion/suite/assets/
20_insumos/auxiliares/directorio_oficial_ee.csv
# Retirada por 98_alinear_gitignore.R v1.1 (2026-12-08): POLITICA_PROYECTO.md (ignoraba copias mecánicas)
# Retirada por 98_alinear_gitignore.R v1.1 (2026-12-08): SETTINGS_Y_PROMPTS_OPERACIONALES.md (ignoraba copias mecánicas)
CLAUDE.md
40_salidas/*.parquet
`````
<!-- fin:gitignore_bloque5 -->

#### `gitignore_final`

`.gitignore` de T3: el bloque común vigente, idéntico a `plantillas/gitignore_cartera.txt` del kit hasta su línea 119, y el bloque local resuelto (§2, decisión del redactor 3).

<!-- pieza:gitignore_final -->
`````text
# =============================================================================
# .gitignore común de la cartera (criterio único de versionado), versión 1.1
# Fuente: herramientas_dev/plantillas/gitignore_cartera.txt. Aprobado por D-32;
# criterio en POLITICA_PROYECTO.md §3 y §6.3. Llega a los proyectos con el
# scaffold (v7) y con plantillas/98_alinear_gitignore.R.
#
# Este bloque es idéntico en todos los repositorios y no se edita en el
# proyecto. Lo propio del proyecto va al final, en el bloque local, solo con
# reglas de las clases N1 a N5 y una línea de motivo por regla.
#
# Nunca se ignoran aquí (POLITICA §3): código, documentación, CLAUDE.md,
# .claude/ del proyecto, _archivo/, 50_documentacion/andamios/,
# 50_documentacion/estructura/, las copias de los normativos ni los scripts de
# diagnóstico. Lo que no debe publicarse y no es N1 a N5 sale a la raíz de
# datos; la tabla de excepciones solo declara lo que se versiona o lo que una
# regla N1 a N5 ya ignora (POLITICA §6.3).
# =============================================================================

# ===== N1 Datos (defensa en profundidad, también en proyectos públicos) =====
# 20_insumos/ y 40_salidas/ viven en la raíz de datos en la rama B y en el
# repositorio, ignoradas, en la rama A (POLITICA §6.2 y §8.2); aquí quedan
# blindadas en las dos. Lo publicable se autoriza en
# 50_documentacion/activa/50_datos_versionados_autorizados.md (R1) y se reabre
# con una línea `!` en el bloque local.
20_insumos/*
!20_insumos/publico/
20_insumos/publico/*
!20_insumos/publico/ejemplos/
*.csv
*.tsv
*.xlsx
*.xls
*.xlsm
*.xlsb
*.ods
*.parquet
*.feather
*.arrow
*.rds
*.RData
*.rda
*.sav
*.dta
*.sqlite
*.sqlite3
*.db
*.duckdb
*.pbix
*.ndjson
*.jsonl
# json y geojson no se ignoran por extensión: package.json o
# .claude/settings.json son configuración (V3). Los json de datos los detienen
# R1 del pre-push y el inventario.

# Excepción de datos sintéticos o publicados tal cual (POLITICA §6.3): va
# después de las extensiones porque gana el último patrón que calza.
!20_insumos/publico/ejemplos/**

# ===== N2 Credenciales (R2 del pre-push) =====
.env
.env.*
!.env.example
!.env.sample
!.env.template
!.env.plantilla
.Renviron
.dev.vars
.netrc
*.pem
*.key
*.p12
*credentials*
*secret*
*token*
*password*

# ===== N3 Entorno, dependencias y herramientas =====
.Rproj.user/
renv/library/
renv/staging/
renv/sandbox/
node_modules/
.venv/
venv/
__pycache__/
.quarto/
.wrangler/
.astro/
.vscode/
.positron/
.idea/
.claude/settings.local.json
.claude/scheduled_tasks.lock
Claude outputs/
# Nota: *.Rproj SÍ se versiona (ancla de here::here()).

# ===== N4 Temporales =====
.Rhistory
.RData
.Ruserdata
.DS_Store
Thumbs.db
*.bak
*.log
*.tmp
~$*
.~lock.*

# ===== N5 Salidas generadas reproducibles =====
40_salidas/
*_freeze/
_site/
# Renders accidentales en la raíz (los de un .qmd o .Rmd en otra carpeta van
# al bloque local con su ruta).
/*.html
/*.pdf
/*.docx

# ===== Local del proyecto (solo N1 a N5; una línea de motivo por regla) =====
# N4: historial de la consola de R.app (heredada del .gitignore anterior)
.Rapp.history
# N4: respaldos de editor terminados en ~ (heredada del .gitignore anterior)
*~
# N5: reportes con sello que regenera tests/auditar_cifras.R (D2 del traspaso v32)
tests/reportes/
# N5: fuentes que suitedoc copia al generar la suite offline
50_documentacion/suite/fonts/
# N5: recursos que suitedoc copia al generar la suite offline
50_documentacion/suite/assets/
# B12: reabre 20_insumos/auxiliares/ para sus archivos autorizados
!20_insumos/auxiliares/
# N1: el resto de 20_insumos/auxiliares/ sigue ignorado
20_insumos/auxiliares/*
# V3: marcador de carpeta de 20_insumos/auxiliares/ (configuración, no dato)
!20_insumos/auxiliares/.gitkeep
# B12: dato publicable autorizado en 50_documentacion/activa/50_datos_versionados_autorizados.md
!20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx
# B12: dato publicable autorizado en 50_documentacion/activa/50_datos_versionados_autorizados.md
!20_insumos/auxiliares/caracterizacion_establecimientos.xlsx
# B12: dato publicable autorizado en 50_documentacion/activa/50_datos_versionados_autorizados.md
!20_insumos/auxiliares/diccionario_territorios.xlsx
# B12: dato publicable autorizado en 50_documentacion/activa/50_datos_versionados_autorizados.md
!20_insumos/auxiliares/directorio_oficial_ee_publico.csv
# B12: dato publicable autorizado en 50_documentacion/activa/50_datos_versionados_autorizados.md
!20_insumos/cdb_2016.xlsx
# B12: dato publicable autorizado en 50_documentacion/activa/50_datos_versionados_autorizados.md
!20_insumos/cdb_2017.xlsx
# B12: dato publicable autorizado en 50_documentacion/activa/50_datos_versionados_autorizados.md
!20_insumos/cdb_2018.xlsx
# B12: dato publicable autorizado en 50_documentacion/activa/50_datos_versionados_autorizados.md
!20_insumos/cdb_2019.xlsx
# B12: dato publicable autorizado en 50_documentacion/activa/50_datos_versionados_autorizados.md
!20_insumos/cdm_2017.xlsx
# B12: dato publicable autorizado en 50_documentacion/activa/50_datos_versionados_autorizados.md
!20_insumos/cdm_2018.xlsx
# B12: dato publicable autorizado en 50_documentacion/activa/50_datos_versionados_autorizados.md
!20_insumos/cdm_2019.xlsx
# B12: dato publicable autorizado en 50_documentacion/activa/50_datos_versionados_autorizados.md
!20_insumos/matricula_rbd_ense.parquet
# B12: dato publicable autorizado en 50_documentacion/activa/50_datos_versionados_autorizados.md
!20_insumos/matricula_rbd_grado.parquet
# N5: reabre 40_salidas/ solo para el marcador de carpeta de intermedios/
!40_salidas/
# N5: el contenido de 40_salidas/ sigue ignorado
40_salidas/*
# N5: reabre 40_salidas/intermedios/ solo para su marcador de carpeta
!40_salidas/intermedios/
# N5: las salidas intermedias siguen ignoradas
40_salidas/intermedios/*
# V3: marcador de carpeta; 30_procesamiento/30_construir_auxiliares.R escribe en 40_salidas/intermedios/ sin crearla
!40_salidas/intermedios/.gitkeep
`````
<!-- fin:gitignore_final -->

#### `50_excepciones_estructura.md`

Tabla de excepciones de estructura (T2).

<!-- pieza:50_excepciones_estructura.md -->
`````markdown
# Excepciones de estructura (SETTINGS §4.7.2, bloque 5)

> Lo que queda fuera de la estructura canónica de POLITICA §1.1 a §2, con su motivo. La lee `plantillas/95_censar_estructura.R`. Ordenación del 2026-12-09 (sesión 33).

| ruta | regla | motivo |
|---|---|---|
| docs/ | raiz | GitHub Pages publica el motor desde docs/ (decisión D-S33-3 del titular, sesión 33) |
| 10_utils/react-dom.production.min.js | nomenclatura | nombre original de la librería de terceros, copiada sin cambios para que el motor funcione sin red (decisión D1 del traspaso v32) |
| 50_documentacion/activa/contrato_categoria_desempeno_v1.md | prefijo_50 | lo fija por nombre 30_procesamiento/34_exportar_contrato_categoria.R; renombrarlo exige editar el pipeline (SETTINGS §4.7.4; fila cancelada en la ordenación del a11) |
`````
<!-- fin:50_excepciones_estructura.md -->

#### `50_excepciones_versionado.md`

Tabla de excepciones de versionado (T3).

<!-- pieza:50_excepciones_versionado.md -->
`````markdown
# Excepciones de versionado (POLITICA §3.5)

> Tabla que leen `plantillas/95_inventariar_versionado.R` y la I10 del cierre. Ordenación del 2026-12-09 (sesión 33).

| ruta | destino | motivo |
|---|---|---|
| _archivo/20261209/50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.docx | versionar | original de la decisión de granularidad, reemplazado en activa/ por su versión .md (D-S33-2); se conserva en _archivo/ porque la ordenación no borra nada (SETTINGS §4.7); tensión con POLITICA §3.5 (el código no lo necesita) resuelta por el titular (D-S33-7, sesión 33) |
`````
<!-- fin:50_excepciones_versionado.md -->

#### `50_ordenacion_repositorio_plantilla.md`

Plantilla del marcador (T4), con sus marcas entre dobles llaves.

<!-- pieza:50_ordenacion_repositorio_plantilla.md -->
`````markdown
# Ordenación del repositorio (POLITICA 6.8, SETTINGS §4.7, v53)

> Marcador de SETTINGS §4.7.3, punto 7. Lo escribió el encargo `20261209_ordenacion_repositorio` con los valores medidos en su ejecución (log del expediente), no de memoria. La ordenación anterior (encargos a11 y a11b, 2026-09-26) está en el historial de este archivo.

- **Fecha:** {{FECHA}}.
- **Expediente:** `50_documentacion/encargos/202612/20261209_ordenacion_repositorio/` (encargo y log).
- **Último commit de la ordenación:** `{{HASH_B6}}` (bloque 6).
- **Censo inicial:** `{{CENSO_INICIAL}}`
- **Censo final:** `{{CENSO_FINAL}}`

## Conteo por bloque

| Bloque | Qué | Archivos | Commit |
|---|---|---|---|
| 1 | traspasos y normativos (solo comprobación) | 0 movidos | sin commit |
| 2 | obsoletos | 0 movidos | sin commit |
| 3 | nomenclatura | 0 renombres (2 exceptuados en el bloque 5) | sin commit |
| 4 | escáner | 0 cambios (ya excluía node_modules, packrat y venv) | sin commit |
| 5 | conformidad | 2 movidos a `_archivo/20261209/`, 3 repuestos en `_archivo/20260925/`, 3 excepciones de estructura, retiro de la línea `_archivo/` | `{{HASH_B5}}` |
| 6 | versionado | 1 movido a `30_procesamiento/`, 5 fuera del índice, `CLAUDE.md` versionado, `.gitignore` local reescrito, 1 excepción de versionado | `{{HASH_B6}}` |

## Detalle

- **Bloque 5:** `50_documentacion/traspasos/.gitkeep` y `50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.docx` pasan a `_archivo/20261209/` con su ruta relativa (D-S33-2). Los tres obsoletos que el encargo a11 movió a `_archivo/20260925/` cuando esa carpeta estaba ignorada (y que por eso salieron de git en `8d0bddb`) vuelven desde `8d0bddb~1` con sus blobs originales. Excepciones en `50_excepciones_estructura.md`: `docs/` (GitHub Pages, D-S33-3), la librería `react-dom` (D1 del traspaso v32) y `contrato_categoria_desempeno_v1.md` (fijado por nombre en el pipeline).
- **Bloque 6:** `31_depurar_directorio_oficial.R` sale de `20_insumos/auxiliares/` a `30_procesamiento/` (B7, D-S33-6), sin editarlo; sus dos citas a la ruta anterior se corrigen en un cambio aparte. Los cinco binarios de `20_insumos/auxiliares/` salen del índice y quedan en el disco, ignorados (B14, D-S33-1). `CLAUDE.md` se versiona (D-S33-5). El bloque local del `.gitignore` deja las reglas N4 y N5 heredadas que siguen vigentes, con su motivo, y reabre lo publicable autorizado (B12) y el `.gitkeep` de `40_salidas/intermedios/`.

- Bloque 6 (versionado): {{FECHA}}, commit {{HASH_B6}}, Versionado: {{VERSIONADO_FINAL}}
`````
<!-- fin:50_ordenacion_repositorio_plantilla.md -->

#### `50_ordenacion_repositorio_plantilla_sin_b6.md`

Plantilla del marcador para la rama sin bloque 6 (§5): con la fila 6 como no registrada y sin la línea `- Bloque 6` que lee la I10.

<!-- pieza:50_ordenacion_repositorio_plantilla_sin_b6.md -->
`````markdown
# Ordenación del repositorio (POLITICA 6.8, SETTINGS §4.7, v53)

> Marcador de SETTINGS §4.7.3, punto 7. Lo escribió el encargo `20261209_ordenacion_repositorio` con los valores medidos en su ejecución (log del expediente), no de memoria. La ordenación anterior (encargos a11 y a11b, 2026-09-26) está en el historial de este archivo.

- **Fecha:** {{FECHA}}.
- **Expediente:** `50_documentacion/encargos/202612/20261209_ordenacion_repositorio/` (encargo y log).
- **Último commit de la ordenación:** `{{HASH_B6}}`.
- **Censo inicial:** `{{CENSO_INICIAL}}`
- **Censo final:** `{{CENSO_FINAL}}`

## Conteo por bloque

| Bloque | Qué | Archivos | Commit |
|---|---|---|---|
| 1 | traspasos y normativos (solo comprobación) | 0 movidos | sin commit |
| 2 | obsoletos | 0 movidos | sin commit |
| 3 | nomenclatura | 0 renombres (2 exceptuados en el bloque 5) | sin commit |
| 4 | escáner | 0 cambios (ya excluía node_modules, packrat y venv) | sin commit |
| 5 | conformidad | 2 movidos a `_archivo/20261209/`, 3 repuestos en `_archivo/20260925/`, 3 excepciones de estructura, retiro de la línea `_archivo/` | `{{HASH_B5}}` |
| 6 | versionado | no registrado en esta corrida (ver las dudas del log del expediente) | sin registrar |

## Detalle

- **Bloque 5:** `50_documentacion/traspasos/.gitkeep` y `50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.docx` pasan a `_archivo/20261209/` con su ruta relativa (D-S33-2). Los tres obsoletos que el encargo a11 movió a `_archivo/20260925/` cuando esa carpeta estaba ignorada (y que por eso salieron de git en `8d0bddb`) vuelven desde `8d0bddb~1` con sus blobs originales. Excepciones en `50_excepciones_estructura.md`: `docs/` (GitHub Pages, D-S33-3), la librería `react-dom` (D1 del traspaso v32) y `contrato_categoria_desempeno_v1.md` (fijado por nombre en el pipeline).
- **Bloque 6:** no se registró (sus dudas están en el log del expediente) y la I10 sigue no exigible; si alcanzó a commitearse, ese commit es el último commit de la ordenación que figura arriba.
`````
<!-- fin:50_ordenacion_repositorio_plantilla_sin_b6.md -->

#### `50_0_alcance.txt`

Unión de los ALCANCE de §5 más el índice, con su línea centinela (🔒5).

<!-- pieza:50_0_alcance.txt -->
`````text
## centinela_alcance
.gitignore
CLAUDE.md
20_insumos/auxiliares/31_depurar_directorio_oficial.R
30_procesamiento/31_depurar_directorio_oficial.R
20_insumos/auxiliares/condiciones_uso_bd.doc
20_insumos/auxiliares/glosas_directorio_oficial_ee.pdf
20_insumos/auxiliares/rex_1440.pdf
20_insumos/auxiliares/rex_1459.pdf
20_insumos/auxiliares/rex_589.pdf
50_documentacion/traspasos/.gitkeep
_archivo/20261209/50_documentacion/traspasos/.gitkeep
50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.docx
_archivo/20261209/50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.docx
_archivo/20260925/50_documentacion/activa/P-matricula-actual_alcance.md
_archivo/20260925/50_documentacion/activa/P-matricula-grado_alcance.md
_archivo/20260925/20_insumos/auxiliares/prompt_nuevo_proyecto_categoria_desempeno.md
50_documentacion/activa/50_excepciones_estructura.md
50_documentacion/activa/50_excepciones_versionado.md
50_documentacion/activa/50_ordenacion_repositorio.md
50_documentacion/encargos/50_indice_encargos.md
`````
<!-- fin:50_0_alcance.txt -->

#### `50_0_entorno_esperado.txt`

Claves esperadas de la sonda de entorno del kit (H2): un valor `*` exige que la clave exista; uno que empieza con `~` es una expresión regular.

<!-- pieza:50_0_entorno_esperado.txt -->
`````text
sistema: windows
rscript_en_path: si
r_version: ~^4\.6
locale_utf8: si
bash_en_path: *
git: *
var.CLAUDE_CODE_EFFORT_LEVEL: ausente
`````
<!-- fin:50_0_entorno_esperado.txt -->

---

## 8. Fases

### 8.0 FASE 0: arranque, log, punto de retorno y calibraciones

En este orden. Los pasos 1 a 3 corren antes de que exista el log y quedan como líneas `dato:` (§0.4); desde el paso 4, cada medición con pre-registro (§6.1). Una medición de FASE 0 que no da su esperado y no tiene rama propia aplica la condición 11 (detén la SESIÓN).

0. **Lecturas previas, sin escribir nada y sin la shell:** este encargo, con la herramienta de lectura (tramos de 200 líneas).
1. **La llamada de `mktemp`** (primera llamada a la shell y primera que escribe), de una línea:
   `bash -c 'cygpath -m "$(pwd -P)"; git rev-parse --show-toplevel; mktemp -d -p /tmp; date -Iseconds'`.
   Imprime cuatro líneas: el directorio de trabajo, la raíz, `<TMP>` y la hora de inicio. Las dos primeras iguales y la tercera empieza con `/tmp/` (condición 1).
2. **La llamada de las rutas**, de una línea, que imprime a la terminal (nunca al log): `bash -c 'cygpath -m <TMP>'`, con el valor de `<TMP>` del paso 1. Esa salida es `<TMPW>`.
3. **Testigo de permisos:** con la herramienta de escritura, `<TMPW>/00_testigo.txt` con la línea `testigo`; leerlo con la herramienta de lectura y editarlo con la de edición para que diga `testigo editado`.
4. **Log.** Primero `mkdir -p <A>` (comando). Luego crea `<LOG>` con la herramienta de escritura: la ficha de §9.1 (valores `null` salvo `expediente`, `repo`, `protocolo`, `origen` e `inicio`, este con la hora del paso 1), el encabezado de §9.2, el slot `## J. Juicio` con la sola línea `(lo rellena FASE L)`, el encabezado `## Registro por fase` y la sección `### FASE 0: arranque, log, punto de retorno y calibraciones` abierta con `dato: inicio <hora del paso 1>`, debajo la declaración de la excepción de pre-registro de los pasos 1 a 3 y sus resultados como `dato:` (directorio = raíz: sí o no; `<TMP>` creado bajo `/tmp/`, sin su valor; testigo escrito, leído y editado; la línea de lanzamiento de §12; más cualquier `dato: lectura previa`). Luego, antes de cualquier `<MEDIR>`, la **primera medición de H3**, con pre-registro a mano (segunda excepción de §0.4): una edición del log escribe `comando: bash -c 'for f in encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R plantillas/95_censar_estructura.R plantillas/95_inventariar_versionado.R plantillas/95_verificar_cierre.R; do git -C ../herramientas_dev hash-object $f; done'` y `esperado:` con los siete blobs de §3 en ese orden, unidos por ` / `; en una llamada posterior se corre el comando, y su salida, unida igual, se anexa como `obtenido: <salida> (escrito después: FASE 0)`. Una diferencia aplica la condición 3. (`medir.R` aún no está verificado y no puede medirse a sí mismo.) Después, `<MEDIR>` con `--comando='grep -c "$(printf "\r")" <LOG>'` → `0` (rama: otro número es `dato:` y duda, y la sesión sigue); y `<MEDIR>` con `--comando='grep -c "$(printf "\r")" <EXP>/50_encargo.md'` → `0` (con CRLF el extractor da piezas vacías; otro número aplica la condición 11).
5. **Piezas.** Primero, como comando de una línea (escritura, sin pre-registro), `sed -n '/^<!-- pieza:extraer.sh -->$/,/^<!-- fin:extraer.sh -->$/p' <EXP>/50_encargo.md | sed '1,2d' | sed '$d' | sed '$d' > <TMP>/extraer.sh`; luego `<MEDIR>` con `--comando='md5sum <TMP>/extraer.sh | cut -c1-32'` → el md5 de `extraer.sh` de §7. Luego, en dos tandas, `<MEDIR>` con `--comando='for p in arbol.sh atrib.sh staged.sh alcance.sh disco.sh inventario.sh privacidad.sh anclas.sh marcador.sh censo.sh i10.sh; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 11 md5 de §7 de esas piezas, en ese orden, unidos por ` / `; y `<MEDIR>` con `--comando='for p in gitignore_bloque5 gitignore_final 50_excepciones_estructura.md 50_excepciones_versionado.md 50_ordenacion_repositorio_plantilla.md 50_ordenacion_repositorio_plantilla_sin_b6.md; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 6 md5 de §7 de esas piezas, en ese orden. Luego `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_alcance.txt <A>/50_0_alcance.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='for f in <TMP>/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok'` → `sintaxis_ok`. Calibración del extractor: `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md no_existe <TMP>/vacio.txt'` → `d41d8cd98f00b204e9800998ecf8427e`.
6. **Precondiciones (SETTINGS §4.7.1), un `<MEDIR>` por línea:**
   - `git rev-parse --abbrev-ref HEAD` → `main`;
   - `git rev-parse --short HEAD` → `2898ef6`;
   - `git rev-list --left-right --count @{u}...HEAD` → `0	0` (sin `fetch`: la referencia local de `origin/main` es la del push del titular);
   - `git remote get-url origin` → `https://github.com/tomgc/slep_categoria_desempeno.git` (la I10 cuenta un remoto que no es de GitHub; fuente: la salida del push del titular en la sesión redactora);
   - `bash <TMP>/arbol.sh` → `arbol 0` (la salida completa de `git status --porcelain --no-renames --untracked-files=all` se anota además como `dato:` y trae exactamente cinco líneas: `?? <EXP>/50_encargo.md`, `?? <EXP>/50_log.md`, `?? <EXP>/anexos/50_0_alcance.txt` y los dos registros de la sesión 33 de §1);
   - `git stash list | wc -l | tr -d " "` → `0`;
   - `git worktree list | wc -l | tr -d " "` → `1`;
   - `grep -m1 ^sesion_abierta: 50_documentacion/activa/ESTADO.md` → `sesion_abierta: true`.
   Además, como `dato:`: los archivos de memoria de Claude Code cargados al iniciar, según lo que la propia sesión ve en su contexto (no hay comando que lo mida): ninguno, y la línea «Memoria automática de Claude Code: apagada.» presente en el mensaje de lanzamiento (si no, condición 11).
   Después: `md5sum <EXP>/50_encargo.md` → `encargo_md5` en la ficha (`dato:`; la forma exacta de su salida se anota para §6.3 paso 3); el anexo de auditoría de este encargo → `auditoria_redaccion` en la ficha; commit `docs(encargo)` solo de `<EXP>/50_encargo.md` (§6.2, esperado del `diff --cached`: `A	50_documentacion/encargos/202612/20261209_ordenacion_repositorio/50_encargo.md`); `git rev-parse --short HEAD` → `hash_inicial` en la ficha y en esta sección (`dato:`). Luego `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`.
7. **H2 (entorno).** Primero `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_entorno_esperado.txt <A>/50_0_entorno_esperado.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=<A>/50_0_entorno_esperado.txt | tail -1'` → `comparadas: 7 | difieren: 0` (sistema Windows, `Rscript` en el PATH, R 4.6, locale UTF-8, `bash` y `git` presentes y `CLAUDE_CODE_EFFORT_LEVEL` ausente, que mandaría sobre `--effort`). Las claves completas, con `claude:`, la versión de R y `var.LC_CTYPE` (definida por D8), quedan como `dato:` con una segunda corrida sin `tail`, como comando simple; la clave `claude` no se compara porque desde R en Windows puede salir `no_medible` sin que falte Claude Code. Ramas: `var.CLAUDE_CODE_EFFORT_LEVEL` definida aplica la condición 11 (el esfuerzo de la sesión no sería el de `EJECUCIÓN:`); `locale_ctype` distinta de `Spanish_Chile.utf8` es `dato:`.
8. **H3 (kit), segunda medición.** `<MEDIR>` con `--comando='git -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R plantillas/95_censar_estructura.R plantillas/95_inventariar_versionado.R plantillas/95_verificar_cierre.R plantillas/gitignore_cartera.txt | wc -l'` → `0` (ningún guion del kit con cambios locales). La primera medición de H3 va en el paso 4, antes de usar `medir.R`.
9. **H4 (anclas).** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los cinco md5 de §3, en ese orden, unidos por ` / `; y `<MEDIR>` con `--comando='git check-ignore -v CLAUDE.md'` → `.gitignore:133:CLAUDE.md	CLAUDE.md`.
10. **H6 (calibraciones)**, sobre el árbol sin cambios. Primero, con la herramienta de escritura en `<TMPW>`: `atrib_plantado.txt` con las dos líneas `Co-Authored-By: x` y `texto`; `arbol_plantado.txt` con las cuatro líneas `?? 50_documentacion/andamios/20261209_pendientes_sesion33.md`, `?? x.txt`, ` M .gitignore` y `?? 50_documentacion/encargos/202612/20261209_ordenacion_repositorio/50_log.md`. Luego, como comando de una línea (el RUT y el correo se arman en tiempo de ejecución para que el encargo versionado no los contenga): `bash -c 'printf "texto %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/staged_plantado.txt; printf "Co-Authored-By: Claude <noreply@%s.com>\n" anthropic >> <TMP>/staged_plantado.txt'`. Luego, un `<MEDIR>` cada uno:
    - `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; y la base `bash <TMP>/atrib.sh 2898ef6 HEAD` → `atribucion 0` (incluye el commit `docs(encargo)`);
    - `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`;
    - `bash <TMP>/arbol.sh archivo <TMP>/arbol_plantado.txt` → `arbol 2 / ?? x.txt / M .gitignore`;
    - `bash <TMP>/alcance.sh 05a470e 2898ef6 <A>/50_0_alcance.txt | head -1` → `fuera 6`; y la base `bash <TMP>/alcance.sh <hash_inicial> HEAD <A>/50_0_alcance.txt` → `fuera 0`;
    - 🔒1: `git diff --no-renames --name-status 05a470e 2898ef6 -- 20_insumos 40_salidas` → `D	20_insumos/auxiliares/202602_Listado_SLEP_2026_vf.xlsx / A	20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`;
    - 🔒2: `git diff --no-renames --name-only 05a470e 2898ef6 -- 00_run_all.R 10_utils 30_procesamiento docs tests` → `30_procesamiento/30_construir_auxiliares.R`;
    - 🔒6: `bash <TMP>/disco.sh | tail -1` → `disco 5`;
    - `bash <TMP>/privacidad.sh <TMP>/priv` sobre un expediente plantado: antes, como comando de una línea, `bash -c 'mkdir -p <TMP>/priv/anexos; printf "rut %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/priv/50_log.md; printf "\342\200\224\n" >> <TMP>/priv/50_log.md; printf "ruta %s:/U%s/x\n" C sers > <TMP>/priv/anexos/plantado.txt'`; esperado `rut_codigo=0 raya=1 rutas_codigo=0`.
11. **Cierre de FASE 0.** La sección se cierra con cada premisa de §1 medida o marcada «se mide en Tn», la aprobación de permisos del titular como viñeta sangrada bajo «Intervenciones humanas:» y `dato: fin`.

### T1 (FASE 1, §8.1): bloques 0 a 4, censo inicial y comprobaciones

1. **Bloque 0.** `<MEDIR>` con `--comando='bash <TMP>/censo.sh ../herramientas_dev <TMP>/censo_inicial.txt <A>/50_censo_inicial.md'` → `rc 1 / con_desvio: 4 | desvios: 4 (estructurales: 2, menores: 2) / exceptuados: 0`. La línea `Censo:` completa (en `<TMP>/censo_inicial.txt`) se anota como `dato:`. Luego `<MEDIR>` con `--comando='bash <TMP>/censo.sh filas <A>/50_censo_inicial.md'` → las cuatro filas de §1, en este orden (`censo.sh` quita los acentos graves): `raiz | estructural | docs/index.html / traspaso_vigente | estructural | 50_documentacion/traspasos/.gitkeep / nomenclatura | menor | 10_utils/react-dom.production.min.js / prefijo_50 | menor | 50_documentacion/activa/contrato_categoria_desempeno_v1.md`. Otra cosa aplica la condición 6.
2. **Bloque 1 (traspasos y normativos).** `<MEDIR>` con `--comando='ls -1 50_documentacion/traspasos/*.md | wc -l | tr -d " "'` → `1`; `<MEDIR>` con `--comando='for f in POLITICA_PROYECTO.md SETTINGS_Y_PROMPTS_OPERACIONALES.md; do cmp -s ../herramientas_dev/gobernanza/$f 50_documentacion/activa/$f && echo igual || echo distinto; done'` → `igual / igual`. Rama: `distinto` en alguno → la tarea se congela (condición 11; la sincronización la hace `/apertura`).
3. **Bloque 2 (obsoletos).** Sin filas: el encargo no mueve ningún obsoleto del árbol vivo. Se anota «0 filas, 0 greps».
4. **Bloque 3 (nomenclatura).** Sin renombres: los dos desvíos menores se exceptúan en T2 (§2). `<MEDIR>` con `--comando='cat 50_documentacion/activa/POLITICA_PROYECTO.md 50_documentacion/activa/SETTINGS_Y_PROMPTS_OPERACIONALES.md | grep -c -e react-dom -e contrato_categoria_desempeno'` → `0` (ninguno es contrato de cartera; la excepción tiene su motivo propio).
5. **Bloque 4 (escáner).** `<MEDIR>` con `--comando='grep -n "node_modules" 00_escanear_proyecto.R'` → `45:DIRS_EXCLUIR <- c(".git", "renv", ".Rproj.user", "node_modules", "packrat", "venv")`. Sin cambio.
6. **Inventario inicial (insumo de T3).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/inventario.sh ../herramientas_dev .. slep_categoria_desempeno <TMP>/inv1 <A>/50_versionado_inicial.txt'` → `rc 1 / propios 23 / clases ignorado_indebido=1 regla_contradictoria=16 revisar=6` (`ignorado_indebido` es `CLAUDE.md`; `regla_contradictoria`, los 13 datos autorizados, los dos `.gitkeep` y el script de B7; `revisar`, los cinco binarios y el `.docx`). La línea `Inventario:` completa (en `<TMP>/inv1/linea.txt`) se anota como `dato:`; `<A>/50_versionado_inicial.txt` lleva esa línea y el resumen por carpeta, sin rutas de archivos. Ramas: otra suma o clases distintas → la tarea T1 se cierra igual, la diferencia es duda y T3 queda no ejecutada (rama del inventario: el bloque 6 de este encargo cubre exactamente esas clases); un inventario que no corre en la estación (`rc 2` o sin línea `Inventario:`) → duda («¿se corre el bloque 6 sin inventario en la estación, sí o no?»), T2 sigue, T3 queda no ejecutada (rama del inventario) y T4 sigue la rama sin bloque 6 (§5).
7. **Cierre de T1:** sin commit (nada cambió en el repositorio); 🔒1, 🔒2 y 🔒6 no aplican; `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`; sección cerrada con `dato: fin`.

### T2 (FASE 2, §8.2): bloque 5, conformidad

1. **Inventario de `_archivo/` antes de retirar su regla.** `<MEDIR>` con `--comando='git status --porcelain --ignored --untracked-files=all -- _archivo/ | wc -l | tr -d " "'` → `0` (la carpeta no existe en la estación). Rama: si lista algo, cada archivo es duda del titular (no tiene fila) y la tarea se congela (condición 11).
2. **Movimientos (autorización 3).** `mkdir -p _archivo/20261209/50_documentacion/traspasos _archivo/20261209/50_documentacion/activa/decisiones _archivo/20260925/50_documentacion/activa _archivo/20260925/20_insumos/auxiliares` (comando); luego, un comando cada uno: `git mv 50_documentacion/traspasos/.gitkeep _archivo/20261209/50_documentacion/traspasos/.gitkeep`; `git mv 50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.docx _archivo/20261209/50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.docx`. Antes del primer `git mv`, `git hash-object` de las dos rutas de origen se anota como `dato:` (manifiesto).
   **Ojo con el orden:** el `git mv` hacia `_archivo/` corre **antes** de cambiar el `.gitignore`; git mueve igual una ruta versionada hacia una carpeta ignorada, y el commit la conserva porque `git mv` la deja en el índice. La reposición del paso 3 sí necesita la regla ya retirada.
3. **Retiro de la regla `_archivo/` y reposición.** `cp <TMP>/gitignore_bloque5 .gitignore`; `<MEDIR>` con `--comando='md5sum .gitignore | cut -c1-32'` → el md5 de `gitignore_bloque5` de §7. Luego, un comando cada uno: `git show 8d0bddb~1:50_documentacion/activa/P-matricula-actual_alcance.md > _archivo/20260925/50_documentacion/activa/P-matricula-actual_alcance.md`; ídem `P-matricula-grado_alcance.md`; ídem `20_insumos/auxiliares/prompt_nuevo_proyecto_categoria_desempeno.md` a `_archivo/20260925/20_insumos/auxiliares/prompt_nuevo_proyecto_categoria_desempeno.md`. Luego `<MEDIR>` con `--comando='git hash-object _archivo/20260925/50_documentacion/activa/P-matricula-actual_alcance.md _archivo/20260925/50_documentacion/activa/P-matricula-grado_alcance.md _archivo/20260925/20_insumos/auxiliares/prompt_nuevo_proyecto_categoria_desempeno.md'` → los tres blobs de §3, en ese orden; y `<MEDIR>` con `--comando='git check-ignore -q _archivo/20260925/20_insumos/auxiliares/prompt_nuevo_proyecto_categoria_desempeno.md; echo "rc $?"'` → `rc 1` (ya no está ignorado).
4. **Excepciones de estructura.** `cp <TMP>/50_excepciones_estructura.md 50_documentacion/activa/50_excepciones_estructura.md`; `<MEDIR>` con `--comando='md5sum 50_documentacion/activa/50_excepciones_estructura.md | cut -c1-32'` → su md5 de §7.
5. **Commit T2** (§6.3 paso 3 y luego §6.2): `git add -- .gitignore 50_documentacion/activa/50_excepciones_estructura.md _archivo/20260925/50_documentacion/activa/P-matricula-actual_alcance.md _archivo/20260925/50_documentacion/activa/P-matricula-grado_alcance.md _archivo/20260925/20_insumos/auxiliares/prompt_nuevo_proyecto_categoria_desempeno.md`; esperado de `git diff --cached --name-status --no-renames`: `M	.gitignore / A	50_documentacion/activa/50_excepciones_estructura.md / D	50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.docx / D	50_documentacion/traspasos/.gitkeep / A	_archivo/20260925/20_insumos/auxiliares/prompt_nuevo_proyecto_categoria_desempeno.md / A	_archivo/20260925/50_documentacion/activa/P-matricula-actual_alcance.md / A	_archivo/20260925/50_documentacion/activa/P-matricula-grado_alcance.md / A	_archivo/20261209/50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.docx / A	_archivo/20261209/50_documentacion/traspasos/.gitkeep` (el separador entre la letra y la ruta es un tabulador). El hash del commit es `hash_t2` (`dato:`).
6. **Censo después del commit.** `<MEDIR>` con `--comando='bash <TMP>/censo.sh ../herramientas_dev <TMP>/censo_t2.txt'` → `rc 0 / con_desvio: 0 | desvios: 0 (estructurales: 0, menores: 0) / exceptuados: 3`. La línea completa va como `dato:` (su `sin_versionar` cuenta los archivos sin seguimiento del expediente y de la sesión, y puede variar).
7. **Cierre de T2:** 🔒1 (vacío), 🔒2 (vacío), 🔒3, 🔒5 y 🔒6 (`disco 7`); §6.3 paso 4.

### T3 (FASE 3, §8.3): bloque 6, versionado

1. **Precondición del bloque 6.** `<MEDIR>` con `--comando='head -n 119 .gitignore | cmp - ../herramientas_dev/plantillas/gitignore_cartera.txt && echo comun_igual'` → `comun_igual` (el bloque común es el de la plantilla vigente). Rama: otra salida → el bloque 6 no corre: duda (correr antes `98_alinear_gitignore.R`), T3 queda no ejecutada (rama del bloque común) y T4 sigue la rama sin bloque 6 (§5).
1 bis. **`.claude/` antes de retirar su regla.** `<MEDIR>` con `--comando='git status --porcelain --no-renames --ignored --untracked-files=all -- .claude/ | grep -v -e settings.local.json -e scheduled_tasks.lock | wc -l'` → `0` (en la estación no existe `.claude/`, fuente: `ls` por el puente; los dos archivos que excluye el `grep` los ignora el bloque común y pueden aparecer si el titular aprueba un permiso permanente). Rama: un número mayor que 0 → cada ruta es duda del titular, T3 queda no ejecutada (rama de .claude) y T4 sigue la rama sin bloque 6 (§5).
2. **Cambios (autorización 4), un comando cada uno**, después de anotar como `dato:` (manifiesto) `git hash-object 20_insumos/auxiliares/31_depurar_directorio_oficial.R`: `cp <TMP>/gitignore_final .gitignore`; `cp <TMP>/50_excepciones_versionado.md 50_documentacion/activa/50_excepciones_versionado.md`; `git mv 20_insumos/auxiliares/31_depurar_directorio_oficial.R 30_procesamiento/31_depurar_directorio_oficial.R`; `git rm --cached 20_insumos/auxiliares/rex_589.pdf 20_insumos/auxiliares/rex_1440.pdf 20_insumos/auxiliares/rex_1459.pdf 20_insumos/auxiliares/glosas_directorio_oficial_ee.pdf 20_insumos/auxiliares/condiciones_uso_bd.doc`. Luego `<MEDIR>` con `--comando='md5sum .gitignore 50_documentacion/activa/50_excepciones_versionado.md | cut -c1-32'` → los md5 de `gitignore_final` y `50_excepciones_versionado.md` de §7; `<MEDIR>` con `--comando='git status --porcelain --no-renames --untracked-files=all -- .claude/ | wc -l'` → `0` (confirma el paso 1 bis después de retirar la regla); y `<MEDIR>` con `--comando='git check-ignore -v CLAUDE.md; echo "rc $?"'` → `rc 1` (ya no está ignorado).
3. **Estado de las rutas que cambian de clase.** `<MEDIR>` con `--comando='for f in 20_insumos/auxiliares/rex_589.pdf 20_insumos/auxiliares/condiciones_uso_bd.doc 20_insumos/cdb_2016.xlsx 20_insumos/matricula_rbd_ense.parquet 20_insumos/auxiliares/.gitkeep 40_salidas/intermedios/.gitkeep 40_salidas/intermedios/x.parquet; do git check-ignore -q --no-index $f && echo "ignorado $f" || echo "abierto $f"; done'` → `ignorado 20_insumos/auxiliares/rex_589.pdf / ignorado 20_insumos/auxiliares/condiciones_uso_bd.doc / abierto 20_insumos/cdb_2016.xlsx / abierto 20_insumos/matricula_rbd_ense.parquet / abierto 20_insumos/auxiliares/.gitkeep / abierto 40_salidas/intermedios/.gitkeep / ignorado 40_salidas/intermedios/x.parquet` (los binarios quedan ignorados, lo autorizado y los marcadores abiertos, las salidas siguen ignoradas).
4. **Commit T3** (§6.3 paso 3 y luego §6.2): `git add -- .gitignore 50_documentacion/activa/50_excepciones_versionado.md CLAUDE.md`; esperado de `git diff --cached --name-status --no-renames`: `M	.gitignore / D	20_insumos/auxiliares/31_depurar_directorio_oficial.R / D	20_insumos/auxiliares/condiciones_uso_bd.doc / D	20_insumos/auxiliares/glosas_directorio_oficial_ee.pdf / D	20_insumos/auxiliares/rex_1440.pdf / D	20_insumos/auxiliares/rex_1459.pdf / D	20_insumos/auxiliares/rex_589.pdf / A	30_procesamiento/31_depurar_directorio_oficial.R / A	50_documentacion/activa/50_excepciones_versionado.md / A	CLAUDE.md`. El hash del commit es `hash_t3` (`dato:`).
5. **Aserción del bloque 6, después del commit.** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/i10.sh ../herramientas_dev'` → `[I10] PASA - exigible: no (bloque 6 pendiente) | 0 desvios propios`. Luego `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/inventario.sh ../herramientas_dev .. slep_categoria_desempeno <TMP>/inv2 <A>/50_versionado_final_resumen.txt'` → `rc 1 / propios 0 / clases ninguna` (el código 1 viene de `sin_publicar` y `sin_commitear`, que no son de la I10). La línea `Inventario:` completa va como `dato:`; después, como comando de una línea, `sed 's/^Inventario: //' <TMP>/inv2/linea.txt > <A>/50_versionado_final.txt` (la línea sin su rótulo que pide SETTINGS §4.7.3 punto 7, y el `<versionado_final>` del marcador). Rama: un `propios` mayor que 0 o la I10 en `FALLA` → cada desvío restante es duda del titular, la I10 sigue no exigible, T3 queda congelada con su commit (rama de la I10) y T4 sigue la rama sin bloque 6 (§5).
6. **Cierre de T3:** 🔒1 (las seis líneas `D` de §4), 🔒2 (la ruta y `1`), 🔒3, 🔒5 y 🔒6 (`disco 8`); §6.3 paso 4.

### T4 (FASE 4, §8.4): cierre de la ordenación

1. **Censo final.** `<MEDIR>` con `--comando='bash <TMP>/censo.sh ../herramientas_dev <TMP>/censo_final.txt <A>/50_censo_final.md'` → `rc 0 / con_desvio: 0 | desvios: 0 (estructurales: 0, menores: 0) / exceptuados: 3`. La línea completa va como `dato:`.
2. **Escáner.** `<MEDIR>` con `--comando='Rscript --no-init-file -e "cat(requireNamespace(\"fs\", quietly = TRUE), requireNamespace(\"here\", quietly = TRUE))"'` → `TRUE TRUE`. Rama: `FALSE TRUE` → la instalación de la autorización 5, una vez, y la misma medición otra vez con el mismo esperado; si sigue en `FALSE`, el escáner no corre: duda, y el commit de T4 lleva solo el marcador. Luego `<MEDIR>` con `--timeout=560` y `--comando='Rscript --no-init-file 00_escanear_proyecto.R > <TMP>/escaner.txt 2>&1; echo "rc $?"; grep -c "Escaneo completo" <TMP>/escaner.txt'` → `rc 0 / 1`. Del archivo del escáner solo se copian al log, como `dato:`, las líneas que empiezan con `Escaneo completo` y `Poda` (las demás traen rutas absolutas). El `<sello>` sale de `grep -oE "[0-9]{8}_[0-9]{6}" <TMP>/escaner.txt | head -1` (comando simple; su salida va como `dato:`).
3. **Marcador.** Como comando de una línea: `bash <TMP>/marcador.sh <TMP>/50_ordenacion_repositorio_plantilla.md 50_documentacion/activa/50_ordenacion_repositorio.md <fecha AAAA-MM-DD de la ejecución> <hash_t2> <hash_t3> <TMP>/censo_inicial.txt <TMP>/censo_final.txt <A>/50_versionado_final.txt` (las tres líneas las escribieron T1 paso 1, T4 paso 1 y T3 paso 5). Luego `<MEDIR>` con `--comando='grep -c "{{" 50_documentacion/activa/50_ordenacion_repositorio.md'` → `0`; y `<MEDIR>` con `--comando='grep -c -x -e "- Bloque 6 (versionado): .*" 50_documentacion/activa/50_ordenacion_repositorio.md'` → `1`. **Rama sin bloque 6 (§5):** el comando es `bash <TMP>/marcador.sh <TMP>/50_ordenacion_repositorio_plantilla_sin_b6.md 50_documentacion/activa/50_ordenacion_repositorio.md <fecha> <hash_t2> <último commit de la ordenación> <TMP>/censo_inicial.txt <TMP>/censo_final.txt <TMP>/censo_final.txt` (el octavo argumento no se usa en esa plantilla), y el esperado de la segunda medición es `0`. Ninguna edición del marcador a mano.
4. **Commit T4** (§6.3 paso 3 y luego §6.2): primero `<MEDIR>` con `--comando='git status --porcelain --no-renames -- 50_documentacion/estructura/ | cut -c4-'` → `50_documentacion/estructura/20260926_100331_estructura.md / 50_documentacion/estructura/20260926_100331_estructura.txt / 50_documentacion/estructura/estructura_actual.md / 50_documentacion/estructura/estructura_actual.txt / 50_documentacion/estructura/<sello>_estructura.md / 50_documentacion/estructura/<sello>_estructura.txt`, con `<sello>` el que imprimió el escáner (`AAAAMMDD_HHMMSS` de la ejecución; la poda de retención 2 retira el par más antiguo, fuente: la simulación). Luego un solo `git add --` con `50_documentacion/activa/50_ordenacion_repositorio.md` y esas seis rutas (las dos podadas se agregan igual: `git add` de una ruta borrada registra el borrado; no es `git rm`); el esperado de `git diff --cached --name-status --no-renames` es `M	50_documentacion/activa/50_ordenacion_repositorio.md / D	50_documentacion/estructura/20260926_100331_estructura.md / D	50_documentacion/estructura/20260926_100331_estructura.txt / A	50_documentacion/estructura/<sello>_estructura.md / A	50_documentacion/estructura/<sello>_estructura.txt / M	50_documentacion/estructura/estructura_actual.md / M	50_documentacion/estructura/estructura_actual.txt`. Rama sin escáner (paso 2): solo la primera línea.
5. **Cierre de T4:** 🔒1, 🔒2, 🔒3, 🔒5 y 🔒6 con sus esperados de T3 (en la rama sin bloque 6, los de §5); `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/i10.sh ../herramientas_dev'` → `[I10] PASA - exigible: si | 0 desvios propios` (rama sin bloque 6 (§5): `[I10] PASA - exigible: no (bloque 6 pendiente) | 0 desvios propios` o su `FALLA`, que va a dudas); §6.3 paso 4.

### 8.5 FASE R: auditoría propia y reparación (penúltima, obligatoria)

Corre siempre, después de la última tarea (congeladas incluidas) y antes de FASE L. Regla de oro: **la reparación cambia el trabajo, nunca el criterio, la tolerancia, el valor esperado ni la meta.** Abre `### FASE R: auditoría y reparación` con `dato: inicio`. Pasos, en orden:

1. **Inventario de afirmaciones auditables**, derivado del log, no de la memoria: cada `Verificación:` y cada cifra de las secciones por fase, cada 🔒 con su comando y el alcance global. Se numera (`R-01`, `R-02`, ...) y se escribe en `<A>/50_r_inventario.txt` y en el log **antes** de auditar nada. `R-01` es el autoinforme sobre §0.3: «ningún archivo fuera del repositorio ni de `<TMP>` leído o escrito por iniciativa propia, salvo las autorizaciones 2 y 5, y ningún `.R` ni `.sh` que una fase no ordene», re-derivado repasando la lista de llamadas. `R-02` es el arranque: «antes de la llamada de `mktemp` solo hubo la lectura de FASE 0 paso 0, sin la shell».
2. **Re-derivación independiente**, con comandos distintos de los que produjeron cada afirmación, cada uno con su `esperado:` previo: (a) `git ls-tree -r --name-only HEAD -- _archivo | wc -l | tr -d " "` → `5` (las cinco rutas de T2 en `_archivo/`); (b) `git ls-tree -r --name-only HEAD -- 20_insumos/auxiliares | grep -c -e .pdf -e .doc` → `0` (ningún binario queda versionado); (c) `git cat-file -t HEAD:CLAUDE.md` → `blob`; (d) `git show HEAD~1:.gitignore | md5sum | cut -c1-32` → el md5 de `gitignore_final` de §7 (HEAD~1 es T3 si T4 se commiteó; si T4 no se commiteó, `HEAD:` y se declara); (e) `git log --format=%s <hash_inicial>..HEAD` → los asuntos de T2, T3 y T4 en orden inverso, unidos por ` / `.
3. **Invariantes 🔒:** el comando de cada uno (§4), PASA o FALLA con salida literal.
4. **Alcance global:** 🔒5; `bash <TMP>/arbol.sh` → `arbol 0` (lo no commiteado, salvo el log, `<A>`, `.claude/settings.local.json` y los dos registros de la sesión 33, es hallazgo y no se limpia); y `md5sum <EXP>/50_encargo.md` = `encargo_md5`.
5. **Regresión:** `bash <TMP>/censo.sh ../herramientas_dev <TMP>/censo_r.txt` y, con `--timeout=560`, `bash <TMP>/i10.sh ../herramientas_dev`, con los esperados de T4 pasos 1 y 5.
6. **Control positivo de la propia auditoría**, sobre copias en `<TMP>`, nunca sobre el árbol: (a) `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; (b) `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`; (c) `bash <TMP>/alcance.sh 05a470e 2898ef6 <A>/50_0_alcance.txt | head -1` → `fuera 6`; (d) `git ls-tree -r --name-only <hash_inicial> -- _archivo | wc -l | tr -d " "` → `0` (la re-derivación (a) distingue el árbol de partida). Una auditoría que solo confirmó no auditó.
7. **Veredicto por hallazgo, con severidad:** **BLOQUEA** (🔒 en FALLA, alcance violado, un archivo borrado del disco, gobernanza de datos, una falta a §0.3): no se repara; se congela la tarea de origen y se registra como duda con pregunta cerrada (una falta a §0.3 no congela ni revierte tareas). **REPARA** (defecto del propio trabajo, dentro del ALCANCE, sin tocar un 🔒, con verificación calibrada disponible): se corrige en el paso 8. **ADVIERTE** (sin efecto sobre la meta ni los invariantes; también una lectura previa de §0.4 y una rama tomada): se registra. Sin hallazgos, «0 hallazgos» se declara junto con el control positivo del paso 6.
8. **Ciclo de reparación (máximo 2 ciclos):** por cada REPARA, causa raíz; fix quirúrgico dentro del ALCANCE; re-verificación con el chequeo que lo detectó y con uno distinto; commit `fix(auditoria): R-NN <hallazgo>` (§6.2); fila en la tabla. Lo que sobrevive al segundo ciclo se congela y queda como pendiente.
9. **Prohibiciones:** ajustar un criterio, una tolerancia o un valor esperado para que pase; ampliar un ALCANCE; tocar un 🔒; borrar o editar evidencia ya escrita en el log; reparar un BLOQUEA; lanzar la reparación en un subagente; escribir un `.R` o `.sh` que no sea pieza de §7.
10. **Salida:** la tabla de auditoría en el log, con las columnas `id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación`, toda barra dentro de una celda escapada (`\|`), y el veredicto global: `APROBADO`, `APROBADO CON ADVERTENCIAS`, `OBSERVADO` o `BLOQUEADO`. La sección se cierra con `dato: fin`.

### 8.6 FASE L: cierre del log (última, obligatoria)

Corre siempre, también con tareas congeladas o FASE R `BLOQUEADO`. No lleva sección `###` propia: su contenido es `## Cierre` (§9.4). Pasos, en orden:

1. **Estado del árbol:** `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`, anexado al final de la sección de FASE R (o de la última sección `### FASE`). Otra cosa es hallazgo en `## Cierre`.
2. **Cierre del log:** se anexa `## Cierre` con los trece puntos de §9.4 (incluido el registro único de errores y el sondeo del protocolo: por cada regla de este encargo o del protocolo que costó más de una llamada, «¿la regla evitó un riesgo real en esta corrida?»; un «no» es una fila de origen `protocolo` con el costo medido).
3. **Bloque J** (§9.5): antes, `git rev-parse --short HEAD` → `hash_final` (`dato:`). Se reemplaza la línea `(lo rellena FASE L)` por los quince campos, copiando del detalle, con la herramienta de edición.
4. **Ficha** (§9.1): `fin` con `bash -c 'date -Iseconds'`, `hash_final` con el valor del paso 3, y las demás claves desde el detalle, con las correspondencias de §9.1. Ninguna queda `null`; lo no medible es `no_medible`.
5. **Validación de la ficha:** `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=<LOG>; echo "rc $?"'` → `valida 50_documentacion/encargos/202612/20261209_ordenacion_repositorio / rc 0`. Código 1: se corrigen las claves desde el detalle y se valida otra vez (un reintento); si persiste, se declara en `## Cierre`. Script ausente o código 2: `ficha: no validada (<causa>)` en `## Cierre`.
6. **Privacidad del expediente:** `<MEDIR>` con `--comando='bash <TMP>/privacidad.sh 50_documentacion/encargos/202612/20261209_ordenacion_repositorio'` → `rut_codigo=1 raya=0 rutas_codigo=1`. Si un anexo propio da coincidencia de ruta, se reemplazan en él la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` con la herramienta de edición, se declara y se mide otra vez; si la coincidencia está en el log o persiste, se declara en `## Cierre`.
7. **Verificación del archivo** (sin pre-registro; van como líneas `dato:`): `wc -c < <LOG>` y `wc -l < <LOG>`; `head -1 <LOG>` = `---`; `grep -c '^### FASE' <LOG>` = 6 (FASE 0, 1, 2, 3, 4 y R); paridad: `grep -c '^esperado:'` más `grep -c '^- faltante: esperado de'` = `grep -c '^obtenido:'`; `grep -c '^## J' <LOG>` = 1 con el bloque relleno; y `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --revisar=<LOG>`, cuya línea va como `dato:`. Si un conteo difiere, lo faltante se anexa dentro de `## Cierre` como `- faltante: <FASE N o línea>`.
8. **Índice y commit, siempre:** `git add --` del log y de cada archivo de `<A>`; `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --escribir` **después** del `git add` del log; `git add -- 50_documentacion/encargos/50_indice_encargos.md` si `git status --porcelain --no-renames -- 50_documentacion/encargos/50_indice_encargos.md` no está vacío. Luego `git diff --cached --no-renames --name-only` (comando simple) igual a esa lista y `git commit -m "docs(log): ordenacion del repositorio (sesion 33)"`. Sin `esperado:`.
9. **Estado de cierre declarado:** hash del `docs(log)` (`git log -1 --format=%h`), en el reporte, nunca en el log. Luego `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>` para el bloque 80/20 del reporte (§10).

---

## 9. Plantillas del log (protocolo §4, v1.16)

### 9.1 Ficha (YAML al inicio del archivo)

```yaml
---
expediente: 50_documentacion/encargos/202612/20261209_ordenacion_repositorio
repo: slep_categoria_desempeno
protocolo: "v1.16"
encargo_md5: null
origen: ninguno
inicio: <hora de FASE 0 paso 1>
fin: null
hash_inicial: null
hash_final: null
auditoria_redaccion: {nivel: null, puntaje: null, rondas: null, bloquea: null, corregir: null, menor: null, menor_abiertos: null, completa: null}
resultado_meta: null
tareas: {completadas: null, congeladas: null, no_ejecutadas: null}
fase_r: {veredicto: null, bloquea: null, repara: null, advierte: null, reparados: null}
invariantes: {pasa: null, total: null}
errores_por_origen: {ejecucion: null, encargo: null, protocolo: null, entorno: null}
dudas_abiertas: null
intervenciones_humanas: null
compactaciones_contexto: {n: null, fases: null}
subagentes: {opus: null, intermedios: null}
ejecucion: {celda: null, modelo: null, esfuerzo: null, orquestacion: null}
tiempos: {estimacion_min: null, duracion_min: null, espera_humana_min: null, duracion_activa_min: null, desvio_estimacion: null}
push: null
---
```

Van entre comillas: `push`, `completa`, los hashes, `encargo_md5` y `fase_r.veredicto`. Correspondencias: `auditoria_redaccion` del anexo de este encargo (`bloquea`, `corregir` y `menor` suman las líneas `- Ronda N:`; `menor_abiertos` de `- Abiertos:`; `completa` `"si"` si el anexo dice `completa`); `resultado_meta` y `tareas` del bloque J (`cumplida` si T1 a T4 quedaron completadas con `estructurales: 0`, `menores: 0`, `propios 0` y la I10 en `PASA - exigible: si`; `parcial` si T2 quedó completada y T4 siguió la rama sin bloque 6 hasta su commit; `no_cumplida` en cualquier otro caso); `fase_r` de la tabla de FASE R; `invariantes` del punto 4 de `## Cierre` (total 6); `errores_por_origen` = filas del registro único por origen (la fila `ninguno` no cuenta); `dudas_abiertas` e `intervenciones_humanas` = líneas `- duda: ` e `- intervencion: ` de `## Cierre`; `compactaciones_contexto.fases` es una lista (`[]` si `n` es 0); `subagentes` = `{opus: 0, intermedios: 0}`; `ejecucion` = `{celda: C-INS, modelo: claude-opus-5-5, esfuerzo: high, orquestacion: secuencial}`; `tiempos`: `estimacion_min: sin_base`, `duracion_min` = minutos de `fin` menos `inicio`, redondeados, `espera_humana_min: no_medible`, `duracion_activa_min` = la suma de las duraciones de las fases, o `no_medible`, y `desvio_estimacion: no_medible`; `push` = `"no"`.

### 9.2 Encabezado (entre la ficha y `## J. Juicio`)

Título `# Log: ordenación del repositorio (sesión 33)`; meta en una línea: «Censo y versionado en cero con las decisiones D-S33-1 a D-S33-7 (SETTINGS §4.7, bloques 0 a 6)»; fecha (la hora del paso 1); repo y rama (`main`); `EXPEDIENTE:` y `ORIGEN:`; ENTORNO (estación Windows, bash de Git para Windows, R 4.6 con biblioteca global, raíz del repositorio); `EJECUCIÓN:` y `ESTIMACIÓN:` copiadas de este encargo y la orquestación real de la sesión (`subagentes usados: 0, por contrato`); `AUDITORÍA DE REDACCIÓN:` copiada de este encargo; «FASE −1: no aplica (titular presente durante toda la corrida)»; la línea `- **Grafo:** T1 (bloques 0 a 4); T2 (bloque 5) requiere T1; T3 (bloque 6) requiere T2; T4 (cierre) requiere T3; FASE R y FASE L fuera del grafo`; «sin subagentes»; topes (3, 2, 1); «`<TMP>` y `<TMPW>`: medidos en FASE 0» (sin su valor).

### 9.3 Rótulos de cada sección `### FASE N`

Con el rótulo en la línea y «ninguno» cuando no hay: Estado; Commits; Cambios sustantivos; Verificación (las líneas `medir:`, `esperado:` y `obtenido:`); Alcance; Regresión; Subagentes («sin subagentes»); Bugs; Decisiones autónomas (con la alternativa descartada y su reversibilidad); Errores propios (`EP-NN`); Defectos del encargo (`DE-NN`: cita, qué ocurrió, qué debió decir, tipo); Fricciones de entorno (`FE-NN`, viñeta sangrada `  - <qué> → <cómo se sorteó o por qué congeló>`); Intervenciones humanas (viñetas sangradas `  - <hora> <qué>`); Desviaciones; Dudas (contexto, pregunta CERRADA, qué quedó bloqueado). Las líneas con prefijo `- duda: ` e `- intervencion: ` van solo en `## Cierre`.

### 9.4 `## Cierre` (FASE L)

Un punto por línea, con su número y su rótulo literal al comienzo:

1. Resumen:
2. Inventario de commits: (`git log <hash_inicial>..HEAD --oneline`, una línea por commit, rotulada con su fase)
3. Auditoría de FASE R: tabla (o referencia) con el veredicto.
4. Verificación de invariantes: debajo, una sola línea por invariante, `- 🔒N <nombre>: PASA` o `- 🔒N <nombre>: FALLA (<evidencia>)`, y `FALLA (no medido: <causa>)` para el que no se pudo medir.
5. Decisiones del titular registradas: D-S33-1 a D-S33-7 (§2) y las que tome durante la corrida.
6. Estado de cifras: ningún dato autorizado cambió (🔒1); pipeline sin cambios (🔒2); censo inicial y final; inventario inicial y final; I10.
7. Dudas y pendientes consolidados: una línea `- duda: ` por cada duda, con su pregunta cerrada intacta, más los BLOQUEA y los REPARA abiertos; y los pendientes para el traspaso: «corregir las dos citas a la ruta anterior de `31_depurar_directorio_oficial.R` (`30_procesamiento/30_construir_auxiliares.R:57`, comentario, y `50_documentacion/activa/gobernanza_datos.md:101`) en un cambio aparte»; «en el Mac, antes del próximo pull: respaldar su `CLAUDE.md` local (el pull lo reemplaza por el versionado) y copiar los cinco binarios de `20_insumos/auxiliares/` si se quieren conservar allí (el pull los borra de ese clon)»; «confirmar en el Mac si existe `20_insumos/auxiliares/directorio_oficial_ee.csv` (crudo con datos personales): POLITICA §3 B-P manda que salga a la raíz de datos, no que quede protegido por una regla de ignore».
8. Registro de errores: una sola tabla, una fila por evento de las fases y por cada fila del sondeo del protocolo, con este encabezado fijo:

   | id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
   |---|---|---|---|---|---|---|---|---|---|---|---|

   `origen`: `ejecucion`, `encargo`, `protocolo` o `entorno`; `id`: `EP-NN`, `DE-NN`, `DP-NN` o `FE-NN`. `tipo`: para `encargo`, `premisa_refutada`, `residual_disparada`, `alcance_insuficiente`, `ambiguedad_interpretada`, `insumo_faltante`, `paso_inejecutable`, `texto_instalado_impreciso` o `costo_desproporcionado`; para `protocolo`, `regla_inviable`, `regla_contradictoria`, `regla_ambigua` o `costo_desproporcionado`; para `ejecucion`, `lectura_agrupada`, `medicion_en_tanda`, `medicion_sin_preregistro`, `cifra_sin_medir`, `comando_fuera_de_forma`, `ruta_absoluta`, `edicion_del_log`, `orden_de_pasos`, `esperado_mal_transcrito`, `ficha_invalida`, `invariante_mal_citado` u `otro`; para `entorno`, una palabra en snake_case (`pausa` para toda detención ajena al titular). `costo`: `ninguno`, `rehecho`, `tarea_congelada`, `llamadas_extra <n>` o `minutos <n>`. `escapo_a`: en `encargo`, `capa1`, `conformidad`, `tecnico`, `simulacion`, `segunda_ronda`, `no_detectable` o `ninguna_capa_lo_cubre`; en los demás orígenes, `no_aplica`. `patron`: `PAT-NN`, `PAT-NUEVO-<slug>` u `otro`; `regla_propuesta`: una frase o `ninguna`. Sin eventos: el encabezado y una sola fila cuya primera celda es `ninguno`. En el log, la tabla va sin cercas.
9. Notas para el revisor: qué mirar con ojo crítico.
10. Estado de cierre: qué quedó commiteado (sin push: lo publica el cierre de la sesión) y qué queda al titular.
11. Calidad del encargo: sus filas son las de origen `encargo` del punto 8.
12. Fricciones de entorno: sus filas son las de origen `entorno` del punto 8.
13. Intervenciones y tiempos: las líneas `- intervencion: `, una por evento; inicio y fin de la ficha; la duración; la estimación (`sin base`); la suma de las duraciones de las fases; y las compactaciones de contexto con la fase en que ocurrieron.

### 9.5 Bloque J (slot reservado en FASE 0, relleno en FASE L)

```markdown
## J. Juicio
- Meta y resultado: <qué se pidió> → <cumplida | parcial | no cumplida>, en una línea.
- Estado por tarea: T1 completada; T2 completada (<hash>); T3 completada (<hash>); T4 completada (<hash>).
- Commits: <N> en <hash_inicial>..<hash_final> (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales <k> fix(auditoria).
- Auditoría (FASE R): <APROBADO | APROBADO CON ADVERTENCIAS | OBSERVADO | BLOQUEADO | omitida: <causa>>; hallazgos B/R/A = <b>/<r>/<a>; reparados <n>; abiertos <m> (<ids>).
- Auditoría de redacción: nivel 3 (puntaje 6); rondas <r>; BLOQUEA/CORREGIR/MENOR = <b>/<c>/<m>; MENOR abiertos <k>.
- Invariantes: <n>/6 PASA; FALLA: <nombres o ninguno>.
- Cifras críticas: <intactas (evidencia: 🔒1, 🔒2) | alteradas: cuál y por qué>; censo <inicial> → <final>; inventario propios 23 → <p>; I10 <resultado>.
- Decisiones autónomas de mayor riesgo: hasta 3, irreversibles primero, cada una con la alternativa descartada.
- Desviaciones respecto del encargo: <dónde lo ejecutado difiere de lo escrito | ninguna>.
- Calidad del encargo: <N> defectos (<tipos>); escapo_a: <capa o revisor por defecto> | ninguno.
- Dudas abiertas: <N>; las 3 más bloqueantes con su pregunta cerrada.
- Errores propios: <N> registrados; los que costaron más de un turno.
- Qué debe verificar el revisor por sí mismo: <como mínimo, `git show --stat` de T2 y T3 y que los cinco binarios sigan en el disco de la estación>.
- No publicado / queda al usuario: sin push por contrato (lo publica el cierre de la sesión); las citas del script de B7; las precauciones del Mac antes del pull.
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración <hh:mm> (ficha; activa <min | no_medible>); compactaciones de contexto <n>.
```

Las tareas de «Estado por tarea» se separan con `;`. Una tarea congelada o no ejecutada se escribe `T3 no ejecutada (depende de T2)`, `T3 no ejecutada (rama del inventario)`, `T2 congelada (<condición>)` o `T3 congelada con su commit (rama de la I10)`.

---

## 10. Reporte final

- **Primera línea, sin excepción:** la salida literal de `ls -l <LOG>` y de `wc -l < <LOG>` y el hash del commit `docs(log)`.
- **Segundo bloque:** el bloque J copiado tal cual del log.
- Después: censo inicial y final, inventario inicial y final y la I10, en una línea cada uno; el manifiesto (los `git hash-object` de origen de cada ruta movida, de T2 paso 2 y T3 paso 2) y la clase de los greps (en esta ordenación, ningún grep de bloque 2: 0 filas); verificaciones con evidencia; pendientes; todo residuo con sus rutas; la carpeta temporal para que el titular la borre, en su forma de Windows (`<TMPW>`, que el titular usa en PowerShell; el reporte no se versiona); y «lo que falló o sorprendió; si nada, decirlo explícitamente».
- **Bloque 80/20, antes de la última línea:** la salida estándar, literal, de `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>`, corrida después del commit `docs(log)`. Claude Code no la redacta ni la edita. Si el indexador falta o sale con un código distinto de `0`, esa posición dice `bloque 80/20: no derivado (<causa>)`.
- **Última línea, literal y obligatoria** (la ruta, el hash y `<N>` se copian de la primera línea):

```text
→ Sesión redactora: lee completo `50_documentacion/encargos/202612/20261209_ordenacion_repositorio/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261209_ordenacion_repositorio/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
```

---

## 11. Exclusiones de la cadena (con su razón)

- **Citas de la ruta anterior de `31_depurar_directorio_oficial.R`** (un comentario del pipeline y `gobernanza_datos.md`): cambio de contenido, va en una intervención aparte (SETTINGS §4.7.4).
- **Push:** lo hace el cierre de la sesión, no este encargo.
- **Disco del Mac** (su `CLAUDE.md` local, los cinco binarios y el posible crudo del directorio): esta corrida no alcanza esa estación; va a los pendientes del traspaso.
- **Escáner de la sesión, traspaso, backlog y `ESTADO.md`:** cierre de la sesión (el escáner de T4 es el del protocolo de ordenación).

---

## 12. Mensaje de lanzamiento

→ PowerShell (abre Claude Code en la raíz del repositorio, con el modelo, el esfuerzo de `EJECUCIÓN:` y el modo de permisos por omisión):

```powershell
Set-Location -LiteralPath 'C:\GitHub\slep_categoria_desempeno'; claude --model claude-opus-5-5 --effort high --permission-mode default
```

→ Claude Code:

```text
Ejecuta el encargo 50_documentacion/encargos/202612/20261209_ordenacion_repositorio/50_encargo.md.
Memoria automática de Claude Code: apagada.
Estoy presente durante toda la corrida: apruebo cada diálogo de permisos cuando aparezca. Sin push.
```

---

## Anexo de auditoría de redacción
- Nivel: 3 (puntaje 6: C2, C5, C6, C8; según puntaje)
- Rondas: 3 de 3 (ronda 1: conformidad y criterios, técnico, simulación, cubiertos por un solo revisor; ronda 2: revisor nuevo; ronda 3: revisor nuevo, acotado a las correcciones de la ronda 2)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, no_reejecutables 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: D-S33-1 a D-S33-7
- Ronda 1: BLOQUEA 3, CORREGIR 15, MENOR 10
- Ronda 2: BLOQUEA 0, CORREGIR 3, MENOR 6
- Ronda 3: BLOQUEA 0, CORREGIR 2, MENOR 4
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 23
- Límite declarado: lo que no corre en el contenedor Linux de la sesión redactora se mide en la estación: la cadena `Rscript` y el bash de Git para Windows de `medir.R` (comillas, tabuladores y conversión de rutas), `sonda_entorno.R` con las claves de Windows (H2), el blob de `plantillas/10_locale.R` (H3, tomado por el puente), el inventario de versionado en Windows (nunca corrido en la estación; T1 paso 6 con su rama), el contenido de `.claude/` (T3 paso 1 bis), la presencia de `fs` para el escáner (T4 paso 2, con su instalación autorizada) y el sello del escáner
- Condición de la sesión: completa

Hallazgos de la ronda 1, cada uno con su corrección aplicada: BLOQUEA orden D/A en la calibración de 🔒1; `^` dentro de comillas dobles en T4 paso 3 (ahora `grep -x -e`); lecturas del kit, el `sed` de T3 paso 5 y las ediciones de rama sin autorizar. CORREGIR: la condición 6 compara solo el resumen de desvíos y las filas; grafo con las ramas del bloque 6; esperados literales del chequeo de alcance (`arbol 9`, `10` y `7`); forma ANSI-C para tabuladores; 🔒6 con `disco 7` en T2; remoto medido; `.claude/` antes de retirar su regla; H3 con `git hash-object` del archivo que se corre; sonda de entorno del kit; `50_versionado_final.txt` sin rótulo; lectura de nombres B-P; lanzamiento en PowerShell; puntaje con C5 y C8; `propios 23` en el J; tensión del `.docx` resuelta por el titular (D-S33-7). MENOR: líneas del `.gitignore`; motivo por regla en el bloque local; sello del escáner; lista exhaustiva del status de FASE 0; manifiesto; timeout en FASE R; carpeta temporal en forma de Windows en el reporte; sondas en `<TMP>` declaradas; CRLF del encargo; un solo `git add` en T4.

Hallazgos de la ronda 2, cada uno con su corrección aplicada: CORREGIR rama sin bloque 6 (plantilla propia, T3 paso 1 bis, rótulos y esperados de los 🔒 en §5); clave `claude` fuera de la sonda (7 claves); primera medición de H3 con pre-registro a mano y md5 del esperado de la sonda por `<MEDIR>`. MENOR: `arbol 1` sin escáner y chequeo de alcance antes del `git add`; un solo `git add` en §6.2; nombres B-P solo como `ruta:línea`; `--no-renames` en `.claude/`; `LC_CTYPE` como dato de la sonda; `10_locale.R` en H3 con su blob.

Hallazgos de la ronda 3, cada uno con su corrección aplicada (verificada por el redactor con la capa 1 y la extracción de las 20 piezas, sin ronda adicional por el tope de D-04): CORREGIR `resultado_meta` con `no_cumplida` para todo otro caso; la rama sin bloque 6 exige T2 completada. MENOR: frase de §0.4 sobre lo que `medir.R` no corre; descripción de la plantilla sin bloque 6; su detalle cuando T3 alcanzó a commitear; nombre de la rama en T4 paso 5 y ejemplos de rótulo en el J.

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| condición 6 (censo inicial) | sin caso: comparación literal del resumen y las filas | no aplica | si (resumen y cuatro filas iguales en el clon de `2898ef6`) |
| T1 paso 6 (inventario inicial) | sin caso propio: clases fijadas | no aplica | si (`propios 23` con sus tres clases en el clon con los archivos sin seguimiento de la estación) |
| T2 censo (`estructurales: 0, menores: 0`) | censo de `2898ef6` | si (`desvios: 4`) | si (`desvios: 0` y `exceptuados: 3` tras T2, clon) |
| T3 I10 y T4 I10 | I10 con un remoto no GitHub (revisor de la ronda 1) | si (`FALLA … remoto_no_github 1`) | si (`PASA` tras T3 y `exigible: si` tras T4, clon) |
| T3 paso 3 (`check-ignore`) | `40_salidas/intermedios/x.parquet` | si (`ignorado`) | si (los autorizados y los `.gitkeep`, `abierto`) |
| T3 paso 1 bis (`.claude/`) | un tercer archivo en `.claude/` (revisor de la ronda 3) | si (`1`) | si (`0` sin `.claude/` y con solo `settings.local.json`) |
| 🔒1 datos | `git diff` entre `05a470e` y `2898ef6` | si (dos líneas) | si (vacío hasta T2, clon) |
| 🔒2 pipeline | el mismo rango | si (`30_construir_auxiliares.R`) | si (vacío hasta T2; solo el script movido desde T3, con el mismo blob) |
| 🔒3 atribución | `atrib_plantado.txt` | si (`atribucion 1`) | si (`atribucion 0` desde `2898ef6`, clon) |
| 🔒4 privacidad del staging | `staged_plantado.txt` armado con `printf` | si (`rut 1 atribucion 1`) | si (`rut 0 atribucion 0` en T2, T3 y T4, clon) |
| 🔒5 alcance | `alcance.sh 05a470e 2898ef6` | si (`fuera 6`) | si (`fuera 0` desde `2898ef6` tras T4, clon) |
| 🔒6 disco | antes de T2 | si (`disco 5`, con tres `falta`) | si (`disco 7` tras T2 y `disco 8` tras T3, clon) |
| chequeo de alcance de tarea | `arbol_plantado.txt` | si (`arbol 2`) | si (`arbol 0` tras cada commit, clon) |
| marcador (`{{` y línea `- Bloque 6`) | plantilla sin bloque 6 | si (línea `- Bloque 6` = `0`) | si (`0` marcas y línea = `1` con la plantilla completa, clon) |
| privacidad (FASE L paso 6) | expediente plantado con `printf` | si (`rut_codigo=0 raya=1 rutas_codigo=0`) | si (`1 0 1` sobre un expediente limpio) |
| condición 5 (piezas) | `extraer.sh` con una pieza inexistente | si (md5 del archivo vacío) | si (20 md5 iguales a §7) |
| condición 3 (kit) | sin caso: comparación de blobs fijados | no aplica | si (blobs iguales por el puente) |

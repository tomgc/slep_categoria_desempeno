# Encargo: Categoría de Desempeño 2026 de Costa Central con año vigente por territorio (sesión 34)

> Patrón: `encargos_autonomos/encargo_autonomo_claude_code_v1.md` (v1.16) del
> kit `herramientas_dev`. Este encargo transcribe lo que Claude Code necesita del
> patrón (arranque, ficha, bloque J, FASE R, FASE L y reporte): no hace falta
> abrirlo. Léelo completo con la herramienta de lectura, en tramos de 200 líneas
> con `offset` y `limit`, hasta el anexo de auditoría, antes de la llamada de
> `mktemp` (§8.0 paso 1). Redactado por el asistente de análisis en la sesión 34
> (2026-12-10), sobre `main` en `ce65caa`, igual a `origin/main`.
> Destino: `50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md`.

```text
EXPEDIENTE: 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central; ORIGEN: ninguno
EJECUCIÓN: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0
ESTIMACIÓN: sin base (n < 5)
AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 5: C1, C2, C8); anexo al final
```

---

## 0. Encabezado de contrato

- **Meta:** publicar en el motor la Categoría de Desempeño 2026 de los establecimientos del SLEP Costa Central con **año vigente por territorio** (decisión D-S33-9, opción A de la sesión 34): 2026 es el año vigente en el SLEP Costa Central y en sus establecimientos; en comunas, regiones, el país y los demás SLEP sigue 2019, y el sitio muestra un aviso de cobertura parcial. Las cifras 2016-2019 y el payload del resto del país quedan idénticos. Tres commits de trabajo (código del motor, insumos 2026 versionados y motor regenerado), sin push: lo publica el titular después de la evaluación (fuente: D-S33-9 y la decisión de la sesión 34, §2; código redactado y simulado por la sesión redactora, §1).
- **Modo y disciplina:** modo autónomo, todo en este turno. Subagentes: **no se admiten** (`Subagentes: 0` en cada tarea; tampoco los que la herramienta lance por su cuenta para revisar su trabajo). Si la sesión quedó en `ultracode`, el encargo manda: 0 subagentes, y el encabezado del log lo declara.
- **Abreviaturas.** `<EXP>` es `50_documentacion/encargos/202612/20261210_categoria_2026_costa_central`; `<A>` es `<EXP>/anexos`; `<LOG>` es `<EXP>/50_log.md`; `<KIT>` es `../herramientas_dev`, el kit, hermano del repositorio en la estación; `<TMP>` es la carpeta que crea `mktemp -d -p /tmp` en FASE 0 paso 1, en su forma de Git Bash (`/tmp/tmp.<sufijo>`), que es la que va en los comandos; `<TMPW>` es la misma carpeta en la forma que imprime `cygpath -m`, la que usan las herramientas de lectura, escritura y edición; `<H0>` es `ce65caa`, el `HEAD` de partida. `<TMPW>` lleva la carpeta personal del titular: **nunca** se escribe en el log ni en `<A>`.
- **MEDIR.** Toda medición con valor esperado, desde que existe el log (FASE 0 paso 4), corre con
  `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --log=<LOG> --esperado='<esperado>' --comando='<comando>'`,
  que escribe `medir:`, `esperado:` y `obtenido:` en ese orden, corre el comando con el bash de Git para Windows desde la raíz y devuelve su código (forma `<MEDIR>`). Las corridas largas (instalación de Babel, pipeline, pruebas) agregan `--timeout=560`, y la herramienta de shell se llama con un plazo de 600000 ms. Ningún `--comando` de este encargo lleva comillas dobles internas con `|` o `^`.
- **Un esperado literal por medición, de 20 líneas o menos.** `medir.R` manda a un anexo toda salida de más de 20 líneas y entonces su `obtenido:` no puede coincidir: ninguna medición de este encargo con esperado literal pasa de 20 líneas.
- **Esperado literal, sin alternativas.** Cada `esperado:` es una sola salida literal. Donde el encargo prevé otra salida legítima, la nombra junto a la medición como **rama**: el ejecutor no reescribe el esperado; deja el `obtenido:` como salió, anota en un `dato:` qué rama aplica y sigue la regla de la rama.

### 0.1 Contrato de entorno

1. **ENTORNO:** Claude Code en la estación Windows del titular (`estacion_windows`), con la herramienta de shell en el bash de Git para Windows, lanzado con el directorio de trabajo en la raíz del repositorio `slep_categoria_desempeno` (se comprueba en FASE 0 paso 1) y con `claude --model claude-opus-5-5 --effort high --permission-mode default` (§12). R es 4.6 con la **biblioteca global** del usuario: todo `Rscript` de este encargo lleva `--no-init-file` (el `.Rprofile` del repositorio activa renv, cuya biblioteca no está restaurada en esta estación). Node y npx están en el `PATH` (H5). **Presencia del titular:** presente de punta a punta; aprueba cada diálogo de permisos; por eso no hay FASE −1. **Red:** solo la instalación de Babel en `<TMP>` (autorización 4). Sin `git fetch` y sin push. Todo bloque de más de una línea va en un `.sh` de §7; `bash -c '...'` queda para un comando de una línea; nunca un heredoc. **Archivos que escribe la herramienta de escritura en Windows:** pueden salir con CRLF; por eso todo archivo que se instala en el repositorio llega por los parches de §7 (extraídos con `extraer.sh`, con LF) y se verifica por md5.
2. **INSUMOS:** este archivo; el repositorio en `<H0>`; los dos insumos `20_insumos/cdb_2026.xlsx` y `20_insumos/cdm_2026.xlsx` del disco (sin seguimiento, ignorados por `.gitignore:31`); las piezas de §7, extraídas de este encargo en FASE 0 paso 5; del kit, `encargos_autonomos/medir.R`, `encargos_autonomos/sonda_entorno.R`, `encargos_autonomos/98_indexar_encargos.R` y `plantillas/10_locale.R` (este último lo ejecutan `medir.R` y `sonda_entorno.R` por su cuenta), con sus blobs fijados en H3 (§3); los paquetes `@babel/cli`, `@babel/core` y `@babel/preset-react` 8.1.5 del registro de npm (autorización 4). Nada más.
3. **POSICIÓN:** todo comando se escribe desde la raíz del repositorio, sin `cd` (las variables de shell no persisten entre llamadas; las rutas de `<TMP>` se escriben completas con su valor), salvo el `cd` que `babel.sh` hace en su subshell. Toda variable de entorno de la que dependa una compuerta se mide dentro de R. Las horas se miden con `date -Iseconds`. Todo `git status` y `git diff` lleva `--no-renames`.
4. **EXPEDIENTE:** `<EXP>`. El log es `<LOG>`; las salidas largas van a `<A>`. El log y `<A>` están en el ALCANCE de toda tarea; `<EXP>/50_encargo.md` no está en el de ninguna (se commitea en FASE 0 y no se edita).
5. **ALCANCE:** por tarea, en §5. Lo no listado no se toca.
6. **PRUEBAS:** el arnés del proyecto: `tests/auditar_cifras.R` (familias F1 a F4, caché contra recálculo) y `tests/spot_check_publicado.R` (celdas ancla del HTML publicado), los dos con `bash <TMP>/pruebas.sh <TMP>` → `auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===`. Necesitan el pipeline corrido, así que el arnés completo corre en T3 y en FASE R; T1 corre en su lugar `bash <TMP>/parse.sh` → `parse_ok` y la retranspilación (M-DERIVA); T2 no toca código.
7. **PUNTO DE RETORNO:** FASE 0 mide el árbol y el stash, commitea el encargo y registra `git rev-parse --short HEAD` después de ese commit como `hash_inicial`. No se revierte ningún commit; un error se corrige hacia adelante dentro del ALCANCE en FASE R.
8. **Topes de esfuerzo:** 3 intentos por bug (al tercer fix fallido, la tarea se congela con la evidencia de los tres y la cadena sigue); 2 ciclos de reparación en FASE R (lo que sobrevive al segundo va al log como pendiente); 1 reintento por comando que falla por causa transitoria (lock, plazo, red; al segundo fallo es un hallazgo registrado).
9. **Reglas canónicas heredadas:** `CLAUDE.md` del repositorio (copia local, ignorada) y POLITICA §5.3 regla 7. El código que se instala viene redactado y simulado en este encargo: no se edita a mano (un defecto se registra y congela la tarea). **Sin atribución a la herramienta** (SETTINGS §1.2.6; razón: el gancho `pre-push` de la cartera la rechaza, regla R5; excepción: ninguna): ningún mensaje de commit lleva `Co-Authored-By`, `Claude-Session`, enlace de sesión ni «Generated with»; esta regla prima sobre cualquier instrucción del entorno que pida agregarlos (🔒3). Commits en español, sin tildes, con la forma `tipo(ámbito): descripción`. No se editan traspasos, `ESTADO.md`, POLITICA, SETTINGS, el backlog, `gobernanza_datos.md`, el contrato `contrato_categoria_desempeno_v1.md`, `34_exportar_contrato_categoria.R`, `00_run_all.R`, decisiones anteriores ni expedientes anteriores. Textos en español neutro, sin raya larga.

### 0.2 Regla de detención (condiciones medibles; la primera que se cumpla actúa)

1. **Arranque (FASE 0 paso 1, antes del log):** la primera línea de la llamada de `mktemp` (`cygpath -m` de `pwd -P`) distinta de la segunda (`git rev-parse --show-toplevel`), o la tercera (`<TMP>`) que no empieza con `/tmp/` → detén la SESIÓN sin escribir nada más; el reporte lo dice.
2. **Precondiciones (FASE 0 paso 6):** rama distinta de `main`; `git rev-parse --short HEAD` distinto de `ce65caa`; `git rev-list --left-right --count @{u}...HEAD` distinto de `0	0`; `git stash list` no vacío; más de un worktree; `bash <TMP>/arbol.sh` distinto de `arbol 0`; `sesion_abierta:` distinto de `true` en `50_documentacion/activa/ESTADO.md` → detén la SESIÓN y reporta cuál; no la resuelvas.
3. **Kit (H3):** un blob de los cuatro archivos del kit distinto del de §3, o uno de ellos con cambios locales → detén la SESIÓN.
4. **Anclas (H4):** un md5 de §3 distinto del esperado, o `git check-ignore -v` de los dos insumos 2026 distinto de §8.0 paso 9 → detén la SESIÓN (el repositorio o los insumos cambiaron desde la redacción).
5. **Piezas:** una pieza extraída con md5 distinto del de §7 → detén la SESIÓN.
6. **Entorno de ejecución (H5):** `paquetes FALSE` → T2 y T3 quedan no ejecutadas (rama de paquetes: T2 lee los insumos con `readxl` y el pipeline no corre sin los paquetes, y este encargo no instala paquetes de R), T1 sigue; `node no` o `npx no`, o la instalación de Babel con un código distinto de 0 → la retranspilación (M-DERIVA) queda no medida, es ADVIERTE en FASE R y la cadena sigue (rama de Babel).
7. **Parche:** `git apply --check` de un parche con código distinto de 0 → congela esa tarea y sus descendientes (no se aplica a mano ni por otra vía).
8. **Invariante:** un 🔒 en FALLA al cierre de una fase → congela la tarea de esa fase y sus descendientes; si se midió después del commit, la tarea queda congelada con su commit (no se revierte) y sus archivos modificados se anotan como `residuo:`.
9. **Denegación:** el titular rechaza un diálogo de un comando autorizado → congela la tarea en curso y sus descendientes, con la cita literal en la sección de la fase; sin reintentar por otra vía.
10. **md5 del encargo:** `md5sum <EXP>/50_encargo.md` distinto de `encargo_md5` al cerrar una fase → congela esa tarea y sus descendientes.
11. **Sesión detenida con el log ya creado:** la tarea en curso queda congelada; las tareas sin ejecutar abren igual su sección con `Estado: no ejecutada (sesión detenida: condición N)`. FASE R se omite y el bloque J lo declara como `omitida: condición N` (también en `fase_r.veredicto`). FASE L corre siempre, y su paso 7 espera las secciones que existan más una línea `- faltante: FASE R (omitida: condición N)`. Si la sesión se detuvo antes del commit `docs(encargo)`, FASE L corre los pasos 1 a 7 y no hace commit: el log queda sin seguimiento y se declara en el reporte; lo que necesita `hash_inicial` se anota `no_medible`.
12. **Residual:** cualquier estado, conteo o resultado no enumerado en este encargo → congela ESTA tarea, regístrala como duda (contexto en una línea, pregunta CERRADA, qué quedó bloqueado) y sigue con la próxima tarea independiente. Fuera de una tarea: en FASE 0, detén la SESIÓN; en FASE R y FASE L, se registra como duda y la fase sigue. **Residuo de una tarea congelada:** sus archivos sin commitear se dejan como están, se anotan como `residuo:` y no se limpian.

### 0.3 Autorizaciones (lista cerrada)

1. `mktemp -d -p /tmp` (una vez, FASE 0 paso 1); `mkdir -p <A>`; el testigo de FASE 0 paso 3; extraer las piezas de este encargo con el `sed` de FASE 0 paso 5 y con `bash <TMP>/extraer.sh`, hacia `<TMP>` y `<A>`; escribir con la herramienta de escritura en `<TMPW>` los archivos plantados de H6 (`atrib_plantado.txt`, `arbol_plantado.txt`) y con los `printf` y el `sed` de H6 `staged_plantado.txt`, `xlsx_plantado.csv`, `senal_plantado.jsx` y el expediente plantado de `privacidad.sh`.
2. Correr con `bash` las piezas `.sh` de `<TMP>`, y con `Rscript --no-init-file` las piezas `.R` de `<TMP>` (por medio de sus `.sh`), los cuatro archivos del kit nombrados en §0.1 punto 2 (`98_indexar_encargos.R` con `--validar=<LOG>`, `--escribir` y `--resumen=<LOG>`), `00_run_all.R` (por medio de `pipeline.sh`, T3) y los dos archivos de `tests/` (por medio de `pruebas.sh`, T3 y FASE R). Son lo único fuera del repositorio y de `<TMP>` que se lee o se corre; `git -C ../herramientas_dev hash-object` y `status` (H3) solo leen.
3. `git show <ref>:<ruta> > <TMP>/<archivo>` de exactamente tres casos: `<hash_inicial>:docs/index.html` a `<TMP>/ref.html` (T3 paso 1) y `<hash_inicial>:30_procesamiento/33_app.jsx` a `<TMP>/app_viejo.jsx` (T1 paso 5), y `HEAD:docs/index.html` a `<TMP>/publicado.html` (FASE R paso 2).
4. **Instalación de Babel en `<TMP>` (H5):** `bash <TMP>/babel.sh <TMP>` por `<MEDIR>`, una vez (más un reintento por causa transitoria): crea `<TMP>/babel` con un `package.json` propio (`{}`), corre ahí `npm install --prefix . --no-audit --no-fund @babel/cli@8.1.5 @babel/core@8.1.5 @babel/preset-react@8.1.5` con su salida en `<TMP>/npm.txt` y copia `babel.config.json` (el manifiesto propio y `--prefix` impiden que npm escriba en una carpeta superior de `<TMP>` que tenga `package.json` o `node_modules`). Razón: la retranspilación de `33_app.jsx` (M-DERIVA) verifica que el template instalado sea el que deriva de la fuente; Babel 8.1.5 es la versión con que la sesión redactora la midió. Excepción: ninguna otra instalación (ni de paquetes de R, ni global).
5. En T1: `git apply <TMP>/motor.patch`, solo después de `git apply --check` con código 0. En T2: `git apply <TMP>/datos.patch`, ídem.
6. En T3: `bash <TMP>/pipeline.sh <TMP>`, que corre `run_all()` (pasos 30 a 33): reescribe los parquet ignorados de `40_salidas/`, `40_salidas/motor_categoria.html` (ignorado) y `docs/index.html`; y `bash <TMP>/pruebas.sh <TMP>`, que escribe los reportes ignorados de `tests/reportes/`.
7. Todo commit con la forma de §6.2, en `main`: `docs(encargo)` (FASE 0), uno por T1, T2 y T3, los `fix(auditoria)` de FASE R y el `docs(log)` de FASE L.
8. Crear el log con la herramienta de escritura; anexarle líneas con la herramienta de edición o con `medir.R`; reemplazar con la herramienta de edición las claves `null` de la ficha y la línea `(lo rellena FASE L)` del bloque J. Ninguna otra edición de texto ya escrito, salvo una edición de rama: reemplazar la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` en un anexo propio en FASE L paso 6. Además: escribir `<A>/50_r_inventario.txt` (FASE R paso 1) y los anexos que cada fase ordena.

**Nada más.** Cada prohibición, con su razón y su excepción:

- ningún `rm`, `rmdir`, `unlink` ni `git rm`, tampoco dentro de `bash -c` ni de un `.sh` (razón: nada se borra; excepción: ninguna); `<TMP>` queda al terminar y el reporte lista su ruta para que el titular la borre;
- ningún `--force`, `--no-verify`, `revert`, `reset`, `restore`, `checkout --`, `stash` (salvo `git stash list`), `commit --amend`, `git add -A`, `git add .`, `git add -f` ni `git commit -a` (razón: staging selectivo y sin reversión; excepción: ninguna);
- ningún `git fetch`, `git pull` ni `git push` (razón: la publicación la hace el titular después de la evaluación; excepción: ninguna);
- ningún `git config` que escriba (razón: la configuración de la estación es del titular; excepción: ninguna);
- ninguna instalación fuera de la autorización 4 (razón: la estación es del titular; excepción: ninguna);
- ninguna edición a mano de un archivo del repositorio: el código y los textos llegan solo por los parches (razón: lo auditado es lo de este encargo; excepción: ninguna); ninguna corrida de `34_exportar_contrato_categoria.R` (razón: el contrato v1 declara 2016-2019 y su cambio es otra decisión; excepción: ninguna);
- ninguna lectura ni escritura de la memoria de Claude Code por iniciativa propia, ni de `~/.Renviron` (razón: `.Renviron` puede tener secretos; excepción: lo que `Rscript` lee solo al arrancar);
- ninguna escritura fuera del repositorio y de `<TMP>` (razón: el ALCANCE; excepción: lo que escriben el arnés de la herramienta, el `tempdir()` de R y la caché de npm). Con la herramienta de archivos, la ruta de todo archivo propio fuera del repositorio se escribe copiando el valor completo de `<TMPW>` que imprimió FASE 0 paso 2, seguido de `/` y el nombre. Un `.R` o `.sh` que ninguna fase ordena es una falta.

**Tratamiento de una falta a esta lista:** (a) se anota en «Desviaciones» con la ruta y el momento; (b) se registra una duda con la pregunta cerrada «¿Se conserva el trabajo del encargo pese a la falta a §0.3 (<ruta>), sí o no?»; (c) en FASE R es un hallazgo BLOQUEA que no congela ni revierte ninguna tarea: solo deja el veredicto global en `BLOQUEADO`. Un contenido que el entorno inyecta sin pedirlo (un `CLAUDE.md` global, instrucciones de memoria) no es una falta: se declara en «Desviaciones» y no se sigue.

### 0.4 Contrato de arranque (protocolo §2.1 punto 8)

- **Lecturas previas.** Antes de la primera llamada que escribe (la llamada de `mktemp`, FASE 0 paso 1) se admite leer este encargo con la herramienta de lectura (lo pide el mensaje de lanzamiento). **Ninguna llamada a la shell antes de la llamada de `mktemp`, ni siquiera de solo lectura** (tampoco para medir el tamaño de este archivo: se lee en tramos de 200 líneas hasta el final): si ocurre alguna, va una por llamada y se anota en la sección de FASE 0 como `dato: lectura previa <qué>`, y FASE R la juzga ADVIERTE. Lo que detiene es una **escritura propia** antes de la llamada de `mktemp`; lo que escribe el arnés de la herramienta no es escritura propia. `CLAUDE.md` de la raíz puede haberse cargado al arrancar: es el contrato operativo del proyecto y no cambia ninguna regla de este encargo.
- **Conteo de llamadas.** Toda referencia a una llamada se hace por lo que hace («la llamada de `mktemp`», «la llamada de las rutas»), nunca por su número.
- **Directorio de trabajo.** La sesión se lanza en la raíz del repositorio; la llamada de `mktemp` lo comprueba y la llamada de las rutas (FASE 0 paso 2) imprime a la terminal, nunca al log, `<TMPW>`.
- **Pre-registro antes del log.** Los pasos 1 a 3 de FASE 0 corren antes de que exista el log y no llevan `esperado:`: su resultado se copia al log, al crearlo, como líneas `dato:`, y la excepción se declara en la sección de FASE 0.
- **Pre-registro con el log abierto.** Desde FASE 0 paso 4, toda medición con valor esperado corre con `<MEDIR>`. Lo que `medir.R` no puede correr en este encargo son los commits, los `git apply` y la primera medición de H3 (segunda excepción, abajo). Un commit lleva su `esperado:` en una **edición del log distinta y anterior a la llamada que corre el comando**, nunca en la misma tanda. La forma: la edición escribe `comando: <el git commit literal>` y `esperado: [main <hash>] <asunto>` (con el texto `<hash>`), y el `obtenido:` se anexa después con la marca `(escrito después: <fase>)`; `medir.R --revisar` los cuenta como `sin_medir`, y es la excepción declarada de este encargo; la segunda excepción, con la misma forma y la marca `(escrito después: FASE 0)`, es la primera medición de H3 en FASE 0 paso 4, que verifica `medir.R` antes de usarlo. Los `git apply` (sin `--check`) no llevan `esperado:`: su efecto lo mide el `<MEDIR>` de `anclas.sh` que los sigue. **Un `<MEDIR>` por tanda, nunca dos en paralelo**, y ninguna edición del log en la tanda de un `<MEDIR>`; la edición con el esperado de un commit y el commit van en llamadas sucesivas, nunca en la misma tanda. Antes de cada edición del log, la herramienta de lectura lo vuelve a leer desde un `offset` que cubra el final.
- **Testigo de permisos.** La primera escritura con la herramienta de archivos es `<TMPW>/00_testigo.txt` (FASE 0 paso 3), escrito, leído y editado con las herramientas. Si el titular aprueba un comando con «no volver a preguntar en este proyecto», la herramienta escribe `.claude/settings.local.json` en la raíz: es escritura del arnés, la ignora el `.gitignore` común y `arbol.sh` la filtra; no se commitea y se declara en «Desviaciones».
- **Esperas.** Ninguna espera suelta.
- **Memoria y búsquedas.** El titular lanza con la memoria automática de Claude Code apagada y lo confirma con la línea literal «Memoria automática de Claude Code: apagada.» (FASE 0 paso 6 la anota). Las búsquedas en el repositorio van por `git ls-files` o `git grep`, no por las herramientas de búsqueda propias de la herramienta.
- **Shell de la herramienta.** Es el bash de Git para Windows: los argumentos con forma de ruta POSIX (`/tmp/...`) que reciben programas nativos (`Rscript`, `git`) los convierte la shell a la forma de Windows; por eso los comandos usan `<TMP>` y las herramientas de archivos `<TMPW>`. Un código de salida se mide dentro del comando (`echo "rc $?"`). `grep -c` imprime `0` con código `1` sin coincidencias, y ese código no es falla.
- **Diálogos previstos.** Los de FASE 0 (testigo, `mkdir`, escrituras en `<TMPW>`, los archivos del kit, la instalación de Babel), los `git apply` y commits de cada tarea, el pipeline y las pruebas en T3 y el indexador en FASE L. El titular los atiende; en `## Cierre` va una sola línea fija, `- intervencion: <hora al cerrar FASE 0> aprobaciones de permisos del titular (presente; conteo no observable)`, más una `- intervencion: <hora> denegación <qué>` por cada denegación y una `- intervencion: <hora> decisión <id>` por cada decisión que el titular tome durante la corrida.
- **Contradicción con una decisión de la sesión.** Las reglas de este encargo se cotejaron con D-S33-9, con la opción A y con el pipeline a cargo de Claude Code aprobados por el titular en la sesión 34, y con las instrucciones vigentes del traspaso v33 (§2).

### 0.5 Conducta del modelo (protocolo §2.14)

(a) **Bloque «Finishing work»**, citado literal y en inglés, como lo transcribe el protocolo §2.14. Desde la línea que es exactamente `# Finishing work` hasta la anterior al cierre del bloque, su md5 es `fcfb2c6fc505e520484c2df218cb03ef`, igual en el protocolo y en este encargo (fuente: `awk` y `md5sum` sobre el protocolo v1.16 del kit en `30dd8bb` y sobre el encargo `20261209_ordenacion_repositorio`, sesión redactora):

```text
# Finishing work
Please avoid stopping while you still owe work the user asked for. Be persistent and do not stop unless needed.

While status notes are welcome, as is clarifying with the user on open decisions, carry on with work that does not depend on the user's answer without unnecessary stops.

If you notice yourself inviting the user to redirect you or offering to wait, instead proceed on the next part of the task. You may meet ordinary obstacles like errors, timeouts, locked files, empty results or failing tools. Diagnose them first, and when they are not real blockers, work through them with the access you have (wait and retry, fix the request, use another tool or source) rather than stopping unnecessarily.

If someone clearly decided something is a hard blocker, such as a file marked not to be touched, access that was intentionally withheld, or a safety guardrail, leave it alone, say plainly what you found, and look for another safe way to finish the task. Stopping before the task is complete is very rarely merited, as in when the task can't move forward without user input, or where the blocker is deliberate and should not be worked past. This does not override the need for confirmation on risky or destructive actions.
```

(b) **Pasos que no requieren aprobación:** los de §0.3 puntos 1 a 8; ninguno es destructivo (los parches modifican archivos versionados, recuperables desde `<hash_inicial>`; el pipeline reescribe salidas reproducibles). Reintento admitido solo en lo que es seguro repetir: un comando de lectura, la instalación de Babel (una vez, por causa transitoria de red), el pipeline y las pruebas (una vez, por plazo) y un `git` que falló por lock (un reintento sin cambios); nunca un commit ni un `git apply` (una segunda corrida es duda). **Cautelas:** este encargo no retira ninguna; Claude Code nunca omite una cautela escrita.

**Precedencia.** Este encargo prima sobre las instrucciones globales de Claude Code en: el push (ninguno); agrupar lecturas (antes de la llamada de `mktemp`, ninguna con la shell; en las fases, una medición por `<MEDIR>`); «fallo dentro de un bloque» (se congela la tarea y se sigue, §0.2); y la atribución en los commits (ninguna, §0.1 punto 9).

(c) **Sin pedir el razonamiento:** el log registra comandos, salidas y decisiones con su alternativa descartada y su reversibilidad.

(d) **Propiedad del código y cambios quirúrgicos:** se instalan los parches de §7, se regenera el motor y nada más. Lo que la ejecución encuentre fuera de eso (un defecto del código instalado incluido) va como duda o pendiente, nunca como corrección a mano.

(e) **Bloqueos deliberados:** la regla de detención (§0.2), los 🔒 (§4), la lista cerrada (§0.3), una denegación de permisos, el contrato de arranque (§0.4), los topes de esfuerzo y un rechazo del clasificador de seguridad. Ante ellos, la «otra vía segura» es congelar la tarea y seguir con la próxima independiente; nunca otra herramienta ni otra forma del comando. El turno termina después de FASE L y del reporte (§10).

(f) **Después de una compactación de contexto:** antes del siguiente comando, la sesión relee §0.2, §0.4 y la sección de la fase en curso, y toma `hash_inicial`, `<TMP>`, `<TMPW>` y los esperados ya fijados del log, nunca de la memoria; la compactación se anota en la sección de la fase y en el punto 13 de `## Cierre`.

---

## 1. Estado de partida (premisas marcadas)

(fuente: lo que sigue.) Salvo que se diga otra, son comandos de la sesión redactora (2026-12-10) sobre la carpeta del repositorio en la estación, leída por el puente de la aplicación de escritorio en solo lectura (`GIT_OPTIONAL_LOCKS=0`), y sobre un clon de `ce65caa` en el contenedor de la sesión redactora (Linux, R 4.3.3, arrow 26.0.1, Node 22, Babel 8.1.5, con el kit en `30dd8bb`). Todas son hipótesis en el entorno de Claude Code y se miden en FASE 0 o en la tarea que las usa.

- `main` = `origin/main` = `ce65caa` (`chore(estado): abre sesion en estacion_windows`), remoto `https://github.com/tomgc/slep_categoria_desempeno.git`, `git rev-list --left-right --count @{u}...HEAD` = `0	0`, sin stash y con un worktree (fuente: `git log`, `git remote get-url`, `git rev-list`, `git stash list` y `git worktree list` por el puente; se mide en H1).
- Sin seguimiento en el árbol, fuera del expediente: `50_documentacion/andamios/20261210_errores_asistente_sesion34.md` y `50_documentacion/andamios/20261210_pendientes_sesion34.md`, los registros de la sesión redactora, que commitea el cierre de la sesión (fuente: `git status --porcelain --untracked-files=all` por el puente). `arbol.sh` los filtra por nombre; si aparece cualquier otra ruta, rige la condición 2.
- Los insumos `20_insumos/cdb_2026.xlsx` (md5 `9adf40d54b5a3766d26927a6652e084e`) y `20_insumos/cdm_2026.xlsx` (md5 `230254e9183e0a9ceb31deb2f4250b81`) están en el disco, ignorados por `.gitignore:31:*.xlsx` (fuente: `md5sum` y `git check-ignore -v` por el puente; se mide en H4). Traen 60 y 13 RBD, todos con dependencia `SLEP`, 366 y 84 celdas con el encabezado, 0 coincidencias del patrón de RUT, 0 columnas MRUN, RUN o RUT y ninguno de los seis RBD de educación especial o de adultos (fuente: `universo_xlsx.R` en el contenedor sobre copias de los dos archivos tomadas por el puente; se mide en T2 paso 1).
- La estación tiene R 4.6.2 con los 13 paquetes del pipeline en la biblioteca que ve `Rscript --no-init-file` (arrow 26.0.0), `repos` sin espejo (`@CRAN@`), Node v26.13.0 y npx 11.20.0 (fuente: salida pegada por el titular en la sesión 34; se mide en H5).
- Con el código de `<H0>`, el pipeline ya tomaría los dos insumos 2026: el bloque 1 de `31_leer_normalizar.R` lee todo `cd(b|m)_AAAA.xlsx` de `20_insumos/` y `ANIOS_*` solo exige años mínimos, y `33_generar_html.R:178` fija `anio_vigente = max(anios_disp)`; así 2026 quedaría como vigente nacional (fuente: lectura de los dos scripts, sesión redactora). Por eso T3 requiere T1.
- El código de los parches de §7 lo redactó y lo simuló la sesión redactora sobre el clon de `ce65caa` con los dos insumos: `run_all()` con código 0, 4 pasos OK y 0 avisos; `verificar_payload.R` contra `git show ce65caa:docs/index.html` → `resto identico`, `agregadas 8 2 73`, `vigente 2019`, `parcial 2026 503 Costa Central`; auditoría F1 a F4 en verde y spot-check con 8 celdas de presencia y 2 de ausencia; retranspilación del JSX igual al bloque del template (1717 líneas, 0 distintas); `senal 6` (fuente: las corridas en el contenedor, sesión redactora).
- El contenedor reproduce el payload publicado: el JSON embebido de `git show ce65caa:docs/index.html`, con la fecha normalizada, tiene el mismo SHA-256 (que empieza con `052b8ec5`) que el de `docs/index.html` del disco de la estación y que el que regenera el pipeline del contenedor sin los insumos 2026 (fuente: script de extracción en el contenedor). Que la estación (R 4.6.2, arrow 26.0.0) regenere el resto del payload idéntico es hipótesis: se mide en T3 (🔒1).
- El SLEP Costa Central es `cod_slep` `503`, con 73 RBD en `sleps_chile.parquet`; en 2026 hay 67 RBD distintos (60 de básica, de ellos 8 sin categoría por baja matrícula, y 13 de media, de ellos 1), y la básica 2026 del SLEP tiene 52 establecimientos categorizados (fuente: R sobre los parquet del pipeline en el contenedor). El aviso de cobertura dice «el SLEP Costa Central».
- Los seis RBD de educación especial (1668, 1669, 14347, 14829) y de adultos (1666, 1710) quedaron fuera de los insumos 2026 (fuente: traspaso v33, §15, filas 11 y 12).
- La columna `trayectoria_2019_2026` (D-S33-10) no tiene destino en el código del motor: `git grep` no la encuentra fuera del traspaso v33 (fuente: `grep -rn` sobre la carpeta del repositorio por el puente). Queda fuera de este encargo (§11).
- `run_all()` no corre `34_exportar_contrato_categoria.R`, que lee `categoria_rbd.parquet` (fuente: `PASOS` de `00_run_all.R` en el clon); el contrato v1 declara 2016-2019 y no se regenera aquí (§11).

## 2. Decisiones y trazabilidad

| Id | Decisión o instrucción | Fuente | Dónde se aplica |
|---|---|---|---|
| D-S33-9 | El motor admite un año vigente por territorio; 2026 vigente solo donde hay datos (SLEP Costa Central), el resto en 2019, con aviso de cobertura parcial | titular, sesión 33 | T1 (`10_configuracion.R`, `31` a `33`, `33_app.jsx`, decisión nueva) y T3 |
| Opción A | 2026 vigente en el SLEP Costa Central y en sus establecimientos; comunas, regiones y país en 2019 | titular, sesión 34 (ruta aprobada) | `aniosParcialesDe()` de `33_app.jsx` y `filtrar_cobertura()` de `32` |
| Pipeline | Claude Code corre `run_all()` dentro del encargo, con el OK del titular en el diálogo | titular, sesión 34 | T3, autorización 6 |
| Publicar Costa Central ahora | La publicación de Costa Central no espera al resto del país | titular, sesión 34 | T3 (commit de `docs/index.html`); el push lo hace el titular después de la evaluación |
| D-S33-10 | Nombre de columna `trayectoria_2019_2026` | titular, sesión 33 | sin destino en el motor (§1); fuera de alcance (§11) |
| ⚠️ v33 §12.1 | Ningún año nuevo vigente sin que el motor admita cobertura parcial | traspaso v33 | T2 y T3 requieren T1 (los insumos no se versionan sin el motor nuevo); guarda nueva del bloque 1 de `31` |
| ⚠️ v33 §12.2 | Sin educación especial ni de adultos en el universo | traspaso v33 | 🔒7 |
| ⚠️ v33 §12.3 | Comandos del titular con `Set-Location -LiteralPath` y `RENV_ACTIVATE_PROJECT=FALSE` | traspaso v33 | §12 (las dos en el comando de lanzamiento) y `--no-init-file` en todo `Rscript` |
| ✅ v33 §12.6 | Antes de mover a `_archivo/`, `git check-ignore` del destino | traspaso v33 | no aplica: el encargo no mueve nada a `_archivo/` |
| Pipelines | Solo el titular corre pipelines, salvo la decisión de esta sesión | titular, sesión 34 | autorización 6 (solo `run_all()` de T3) y prohibición de correr `34_exportar_contrato_categoria.R` |
| Agencia | No se contacta a la Agencia: la base oficial se espera | titular, sesión 33 | no aplica: el encargo no usa la red salvo npm |
| ⚠️ v33 §12.4 | Nada simulado en Linux se da por medido en Windows | traspaso v33 | §1 como hipótesis; H5, T1 a T3 miden en la estación |
| ✅ v33 §12.5 | Leer los cuatro scripts del motor antes de redactar | traspaso v33 | hecho por la sesión redactora (§1) |
| 🔒 v33 | Cifras 2016-2019 y payload del resto del país sin cambio | traspaso v33 | 🔒1 |
| 🔒 v33 | Segunda señal: alturas 7, 13, 19 y 25 px; colores sin cambio | traspaso v33 | 🔒2 |
| SETTINGS §1.2.6 | Sin atribución a la herramienta | SETTINGS 53 | §0.1 punto 9; 🔒3 |

**Decisiones del redactor (reversibles).**

1. El año vigente nacional pasa a ser una constante (`ANIO_VIGENTE_NACIONAL`, 2019) y el año parcial se declara con sus `cod_slep` (`COBERTURA_PARCIAL`), en `10_utils/10_configuracion.R`; cuando llegue la base nacional, basta con mover la constante y vaciar la lista. Alternativa descartada: deducir la cobertura de los datos (frágil ante un insumo incompleto).
2. El paso 32 descarta las celdas del año parcial que no son de un SLEP declarado: un agregado comunal, regional o nacional de 2026 contaría solo los establecimientos del SLEP. Alternativa descartada: publicarlas y ocultarlas en el cliente (quedarían en el JSON).
3. La trayectoria de cada fila usa los años de la entidad consultada: en el SLEP y en sus establecimientos, 2016 a 2019 y 2026; en el resto, 2016 a 2019. Alternativa descartada: un eje común con 2026 para todo el país (pintaría 2026 como «Sin categoría» en todos los establecimientos sin dato).
4. La comparación entre territorios usa el año vigente de cada columna y lo escribe bajo su nombre (`SLEP · 2026`, `Comuna · 2019`).
5. Los controles 6.4 y 6.5 del paso 32 cuentan como discrepancia un `NA` (antes lo hacían fallar con un error de R sin mensaje); el 6.6 nuevo detiene el paso si una celda parcial queda fuera de los SLEP declarados.
6. Las notas metodológicas corrigen «2020 y 2021 no hubo categorización»: en 2020 se repitió la categoría de 2019 (misma base de cálculo) y entre 2021 y 2025 no hubo una nueva categorización (fuente: el historial de la ficha medido en la sesión 33, andamio `20261209_pendientes_sesion33.md`).

## 3. Anclas (md5 y blobs)

En `<H0>` (fuente: `md5sum` en el clon y, para los dos insumos, `docs/index.html` y los archivos de `30_procesamiento/` y `tests/` que cambian, también por el puente; se miden en H4 con `anclas.sh`, en este orden). Un md5 distinto aplica la condición 4 de §0.2. La columna «después» es el md5 que deja cada parche (fuente: `git apply` de los parches de §7 sobre el clon de `ce65caa` y `anclas.sh`, sesión redactora).

| Archivo | md5 en `<H0>` | md5 después |
|---|---|---|
| `.gitignore` | `a7f35c4be1a66a582f9f9b97de31b1da` | `4fcc3c25aaee8ded5ee7d2abd3f39110` (T2) |
| `10_utils/10_configuracion.R` | `e426f50d6186e728706c80491841e3c6` | `e3c341e2a49b3da6bb1244dfdde9a24b` (T1) |
| `30_procesamiento/31_leer_normalizar.R` | `707fcdfdc040dd0176f77de3d2d4f116` | `8fdb075639cc85ff317807cb229fb759` (T1) |
| `30_procesamiento/32_agregar_territorial.R` | `09e297abf64bd959ec059275f13f086d` | `31b336d9dd5d6eee45e66d2966cf1ef8` (T1) |
| `30_procesamiento/33_generar_html.R` | `10e63e69293ae5122b4ffd781c539054` | `121e1251a629b48bdc331c708da40b51` (T1) |
| `30_procesamiento/33_app.jsx` | `ac828eb65b82654b9eee5c1a1c7d4f1b` | `b485008462c952f66247f417639e5d32` (T1) |
| `30_procesamiento/33_motor_template.html` | `a1b5fe268366fc3b204af94a8371dcb7` | `d300c1a3a02c2fc08e5168a1a0cc1687` (T1) |
| `tests/auditar_cifras.R` | `06838f335ccb893380908cde88ca85a0` | `9b03cc03995e832162aacc686686e07b` (T1) |
| `tests/auditar_cifras_helpers.R` | `485ca505db06bdfbd234931810d08250` | `94f894ed4d0c392b9fb2fa750ebb22dc` (T1) |
| `tests/spot_check_publicado.R` | `dcb1e353094f265bae9c7e0f696fbc98` | `3d1928ea1050f4f989d08b9a19cfc7ff` (T1) |
| `50_documentacion/activa/50_datos_versionados_autorizados.md` | `17312acd73a411fa630e1c0bda4c30eb` | `94d8cf0aae5e60a0c6534f5c9b0e9e1f` (T2) |
| `50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md` | `ausente` | `f482afc59a740eee18e83e30b1a713a3` (T1) |
| `20_insumos/cdb_2026.xlsx` | `9adf40d54b5a3766d26927a6652e084e` | sin cambio |
| `20_insumos/cdm_2026.xlsx` | `230254e9183e0a9ceb31deb2f4250b81` | sin cambio |

`docs/index.html` en `<H0>`: md5 `a89e47e09499022a2d2ac121b63796fd` (fuente: `md5sum` en el clon y por el puente). Después de T3 su md5 cambia en cada corrida (lleva la fecha de generación); lo que se verifica es su payload (🔒1).

Retranspilación del JSX (M-DERIVA, `mderiva.sh`, fuente: el contenedor): sobre `<H0>`, `template 96e583b258e65830da3f60fdf4326f7a 1635 | retrans 96e583b258e65830da3f60fdf4326f7a 1635 | distintas 0`; después de T1, `template b2e3a0a90ab788fa9d9ab159f04be706 1717 | retrans b2e3a0a90ab788fa9d9ab159f04be706 1717 | distintas 0`; el JSX de `<H0>` contra el template de T1, `template b2e3a0a90ab788fa9d9ab159f04be706 1717 | retrans 96e583b258e65830da3f60fdf4326f7a 1635 | distintas 146` (calibración).

Blobs de los archivos del kit en su `HEAD` `30dd8bb`, que en la estación son también los de su árbol (fuente: `git hash-object` y `git status --porcelain` de esas rutas, vacío, por el puente; se miden en H3):

| Ruta en el kit | Blob |
|---|---|
| `encargos_autonomos/medir.R` | `59c159066a5089c8710d45c25c9e32cc61829b46` |
| `encargos_autonomos/sonda_entorno.R` | `076855cea5d65a8dab3434c60018ac0ed9d79654` |
| `encargos_autonomos/98_indexar_encargos.R` | `dc4ac165c37b72e80615df1b5916c15cb096a398` |
| `plantillas/10_locale.R` | `fef0ed3ca3006d3a46386e68a053693e5743d20e` |

## 4. Invariantes 🔒, cada uno con su comando

1. 🔒 **Cifras 2016-2019 y resto del país sin cambio.** Hasta T2, `<MEDIR>` con `--comando='git diff --no-renames --name-only <hash_inicial> HEAD -- docs'` → vacío. Desde T3, `<MEDIR>` con `--comando='bash <TMP>/payload.sh <TMP> docs/index.html <TMP>/ref.html 2026'` → `resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central` (el JSON nuevo, sin las filas 2026, sin 2026 en `meta.anios` y sin `meta.cobertura_parcial`, es idéntico bloque por bloque al de `<H0>`; se agregan 8 filas territoriales, 2 de sin categoría y 73 por establecimiento; el vigente nacional sigue en 2019; el JSON declara la cobertura parcial de 2026 en el SLEP `503`, Costa Central, que alimenta el aviso del sitio). Calibración (T3 paso 3): `bash <TMP>/payload.sh <TMP> docs/index.html <TMP>/ref.html 2018` → `resto distinto: meta territorial sin_vigente rbd / agregadas 3072 480 10959 / vigente 2019 / parcial 2026 503 Costa Central` (fuente: el contenedor; además, una cifra 2019 alterada en una copia dio `resto distinto: territorial`).
2. 🔒 **Segunda señal y paleta intactas.** `<MEDIR>` con `--comando='bash <TMP>/senal.sh'` → `senal 6`. Calibración (FASE 0 paso 11): `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`.
3. 🔒 **Sin atribución a la herramienta.** `<MEDIR>` con `--comando='bash <TMP>/atrib.sh ce65caa HEAD'` → `atribucion 0`. Calibración (FASE 0 paso 11): `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`.
4. 🔒 **Privacidad de lo que entra.** Antes de cada commit (§6.2: `docs(encargo)`, T1, T2, T3 y los `fix(auditoria)`), `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0`. Calibración: `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`. Los dos `.xlsx` son binarios y no dan líneas al staging: su contenido lo mide 🔒7. En FASE R, con el staging vacío, 🔒4 se reporta con las mediciones hechas antes de cada commit (sus líneas del log), sin volver a correr `staged.sh`.
5. 🔒 **Nada fuera del alcance.** `<MEDIR>` con `--comando='bash <TMP>/alcance.sh <hash_inicial> HEAD <A>/50_0_alcance.txt'` → `fuera 0`. Calibración (FASE 0 paso 11): `bash <TMP>/alcance.sh 05a470e ce65caa <A>/50_0_alcance.txt | head -1` → `fuera 41` (fuente: el clon; esas rutas son de la sesión 33).
6. 🔒 **Datos versionados de 2016-2019 intactos.** `<MEDIR>` con `--comando='git diff --no-renames --name-status <hash_inicial> HEAD -- 20_insumos 40_salidas'` → hasta T1, vacío; desde T2, `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx`. Calibración (FASE 0 paso 11): el mismo comando entre `05a470e` y `ce65caa` → `D	20_insumos/auxiliares/202602_Listado_SLEP_2026_vf.xlsx / A	20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` (fuente: el clon).
7. 🔒 **Universo y privacidad de los insumos 2026.** `<MEDIR>` con `--comando='bash <TMP>/xlsx.sh <TMP> 20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx'` → `cdb_2026.xlsx celdas 366 rut 0 cols 0 rbd 60 excluidos 0 / cdm_2026.xlsx celdas 84 rut 0 cols 0 rbd 13 excluidos 0` (sin RUT, sin columnas de identificación de personas y sin RBD de educación especial ni de adultos). Calibración (FASE 0 paso 11): `bash <TMP>/xlsx.sh <TMP> <TMP>/xlsx_plantado.csv` → `xlsx_plantado.csv celdas 6 rut 1 cols 1 rbd 1 excluidos 1`.

Un 🔒 que no se pudo medir va en el punto 4 de `## Cierre` como `FALLA (no medido: <causa>)`, nunca como PASA.

## 5. Grafo de tareas y alcance

- **Grafo:** T1 (código del motor); T2 (insumos 2026 versionados) requiere T1, porque versionar los insumos con el motor de `<H0>` dejaría 2026 como vigente nacional en la próxima corrida (⚠️ v33 §12.1); T3 (regeneración, verificación y commit del motor) requiere T2. FASE R y FASE L quedan fuera del grafo y corren siempre. Una tarea cuya dependencia no quedó completada, o quedó congelada, queda **no ejecutada (depende de Tn)**; la rama de paquetes de §0.2 condición 6 deja a T2 y T3 **no ejecutadas (rama de paquetes)**.
- **T1, FASE 1.** ALCANCE: `10_utils/10_configuracion.R`, `30_procesamiento/31_leer_normalizar.R`, `30_procesamiento/32_agregar_territorial.R`, `30_procesamiento/33_generar_html.R`, `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html`, `tests/auditar_cifras.R`, `tests/auditar_cifras_helpers.R`, `tests/spot_check_publicado.R` y `50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md` (nuevo). Subagentes: 0.
- **T2, FASE 2.** ALCANCE: `.gitignore`, `50_documentacion/activa/50_datos_versionados_autorizados.md`, `20_insumos/cdb_2026.xlsx` y `20_insumos/cdm_2026.xlsx` (pasan a versionarse sin cambiar su contenido). Subagentes: 0.
- **T3, FASE 3.** ALCANCE: `docs/index.html` (lo reescribe el pipeline). Lo que el pipeline y las pruebas escriben en `40_salidas/` y `tests/reportes/` está ignorado y no se commitea. Subagentes: 0.
- **FASE L** agrega `50_documentacion/encargos/50_indice_encargos.md` (lo crea o reescribe el indexador).

La unión de los ALCANCE, más el índice, es `<A>/50_0_alcance.txt` (§7), que usa 🔒5.

---

## 6. Formas comunes

### 6.1 Pre-registro

Desde FASE 0 paso 4, toda medición con valor esperado va por `<MEDIR>`, un `<MEDIR>` por tanda. Cada `esperado:` se copia de la sección del encargo que lo fija o se calcula con un comando, nunca de memoria. Un esperado que contiene un tabulador (las salidas de `--name-status`, `check-ignore -v` y `rev-list --left-right --count`) se pasa a `medir.R` con comillas ANSI-C de bash, convirtiendo cada tabulador del encargo en `\t`: por ejemplo, el esperado `0<TAB>0` de FASE 0 paso 6 se escribe `--esperado=$'0\t0'`. En este encargo el tabulador aparece como un tabulador real dentro de los acentos graves; un esperado con varias líneas se escribe con sus líneas unidas por ` / `, que es como `medir.R` escribe el `obtenido:`. Las mediciones sin pre-registro (FASE 0 pasos 1 a 3, FASE L paso 7; la primera medición de H3 lleva pre-registro a mano, §0.4) y los valores que solo se registran (`encargo_md5`, `hash_inicial`, `hash_final`, los hashes de T1, T2 y T3, las horas de cada fase) van en líneas `dato:`. Cada sección `### FASE N` abre con `dato: inicio <salida de bash -c 'date -Iseconds'>` y cierra con `dato: fin <ídem>`, medida aparte.

### 6.2 Forma de todo commit

Un solo `git add --` con las rutas explícitas de la tarea, nunca carpetas; luego `<MEDIR>` con `--comando='git diff --cached --name-status --no-renames'` y el esperado de la tarea; luego `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0` (🔒4); en T1, además, la lectura de nombres de personas de POLITICA §3 B-P sobre lo que pasa a versionarse (el diff de los diez archivos): el ejecutor lee `git diff --cached --no-renames -U0 -- <ruta>`, una llamada por cada uno de los diez archivos (el diff completo no cabe en una salida de la herramienta), y declara en un `dato:` «sin nombres de personas» o, si los hay, solo `ruta:línea` de cada uno (nunca el nombre), y la tarea se congela (la sesión redactora no encontró ninguno; los nombres de establecimientos no son nombres de personas); luego la edición del log con `comando:` y `esperado:` (§0.4), y por último, en otra llamada, `git commit -m "<mensaje>" -- <las rutas del git add>` (sin `-a`; con las rutas, nada más que la tarea entra al commit). Nunca `git add -A`, `git add .` ni `git add -f`. Mensajes, sin atribución:

- FASE 0: `docs(encargo): categoria 2026 de costa central (sesion 34)`.
- T1: `feat(motor): anio vigente por territorio y cobertura parcial 2026 (D-S33-9)`.
- T2: `chore(datos): insumos 2026 de costa central versionados (D-S33-9)`.
- T3: `deploy(motor): publica la categoria 2026 de costa central (D-S33-9)` (la forma del historial para publicar el motor).
- FASE R: `fix(auditoria): R-NN <hallazgo>`.
- FASE L: `docs(log): categoria 2026 de costa central (sesion 34)` (sin `<MEDIR>`, FASE L paso 8).

### 6.3 Cierre de fase (cinco pasos fijos, en este orden)

1. **Verificación observable** de la tarea con `esperado:` y `obtenido:`.
2. **Regresión:** T1, `bash <TMP>/parse.sh` → `parse_ok` y M-DERIVA (T1 paso 5); T2, «no tocó código»; T3, `bash <TMP>/pruebas.sh <TMP>` (§0.1 punto 6).
3. **Chequeo de alcance**, antes de los `git add` de la tarea: `<MEDIR>` con `--comando='bash <TMP>/arbol.sh | head -1'` → en T1 `arbol 10`, en T2 `arbol 4` y en T3 `arbol 1` (fuente: `git status` en el clon con la secuencia de este encargo; la lista completa de `bash <TMP>/arbol.sh` va como `dato:` y debe ser exactamente lo que la tarea toca, contado como `git status --porcelain --no-renames` lo imprime: un archivo nuevo como `??`); y `<MEDIR>` con `--comando='md5sum <EXP>/50_encargo.md'` → la forma exacta que imprimió FASE 0 paso 6.
4. **Commit** con la forma de §6.2; después del commit, 🔒2, 🔒3, 🔒5, 🔒6 y `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`; 🔒1 con su forma de la tarea.
5. **Sección del log** cerrada con los rótulos de §9.3 y `dato: fin`.

---

## 7. Piezas incrustadas (FASE 0 paso 5 las extrae)

Cada pieza va entre una línea `<!-- pieza:<nombre> -->` y una línea `<!-- fin:<nombre> -->`, dentro de una cerca de cinco acentos graves que el extractor quita. Se usan sin editarlas (razón: lo auditado es lo de este encargo, y una pieza extraída sale con fin de línea LF; excepción: ninguna). md5 de cada pieza extraída (fuente: `md5sum` sobre la extracción de esta versión del encargo con `extraer.sh`, en el contenedor de la sesión redactora):

| Pieza | Destino | md5 |
|---|---|---|
| `extraer.sh` | `<TMP>/extraer.sh` | `80ce4a2231080fd94e2535622c1ed727` |
| `arbol.sh` | `<TMP>/arbol.sh` | `983543f07c2dd53f042740ab9d9eb823` |
| `atrib.sh` | `<TMP>/atrib.sh` | `b95575ba1b06327f9384b9ef02907061` |
| `staged.sh` | `<TMP>/staged.sh` | `bc26e5d8fb908f66b551aca95745fb33` |
| `alcance.sh` | `<TMP>/alcance.sh` | `ea1c224060f6ac09be978d47bc44a290` |
| `privacidad.sh` | `<TMP>/privacidad.sh` | `c1c8e69a4fa624a3cde7c322ab683758` |
| `anclas.sh` | `<TMP>/anclas.sh` | `a1ed633e12e401d982af1a0fac535555` |
| `senal.sh` | `<TMP>/senal.sh` | `7dbb5e7600044b6748a4225db9d2fcf2` |
| `mderiva.sh` | `<TMP>/mderiva.sh` | `db687a4ee710475e7e7eeaa5af9f8aa1` |
| `babel.sh` | `<TMP>/babel.sh` | `d54c293e1a315d9f368fa251f4658c2c` |
| `entorno.sh` | `<TMP>/entorno.sh` | `4996a3b3faf2fd74cbf2a63834bd44d9` |
| `parse.sh` | `<TMP>/parse.sh` | `fbbe8639c6f806af816d450bad6b4782` |
| `pipeline.sh` | `<TMP>/pipeline.sh` | `c5cfae4bef4bf88d42457c906c9db066` |
| `pruebas.sh` | `<TMP>/pruebas.sh` | `c6bf466186c6081813c9f2585b047eb5` |
| `payload.sh` | `<TMP>/payload.sh` | `0dab64a30a2f8da11d117a4acb02bd65` |
| `xlsx.sh` | `<TMP>/xlsx.sh` | `9de80d21f0ce228b245b8d03d6e2b14b` |
| `verificar_payload.R` | `<TMP>/verificar_payload.R` | `5f80e76ffe656718df7d484954ddc5ab` |
| `universo_xlsx.R` | `<TMP>/universo_xlsx.R` | `4c06e8f56042f0062b0f8f9f50646a58` |
| `babel.config.json` | `<TMP>/babel.config.json` | `deba4b98f27f9c1db7b19787a7762bc1` |
| `motor.patch` | `<TMP>/motor.patch` | `a30852cf12d17f0f6743dbb2d20a1772` |
| `datos.patch` | `<TMP>/datos.patch` | `23076f004096c8091952cb666cf2286a` |
| `50_0_alcance.txt` | `<A>/50_0_alcance.txt` | `903dd671fe8743592aa609b2c55e695a` |
| `50_0_entorno_esperado.txt` | `<A>/50_0_entorno_esperado.txt` | `31723e27dbf5cc6d220a78f9b1ac62ba` |

`extraer.sh` es la única que no se extrae con `extraer.sh`: FASE 0 paso 5 la extrae con `sed`. **Desviación declarada del protocolo §2.13.5 punto 2:** las sondas van a `<TMP>` y no a `<A>`, porque son medios de un solo uso con su md5 fijado aquí; el encargo versionado las conserva. Las dos sondas en R abren con la guarda de locale del proyecto (`10_utils/10_locale.R`), y se corren desde la raíz. Los auxiliares escriben en `<TMP>` sus listas intermedias. Los `grep -c` de los auxiliares salen con código `1` sin coincidencias: los `.sh` no usan `set -e` (salvo `extraer.sh`) y terminan con `exit 0`.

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

Conteo del árbol fuera del expediente, de `.claude/settings.local.json` y de los dos registros de la sesión 34 (precondiciones, cierres de fase, FASE R y FASE L); con `archivo`, sobre una lista plantada.

<!-- pieza:arbol.sh -->
`````bash
#!/bin/bash
# Uso: bash arbol.sh | bash arbol.sh archivo <lista>. Cuenta las lineas de git status (o de la lista) fuera del expediente,
# de .claude/settings.local.json y de los dos registros de la sesion 34 en andamios/, y las imprime debajo del conteo.
d="50_documentacion/encargos/202612/20261210_categoria_2026_costa_central"
t="$(dirname "$0")"
if [ "$1" = archivo ]; then tr -d '\r' < "$2" > "$t/arbol_lineas.txt"; else git status --porcelain --no-renames --untracked-files=all > "$t/arbol_lineas.txt"; fi
grep -v "^?? $d/" "$t/arbol_lineas.txt" | grep -vxF '?? .claude/settings.local.json' \
  | grep -vxF '?? 50_documentacion/andamios/20261210_errores_asistente_sesion34.md' \
  | grep -vxF '?? 50_documentacion/andamios/20261210_pendientes_sesion34.md' > "$t/arbol_final.txt"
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

🔒5: rutas que cambian entre dos hashes fuera del expediente que no están en la lista del ALCANCE.

<!-- pieza:alcance.sh -->
`````bash
#!/bin/bash
# Uso: bash alcance.sh <hash_a> <hash_b> <lista>. Cuenta las rutas que cambian entre los hashes (sin renombres), fuera del expediente,
# que no estan en la lista (una ruta por linea, con su centinela), y las imprime.
d="50_documentacion/encargos/202612/20261210_categoria_2026_costa_central"
t="$(dirname "$0")"
git diff --no-renames --name-only "$1" "$2" | grep -v "^$d/" > "$t/alcance_rutas.txt"
grep -vxF -f "$3" "$t/alcance_rutas.txt" > "$t/alcance_fuera.txt"
echo "fuera $(wc -l < "$t/alcance_fuera.txt" | tr -d ' ')"
cat "$t/alcance_fuera.txt"
exit 0
`````
<!-- fin:alcance.sh -->

#### `privacidad.sh`

FASE L paso 6: RUT y rutas personales en el log y los anexos, y raya larga en el log.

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

H4 y T1 paso 3: md5 de las 14 rutas de §3, en su orden.

<!-- pieza:anclas.sh -->
`````bash
#!/bin/bash
# Uso: bash anclas.sh. md5 de las rutas de la seccion 3, en ese orden; "ausente" si la ruta no existe.
for f in .gitignore 10_utils/10_configuracion.R 30_procesamiento/31_leer_normalizar.R 30_procesamiento/32_agregar_territorial.R \
         30_procesamiento/33_generar_html.R 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html \
         tests/auditar_cifras.R tests/auditar_cifras_helpers.R tests/spot_check_publicado.R \
         50_documentacion/activa/50_datos_versionados_autorizados.md \
         50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md \
         20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx; do
  if [ -f "$f" ]; then md5sum "$f" | cut -c1-32; else echo "ausente"; fi
done
exit 0
`````
<!-- fin:anclas.sh -->

#### `senal.sh`

🔒2: las seis líneas literales de la segunda señal y la paleta.

<!-- pieza:senal.sh -->
`````bash
#!/bin/bash
# Uso: bash senal.sh [<jsx> <generador>]. Segunda senal y paleta intactas: cuenta las seis lineas literales
# (alturas 7 y 6 de la trayectoria, colores de las cuatro categorias); el esperado es "senal 6".
j="${1:-30_procesamiento/33_app.jsx}"; g="${2:-30_procesamiento/33_generar_html.R}"
n=0
for l in 'const TRAJ_ALTURA_BASE = 7; // px: Insuficiente y «sin categoría»' 'const TRAJ_ALTURA_PASO = 6; // px entre categorías consecutivas'; do
  [ "$(grep -cxF "$l" "$j")" = 1 ] && n=$((n + 1))
done
for l in '  "INSUFICIENTE" = "#D0112D",  # rojo recalibrado (antes mark-red)' '  "MEDIO-BAJO"   = "#E05D2F",  # naranjo recalibrado (antes coral)' \
         '  "MEDIO"        = "#2A8FD9",  # mark-blue (azul claro)' '  "ALTO"         = "#0062A0"   # ocean (azul institucional)'; do
  [ "$(grep -cxF "$l" "$g")" = 1 ] && n=$((n + 1))
done
echo "senal $n"
exit 0
`````
<!-- fin:senal.sh -->

#### `mderiva.sh`

M-DERIVA: retranspilación del JSX frente al bloque de la app del template (H5 y T1 paso 5).

<!-- pieza:mderiva.sh -->
`````bash
#!/bin/bash
# Uso: bash mderiva.sh <dir_babel> <jsx> <template>. Retranspila el JSX con Babel (runtime clasico, babel.config.json
# de <dir_babel>), quita la cabecera (todo antes de la primera linea "use strict";) y la compara con el bloque de la app
# del template (entre el <script> que sigue al comentario "Aplicacion React" y su </script>).
# Imprime "template <md5> <lineas> | retrans <md5> <lineas> | distintas <k>", o "babel falla".
b="$1"; t="$b/mderiva"
cp "$2" "$t.jsx" || { echo "babel falla"; exit 0; }
(cd "$b" && npx --no babel mderiva.jsx --out-file mderiva.js --config-file ./babel.config.json) > "$t.err" 2>&1 || { echo "babel falla"; exit 0; }
n=$(grep -n '^"use strict";' "$t.js" | head -1 | cut -d: -f1)
tail -n +"$n" "$t.js" | tr -d '\r' > "$t.r"
i=$(grep -n 'Aplicación React (JavaScript ya transpilado' "$3" | cut -d: -f1)
awk -v i="$i" 'NR > i + 1 && /^  <\/script>$/ {exit} NR > i + 1' "$3" > "$t.b"
d=$(diff "$t.b" "$t.r" | grep -c '^[<>]')
echo "template $(md5sum < "$t.b" | cut -c1-32) $(wc -l < "$t.b" | tr -d ' ') | retrans $(md5sum < "$t.r" | cut -c1-32) $(wc -l < "$t.r" | tr -d ' ') | distintas $d"
exit 0
`````
<!-- fin:mderiva.sh -->

#### `babel.sh`

H5 (autorización 4): instalación de Babel 8.1.5 en `<TMP>/babel`, con `package.json` propio y `--prefix`, y su configuración.

<!-- pieza:babel.sh -->
`````bash
#!/bin/bash
# Uso: bash babel.sh <tmp>. Instala Babel 8.1.5 (cli, core y preset-react) en <tmp>/babel, copia su configuracion
# e imprime "rc <codigo de npm>"; la salida de npm queda en <tmp>/npm.txt. El package.json propio y --prefix fijan
# la instalacion en <tmp>/babel aunque una carpeta superior tenga package.json o node_modules.
mkdir -p "$1/babel"
echo '{}' > "$1/babel/package.json"
(cd "$1/babel" && npm install --prefix . --no-audit --no-fund @babel/cli@8.1.5 @babel/core@8.1.5 @babel/preset-react@8.1.5) > "$1/npm.txt" 2>&1
c=$?
cp "$1/babel.config.json" "$1/babel/babel.config.json"
echo "rc $c"
exit 0
`````
<!-- fin:babel.sh -->

#### `entorno.sh`

H5: paquetes de R del pipeline, `node` y `npx`.

<!-- pieza:entorno.sh -->
`````bash
#!/bin/bash
# Uso: bash entorno.sh <tmp>. Paquetes de R del pipeline en la biblioteca que ve Rscript --no-init-file, y node y npx en el PATH.
Rscript --no-init-file -e "cat(paste('paquetes', all(vapply(c('arrow','dplyr','tidyr','purrr','tibble','stringr','readxl','readr','janitor','here','fs','jsonlite','rprojroot'), requireNamespace, logical(1), quietly = TRUE))), '\n', sep = '')" 2> "$1/entorno_err.txt" | tr -d '\r'
command -v node > /dev/null && echo "node si" || echo "node no"
command -v npx > /dev/null && echo "npx si" || echo "npx no"
exit 0
`````
<!-- fin:entorno.sh -->

#### `parse.sh`

Regresión de T1 y FASE R: sintaxis de los siete `.R` que cambia T1.

<!-- pieza:parse.sh -->
`````bash
#!/bin/bash
# Uso: bash parse.sh. Analiza la sintaxis de los cuatro .R del pipeline y de los tres de tests/ que cambia T1.
Rscript --no-init-file -e "for (f in c('10_utils/10_configuracion.R','30_procesamiento/31_leer_normalizar.R','30_procesamiento/32_agregar_territorial.R','30_procesamiento/33_generar_html.R','tests/auditar_cifras.R','tests/auditar_cifras_helpers.R','tests/spot_check_publicado.R')) invisible(parse(f)); cat('parse_ok\n')" 2>&1 | tr -d '\r'
exit 0
`````
<!-- fin:parse.sh -->

#### `pipeline.sh`

T3 paso 2: `run_all()` con su código, los pasos OK, los avisos y las tres líneas de cobertura parcial.

<!-- pieza:pipeline.sh -->
`````bash
#!/bin/bash
# Uso: bash pipeline.sh <tmp>. Corre run_all() (pasos 30 a 33) desde la raiz con Rscript --no-init-file,
# guarda la salida en <tmp>/run_all.txt e imprime el codigo, los pasos OK, los avisos y las tres lineas de cobertura parcial.
t="$1"
Rscript --no-init-file -e "source('00_run_all.R'); run_all()" > "$t/run_all.txt" 2>&1
echo "rc $?"
echo "ok_pasos $(grep -cE '\[run_all\] \[INFO\] Paso 3[0-3] OK' "$t/run_all.txt")"
echo "avisos $(grep -ciE 'warning|advertencia' "$t/run_all.txt")"
grep -m1 'OK: anio 2026 con cobertura parcial' "$t/run_all.txt" | tr -d '\r' | sed 's/^ *//'
grep -m1 'OK: anios parciales' "$t/run_all.txt" | tr -d '\r' | sed 's/^ *//'
grep -m1 'Cobertura parcial: 2026' "$t/run_all.txt" | tr -d '\r' | sed 's/^ *//'
exit 0
`````
<!-- fin:pipeline.sh -->

#### `pruebas.sh`

PRUEBAS (T3 paso 4 y FASE R): auditoría de cifras y spot-check del publicado.

<!-- pieza:pruebas.sh -->
`````bash
#!/bin/bash
# Uso: bash pruebas.sh <tmp>. Corre la auditoria de cifras y el spot-check del publicado desde la raiz;
# guarda sus salidas en <tmp> e imprime los dos codigos y las dos lineas de veredicto.
t="$1"
Rscript --no-init-file tests/auditar_cifras.R > "$t/auditoria.txt" 2>&1
echo "auditoria_rc $?"
grep -m1 '=== AUDITORIA' "$t/auditoria.txt" | tr -d '\r'
Rscript --no-init-file tests/spot_check_publicado.R > "$t/spot.txt" 2>&1
echo "spot_rc $?"
grep -m1 '=== SPOT-CHECK' "$t/spot.txt" | tr -d '\r'
exit 0
`````
<!-- fin:pruebas.sh -->

#### `payload.sh`

🔒1: envoltorio de `verificar_payload.R` (los avisos de la guarda de locale a un archivo).

<!-- pieza:payload.sh -->
`````bash
#!/bin/bash
# Uso: bash payload.sh <tmp> <html_nuevo> <html_referencia> <anio>. Corre verificar_payload.R desde la raiz;
# los avisos de la guarda de locale van a <tmp>/payload_err.txt.
Rscript --no-init-file "$1/verificar_payload.R" "$2" "$3" "$4" 2> "$1/payload_err.txt" | tr -d '\r'
exit 0
`````
<!-- fin:payload.sh -->

#### `xlsx.sh`

🔒7: envoltorio de `universo_xlsx.R`.

<!-- pieza:xlsx.sh -->
`````bash
#!/bin/bash
# Uso: bash xlsx.sh <tmp> <archivo> [<archivo> ...]. Corre universo_xlsx.R desde la raiz;
# los avisos de la guarda de locale van a <tmp>/xlsx_err.txt.
t="$1"; shift
Rscript --no-init-file "$t/universo_xlsx.R" "$@" 2> "$t/xlsx_err.txt" | tr -d '\r'
exit 0
`````
<!-- fin:xlsx.sh -->

#### `verificar_payload.R`

🔒1: compara el payload del motor nuevo, sin el año parcial, con el de referencia.

<!-- pieza:verificar_payload.R -->
`````r
source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("verificar_payload")
# verificar_payload.R (pieza del encargo 20261210_categoria_2026_costa_central)
# Uso, desde la raiz del repositorio:
#   Rscript --no-init-file verificar_payload.R <html_nuevo> <html_referencia> <anio>
# Extrae el JSON embebido de los dos motores (atob(base64(gzip(json)))), quita del nuevo
# las filas de <anio> de los bloques territorial, sin_vigente y rbd, ese anio de meta$anios
# y la clave meta$cobertura_parcial, normaliza meta$fecha_generacion en los dos y compara
# bloque por bloque con identical(). Imprime tres lineas:
#   resto identico | resto distinto: <bloques>
#   agregadas <filas territorial> <filas sin_vigente> <filas rbd>
#   vigente <meta$anio_vigente del nuevo>
#   parcial <anio> <cod_slep> <nombre_slep> (de meta$cobertura_parcial del nuevo) | parcial ninguna
a <- commandArgs(TRUE)
stopifnot(length(a) == 3)
leer <- function(ruta) {
  h <- readLines(ruta, warn = FALSE, encoding = "UTF-8")
  l <- grep('Uint8Array.from(atob("', h, fixed = TRUE, value = TRUE)
  stopifnot(length(l) == 1)
  b64 <- sub('.*atob\\("([^"]*)"\\).*', "\\1", l)
  js <- rawToChar(memDecompress(jsonlite::base64_dec(b64), type = "gzip"))
  Encoding(js) <- "UTF-8"
  x <- jsonlite::fromJSON(js, simplifyVector = TRUE)
  x$meta$fecha_generacion <- "X"
  x
}
quitar <- function(bloque, anio) {
  keep <- bloque$anio != anio
  for (k in setdiff(names(bloque), "rows")) bloque[[k]] <- bloque[[k]][keep]
  bloque$rows <- sum(keep)
  list(bloque = bloque, quitadas = sum(!keep))
}
n <- leer(a[1])
r <- leer(a[2])
anio <- as.integer(a[3])
agr <- integer(0)
for (b in c("territorial", "sin_vigente", "rbd")) {
  q <- quitar(n[[b]], anio)
  n[[b]] <- q$bloque
  agr <- c(agr, q$quitadas)
}
vig <- n$meta$anio_vigente
cp <- n$meta$cobertura_parcial
parc <- if (is.null(cp) || length(cp) == 0 || NROW(cp) == 0) "ninguna" else
  paste(unlist(cp$anio), unlist(cp$cod_slep), unlist(cp$nombre_slep), collapse = "; ")
n$meta$anios <- n$meta$anios[n$meta$anios != anio]
n$meta$cobertura_parcial <- NULL
dif <- names(r)[!vapply(names(r), function(k) identical(n[[k]], r[[k]]), logical(1))]
if (!identical(sort(names(n)), sort(names(r)))) dif <- c(dif, "claves")
cat(if (length(dif) == 0) "resto identico" else paste("resto distinto:", paste(dif, collapse = " ")), "\n", sep = "")
cat("agregadas ", paste(agr, collapse = " "), "\n", sep = "")
cat("vigente ", vig, "\n", sep = "")
cat("parcial ", parc, "\n", sep = "")
`````
<!-- fin:verificar_payload.R -->

#### `universo_xlsx.R`

🔒7: celdas, RUT, columnas de identificación, RBD y RBD excluidos de cada insumo.

<!-- pieza:universo_xlsx.R -->
`````r
source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("universo_xlsx")
# universo_xlsx.R (pieza del encargo 20261210_categoria_2026_costa_central)
# Uso, desde la raiz del repositorio: Rscript --no-init-file universo_xlsx.R <archivo> [<archivo> ...]
# Por archivo (.xlsx, todas las hojas, todo como texto; o .csv para la calibracion), una linea:
#   <nombre> celdas <n> rut <celdas con el patron de RUT de R3> cols <columnas MRUN, RUN o RUT> rbd <RBD distintos> excluidos <RBD de especial o adultos>
# El patron de RUT es el de FASE L paso 6; los RBD excluidos son los seis de educacion especial
# (1668, 1669, 14347, 14829) y de adultos (1666, 1710) del traspaso v33, seccion 15.
pat <- "[0-9]{1,2}\\.?[0-9]{3}\\.?[0-9]{3}-[0-9kK]"
excluidos <- c("1666", "1668", "1669", "1710", "14347", "14829")
for (f in commandArgs(TRUE)) {
  hojas <- if (grepl("\\.csv$", f)) list(utils::read.csv(f, colClasses = "character", check.names = FALSE)) else
    lapply(readxl::excel_sheets(f), function(h) readxl::read_excel(f, sheet = h, col_types = "text"))
  n <- 0L; m <- 0L; k <- 0L; rbd <- character(0)
  for (x in hojas) {
    v <- c(names(x), unlist(x, use.names = FALSE))
    v <- v[!is.na(v)]
    n <- n + length(v)
    m <- m + sum(grepl(pat, v))
    k <- k + sum(grepl("^(M?RUN|RUT)", toupper(names(x))))
    if ("RBD" %in% names(x)) rbd <- c(rbd, as.character(x[["RBD"]]))
  }
  cat(basename(f), " celdas ", n, " rut ", m, " cols ", k, " rbd ", length(unique(rbd)),
      " excluidos ", sum(unique(rbd) %in% excluidos), "\n", sep = "")
}
`````
<!-- fin:universo_xlsx.R -->

#### `babel.config.json`

Configuración de Babel (runtime clásico), la de la cabecera de `33_app.jsx`.

<!-- pieza:babel.config.json -->
`````json
{ "presets": [["@babel/preset-react", { "runtime": "classic" }]] }
`````
<!-- fin:babel.config.json -->

#### `motor.patch`

T1: los diez archivos del motor, de las pruebas y de la decisión nueva, en diff unificado contra `<H0>` (redactados y simulados por la sesión redactora; se aplican con `git apply`, sin editar).

<!-- pieza:motor.patch -->
`````diff
diff --git a/10_utils/10_configuracion.R b/10_utils/10_configuracion.R
index 20dcba8..1b9e2d1 100644
--- a/10_utils/10_configuracion.R
+++ b/10_utils/10_configuracion.R
@@ -8,6 +8,8 @@
 # (./20_insumos, raiz unificada), asi que no hay raiz de datos externa.
 # Insumos : 10_utils/10_locale.R (copia identica de la plantilla del kit).
 # Salidas : ninguna; deja el proceso y su entorno en locale UTF-8, o aborta.
+# Declara ademas la vigencia de la Categoria por territorio (D-S33-9), que
+# leen 31, 32 y 33 y la auditoria de cifras.
 # =============================================================================
 
 # Guarda de locale UTF-8: va ANTES que todo. Un proceso en locale C escribe
@@ -20,3 +22,15 @@ asegurar_locale_utf8("10_configuracion")
 # portabilidad (10_validar_portabilidad.R) sondea este accesor y toma
 # dirname() de su valor, es decir, la raiz del repositorio.
 ruta_insumos <- function(...) here::here("20_insumos", ...)
+
+# Vigencia de la Categoria por territorio (D-S33-9, sesion 33). El anio vigente
+# nacional es ANIO_VIGENTE_NACIONAL. Un anio con cobertura parcial solo es
+# vigente en los SLEP declarados en COBERTURA_PARCIAL (cod_slep, character):
+# ahi y en sus establecimientos manda ese anio; en comunas, regiones, el pais y
+# los demas SLEP sigue el nacional, y sus agregados de ese anio no se publican.
+# Cuando la Agencia publique la base nacional del anio, este pasa a ser el
+# nacional y su entrada sale de la lista.
+ANIO_VIGENTE_NACIONAL <- 2019L
+COBERTURA_PARCIAL <- list(
+  "2026" = c("503")  # SLEP Costa Central (recoleccion por ficha, sesion 33)
+)
diff --git a/30_procesamiento/31_leer_normalizar.R b/30_procesamiento/31_leer_normalizar.R
index 2965c94..dfb1955 100644
--- a/30_procesamiento/31_leer_normalizar.R
+++ b/30_procesamiento/31_leer_normalizar.R
@@ -1,13 +1,15 @@
 # 31_leer_normalizar.R
 # ----------------------------------------------------------------------------
-# Lee los 7 xlsx de Categoria de Desempeno en 20_insumos/ (cdb 2016-2019,
-# cdm 2017-2019), normaliza la categoria a 5 valores, cruza con el directorio
-# oficial para recuperar territorio y dependencia, y emite el parquet unico:
+# Lee los 9 xlsx de Categoria de Desempeno en 20_insumos/ (cdb 2016-2019 y
+# 2026, cdm 2017-2019 y 2026), normaliza la categoria a 5 valores, cruza con el
+# directorio oficial para recuperar territorio y dependencia, y emite el
+# parquet unico:
 #
 #   40_salidas/intermedios/categoria_rbd.parquet
 #
 # Esquema final (9 columnas):
-#   anio                  integer    2016-2019 (basica) / 2017-2019 (media)
+#   anio                  integer    2016-2019 y 2026 (basica) / 2017-2019 y
+#                                    2026 (media); 2026 con cobertura parcial
 #   nivel                 character  "basica" | "media"
 #   rbd                   character
 #   categoria             character  ALTO | MEDIO | MEDIO-BAJO | INSUFICIENTE | s/i
@@ -20,9 +22,16 @@
 # Llave del dato: rbd x nivel x anio (una fila por combinacion). Los niveles
 # basica y media NUNCA se mezclan (invariante 0).
 #
-# Lectura por HEADER, jamas por posicion. Los 7 archivos tienen dos ordenes
-# de columnas distintos (esquema A: 2016-2018; esquema B: 2019), pero todos
-# con headers correctos. clean_names() + seleccion por nombre resuelve ambos.
+# Lectura por HEADER, jamas por posicion. Los archivos tienen dos ordenes
+# de columnas distintos (esquema A: 2016-2018; esquema B: 2019 y 2026), pero
+# todos con headers correctos. clean_names() + seleccion por nombre resuelve
+# ambos.
+#
+# Anios con cobertura parcial (COBERTURA_PARCIAL, 10_configuracion.R; D-S33-9):
+# 2026 solo trae los establecimientos de los SLEP declarados (recoleccion por
+# ficha, sesion 33). La validacion 6.6 detiene el paso si un RBD de ese anio no
+# pertenece a un SLEP declarado, y el bloque 1 lo detiene si aparece en
+# 20_insumos/ un anio que ANIOS_* no declara.
 #
 # RBDs sin match en el directorio (EE cerrado en 2025, ausente del snapshot)
 # NO se descartan: se marcan con sin_match_directorio implicito (territorio NA)
@@ -43,9 +52,10 @@ library(fs)
 # Constantes y parametros
 # ============================================================================
 
-# Cobertura esperada por nivel (traspaso v01, seccion 9).
-ANIOS_BASICA <- 2016:2019
-ANIOS_MEDIA  <- 2017:2019
+# Cobertura esperada por nivel (traspaso v01, seccion 9; 2026 desde el
+# traspaso v33, con cobertura parcial segun COBERTURA_PARCIAL).
+ANIOS_BASICA <- c(2016:2019, 2026L)
+ANIOS_MEDIA  <- c(2017:2019, 2026L)
 
 # Mapeo de categoria cruda -> categoria normalizada (5 valores).
 # Decision 4: MEDIO-BAJO (NUEVO) colapsa en MEDIO-BAJO (antiguedad del EE, no
@@ -77,6 +87,15 @@ df_estab <- arrow::read_parquet(ruta_estab) |>
 
 message(sprintf("    OK: %d establecimientos en el directorio.", nrow(df_estab)))
 
+# Mapa RBD -> SLEP, solo para validar los anios de cobertura parcial (6.6).
+ruta_slep <- here::here("40_salidas", "intermedios", "sleps_chile.parquet")
+if (!file.exists(ruta_slep)) {
+  stop("Falta sleps_chile.parquet. Corre antes 30_construir_auxiliares.R.")
+}
+mapa_slep <- arrow::read_parquet(ruta_slep) |>
+  dplyr::transmute(rbd = as.character(rbd), cod_slep = as.character(cod_slep)) |>
+  dplyr::distinct()
+
 
 # ============================================================================
 # Bloque 1 — Manifiesto de archivos esperados
@@ -117,6 +136,17 @@ if (length(faltan_media) > 0) {
   stop(sprintf("Media: faltan anios %s", paste(faltan_media, collapse = ", ")))
 }
 
+# Un anio presente que ANIOS_* no declara se detiene: se publicaria como
+# vigente nacional sin decision (traspaso v33, seccion 12).
+sobran_basica <- setdiff(basica_presentes, ANIOS_BASICA)
+sobran_media  <- setdiff(media_presentes,  ANIOS_MEDIA)
+if (length(sobran_basica) + length(sobran_media) > 0) {
+  stop(sprintf(
+    "Anios no declarados en 20_insumos/ (basica: %s; media: %s). Declaralos en ANIOS_* y, si su cobertura es parcial, en COBERTURA_PARCIAL.",
+    paste(sobran_basica, collapse = ", "), paste(sobran_media, collapse = ", ")
+  ))
+}
+
 message(sprintf(
   "    OK: %d archivos detectados (basica %s; media %s).",
   nrow(manifiesto),
@@ -184,10 +214,10 @@ leer_un_cd <- function(path, nivel, anio, archivo) {
 
 
 # ============================================================================
-# Bloque 4 — Iterar sobre los 7 archivos
+# Bloque 4 — Iterar sobre los archivos del manifiesto
 # ============================================================================
 
-message("[2] Procesando 7 xlsx (lectura por header)...")
+message(sprintf("[2] Procesando %d xlsx (lectura por header)...", nrow(manifiesto)))
 
 df_cat <- purrr::pmap_dfr(
   manifiesto[, c("path", "nivel", "anio", "archivo")],
@@ -293,6 +323,25 @@ n_cat_na <- sum(is.na(df_cat$categoria))
 n_rbd_na <- sum(is.na(df_cat$rbd))
 message(sprintf("    NAs criticos: categoria %d, rbd %d.", n_cat_na, n_rbd_na))
 
+# 6.6 — Anios de cobertura parcial: todo RBD pertenece a un SLEP declarado en
+# COBERTURA_PARCIAL. Un RBD de otro territorio detiene el paso (D-S33-9).
+for (anio_p in names(COBERTURA_PARCIAL)) {
+  rbd_anio <- unique(df_cat$rbd[df_cat$anio == as.integer(anio_p)])
+  rbd_cubiertos <- mapa_slep$rbd[mapa_slep$cod_slep %in% COBERTURA_PARCIAL[[anio_p]]]
+  fuera <- setdiff(rbd_anio, rbd_cubiertos)
+  if (length(fuera) > 0) {
+    stop(sprintf(
+      "Anio %s (cobertura parcial): %d RBD fuera de los SLEP declarados (%s). Muestra: %s",
+      anio_p, length(fuera), paste(COBERTURA_PARCIAL[[anio_p]], collapse = ", "),
+      paste(utils::head(fuera, 5), collapse = ", ")
+    ))
+  }
+  message(sprintf(
+    "    OK: anio %s con cobertura parcial: %d RBD, todos en los SLEP declarados (%s).",
+    anio_p, length(rbd_anio), paste(COBERTURA_PARCIAL[[anio_p]], collapse = ", ")
+  ))
+}
+
 
 # ============================================================================
 # Bloque 7 — Escritura del parquet
diff --git a/30_procesamiento/32_agregar_territorial.R b/30_procesamiento/32_agregar_territorial.R
index 1409dd1..ac353a1 100644
--- a/30_procesamiento/32_agregar_territorial.R
+++ b/30_procesamiento/32_agregar_territorial.R
@@ -29,6 +29,11 @@
 # "sin categoria vigente" del motor. Asi un territorio con muchos s/i no diluye
 # las proporciones de las categorias reales.
 #
+# Cobertura parcial (D-S33-9; COBERTURA_PARCIAL en 10_configuracion.R): las
+# celdas de un anio con cobertura parcial se publican solo para los SLEP
+# declarados; las de comuna, region, nacional y otros SLEP de ese anio se
+# descartan, porque contarian solo una parte de sus establecimientos.
+#
 # Invariantes:
 #   - Niveles basica y media NUNCA se mezclan.
 #   - Agregacion = CONTEO de EE. Sin matricula, sin GSE.
@@ -43,6 +48,22 @@ source(here::here("10_utils", "10_configuracion.R"))  # guarda de locale UTF-8 (
 
 CAT_REALES <- c("ALTO", "MEDIO", "MEDIO-BAJO", "INSUFICIENTE")
 
+# Anios con cobertura parcial y sus celdas publicables (slep x anio).
+ANIOS_PARCIALES <- as.integer(names(COBERTURA_PARCIAL))
+CELDAS_PARCIALES <- tibble::tibble(
+  anio     = rep(ANIOS_PARCIALES, lengths(COBERTURA_PARCIAL)),
+  cod_slep = unlist(COBERTURA_PARCIAL, use.names = FALSE)
+)
+
+# Descarta las filas de un anio parcial que no son de un SLEP declarado.
+filtrar_cobertura <- function(df) {
+  es_parcial <- df$anio %in% ANIOS_PARCIALES
+  cubierta <- df$tipo_entidad == "slep" &
+    paste(df$anio, df$cod_entidad) %in%
+      paste(CELDAS_PARCIALES$anio, CELDAS_PARCIALES$cod_slep)
+  df[!es_parcial | cubierta, ]
+}
+
 
 # ============================================================================
 # Bloque 0 — Carga de insumos
@@ -253,7 +274,12 @@ message("[5] Apilando y validando...")
 
 df_territorial <- dplyr::bind_rows(
   df_comuna, df_slep_agg, df_region, df_nacional
-)
+) |>
+  filtrar_cobertura()
+
+# Vistas publicadas por tipo (ya sin las celdas parciales descartadas).
+df_nacional_pub <- dplyr::filter(df_territorial, .data$tipo_entidad == "nacional")
+df_comuna_pub   <- dplyr::filter(df_territorial, .data$tipo_entidad == "comuna")
 
 # 6.1 — Cada celda (entidad x nivel x anio) suma exactamente 4 categorias.
 celdas_mal <- df_territorial |>
@@ -284,15 +310,16 @@ if (any(df_territorial$n_ee > df_territorial$n_categorizados)) {
 }
 
 # 6.4 — Cruce de control: nacional basica debe contar todos los EE
-# categorizados del pais por anio. Comparar contra df_cat directo.
+# categorizados del pais por anio. Comparar contra df_cat directo. Los anios
+# de cobertura parcial no tienen celda nacional y quedan fuera del control.
 control_nac <- df_cat |>
-  dplyr::filter(categoria %in% CAT_REALES) |>
+  dplyr::filter(categoria %in% CAT_REALES, !(anio %in% ANIOS_PARCIALES)) |>
   dplyr::count(nivel, anio, name = "n_control")
-nac_check <- df_nacional |>
+nac_check <- df_nacional_pub |>
   dplyr::distinct(nivel, anio, n_categorizados) |>
   dplyr::left_join(control_nac, by = c("nivel", "anio")) |>
   dplyr::mutate(dif = .data$n_categorizados - .data$n_control)
-if (any(nac_check$dif != 0)) {
+if (any(is.na(nac_check$dif) | nac_check$dif != 0)) {
   warning("Nacional no cuadra con el conteo directo de df_cat.")
   print(nac_check)
 } else {
@@ -305,19 +332,45 @@ if (any(nac_check$dif != 0)) {
 # en nacional), de modo que la suma comunal puede ser menor o igual al
 # nacional, jamas mayor. n_categorizados es constante por celda comunal, por
 # eso se toma distinct antes de sumar (evita multiplicar por las 4 categorias).
-suma_comunal <- df_comuna |>
+suma_comunal <- df_comuna_pub |>
   dplyr::distinct(cod_entidad, nivel, anio, n_categorizados) |>
   dplyr::summarise(n_sub = sum(n_categorizados), .by = c(nivel, anio))
 part_check <- suma_comunal |>
   dplyr::left_join(control_nac, by = c("nivel", "anio")) |>
   dplyr::mutate(exceso = .data$n_sub - .data$n_control)
-if (any(part_check$exceso > 0)) {
-  warning("Suma comunal de EE excede el total nacional (particion imposible).")
-  print(dplyr::filter(part_check, .data$exceso > 0))
+if (any(is.na(part_check$exceso) | part_check$exceso > 0)) {
+  warning("Suma comunal de EE excede el total nacional, o hay comunas sin total nacional (particion imposible).")
+  print(dplyr::filter(part_check, is.na(.data$exceso) | .data$exceso > 0))
 } else {
   message("    OK: suma comunal <= nacional por nivel x anio (particion valida).")
 }
 
+# 6.6 — Cobertura parcial: las celdas de un anio parcial son solo de los SLEP
+# declarados, y cada SLEP declarado tiene al menos una celda en ese anio.
+celdas_parc <- df_territorial |>
+  dplyr::filter(.data$anio %in% ANIOS_PARCIALES) |>
+  dplyr::distinct(tipo_entidad, cod_entidad, anio)
+fuera_parc <- celdas_parc |>
+  dplyr::filter(
+    .data$tipo_entidad != "slep" |
+      !(paste(.data$anio, .data$cod_entidad) %in%
+          paste(CELDAS_PARCIALES$anio, CELDAS_PARCIALES$cod_slep))
+  )
+sin_celda <- CELDAS_PARCIALES |>
+  dplyr::filter(!(paste(.data$anio, .data$cod_slep) %in%
+                    paste(celdas_parc$anio, celdas_parc$cod_entidad)))
+if (nrow(fuera_parc) > 0 || nrow(sin_celda) > 0) {
+  stop(sprintf(
+    "Cobertura parcial: %d celdas fuera de los SLEP declarados y %d SLEP declarados sin celda.",
+    nrow(fuera_parc), nrow(sin_celda)
+  ))
+} else if (length(ANIOS_PARCIALES) > 0) {
+  message(sprintf(
+    "    OK: anios parciales (%s) publicados solo en los SLEP declarados.",
+    paste(ANIOS_PARCIALES, collapse = ", ")
+  ))
+}
+
 
 # ============================================================================
 # Bloque 7 — EE sin categoria vigente (seccion aparte del motor)
@@ -375,6 +428,7 @@ sv_nacional <- df_cat |>
   contar_sin_vigente()
 
 df_sin_vigente <- dplyr::bind_rows(sv_comuna, sv_slep, sv_region, sv_nacional) |>
+  filtrar_cobertura() |>
   dplyr::arrange(tipo_entidad, cod_entidad, nivel, anio, motivo_sin_categoria)
 
 message(sprintf(
diff --git a/30_procesamiento/33_app.jsx b/30_procesamiento/33_app.jsx
index 4310d79..d341ab9 100644
--- a/30_procesamiento/33_app.jsx
+++ b/30_procesamiento/33_app.jsx
@@ -42,7 +42,18 @@
 const CatData = (function () {
   const M = DATA.meta;
   const YEARS = M.anios.slice().sort((a, b) => a - b);
-  const ANIO_VIGENTE = M.anio_vigente;
+  const ANIO_VIGENTE = M.anio_vigente; // vigente nacional
+  // Cobertura parcial (D-S33-9): un año con datos solo para algunos SLEP. Ahí y
+  // en sus establecimientos ese año es el vigente; en comunas, regiones, el país
+  // y los demás SLEP manda el vigente nacional (ANIO_VIGENTE).
+  const COBERTURA = (M.cobertura_parcial || []).map((c) => ({
+    anio: c.anio,
+    sleps: new Set((c.cod_slep || []).map(String)),
+    nombres: (c.nombre_slep || []).slice(),
+  }));
+  const ANIOS_PARCIALES = new Set(COBERTURA.map((c) => c.anio));
+  // Años con cobertura nacional completa: la serie común a todo territorio.
+  const YEARS_BASE = YEARS.filter((y) => !ANIOS_PARCIALES.has(y));
   // Anio vigente de matricula (tamano), separado del de categoria. La tarjeta
   // de tamano de la fila de EE usa este; la trayectoria/serie usan ANIO_VIGENTE.
   const ANIO_MAT_VIGENTE = M.anio_matricula_vigente || M.anio_vigente;
@@ -98,6 +109,35 @@ const CatData = (function () {
     return Array.from(by.values()).sort((a, b) => a.nom.localeCompare(b.nom, "es"));
   })();
 
+  // RBD -> años parciales que lo cubren (por su SLEP declarado).
+  const RBD_PARCIALES = new Map();
+  (DATA.sleps || []).forEach((r) => {
+    COBERTURA.forEach((c) => {
+      if (!c.sleps.has(String(r.cod_slep))) return;
+      const k = String(r.rbd);
+      if (!RBD_PARCIALES.has(k)) RBD_PARCIALES.set(k, []);
+      if (!RBD_PARCIALES.get(k).includes(c.anio)) RBD_PARCIALES.get(k).push(c.anio);
+    });
+  });
+
+  // Años parciales que cubren por completo a una entidad: un SLEP declarado o
+  // un establecimiento de uno. Comunas y regiones nunca (D-S33-9, opción A).
+  function aniosParcialesDe(entity) {
+    if (!entity) return [];
+    if (entity.kind === "slep")
+      return COBERTURA.filter((c) => c.sleps.has(String(entity.cod))).map((c) => c.anio);
+    if (entity.kind === "establecimiento")
+      return (RBD_PARCIALES.get(String(entity.cod)) || []).slice();
+    return [];
+  }
+  // Años de la serie de una entidad y su año vigente (el más reciente).
+  function aniosDe(entity) {
+    return YEARS_BASE.concat(aniosParcialesDe(entity)).sort((a, b) => a - b);
+  }
+  function anioVigenteDe(entity) {
+    return Math.max(ANIO_VIGENTE, ...aniosParcialesDe(entity));
+  }
+
   // ---- Índice territorial: (tipo|cod|nivel|anio) -> {categoria: {n_ee, pct}, total} ----
   const T = DATA.territorial;
   const TER_IX = new Map();
@@ -245,11 +285,11 @@ const CatData = (function () {
     return out.sort((a, b) => a.cod_ense2.localeCompare(b.cod_ense2));
   }
 
-  // Serie de matrícula del nivel (básica|media) a lo largo de todos los años
-  // disponibles, ascendente. Cada item: {anio, mat} (mat puede ser null si el EE
-  // no tiene ese nivel ese año). Insumo para la evolución de tamaño en la ficha.
+  // Serie de matrícula del nivel (básica|media) a lo largo de los años con
+  // cobertura nacional, ascendente. Cada item: {anio, mat} (mat puede ser null si
+  // el EE no tiene ese nivel ese año). Insumo para la evolución de tamaño.
   function matriculaSerieNivel(rbd, nivel) {
-    return YEARS.map((y) => ({
+    return YEARS_BASE.map((y) => ({
       anio: y,
       mat: matriculaNivel(rbd, nivel, y),
     }));
@@ -289,21 +329,24 @@ const CatData = (function () {
   })();
 
   // Lista de EE de una entidad en un nivel, con categoría vigente y trayectoria.
-  // Solo EE que tienen alguna medición en ese nivel.
+  // Solo EE que tienen alguna medición en ese nivel. Años y vigente son los de
+  // la entidad consultada (D-S33-9).
   function getEstablecimientos(entity, nivel) {
     const rbds = rbdsDeEntidad(entity);
+    const anios = aniosDe(entity);
+    const anioVig = anioVigenteDe(entity);
     const out = [];
     rbds.forEach((rbd) => {
       const traj = RBD_TRAJ.get(rbd + "|" + nivel);
       if (!traj) return; // este EE no rinde este nivel
       const mtraj = RBD_MOTIVO.get(rbd + "|" + nivel) || null;
       const m = RBD_META.get(rbd);
-      const serie = YEARS.map((y) => ({
+      const serie = anios.map((y) => ({
         anio: y,
         categoria: traj.has(y) ? traj.get(y) : null,
         motivo: mtraj && mtraj.has(y) ? mtraj.get(y) : null,
       }));
-      const vigente = traj.has(ANIO_VIGENTE) ? traj.get(ANIO_VIGENTE) : null;
+      const vigente = traj.has(anioVig) ? traj.get(anioVig) : null;
       out.push({
         rbd,
         nom: m.nom || "RBD " + rbd,
@@ -311,6 +354,7 @@ const CatData = (function () {
         cod_com: m.cod_com,
         cod_depe2: m.cod_depe2,
         vigente,
+        anio_vigente: anioVig,
         serie,
         nivel,
         mat_nivel_vig: matriculaNivel(rbd, nivel, ANIO_MAT_VIGENTE),
@@ -353,7 +397,12 @@ const CatData = (function () {
   }
   return {
     YEARS,
+    YEARS_BASE,
     ANIO_VIGENTE,
+    COBERTURA,
+    aniosParcialesDe,
+    aniosDe,
+    anioVigenteDe,
     ANIO_MAT_VIGENTE,
     CATEGORIAS,
     CAT_COLORS,
@@ -389,6 +438,26 @@ function fmtInt(v) {
   if (v == null) return "—";
   return v.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ".");
 }
+// Años como tramos: [2016, 2017, 2018, 2019, 2026] -> "2016–2019 y 2026".
+function fmtRangoAnios(anios) {
+  const tramos = [];
+  anios
+    .slice()
+    .sort((a, b) => a - b)
+    .forEach((y) => {
+      const t = tramos[tramos.length - 1];
+      if (t && y === t[1] + 1) t[1] = y;
+      else tramos.push([y, y]);
+    });
+  const txt = tramos.map((t) => (t[0] === t[1] ? String(t[0]) : t[0] + "–" + t[1]));
+  if (txt.length <= 1) return txt[0] || "";
+  return txt.slice(0, -1).join(", ") + " y " + txt[txt.length - 1];
+}
+// Nombres de SLEP en prosa: "el SLEP A" o "los SLEP A y B".
+function fmtSleps(nombres) {
+  if (nombres.length === 1) return "el SLEP " + nombres[0];
+  return "los SLEP " + nombres.slice(0, -1).join(", ") + " y " + nombres[nombres.length - 1];
+}
 
 // ============================================================
 // Narrativa territorial — arma el párrafo de resumen por composición.
@@ -396,13 +465,20 @@ function fmtInt(v) {
 // <strong>). Maneja casos borde: categorías con 0 EE se omiten; el sujeto
 // cambia según el tipo de entidad. La matrícula contrasta desempeño "Medio
 // o Alto" vs "Insuficiente" (Medio-Bajo se omite del párrafo de matrícula);
-// anclada a la matrícula vigente (2025), la categoría sigue siendo 2019.
+// anclada a la matrícula vigente (2025); la categoría es la del año vigente de
+// la entidad (2026 en un SLEP con cobertura parcial, 2019 en el resto).
 // Los porcentajes de matrícula se calculan sobre el total del nivel, así que
 // al omitir Medio-Bajo los dos tramos no suman 100% (queda implícito).
 // ============================================================
 function narrativaTerritorial(entity, nivel, dist, porCat) {
   const nivelLbl = CatData.NIVELES[nivel] || nivel;
-  const anioCat = CatData.ANIO_VIGENTE; // 2019
+  const anioCat = CatData.anioVigenteDe(entity);
+  // Cola de la frase 1: fuera de la cobertura parcial, el año vigente ya no es
+  // el más reciente con alguna clasificación, sino el último nacional.
+  const colaAnio =
+    CatData.COBERTURA.length > 0 && CatData.aniosParcialesDe(entity).length === 0
+      ? ", el último año con categorización para todo el país."
+      : ", el año más reciente para el cual existe una clasificación.";
   const anioMat = CatData.ANIO_MAT_VIGENTE; // 2025
   const total = dist.total;
   let kk = 0;
@@ -466,7 +542,7 @@ function narrativaTerritorial(entity, nivel, dist, porCat) {
     bNom(entity.nom),
     " tiene " + nivelLbl + " categorizada al año ",
     b(anioCat),
-    ", el año más reciente para el cual existe una clasificación.",
+    colaAnio,
   ] : [
     sujetoPre,
     bNom(entity.nom),
@@ -480,7 +556,7 @@ function narrativaTerritorial(entity, nivel, dist, porCat) {
       (total === 1 ? "categorizado" : "categorizados") +
       " al año ",
     b(anioCat),
-    ", el año más reciente para el cual existe una clasificación.",
+    colaAnio,
   ];
 
   // Frase 2: distribución por categoría, omitiendo las de 0 EE.
@@ -593,7 +669,9 @@ function Header() {
             <span className="app-title-sub"> — distribución de establecimientos</span>
           </h1>
           <p className="app-subtitle">
-            Datos 2016–2019 · Sistema de Aseguramiento de la Calidad de la Educación
+            {"Datos " +
+              fmtRangoAnios(CatData.YEARS) +
+              " · Sistema de Aseguramiento de la Calidad de la Educación"}
           </p>
           <p className="app-objective">
             Herramienta de análisis interno del SLEP Costa Central para visualizar cómo se
@@ -601,6 +679,19 @@ function Header() {
             Medio, Medio-Bajo, Insuficiente), comparando comunas, SLEPs, regiones o un
             establecimiento individual.
           </p>
+          {/* #15 (D-S33-9): aviso de cobertura parcial, uno por año parcial */}
+          {CatData.COBERTURA.map((c) => (
+            <p key={c.anio} className="app-aviso-cobertura" role="note">
+              <strong>{"Cobertura parcial de " + c.anio + ":"}</strong>
+              {" la Categoría de Desempeño " +
+                c.anio +
+                " está incorporada solo para " +
+                fmtSleps(c.nombres) +
+                " y sus establecimientos, donde es el año vigente. El resto del país, incluidas sus comunas y regiones, mantiene " +
+                CatData.ANIO_VIGENTE +
+                " como año vigente hasta que se incorpore la base nacional."}
+            </p>
+          ))}
         </div>
       </div>
     </header>
@@ -961,7 +1052,7 @@ function alturaTrayectoria(categoria) {
   const i = CatData.CATEGORIAS.indexOf(categoria);
   return TRAJ_ALTURA_BASE + (i < 0 ? 0 : i) * TRAJ_ALTURA_PASO;
 }
-function Trayectoria({ serie }) {
+function Trayectoria({ serie, anioVigente }) {
   // a4-O1: orden cronológico ascendente: el año más antiguo primero, el vigente al final.
   const ordenada = serie.slice().sort((a, b) => a.anio - b.anio);
   return (
@@ -969,7 +1060,7 @@ function Trayectoria({ serie }) {
       {ordenada.map((p, idx) => {
         const esSi = p.categoria == null || p.categoria === "s/i";
         const color = esSi ? null : CatData.CAT_COLORS[p.categoria];
-        const esVigente = p.anio === CatData.ANIO_VIGENTE;
+        const esVigente = p.anio === anioVigente;
         return (
           <span key={p.anio} className="traj-year">
             <span className={"traj-year-lbl" + (esVigente ? " is-vigente" : "")}>{p.anio}</span>
@@ -1063,7 +1154,7 @@ function EeRow({ ee }) {
             )}
           </span>
         </span>
-        <Trayectoria serie={ee.serie} />
+        <Trayectoria serie={ee.serie} anioVigente={ee.anio_vigente} />
       </div>
       {open && (
         <div className="ee-detail">
@@ -1073,7 +1164,7 @@ function EeRow({ ee }) {
               const sinMedicion = p.categoria == null;
               const esSi = sinMedicion || p.categoria === "s/i";
               const color = esSi ? null : CatData.CAT_COLORS[p.categoria];
-              const esVigente = p.anio === CatData.ANIO_VIGENTE;
+              const esVigente = p.anio === ee.anio_vigente;
               let txt;
               if (sinMedicion) txt = "Sin medición";
               else if (p.categoria === "s/i")
@@ -1249,7 +1340,7 @@ function CatColumn({ categoria, stat, establecimientos, matTotal }) {
 // ============================================================
 // Sección sin categoría vigente
 // ============================================================
-function SinVigente({ sv, listaEE, listaSinMedicion }) {
+function SinVigente({ sv, listaEE, listaSinMedicion, anio }) {
   const motivos = Object.keys(sv);
   const total = motivos.reduce((a, m) => a + sv[m], 0);
   const lista = listaEE || [];
@@ -1261,7 +1352,7 @@ function SinVigente({ sv, listaEE, listaSinMedicion }) {
       <p className="sin-vigente-sub">
         {/* a1-F01: plural concordante */}
         {fmtInt(total)} {total === 1 ? "establecimiento" : "establecimientos"} sin categoría en{" "}
-        {CatData.ANIO_VIGENTE} (conteo oficial).{" "}
+        {anio} (conteo oficial).{" "}
         {total === 1 ? "No entra" : "No entran"} en la distribución de las cuatro categorías.
       </p>
       {motivos.length > 0 && (
@@ -1289,7 +1380,7 @@ function SinVigente({ sv, listaEE, listaSinMedicion }) {
       {listaSM.length > 0 && (
         <div className="sin-vigente-lista">
           <span className="sin-vigente-lista-head">
-            Sin categoría de desempeño en {CatData.ANIO_VIGENTE} ({fmtInt(listaSM.length)}) · click
+            Sin categoría de desempeño en {anio} ({fmtInt(listaSM.length)}) · click
             para ver su trayectoria
           </span>
           <ul className="cat-col-list sin-vigente-ul">
@@ -1408,6 +1499,7 @@ function distEntidadComparativa(entity, nivel, depActiva) {
     total: categorizados,
     sinVigente,
     matTotalNivel,
+    anio: CatData.anioVigenteDe(entity), // año vigente de la entidad (D-S33-9)
   };
 }
 function ComparativaSheet({ nivel, depActiva, onDepChange }) {
@@ -1567,7 +1659,7 @@ function ComparativaSheet({ nivel, depActiva, onDepChange }) {
                   >
                     {col.entity.nom}
                     <span className="cmp-th-kind">
-                      {KIND_LBL[col.entity.kind] || col.entity.kind}
+                      {(KIND_LBL[col.entity.kind] || col.entity.kind) + " · " + col.dist.anio}
                     </span>
                   </th>
                 ))}
@@ -1649,7 +1741,7 @@ function ComparativaSheet({ nivel, depActiva, onDepChange }) {
                 >
                   {/* a2-T2.2 (F09-B): esta fila suma s/i y sin medición; su rótulo lo dice
                       (la caja de la vista por territorio sigue siendo el conteo oficial). */}
-                  Sin categoría en {CatData.ANIO_VIGENTE} (incluye sin medición)
+                  Sin categoría en el año vigente (incluye sin medición)
                 </td>
                 {cols.map((col, ci) => (
                   <td
@@ -1698,6 +1790,15 @@ function ComparativaSheet({ nivel, depActiva, onDepChange }) {
 // ============================================================
 function NotasMetodologicas() {
   const [abierto, setAbierto] = React.useState(false);
+  // Texto de la vigencia por territorio (D-S33-9) y de la cobertura parcial.
+  const parciales = CatData.COBERTURA;
+  const textoVigencia =
+    parciales.length === 0
+      ? String(CatData.ANIO_VIGENTE)
+      : parciales.map((c) => c.anio + " en " + fmtSleps(c.nombres) + " y sus establecimientos").join("; ") +
+        "; " +
+        CatData.ANIO_VIGENTE +
+        " en el resto del país";
   return (
     <footer className="app-footer">
       <button
@@ -1827,12 +1928,12 @@ function NotasMetodologicas() {
             <div className="note">
               <h4>Categoría vigente</h4>
               <p>
-                La categoría que se muestra para cada establecimiento es la de su
-                <b> último año disponible</b> ({CatData.ANIO_VIGENTE}). La trayectoria histórica a
-                la derecha de cada fila muestra la categoría año a año.
+                La categoría que se muestra para cada establecimiento es la del
+                <b> año vigente del territorio consultado</b> ({textoVigencia}). La trayectoria
+                histórica a la derecha de cada fila muestra la categoría año a año.
               </p>
               <p>
-                Los establecimientos <b>sin categoría en el último año</b> (por ejemplo, los que no
+                Los establecimientos <b>sin categoría en el año vigente</b> (por ejemplo, los que no
                 rindieron las evaluaciones requeridas ese año) se reportan aparte y{" "}
                 <b>no entran en el denominador</b> de la distribución. Por eso cada territorio
                 informa, junto a su total categorizado, el número de establecimientos sin categoría
@@ -1842,25 +1943,37 @@ function NotasMetodologicas() {
             <div className="note">
               <h4>Cobertura temporal</h4>
               <p>
-                La serie cubre <b>2016 a 2019</b>. La Categoría de Desempeño en enseñanza básica
-                está disponible desde 2016 y en enseñanza media desde 2017. La enseñanza básica y la
-                media <b>nunca se combinan</b> en una misma cifra: el selector de nivel gobierna
-                toda la vista.
+                La serie cubre <b>{fmtRangoAnios(CatData.YEARS)}</b>. La Categoría de Desempeño en
+                enseñanza básica está disponible desde 2016 y en enseñanza media desde 2017. La
+                enseñanza básica y la media <b>nunca se combinan</b> en una misma cifra: el
+                selector de nivel gobierna toda la vista.
               </p>
+              {parciales.map((c) => (
+                <p key={c.anio}>
+                  El año <b>{c.anio}</b> tiene <b>cobertura parcial</b>: en esta versión incluye
+                  solo {fmtSleps(c.nombres)}, con la categoría recopilada desde la ficha de cada
+                  establecimiento en el portal de la Agencia. El resto del país se incorporará
+                  cuando se disponga de la base nacional.
+                </p>
+              ))}
               <p>
                 El <b>Simce 2019</b> se aplicó sin condiciones óptimas (estallido social) y se
-                mantuvo la última categoría sin consecuencias. En{" "}
-                <b>2020 y 2021 no hubo categorización</b> por la suspensión del Simce durante la
-                pandemia, y el{" "}<b>Simce 2022</b>, aunque se aplicó, no se usó para ordenar. La
-                próxima categorización se realizará con los <b>resultados del Simce 2025</b>, una
-                vez que la Agencia de Calidad los procese y publique.
+                mantuvo la última categoría sin consecuencias. En <b>2020</b> se repitió la
+                categoría de 2019 (misma base de cálculo) y <b>entre 2021 y 2025 no hubo una
+                nueva categorización</b>; el <b>Simce 2022</b>, aunque se aplicó, no se usó para
+                ordenar. La <b>Categoría de Desempeño 2026</b> se calculó con resultados hasta
+                2025.
               </p>
             </div>
           </div>
           <div className="notes-sources">
-            Fuente: Agencia de Calidad de la Educación, Categoría de Desempeño por establecimiento
-            (enseñanza básica y media), 2016–2019. Información pública disponible en el portal de la
-            Agencia.
+            {"Fuente: Agencia de Calidad de la Educación, Categoría de Desempeño por establecimiento (enseñanza básica y media), " +
+              fmtRangoAnios(CatData.YEARS_BASE) +
+              ", bases públicas" +
+              parciales
+                .map((c) => "; " + c.anio + ", ficha de cada establecimiento en el portal de la Agencia, recopilada para " + fmtSleps(c.nombres))
+                .join("") +
+              ". Información pública disponible en el portal de la Agencia."}
           </div>
         </div>
       )}
@@ -1893,7 +2006,8 @@ function App() {
   const [hoja, setHoja] = React.useState("territorio"); // territorio | comparar
   const [cmpDep, setCmpDep] = React.useState(null); // null = todas las dependencias
 
-  const sv = CatData.getSinVigente(entity.kind, entity.cod, nivel, CatData.ANIO_VIGENTE);
+  const anioVig = CatData.anioVigenteDe(entity); // año vigente de la entidad (D-S33-9)
+  const sv = CatData.getSinVigente(entity.kind, entity.cod, nivel, anioVig);
   const establecimientos = CatData.getEstablecimientos(entity, nivel);
 
   // Comunas presentes en la entidad (para el filtro).
@@ -1953,8 +2067,8 @@ function App() {
   // Población coherente con el conteo del parquet.
   const sinVigenteEE = eeVisibles.filter((ee) => ee.vigente === "s/i");
 
-  // EE sin medición en el año vigente (vigente null: no tienen fila 2019 en su
-  // trayectoria). Bucket distinto de "s/i"; no entra en el conteo del parquet
+  // EE sin medición en el año vigente (vigente null: no tienen fila de ese año
+  // en su trayectoria). Bucket distinto de "s/i"; no entra en el conteo del parquet
   // ni en la distribución de las cuatro categorías. Solo navegación.
   const sinMedicionEE = eeVisibles.filter((ee) => ee.vigente === null);
   const toggle = (setter) => (cod) =>
@@ -2023,7 +2137,7 @@ function App() {
           />
           <div className="traj-legend">
             <span className="traj-legend-head">
-              Trayectoria {CatData.YEARS[0]}–{CatData.YEARS[CatData.YEARS.length - 1]}
+              {"Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity))}
             </span>
             <div className="traj-legend-items">
               {CatData.CATEGORIAS.map((c) => (
@@ -2059,7 +2173,12 @@ function App() {
               />
             ))}
           </div>
-          <SinVigente sv={sv} listaEE={sinVigenteEE} listaSinMedicion={sinMedicionEE} />
+          <SinVigente
+            sv={sv}
+            listaEE={sinVigenteEE}
+            listaSinMedicion={sinMedicionEE}
+            anio={anioVig}
+          />
         </main>
       ) : (
         <main className="app-main">
@@ -2067,7 +2186,7 @@ function App() {
             <span className="terr-summary-name">Comparación entre territorios</span>
             <span className="terr-summary-meta">
               Distribución de establecimientos por categoría · conteo de EE ·{" "}
-              {CatData.NIVELES[nivel]} · año {CatData.ANIO_VIGENTE}
+              {CatData.NIVELES[nivel]} · año vigente de cada territorio (bajo su nombre)
             </span>
           </div>
           <ComparativaSheet nivel={nivel} depActiva={cmpDep} onDepChange={setCmpDep} />
diff --git a/30_procesamiento/33_generar_html.R b/30_procesamiento/33_generar_html.R
index 2067574..8f1e57d 100644
--- a/30_procesamiento/33_generar_html.R
+++ b/30_procesamiento/33_generar_html.R
@@ -32,8 +32,11 @@
 # Decisiones metodológicas (sesión 3):
 #   - Sin ponderación por matrícula, sin GSE: agregación = conteo de EE.
 #   - Distribución territorial sobre EE categorizados (s/i va aparte).
-#   - Cobertura 2016-2019; año vigente = 2019. Trayectoria sin hueco de
-#     pandemia (no ocurre en el rango). Ver decisiones/.
+#   - Cobertura 2016-2019 y 2026. Año vigente nacional = 2019
+#     (ANIO_VIGENTE_NACIONAL); 2026 con cobertura parcial: vigente solo en los
+#     SLEP de COBERTURA_PARCIAL y sus establecimientos (D-S33-9, sesión 33).
+#     El motor recibe ambos en meta (anio_vigente y cobertura_parcial) y decide
+#     el año vigente de cada territorio. Ver decisiones/.
 #
 # Nota (sesión 17, desacople de grado): el motor dejó de consumir el desglose
 #   por grado en la sesión 16 (c.79, retiro de código muerto). Este generador
@@ -165,17 +168,30 @@ message("[2] Construyendo JSON...")
 anios_disp <- sort(unique(as.integer(df_ter$anio)))
 
 # Anio vigente de matricula (tamano), separado del de categoria. La categoria
-# cubre 2016-2019 (anio_vigente); la matricula viaja 2016-2025 como contexto de
+# cubre 2016-2019 y 2026 (anio_vigente nacional 2019); la matricula viaja
+# 2016-2025 como contexto de
 # tamano. Convivencia (D19, sesion 12): el tamano vigente es el ultimo anio con
 # dato de matricula; dinamico para no tocar codigo al ampliar cobertura (A17).
 anios_mat <- sort(unique(as.integer(df_mat$anio)))
 
+# Cobertura parcial (D-S33-9): un objeto por anio parcial, con los cod_slep
+# declarados y sus nombres (el motor los usa en el aviso de cobertura).
+cobertura_lst <- lapply(names(COBERTURA_PARCIAL), function(a) {
+  cods <- COBERTURA_PARCIAL[[a]]
+  noms <- vapply(cods, function(cd) {
+    n <- unique(df_slep$nombre_slep[as.character(df_slep$cod_slep) == cd])
+    if (length(n) != 1) stop("cod_slep sin nombre unico en sleps_chile: ", cd)
+    n
+  }, character(1), USE.NAMES = FALSE)
+  list(anio = as.integer(a), cod_slep = I(cods), nombre_slep = I(noms))
+})
+
 # Strings no-ASCII con intToUtf8() / \uXXXX para evitar bug de locale C
 # (literales no-ASCII quedan con Encoding desconocido y jsonlite los rompe).
 meta <- list(
   fecha_generacion = format(Sys.Date()),
   anios            = anios_disp,
-  anio_vigente     = max(anios_disp),
+  anio_vigente     = ANIO_VIGENTE_NACIONAL,  # vigente nacional (D-S33-9)
   anio_matricula_vigente = max(anios_mat),  # tamano vigente (convivencia D19)
   niveles = list(
     "basica" = "Educaci\u00f3n B\u00e1sica",
@@ -187,7 +203,8 @@ meta <- list(
   motivos    = MOTIVO_LABELS,
   depe_labels = DEPE_LABELS,
   ense2_labels = ENSE2_LABELS,
-  ense2_a_nivel = ENSE2_A_NIVEL
+  ense2_a_nivel = ENSE2_A_NIVEL,
+  cobertura_parcial = cobertura_lst
 )
 
 # --- Catálogo de comunas ---
@@ -332,7 +349,10 @@ stopifnot(
     all(unique(territorial_lst$categoria) %in% CAT_ORDEN),
   "niveles inesperados" =
     all(unique(territorial_lst$nivel) %in% c("basica", "media")),
-  "nacional ausente" = "nacional" %in% territorial_lst$tipo_entidad
+  "nacional ausente" = "nacional" %in% territorial_lst$tipo_entidad,
+  "anio vigente nacional fuera de los anios" = ANIO_VIGENTE_NACIONAL %in% anios_disp,
+  "anio parcial fuera de los anios" =
+    all(as.integer(names(COBERTURA_PARCIAL)) %in% anios_disp)
 )
 
 # Control: el conteo de filas del JSON calza con los parquets de origen.
@@ -503,7 +523,11 @@ message(sprintf("  SLEPs:         %d (%d RBDs)",
                 dplyr::n_distinct(sleps_lst$cod_slep), nrow(sleps_lst)))
 message(sprintf("  Establec.:     %d RBDs", nrow(establecimientos_lst)))
 message(sprintf("  A\u00f1os:          %s", paste(meta$anios, collapse = ", ")))
-message(sprintf("  A\u00f1o vigente:   %d", meta$anio_vigente))
+message(sprintf("  A\u00f1o vigente:   %d (nacional)", meta$anio_vigente))
+for (cp in cobertura_lst) {
+  message(sprintf("  Cobertura parcial: %d en %s", cp$anio,
+                  paste(cp$nombre_slep, collapse = ", ")))
+}
 message(sprintf("  A\u00f1o matr\u00edcula: %d", meta$anio_matricula_vigente))
 message(sprintf("  Peso HTML:     %.0f KB", tamano_kb))
 message("")
diff --git a/30_procesamiento/33_motor_template.html b/30_procesamiento/33_motor_template.html
index e1d996b..15ff062 100644
--- a/30_procesamiento/33_motor_template.html
+++ b/30_procesamiento/33_motor_template.html
@@ -187,6 +187,16 @@ body {
   border-top: 1px solid rgba(255,246,224,0.15);
 }
 .app-objective strong { font-weight: var(--fw-bold); color: var(--cream); }
+/* #15 (D-S33-9): aviso de cobertura parcial de un año de la Categoría */
+.app-aviso-cobertura {
+  font-family: var(--font-body);
+  color: var(--cream);
+  margin: 14px 0 0 0; font-size: var(--fs-body); line-height: 1.55;
+  padding: 10px 14px;
+  border-left: 4px solid var(--coral);
+  background: rgba(255,246,224,0.08);
+}
+.app-aviso-cobertura strong { font-weight: var(--fw-bold); }
 
 /* Main */
 .app-main { flex: 1; max-width: 1600px; margin: 0 auto; width: 100%; }
@@ -954,7 +964,18 @@ code {
 const CatData = function () {
   const M = DATA.meta;
   const YEARS = M.anios.slice().sort((a, b) => a - b);
-  const ANIO_VIGENTE = M.anio_vigente;
+  const ANIO_VIGENTE = M.anio_vigente; // vigente nacional
+  // Cobertura parcial (D-S33-9): un año con datos solo para algunos SLEP. Ahí y
+  // en sus establecimientos ese año es el vigente; en comunas, regiones, el país
+  // y los demás SLEP manda el vigente nacional (ANIO_VIGENTE).
+  const COBERTURA = (M.cobertura_parcial || []).map(c => ({
+    anio: c.anio,
+    sleps: new Set((c.cod_slep || []).map(String)),
+    nombres: (c.nombre_slep || []).slice()
+  }));
+  const ANIOS_PARCIALES = new Set(COBERTURA.map(c => c.anio));
+  // Años con cobertura nacional completa: la serie común a todo territorio.
+  const YEARS_BASE = YEARS.filter(y => !ANIOS_PARCIALES.has(y));
   // Anio vigente de matricula (tamano), separado del de categoria. La tarjeta
   // de tamano de la fila de EE usa este; la trayectoria/serie usan ANIO_VIGENTE.
   const ANIO_MAT_VIGENTE = M.anio_matricula_vigente || M.anio_vigente;
@@ -1006,6 +1027,33 @@ const CatData = function () {
     return Array.from(by.values()).sort((a, b) => a.nom.localeCompare(b.nom, "es"));
   }();
 
+  // RBD -> años parciales que lo cubren (por su SLEP declarado).
+  const RBD_PARCIALES = new Map();
+  (DATA.sleps || []).forEach(r => {
+    COBERTURA.forEach(c => {
+      if (!c.sleps.has(String(r.cod_slep))) return;
+      const k = String(r.rbd);
+      if (!RBD_PARCIALES.has(k)) RBD_PARCIALES.set(k, []);
+      if (!RBD_PARCIALES.get(k).includes(c.anio)) RBD_PARCIALES.get(k).push(c.anio);
+    });
+  });
+
+  // Años parciales que cubren por completo a una entidad: un SLEP declarado o
+  // un establecimiento de uno. Comunas y regiones nunca (D-S33-9, opción A).
+  function aniosParcialesDe(entity) {
+    if (!entity) return [];
+    if (entity.kind === "slep") return COBERTURA.filter(c => c.sleps.has(String(entity.cod))).map(c => c.anio);
+    if (entity.kind === "establecimiento") return (RBD_PARCIALES.get(String(entity.cod)) || []).slice();
+    return [];
+  }
+  // Años de la serie de una entidad y su año vigente (el más reciente).
+  function aniosDe(entity) {
+    return YEARS_BASE.concat(aniosParcialesDe(entity)).sort((a, b) => a - b);
+  }
+  function anioVigenteDe(entity) {
+    return Math.max(ANIO_VIGENTE, ...aniosParcialesDe(entity));
+  }
+
   // ---- Índice territorial: (tipo|cod|nivel|anio) -> {categoria: {n_ee, pct}, total} ----
   const T = DATA.territorial;
   const TER_IX = new Map();
@@ -1147,11 +1195,11 @@ const CatData = function () {
     return out.sort((a, b) => a.cod_ense2.localeCompare(b.cod_ense2));
   }
 
-  // Serie de matrícula del nivel (básica|media) a lo largo de todos los años
-  // disponibles, ascendente. Cada item: {anio, mat} (mat puede ser null si el EE
-  // no tiene ese nivel ese año). Insumo para la evolución de tamaño en la ficha.
+  // Serie de matrícula del nivel (básica|media) a lo largo de los años con
+  // cobertura nacional, ascendente. Cada item: {anio, mat} (mat puede ser null si
+  // el EE no tiene ese nivel ese año). Insumo para la evolución de tamaño.
   function matriculaSerieNivel(rbd, nivel) {
-    return YEARS.map(y => ({
+    return YEARS_BASE.map(y => ({
       anio: y,
       mat: matriculaNivel(rbd, nivel, y)
     }));
@@ -1191,21 +1239,24 @@ const CatData = function () {
   }();
 
   // Lista de EE de una entidad en un nivel, con categoría vigente y trayectoria.
-  // Solo EE que tienen alguna medición en ese nivel.
+  // Solo EE que tienen alguna medición en ese nivel. Años y vigente son los de
+  // la entidad consultada (D-S33-9).
   function getEstablecimientos(entity, nivel) {
     const rbds = rbdsDeEntidad(entity);
+    const anios = aniosDe(entity);
+    const anioVig = anioVigenteDe(entity);
     const out = [];
     rbds.forEach(rbd => {
       const traj = RBD_TRAJ.get(rbd + "|" + nivel);
       if (!traj) return; // este EE no rinde este nivel
       const mtraj = RBD_MOTIVO.get(rbd + "|" + nivel) || null;
       const m = RBD_META.get(rbd);
-      const serie = YEARS.map(y => ({
+      const serie = anios.map(y => ({
         anio: y,
         categoria: traj.has(y) ? traj.get(y) : null,
         motivo: mtraj && mtraj.has(y) ? mtraj.get(y) : null
       }));
-      const vigente = traj.has(ANIO_VIGENTE) ? traj.get(ANIO_VIGENTE) : null;
+      const vigente = traj.has(anioVig) ? traj.get(anioVig) : null;
       out.push({
         rbd,
         nom: m.nom || "RBD " + rbd,
@@ -1213,6 +1264,7 @@ const CatData = function () {
         cod_com: m.cod_com,
         cod_depe2: m.cod_depe2,
         vigente,
+        anio_vigente: anioVig,
         serie,
         nivel,
         mat_nivel_vig: matriculaNivel(rbd, nivel, ANIO_MAT_VIGENTE),
@@ -1255,7 +1307,12 @@ const CatData = function () {
   }
   return {
     YEARS,
+    YEARS_BASE,
     ANIO_VIGENTE,
+    COBERTURA,
+    aniosParcialesDe,
+    aniosDe,
+    anioVigenteDe,
     ANIO_MAT_VIGENTE,
     CATEGORIAS,
     CAT_COLORS,
@@ -1291,6 +1348,22 @@ function fmtInt(v) {
   if (v == null) return "—";
   return v.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ".");
 }
+// Años como tramos: [2016, 2017, 2018, 2019, 2026] -> "2016–2019 y 2026".
+function fmtRangoAnios(anios) {
+  const tramos = [];
+  anios.slice().sort((a, b) => a - b).forEach(y => {
+    const t = tramos[tramos.length - 1];
+    if (t && y === t[1] + 1) t[1] = y;else tramos.push([y, y]);
+  });
+  const txt = tramos.map(t => t[0] === t[1] ? String(t[0]) : t[0] + "–" + t[1]);
+  if (txt.length <= 1) return txt[0] || "";
+  return txt.slice(0, -1).join(", ") + " y " + txt[txt.length - 1];
+}
+// Nombres de SLEP en prosa: "el SLEP A" o "los SLEP A y B".
+function fmtSleps(nombres) {
+  if (nombres.length === 1) return "el SLEP " + nombres[0];
+  return "los SLEP " + nombres.slice(0, -1).join(", ") + " y " + nombres[nombres.length - 1];
+}
 
 // ============================================================
 // Narrativa territorial — arma el párrafo de resumen por composición.
@@ -1298,13 +1371,17 @@ function fmtInt(v) {
 // <strong>). Maneja casos borde: categorías con 0 EE se omiten; el sujeto
 // cambia según el tipo de entidad. La matrícula contrasta desempeño "Medio
 // o Alto" vs "Insuficiente" (Medio-Bajo se omite del párrafo de matrícula);
-// anclada a la matrícula vigente (2025), la categoría sigue siendo 2019.
+// anclada a la matrícula vigente (2025); la categoría es la del año vigente de
+// la entidad (2026 en un SLEP con cobertura parcial, 2019 en el resto).
 // Los porcentajes de matrícula se calculan sobre el total del nivel, así que
 // al omitir Medio-Bajo los dos tramos no suman 100% (queda implícito).
 // ============================================================
 function narrativaTerritorial(entity, nivel, dist, porCat) {
   const nivelLbl = CatData.NIVELES[nivel] || nivel;
-  const anioCat = CatData.ANIO_VIGENTE; // 2019
+  const anioCat = CatData.anioVigenteDe(entity);
+  // Cola de la frase 1: fuera de la cobertura parcial, el año vigente ya no es
+  // el más reciente con alguna clasificación, sino el último nacional.
+  const colaAnio = CatData.COBERTURA.length > 0 && CatData.aniosParcialesDe(entity).length === 0 ? ", el último año con categorización para todo el país." : ", el año más reciente para el cual existe una clasificación.";
   const anioMat = CatData.ANIO_MAT_VIGENTE; // 2025
   const total = dist.total;
   let kk = 0;
@@ -1345,7 +1422,7 @@ function narrativaTerritorial(entity, nivel, dist, porCat) {
   }
   const eeLbl = total === 1 ? "establecimiento" : "establecimientos";
   // a2-T2.3 (D-03, frase 1): variante para un establecimiento como sujeto.
-  const frase1 = entity.kind === "establecimiento" ? [sujetoPre, bNom(entity.nom), " tiene " + nivelLbl + " categorizada al año ", b(anioCat), ", el año más reciente para el cual existe una clasificación."] : [sujetoPre, bNom(entity.nom), " tiene ", b(fmtInt(total)), " " + eeLbl + " con " + nivelLbl + " " + (total === 1 ? "categorizado" : "categorizados") + " al año ", b(anioCat), ", el año más reciente para el cual existe una clasificación."];
+  const frase1 = entity.kind === "establecimiento" ? [sujetoPre, bNom(entity.nom), " tiene " + nivelLbl + " categorizada al año ", b(anioCat), colaAnio] : [sujetoPre, bNom(entity.nom), " tiene ", b(fmtInt(total)), " " + eeLbl + " con " + nivelLbl + " " + (total === 1 ? "categorizado" : "categorizados") + " al año ", b(anioCat), colaAnio];
 
   // Frase 2: distribución por categoría, omitiendo las de 0 EE.
   // "Un X% de estos establecimientos está en nivel de desempeño Alto, un Y%
@@ -1434,9 +1511,13 @@ function Header() {
     className: "app-title-sub"
   }, " — distribución de establecimientos")), /*#__PURE__*/React.createElement("p", {
     className: "app-subtitle"
-  }, "Datos 2016–2019 · Sistema de Aseguramiento de la Calidad de la Educación"), /*#__PURE__*/React.createElement("p", {
+  }, "Datos " + fmtRangoAnios(CatData.YEARS) + " · Sistema de Aseguramiento de la Calidad de la Educación"), /*#__PURE__*/React.createElement("p", {
     className: "app-objective"
-  }, "Herramienta de análisis interno del SLEP Costa Central para visualizar cómo se distribuyen los establecimientos según su ", /*#__PURE__*/React.createElement("strong", null, "Categoría de Desempeño"), " (Alto, Medio, Medio-Bajo, Insuficiente), comparando comunas, SLEPs, regiones o un establecimiento individual."))));
+  }, "Herramienta de análisis interno del SLEP Costa Central para visualizar cómo se distribuyen los establecimientos según su ", /*#__PURE__*/React.createElement("strong", null, "Categoría de Desempeño"), " (Alto, Medio, Medio-Bajo, Insuficiente), comparando comunas, SLEPs, regiones o un establecimiento individual."), CatData.COBERTURA.map(c => /*#__PURE__*/React.createElement("p", {
+    key: c.anio,
+    className: "app-aviso-cobertura",
+    role: "note"
+  }, /*#__PURE__*/React.createElement("strong", null, "Cobertura parcial de " + c.anio + ":"), " la Categoría de Desempeño " + c.anio + " está incorporada solo para " + fmtSleps(c.nombres) + " y sus establecimientos, donde es el año vigente. El resto del país, incluidas sus comunas y regiones, mantiene " + CatData.ANIO_VIGENTE + " como año vigente hasta que se incorpore la base nacional.")))));
 }
 function Segmented({
   value,
@@ -1722,7 +1803,8 @@ function alturaTrayectoria(categoria) {
   return TRAJ_ALTURA_BASE + (i < 0 ? 0 : i) * TRAJ_ALTURA_PASO;
 }
 function Trayectoria({
-  serie
+  serie,
+  anioVigente
 }) {
   // a4-O1: orden cronológico ascendente: el año más antiguo primero, el vigente al final.
   const ordenada = serie.slice().sort((a, b) => a.anio - b.anio);
@@ -1731,7 +1813,7 @@ function Trayectoria({
   }, ordenada.map((p, idx) => {
     const esSi = p.categoria == null || p.categoria === "s/i";
     const color = esSi ? null : CatData.CAT_COLORS[p.categoria];
-    const esVigente = p.anio === CatData.ANIO_VIGENTE;
+    const esVigente = p.anio === anioVigente;
     return /*#__PURE__*/React.createElement("span", {
       key: p.anio,
       className: "traj-year"
@@ -1808,7 +1890,8 @@ function EeRow({
   }, "·"), /*#__PURE__*/React.createElement("span", {
     className: "ee-row-matricula"
   }, "Matrícula " + CatData.ANIO_MAT_VIGENTE + ": " + fmtInt(ee.mat_nivel_vig) + " en " + (CatData.NIVELES[ee.nivel] || ee.nivel), ee.mat_total_vig != null && ee.mat_total_vig !== ee.mat_nivel_vig && " · " + fmtInt(ee.mat_total_vig) + " en total")))), /*#__PURE__*/React.createElement(Trayectoria, {
-    serie: ee.serie
+    serie: ee.serie,
+    anioVigente: ee.anio_vigente
   })), open && /*#__PURE__*/React.createElement("div", {
     className: "ee-detail"
   }, /*#__PURE__*/React.createElement("span", {
@@ -1819,7 +1902,7 @@ function EeRow({
     const sinMedicion = p.categoria == null;
     const esSi = sinMedicion || p.categoria === "s/i";
     const color = esSi ? null : CatData.CAT_COLORS[p.categoria];
-    const esVigente = p.anio === CatData.ANIO_VIGENTE;
+    const esVigente = p.anio === ee.anio_vigente;
     let txt;
     if (sinMedicion) txt = "Sin medición";else if (p.categoria === "s/i") txt = "Sin categoría" + (p.motivo ? " · " + (CatData.MOTIVOS[p.motivo] || p.motivo) : "");else txt = CatData.CAT_LABELS[p.categoria];
     const matNivel = CatData.matriculaNivel(ee.rbd, ee.nivel, p.anio);
@@ -1959,7 +2042,8 @@ function CatColumn({
 function SinVigente({
   sv,
   listaEE,
-  listaSinMedicion
+  listaSinMedicion,
+  anio
 }) {
   const motivos = Object.keys(sv);
   const total = motivos.reduce((a, m) => a + sv[m], 0);
@@ -1972,7 +2056,7 @@ function SinVigente({
     className: "sin-vigente-title"
   }, "Sin categoría vigente"), /*#__PURE__*/React.createElement("p", {
     className: "sin-vigente-sub"
-  }, fmtInt(total), " ", total === 1 ? "establecimiento" : "establecimientos", " sin categoría en", " ", CatData.ANIO_VIGENTE, " (conteo oficial).", " ", total === 1 ? "No entra" : "No entran", " en la distribución de las cuatro categorías."), motivos.length > 0 && /*#__PURE__*/React.createElement("div", {
+  }, fmtInt(total), " ", total === 1 ? "establecimiento" : "establecimientos", " sin categoría en", " ", anio, " (conteo oficial).", " ", total === 1 ? "No entra" : "No entran", " en la distribución de las cuatro categorías."), motivos.length > 0 && /*#__PURE__*/React.createElement("div", {
     className: "sin-vigente-motivos"
   }, motivos.map(m => /*#__PURE__*/React.createElement("div", {
     key: m,
@@ -1994,7 +2078,7 @@ function SinVigente({
     className: "sin-vigente-lista"
   }, /*#__PURE__*/React.createElement("span", {
     className: "sin-vigente-lista-head"
-  }, "Sin categoría de desempeño en ", CatData.ANIO_VIGENTE, " (", fmtInt(listaSM.length), ") · click para ver su trayectoria"), /*#__PURE__*/React.createElement("ul", {
+  }, "Sin categoría de desempeño en ", anio, " (", fmtInt(listaSM.length), ") · click para ver su trayectoria"), /*#__PURE__*/React.createElement("ul", {
     className: "cat-col-list sin-vigente-ul"
   }, listaSM.map(ee => /*#__PURE__*/React.createElement(EeRow, {
     key: ee.rbd,
@@ -2098,7 +2182,8 @@ function distEntidadComparativa(entity, nivel, depActiva) {
     cats,
     total: categorizados,
     sinVigente,
-    matTotalNivel
+    matTotalNivel,
+    anio: CatData.anioVigenteDe(entity) // año vigente de la entidad (D-S33-9)
   };
 }
 function ComparativaSheet({
@@ -2240,7 +2325,7 @@ function ComparativaSheet({
     }))
   }, col.entity.nom, /*#__PURE__*/React.createElement("span", {
     className: "cmp-th-kind"
-  }, KIND_LBL[col.entity.kind] || col.entity.kind))))), /*#__PURE__*/React.createElement("tbody", null, CatData.CATEGORIAS.map((c, fi) => /*#__PURE__*/React.createElement("tr", {
+  }, (KIND_LBL[col.entity.kind] || col.entity.kind) + " · " + col.dist.anio))))), /*#__PURE__*/React.createElement("tbody", null, CatData.CATEGORIAS.map((c, fi) => /*#__PURE__*/React.createElement("tr", {
     key: c,
     className: hl.fila === fi ? "is-hl-row" : ""
   }, /*#__PURE__*/React.createElement("td", {
@@ -2289,7 +2374,7 @@ function ComparativaSheet({
     style: {
       fontStyle: "italic"
     }
-  }, "Sin categoría en ", CatData.ANIO_VIGENTE, " (incluye sin medición)"), cols.map((col, ci) => /*#__PURE__*/React.createElement("td", {
+  }, "Sin categoría en el año vigente (incluye sin medición)"), cols.map((col, ci) => /*#__PURE__*/React.createElement("td", {
     key: col.entity.kind + col.entity.cod,
     className: clsCol(ci),
     onMouseEnter: () => setHl(h => ({
@@ -2318,6 +2403,9 @@ function ComparativaSheet({
 // ============================================================
 function NotasMetodologicas() {
   const [abierto, setAbierto] = React.useState(false);
+  // Texto de la vigencia por territorio (D-S33-9) y de la cobertura parcial.
+  const parciales = CatData.COBERTURA;
+  const textoVigencia = parciales.length === 0 ? String(CatData.ANIO_VIGENTE) : parciales.map(c => c.anio + " en " + fmtSleps(c.nombres) + " y sus establecimientos").join("; ") + "; " + CatData.ANIO_VIGENTE + " en el resto del país";
   return /*#__PURE__*/React.createElement("footer", {
     className: "app-footer"
   }, /*#__PURE__*/React.createElement("button", {
@@ -2372,11 +2460,13 @@ function NotasMetodologicas() {
     className: "note"
   }, /*#__PURE__*/React.createElement("h4", null, "Sin segmentación por GSE"), /*#__PURE__*/React.createElement("p", null, "Esta herramienta ", /*#__PURE__*/React.createElement("b", null, "no segmenta por grupo socioeconómico (GSE)"), ". La Categoría de Desempeño ya incorpora el contexto socioeconómico de cada establecimiento en su propia construcción, de modo que volver a segmentar por GSE duplicaría una variable que la clasificación ya considera.")), /*#__PURE__*/React.createElement("div", {
     className: "note"
-  }, /*#__PURE__*/React.createElement("h4", null, "Categoría vigente"), /*#__PURE__*/React.createElement("p", null, "La categoría que se muestra para cada establecimiento es la de su", /*#__PURE__*/React.createElement("b", null, " último año disponible"), " (", CatData.ANIO_VIGENTE, "). La trayectoria histórica a la derecha de cada fila muestra la categoría año a año."), /*#__PURE__*/React.createElement("p", null, "Los establecimientos ", /*#__PURE__*/React.createElement("b", null, "sin categoría en el último año"), " (por ejemplo, los que no rindieron las evaluaciones requeridas ese año) se reportan aparte y", " ", /*#__PURE__*/React.createElement("b", null, "no entran en el denominador"), " de la distribución. Por eso cada territorio informa, junto a su total categorizado, el número de establecimientos sin categoría vigente.")), /*#__PURE__*/React.createElement("div", {
+  }, /*#__PURE__*/React.createElement("h4", null, "Categoría vigente"), /*#__PURE__*/React.createElement("p", null, "La categoría que se muestra para cada establecimiento es la del", /*#__PURE__*/React.createElement("b", null, " año vigente del territorio consultado"), " (", textoVigencia, "). La trayectoria histórica a la derecha de cada fila muestra la categoría año a año."), /*#__PURE__*/React.createElement("p", null, "Los establecimientos ", /*#__PURE__*/React.createElement("b", null, "sin categoría en el año vigente"), " (por ejemplo, los que no rindieron las evaluaciones requeridas ese año) se reportan aparte y", " ", /*#__PURE__*/React.createElement("b", null, "no entran en el denominador"), " de la distribución. Por eso cada territorio informa, junto a su total categorizado, el número de establecimientos sin categoría vigente.")), /*#__PURE__*/React.createElement("div", {
     className: "note"
-  }, /*#__PURE__*/React.createElement("h4", null, "Cobertura temporal"), /*#__PURE__*/React.createElement("p", null, "La serie cubre ", /*#__PURE__*/React.createElement("b", null, "2016 a 2019"), ". La Categoría de Desempeño en enseñanza básica está disponible desde 2016 y en enseñanza media desde 2017. La enseñanza básica y la media ", /*#__PURE__*/React.createElement("b", null, "nunca se combinan"), " en una misma cifra: el selector de nivel gobierna toda la vista."), /*#__PURE__*/React.createElement("p", null, "El ", /*#__PURE__*/React.createElement("b", null, "Simce 2019"), " se aplicó sin condiciones óptimas (estallido social) y se mantuvo la última categoría sin consecuencias. En", " ", /*#__PURE__*/React.createElement("b", null, "2020 y 2021 no hubo categorización"), " por la suspensión del Simce durante la pandemia, y el", " ", /*#__PURE__*/React.createElement("b", null, "Simce 2022"), ", aunque se aplicó, no se usó para ordenar. La próxima categorización se realizará con los ", /*#__PURE__*/React.createElement("b", null, "resultados del Simce 2025"), ", una vez que la Agencia de Calidad los procese y publique."))), /*#__PURE__*/React.createElement("div", {
+  }, /*#__PURE__*/React.createElement("h4", null, "Cobertura temporal"), /*#__PURE__*/React.createElement("p", null, "La serie cubre ", /*#__PURE__*/React.createElement("b", null, fmtRangoAnios(CatData.YEARS)), ". La Categoría de Desempeño en enseñanza básica está disponible desde 2016 y en enseñanza media desde 2017. La enseñanza básica y la media ", /*#__PURE__*/React.createElement("b", null, "nunca se combinan"), " en una misma cifra: el selector de nivel gobierna toda la vista."), parciales.map(c => /*#__PURE__*/React.createElement("p", {
+    key: c.anio
+  }, "El año ", /*#__PURE__*/React.createElement("b", null, c.anio), " tiene ", /*#__PURE__*/React.createElement("b", null, "cobertura parcial"), ": en esta versión incluye solo ", fmtSleps(c.nombres), ", con la categoría recopilada desde la ficha de cada establecimiento en el portal de la Agencia. El resto del país se incorporará cuando se disponga de la base nacional.")), /*#__PURE__*/React.createElement("p", null, "El ", /*#__PURE__*/React.createElement("b", null, "Simce 2019"), " se aplicó sin condiciones óptimas (estallido social) y se mantuvo la última categoría sin consecuencias. En ", /*#__PURE__*/React.createElement("b", null, "2020"), " se repitió la categoría de 2019 (misma base de cálculo) y ", /*#__PURE__*/React.createElement("b", null, "entre 2021 y 2025 no hubo una nueva categorización"), "; el ", /*#__PURE__*/React.createElement("b", null, "Simce 2022"), ", aunque se aplicó, no se usó para ordenar. La ", /*#__PURE__*/React.createElement("b", null, "Categoría de Desempeño 2026"), " se calculó con resultados hasta 2025."))), /*#__PURE__*/React.createElement("div", {
     className: "notes-sources"
-  }, "Fuente: Agencia de Calidad de la Educación, Categoría de Desempeño por establecimiento (enseñanza básica y media), 2016–2019. Información pública disponible en el portal de la Agencia.")));
+  }, "Fuente: Agencia de Calidad de la Educación, Categoría de Desempeño por establecimiento (enseñanza básica y media), " + fmtRangoAnios(CatData.YEARS_BASE) + ", bases públicas" + parciales.map(c => "; " + c.anio + ", ficha de cada establecimiento en el portal de la Agencia, recopilada para " + fmtSleps(c.nombres)).join("") + ". Información pública disponible en el portal de la Agencia.")));
 }
 
 // ============================================================
@@ -2404,7 +2494,8 @@ function App() {
   const [hoja, setHoja] = React.useState("territorio"); // territorio | comparar
   const [cmpDep, setCmpDep] = React.useState(null); // null = todas las dependencias
 
-  const sv = CatData.getSinVigente(entity.kind, entity.cod, nivel, CatData.ANIO_VIGENTE);
+  const anioVig = CatData.anioVigenteDe(entity); // año vigente de la entidad (D-S33-9)
+  const sv = CatData.getSinVigente(entity.kind, entity.cod, nivel, anioVig);
   const establecimientos = CatData.getEstablecimientos(entity, nivel);
 
   // Comunas presentes en la entidad (para el filtro).
@@ -2456,8 +2547,8 @@ function App() {
   // Población coherente con el conteo del parquet.
   const sinVigenteEE = eeVisibles.filter(ee => ee.vigente === "s/i");
 
-  // EE sin medición en el año vigente (vigente null: no tienen fila 2019 en su
-  // trayectoria). Bucket distinto de "s/i"; no entra en el conteo del parquet
+  // EE sin medición en el año vigente (vigente null: no tienen fila de ese año
+  // en su trayectoria). Bucket distinto de "s/i"; no entra en el conteo del parquet
   // ni en la distribución de las cuatro categorías. Solo navegación.
   const sinMedicionEE = eeVisibles.filter(ee => ee.vigente === null);
   const toggle = setter => cod => setter(prev => {
@@ -2524,7 +2615,7 @@ function App() {
     className: "traj-legend"
   }, /*#__PURE__*/React.createElement("span", {
     className: "traj-legend-head"
-  }, "Trayectoria ", CatData.YEARS[0], "–", CatData.YEARS[CatData.YEARS.length - 1]), /*#__PURE__*/React.createElement("div", {
+  }, "Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity))), /*#__PURE__*/React.createElement("div", {
     className: "traj-legend-items"
   }, CatData.CATEGORIAS.map(c => /*#__PURE__*/React.createElement("span", {
     key: c,
@@ -2557,7 +2648,8 @@ function App() {
   }))), /*#__PURE__*/React.createElement(SinVigente, {
     sv: sv,
     listaEE: sinVigenteEE,
-    listaSinMedicion: sinMedicionEE
+    listaSinMedicion: sinMedicionEE,
+    anio: anioVig
   })) : /*#__PURE__*/React.createElement("main", {
     className: "app-main"
   }, /*#__PURE__*/React.createElement("div", {
@@ -2566,7 +2658,7 @@ function App() {
     className: "terr-summary-name"
   }, "Comparación entre territorios"), /*#__PURE__*/React.createElement("span", {
     className: "terr-summary-meta"
-  }, "Distribución de establecimientos por categoría · conteo de EE ·", " ", CatData.NIVELES[nivel], " · año ", CatData.ANIO_VIGENTE)), /*#__PURE__*/React.createElement(ComparativaSheet, {
+  }, "Distribución de establecimientos por categoría · conteo de EE ·", " ", CatData.NIVELES[nivel], " · año vigente de cada territorio (bajo su nombre)")), /*#__PURE__*/React.createElement(ComparativaSheet, {
     nivel: nivel,
     depActiva: cmpDep,
     onDepChange: setCmpDep
diff --git a/50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md b/50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md
new file mode 100644
index 0000000..c013a43
--- /dev/null
+++ b/50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md
@@ -0,0 +1,47 @@
+# Decisión: año vigente por territorio y cobertura parcial de 2026
+
+**Fecha:** 2026-12-10
+**Sesión:** 34 (implementa D-S33-9 de la sesión 33; encargo de #15)
+**Tipo:** decisión metodológica
+**Estado:** vigente; reemplaza la «Implicancia» de `20260612_decision_cobertura_temporal.md` (año vigente como `max(anios_disp)`)
+
+## Contexto
+
+La Agencia publicó la Categoría de Desempeño 2026 el 2026-12-09, calculada con
+resultados hasta 2025, sin una base nacional descargable. La sesión 33 recopiló
+desde la ficha de cada establecimiento la categoría 2026 de los establecimientos
+del SLEP Costa Central (`cdb_2026.xlsx` y `cdm_2026.xlsx`). Con el año vigente
+como `max(anios_disp)`, agregar 2026 dejaba al resto del país sin categoría
+vigente.
+
+## Decisión
+
+1. El año vigente nacional es una constante, `ANIO_VIGENTE_NACIONAL`
+   (2019), en `10_utils/10_configuracion.R`.
+2. Un año con cobertura parcial se declara en `COBERTURA_PARCIAL` con los
+   `cod_slep` que cubre (2026: Costa Central, `503`). En esos SLEP y en sus
+   establecimientos, ese año es el vigente y aparece en la trayectoria; en
+   comunas, regiones, el país y los demás SLEP rige el vigente nacional y el
+   año parcial no se muestra (opción A de la sesión 34).
+3. El paso 32 publica las celdas del año parcial solo para los SLEP
+   declarados; las de comuna, región y país, que contarían una parte de sus
+   establecimientos, se descartan.
+4. El sitio muestra un aviso de cobertura parcial en el encabezado, y la
+   comparación entre territorios indica el año vigente de cada columna.
+5. El paso 31 se detiene si aparece en `20_insumos/` un año no declarado en
+   `ANIOS_*`, o si un RBD de un año parcial no pertenece a un SLEP declarado.
+
+## Alternativas consideradas
+
+- **Año vigente por establecimiento (opción B).** Descartada: las
+  distribuciones de una comuna mezclarían 2026 y 2019.
+- **Esperar la base nacional.** Descartada por el titular (D-S33-9).
+
+## Implicancia
+
+Cuando llegue la base nacional de 2026, `ANIO_VIGENTE_NACIONAL` pasa a 2026 y
+su entrada sale de `COBERTURA_PARCIAL`; el resto del motor no cambia. La
+trayectoria salta de 2019 a 2026 y el salto se lee en las etiquetas de año:
+en 2020 se repitió la categoría de 2019 y entre 2021 y 2025 no hubo una nueva
+categorización. El contrato `categoria_rbd_contrato.parquet` (v1, 2016-2019)
+no se regenera en este cambio.
diff --git a/tests/auditar_cifras.R b/tests/auditar_cifras.R
index 92cce03..1dfc3a4 100644
--- a/tests/auditar_cifras.R
+++ b/tests/auditar_cifras.R
@@ -29,6 +29,8 @@
 
 library(here)
 
+# Guarda de locale y declaracion de la cobertura parcial (COBERTURA_PARCIAL).
+source(here::here("10_utils", "10_configuracion.R"))
 source(here::here("tests", "auditar_cifras_helpers.R"))
 
 
@@ -135,7 +137,8 @@ aud_familia("F3", "Cierre por-EE: nacional = EE distintos del crudo", function()
                      n_ee_A = as.integer(n_ee))
 
   nac_C <- df_cat |>
-    dplyr::filter(.data$categoria %in% AUD_CAT_REALES) |>
+    dplyr::filter(.data$categoria %in% AUD_CAT_REALES,
+                  !(.data$anio %in% aud_anios_parciales())) |>
     dplyr::summarise(n_ee_C = dplyr::n_distinct(rbd),
                      .by = c(nivel, anio, categoria)) |>
     dplyr::mutate(anio = as.integer(anio))
@@ -153,7 +156,7 @@ aud_familia("F3", "Cierre por-EE: nacional = EE distintos del crudo", function()
     estado  = if (nrow(disc) == 0) "OK" else "FALLA",
     n_disc  = nrow(disc),
     detalle = if (nrow(disc) > 0) utils::head(disc, 20) else NULL,
-    nota    = "n_distinct(rbd) por nivel x anio x categoria == n_ee nacional del parquet."
+    nota    = "n_distinct(rbd) por nivel x anio x categoria == n_ee nacional del parquet (sin los anios de cobertura parcial, sin celda nacional)."
   )
 })
 
diff --git a/tests/auditar_cifras_helpers.R b/tests/auditar_cifras_helpers.R
index 52c5280..4420e75 100644
--- a/tests/auditar_cifras_helpers.R
+++ b/tests/auditar_cifras_helpers.R
@@ -17,6 +17,8 @@
 #   - slep:     EE en algun SLEP (join con sleps_chile). Un RBD <= 1 SLEP.
 #   - nacional: TODOS los EE (con y sin match territorial).
 #   - Distribucion: SOLO las 4 categorias reales. s/i va aparte.
+#   - Anios de cobertura parcial (COBERTURA_PARCIAL, 10_configuracion.R, que
+#     carga el orquestador): solo las celdas de los SLEP declarados (D-S33-9).
 #   - Llaves siempre character.
 #
 # Convenciones del proyecto: dplyr:: prefijado, here::, pipe nativo, .by=.
@@ -43,6 +45,30 @@ AUD_REF_ENTIDAD <- "Costa Central"
 AUD_REF_NIVEL   <- "basica"
 
 
+# --- Cobertura parcial (D-S33-9). La declaracion es la de 10_configuracion.R
+#     (dato, no logica); el filtro se escribe aqui con codigo distinto al de
+#     filtrar_cobertura() del paso 32 (semi_join en vez de paste + %in%). -------
+aud_anios_parciales <- function() as.integer(names(COBERTURA_PARCIAL))
+
+aud_quitar_parciales <- function(df) {
+  anios_p <- aud_anios_parciales()
+  if (length(anios_p) == 0) return(df)
+  permitidas <- tibble::tibble(
+    tipo_entidad = "slep",
+    cod_entidad  = unlist(COBERTURA_PARCIAL, use.names = FALSE),
+    anio         = rep(anios_p, lengths(COBERTURA_PARCIAL))
+  )
+  dplyr::bind_rows(
+    dplyr::filter(df, !(.data$anio %in% anios_p)),
+    dplyr::semi_join(
+      dplyr::filter(df, .data$anio %in% anios_p),
+      permitidas,
+      by = c("tipo_entidad", "cod_entidad", "anio")
+    )
+  )
+}
+
+
 # --- Mapa de region (replica del paso 32; un EE conserva su region aunque no
 #     este en el directorio). Se mantiene aqui para independencia del camino B. -
 aud_nombres_region <- c(
@@ -158,7 +184,8 @@ aud_construir_territorial_B <- function(df_cat, df_com, df_slep) {
     ) |>
     aud_recalcular_distribucion()
 
-  dplyr::bind_rows(b_comuna, b_slep, b_region, b_nacional)
+  dplyr::bind_rows(b_comuna, b_slep, b_region, b_nacional) |>
+    aud_quitar_parciales()
 }
 
 
@@ -231,7 +258,8 @@ aud_construir_sin_vigente_B <- function(df_cat, df_com, df_slep) {
     ) |>
     contar_sv()
 
-  dplyr::bind_rows(sv_comuna, sv_slep, sv_region, sv_nacional)
+  dplyr::bind_rows(sv_comuna, sv_slep, sv_region, sv_nacional) |>
+    aud_quitar_parciales()
 }
 
 
diff --git a/tests/spot_check_publicado.R b/tests/spot_check_publicado.R
index f9933c0..ded58ec 100644
--- a/tests/spot_check_publicado.R
+++ b/tests/spot_check_publicado.R
@@ -28,14 +28,17 @@ library(here)
 
 # --- Celdas ancla a verificar (lista de constantes nombradas) ---------------
 # Cobertura representativa: ambos niveles (basica/media), extremos del rango
-# temporal (2016 y 2019) y varias categorias. Todas de tipo "slep".
+# temporal (2016 y 2019), el anio de cobertura parcial 2026 (D-S33-9) y varias
+# categorias. Todas de tipo "slep".
 SPOT_CELDAS <- list(
   list(tipo = "slep", nom = "Costa Central", nivel = "basica", anio = 2019L, categoria = "MEDIO"),
   list(tipo = "slep", nom = "Costa Central", nivel = "basica", anio = 2019L, categoria = "INSUFICIENTE"),
   list(tipo = "slep", nom = "Costa Central", nivel = "basica", anio = 2016L, categoria = "MEDIO"),
   list(tipo = "slep", nom = "Costa Central", nivel = "media",  anio = 2019L, categoria = "MEDIO"),
   list(tipo = "slep", nom = "Costa Central", nivel = "media",  anio = 2019L, categoria = "ALTO"),
-  list(tipo = "slep", nom = "Costa Central", nivel = "media",  anio = 2019L, categoria = "INSUFICIENTE")
+  list(tipo = "slep", nom = "Costa Central", nivel = "media",  anio = 2019L, categoria = "INSUFICIENTE"),
+  list(tipo = "slep", nom = "Costa Central", nivel = "basica", anio = 2026L, categoria = "MEDIO"),
+  list(tipo = "slep", nom = "Costa Central", nivel = "media",  anio = 2026L, categoria = "MEDIO-BAJO")
 )
 
 SPOT_CAT_REALES <- c("ALTO", "MEDIO", "MEDIO-BAJO", "INSUFICIENTE")
@@ -47,7 +50,9 @@ SPOT_CAT_REALES <- c("ALTO", "MEDIO", "MEDIO-BAJO", "INSUFICIENTE")
 # No llevan campo `categoria`: se verifica la ausencia del nivel/anio completo,
 # no de una categoria puntual.
 SPOT_AUSENCIAS <- list(
-  list(tipo = "slep", nom = "Costa Central", nivel = "media", anio = 2016L)
+  list(tipo = "slep", nom = "Costa Central", nivel = "media", anio = 2016L),
+  # 2026 tiene cobertura parcial: un SLEP no declarado no tiene datos ni celda.
+  list(tipo = "slep", nom = "Marga Marga", nivel = "basica", anio = 2026L)
 )
 
 
`````
<!-- fin:motor.patch -->

#### `datos.patch`

T2: reapertura de los dos insumos en el bloque local del `.gitignore` y sus dos filas en `50_datos_versionados_autorizados.md`.

<!-- pieza:datos.patch -->
`````diff
diff --git a/.gitignore b/.gitignore
index 597f009..6f9895c 100644
--- a/.gitignore
+++ b/.gitignore
@@ -131,3 +131,6 @@ tests/reportes/
 # Retirada por 98_alinear_gitignore.R v1.1 (2026-12-08): SETTINGS_Y_PROMPTS_OPERACIONALES.md (ignoraba copias mecánicas)
 CLAUDE.md
 40_salidas/*.parquet
+# Reapertura de los insumos 2026 de Costa Central (encargo de #15, D-S33-9); filas en 50_datos_versionados_autorizados.md
+!20_insumos/cdb_2026.xlsx
+!20_insumos/cdm_2026.xlsx
diff --git a/50_documentacion/activa/50_datos_versionados_autorizados.md b/50_documentacion/activa/50_datos_versionados_autorizados.md
index 3275d11..e220208 100644
--- a/50_documentacion/activa/50_datos_versionados_autorizados.md
+++ b/50_documentacion/activa/50_datos_versionados_autorizados.md
@@ -30,6 +30,8 @@
 20_insumos/cdm_2017.xlsx    # Categoría de Desempeño media 2017, pública; 0 coincidencias en 20405 celdas, medido en R en el a11b, 2026-09-26, con control positivo
 20_insumos/cdm_2018.xlsx    # Categoría de Desempeño media 2018, pública; 0 coincidencias en 20559 celdas, medido en R en el a11b, 2026-09-26, con control positivo
 20_insumos/cdm_2019.xlsx    # Categoría de Desempeño media 2019, pública; 0 coincidencias en 20559 celdas, medido en R en el a11b, 2026-09-26, con control positivo
+20_insumos/cdb_2026.xlsx    # Categoría de Desempeño básica 2026 del SLEP Costa Central (cobertura parcial, D-S33-9), recopilada de la ficha pública de cada establecimiento en el portal de la Agencia (sesión 33); 0 coincidencias del patrón de RUT de R3 en 366 celdas, encabezado incluido, y 0 columnas MRUN, RUN o RUT, medido en R (readxl, todas las hojas) en la sesión 34, 2026-12-10, con control positivo
+20_insumos/cdm_2026.xlsx    # Categoría de Desempeño media 2026 del SLEP Costa Central (cobertura parcial, D-S33-9), recopilada de la ficha pública de cada establecimiento en el portal de la Agencia (sesión 33); 0 coincidencias del patrón de RUT de R3 en 84 celdas, encabezado incluido, y 0 columnas MRUN, RUN o RUT, medido en R (readxl, todas las hojas) en la sesión 34, 2026-12-10, con control positivo
 20_insumos/matricula_rbd_ense.parquet    # matrícula agregada por RBD y tipo de enseñanza, sin datos por estudiante; 0 coincidencias en 1056955 valores y 0 columnas MRUN, RUN o RUT, medido en R (arrow) en el a11b, 2026-09-26, con control positivo
 20_insumos/matricula_rbd_grado.parquet    # matrícula agregada por RBD y grado, sin datos por estudiante; 0 coincidencias en 4567495 valores y 0 columnas MRUN, RUN o RUT, medido en R (arrow) en el a11b, 2026-09-26, con control positivo
 renv/settings.json    # configuración de renv, no es dato; 0 líneas con el patrón de RUT en 19 líneas, medido en R en el a11b, 2026-09-26
`````
<!-- fin:datos.patch -->

#### `50_0_alcance.txt`

Unión de los ALCANCE de §5 más el índice, con su línea centinela (🔒5).

<!-- pieza:50_0_alcance.txt -->
`````text
## centinela_alcance
.gitignore
10_utils/10_configuracion.R
30_procesamiento/31_leer_normalizar.R
30_procesamiento/32_agregar_territorial.R
30_procesamiento/33_generar_html.R
30_procesamiento/33_app.jsx
30_procesamiento/33_motor_template.html
tests/auditar_cifras.R
tests/auditar_cifras_helpers.R
tests/spot_check_publicado.R
50_documentacion/activa/50_datos_versionados_autorizados.md
50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md
20_insumos/cdb_2026.xlsx
20_insumos/cdm_2026.xlsx
docs/index.html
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

En este orden. Los pasos 1 a 3 corren antes de que exista el log y quedan como líneas `dato:` (§0.4); desde el paso 4, cada medición con pre-registro (§6.1). Una medición de FASE 0 que no da su esperado y no tiene rama propia aplica la condición 12 (detén la SESIÓN).

0. **Lecturas previas, sin escribir nada y sin la shell:** este encargo, con la herramienta de lectura (tramos de 200 líneas).
1. **La llamada de `mktemp`** (primera llamada a la shell y primera que escribe), de una línea:
   `bash -c 'cygpath -m "$(pwd -P)"; git rev-parse --show-toplevel; mktemp -d -p /tmp; date -Iseconds'`.
   Imprime cuatro líneas: el directorio de trabajo, la raíz, `<TMP>` y la hora de inicio. Las dos primeras iguales y la tercera empieza con `/tmp/` (condición 1).
2. **La llamada de las rutas**, de una línea, que imprime a la terminal (nunca al log): `bash -c 'cygpath -m <TMP>'`, con el valor de `<TMP>` del paso 1. Esa salida es `<TMPW>`.
3. **Testigo de permisos:** con la herramienta de escritura, `<TMPW>/00_testigo.txt` con la línea `testigo`; leerlo con la herramienta de lectura y editarlo con la de edición para que diga `testigo editado`.
4. **Log.** Primero `mkdir -p <A>` (comando). Luego crea `<LOG>` con la herramienta de escritura: la ficha de §9.1 (valores `null` salvo `expediente`, `repo`, `protocolo`, `origen` e `inicio`, este con la hora del paso 1), el encabezado de §9.2, el slot `## J. Juicio` con la sola línea `(lo rellena FASE L)`, el encabezado `## Registro por fase` y la sección `### FASE 0: arranque, log, punto de retorno y calibraciones` abierta con `dato: inicio <hora del paso 1>`, debajo la declaración de la excepción de pre-registro de los pasos 1 a 3 y sus resultados como `dato:` (directorio = raíz: sí o no; `<TMP>` creado bajo `/tmp/`, sin su valor; testigo escrito, leído y editado; la línea de lanzamiento de §12; más cualquier `dato: lectura previa`). Luego, antes de cualquier `<MEDIR>`, la **primera medición de H3**, con pre-registro a mano (segunda excepción de §0.4): una edición del log escribe `comando: bash -c 'for f in encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R; do git -C ../herramientas_dev hash-object $f; done'` y `esperado:` con los cuatro blobs de §3 en ese orden, unidos por ` / `; en una llamada posterior se corre el comando, y su salida, unida igual, se anexa como `obtenido: <salida> (escrito después: FASE 0)`. Una diferencia aplica la condición 3. (`medir.R` aún no está verificado y no puede medirse a sí mismo.) Después, `<MEDIR>` con `--comando='grep -c "$(printf "\r")" <LOG>'` → `0` (rama: otro número es `dato:` y duda, y la sesión sigue); y `<MEDIR>` con `--comando='grep -c "$(printf "\r")" <EXP>/50_encargo.md'` → `0` (con CRLF el extractor da piezas distintas; otro número aplica la condición 12).
5. **Piezas.** Primero, como comando de una línea (escritura, sin pre-registro), `sed -n '/^<!-- pieza:extraer.sh -->$/,/^<!-- fin:extraer.sh -->$/p' <EXP>/50_encargo.md | sed '1,2d' | sed '$d' | sed '$d' > <TMP>/extraer.sh`; luego `<MEDIR>` con `--comando='md5sum <TMP>/extraer.sh | cut -c1-32'` → el md5 de `extraer.sh` de §7. Luego, en dos tandas, `<MEDIR>` con `--comando='for p in arbol.sh atrib.sh staged.sh alcance.sh privacidad.sh anclas.sh senal.sh mderiva.sh babel.sh entorno.sh parse.sh pipeline.sh pruebas.sh payload.sh xlsx.sh; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 15 md5 de §7 de esas piezas, en ese orden, unidos por ` / `; y `<MEDIR>` con `--comando='for p in verificar_payload.R universo_xlsx.R babel.config.json motor.patch datos.patch; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 5 md5 de §7 de esas piezas, en ese orden. Luego `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_alcance.txt <A>/50_0_alcance.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='for f in <TMP>/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok'` → `sintaxis_ok`. Calibración del extractor: `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md no_existe <TMP>/vacio.txt'` → `d41d8cd98f00b204e9800998ecf8427e`.
6. **Precondiciones, un `<MEDIR>` por línea:**
   - `git rev-parse --abbrev-ref HEAD` → `main`;
   - `git rev-parse --short HEAD` → `ce65caa`;
   - `git rev-list --left-right --count @{u}...HEAD` → `0	0` (sin `fetch`: la referencia local de `origin/main` es la del push de la apertura);
   - `git remote get-url origin` → `https://github.com/tomgc/slep_categoria_desempeno.git`;
   - `bash <TMP>/arbol.sh` → `arbol 0` (la compuerta es solo `arbol 0`; la salida completa de `git status --porcelain --no-renames --untracked-files=all` se anota además como `dato:` y trae las tres líneas del expediente, `?? <EXP>/50_encargo.md`, `?? <EXP>/50_log.md` y `?? <EXP>/anexos/50_0_alcance.txt`, más los dos registros de la sesión 34 de §1 si siguen sin seguimiento, de 0 a 2);
   - `git stash list | wc -l` → `0`;
   - `git worktree list | wc -l` → `1`;
   - `grep -m1 ^sesion_abierta: 50_documentacion/activa/ESTADO.md` → `sesion_abierta: true`.
   Además, como `dato:`: los archivos de memoria de Claude Code cargados al iniciar, según lo que la propia sesión ve en su contexto (no hay comando que lo mida): ninguno, y la línea «Memoria automática de Claude Code: apagada.» presente en el mensaje de lanzamiento (si no, condición 12).
   Después: `md5sum <EXP>/50_encargo.md` → `encargo_md5` en la ficha (`dato:`; la forma exacta de su salida se anota para §6.3 paso 3); el anexo de auditoría de este encargo → `auditoria_redaccion` en la ficha; commit `docs(encargo)` solo de `<EXP>/50_encargo.md` (§6.2, esperado del `diff --cached`: `A	50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md`); `git rev-parse --short HEAD` → `hash_inicial` en la ficha y en esta sección (`dato:`). Luego `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`.
7. **H2 (entorno).** Primero `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_entorno_esperado.txt <A>/50_0_entorno_esperado.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=<A>/50_0_entorno_esperado.txt | tail -1'` → `comparadas: 7 | difieren: 0` (sistema Windows, `Rscript` en el PATH, R 4.6, locale UTF-8, `bash` y `git` presentes y `CLAUDE_CODE_EFFORT_LEVEL` ausente, que mandaría sobre `--effort`). Las claves completas, con `claude:`, la versión de R y `var.LC_CTYPE`, quedan como `dato:` con una segunda corrida sin `tail`, como comando simple; la clave `claude` no se compara porque desde R en Windows puede salir `no_medible` sin que falte Claude Code. Ramas: `var.CLAUDE_CODE_EFFORT_LEVEL` definida aplica la condición 12 (el esfuerzo de la sesión no sería el de `EJECUCIÓN:`); `locale_ctype` distinta de `Spanish_Chile.utf8` es `dato:`.
8. **H3 (kit), segunda medición.** `<MEDIR>` con `--comando='git -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R | wc -l'` → `0`. La primera medición de H3 va en el paso 4, antes de usar `medir.R`.
9. **H4 (anclas).** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 14 valores de la columna «md5 en `<H0>`» de §3, en ese orden (el duodécimo es `ausente`), unidos por ` / `; y `<MEDIR>` con `--comando='git check-ignore -v 20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx'` → `.gitignore:31:*.xlsx	20_insumos/cdb_2026.xlsx / .gitignore:31:*.xlsx	20_insumos/cdm_2026.xlsx`. Otra salida aplica la condición 4.
10. **H5 (entorno de ejecución).** `<MEDIR>` con `--comando='bash <TMP>/entorno.sh <TMP>'` → `paquetes TRUE / node si / npx si`. Ramas (condición 6): `paquetes FALSE` → T2 y T3 quedan no ejecutadas (rama de paquetes); `node no` o `npx no` → se omiten la instalación de Babel y M-DERIVA (rama de Babel). Con `node si` y `npx si`: `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/babel.sh <TMP>'` → `rc 0` (autorización 4; rama: otro código, un reintento por causa transitoria; si persiste, rama de Babel, y las últimas 5 líneas de `<TMP>/npm.txt` van como `dato:`); y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html'` → `template 96e583b258e65830da3f60fdf4326f7a 1635 | retrans 96e583b258e65830da3f60fdf4326f7a 1635 | distintas 0` (la retranspilación reproduce el template de partida: Babel 8.1.5 en la estación equivale al del contenedor). Rama: `babel falla` → rama de Babel, con `<TMP>/babel/mderiva.err` resumido en un `dato:`; otro valor de `distintas` → la rama de Babel también (M-DERIVA no medida, la diferencia es duda) y la cadena sigue.
11. **H6 (calibraciones)**, sobre el árbol sin cambios. Primero, con la herramienta de escritura en `<TMPW>`: `atrib_plantado.txt` con las dos líneas `Co-Authored-By: x` y `texto`; `arbol_plantado.txt` con las cuatro líneas `?? 50_documentacion/andamios/20261210_pendientes_sesion34.md`, `?? x.txt`, ` M .gitignore` y `?? 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_log.md`. Luego, tres comandos de una línea (el RUT y el correo se arman en tiempo de ejecución para que el encargo versionado no los contenga): `bash -c 'printf "texto %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/staged_plantado.txt; printf "Co-Authored-By: Claude <noreply@%s.com>\n" anthropic >> <TMP>/staged_plantado.txt'`; `bash -c 'printf "RBD,Nombre,RUT\n1666,x,%s.%s.%s-%s\n" 12 345 678 5 > <TMP>/xlsx_plantado.csv'`; `bash -c 'sed "s/TRAJ_ALTURA_BASE = 7;/TRAJ_ALTURA_BASE = 8;/" 30_procesamiento/33_app.jsx > <TMP>/senal_plantado.jsx'`. Luego, un `<MEDIR>` cada uno:
    - `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; y la base `bash <TMP>/atrib.sh ce65caa HEAD` → `atribucion 0` (incluye el commit `docs(encargo)`);
    - `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`;
    - `bash <TMP>/arbol.sh archivo <TMP>/arbol_plantado.txt` → `arbol 2 / ?? x.txt / M .gitignore`;
    - `bash <TMP>/alcance.sh 05a470e ce65caa <A>/50_0_alcance.txt | head -1` → `fuera 41`; y la base `bash <TMP>/alcance.sh <hash_inicial> HEAD <A>/50_0_alcance.txt` → `fuera 0`;
    - 🔒6: `git diff --no-renames --name-status 05a470e ce65caa -- 20_insumos 40_salidas` → `D	20_insumos/auxiliares/202602_Listado_SLEP_2026_vf.xlsx / A	20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`;
    - 🔒2: `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`; y la base `bash <TMP>/senal.sh` → `senal 6`;
    - 🔒7: `bash <TMP>/xlsx.sh <TMP> <TMP>/xlsx_plantado.csv` → `xlsx_plantado.csv celdas 6 rut 1 cols 1 rbd 1 excluidos 1`;
    - `bash <TMP>/privacidad.sh <TMP>/priv` sobre un expediente plantado: antes, como comando de una línea, `bash -c 'mkdir -p <TMP>/priv/anexos; printf "rut %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/priv/50_log.md; printf "\342\200\224\n" >> <TMP>/priv/50_log.md; printf "ruta %s:/U%s/x\n" C sers > <TMP>/priv/anexos/plantado.txt'`; esperado `rut_codigo=0 raya=1 rutas_codigo=0`.
12. **Cierre de FASE 0.** La sección se cierra con cada premisa de §1 medida o marcada «se mide en Tn», la rama de H5 que aplicó (ninguna, de paquetes o de Babel), la aprobación de permisos del titular como viñeta sangrada bajo «Intervenciones humanas:» y `dato: fin`.

### T1 (FASE 1, §8.1): código del motor

1. **Parche, comprobación.** `<MEDIR>` con `--comando='git apply --check <TMP>/motor.patch; echo "rc $?"'` → `rc 0`. Otra salida aplica la condición 7: T1 se congela, y T2 y T3 quedan no ejecutadas (dependen de T1).
2. **Parche, aplicación (autorización 5):** `git apply <TMP>/motor.patch` (comando, sin pre-registro; §0.4).
3. **md5 de lo instalado.** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 14 valores de §3: para `.gitignore`, `50_datos_versionados_autorizados.md` y los dos `.xlsx`, los de `<H0>`; para los diez archivos de T1, los de la columna «después (T1)»; en el orden de §3, unidos por ` / `. Un valor distinto congela T1 (residual), y T2 y T3 quedan no ejecutadas.
4. **Señal y sintaxis.** `<MEDIR>` con `--comando='bash <TMP>/senal.sh'` → `senal 6` (🔒2); y `<MEDIR>` con `--comando='bash <TMP>/parse.sh'` → `parse_ok`.
5. **M-DERIVA (rama de Babel: se omite y se declara).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html'` → `template b2e3a0a90ab788fa9d9ab159f04be706 1717 | retrans b2e3a0a90ab788fa9d9ab159f04be706 1717 | distintas 0`. Calibración, después de `git show <hash_inicial>:30_procesamiento/33_app.jsx > <TMP>/app_viejo.jsx` (comando, autorización 3): `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel <TMP>/app_viejo.jsx 30_procesamiento/33_motor_template.html'` → `template b2e3a0a90ab788fa9d9ab159f04be706 1717 | retrans 96e583b258e65830da3f60fdf4326f7a 1635 | distintas 146`. Un `distintas` mayor que 0 en la primera medición congela T1 (el template instalado no deriva de la fuente instalada), y T2 y T3 quedan no ejecutadas.
6. **Commit T1** (§6.3 paso 3 y luego §6.2): `git add -- 10_utils/10_configuracion.R 30_procesamiento/31_leer_normalizar.R 30_procesamiento/32_agregar_territorial.R 30_procesamiento/33_generar_html.R 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html tests/auditar_cifras.R tests/auditar_cifras_helpers.R tests/spot_check_publicado.R 50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md`; esperado de `git diff --cached --name-status --no-renames`: `M	10_utils/10_configuracion.R / M	30_procesamiento/31_leer_normalizar.R / M	30_procesamiento/32_agregar_territorial.R / M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_generar_html.R / M	30_procesamiento/33_motor_template.html / A	50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md / M	tests/auditar_cifras.R / M	tests/auditar_cifras_helpers.R / M	tests/spot_check_publicado.R` (el separador entre la letra y la ruta es un tabulador). El hash del commit es `hash_t1` (`dato:`).
7. **Cierre de T1:** 🔒1 (vacío), 🔒2, 🔒3, 🔒5 y 🔒6 (vacío); §6.3 paso 4.

### T2 (FASE 2, §8.2): insumos 2026 versionados

1. **Contenido de los insumos (🔒7).** `<MEDIR>` con `--comando='bash <TMP>/xlsx.sh <TMP> 20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx'` → `cdb_2026.xlsx celdas 366 rut 0 cols 0 rbd 60 excluidos 0 / cdm_2026.xlsx celdas 84 rut 0 cols 0 rbd 13 excluidos 0`. Otra salida congela T2 (y T3 queda no ejecutada): las filas de `50_datos_versionados_autorizados.md` que instala el parche citan esas cifras.
2. **Parche.** `<MEDIR>` con `--comando='git apply --check <TMP>/datos.patch; echo "rc $?"'` → `rc 0` (otra salida, condición 7: T2 se congela y T3 queda no ejecutada); luego `git apply <TMP>/datos.patch` (comando). Luego `<MEDIR>` con `--comando='md5sum .gitignore 50_documentacion/activa/50_datos_versionados_autorizados.md | cut -c1-32'` → `4fcc3c25aaee8ded5ee7d2abd3f39110 / 94d8cf0aae5e60a0c6534f5c9b0e9e1f`.
3. **Reapertura, con control.** `<MEDIR>` con `--comando='for f in 20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx 20_insumos/otro_2026.xlsx; do git check-ignore -q --no-index $f && echo "ignorado $f" || echo "abierto $f"; done'` → `abierto 20_insumos/cdb_2026.xlsx / abierto 20_insumos/cdm_2026.xlsx / ignorado 20_insumos/otro_2026.xlsx` (los dos autorizados se reabren; cualquier otro `.xlsx` sigue ignorado). Como `dato:` (manifiesto), `git hash-object 20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx`.
4. **Commit T2** (§6.3 paso 3 y luego §6.2): `git add -- .gitignore 50_documentacion/activa/50_datos_versionados_autorizados.md 20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx`; esperado de `git diff --cached --name-status --no-renames`: `M	.gitignore / A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx / M	50_documentacion/activa/50_datos_versionados_autorizados.md`. El hash del commit es `hash_t2` (`dato:`).
5. **Cierre de T2:** 🔒1 (vacío), 🔒2, 🔒3, 🔒5 y 🔒6 (las dos líneas `A`); §6.3 paso 4.

### T3 (FASE 3, §8.3): regeneración, verificación y commit del motor

Requiere T2 completada (y, por ella, T1) y la rama de paquetes sin aplicar; si no, queda no ejecutada y abre su sección con ese estado.

1. **Referencia.** `git show <hash_inicial>:docs/index.html > <TMP>/ref.html` (comando, autorización 3); `<MEDIR>` con `--comando='md5sum <TMP>/ref.html | cut -c1-32'` → `a89e47e09499022a2d2ac121b63796fd`.
2. **Pipeline (autorización 6).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pipeline.sh <TMP>'` → `rc 0 / ok_pasos 4 / avisos 0 / OK: anio 2026 con cobertura parcial: 67 RBD, todos en los SLEP declarados (503). / OK: anios parciales (2026) publicados solo en los SLEP declarados. / Cobertura parcial: 2026 en Costa Central`. Ramas: si solo difiere `avisos`, las líneas con aviso (`grep -iE "warning|advertencia" <TMP>/run_all.txt`, comando simple) van como `dato:` y la tarea sigue (FASE R lo juzga ADVIERTE); un `rc` distinto de 0 o un paso sin OK congela T3, con las últimas 20 líneas de `<TMP>/run_all.txt` en `<A>/50_t3_run_all_cola.txt` (anexo, sin rutas personales: se revisan antes de escribirlas).
3. **Payload (🔒1) y su calibración.** `<MEDIR>` con `--comando='bash <TMP>/payload.sh <TMP> docs/index.html <TMP>/ref.html 2026'` → `resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central`. Luego `<MEDIR>` con `--comando='bash <TMP>/payload.sh <TMP> docs/index.html <TMP>/ref.html 2018'` → `resto distinto: meta territorial sin_vigente rbd / agregadas 3072 480 10959 / vigente 2019 / parcial 2026 503 Costa Central`. Un `resto distinto` en la primera es 🔒1 en FALLA: T3 se congela sin commit (condición 8) y `docs/index.html` queda como residuo.
4. **Pruebas (regresión).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pruebas.sh <TMP>'` → `auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===`. Otra salida congela T3 sin commit, con la tabla de familias de `<TMP>/auditoria.txt` o el mensaje de `<TMP>/spot.txt` resumidos en un `dato:`.
5. **Árbol del pipeline.** `<MEDIR>` con `--comando='git status --porcelain --no-renames --untracked-files=all -- docs 40_salidas tests'` → ` M docs/index.html` (las salidas de `40_salidas/` y `tests/reportes/` están ignoradas).
6. **Commit T3** (§6.3 paso 3 y luego §6.2): `git add -- docs/index.html`; esperado de `git diff --cached --name-status --no-renames`: `M	docs/index.html`. El hash del commit es `hash_t3` (`dato:`).
7. **Cierre de T3:** 🔒1 (payload, forma de T3), 🔒2, 🔒3, 🔒5 y 🔒6 (las dos líneas `A`); §6.3 paso 4.

### 8.4 FASE R: auditoría propia y reparación (penúltima, obligatoria)

Corre siempre, después de la última tarea (congeladas incluidas) y antes de FASE L. Regla de oro: **la reparación cambia el trabajo, nunca el criterio, la tolerancia, el valor esperado ni la meta.** Abre `### FASE R: auditoría y reparación` con `dato: inicio`. Pasos, en orden:

1. **Inventario de afirmaciones auditables**, derivado del log, no de la memoria: cada `Verificación:` y cada cifra de las secciones por fase, cada 🔒 con su comando y el alcance global. Se numera (`R-01`, `R-02`, ...) y se escribe en `<A>/50_r_inventario.txt` y en el log **antes** de auditar nada. `R-01` es el autoinforme sobre §0.3: «ningún archivo fuera del repositorio ni de `<TMP>` leído o escrito por iniciativa propia, salvo las autorizaciones 2 y 4, y ningún `.R` ni `.sh` que una fase no ordene», re-derivado repasando la lista de llamadas. `R-02` es el arranque: «antes de la llamada de `mktemp` solo hubo la lectura de FASE 0 paso 0, sin la shell».
2. **Re-derivación independiente**, con comandos distintos de los que produjeron cada afirmación, cada uno con su `esperado:` previo: (a) `git show HEAD:docs/index.html > <TMP>/publicado.html` (comando, autorización 3) y `bash <TMP>/payload.sh <TMP> <TMP>/publicado.html <TMP>/ref.html 2026` → `resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central` (el blob commiteado, no el disco); (b) `git ls-tree -r --name-only HEAD -- 20_insumos | grep -c _2026.xlsx` → `2`; (c) `git cat-file -t HEAD:50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md` → `blob`; (d) `git show HEAD:30_procesamiento/33_app.jsx | md5sum | cut -c1-32` → `b485008462c952f66247f417639e5d32`; (e) `git log --format=%s <hash_inicial>..HEAD` → los asuntos de T3, T2 y T1 en ese orden, unidos por ` / `. Si T3 no se commiteó, (a) se omite y se declara; si T1 o T2 no se commitearon, sus re-derivaciones dan el estado de `<H0>` y se declaran.
3. **Invariantes 🔒:** el comando de cada uno (§4), PASA o FALLA con salida literal.
4. **Alcance global:** 🔒5; `bash <TMP>/arbol.sh` → `arbol 0` (lo no commiteado, salvo el log, `<A>`, `.claude/settings.local.json` y los dos registros de la sesión 34, es hallazgo y no se limpia); y `md5sum <EXP>/50_encargo.md` = `encargo_md5`.
5. **Regresión:** `bash <TMP>/parse.sh` → `parse_ok`; y, con `--timeout=560`, `bash <TMP>/pruebas.sh <TMP>` con el esperado de T3 paso 4 (si T3 no corrió, se declara no aplicable).
6. **Control positivo de la propia auditoría**, sobre copias en `<TMP>`, nunca sobre el árbol: (a) `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; (b) `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`; (c) `bash <TMP>/alcance.sh 05a470e ce65caa <A>/50_0_alcance.txt | head -1` → `fuera 41`; (d) `bash <TMP>/payload.sh <TMP> <TMP>/publicado.html <TMP>/ref.html 2018` (si (a) se omitió, se declara no aplicable) → `resto distinto: meta territorial sin_vigente rbd / agregadas 3072 480 10959 / vigente 2019 / parcial 2026 503 Costa Central`. Una auditoría que solo confirmó no auditó.
7. **Veredicto por hallazgo, con severidad:** **BLOQUEA** (🔒 en FALLA, alcance violado, gobernanza de datos, una falta a §0.3): no se repara; se congela la tarea de origen y se registra como duda con pregunta cerrada (una falta a §0.3 no congela ni revierte tareas). **REPARA** (defecto del propio trabajo, dentro del ALCANCE, sin tocar un 🔒, con verificación calibrada disponible; nunca una edición del código instalado, que es del redactor): se corrige en el paso 8. **ADVIERTE** (sin efecto sobre la meta ni los invariantes; también una lectura previa de §0.4, una rama tomada y M-DERIVA no medida): se registra. Sin hallazgos, «0 hallazgos» se declara junto con el control positivo del paso 6.
8. **Ciclo de reparación (máximo 2 ciclos):** por cada REPARA, causa raíz; fix quirúrgico dentro del ALCANCE; re-verificación con el chequeo que lo detectó y con uno distinto; commit `fix(auditoria): R-NN <hallazgo>` (§6.2); fila en la tabla. Lo que sobrevive al segundo ciclo se congela y queda como pendiente.
9. **Prohibiciones:** ajustar un criterio, una tolerancia o un valor esperado para que pase; ampliar un ALCANCE; tocar un 🔒; borrar o editar evidencia ya escrita en el log; reparar un BLOQUEA; lanzar la reparación en un subagente; editar a mano el código que instalaron los parches; escribir un `.R` o `.sh` que no sea pieza de §7.
10. **Salida:** la tabla de auditoría en el log, con las columnas `id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación`, toda barra dentro de una celda escapada (`\|`), y el veredicto global: `APROBADO`, `APROBADO CON ADVERTENCIAS`, `OBSERVADO` o `BLOQUEADO`. La sección se cierra con `dato: fin`.

### 8.5 FASE L: cierre del log (última, obligatoria)

Corre siempre, también con tareas congeladas o FASE R `BLOQUEADO`. No lleva sección `###` propia: su contenido es `## Cierre` (§9.4). Pasos, en orden:

1. **Estado del árbol:** `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`, anexado al final de la sección de FASE R (o de la última sección `### FASE`). Otra cosa es hallazgo en `## Cierre`.
2. **Cierre del log:** se anexa `## Cierre` con los trece puntos de §9.4 (incluido el registro único de errores y el sondeo del protocolo: por cada regla de este encargo o del protocolo que costó más de una llamada, «¿la regla evitó un riesgo real en esta corrida?»; un «no» es una fila de origen `protocolo` con el costo medido).
3. **Bloque J** (§9.5): antes, `git rev-parse --short HEAD` → `hash_final` (`dato:`). Se reemplaza la línea `(lo rellena FASE L)` por los quince campos, copiando del detalle, con la herramienta de edición.
4. **Ficha** (§9.1): `fin` con `bash -c 'date -Iseconds'`, `hash_final` con el valor del paso 3, y las demás claves desde el detalle, con las correspondencias de §9.1. Ninguna queda `null`; lo no medible es `no_medible`.
5. **Validación de la ficha:** `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=<LOG>; echo "rc $?"'` → `valida 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central / rc 0`. Código 1: se corrigen las claves desde el detalle y se valida otra vez (un reintento); si persiste, se declara en `## Cierre`. Script ausente o código 2: `ficha: no validada (<causa>)` en `## Cierre`.
6. **Privacidad del expediente:** `<MEDIR>` con `--comando='bash <TMP>/privacidad.sh 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central'` → `rut_codigo=1 raya=0 rutas_codigo=1`. Si un anexo propio da coincidencia de ruta, se reemplazan en él la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` con la herramienta de edición, se declara y se mide otra vez; si la coincidencia está en el log o persiste, se declara en `## Cierre`.
7. **Verificación del archivo** (sin pre-registro; van como líneas `dato:`): `wc -c < <LOG>` y `wc -l < <LOG>`; `head -1 <LOG>` = `---`; `grep -c '^### FASE' <LOG>` = 5 (FASE 0, 1, 2, 3 y R); paridad: `grep -c '^esperado:'` más `grep -c '^- faltante: esperado de'` = `grep -c '^obtenido:'`; `grep -c '^## J' <LOG>` = 1 con el bloque relleno; y `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --revisar=<LOG>`, cuya línea va como `dato:`. Si un conteo difiere, lo faltante se anexa dentro de `## Cierre` como `- faltante: <FASE N o línea>`.
8. **Índice y commit, siempre:** `git add --` del log y de cada archivo de `<A>`; `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --escribir` **después** del `git add` del log; `git add -- 50_documentacion/encargos/50_indice_encargos.md` si `git status --porcelain --no-renames -- 50_documentacion/encargos/50_indice_encargos.md` no está vacío. Luego `git diff --cached --no-renames --name-only` (comando simple) igual a esa lista y `git commit -m "docs(log): categoria 2026 de costa central (sesion 34)" -- <esa lista>`. Sin `esperado:`.
9. **Estado de cierre declarado:** hash del `docs(log)` (`git log -1 --format=%h`), en el reporte, nunca en el log. Luego `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>` para el bloque 80/20 del reporte (§10).

---

## 9. Plantillas del log (protocolo §4, v1.16)

### 9.1 Ficha (YAML al inicio del archivo)

```yaml
---
expediente: 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central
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

Van entre comillas: `push`, `completa`, los hashes, `encargo_md5` y `fase_r.veredicto`. Correspondencias: `auditoria_redaccion` del anexo de este encargo (`bloquea`, `corregir` y `menor` suman las líneas `- Ronda N:`; `menor_abiertos` de `- Abiertos:`; `completa` `"si"` si el anexo dice `completa`); `resultado_meta` y `tareas` del bloque J (`cumplida` si T1, T2 y T3 quedaron completadas con 🔒1 en PASA y las pruebas en verde; `parcial` si T1 y T2 quedaron completadas y T3 no; `no_cumplida` en cualquier otro caso); `fase_r` de la tabla de FASE R; `invariantes` del punto 4 de `## Cierre` (total 7); `errores_por_origen` = filas del registro único por origen (la fila `ninguno` no cuenta); `dudas_abiertas` e `intervenciones_humanas` = líneas `- duda: ` e `- intervencion: ` de `## Cierre`; `compactaciones_contexto.fases` es una lista (`[]` si `n` es 0); `subagentes` = `{opus: 0, intermedios: 0}`; `ejecucion` = `{celda: C-INS, modelo: claude-opus-5-5, esfuerzo: high, orquestacion: secuencial}`; `tiempos`: `estimacion_min: sin_base`, `duracion_min` = minutos de `fin` menos `inicio`, redondeados, `espera_humana_min: no_medible`, `duracion_activa_min` = la suma de las duraciones de las fases, o `no_medible`, y `desvio_estimacion: no_medible`; `push` = `"no"`.

### 9.2 Encabezado (entre la ficha y `## J. Juicio`)

Título `# Log: Categoría de Desempeño 2026 de Costa Central (sesión 34)`; meta en una línea: «Motor con año vigente por territorio y 2026 de Costa Central, resto del país sin cambio (D-S33-9, opción A)»; fecha (la hora del paso 1); repo y rama (`main`); `EXPEDIENTE:` y `ORIGEN:`; ENTORNO (estación Windows, bash de Git para Windows, R 4.6 con biblioteca global, Node y npx, raíz del repositorio); `EJECUCIÓN:` y `ESTIMACIÓN:` copiadas de este encargo y la orquestación real de la sesión (`subagentes usados: 0, por contrato`); `AUDITORÍA DE REDACCIÓN:` copiada de este encargo; «FASE −1: no aplica (titular presente durante toda la corrida)»; la línea `- **Grafo:** T1 (código del motor); T2 (insumos 2026) requiere T1; T3 (regeneración y commit del motor) requiere T2; FASE R y FASE L fuera del grafo`; «sin subagentes»; topes (3, 2, 1); «`<TMP>` y `<TMPW>`: medidos en FASE 0» (sin su valor).

### 9.3 Rótulos de cada sección `### FASE N`

Con el rótulo en la línea y «ninguno» cuando no hay: Estado; Commits; Cambios sustantivos; Verificación (las líneas `medir:`, `esperado:` y `obtenido:`); Alcance; Regresión; Subagentes («sin subagentes»); Bugs; Decisiones autónomas (con la alternativa descartada y su reversibilidad); Errores propios (`EP-NN`); Defectos del encargo (`DE-NN`: cita, qué ocurrió, qué debió decir, tipo); Fricciones de entorno (`FE-NN`, viñeta sangrada `  - <qué> → <cómo se sorteó o por qué congeló>`); Intervenciones humanas (viñetas sangradas `  - <hora> <qué>`); Desviaciones; Dudas (contexto, pregunta CERRADA, qué quedó bloqueado). Las líneas con prefijo `- duda: ` e `- intervencion: ` van solo en `## Cierre`.

### 9.4 `## Cierre` (FASE L)

Un punto por línea, con su número y su rótulo literal al comienzo:

1. Resumen:
2. Inventario de commits: (`git log <hash_inicial>..HEAD --oneline`, una línea por commit, rotulada con su fase)
3. Auditoría de FASE R: tabla (o referencia) con el veredicto.
4. Verificación de invariantes: debajo, una sola línea por invariante, `- 🔒N <nombre>: PASA` o `- 🔒N <nombre>: FALLA (<evidencia>)`, y `FALLA (no medido: <causa>)` para el que no se pudo medir.
5. Decisiones del titular registradas: D-S33-9, la opción A, el pipeline a cargo de Claude Code y la publicación de Costa Central sin esperar al resto del país (§2), y las que tome durante la corrida.
6. Estado de cifras: resto del país idéntico (🔒1, con la línea de `payload.sh`); filas agregadas 8, 2 y 73; vigente nacional 2019; datos de 2016-2019 intactos (🔒6); pruebas F1 a F4 y spot-check; M-DERIVA medida o no medida (rama de Babel).
7. Dudas y pendientes consolidados: una línea `- duda: ` por cada duda, con su pregunta cerrada intacta, más los BLOQUEA y los REPARA abiertos; y los pendientes para el traspaso: «revisión visual del aviso de cobertura parcial, de la trayectoria con 2026 y de la comparación con año por columna, en escritorio y en iPhone»; «contrato `categoria_rbd_contrato.parquet`: v1 declara 2016-2019 y `34_exportar_contrato_categoria.R` ya leería 2026; decidir una v2 antes de regenerarlo»; «la suite de documentación (`50_documentacion/suite/documentar.R`) y `gobernanza_datos.md` siguen diciendo 2016-2019»; «D-S33-10 (`trayectoria_2019_2026`) sin destino en el motor».
8. Registro de errores: una sola tabla, una fila por evento de las fases y por cada fila del sondeo del protocolo, con este encabezado fijo:

   | id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
   |---|---|---|---|---|---|---|---|---|---|---|---|

   `origen`: `ejecucion`, `encargo`, `protocolo` o `entorno`; `id`: `EP-NN`, `DE-NN`, `DP-NN` o `FE-NN`. `tipo`: para `encargo`, `premisa_refutada`, `residual_disparada`, `alcance_insuficiente`, `ambiguedad_interpretada`, `insumo_faltante`, `paso_inejecutable`, `texto_instalado_impreciso` o `costo_desproporcionado`; para `protocolo`, `regla_inviable`, `regla_contradictoria`, `regla_ambigua` o `costo_desproporcionado`; para `ejecucion`, `lectura_agrupada`, `medicion_en_tanda`, `medicion_sin_preregistro`, `cifra_sin_medir`, `comando_fuera_de_forma`, `ruta_absoluta`, `edicion_del_log`, `orden_de_pasos`, `esperado_mal_transcrito`, `ficha_invalida`, `invariante_mal_citado` u `otro`; para `entorno`, una palabra en snake_case (`pausa` para toda detención ajena al titular). `costo`: `ninguno`, `rehecho`, `tarea_congelada`, `llamadas_extra <n>` o `minutos <n>`. `escapo_a`: en `encargo`, `capa1`, `conformidad`, `tecnico`, `simulacion`, `segunda_ronda`, `no_detectable` o `ninguna_capa_lo_cubre`; en los demás orígenes, `no_aplica`. `patron`: `PAT-NN`, `PAT-NUEVO-<slug>` u `otro`; `regla_propuesta`: una frase o `ninguna`. Sin eventos: el encabezado y una sola fila cuya primera celda es `ninguno`. En el log, la tabla va sin cercas.
9. Notas para el revisor: qué mirar con ojo crítico.
10. Estado de cierre: qué quedó commiteado (sin push: lo publica el titular después de la evaluación) y qué queda al titular.
11. Calidad del encargo: sus filas son las de origen `encargo` del punto 8.
12. Fricciones de entorno: sus filas son las de origen `entorno` del punto 8.
13. Intervenciones y tiempos: las líneas `- intervencion: `, una por evento; inicio y fin de la ficha; la duración; la estimación (`sin base`); la suma de las duraciones de las fases; y las compactaciones de contexto con la fase en que ocurrieron.

### 9.5 Bloque J (slot reservado en FASE 0, relleno en FASE L)

```markdown
## J. Juicio
- Meta y resultado: <qué se pidió> → <cumplida | parcial | no cumplida>, en una línea.
- Estado por tarea: T1 completada (<hash>); T2 completada (<hash>); T3 completada (<hash>).
- Commits: <N> en <hash_inicial>..<hash_final> (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales <k> fix(auditoria).
- Auditoría (FASE R): <APROBADO | APROBADO CON ADVERTENCIAS | OBSERVADO | BLOQUEADO | omitida: <causa>>; hallazgos B/R/A = <b>/<r>/<a>; reparados <n>; abiertos <m> (<ids>).
- Auditoría de redacción: nivel 3 (puntaje 5); rondas <r>; BLOQUEA/CORREGIR/MENOR = <b>/<c>/<m>; MENOR abiertos <k>.
- Invariantes: <n>/7 PASA; FALLA: <nombres o ninguno>.
- Cifras críticas: <resto del país idéntico (evidencia: 🔒1) | alterado: cuál y por qué>; agregadas <t>/<s>/<r>; vigente nacional <anio>; pruebas <verdes | cuál falló>; M-DERIVA <medida | no medida (rama de Babel)>.
- Decisiones autónomas de mayor riesgo: hasta 3, irreversibles primero, cada una con la alternativa descartada.
- Desviaciones respecto del encargo: <dónde lo ejecutado difiere de lo escrito | ninguna>.
- Calidad del encargo: <N> defectos (<tipos>); escapo_a: <capa o revisor por defecto> | ninguno.
- Dudas abiertas: <N>; las 3 más bloqueantes con su pregunta cerrada.
- Errores propios: <N> registrados; los que costaron más de un turno.
- Qué debe verificar el revisor por sí mismo: <como mínimo, `git show --stat` de T1 a T3 y el sitio local `docs/index.html` en el SLEP Costa Central, en Viña del Mar y en la comparación>.
- No publicado / queda al usuario: sin push por contrato (lo publica el titular después de la evaluación); la revisión visual; el contrato v2.
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración <hh:mm> (ficha; activa <min | no_medible>); compactaciones de contexto <n>.
```

Las tareas de «Estado por tarea» se separan con `;`. Una tarea congelada o no ejecutada se escribe `T2 no ejecutada (depende de T1)`, `T3 no ejecutada (rama de paquetes)` o `T1 congelada (<condición>)`.

---

## 10. Reporte final

- **Primera línea, sin excepción:** la salida literal de `ls -l <LOG>` y de `wc -l < <LOG>` y el hash del commit `docs(log)`.
- **Segundo bloque:** el bloque J copiado tal cual del log.
- Después: la línea de `payload.sh` de T3, la de `pruebas.sh` y la de M-DERIVA, en una línea cada una; el manifiesto (los `git hash-object` de los dos insumos de T2 paso 3); verificaciones con evidencia; pendientes; todo residuo con sus rutas; la carpeta temporal para que el titular la borre, en su forma de Windows (`<TMPW>`, que el titular usa en PowerShell; el reporte no se versiona); y «lo que falló o sorprendió; si nada, decirlo explícitamente».
- **Bloque 80/20, antes de la última línea:** la salida estándar, literal, de `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>`, corrida después del commit `docs(log)`. Claude Code no la redacta ni la edita. Si el indexador falta o sale con un código distinto de `0`, esa posición dice `bloque 80/20: no derivado (<causa>)`.
- **Última línea, literal y obligatoria** (la ruta, el hash y `<N>` se copian de la primera línea):

```text
→ Sesión redactora: lee completo `50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
```

---

## 11. Exclusiones de la cadena (con su razón)

- **Push:** lo hace el titular después de leer la evaluación del log; con él, GitHub Pages publica el motor.
- **Resto del país en 2026 (#15, segunda fase):** la fuente está por decidir con el titular; cuando llegue, `ANIO_VIGENTE_NACIONAL` pasa a 2026 y `COBERTURA_PARCIAL` se vacía (decisión nueva de §7, `motor.patch`).
- **Contrato `categoria_rbd_contrato.parquet` (v1, 2016-2019):** su ampliación a 2026 es una decisión de contrato con consumidores en otros repositorios; `34_exportar_contrato_categoria.R` no se corre aquí.
- **D-S33-10 (`trayectoria_2019_2026`):** sin destino en el motor (§1); se precisa con el titular.
- **Suite de documentación y `gobernanza_datos.md`:** siguen diciendo 2016-2019; cambio de documentación en una intervención aparte.
- **#16 (bloque de versionado de la ordenación):** encargo propio (D-S33-8). Este encargo deja dos líneas `!` nuevas en el bloque local del `.gitignore`, que ese encargo debe conservar.
- **#19 (Región de Valparaíso) y #20 (pestaña Alertas):** pendientes nuevos de esta sesión, sin propuesta aprobada.
- **#18 (carpeta vacía del expediente del traspaso anterior):** cerrado antes de esta redacción (fuente: `ls` por el puente; el titular la borró). Este expediente reutiliza su nombre: el comando `Remove-Item` del traspaso v33 **no se vuelve a correr**, porque ahora borraría este encargo, su log y sus anexos.
- **#6 (re-clonar el Mac), #9 (repositorios hermanos), #11, #12 y #17 (sesión BIBLIOTECA):** fuera de este repositorio o de esta estación, o tareas manuales del titular.

---

## 12. Mensaje de lanzamiento

→ PowerShell (abre Claude Code en la raíz del repositorio, con renv desactivado para todo proceso R hijo, el modelo, el esfuerzo de `EJECUCIÓN:` y el modo de permisos por omisión):

```powershell
$env:RENV_ACTIVATE_PROJECT='FALSE'; Set-Location -LiteralPath 'C:\GitHub\slep_categoria_desempeno'; claude --model claude-opus-5-5 --effort high --permission-mode default
```

→ Claude Code:

```text
Ejecuta el encargo 50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_encargo.md.
Memoria automática de Claude Code: apagada.
Estoy presente durante toda la corrida: apruebo cada diálogo de permisos cuando aparezca. Sin push.
```

---

## Anexo de auditoría de redacción
- Nivel: 3 (puntaje 5: C1, C2, C8; según puntaje)
- Rondas: 1 de 3 (ronda 1: conformidad y criterios, técnico, simulación, cubiertos por dos revisores; ronda 2: no corrió: sin BLOQUEA en la ronda 1)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, no_reejecutables 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: D-S33-9, D-S33-10, opción A, pipeline a cargo de Claude Code, publicación de Costa Central sin esperar al resto del país, instrucciones del traspaso v33 §12
- Ronda 1: BLOQUEA 0, CORREGIR 6, MENOR 12
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 16
- Límite declarado: lo que no corre en el contenedor Linux de la sesión redactora se mide en la estación: la sonda de entorno con las claves de Windows (H2), `cygpath` y `<TMPW>`, la cadena `Rscript` y el bash de Git para Windows de `medir.R` (comillas y conversión de rutas en los `--comando` y `--esperado`), la instalación de Babel desde el registro de npm con Node 26 (H5, con su rama), la regeneración del payload con R 4.6.2 y arrow 26.0.0 (T3, 🔒1), las salidas de R con CRLF (las piezas las quitan con `tr -d '\r'`), el remoto con `.git` (el clon del contenedor no lo trae) y la validación de la ficha, el índice y el bloque 80/20 de FASE L sobre un log completo
- Condición de la sesión: completa

Hallazgos de la ronda 1, cada uno con su corrección aplicada. CORREGIR: T2 pasa a requerir T1 (versionar los insumos sin el motor nuevo dejaba 2026 vigente nacional), con lo que el residuo de una T1 congelada no alcanza a T2; `RENV_ACTIVATE_PROJECT=FALSE` en el comando de lanzamiento; filas de §2 para «solo el titular corre pipelines», «no se contacta a la Agencia» y el ✅ de `_archivo/`, y en §11 #6, #9, #11, #12, #17 y #18 (este último reutiliza su nombre como expediente: su `Remove-Item` no se vuelve a correr); `babel.sh` con `package.json` propio y `--prefix` (npm podía escribir en una carpeta superior de `<TMP>`); lectura de nombres de personas por archivo (el diff completo de T1 no cabe en una salida). MENOR: `verificar_payload.R` imprime la cobertura parcial (`parcial 2026 503 Costa Central`); control (d) de FASE R no aplicable sin (a); rama de paquetes que deja también a T2 sin ejecutar (usa `readxl`); instalación de Babel en una pieza en vez de un `bash -c` anidado; `git commit -- <rutas>` en todo commit; asunto de T3 con la forma del historial (`deploy(motor)`); conteo de `git status` en FASE 0 sin exigir los dos registros de la sesión; sin `tr -d " "` tras `wc -l`; `npx --no` en `mderiva.sh`; descripción de `privacidad.sh` (la raya larga se cuenta solo en el log); 🔒4 en FASE R desde las mediciones previas a cada commit; anexo completo.

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| condición 4 (anclas, H4) | `anclas.sh` después de los parches | si (doce valores distintos) | si (14 valores de `<H0>` en el clon y por el puente) |
| condición 5 (piezas) | `extraer.sh` con una pieza inexistente | si (md5 del archivo vacío) | si (22 md5 iguales a §7) |
| condición 3 (kit) | sin caso: comparación de blobs fijados | no aplica | si (blobs iguales por el puente) |
| condición 7 (`git apply --check`) | sin caso propio: código del comando | no aplica | si (`rc 0` en el clon, dos revisores) |
| T1 paso 3 (md5 instalados) | `anclas.sh` antes del parche | si (diez valores de `<H0>`) | si (columna «después», clon) |
| T1 paso 5 (M-DERIVA) | JSX de `<H0>` contra el template de T1 | si (`distintas 146`) | si (`distintas 0` en `<H0>` y después de T1) |
| T1 paso 4 (`parse_ok`) | sin caso propio: error de sintaxis de R | no aplica | si (`parse_ok`, clon) |
| T2 paso 3 (reapertura) | `20_insumos/otro_2026.xlsx` | si (`ignorado`) | si (`abierto` los dos autorizados) |
| T3 paso 2 (pipeline) | año 2026 sin declarar en `ANIOS_*`; RBD ajeno al SLEP en `cdb_2026`; fuga de celdas comunales 2026 en `32` | si (el paso 31 o el 32 se detiene con su mensaje) | si (`rc 0`, 4 pasos OK, 0 avisos, clon) |
| T3 paso 4 (pruebas) | parquet de `32` con celdas comunales 2026; pruebas viejas sobre datos con 2026 | si (F1 y F2 en FALLA) | si (F1 a F4 en verde y spot-check 8 más 2, clon) |
| 🔒1 resto del país | año 2018 en vez de 2026; una cifra 2019 alterada en una copia | si (`resto distinto`) | si (`resto identico`, clon; referencia contra sí misma) |
| 🔒2 segunda señal | `senal_plantado.jsx` con altura 8 | si (`senal 5`) | si (`senal 6` antes y después de T1) |
| 🔒3 atribución | `atrib_plantado.txt` | si (`atribucion 1`) | si (`atribucion 0` desde `ce65caa`, clon) |
| 🔒4 privacidad del staging | `staged_plantado.txt` armado con `printf` | si (`rut 1 atribucion 1`) | si (`rut 0 atribucion 0` en los cuatro commits, clon) |
| 🔒5 alcance | `alcance.sh 05a470e ce65caa` | si (`fuera 41`) | si (`fuera 0` tras T1, T2 y T3, clon) |
| 🔒6 datos | `git diff` entre `05a470e` y `ce65caa` | si (dos líneas) | si (vacío hasta T1, dos `A` desde T2, clon) |
| 🔒7 universo de los insumos | `xlsx_plantado.csv` con RUT, columna RUT y un RBD de adultos | si (`rut 1 cols 1 excluidos 1`) | si (`rut 0 cols 0 excluidos 0` en los dos `.xlsx`) |
| chequeo de alcance de tarea | `arbol_plantado.txt` | si (`arbol 2`) | si (`arbol 0` tras cada commit, clon) |
| privacidad (FASE L paso 6) | expediente plantado con `printf` | si (`rut_codigo=0 raya=1 rutas_codigo=0`) | si (`1 0 1` sobre un expediente limpio) |

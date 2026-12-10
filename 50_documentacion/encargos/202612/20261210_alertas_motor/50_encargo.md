# Encargo: pestaña Alertas del motor de Categoría de Desempeño (sesión 34)

> Patrón: `encargos_autonomos/encargo_autonomo_claude_code_v1.md` (v1.16) del
> kit `herramientas_dev`. Este encargo transcribe lo que Claude Code necesita del
> patrón (arranque, ficha, bloque J, FASE R, FASE L y reporte): no hace falta
> abrirlo. Léelo completo con la herramienta de lectura, en tramos de 200 líneas
> con `offset` y `limit`, hasta el anexo de auditoría, antes de la llamada de
> `mktemp` (§8.0 paso 1). Redactado por el asistente de análisis en la sesión 34
> (2026-12-10), sobre `main` en `c5a1b16`, igual a `origin/main`.
> Destino: `50_documentacion/encargos/202612/20261210_alertas_motor/50_encargo.md`.

```text
EXPEDIENTE: 50_documentacion/encargos/202612/20261210_alertas_motor; ORIGEN: ninguno
EJECUCIÓN: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0
ESTIMACIÓN: sin base (n < 5)
AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 5: C1, C2, C8); anexo al final
```

---

## 0. Encabezado de contrato

- **Meta:** publicar en el motor la pestaña **Alertas** (pendiente #20), a la derecha de «Comparar territorios», con las siete alertas y las reglas que aprobó el titular en la sesión 34 (§2): tarjetas que filtran una tabla de establecimientos, alertas calculadas en R y probadas con casos fijos, y un aviso en los territorios cuyo año vigente es anterior a 2026. El resto del payload del motor queda idéntico. Dos commits de trabajo (código con sus pruebas, y motor regenerado), sin push: lo publica el titular después de la evaluación (fuente: decisiones del titular de la sesión 34, §2; código redactado y simulado por la sesión redactora, §1).
- **Modo y disciplina:** modo autónomo, todo en este turno. Subagentes: **no se admiten** (`Subagentes: 0` en cada tarea; tampoco los que la herramienta lance por su cuenta para revisar su trabajo). Si la sesión quedó en `ultracode`, el encargo manda: 0 subagentes, y el encabezado del log lo declara.
- **Abreviaturas.** `<EXP>` es `50_documentacion/encargos/202612/20261210_alertas_motor`; `<A>` es `<EXP>/anexos`; `<LOG>` es `<EXP>/50_log.md`; `<KIT>` es `../herramientas_dev`, el kit, hermano del repositorio en la estación; `<TMP>` es la carpeta que crea `mktemp -d -p /tmp` en FASE 0 paso 1, en su forma de Git Bash (`/tmp/tmp.<sufijo>`), que es la que va en los comandos; `<TMPW>` es la misma carpeta en la forma que imprime `cygpath -m`, la que usan las herramientas de lectura, escritura y edición; `<H0>` es `c5a1b16`, el `HEAD` de partida. `<TMPW>` lleva la carpeta personal del titular: **nunca** se escribe en el log ni en `<A>`.
- **MEDIR.** Toda medición con valor esperado, desde que existe el log (FASE 0 paso 4), corre con
  `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --log=<LOG> --esperado='<esperado>' --comando='<comando>'`,
  que escribe `medir:`, `esperado:` y `obtenido:` en ese orden, corre el comando con el bash de Git para Windows desde la raíz y devuelve su código (forma `<MEDIR>`). Las corridas largas (instalación de Babel, M-DERIVA, pipeline, pruebas) agregan `--timeout=560`, y la herramienta de shell se llama con un plazo de 600000 ms. Ningún `--comando` de este encargo lleva comillas dobles internas con `|` o `^`.
- **Un esperado literal por medición, de 20 líneas o menos.** `medir.R` manda a un anexo toda salida de más de 20 líneas y entonces su `obtenido:` no puede coincidir: ninguna medición de este encargo con esperado literal pasa de 20 líneas.
- **Esperado literal, sin alternativas.** Cada `esperado:` es una sola salida literal. Donde el encargo prevé otra salida legítima, la nombra junto a la medición como **rama**: el ejecutor no reescribe el esperado; deja el `obtenido:` como salió, anota en un `dato:` qué rama aplica y sigue la regla de la rama.

### 0.1 Contrato de entorno

1. **ENTORNO:** Claude Code en la estación Windows del titular (`estacion_windows`), con la herramienta de shell en el bash de Git para Windows, lanzado con el directorio de trabajo en la raíz del repositorio `slep_categoria_desempeno` (se comprueba en FASE 0 paso 1) y con `claude --model claude-opus-5-5 --effort high --permission-mode default` (§12). R es 4.6 con la **biblioteca global** del usuario: todo `Rscript` de este encargo lleva `--no-init-file` (el `.Rprofile` del repositorio activa renv, cuya biblioteca no está restaurada en esta estación). Node y npx están en el `PATH` (H5). **Presencia del titular:** presente de punta a punta; aprueba cada diálogo de permisos, o activa el modo automático de permisos y lo anota como intervención; por eso no hay FASE −1. **Red:** solo la instalación de Babel en `<TMP>` (autorización 4). Sin `git fetch` y sin push. Todo bloque de más de una línea va en un `.sh` de §7; `bash -c '...'` queda para un comando de una línea; nunca un heredoc. **Archivos que escribe la herramienta de escritura en Windows:** pueden salir con CRLF; por eso todo archivo que se instala en el repositorio llega por el parche de §7 (extraído con `extraer.sh`, con LF) y se verifica por md5.
2. **INSUMOS:** este archivo; el repositorio en `<H0>`; los parquet intermedios de `40_salidas/intermedios/` (ignorados), que dejó la corrida del pipeline del encargo `20261210_categoria_2026_costa_central` y que la prueba de alertas lee antes de regenerar el motor (T2 paso 2); las piezas de §7, extraídas de este encargo en FASE 0 paso 5; del kit, `encargos_autonomos/medir.R`, `encargos_autonomos/sonda_entorno.R`, `encargos_autonomos/98_indexar_encargos.R` y `plantillas/10_locale.R` (este último lo ejecutan `medir.R` y `sonda_entorno.R` por su cuenta), con sus blobs fijados en H3 (§3); los paquetes `@babel/cli`, `@babel/core` y `@babel/preset-react` 8.1.5 del registro de npm (autorización 4). Nada más.
3. **POSICIÓN:** todo comando se escribe desde la raíz del repositorio, sin `cd` (las variables de shell no persisten entre llamadas; las rutas de `<TMP>` se escriben completas con su valor), salvo el `cd` que `babel.sh` y `mderiva.sh` hacen en su subshell. Toda variable de entorno de la que dependa una compuerta se mide dentro de R. Las horas se miden con `date -Iseconds`. Todo `git status` y `git diff` lleva `--no-renames`.
4. **EXPEDIENTE:** `<EXP>`. El log es `<LOG>`; las salidas largas van a `<A>`. El log y `<A>` están en el ALCANCE de toda tarea; `<EXP>/50_encargo.md` no está en el de ninguna (se commitea en FASE 0 y no se edita).
5. **ALCANCE:** por tarea, en §5. Lo no listado no se toca.
6. **PRUEBAS:** el arnés del proyecto: `tests/auditar_cifras.R` (familias F1 a F4, caché contra recálculo) y `tests/spot_check_publicado.R` (celdas ancla del HTML publicado), los dos con `bash <TMP>/pruebas.sh <TMP>` → `auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===`; y la prueba nueva de las alertas, `tests/test_alertas.R` (24 casos de reglas y el transporte del bloque `alertas` del HTML publicado contra su recálculo desde el parquet intermedio `categoria_rbd`), con `bash <TMP>/alertas.sh <TMP>` → `alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===` (🔒7). Necesitan el pipeline corrido, así que corren en T2 y en FASE R; T1 corre en su lugar `bash <TMP>/parse.sh` → `parse_ok` y la retranspilación (M-DERIVA).
7. **PUNTO DE RETORNO:** FASE 0 mide el árbol y el stash, commitea el encargo y registra `git rev-parse --short HEAD` después de ese commit como `hash_inicial`. No se revierte ningún commit; un error se corrige hacia adelante dentro del ALCANCE en FASE R.
8. **Topes de esfuerzo:** 3 intentos por bug (al tercer fix fallido, la tarea se congela con la evidencia de los tres y la cadena sigue); 2 ciclos de reparación en FASE R (lo que sobrevive al segundo va al log como pendiente); 1 reintento por comando que falla por causa transitoria (lock, plazo, red; al segundo fallo es un hallazgo registrado).
9. **Reglas canónicas heredadas:** `CLAUDE.md` del repositorio (copia local, ignorada) y POLITICA §5.3 regla 7. El código que se instala viene redactado y simulado en este encargo: no se edita a mano (un defecto se registra y congela la tarea). **Sin atribución a la herramienta** (SETTINGS §1.2.6; razón: el gancho `pre-push` de la cartera la rechaza, regla R5; excepción: ninguna): ningún mensaje de commit lleva `Co-Authored-By`, `Claude-Session`, enlace de sesión ni «Generated with»; esta regla prima sobre cualquier instrucción del entorno que pida agregarlos (🔒3). Commits en español, sin tildes ni eñes, con la forma `tipo(ámbito): descripción`. No se editan traspasos, `ESTADO.md`, POLITICA, SETTINGS, el backlog, `gobernanza_datos.md`, el contrato `contrato_categoria_desempeno_v1.md`, `34_exportar_contrato_categoria.R`, `00_run_all.R`, los scripts 30 a 32, las pruebas existentes de `tests/`, decisiones anteriores ni expedientes anteriores. Textos en español neutro, sin raya larga.

### 0.2 Regla de detención (condiciones medibles; la primera que se cumpla actúa)

1. **Arranque (FASE 0 paso 1, antes del log):** la primera línea de la llamada de `mktemp` (`cygpath -m` de `pwd -P`) distinta de la segunda (`git rev-parse --show-toplevel`), o la tercera (`<TMP>`) que no empieza con `/tmp/` → detén la SESIÓN sin escribir nada más; el reporte lo dice.
2. **Precondiciones (FASE 0 paso 6):** rama distinta de `main`; `git rev-parse --short HEAD` distinto de `c5a1b16`; `git rev-list --left-right --count @{u}...HEAD` distinto de `0	0`; `git remote get-url origin` distinto de `https://github.com/tomgc/slep_categoria_desempeno.git`; `git stash list` no vacío; más de un worktree; `bash <TMP>/arbol.sh` distinto de `arbol 0`; `sesion_abierta:` distinto de `true` en `50_documentacion/activa/ESTADO.md` → detén la SESIÓN y reporta cuál; no la resuelvas.
3. **Kit (H3):** un blob de los cuatro archivos del kit distinto del de §3, o uno de ellos con cambios locales → detén la SESIÓN.
4. **Anclas (H4):** un md5 de §3 distinto del esperado, o la lista de `40_salidas/intermedios/` distinta de §8.0 paso 9 → detén la SESIÓN (el repositorio cambió desde la redacción).
5. **Piezas:** una pieza extraída con md5 distinto del de §7 → detén la SESIÓN.
6. **Entorno de ejecución (H5):** `paquetes FALSE` → T2 queda no ejecutada (rama de paquetes: el pipeline y las pruebas no corren sin los paquetes, y este encargo no instala paquetes de R), T1 sigue; `node no` o `npx no`, o la instalación de Babel con un código distinto de 0 → la retranspilación (M-DERIVA) queda no medida, es ADVIERTE en FASE R y la cadena sigue (rama de Babel).
7. **Parche:** `git apply --check` del parche con código distinto de 0 → congela T1 y T2 queda no ejecutada (no se aplica a mano ni por otra vía).
8. **Invariante:** un 🔒 en FALLA al cierre de una fase → congela la tarea de esa fase y sus descendientes; si se midió después del commit, la tarea queda congelada con su commit (no se revierte) y sus archivos modificados se anotan como `residuo:`.
9. **Denegación:** el titular rechaza un diálogo de un comando autorizado → congela la tarea en curso y sus descendientes, con la cita literal en la sección de la fase; sin reintentar por otra vía.
10. **md5 del encargo:** `md5sum <EXP>/50_encargo.md` distinto de `encargo_md5` al cerrar una fase → congela esa tarea y sus descendientes.
11. **Sesión detenida con el log ya creado:** la tarea en curso queda congelada; las tareas sin ejecutar abren igual su sección con `Estado: no ejecutada (sesión detenida: condición N)`. FASE R se omite y el bloque J lo declara como `omitida: condición N` (también en `fase_r.veredicto`). FASE L corre siempre, y su paso 7 espera las secciones que existan más una línea `- faltante: FASE R (omitida: condición N)`. Si la sesión se detuvo antes del commit `docs(encargo)`, FASE L corre los pasos 1 a 7 y no hace commit: el log queda sin seguimiento y se declara en el reporte; lo que necesita `hash_inicial` se anota `no_medible`.
12. **Residual:** cualquier estado, conteo o resultado no enumerado en este encargo → congela ESTA tarea, regístrala como duda (contexto en una línea, pregunta CERRADA, qué quedó bloqueado) y sigue con la próxima tarea independiente. Fuera de una tarea: en FASE 0, detén la SESIÓN; en FASE R y FASE L, se registra como duda y la fase sigue. **Residuo de una tarea congelada:** sus archivos sin commitear se dejan como están, se anotan como `residuo:` y no se limpian.

### 0.3 Autorizaciones (lista cerrada)

1. `mktemp -d -p /tmp` (una vez, FASE 0 paso 1); `mkdir -p <A>`; el testigo de FASE 0 paso 3; extraer las piezas de este encargo con el `sed` de FASE 0 paso 5 y con `bash <TMP>/extraer.sh`, hacia `<TMP>` y `<A>`; escribir con la herramienta de escritura en `<TMPW>` los archivos plantados de H6 (`atrib_plantado.txt`, `arbol_plantado.txt`) y con los `printf` y el `sed` de H6 `staged_plantado.txt`, `senal_plantado.jsx` y el expediente plantado de `privacidad.sh`; y con el `sed` de T2 paso 2, `<TMP>/test_plantado.R`.
2. Correr con `bash` las piezas `.sh` de `<TMP>`, y con `Rscript --no-init-file` la pieza `.R` de `<TMP>` (por medio de `payload.sh`), los cuatro archivos del kit nombrados en §0.1 punto 2 (`98_indexar_encargos.R` con `--validar=<LOG>`, `--escribir` y `--resumen=<LOG>`), `00_run_all.R` (por medio de `pipeline.sh`, T2), los dos archivos de pruebas existentes de `tests/` (por medio de `pruebas.sh`, T2 y FASE R) y `tests/test_alertas.R` y su copia plantada `<TMP>/test_plantado.R` (por medio de `alertas.sh`, T2 y FASE R). Son lo único fuera del repositorio y de `<TMP>` que se lee o se corre; `git -C ../herramientas_dev hash-object` y `status` (H3) solo leen.
3. `git show <ref>:<ruta> > <TMP>/<archivo>` de exactamente cuatro casos: `<hash_inicial>:30_procesamiento/33_app.jsx` a `<TMP>/app_viejo.jsx` (T1 paso 5); `<hash_inicial>:docs/index.html` a `<TMP>/ref.html` y `053656f:docs/index.html` a `<TMP>/viejo.html` (T2 paso 1); y `HEAD:docs/index.html` a `<TMP>/publicado.html` (FASE R paso 2).
4. **Instalación de Babel en `<TMP>` (H5):** `bash <TMP>/babel.sh <TMP>` por `<MEDIR>`, una vez (más un reintento por causa transitoria): crea `<TMP>/babel` con un `package.json` propio (`{}`), corre ahí `npm install --prefix . --no-audit --no-fund @babel/cli@8.1.5 @babel/core@8.1.5 @babel/preset-react@8.1.5` con su salida en `<TMP>/npm.txt` y copia `babel.config.json` (el manifiesto propio y `--prefix` impiden que npm escriba en una carpeta superior de `<TMP>` que tenga `package.json` o `node_modules`). Razón: la retranspilación de `33_app.jsx` (M-DERIVA) verifica que el template instalado sea el que deriva de la fuente; Babel 8.1.5 es la versión con que la sesión redactora la midió y con la que el encargo `20261210_categoria_2026_costa_central` la midió en esta estación. Excepción: ninguna otra instalación (ni de paquetes de R, ni global).
5. En T1: `git apply <TMP>/motor.patch`, solo después de `git apply --check` con código 0.
6. En T2: `bash <TMP>/pipeline.sh <TMP>`, que corre `run_all()` (pasos 30 a 33): reescribe los parquet ignorados de `40_salidas/`, `40_salidas/motor_categoria.html` (ignorado) y `docs/index.html`; `bash <TMP>/pruebas.sh <TMP>`, que escribe los reportes ignorados de `tests/reportes/`; y `bash <TMP>/alertas.sh <TMP>`, que no escribe en el repositorio.
7. Todo commit con la forma de §6.2, en `main`: `docs(encargo)` (FASE 0), uno por T1 y T2, los `fix(auditoria)` de FASE R y el `docs(log)` de FASE L.
8. Crear el log con la herramienta de escritura; anexarle líneas con la herramienta de edición o con `medir.R`; reemplazar con la herramienta de edición las claves `null` de la ficha y la línea `(lo rellena FASE L)` del bloque J. Ninguna otra edición de texto ya escrito, salvo una edición de rama: reemplazar la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` en un anexo propio en FASE L paso 6. Además: escribir `<A>/50_r_inventario.txt` (FASE R paso 1) y los anexos que cada fase ordena.

**Nada más.** Cada prohibición, con su razón y su excepción:

- ningún `rm`, `rmdir`, `unlink` ni `git rm`, tampoco dentro de `bash -c` ni de un `.sh` (razón: nada se borra; excepción: ninguna); `<TMP>` queda al terminar y el reporte lista su ruta para que el titular la borre;
- ningún `--force`, `--no-verify`, `revert`, `reset`, `restore`, `checkout --`, `stash` (salvo `git stash list`), `commit --amend`, `git add -A`, `git add .`, `git add -f` ni `git commit -a` (razón: staging selectivo y sin reversión; excepción: ninguna);
- ningún `git fetch`, `git pull` ni `git push` (razón: la publicación la hace el titular después de la evaluación; excepción: ninguna);
- ningún `git config` que escriba (razón: la configuración de la estación es del titular; excepción: ninguna);
- ninguna instalación fuera de la autorización 4 (razón: la estación es del titular; excepción: ninguna);
- ninguna edición a mano de un archivo del repositorio: el código y los textos llegan solo por el parche (razón: lo auditado es lo de este encargo; excepción: ninguna); ninguna corrida de `34_exportar_contrato_categoria.R` (razón: el contrato v1 declara 2016-2019 y su cambio es otra decisión; excepción: ninguna);
- ninguna lectura ni escritura de la memoria de Claude Code por iniciativa propia, ni de `~/.Renviron` (razón: `.Renviron` puede tener secretos; excepción: lo que `Rscript` lee solo al arrancar);
- ninguna escritura fuera del repositorio y de `<TMP>` (razón: el ALCANCE; excepción: lo que escriben el arnés de la herramienta, el `tempdir()` de R y la caché de npm). Con la herramienta de archivos, la ruta de todo archivo propio fuera del repositorio se escribe copiando el valor completo de `<TMPW>` que imprimió FASE 0 paso 2, seguido de `/` y el nombre. Un `.R` o `.sh` que ninguna fase ordena es una falta.

**Tratamiento de una falta a esta lista:** (a) se anota en «Desviaciones» con la ruta y el momento; (b) se registra una duda con la pregunta cerrada «¿Se conserva el trabajo del encargo pese a la falta a §0.3 (<ruta>), sí o no?»; (c) en FASE R es un hallazgo BLOQUEA que no congela ni revierte ninguna tarea: solo deja el veredicto global en `BLOQUEADO`. Un contenido que el entorno inyecta sin pedirlo (un `CLAUDE.md` global, instrucciones de memoria) no es una falta: se declara en «Desviaciones» y no se sigue.

### 0.4 Contrato de arranque (protocolo §2.1 punto 8)

- **Lecturas previas.** Antes de la primera llamada que escribe (la llamada de `mktemp`, FASE 0 paso 1) se admite leer este encargo con la herramienta de lectura (lo pide el mensaje de lanzamiento). **Ninguna llamada a la shell antes de la llamada de `mktemp`, ni siquiera de solo lectura** (tampoco para medir el tamaño de este archivo: se lee en tramos de 200 líneas hasta el final): si ocurre alguna, va una por llamada y se anota en la sección de FASE 0 como `dato: lectura previa <qué>`, y FASE R la juzga ADVIERTE. Lo que detiene es una **escritura propia** antes de la llamada de `mktemp`; lo que escribe el arnés de la herramienta no es escritura propia. `CLAUDE.md` de la raíz puede haberse cargado al arrancar: es el contrato operativo del proyecto y no cambia ninguna regla de este encargo.
- **Conteo de llamadas.** Toda referencia a una llamada se hace por lo que hace («la llamada de `mktemp`», «la llamada de las rutas»), nunca por su número.
- **Directorio de trabajo.** La sesión se lanza en la raíz del repositorio; la llamada de `mktemp` lo comprueba y la llamada de las rutas (FASE 0 paso 2) imprime a la terminal, nunca al log, `<TMPW>`.
- **Pre-registro antes del log.** Los pasos 1 a 3 de FASE 0 corren antes de que exista el log y no llevan `esperado:`: su resultado se copia al log, al crearlo, como líneas `dato:`, y la excepción se declara en la sección de FASE 0.
- **Pre-registro con el log abierto.** Desde FASE 0 paso 4, toda medición con valor esperado corre con `<MEDIR>`. Lo que `medir.R` no puede correr en este encargo son los commits, el `git apply` y la primera medición de H3 (segunda excepción, abajo). Un commit lleva su `esperado:` en una **edición del log distinta y anterior a la llamada que corre el comando**, nunca en la misma tanda. La forma: la edición escribe `comando: <el git commit literal>` y `esperado: [main <hash>] <asunto>` (con el texto `<hash>`), y el `obtenido:` se anexa después con la marca `(escrito después: <fase>)`; `medir.R --revisar` los cuenta como `sin_medir`, y es la excepción declarada de este encargo; la segunda excepción, con la misma forma y la marca `(escrito después: FASE 0)`, es la primera medición de H3 en FASE 0 paso 4, que verifica `medir.R` antes de usarlo. El `git apply` (sin `--check`) no lleva `esperado:`: su efecto lo mide el `<MEDIR>` de `anclas.sh` que lo sigue. **Un `<MEDIR>` por tanda, nunca dos en paralelo**, y ninguna edición del log en la tanda de un `<MEDIR>`; la edición con el esperado de un commit y el commit van en llamadas sucesivas, nunca en la misma tanda. Antes de cada edición del log, la herramienta de lectura lo vuelve a leer desde un `offset` que cubra el final.
- **Testigo de permisos.** La primera escritura con la herramienta de archivos es `<TMPW>/00_testigo.txt` (FASE 0 paso 3), escrito, leído y editado con las herramientas. Si el titular aprueba un comando con «no volver a preguntar en este proyecto», la herramienta escribe `.claude/settings.local.json` en la raíz: es escritura del arnés, la ignora el `.gitignore` común y `arbol.sh` la filtra; no se commitea y se declara en «Desviaciones».
- **Esperas.** Ninguna espera suelta.
- **Memoria y búsquedas.** El titular lanza con la memoria automática de Claude Code apagada y lo confirma con la línea literal «Memoria automática de Claude Code: apagada.» (FASE 0 paso 6 la anota). Las búsquedas en el repositorio van por `git ls-files` o `git grep`, no por las herramientas de búsqueda propias de la herramienta.
- **Shell de la herramienta.** Es el bash de Git para Windows: los argumentos con forma de ruta POSIX (`/tmp/...`) que reciben programas nativos (`Rscript`, `git`) los convierte la shell a la forma de Windows; por eso los comandos usan `<TMP>` y las herramientas de archivos `<TMPW>`. Un código de salida se mide dentro del comando (`echo "rc $?"`). `grep -c` imprime `0` con código `1` sin coincidencias, y ese código no es falla.
- **Diálogos previstos.** Los de FASE 0 (testigo, `mkdir`, escrituras en `<TMPW>`, los archivos del kit, la instalación de Babel), el `git apply` y los commits de cada tarea, el pipeline y las pruebas en T2 y el indexador en FASE L. El titular los atiende, o activa el modo automático de permisos; en `## Cierre` va una sola línea fija, `- intervencion: <hora al cerrar FASE 0> aprobaciones de permisos del titular (presente; conteo no observable)`, más una `- intervencion: <hora> denegación <qué>` por cada denegación y una `- intervencion: <hora> decisión <id>` por cada decisión que el titular tome durante la corrida (el cambio al modo automático de permisos es una decisión, con su hora medida con `date -Iseconds` al recibir el mensaje).
- **Contradicción con una decisión de la sesión.** Las reglas de este encargo se cotejaron con las decisiones del titular sobre #20 de la sesión 34 (mockup aprobado, siete alertas, aviso en los territorios con vigente 2019, toda ausencia interrumpe sin cortar), con D-S33-9 y con las instrucciones vigentes del traspaso v33 (§2).

### 0.5 Conducta del modelo (protocolo §2.14)

(a) **Bloque «Finishing work»**, citado literal y en inglés, como lo transcribe el protocolo §2.14. Desde la línea que es exactamente `# Finishing work` hasta la anterior al cierre del bloque, su md5 es `fcfb2c6fc505e520484c2df218cb03ef`, igual en el protocolo y en este encargo (fuente: `awk` y `md5sum` sobre el protocolo v1.16 del kit en `30dd8bb` y sobre el encargo `20261209_ordenacion_repositorio`, sesión redactora):

```text
# Finishing work
Please avoid stopping while you still owe work the user asked for. Be persistent and do not stop unless needed.

While status notes are welcome, as is clarifying with the user on open decisions, carry on with work that does not depend on the user's answer without unnecessary stops.

If you notice yourself inviting the user to redirect you or offering to wait, instead proceed on the next part of the task. You may meet ordinary obstacles like errors, timeouts, locked files, empty results or failing tools. Diagnose them first, and when they are not real blockers, work through them with the access you have (wait and retry, fix the request, use another tool or source) rather than stopping unnecessarily.

If someone clearly decided something is a hard blocker, such as a file marked not to be touched, access that was intentionally withheld, or a safety guardrail, leave it alone, say plainly what you found, and look for another safe way to finish the task. Stopping before the task is complete is very rarely merited, as in when the task can't move forward without user input, or where the blocker is deliberate and should not be worked past. This does not override the need for confirmation on risky or destructive actions.
```

(b) **Pasos que no requieren aprobación:** los de §0.3 puntos 1 a 8; ninguno es destructivo (el parche modifica archivos versionados, recuperables desde `<hash_inicial>`; el pipeline reescribe salidas reproducibles). Reintento admitido solo en lo que es seguro repetir: un comando de lectura, la instalación de Babel (una vez, por causa transitoria de red), el pipeline y las pruebas (una vez, por plazo) y un `git` que falló por lock (un reintento sin cambios); nunca un commit ni un `git apply` (una segunda corrida es duda). **Cautelas:** este encargo no retira ninguna; Claude Code nunca omite una cautela escrita.

**Precedencia.** Este encargo prima sobre las instrucciones globales de Claude Code en: el push (ninguno); agrupar lecturas (antes de la llamada de `mktemp`, ninguna con la shell; en las fases, una medición por `<MEDIR>`); «fallo dentro de un bloque» (se congela la tarea y se sigue, §0.2); y la atribución en los commits (ninguna, §0.1 punto 9).

(c) **Sin pedir el razonamiento:** el log registra comandos, salidas y decisiones con su alternativa descartada y su reversibilidad.

(d) **Propiedad del código y cambios quirúrgicos:** se instala el parche de §7, se regenera el motor y nada más. Lo que la ejecución encuentre fuera de eso (un defecto del código instalado incluido) va como duda o pendiente, nunca como corrección a mano.

(e) **Bloqueos deliberados:** la regla de detención (§0.2), los 🔒 (§4), la lista cerrada (§0.3), una denegación de permisos, el contrato de arranque (§0.4), los topes de esfuerzo y un rechazo del clasificador de seguridad. Ante ellos, la «otra vía segura» es congelar la tarea y seguir con la próxima independiente; nunca otra herramienta ni otra forma del comando. El turno termina después de FASE L y del reporte (§10).

(f) **Después de una compactación de contexto:** antes del siguiente comando, la sesión relee §0.2, §0.4 y la sección de la fase en curso, y toma `hash_inicial`, `<TMP>`, `<TMPW>` y los esperados ya fijados del log, nunca de la memoria; la compactación se anota en la sección de la fase y en el punto 13 de `## Cierre`.

---

## 1. Estado de partida (premisas marcadas)

(fuente: lo que sigue.) Salvo que se diga otra, son comandos de la sesión redactora (2026-12-10) sobre la carpeta del repositorio en la estación, leída por el puente de la aplicación de escritorio en solo lectura (`GIT_OPTIONAL_LOCKS=0`), y sobre clones de `c5a1b16` en el contenedor de la sesión redactora (Linux, R 4.3.3, Node 22, Babel 8.1.5, con el kit en `30dd8bb`). Todas son hipótesis en el entorno de Claude Code y se miden en FASE 0 o en la tarea que las usa.

- `main` = `origin/main` = `c5a1b16` (`docs(evaluacion): categoria 2026 de costa central`), sin stash, con un worktree y `sesion_abierta: true` en `ESTADO.md` (fuente: `git log`, `git rev-parse @{u}`, `git stash list`, `git worktree list` y `grep` por el puente; se mide en H1). El remoto `origin` es `https://github.com/tomgc/slep_categoria_desempeno.git` (fuente: log del encargo `20261210_categoria_2026_costa_central`, FASE 0, medido en esta estación; el clon del contenedor no trae ese remoto).
- Sin seguimiento en el árbol, fuera del expediente: `50_documentacion/andamios/20261210_errores_asistente_sesion34.md` y `50_documentacion/andamios/20261210_pendientes_sesion34.md`, los registros de la sesión redactora, que commitea el cierre de la sesión (fuente: `git status --porcelain --untracked-files=all` por el puente). `arbol.sh` los filtra por nombre; si aparece cualquier otra ruta, rige la condición 2.
- `40_salidas/intermedios/` tiene los seis parquet del pipeline (`categoria_rbd`, `categoria_sin_vigente`, `categoria_territorial`, `comunas_chile`, `establecimientos_chile` y `sleps_chile`), ignorados, de la corrida del encargo `20261210_categoria_2026_costa_central` (fuente: `ls` por el puente; se mide en H4). La prueba de alertas los lee antes del pipeline (calibración de T2 paso 2).
- La estación tiene R 4.6.2 con los 13 paquetes del pipeline en la biblioteca que ve `Rscript --no-init-file`, Node v26.13.0 y npx 11.20.0, y el encargo `20261210_categoria_2026_costa_central` instaló ahí Babel 8.1.5 en su carpeta temporal y midió M-DERIVA sobre el JSX de `<H0>` con `distintas 0` (fuente: su log, FASE 0 y FASE 1, leído completo por la sesión redactora; se mide en H5).
- El código del parche de §7 lo redactó y lo simuló la sesión redactora sobre un clon de `c5a1b16` con los parquet intermedios, siguiendo la secuencia de este encargo: `git apply` limpio; `senal 6`; `parse_ok`; retranspilación igual al bloque del template (1989 líneas, 0 distintas); prueba de alertas que falla antes del pipeline por el transporte y con un caso plantado por la regla; `run_all()` con código 0, 4 pasos OK y 0 avisos; `verificar_payload.R` contra `git show c5a1b16:docs/index.html` → `resto identico` y las cifras de alertas de §4; auditoría F1 a F4 en verde, spot-check con 8 celdas de presencia y 2 de ausencia, y prueba de alertas en verde; los dos commits con `fuera 0` y `arbol 0` (fuente: las corridas en el contenedor, sesión redactora). Que la estación (R 4.6.2) dé lo mismo es hipótesis: se mide en T1 y T2.
- El contenedor reproduce el payload publicado: con el código de `<H0>`, el resto del JSON regenerado en el contenedor es idéntico al de `git show c5a1b16:docs/index.html`, que generó la estación (fuente: `verificar_payload.R` en el contenedor, `resto identico`).
- Las alertas de Costa Central en 2026, por nivel (fuente: `calcular_alertas()` sobre `categoria_rbd.parquet` en el contenedor, y, para las alertas que ya tenía, la cuenta con un código distinto que la sesión 34 escribió antes para el mockup, con las mismas cifras): en básica, 60 establecimientos con fila en 2026, 52 categorizados, 8 en Insuficiente y 9 en alerta (Insuficiente sostenido 2, uno con 4 seguidas; sin categoría tras Insuficiente sostenido 1; recaída 3; primer descenso 3; descenso sostenido 0); en media, 13 con fila, 12 categorizados, 2 en Insuficiente y 2 en alerta (Insuficiente sostenido 1, con 4 seguidas; recaída 1). En total, 73 filas y 11 en alerta.
- La prueba de alertas mide además la ausencia de interrupciones en los datos de hoy: ningún establecimiento de Costa Central tiene una racha con interrupción (fuente: la columna `interrupcion` del recálculo en el contenedor, todo `FALSE`); los casos con interrupción solo se prueban con casos fijos.
- En la pestaña, un territorio cuyo año vigente es 2019 (comunas, regiones, el país y los demás SLEP) muestra el aviso y ninguna tarjeta (fuente: el motor regenerado en el contenedor, abierto con Chrome sin interfaz: aviso en la comuna de Viña del Mar, siete tarjetas con 1, 1, 2, 1, 3, 3 y 0 en básica de Costa Central, filtro de recaída con 3 de 9 filas y ningún error de consola).
- `run_all()` no corre `34_exportar_contrato_categoria.R` (fuente: `PASOS` de `00_run_all.R` en el clon); el contrato v1 no cambia aquí (§11).

## 2. Decisiones y trazabilidad

| Id | Decisión o instrucción | Fuente | Dónde se aplica |
|---|---|---|---|
| #20 mockup | Pestaña Alertas a la derecha de «Comparar territorios»; tarjetas que filtran la tabla; columnas Establecimiento, Alerta, Trayectoria, «Seguidas en Insuficiente» y «Total en Insuficiente»; negrita solo en las cifras de las tarjetas, el encabezado y el año vigente; filas con aire, columnas Alerta, Seguidas y Total centradas | titular, sesión 34 (mockup aprobado en Claude Design) | `33_app.jsx` y CSS del template (T1) |
| #20 alertas | Siete alertas: Insuficiente en 4, 3 y 2 o más evaluaciones seguidas (anidadas; la de 4 es la máxima gravedad), sin categoría tras Insuficiente sostenido, recaída, primer descenso y descenso sostenido sin llegar a Insuficiente | titular, sesión 34 | `10_utils/10_alertas.R`; decisión nueva |
| #20 vigente 2019 | Los territorios cuyo año vigente es 2019 muestran un aviso, sin alertas | titular, sesión 34 | `ANIO_ALERTAS_DESDE` y `AlertasSheet` (T1) |
| #20 ausencias | Toda ausencia (sin categoría por baja matrícula o por falta de información, año sin fila) interrumpe la racha sin cortarla; la racha se marca «con interrupción» y conserva su gravedad | titular, sesión 34 | `clasificar_serie_alerta()`; casos fijos de `tests/test_alertas.R` |
| Sin «·» | Separador «·» al mínimo; ninguno en la pestaña nueva | titular, sesión 34 | textos de `AlertasSheet` (T1) |
| D-S33-9 | Año vigente por territorio | titular, sesión 33 | las alertas usan el año vigente de la entidad (`anioVigenteDe`) |
| Pipeline | Claude Code corre `run_all()` dentro del encargo, con el OK del titular en el diálogo | titular, sesión 34 | T2, autorización 6 |
| Pipelines | Solo el titular corre pipelines, salvo la decisión de esta sesión | titular, sesión 34 | autorización 6 (solo `run_all()` de T2) y prohibición de correr `34_exportar_contrato_categoria.R` |
| Agencia | No se contacta a la Agencia: la base oficial se espera | titular, sesión 33 | no aplica: el encargo no usa la red salvo npm |
| ⚠️ v33 §12.3 | Comandos del titular con `Set-Location -LiteralPath` y `RENV_ACTIVATE_PROJECT=FALSE` | traspaso v33 | §12 y `--no-init-file` en todo `Rscript` |
| ⚠️ v33 §12.4 | Nada simulado en Linux se da por medido en Windows | traspaso v33 | §1 como hipótesis; H5, T1 y T2 miden en la estación |
| ✅ v33 §12.6 | Antes de mover a `_archivo/`, `git check-ignore` del destino | traspaso v33 | no aplica: el encargo no mueve nada a `_archivo/` |
| 🔒 v33 | Cifras del motor sin cambio | traspaso v33 | 🔒1 (todo el payload salvo el bloque nuevo) |
| 🔒 v33 | Segunda señal: alturas 7, 13, 19 y 25 px; colores sin cambio | traspaso v33 | 🔒2 |
| SETTINGS §1.2.6 | Sin atribución a la herramienta | SETTINGS 53 | §0.1 punto 9; 🔒3 |

**Decisiones del redactor (reversibles).**

1. Las reglas viven en R (`10_utils/10_alertas.R`) y viajan en un bloque `alertas` del JSON; el motor solo las muestra. Alternativa descartada: calcularlas en el motor (JavaScript), fuera de las pruebas de R y sin poder reusarlas en el análisis de #19.
2. El bloque trae una fila por establecimiento y nivel con fila en el año de corte (categoría o sin categoría), con o sin alerta, para que el motor arme el resumen con denominador explícito («8 de 52 establecimientos categorizados en 2026 (15,4%) están en Insuficiente, y 19 de 52 (36,5%) tuvieron al menos una categoría Insuficiente en su trayectoria»). Alternativa descartada: solo las filas en alerta (el resumen necesitaría otro cálculo).
3. Los años de corte son el vigente nacional y los años parciales, desde `ANIO_ALERTAS_DESDE` (2026), y los calcula una sola función, `alertas_de_cortes()`, que usan el generador y la prueba (sin cortes devuelve un bloque vacío y la pestaña muestra el aviso). Con la base nacional de 2026, las alertas se encienden en todo el país sin cambiar el código de las alertas; el paso 32, previo a este encargo, no tolera hoy una `COBERTURA_PARCIAL` vacía (fuente: revisor A en el contenedor) y queda como pendiente (§9.4 punto 7).
4. La pestaña reusa el componente de trayectoria del motor; dentro de la tabla, el año vigente se marca solo con negrita (sin el anillo ni el color del resto del sitio), como pidió el titular en el mockup.
5. «Primer descenso» con un solo año evaluado (sin categoría antes) dice «Insuficiente en su primera evaluación»; «descenso sostenido» con una baja de un peldaño dice «segunda baja seguida».
6. La prueba nueva va aparte de `run_all()`, como las otras dos, corre dentro de `local()` y el `README.md` la agrega a la lista de verificación antes de publicar.
7. Tres precisiones de las reglas que la decisión del titular no fija, declaradas en la decisión nueva y con caso fijo en la prueba: una ausencia posterior a la racha y anterior al corte no marca interrupción; el descenso sostenido salta las ausencias entre categorías evaluadas; el primer descenso incluye al establecimiento cuya única evaluación es Insuficiente («Insuficiente en su primera evaluación»).
8. El bloque `alertas` envuelve sus vectores con `I()`, como `cobertura_parcial`, para que un bloque de una sola fila siga siendo de arreglos en el JSON.

## 3. Anclas (md5 y blobs)

En `<H0>` (fuente: `md5sum` en el clon y por el puente, iguales; se miden en H4 con `anclas.sh`, en este orden). Un md5 distinto aplica la condición 4 de §0.2. La columna «después (T1)» es el md5 que deja el parche (fuente: `git apply` del parche de §7 sobre el clon de `c5a1b16` y `anclas.sh`, sesión redactora).

| Archivo | md5 en `<H0>` | md5 después (T1) |
|---|---|---|
| `10_utils/10_configuracion.R` | `e3c341e2a49b3da6bb1244dfdde9a24b` | `216a5f3981cb80ae7380f1bde038c940` |
| `10_utils/10_alertas.R` | `ausente` | `129dd058465723035704e50daa3827d2` |
| `30_procesamiento/33_generar_html.R` | `121e1251a629b48bdc331c708da40b51` | `c48d396360d5cd4410382affe72df5d3` |
| `30_procesamiento/33_app.jsx` | `b485008462c952f66247f417639e5d32` | `a86aa0eebb8a8b1af25538338f51d9c4` |
| `30_procesamiento/33_motor_template.html` | `d300c1a3a02c2fc08e5168a1a0cc1687` | `6ec66d5f5df5f3549941ed308d7227f6` |
| `tests/test_alertas.R` | `ausente` | `a7bb21bdb88994b93c0988a8c4b8e882` |
| `README.md` | `4e22abe743a57818ba7ee205277d4d78` | `166f9ed01d71a41f7812284f6b6131ac` |
| `50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md` | `ausente` | `18d5edd5142a83e3c5c3e696dfb54253` |
| `docs/index.html` | `d5991aca898c71a333d828997a1f2774` | sin cambio (lo reescribe T2) |

Después de T2, el md5 de `docs/index.html` cambia en cada corrida (lleva la fecha de generación); lo que se verifica es su payload (🔒1).

Retranspilación del JSX (M-DERIVA, `mderiva.sh`): sobre `<H0>`, `template b2e3a0a90ab788fa9d9ab159f04be706 1717 | retrans b2e3a0a90ab788fa9d9ab159f04be706 1717 | distintas 0` (fuente: el contenedor y el log del encargo `20261210_categoria_2026_costa_central`, FASE 1, medido en esta estación); después de T1, `template e71388c92276c00a39ee8d6b7057c976 1989 | retrans e71388c92276c00a39ee8d6b7057c976 1989 | distintas 0`; el JSX de `<H0>` contra el template de T1, `template e71388c92276c00a39ee8d6b7057c976 1989 | retrans b2e3a0a90ab788fa9d9ab159f04be706 1717 | distintas 278` (calibración; fuente de las dos últimas: el contenedor).

Blobs de los archivos del kit en su `HEAD` `30dd8bb`, que en la estación son también los de su árbol (fuente: `git hash-object` y `git status --porcelain` de esas rutas, vacío, por el puente; se miden en H3):

| Ruta en el kit | Blob |
|---|---|
| `encargos_autonomos/medir.R` | `59c159066a5089c8710d45c25c9e32cc61829b46` |
| `encargos_autonomos/sonda_entorno.R` | `076855cea5d65a8dab3434c60018ac0ed9d79654` |
| `encargos_autonomos/98_indexar_encargos.R` | `dc4ac165c37b72e80615df1b5916c15cb096a398` |
| `plantillas/10_locale.R` | `fef0ed3ca3006d3a46386e68a053693e5743d20e` |

## 4. Invariantes 🔒, cada uno con su comando

1. 🔒 **Payload del motor sin cambio fuera de las alertas.** Hasta T1, `<MEDIR>` con `--comando='git diff --no-renames --name-only <hash_inicial> HEAD -- docs'` → vacío. Desde T2, `<MEDIR>` con `--comando='bash <TMP>/payload.sh <TMP> docs/index.html <TMP>/ref.html'` → `resto identico / alertas 73 11 cortes 2026 desde 2026 / basica c4 1 seguidas 2 sin_categoria 1 recaida 3 primer_descenso 3 descenso_sostenido 0 / media c4 1 seguidas 1 sin_categoria 0 recaida 1 primer_descenso 0 descenso_sostenido 0` (el JSON nuevo, sin el bloque `alertas` y sin `meta.anio_alertas_desde`, es idéntico bloque por bloque al de `<H0>`; el bloque trae 73 filas, 11 en alerta, con el corte 2026; las dos líneas siguientes cuentan las alertas por nivel). Calibración (T2 paso 4): `bash <TMP>/payload.sh <TMP> docs/index.html <TMP>/viejo.html` → `resto distinto: meta territorial sin_vigente rbd / alertas 73 11 cortes 2026 desde 2026 / basica c4 1 seguidas 2 sin_categoria 1 recaida 3 primer_descenso 3 descenso_sostenido 0 / media c4 1 seguidas 1 sin_categoria 0 recaida 1 primer_descenso 0 descenso_sostenido 0` (contra el motor de `053656f`, anterior a 2026); y `bash <TMP>/payload.sh <TMP> <TMP>/ref.html <TMP>/ref.html` → `resto identico / alertas ausente` (fuente de las tres: el contenedor).
2. 🔒 **Segunda señal y paleta intactas.** `<MEDIR>` con `--comando='bash <TMP>/senal.sh'` → `senal 6`. Calibración (FASE 0 paso 11): `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`.
3. 🔒 **Sin atribución a la herramienta.** `<MEDIR>` con `--comando='bash <TMP>/atrib.sh c5a1b16 HEAD'` → `atribucion 0`. Calibración (FASE 0 paso 11): `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`.
4. 🔒 **Privacidad de lo que entra.** Antes de cada commit (§6.2: `docs(encargo)`, T1, T2 y los `fix(auditoria)`), `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0`. Calibración: `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`. En FASE R, con el staging vacío, 🔒4 se reporta con las mediciones hechas antes de cada commit (sus líneas del log), sin volver a correr `staged.sh`.
5. 🔒 **Nada fuera del alcance.** `<MEDIR>` con `--comando='bash <TMP>/alcance.sh <hash_inicial> HEAD <A>/50_0_alcance.txt'` → `fuera 0`. Calibración (FASE 0 paso 11): `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 16` (fuente: el clon; esas rutas son del encargo `20261210_categoria_2026_costa_central`).
6. 🔒 **Datos versionados intactos.** `<MEDIR>` con `--comando='git diff --no-renames --name-status <hash_inicial> HEAD -- 20_insumos 40_salidas'` → vacío. Calibración (FASE 0 paso 11): el mismo comando entre `ce65caa` y `c5a1b16` → `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx` (fuente: el clon).
7. 🔒 **Reglas de las alertas y su transporte.** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/alertas.sh <TMP>'` → `alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===` (los 24 casos fijos dan su resultado escrito a mano, y el bloque `alertas` del HTML publicado es igual a su recálculo desde `categoria_rbd.parquet`). Calibraciones (T2 paso 2, antes del pipeline): `bash <TMP>/alertas.sh <TMP>` → `alertas_rc 1 / Transporte: el JSON publicado no trae el bloque alertas.` (el HTML de `<H0>` no trae el bloque); y `bash <TMP>/alertas.sh <TMP> <TMP>/test_plantado.R` → `alertas_rc 1 / Regla: caso [dos seguidas], campo seg: esperado 3, obtenido 2.` (un esperado alterado en una copia de la prueba) (fuente de las tres: el contenedor).

Un 🔒 que no se pudo medir va en el punto 4 de `## Cierre` como `FALLA (no medido: <causa>)`, nunca como PASA.

## 5. Grafo de tareas y alcance

- **Grafo:** T1 (código, pruebas y decisión); T2 (regeneración, verificación y commit del motor) requiere T1. FASE R y FASE L quedan fuera del grafo y corren siempre. Una tarea cuya dependencia no quedó completada, o quedó congelada, queda **no ejecutada (depende de Tn)**; la rama de paquetes de §0.2 condición 6 deja a T2 **no ejecutada (rama de paquetes)**.
- **T1, FASE 1.** ALCANCE: `10_utils/10_configuracion.R`, `10_utils/10_alertas.R` (nuevo), `30_procesamiento/33_generar_html.R`, `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html`, `tests/test_alertas.R` (nuevo), `README.md` y `50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md` (nuevo). Subagentes: 0.
- **T2, FASE 2.** ALCANCE: `docs/index.html` (lo reescribe el pipeline). Lo que el pipeline y las pruebas escriben en `40_salidas/` y `tests/reportes/` está ignorado y no se commitea. Subagentes: 0.
- **FASE L** agrega `50_documentacion/encargos/50_indice_encargos.md` (lo crea o reescribe el indexador).

La unión de los ALCANCE, más el índice, es `<A>/50_0_alcance.txt` (§7), que usa 🔒5.

---

## 6. Formas comunes

### 6.1 Pre-registro

Desde FASE 0 paso 4, toda medición con valor esperado va por `<MEDIR>`, un `<MEDIR>` por tanda. Cada `esperado:` se copia de la sección del encargo que lo fija o se calcula con un comando, nunca de memoria. Un esperado que contiene un tabulador (las salidas de `--name-status` y `rev-list --left-right --count`) se pasa a `medir.R` con comillas ANSI-C de bash, convirtiendo cada tabulador del encargo en `\t`: por ejemplo, el esperado `0<TAB>0` de FASE 0 paso 6 se escribe `--esperado=$'0\t0'`. En este encargo el tabulador aparece como un tabulador real dentro de los acentos graves; un esperado con varias líneas se escribe con sus líneas unidas por ` / `, que es como `medir.R` escribe el `obtenido:`. Las mediciones sin pre-registro (FASE 0 pasos 1 a 3, FASE L paso 7; la primera medición de H3 lleva pre-registro a mano, §0.4) y los valores que solo se registran (`encargo_md5`, `hash_inicial`, `hash_final`, los hashes de T1 y T2, las horas de cada fase) van en líneas `dato:`. Cada sección `### FASE N` abre con `dato: inicio <salida de bash -c 'date -Iseconds'>` y cierra con `dato: fin <ídem>`, medida aparte.

### 6.2 Forma de todo commit

Un solo `git add --` con las rutas explícitas de la tarea, nunca carpetas; luego `<MEDIR>` con `--comando='git diff --cached --name-status --no-renames'` y el esperado de la tarea; luego `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0` (🔒4); en T1, además, la lectura de nombres de personas de POLITICA §3 B-P sobre lo que pasa a versionarse (el diff de los ocho archivos): el ejecutor lee `git diff --cached --no-renames -U0 -- <ruta>`, una llamada por cada uno de los ocho archivos (el diff completo no cabe en una salida de la herramienta), y declara en un `dato:` «sin nombres de personas» o, si los hay, solo `ruta:línea` de cada uno (nunca el nombre), y la tarea se congela (la sesión redactora no encontró ninguno; los nombres de establecimientos y de territorios no son nombres de personas); luego la edición del log con `comando:` y `esperado:` (§0.4), y por último, en otra llamada, `git commit -m "<mensaje>" -- <las rutas del git add>` (sin `-a`; con las rutas, nada más que la tarea entra al commit). Nunca `git add -A`, `git add .` ni `git add -f`. Mensajes, sin atribución:

- FASE 0: `docs(encargo): pestana alertas del motor (sesion 34)`.
- T1: `feat(motor): pestana alertas con sus reglas y pruebas (#20)`.
- T2: `deploy(motor): publica la pestana alertas (#20)` (la forma del historial para publicar el motor).
- FASE R: `fix(auditoria): R-NN <hallazgo>`.
- FASE L: `docs(log): pestana alertas del motor (sesion 34)` (sin `<MEDIR>`, FASE L paso 8).

### 6.3 Cierre de fase (cinco pasos fijos, en este orden)

1. **Verificación observable** de la tarea con `esperado:` y `obtenido:`.
2. **Regresión:** T1, `bash <TMP>/parse.sh` → `parse_ok` y M-DERIVA (T1 paso 5); T2, `bash <TMP>/pruebas.sh <TMP>` y `bash <TMP>/alertas.sh <TMP>` (§0.1 punto 6).
3. **Chequeo de alcance**, antes de los `git add` de la tarea: `<MEDIR>` con `--comando='bash <TMP>/arbol.sh | head -1'` → en T1 `arbol 8` y en T2 `arbol 1` (fuente: `git status` en el clon con la secuencia de este encargo; la lista completa de `bash <TMP>/arbol.sh` va como `dato:` y debe ser exactamente lo que la tarea toca, contado como `git status --porcelain --no-renames` lo imprime: un archivo nuevo como `??`); y `<MEDIR>` con `--comando='md5sum <EXP>/50_encargo.md'` → la forma exacta que imprimió FASE 0 paso 6.
4. **Commit** con la forma de §6.2; después del commit, 🔒2, 🔒3, 🔒5, 🔒6 y `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`; 🔒1 con su forma de la tarea.
5. **Sección del log** cerrada con los rótulos de §9.3 y `dato: fin`.

---

## 7. Piezas incrustadas (FASE 0 paso 5 las extrae)

Cada pieza va entre una línea `<!-- pieza:<nombre> -->` y una línea `<!-- fin:<nombre> -->`, dentro de una cerca de cinco acentos graves que el extractor quita. Se usan sin editarlas (razón: lo auditado es lo de este encargo, y una pieza extraída sale con fin de línea LF; excepción: ninguna). md5 de cada pieza extraída (fuente: `md5sum` sobre la extracción de esta versión del encargo con `extraer.sh`, en el contenedor de la sesión redactora):

| Pieza | Destino | md5 |
|---|---|---|
| `extraer.sh` | `<TMP>/extraer.sh` | `80ce4a2231080fd94e2535622c1ed727` |
| `arbol.sh` | `<TMP>/arbol.sh` | `be4bf03f8394c23197543360b6985ec0` |
| `atrib.sh` | `<TMP>/atrib.sh` | `b95575ba1b06327f9384b9ef02907061` |
| `staged.sh` | `<TMP>/staged.sh` | `bc26e5d8fb908f66b551aca95745fb33` |
| `alcance.sh` | `<TMP>/alcance.sh` | `a80dac2d274c387dc66020ccd45da3e5` |
| `privacidad.sh` | `<TMP>/privacidad.sh` | `c1c8e69a4fa624a3cde7c322ab683758` |
| `anclas.sh` | `<TMP>/anclas.sh` | `b49f6122359441b01ea07ed001e7d372` |
| `senal.sh` | `<TMP>/senal.sh` | `7dbb5e7600044b6748a4225db9d2fcf2` |
| `mderiva.sh` | `<TMP>/mderiva.sh` | `db687a4ee710475e7e7eeaa5af9f8aa1` |
| `babel.sh` | `<TMP>/babel.sh` | `d54c293e1a315d9f368fa251f4658c2c` |
| `entorno.sh` | `<TMP>/entorno.sh` | `4996a3b3faf2fd74cbf2a63834bd44d9` |
| `parse.sh` | `<TMP>/parse.sh` | `7cb6b95215e2bf1e5a2ce8aa36c4cc19` |
| `pipeline.sh` | `<TMP>/pipeline.sh` | `a6b2b25ca9582c37749b95ed8911eb0b` |
| `pruebas.sh` | `<TMP>/pruebas.sh` | `c6bf466186c6081813c9f2585b047eb5` |
| `alertas.sh` | `<TMP>/alertas.sh` | `af03d3b348a593fbcc0716b7c5085b60` |
| `payload.sh` | `<TMP>/payload.sh` | `789a90330dd2514dbf9aee542423c532` |
| `verificar_payload.R` | `<TMP>/verificar_payload.R` | `9d7478fb24073673933f00920c4f1d98` |
| `babel.config.json` | `<TMP>/babel.config.json` | `deba4b98f27f9c1db7b19787a7762bc1` |
| `motor.patch` | `<TMP>/motor.patch` | `67b75ca8bd94f471f7c46b97deed5906` |
| `50_0_alcance.txt` | `<A>/50_0_alcance.txt` | `be4332faa2f1f55990eb4c95dd22abc8` |
| `50_0_entorno_esperado.txt` | `<A>/50_0_entorno_esperado.txt` | `31723e27dbf5cc6d220a78f9b1ac62ba` |

`extraer.sh` es la única que no se extrae con `extraer.sh`: FASE 0 paso 5 la extrae con `sed`. **Desviación declarada del protocolo §2.13.5 punto 2:** las sondas van a `<TMP>` y no a `<A>`, porque son medios de un solo uso con su md5 fijado aquí; el encargo versionado las conserva. La sonda en R abre con la guarda de locale del proyecto (`10_utils/10_locale.R`), y se corre desde la raíz. Los auxiliares escriben en `<TMP>` sus listas intermedias. Los `grep -c` de los auxiliares salen con código `1` sin coincidencias: los `.sh` no usan `set -e` (salvo `extraer.sh`) y terminan con `exit 0`.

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
d="50_documentacion/encargos/202612/20261210_alertas_motor"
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
d="50_documentacion/encargos/202612/20261210_alertas_motor"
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

H4 y T1 paso 3: md5 de las 9 rutas de §3, en su orden.

<!-- pieza:anclas.sh -->
`````bash
#!/bin/bash
# Uso: bash anclas.sh. md5 de las rutas de la seccion 3, en ese orden; "ausente" si la ruta no existe.
for f in 10_utils/10_configuracion.R 10_utils/10_alertas.R 30_procesamiento/33_generar_html.R \
         30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html tests/test_alertas.R README.md \
         50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md docs/index.html; do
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

Regresión de T1 y FASE R: sintaxis de los cuatro `.R` que instala o cambia T1.

<!-- pieza:parse.sh -->
`````bash
#!/bin/bash
# Uso: bash parse.sh. Analiza la sintaxis de los cuatro .R que instala o cambia T1.
Rscript --no-init-file -e "for (f in c('10_utils/10_configuracion.R','10_utils/10_alertas.R','30_procesamiento/33_generar_html.R','tests/test_alertas.R')) invisible(parse(f)); cat('parse_ok\n')" 2>&1 | tr -d '\r'
exit 0
`````
<!-- fin:parse.sh -->

#### `pipeline.sh`

T2 paso 3: `run_all()` con su código, los pasos OK, los avisos, la línea de cobertura parcial y la de alertas.

<!-- pieza:pipeline.sh -->
`````bash
#!/bin/bash
# Uso: bash pipeline.sh <tmp>. Corre run_all() (pasos 30 a 33) desde la raiz con Rscript --no-init-file,
# guarda la salida en <tmp>/run_all.txt e imprime el codigo, los pasos OK, los avisos, la linea de cobertura parcial
# y la de alertas del resumen del paso 33, con los espacios seguidos reducidos a uno.
t="$1"
Rscript --no-init-file -e "source('00_run_all.R'); run_all()" > "$t/run_all.txt" 2>&1
echo "rc $?"
echo "ok_pasos $(grep -cE '\[run_all\] \[INFO\] Paso 3[0-3] OK' "$t/run_all.txt")"
echo "avisos $(grep -ciE 'warning|advertencia' "$t/run_all.txt")"
grep -m1 'Cobertura parcial: 2026' "$t/run_all.txt" | tr -d '\r' | sed 's/^ *//; s/  */ /g'
grep -m1 'Alertas: ' "$t/run_all.txt" | tr -d '\r' | sed 's/^ *//; s/  */ /g'
exit 0
`````
<!-- fin:pipeline.sh -->

#### `pruebas.sh`

PRUEBAS (T2 paso 5 y FASE R): auditoría de cifras y spot-check del publicado.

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

#### `alertas.sh`

🔒7 (T2 pasos 2 y 5, FASE R): prueba de las alertas, o una copia plantada, con su código y su veredicto.

<!-- pieza:alertas.sh -->
`````bash
#!/bin/bash
# Uso: bash alertas.sh <tmp> [<prueba>]. Corre tests/test_alertas.R (o la copia plantada <prueba>) desde la raiz,
# guarda su salida en <tmp>/alertas.txt e imprime su codigo y su veredicto: la linea "=== ALERTAS OK" o el
# mensaje de la primera discrepancia, desde "Regla:" o "Transporte:".
t="$1"
Rscript --no-init-file "${2:-tests/test_alertas.R}" > "$t/alertas.txt" 2>&1
echo "alertas_rc $?"
grep -m1 -E '=== ALERTAS OK|Regla: |Transporte: ' "$t/alertas.txt" | tr -d '\r' | sed -E 's/^.*(=== ALERTAS OK|Regla: |Transporte: )/\1/'
exit 0
`````
<!-- fin:alertas.sh -->

#### `payload.sh`

🔒1: envoltorio de `verificar_payload.R` (los avisos de la guarda de locale a un archivo).

<!-- pieza:payload.sh -->
`````bash
#!/bin/bash
# Uso: bash payload.sh <tmp> <html_nuevo> <html_referencia>. Corre verificar_payload.R desde la raiz;
# los avisos de la guarda de locale van a <tmp>/payload_err.txt.
Rscript --no-init-file "$1/verificar_payload.R" "$2" "$3" 2> "$1/payload_err.txt" | tr -d '\r'
exit 0
`````
<!-- fin:payload.sh -->

#### `verificar_payload.R`

🔒1: compara el payload del motor nuevo, sin el bloque de alertas, con el de referencia, y cuenta las alertas por nivel.

<!-- pieza:verificar_payload.R -->
`````r
source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("verificar_payload")
# verificar_payload.R (pieza del encargo 20261210_alertas_motor)
# Uso, desde la raiz del repositorio:
#   Rscript --no-init-file verificar_payload.R <html_nuevo> <html_referencia>
# Extrae el JSON embebido de los dos motores (atob(base64(gzip(json)))), quita del nuevo
# el bloque alertas y la clave meta$anio_alertas_desde, normaliza meta$fecha_generacion en
# los dos y compara bloque por bloque con identical(). Imprime cuatro lineas:
#   resto identico | resto distinto: <bloques>
#   alertas <filas> <en alerta> cortes <anios> desde <meta$anio_alertas_desde>
#   basica <alerta> <n> ... (cinco alertas en orden fijo; c4 = seguidas con seg >= 4)
#   media <alerta> <n> ...
a <- commandArgs(TRUE)
stopifnot(length(a) == 2)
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
n <- leer(a[1])
r <- leer(a[2])
al <- n$alertas
desde <- n$meta$anio_alertas_desde
n$alertas <- NULL
n$meta$anio_alertas_desde <- NULL
dif <- names(r)[!vapply(names(r), function(k) identical(n[[k]], r[[k]]), logical(1))]
if (!identical(sort(names(n)), sort(names(r)))) dif <- c(dif, "claves")
cat(if (length(dif) == 0) "resto identico" else paste("resto distinto:", paste(dif, collapse = " ")), "\n", sep = "")
if (is.null(al)) {
  cat("alertas ausente\n")
} else {
  tipo <- as.character(al$alerta)
  cat("alertas ", al$rows, " ", sum(!is.na(tipo)), " cortes ",
      paste(sort(unique(al$anio)), collapse = ","), " desde ",
      if (is.null(desde)) "ausente" else desde, "\n", sep = "")
  for (niv in c("basica", "media")) {
    s <- !is.na(tipo) & al$nivel == niv
    cuenta <- function(t) sum(s & tipo == t)
    cat(niv, " c4 ", sum(s & tipo == "seguidas" & al$seg >= 4),
        " seguidas ", cuenta("seguidas"), " sin_categoria ", cuenta("sin_categoria"),
        " recaida ", cuenta("recaida"), " primer_descenso ", cuenta("primer_descenso"),
        " descenso_sostenido ", cuenta("descenso_sostenido"), "\n", sep = "")
  }
}
`````
<!-- fin:verificar_payload.R -->

#### `babel.config.json`

Configuración de Babel (runtime clásico), la de la cabecera de `33_app.jsx`.

<!-- pieza:babel.config.json -->
`````json
{ "presets": [["@babel/preset-react", { "runtime": "classic" }]] }
`````
<!-- fin:babel.config.json -->

#### `motor.patch`

T1: los ocho archivos del código, de la prueba, del `README.md` y de la decisión nueva, en diff unificado contra `<H0>` (redactados y simulados por la sesión redactora; se aplican con `git apply`, sin editar).

<!-- pieza:motor.patch -->
`````diff
diff --git a/10_utils/10_alertas.R b/10_utils/10_alertas.R
new file mode 100644
index 0000000..3753d05
--- /dev/null
+++ b/10_utils/10_alertas.R
@@ -0,0 +1,161 @@
+# =============================================================================
+# 10_alertas.R - Clasificacion de alertas de la Categoria de Desempeno
+# -----------------------------------------------------------------------------
+# Fuente unica de las alertas de la pestana Alertas del motor (#20, sesion 34).
+# La lee 33_generar_html.R (bloque alertas del JSON) y la prueba
+# tests/test_alertas.R; un analisis que necesite las mismas reglas (por
+# ejemplo #19) debe cargar este archivo, no reescribirlas. alertas_de_cortes()
+# usa las constantes de 10_utils/10_configuracion.R, que se carga antes.
+# Insumos : un data frame con rbd, nivel, anio, categoria (categoria_rbd) y,
+#           para alertas_de_cortes(), el catalogo de SLEP x RBD (sleps_chile).
+# Salidas : ninguna en disco; devuelve un data frame por rbd x nivel.
+#
+# Reglas (decisiones del titular, sesion 34):
+#   - La serie de un establecimiento es la de sus anios evaluables hasta el
+#     anio de corte: 2016-2019 y 2026 en basica, 2017-2019 y 2026 en media (sin
+#     categorizacion entre 2020 y 2025). "Seguidas" se cuenta sobre esa serie.
+#   - Ausencia: sin categoria (s/i, por baja matricula o por falta de
+#     informacion) o anio sin fila. Dentro de una racha de Insuficiente toda
+#     ausencia interrumpe sin cortar: la racha se marca con interrupcion y
+#     conserva su gravedad.
+#   - Una ausencia posterior a la racha y anterior al corte (por ejemplo,
+#     Insuficiente hasta 2018, 2019 sin fila y s/i en 2026) no marca
+#     interrupcion: no queda dentro de la racha.
+#   - El descenso sostenido compara las categorias evaluadas en orden; las
+#     ausencias entre ellas se saltan.
+#   - Primer descenso incluye al establecimiento cuya unica evaluacion es
+#     Insuficiente (sin categoria anterior; peldanos NA).
+#   - Con varios anios parciales, la serie de un corte parcial usa solo los
+#     anios nacionales anteriores (limite declarado; hoy hay un solo parcial).
+#   - Una alerta por establecimiento y nivel, excluyentes:
+#       seguidas            Insuficiente en el corte, 2 o mas seguidas
+#       recaida             Insuficiente en el corte, 1 seguida, otra antes
+#       primer_descenso     Insuficiente en el corte por primera vez
+#       sin_categoria       s/i en el corte tras 2 o mas Insuficiente seguidas
+#       descenso_sostenido  categoria distinta de Insuficiente en el corte,
+#                           con dos bajas seguidas o una de dos peldanos
+# =============================================================================
+
+ALERTAS_RANGO <- c("INSUFICIENTE" = 1L, "MEDIO-BAJO" = 2L, "MEDIO" = 3L, "ALTO" = 4L)
+
+# Clasifica la serie de un establecimiento en un nivel. `cats` es el vector
+# de categorias de los anios evaluables en orden ascendente, con el corte al
+# final: una de las cuatro categorias, "s/i" o NA (anio sin fila).
+clasificar_serie_alerta <- function(cats) {
+  n <- length(cats)
+  rango <- unname(ALERTAS_RANGO[cats])          # NA en ausencias
+  evaluada <- !is.na(rango)
+  ev <- sum(evaluada)
+  tot <- sum(rango == 1L, na.rm = TRUE)
+  out <- list(alerta = NA_character_, seg = 0L, tot = as.integer(tot),
+              ev = as.integer(ev), interrupcion = FALSE, peldanos = NA_integer_)
+
+  # Racha de Insuficiente hacia atras desde la posicion `desde`.
+  racha <- function(desde) {
+    seg <- 0L; hueco <- FALSE; inter <- FALSE
+    for (i in seq(desde, 1L)) {
+      if (is.na(rango[i])) { if (seg > 0L) hueco <- TRUE; next }
+      if (rango[i] != 1L) break
+      if (hueco) inter <- TRUE
+      hueco <- FALSE
+      seg <- seg + 1L
+    }
+    list(seg = seg, inter = inter)
+  }
+  # Categoria evaluada anterior a la posicion `pos` (NA si no hay).
+  anterior <- function(pos) {
+    if (pos <= 1L) return(NA_integer_)
+    previas <- rango[seq_len(pos - 1L)]
+    previas <- previas[!is.na(previas)]
+    if (length(previas) == 0L) NA_integer_ else previas[length(previas)]
+  }
+
+  corte <- cats[n]
+  if (is.na(corte)) return(out)                  # sin fila en el corte: fuera
+  if (identical(corte, "s/i")) {
+    if (n < 2L) return(out)
+    r <- racha(n - 1L)
+    out$seg <- r$seg
+    out$interrupcion <- r$inter
+    if (r$seg >= 2L) out$alerta <- "sin_categoria"
+    return(out)
+  }
+  if (rango[n] == 1L) {
+    r <- racha(n)
+    out$seg <- r$seg
+    out$interrupcion <- r$inter
+    if (r$seg >= 2L) {
+      out$alerta <- "seguidas"
+    } else {
+      out$peldanos <- anterior(n) - 1L
+      out$alerta <- if (tot >= 2L) "recaida" else "primer_descenso"
+    }
+    return(out)
+  }
+  ev_r <- rango[evaluada]
+  k <- length(ev_r)
+  if (k >= 2L) {
+    caida <- ev_r[k - 1L] - ev_r[k]
+    dos_seguidas <- k >= 3L && ev_r[k - 2L] > ev_r[k - 1L] && caida > 0L
+    if (caida >= 2L || dos_seguidas) {
+      out$alerta <- "descenso_sostenido"
+      out$peldanos <- as.integer(caida)
+    }
+  }
+  out
+}
+
+# Alertas de todos los establecimientos con fila en el anio de corte.
+# df_rbd: rbd, nivel, anio, categoria. anios_nivel: lista con los anios
+# evaluables por nivel (sin el corte). rbds: si no es NULL, limita el universo.
+calcular_alertas <- function(df_rbd, corte, anios_nivel, rbds = NULL) {
+  base <- df_rbd |>
+    dplyr::mutate(rbd = as.character(rbd), anio = as.integer(anio))
+  if (!is.null(rbds)) base <- dplyr::filter(base, rbd %in% as.character(rbds))
+  en_corte <- base |>
+    dplyr::filter(anio == corte) |>
+    dplyr::distinct(rbd, nivel)
+  if (nrow(en_corte) == 0L) {
+    return(tibble::tibble(rbd = character(), nivel = character(), anio = integer(),
+                          alerta = character(), seg = integer(), tot = integer(),
+                          ev = integer(), interrupcion = logical(), peldanos = integer()))
+  }
+  grupos <- split(base[, c("anio", "categoria")], paste(base$rbd, base$nivel, sep = "|"))
+  res <- lapply(seq_len(nrow(en_corte)), function(j) {
+    nivel <- en_corte$nivel[j]
+    anios <- c(sort(as.integer(anios_nivel[[nivel]])), as.integer(corte))
+    filas <- grupos[[paste(en_corte$rbd[j], nivel, sep = "|")]]
+    clasificar_serie_alerta(filas$categoria[match(anios, filas$anio)])
+  })
+  campo <- function(k, tipo) vapply(res, function(r) r[[k]], tipo)
+  tibble::tibble(rbd = en_corte$rbd, nivel = en_corte$nivel, anio = as.integer(corte),
+                 alerta = campo("alerta", character(1)), seg = campo("seg", integer(1)),
+                 tot = campo("tot", integer(1)), ev = campo("ev", integer(1)),
+                 interrupcion = campo("interrupcion", logical(1)),
+                 peldanos = campo("peldanos", integer(1))) |>
+    dplyr::arrange(nivel, rbd)
+}
+
+# Alertas de todos los anios de corte: el vigente nacional y los parciales,
+# desde ANIO_ALERTAS_DESDE. En un anio parcial el universo son los RBD de los
+# SLEP declarados; la serie de cada nivel son los anios nacionales anteriores
+# al corte. Sin cortes devuelve un data frame vacio con las mismas columnas.
+alertas_de_cortes <- function(df_rbd, df_slep) {
+  anios_parciales <- as.integer(names(COBERTURA_PARCIAL))
+  cortes <- sort(unique(c(ANIO_VIGENTE_NACIONAL, anios_parciales)))
+  cortes <- cortes[cortes >= ANIO_ALERTAS_DESDE]
+  partes <- lapply(cortes, function(corte) {
+    anios_nivel <- lapply(c(basica = "basica", media = "media"), function(niv) {
+      a <- unique(as.integer(df_rbd$anio[df_rbd$nivel == niv]))
+      sort(a[!a %in% anios_parciales & a < corte])
+    })
+    rbds <- if (corte %in% anios_parciales) {
+      as.character(df_slep$rbd[as.character(df_slep$cod_slep) %in%
+                                 COBERTURA_PARCIAL[[as.character(corte)]]])
+    } else NULL
+    calcular_alertas(df_rbd, corte, anios_nivel, rbds)
+  })
+  vacio <- calcular_alertas(df_rbd[0, ], 0L, list())
+  dplyr::bind_rows(c(list(vacio), partes)) |>
+    dplyr::arrange(rbd, nivel, anio)
+}
diff --git a/10_utils/10_configuracion.R b/10_utils/10_configuracion.R
index 1b9e2d1..f52c589 100644
--- a/10_utils/10_configuracion.R
+++ b/10_utils/10_configuracion.R
@@ -9,7 +9,8 @@
 # Insumos : 10_utils/10_locale.R (copia identica de la plantilla del kit).
 # Salidas : ninguna; deja el proceso y su entorno en locale UTF-8, o aborta.
 # Declara ademas la vigencia de la Categoria por territorio (D-S33-9), que
-# leen 31, 32 y 33 y la auditoria de cifras.
+# leen 31, 32 y 33 y la auditoria de cifras, y el primer anio de las alertas
+# del motor (#20), que leen 10_utils/10_alertas.R, 33 y tests/test_alertas.R.
 # =============================================================================
 
 # Guarda de locale UTF-8: va ANTES que todo. Un proceso en locale C escribe
@@ -34,3 +35,8 @@ ANIO_VIGENTE_NACIONAL <- 2019L
 COBERTURA_PARCIAL <- list(
   "2026" = c("503")  # SLEP Costa Central (recoleccion por ficha, sesion 33)
 )
+
+# Alertas del motor (#20, sesion 34): se calculan solo para los anios de corte
+# desde este anio (el vigente nacional y los parciales). Un territorio cuyo anio
+# vigente es anterior muestra un aviso, sin alertas (decision del titular).
+ANIO_ALERTAS_DESDE <- 2026L
diff --git a/30_procesamiento/33_app.jsx b/30_procesamiento/33_app.jsx
index d341ab9..9993f47 100644
--- a/30_procesamiento/33_app.jsx
+++ b/30_procesamiento/33_app.jsx
@@ -217,6 +217,27 @@ const CatData = (function () {
       });
   }
 
+  // ---- Índice de alertas (#20): rbd|nivel|anio -> fila calculada en R ----
+  // La clasificación vive en 10_utils/10_alertas.R; el motor solo la muestra.
+  // Solo trae años de corte desde anio_alertas_desde (los territorios con un
+  // año vigente anterior muestran un aviso, sin alertas).
+  const ANIO_ALERTAS_DESDE = M.anio_alertas_desde;
+  const AL = DATA.alertas || { rows: 0 };
+  const ALERTAS_IX = new Map();
+  for (let i = 0; i < AL.rows; i++) {
+    ALERTAS_IX.set(AL.rbd[i] + "|" + AL.nivel[i] + "|" + AL.anio[i], {
+      alerta: AL.alerta[i],
+      seg: AL.seg[i],
+      tot: AL.tot[i],
+      ev: AL.ev[i],
+      interrupcion: AL.interrupcion[i],
+      peldanos: AL.peldanos[i],
+    });
+  }
+  function getAlerta(rbd, nivel, anio) {
+    return ALERTAS_IX.get(rbd + "|" + nivel + "|" + anio) || null;
+  }
+
   // ---- Índice de matrícula: rbd -> anio -> {ense2: {cod->matricula}, total} ----
   // Grano cod_ense2 (tipo de enseñanza), distinto al de categoría (nivel).
   // ENSE2_A_NIVEL mapea los tipos con categoría (2->básica, 5/7->media); el
@@ -398,6 +419,8 @@ const CatData = (function () {
   return {
     YEARS,
     YEARS_BASE,
+    ANIO_ALERTAS_DESDE,
+    getAlerta,
     ANIO_VIGENTE,
     COBERTURA,
     aniosParcialesDe,
@@ -1785,6 +1808,313 @@ function ComparativaSheet({ nivel, depActiva, onDepChange }) {
   );
 }
 
+// ============================================================
+// Alertas (#20, sesión 34): establecimientos en las situaciones más críticas
+// ============================================================
+// Las tarjetas filtran la tabla; un segundo clic, o «Quitar filtro», vuelve a
+// mostrar todas. Las reglas de cada alerta están en 10_utils/10_alertas.R.
+const ALERTA_TIPOS = {
+  seguidas: { etiqueta: "Insuficiente sostenido", clase: "is-seguidas", orden: 1 },
+  sin_categoria: { etiqueta: "Sin categoría tras Insuficiente sostenido", clase: "is-sincat", orden: 2 },
+  recaida: { etiqueta: "Recaída en Insuficiente", clase: "is-recaida", orden: 3 },
+  primer_descenso: { etiqueta: "Primer descenso a Insuficiente", clase: "is-primer", orden: 4 },
+  descenso_sostenido: { etiqueta: "Descenso sostenido", clase: "is-descenso", orden: 5 },
+};
+function alertaFiltros(anio) {
+  return [
+    {
+      id: "c4",
+      titulo: "Insuficiente en 4 o más evaluaciones seguidas",
+      desc: "Máxima gravedad: Insuficiente en " + anio + " después de tres o más evaluaciones seguidas en Insuficiente",
+      ok: (f) => f.al.alerta === "seguidas" && f.al.seg >= 4,
+      grave: true,
+    },
+    {
+      id: "c3",
+      titulo: "Insuficiente en 3 o más evaluaciones seguidas",
+      desc: "Incluye la anterior",
+      ok: (f) => f.al.alerta === "seguidas" && f.al.seg >= 3,
+    },
+    {
+      id: "c2",
+      titulo: "Insuficiente en 2 o más evaluaciones seguidas",
+      desc: "Incluye las anteriores",
+      ok: (f) => f.al.alerta === "seguidas" && f.al.seg >= 2,
+    },
+    {
+      id: "sc",
+      titulo: "Sin categoría en " + anio + " tras Insuficiente sostenido",
+      desc: "Sin categoría (por ejemplo, por baja matrícula) después de 2 o más evaluaciones seguidas en Insuficiente",
+      ok: (f) => f.al.alerta === "sin_categoria",
+    },
+    {
+      id: "rec",
+      titulo: "Recaída en Insuficiente",
+      desc: "Insuficiente en " + anio + " tras haber salido de esa categoría",
+      ok: (f) => f.al.alerta === "recaida",
+    },
+    {
+      id: "pri",
+      titulo: "Primer descenso a Insuficiente",
+      desc: "Insuficiente en " + anio + " por primera vez en la serie",
+      ok: (f) => f.al.alerta === "primer_descenso",
+    },
+    {
+      id: "des",
+      titulo: "Descenso sostenido sin llegar a Insuficiente",
+      desc: "Dos bajas seguidas, o una de dos peldaños, hasta " + anio,
+      ok: (f) => f.al.alerta === "descenso_sostenido",
+    },
+  ];
+}
+const PELDANOS_TXT = { 1: "un peldaño", 2: "dos peldaños", 3: "tres peldaños" };
+function alertaDetalle(al, anio) {
+  const inter = al.interrupcion ? " con interrupción" : "";
+  if (al.alerta === "seguidas")
+    return al.seg + " evaluaciones seguidas" + inter + (al.seg >= 4 ? ", máxima gravedad" : "");
+  if (al.alerta === "sin_categoria")
+    return al.seg + " evaluaciones seguidas en Insuficiente" + inter + ", sin categoría en " + anio;
+  if (al.alerta === "recaida")
+    return al.peldanos >= 2 ? "baja " + PELDANOS_TXT[al.peldanos] + " en " + anio : "vuelve a Insuficiente";
+  if (al.alerta === "primer_descenso")
+    return al.peldanos == null
+      ? "Insuficiente en su primera evaluación"
+      : "baja " + PELDANOS_TXT[al.peldanos] + " en " + anio;
+  if (al.alerta === "descenso_sostenido")
+    return al.peldanos >= 2
+      ? "baja " + PELDANOS_TXT[al.peldanos] + " en " + anio
+      : "segunda baja seguida en " + anio;
+  return "";
+}
+// Nombre de comuna en tipo oración: "VIÑA DEL MAR" -> "Viña del Mar".
+const PARTICULAS = new Set(["de", "del", "la", "las", "los", "el", "y"]);
+function fmtNombrePropio(txt) {
+  if (!txt) return "";
+  return txt
+    .toLowerCase()
+    .split(" ")
+    .map((w, i) => (i > 0 && PARTICULAS.has(w) ? w : w.charAt(0).toUpperCase() + w.slice(1)))
+    .join(" ");
+}
+function AlertasSheet({ entity, nivel, establecimientos, anio }) {
+  const [filtro, setFiltro] = React.useState(null);
+  React.useEffect(() => {
+    setFiltro(null);
+  }, [entity, nivel]);
+  const nomTerr = (entity.kind === "slep" ? "SLEP " : "") + entity.nom;
+  const sujeto = entity.kind === "establecimiento" ? "este establecimiento" : "este territorio";
+  const nivelLbl = CatData.NIVELES[nivel] || nivel;
+  const desde = CatData.ANIO_ALERTAS_DESDE;
+  if (desde == null || anio < desde) {
+    const parciales = CatData.COBERTURA.filter((c) => c.anio >= (desde || 0));
+    return (
+      <div className="alertas">
+        <h2 className="terr-narrativa-name">{"Alertas en " + nomTerr}</h2>
+        <p className="alertas-aviso" role="note">
+          {"Las alertas se calculan sobre la Categoría de Desempeño " +
+            desde +
+            ". En " +
+            sujeto +
+            " el año vigente es " +
+            anio +
+            ", así que todavía no hay alertas." +
+            (parciales.length > 0
+              ? " Por ahora la categoría " +
+                desde +
+                " está incorporada solo para " +
+                fmtSleps(parciales[0].nombres) +
+                " y sus establecimientos."
+              : "") +
+            " Las alertas de " +
+            sujeto +
+            " aparecerán cuando se incorpore su base."}
+        </p>
+      </div>
+    );
+  }
+  const filas0 = establecimientos
+    .map((ee) => ({ ee, al: CatData.getAlerta(ee.rbd, nivel, anio) }))
+    .filter((f) => f.al && f.al.alerta);
+  filas0.sort(
+    (a, b) =>
+      ALERTA_TIPOS[a.al.alerta].orden - ALERTA_TIPOS[b.al.alerta].orden ||
+      b.al.seg - a.al.seg ||
+      a.ee.nom.localeCompare(b.ee.nom, "es"),
+  );
+  // Denominadores del resumen: establecimientos con categoría en el año de corte.
+  const categorizados = establecimientos.filter((ee) => CatData.CATEGORIAS.includes(ee.vigente));
+  const nCat = categorizados.length;
+  const nInsuf = categorizados.filter((ee) => ee.vigente === "INSUFICIENTE").length;
+  const nAlguna = categorizados.filter((ee) => {
+    const al = CatData.getAlerta(ee.rbd, nivel, anio);
+    return al && al.tot >= 1;
+  }).length;
+  const filtros = alertaFiltros(anio);
+  const activo = filtros.find((x) => x.id === filtro) || null;
+  const filas = activo ? filas0.filter(activo.ok) : filas0;
+  return (
+    <div className="alertas">
+      <h2 className="terr-narrativa-name">{"Alertas en " + nomTerr}</h2>
+      <p className="alertas-intro">
+        {"Establecimientos en las situaciones más críticas según su trayectoria de Categoría de Desempeño en " +
+          nivelLbl +
+          ", al año vigente " +
+          anio +
+          ". Elige una tarjeta para filtrar la tabla."}
+      </p>
+      <div className="alertas-cards" role="group" aria-label="Filtrar la tabla por alerta">
+        {filtros.map((x) => {
+          const n = filas0.filter(x.ok).length;
+          const on = x.id === filtro;
+          return (
+            <button
+              key={x.id}
+              className={"alertas-card" + (x.grave ? " is-grave" : "") + (on ? " is-active" : "")}
+              aria-pressed={on}
+              onClick={() => setFiltro(on ? null : x.id)}
+            >
+              <span className="alertas-card-n">{fmtInt(n)}</span>
+              <span className="alertas-card-tit">{x.titulo}</span>
+              <span className="alertas-card-desc">{x.desc}</span>
+            </button>
+          );
+        })}
+      </div>
+      <div className="alertas-barra">
+        <p className="alertas-resumen">
+          {nCat === 0
+            ? (entity.kind === "establecimiento"
+                ? "Este establecimiento no tiene categoría en "
+                : "Ningún establecimiento de este territorio tiene categoría en ") +
+              anio +
+              " en " +
+              nivelLbl +
+              "."
+            : fmtInt(nInsuf) +
+              " de " +
+              fmtInt(nCat) +
+              " establecimientos categorizados en " +
+              anio +
+              " (" +
+              fmtPct1(nInsuf / nCat) +
+              ") están en Insuficiente, y " +
+              fmtInt(nAlguna) +
+              " de " +
+              fmtInt(nCat) +
+              " (" +
+              fmtPct1(nAlguna / nCat) +
+              ") tuvieron al menos una categoría Insuficiente en su trayectoria."}
+        </p>
+        <div className="alertas-estado">
+          <span role="status">
+            {filas0.length === 0
+              ? ""
+              : activo
+                ? "Mostrando " + fmtInt(filas.length) + " de " + fmtInt(filas0.length) + " en alerta"
+                : "Mostrando " +
+                  (filas0.length === 1 ? "el único establecimiento" : "los " + fmtInt(filas0.length) + " establecimientos") +
+                  " en alerta"}
+          </span>
+          {activo && (
+            <button className="cmp-clear-btn" onClick={() => setFiltro(null)}>
+              Quitar filtro
+            </button>
+          )}
+        </div>
+      </div>
+      {filas.length === 0 ? (
+        <p className="alertas-vacia">
+          {entity.kind === "establecimiento"
+            ? "Este establecimiento no está en " + (activo ? "esta alerta" : "alerta en " + anio) + " en este nivel."
+            : activo
+              ? "Ningún establecimiento de este territorio y nivel está en esta alerta."
+              : "Ningún establecimiento de este territorio y nivel está en alerta en " + anio + "."}
+        </p>
+      ) : (
+        <div className="alertas-tabla-wrap">
+          <table className="alertas-tabla">
+            <caption className="alertas-sr">
+              {"Establecimientos en alerta en " + nomTerr + ", " + nivelLbl + ", año vigente " + anio}
+            </caption>
+            <thead>
+              <tr>
+                <th scope="col" className="is-ee">
+                  Establecimiento
+                </th>
+                <th scope="col">Alerta</th>
+                <th scope="col" className="is-traj">
+                  {"Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity))}
+                </th>
+                <th scope="col" className="is-num">
+                  Seguidas en Insuficiente
+                </th>
+                <th scope="col" className="is-num">
+                  Total en Insuficiente
+                </th>
+              </tr>
+            </thead>
+            <tbody>
+              {filas.map((f) => (
+                <tr key={f.ee.rbd}>
+                  <th scope="row" className="is-ee">
+                    <span className="alertas-nom">{f.ee.nom}</span>
+                    <span className="alertas-sub">
+                      {(f.ee.nom_com ? fmtNombrePropio(f.ee.nom_com) + ", " : "") + "RBD " + f.ee.rbd}
+                    </span>
+                  </th>
+                  <td>
+                    <span className={"alertas-tag " + ALERTA_TIPOS[f.al.alerta].clase}>
+                      {ALERTA_TIPOS[f.al.alerta].etiqueta}
+                    </span>
+                    <span className="alertas-sub">{alertaDetalle(f.al, anio)}</span>
+                  </td>
+                  <td className="is-traj">
+                    <Trayectoria serie={f.ee.serie} anioVigente={f.ee.anio_vigente} />
+                    <span className="alertas-sr">
+                      {f.ee.serie
+                        .slice()
+                        .sort((a, b) => a.anio - b.anio)
+                        .map(
+                          (p) =>
+                            p.anio +
+                            ": " +
+                            (CatData.CATEGORIAS.includes(p.categoria) ? CatData.CAT_LABELS[p.categoria] : "sin categoría"),
+                        )
+                        .join("; ")}
+                    </span>
+                  </td>
+                  <td className="is-num">{f.al.seg + " de " + f.al.ev}</td>
+                  <td className="is-num">{f.al.tot + " de " + f.al.ev}</td>
+                </tr>
+              ))}
+            </tbody>
+          </table>
+        </div>
+      )}
+      <div className="alertas-notas">
+        <p>
+          {"Altura y color de la marca: "}
+          <span style={{ color: "var(--cat-insuf-cab)" }}>Insuficiente</span>
+          {", "}
+          <span style={{ color: "var(--cat-mbajo-cab)" }}>Medio-Bajo</span>
+          {", "}
+          <span style={{ color: "var(--cat-medio-cab)" }}>Medio</span>
+          {" y "}
+          <span style={{ color: "var(--cat-alto-cab)" }}>Alto</span>
+          {". Una marca gris es un año sin categoría."}
+        </p>
+        <p>
+          {"Seguidas: evaluaciones consecutivas en Insuficiente que terminan en la última evaluación con categoría (" +
+            anio +
+            ", salvo en la alerta «sin categoría tras Insuficiente sostenido»). Un año sin categoría dentro de la racha (por baja matrícula, por falta de información o sin registro) la marca «con interrupción» y conserva su gravedad. Total: evaluaciones en Insuficiente de la serie. Entre 2020 y 2025 no hubo categorización, así que 2019 y " +
+            anio +
+            " son evaluaciones seguidas."}
+        </p>
+      </div>
+    </div>
+  );
+}
+
 // ============================================================
 // Notas metodológicas (panel colapsable al pie)
 // ============================================================
@@ -1940,6 +2270,25 @@ function NotasMetodologicas() {
                 vigente.
               </p>
             </div>
+            <div className="note">
+              <h4>Alertas</h4>
+              <p>
+                La pestaña <b>Alertas</b> reúne a los establecimientos en las situaciones más
+                críticas según su trayectoria: Insuficiente en <b>2 o más evaluaciones seguidas</b>{" "}
+                (con tarjetas para 3 y para 4 o más), sin categoría en el año vigente tras 2 o más
+                evaluaciones seguidas en Insuficiente, recaída en Insuficiente, primer descenso a Insuficiente y descenso
+                sostenido sin llegar a Insuficiente. Cada establecimiento entra en una sola alerta
+                por nivel.
+              </p>
+              <p>
+                Las evaluaciones se cuentan sobre la serie del establecimiento. Como entre 2020 y
+                2025 no hubo categorización, <b>2019 y 2026 son evaluaciones seguidas</b>. Un año sin
+                categoría dentro de una racha de Insuficiente no la corta: la marca{" "}
+                <b>con interrupción</b> y conserva su gravedad. Las alertas se calculan desde la
+                Categoría de Desempeño {CatData.ANIO_ALERTAS_DESDE}; en los territorios con un año
+                vigente anterior se muestra un aviso.
+              </p>
+            </div>
             <div className="note">
               <h4>Cobertura temporal</h4>
               <p>
@@ -2003,7 +2352,7 @@ function App() {
   const [modal, setModal] = React.useState(false);
   const [comunasOff, setComunasOff] = React.useState(() => new Set());
   const [depesOff, setDepesOff] = React.useState(() => new Set());
-  const [hoja, setHoja] = React.useState("territorio"); // territorio | comparar
+  const [hoja, setHoja] = React.useState("territorio"); // territorio | comparar | alertas
   const [cmpDep, setCmpDep] = React.useState(null); // null = todas las dependencias
 
   const anioVig = CatData.anioVigenteDe(entity); // año vigente de la entidad (D-S33-9)
@@ -2095,11 +2444,15 @@ function App() {
                 value: "comparar",
                 label: "Comparar territorios",
               },
+              {
+                value: "alertas",
+                label: "Alertas",
+              },
             ]}
             onChange={setHoja}
           />
         </div>
-        {hoja === "territorio" && (
+        {hoja !== "comparar" && (
           <div className="control-group">
             <span className="control-label">Territorio</span>
             {/* a7-C5: nombre en su propio span (se corta con puntos suspensivos); el completo va en title */}
@@ -2113,7 +2466,16 @@ function App() {
           <Segmented value={nivel} options={nivelOpts} onChange={setNivel} />
         </div>
       </section>
-      {hoja === "territorio" ? (
+      {hoja === "alertas" ? (
+        <main className="app-main">
+          <AlertasSheet
+            entity={entity}
+            nivel={nivel}
+            establecimientos={establecimientos}
+            anio={anioVig}
+          />
+        </main>
+      ) : hoja === "territorio" ? (
         <main className="app-main">
           <div className="terr-narrativa">
             <h2 className="terr-narrativa-name">{entity.nom}</h2>
diff --git a/30_procesamiento/33_generar_html.R b/30_procesamiento/33_generar_html.R
index 8f1e57d..1d36693 100644
--- a/30_procesamiento/33_generar_html.R
+++ b/30_procesamiento/33_generar_html.R
@@ -20,8 +20,8 @@
 #
 # Flujo:
 #   1. Lee los 6 parquets.
-#   2. Construye el JSON: meta + catálogos + tres bloques columnares
-#      (territorial, sin_vigente, rbd).
+#   2. Construye el JSON: meta + catálogos + bloques columnares
+#      (territorial, sin_vigente, rbd, matricula y alertas).
 #   3. Comprime gzip + base64; el template descomprime en cliente con pako.
 #   4. Reemplaza placeholders __D3_INLINE__, __PAKO_INLINE__, __JSON_DATA__,
 #      __REACT_INLINE__, __REACTDOM_INLINE__ (React/ReactDOM internalizados en
@@ -52,6 +52,7 @@
 
 library(here)
 source(here::here("10_utils", "10_configuracion.R"))  # guarda de locale UTF-8 (POLITICA 5.2bis)
+source(here::here("10_utils", "10_alertas.R"))        # reglas de las alertas (#20)
 
 
 # ============================================================================
@@ -204,7 +205,8 @@ meta <- list(
   depe_labels = DEPE_LABELS,
   ense2_labels = ENSE2_LABELS,
   ense2_a_nivel = ENSE2_A_NIVEL,
-  cobertura_parcial = cobertura_lst
+  cobertura_parcial = cobertura_lst,
+  anio_alertas_desde = ANIO_ALERTAS_DESDE  # primer anio de corte de las alertas (#20)
 )
 
 # --- Catálogo de comunas ---
@@ -315,6 +317,27 @@ rbd_lst <- list(
   motivo      = df_rbd_ord$motivo_sin_categoria  # solo poblado en filas s/i (NA -> null)
 )
 
+# --- Alertas por establecimiento (#20, sesión 34) ---
+# Una fila por rbd x nivel con fila en el año de corte (categoría o s/i); alerta
+# NA si no está en ninguna. Los cortes, el universo y las reglas están en
+# 10_utils/10_alertas.R (alertas_de_cortes()).
+df_alertas <- alertas_de_cortes(df_rbd, df_slep)
+cortes <- sort(unique(df_alertas$anio))
+
+# I(): con una sola fila, auto_unbox convertiria cada vector en escalar.
+alertas_lst <- list(
+  rows         = nrow(df_alertas),
+  rbd          = I(df_alertas$rbd),
+  nivel        = I(df_alertas$nivel),
+  anio         = I(as.integer(df_alertas$anio)),
+  alerta       = I(df_alertas$alerta),          # NA -> null: sin alerta
+  seg          = I(as.integer(df_alertas$seg)),
+  tot          = I(as.integer(df_alertas$tot)),
+  ev           = I(as.integer(df_alertas$ev)),
+  interrupcion = I(df_alertas$interrupcion),
+  peldanos     = I(as.integer(df_alertas$peldanos))
+)
+
 # --- Matrícula por establecimiento × año × tipo de enseñanza ---
 # Grano distinto al de categoría (cod_ense2, no nivel). El cliente cruza este
 # bloque con rbd_lst: cod_ense2 2 -> categoría básica; 5,7 -> categoría media
@@ -375,6 +398,21 @@ chk_total_ee <- df_mat_ord |>
   dplyr::filter(n_tot > 1)
 stopifnot("matricula_total_ee no es constante dentro de rbd×anio" = nrow(chk_total_ee) == 0)
 
+# Control del bloque alertas (#20): dominio de la alerta, cortes declarados,
+# una fila por rbd x nivel x anio y conteos coherentes (seg y tot <= ev, salvo
+# seg en sin_categoria, que cuenta la racha previa al corte, tambien <= ev).
+stopifnot(
+  "alertas: alerta fuera del dominio" =
+    all(is.na(df_alertas$alerta) | df_alertas$alerta %in%
+          c("seguidas", "sin_categoria", "recaida", "primer_descenso", "descenso_sostenido")),
+  "alertas: anio antes de ANIO_ALERTAS_DESDE" = all(df_alertas$anio >= ANIO_ALERTAS_DESDE),
+  "alertas: filas duplicadas" =
+    !anyDuplicated(df_alertas[, c("rbd", "nivel", "anio")]),
+  "alertas: seg o tot mayores que ev" =
+    all(df_alertas$seg <= df_alertas$ev & df_alertas$tot <= df_alertas$ev),
+  "alertas: filas no calzan con el bloque" = alertas_lst$rows == nrow(df_alertas)
+)
+
 
 # ============================================================================
 # Bloque 5 — Serializar y comprimir
@@ -389,7 +427,8 @@ json_root <- list(
   territorial      = territorial_lst,
   sin_vigente      = sin_vigente_lst,
   rbd              = rbd_lst,
-  matricula        = matricula_lst
+  matricula        = matricula_lst,
+  alertas          = alertas_lst
 )
 
 json_str <- jsonlite::toJSON(
@@ -529,6 +568,9 @@ for (cp in cobertura_lst) {
                   paste(cp$nombre_slep, collapse = ", ")))
 }
 message(sprintf("  A\u00f1o matr\u00edcula: %d", meta$anio_matricula_vigente))
+message(sprintf("  Alertas:       %d filas, %d en alerta (cortes: %s)",
+                alertas_lst$rows, sum(!is.na(df_alertas$alerta)),
+                if (length(cortes) == 0) "ninguno" else paste(cortes, collapse = ", ")))
 message(sprintf("  Peso HTML:     %.0f KB", tamano_kb))
 message("")
 message(sprintf("33_generar_html.R: OK. Producto en %s, copia en docs/index.html",
diff --git a/30_procesamiento/33_motor_template.html b/30_procesamiento/33_motor_template.html
index 15ff062..0c49e27 100644
--- a/30_procesamiento/33_motor_template.html
+++ b/30_procesamiento/33_motor_template.html
@@ -923,6 +923,72 @@ code {
   background: var(--cream-200); border: 1px dashed var(--border-2); /* a3-P2 (G2) */
 }
 
+/* #20 (sesión 34): pestaña Alertas. Tarjetas que filtran la tabla; la tarjeta
+   de máxima gravedad va en rojo. Negrita solo en las cifras de las tarjetas,
+   el encabezado de la tabla y el año vigente de la trayectoria. */
+.alertas { margin: 22px 0 0; display: flex; flex-direction: column; gap: 20px; }
+.alertas .terr-narrativa-name { margin: 0; }
+.alertas-intro { margin: -8px 0 0; font-size: var(--fs-body); line-height: 1.55; color: var(--fg-1); max-width: 820px; }
+.alertas-aviso {
+  margin: 0; font-size: var(--fs-body); line-height: 1.55; color: var(--fg-1);
+  padding: 12px 16px; background: var(--cream-50);
+  border: 1px solid var(--border-1); border-left: 4px solid var(--coral);
+  border-radius: var(--radius-3);
+}
+.alertas-cards { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 14px; }
+@media (max-width: 980px) { .alertas-cards { grid-template-columns: repeat(2, minmax(0, 1fr)); } }
+@media (max-width: 560px) { .alertas-cards { grid-template-columns: 1fr; } }
+.alertas-card {
+  font: inherit; text-align: left; cursor: pointer;
+  display: flex; flex-direction: column; gap: 6px; padding: 16px;
+  background: var(--paper); color: var(--ink);
+  border: 1px solid var(--border-1); border-radius: var(--radius-3);
+}
+.alertas-card:hover { border-color: var(--line-strong); }
+.alertas-card.is-grave { background: var(--cat-insuf-cab); border-color: var(--cat-insuf-cab); color: #FFFFFF; }
+.alertas-card.is-active { box-shadow: 0 0 0 3px var(--ocean); border-color: var(--ocean); }
+.alertas-card-n { font-size: 36px; font-weight: var(--fw-bold); line-height: 1; font-variant-numeric: tabular-nums; }
+.alertas-card-tit { font-size: var(--fs-caption); line-height: 1.3; font-weight: var(--fw-regular); }
+.alertas-card-desc { font-size: var(--fs-overline); line-height: 1.4; color: var(--fg-3); }
+.alertas-card.is-grave .alertas-card-desc { color: var(--cream); }
+.alertas-barra { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 12px; }
+.alertas-resumen { margin: 0; font-size: var(--fs-caption); line-height: 1.5; color: var(--fg-1); max-width: 760px; }
+.alertas-estado { display: flex; align-items: center; gap: 10px; font-size: var(--fs-caption); color: var(--fg-2); }
+.alertas-vacia { margin: 0; font-size: var(--fs-body); color: var(--fg-3); }
+.alertas-tabla-wrap {
+  overflow-x: auto; background: var(--paper);
+  border: 1px solid var(--border-1); border-radius: var(--radius-3);
+}
+.alertas-tabla { border-collapse: collapse; width: 100%; min-width: 860px; font-family: var(--font-body); }
+.alertas-tabla th, .alertas-tabla td {
+  padding: 16px 14px; border-bottom: 1px solid var(--border-1);
+  text-align: center; vertical-align: middle;
+  font-size: var(--fs-caption); font-weight: var(--fw-regular); color: var(--ink);
+}
+.alertas-tabla tbody tr:last-child th, .alertas-tabla tbody tr:last-child td { border-bottom: none; }
+.alertas-tabla thead th {
+  background: var(--cream-200); font-weight: var(--fw-medium); color: var(--fg-1);
+}
+.alertas-tabla .is-ee { text-align: left; width: 28%; }
+.alertas-tabla .is-traj { text-align: left; width: 26%; }
+.alertas-tabla .is-num { width: 10%; }
+.alertas-nom { display: block; }
+.alertas-sub { display: block; margin-top: 8px; font-size: var(--fs-caption); color: var(--fg-3); }
+.alertas-tag { display: inline-block; padding: 3px 9px; border-radius: var(--radius-full); font-size: var(--fs-overline); white-space: nowrap; }
+.alertas-tag.is-seguidas { background: #F7D4D9; color: #7A0A1B; }
+.alertas-tag.is-sincat { background: var(--paper); color: #7A0A1B; box-shadow: inset 0 0 0 1px var(--cat-insuf); }
+.alertas-tag.is-recaida { background: #FBE3D6; color: #7A2E10; }
+.alertas-tag.is-primer { background: #F4E9CC; color: #2E2230; }
+.alertas-tag.is-descenso { background: #D4E4F1; color: #00314F; }
+/* La trayectoria de la tabla marca el año vigente solo con negrita (sin anillo ni color). */
+.alertas-tabla .traj { margin-top: 0; padding-top: 0; border-top: none; justify-content: flex-start; gap: 10px; }
+.alertas-tabla .traj-year-lbl { font-size: 13px; font-weight: var(--fw-regular); }
+.alertas-tabla .traj-year-lbl.is-vigente { color: var(--ink); font-weight: var(--fw-bold); }
+.alertas-tabla .traj-mark.is-vigente { box-shadow: none; }
+.alertas-notas { display: flex; flex-direction: column; gap: 6px; font-size: var(--fs-overline); line-height: 1.5; color: var(--fg-3); }
+.alertas-notas p { margin: 0; }
+.alertas-sr { position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px; overflow: hidden; clip: rect(0 0 0 0); white-space: nowrap; border: 0; }
+
 </style>
 </head>
 <body>
@@ -1128,6 +1194,29 @@ const CatData = function () {
     });
   }
 
+  // ---- Índice de alertas (#20): rbd|nivel|anio -> fila calculada en R ----
+  // La clasificación vive en 10_utils/10_alertas.R; el motor solo la muestra.
+  // Solo trae años de corte desde anio_alertas_desde (los territorios con un
+  // año vigente anterior muestran un aviso, sin alertas).
+  const ANIO_ALERTAS_DESDE = M.anio_alertas_desde;
+  const AL = DATA.alertas || {
+    rows: 0
+  };
+  const ALERTAS_IX = new Map();
+  for (let i = 0; i < AL.rows; i++) {
+    ALERTAS_IX.set(AL.rbd[i] + "|" + AL.nivel[i] + "|" + AL.anio[i], {
+      alerta: AL.alerta[i],
+      seg: AL.seg[i],
+      tot: AL.tot[i],
+      ev: AL.ev[i],
+      interrupcion: AL.interrupcion[i],
+      peldanos: AL.peldanos[i]
+    });
+  }
+  function getAlerta(rbd, nivel, anio) {
+    return ALERTAS_IX.get(rbd + "|" + nivel + "|" + anio) || null;
+  }
+
   // ---- Índice de matrícula: rbd -> anio -> {ense2: {cod->matricula}, total} ----
   // Grano cod_ense2 (tipo de enseñanza), distinto al de categoría (nivel).
   // ENSE2_A_NIVEL mapea los tipos con categoría (2->básica, 5/7->media); el
@@ -1308,6 +1397,8 @@ const CatData = function () {
   return {
     YEARS,
     YEARS_BASE,
+    ANIO_ALERTAS_DESDE,
+    getAlerta,
     ANIO_VIGENTE,
     COBERTURA,
     aniosParcialesDe,
@@ -2398,6 +2489,241 @@ function ComparativaSheet({
   }));
 }
 
+// ============================================================
+// Alertas (#20, sesión 34): establecimientos en las situaciones más críticas
+// ============================================================
+// Las tarjetas filtran la tabla; un segundo clic, o «Quitar filtro», vuelve a
+// mostrar todas. Las reglas de cada alerta están en 10_utils/10_alertas.R.
+const ALERTA_TIPOS = {
+  seguidas: {
+    etiqueta: "Insuficiente sostenido",
+    clase: "is-seguidas",
+    orden: 1
+  },
+  sin_categoria: {
+    etiqueta: "Sin categoría tras Insuficiente sostenido",
+    clase: "is-sincat",
+    orden: 2
+  },
+  recaida: {
+    etiqueta: "Recaída en Insuficiente",
+    clase: "is-recaida",
+    orden: 3
+  },
+  primer_descenso: {
+    etiqueta: "Primer descenso a Insuficiente",
+    clase: "is-primer",
+    orden: 4
+  },
+  descenso_sostenido: {
+    etiqueta: "Descenso sostenido",
+    clase: "is-descenso",
+    orden: 5
+  }
+};
+function alertaFiltros(anio) {
+  return [{
+    id: "c4",
+    titulo: "Insuficiente en 4 o más evaluaciones seguidas",
+    desc: "Máxima gravedad: Insuficiente en " + anio + " después de tres o más evaluaciones seguidas en Insuficiente",
+    ok: f => f.al.alerta === "seguidas" && f.al.seg >= 4,
+    grave: true
+  }, {
+    id: "c3",
+    titulo: "Insuficiente en 3 o más evaluaciones seguidas",
+    desc: "Incluye la anterior",
+    ok: f => f.al.alerta === "seguidas" && f.al.seg >= 3
+  }, {
+    id: "c2",
+    titulo: "Insuficiente en 2 o más evaluaciones seguidas",
+    desc: "Incluye las anteriores",
+    ok: f => f.al.alerta === "seguidas" && f.al.seg >= 2
+  }, {
+    id: "sc",
+    titulo: "Sin categoría en " + anio + " tras Insuficiente sostenido",
+    desc: "Sin categoría (por ejemplo, por baja matrícula) después de 2 o más evaluaciones seguidas en Insuficiente",
+    ok: f => f.al.alerta === "sin_categoria"
+  }, {
+    id: "rec",
+    titulo: "Recaída en Insuficiente",
+    desc: "Insuficiente en " + anio + " tras haber salido de esa categoría",
+    ok: f => f.al.alerta === "recaida"
+  }, {
+    id: "pri",
+    titulo: "Primer descenso a Insuficiente",
+    desc: "Insuficiente en " + anio + " por primera vez en la serie",
+    ok: f => f.al.alerta === "primer_descenso"
+  }, {
+    id: "des",
+    titulo: "Descenso sostenido sin llegar a Insuficiente",
+    desc: "Dos bajas seguidas, o una de dos peldaños, hasta " + anio,
+    ok: f => f.al.alerta === "descenso_sostenido"
+  }];
+}
+const PELDANOS_TXT = {
+  1: "un peldaño",
+  2: "dos peldaños",
+  3: "tres peldaños"
+};
+function alertaDetalle(al, anio) {
+  const inter = al.interrupcion ? " con interrupción" : "";
+  if (al.alerta === "seguidas") return al.seg + " evaluaciones seguidas" + inter + (al.seg >= 4 ? ", máxima gravedad" : "");
+  if (al.alerta === "sin_categoria") return al.seg + " evaluaciones seguidas en Insuficiente" + inter + ", sin categoría en " + anio;
+  if (al.alerta === "recaida") return al.peldanos >= 2 ? "baja " + PELDANOS_TXT[al.peldanos] + " en " + anio : "vuelve a Insuficiente";
+  if (al.alerta === "primer_descenso") return al.peldanos == null ? "Insuficiente en su primera evaluación" : "baja " + PELDANOS_TXT[al.peldanos] + " en " + anio;
+  if (al.alerta === "descenso_sostenido") return al.peldanos >= 2 ? "baja " + PELDANOS_TXT[al.peldanos] + " en " + anio : "segunda baja seguida en " + anio;
+  return "";
+}
+// Nombre de comuna en tipo oración: "VIÑA DEL MAR" -> "Viña del Mar".
+const PARTICULAS = new Set(["de", "del", "la", "las", "los", "el", "y"]);
+function fmtNombrePropio(txt) {
+  if (!txt) return "";
+  return txt.toLowerCase().split(" ").map((w, i) => i > 0 && PARTICULAS.has(w) ? w : w.charAt(0).toUpperCase() + w.slice(1)).join(" ");
+}
+function AlertasSheet({
+  entity,
+  nivel,
+  establecimientos,
+  anio
+}) {
+  const [filtro, setFiltro] = React.useState(null);
+  React.useEffect(() => {
+    setFiltro(null);
+  }, [entity, nivel]);
+  const nomTerr = (entity.kind === "slep" ? "SLEP " : "") + entity.nom;
+  const sujeto = entity.kind === "establecimiento" ? "este establecimiento" : "este territorio";
+  const nivelLbl = CatData.NIVELES[nivel] || nivel;
+  const desde = CatData.ANIO_ALERTAS_DESDE;
+  if (desde == null || anio < desde) {
+    const parciales = CatData.COBERTURA.filter(c => c.anio >= (desde || 0));
+    return /*#__PURE__*/React.createElement("div", {
+      className: "alertas"
+    }, /*#__PURE__*/React.createElement("h2", {
+      className: "terr-narrativa-name"
+    }, "Alertas en " + nomTerr), /*#__PURE__*/React.createElement("p", {
+      className: "alertas-aviso",
+      role: "note"
+    }, "Las alertas se calculan sobre la Categoría de Desempeño " + desde + ". En " + sujeto + " el año vigente es " + anio + ", así que todavía no hay alertas." + (parciales.length > 0 ? " Por ahora la categoría " + desde + " está incorporada solo para " + fmtSleps(parciales[0].nombres) + " y sus establecimientos." : "") + " Las alertas de " + sujeto + " aparecerán cuando se incorpore su base."));
+  }
+  const filas0 = establecimientos.map(ee => ({
+    ee,
+    al: CatData.getAlerta(ee.rbd, nivel, anio)
+  })).filter(f => f.al && f.al.alerta);
+  filas0.sort((a, b) => ALERTA_TIPOS[a.al.alerta].orden - ALERTA_TIPOS[b.al.alerta].orden || b.al.seg - a.al.seg || a.ee.nom.localeCompare(b.ee.nom, "es"));
+  // Denominadores del resumen: establecimientos con categoría en el año de corte.
+  const categorizados = establecimientos.filter(ee => CatData.CATEGORIAS.includes(ee.vigente));
+  const nCat = categorizados.length;
+  const nInsuf = categorizados.filter(ee => ee.vigente === "INSUFICIENTE").length;
+  const nAlguna = categorizados.filter(ee => {
+    const al = CatData.getAlerta(ee.rbd, nivel, anio);
+    return al && al.tot >= 1;
+  }).length;
+  const filtros = alertaFiltros(anio);
+  const activo = filtros.find(x => x.id === filtro) || null;
+  const filas = activo ? filas0.filter(activo.ok) : filas0;
+  return /*#__PURE__*/React.createElement("div", {
+    className: "alertas"
+  }, /*#__PURE__*/React.createElement("h2", {
+    className: "terr-narrativa-name"
+  }, "Alertas en " + nomTerr), /*#__PURE__*/React.createElement("p", {
+    className: "alertas-intro"
+  }, "Establecimientos en las situaciones más críticas según su trayectoria de Categoría de Desempeño en " + nivelLbl + ", al año vigente " + anio + ". Elige una tarjeta para filtrar la tabla."), /*#__PURE__*/React.createElement("div", {
+    className: "alertas-cards",
+    role: "group",
+    "aria-label": "Filtrar la tabla por alerta"
+  }, filtros.map(x => {
+    const n = filas0.filter(x.ok).length;
+    const on = x.id === filtro;
+    return /*#__PURE__*/React.createElement("button", {
+      key: x.id,
+      className: "alertas-card" + (x.grave ? " is-grave" : "") + (on ? " is-active" : ""),
+      "aria-pressed": on,
+      onClick: () => setFiltro(on ? null : x.id)
+    }, /*#__PURE__*/React.createElement("span", {
+      className: "alertas-card-n"
+    }, fmtInt(n)), /*#__PURE__*/React.createElement("span", {
+      className: "alertas-card-tit"
+    }, x.titulo), /*#__PURE__*/React.createElement("span", {
+      className: "alertas-card-desc"
+    }, x.desc));
+  })), /*#__PURE__*/React.createElement("div", {
+    className: "alertas-barra"
+  }, /*#__PURE__*/React.createElement("p", {
+    className: "alertas-resumen"
+  }, nCat === 0 ? (entity.kind === "establecimiento" ? "Este establecimiento no tiene categoría en " : "Ningún establecimiento de este territorio tiene categoría en ") + anio + " en " + nivelLbl + "." : fmtInt(nInsuf) + " de " + fmtInt(nCat) + " establecimientos categorizados en " + anio + " (" + fmtPct1(nInsuf / nCat) + ") están en Insuficiente, y " + fmtInt(nAlguna) + " de " + fmtInt(nCat) + " (" + fmtPct1(nAlguna / nCat) + ") tuvieron al menos una categoría Insuficiente en su trayectoria."), /*#__PURE__*/React.createElement("div", {
+    className: "alertas-estado"
+  }, /*#__PURE__*/React.createElement("span", {
+    role: "status"
+  }, filas0.length === 0 ? "" : activo ? "Mostrando " + fmtInt(filas.length) + " de " + fmtInt(filas0.length) + " en alerta" : "Mostrando " + (filas0.length === 1 ? "el único establecimiento" : "los " + fmtInt(filas0.length) + " establecimientos") + " en alerta"), activo && /*#__PURE__*/React.createElement("button", {
+    className: "cmp-clear-btn",
+    onClick: () => setFiltro(null)
+  }, "Quitar filtro"))), filas.length === 0 ? /*#__PURE__*/React.createElement("p", {
+    className: "alertas-vacia"
+  }, entity.kind === "establecimiento" ? "Este establecimiento no está en " + (activo ? "esta alerta" : "alerta en " + anio) + " en este nivel." : activo ? "Ningún establecimiento de este territorio y nivel está en esta alerta." : "Ningún establecimiento de este territorio y nivel está en alerta en " + anio + ".") : /*#__PURE__*/React.createElement("div", {
+    className: "alertas-tabla-wrap"
+  }, /*#__PURE__*/React.createElement("table", {
+    className: "alertas-tabla"
+  }, /*#__PURE__*/React.createElement("caption", {
+    className: "alertas-sr"
+  }, "Establecimientos en alerta en " + nomTerr + ", " + nivelLbl + ", año vigente " + anio), /*#__PURE__*/React.createElement("thead", null, /*#__PURE__*/React.createElement("tr", null, /*#__PURE__*/React.createElement("th", {
+    scope: "col",
+    className: "is-ee"
+  }, "Establecimiento"), /*#__PURE__*/React.createElement("th", {
+    scope: "col"
+  }, "Alerta"), /*#__PURE__*/React.createElement("th", {
+    scope: "col",
+    className: "is-traj"
+  }, "Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity))), /*#__PURE__*/React.createElement("th", {
+    scope: "col",
+    className: "is-num"
+  }, "Seguidas en Insuficiente"), /*#__PURE__*/React.createElement("th", {
+    scope: "col",
+    className: "is-num"
+  }, "Total en Insuficiente"))), /*#__PURE__*/React.createElement("tbody", null, filas.map(f => /*#__PURE__*/React.createElement("tr", {
+    key: f.ee.rbd
+  }, /*#__PURE__*/React.createElement("th", {
+    scope: "row",
+    className: "is-ee"
+  }, /*#__PURE__*/React.createElement("span", {
+    className: "alertas-nom"
+  }, f.ee.nom), /*#__PURE__*/React.createElement("span", {
+    className: "alertas-sub"
+  }, (f.ee.nom_com ? fmtNombrePropio(f.ee.nom_com) + ", " : "") + "RBD " + f.ee.rbd)), /*#__PURE__*/React.createElement("td", null, /*#__PURE__*/React.createElement("span", {
+    className: "alertas-tag " + ALERTA_TIPOS[f.al.alerta].clase
+  }, ALERTA_TIPOS[f.al.alerta].etiqueta), /*#__PURE__*/React.createElement("span", {
+    className: "alertas-sub"
+  }, alertaDetalle(f.al, anio))), /*#__PURE__*/React.createElement("td", {
+    className: "is-traj"
+  }, /*#__PURE__*/React.createElement(Trayectoria, {
+    serie: f.ee.serie,
+    anioVigente: f.ee.anio_vigente
+  }), /*#__PURE__*/React.createElement("span", {
+    className: "alertas-sr"
+  }, f.ee.serie.slice().sort((a, b) => a.anio - b.anio).map(p => p.anio + ": " + (CatData.CATEGORIAS.includes(p.categoria) ? CatData.CAT_LABELS[p.categoria] : "sin categoría")).join("; "))), /*#__PURE__*/React.createElement("td", {
+    className: "is-num"
+  }, f.al.seg + " de " + f.al.ev), /*#__PURE__*/React.createElement("td", {
+    className: "is-num"
+  }, f.al.tot + " de " + f.al.ev)))))), /*#__PURE__*/React.createElement("div", {
+    className: "alertas-notas"
+  }, /*#__PURE__*/React.createElement("p", null, "Altura y color de la marca: ", /*#__PURE__*/React.createElement("span", {
+    style: {
+      color: "var(--cat-insuf-cab)"
+    }
+  }, "Insuficiente"), ", ", /*#__PURE__*/React.createElement("span", {
+    style: {
+      color: "var(--cat-mbajo-cab)"
+    }
+  }, "Medio-Bajo"), ", ", /*#__PURE__*/React.createElement("span", {
+    style: {
+      color: "var(--cat-medio-cab)"
+    }
+  }, "Medio"), " y ", /*#__PURE__*/React.createElement("span", {
+    style: {
+      color: "var(--cat-alto-cab)"
+    }
+  }, "Alto"), ". Una marca gris es un año sin categoría."), /*#__PURE__*/React.createElement("p", null, "Seguidas: evaluaciones consecutivas en Insuficiente que terminan en la última evaluación con categoría (" + anio + ", salvo en la alerta «sin categoría tras Insuficiente sostenido»). Un año sin categoría dentro de la racha (por baja matrícula, por falta de información o sin registro) la marca «con interrupción» y conserva su gravedad. Total: evaluaciones en Insuficiente de la serie. Entre 2020 y 2025 no hubo categorización, así que 2019 y " + anio + " son evaluaciones seguidas.")));
+}
+
 // ============================================================
 // Notas metodológicas (panel colapsable al pie)
 // ============================================================
@@ -2462,6 +2788,8 @@ function NotasMetodologicas() {
     className: "note"
   }, /*#__PURE__*/React.createElement("h4", null, "Categoría vigente"), /*#__PURE__*/React.createElement("p", null, "La categoría que se muestra para cada establecimiento es la del", /*#__PURE__*/React.createElement("b", null, " año vigente del territorio consultado"), " (", textoVigencia, "). La trayectoria histórica a la derecha de cada fila muestra la categoría año a año."), /*#__PURE__*/React.createElement("p", null, "Los establecimientos ", /*#__PURE__*/React.createElement("b", null, "sin categoría en el año vigente"), " (por ejemplo, los que no rindieron las evaluaciones requeridas ese año) se reportan aparte y", " ", /*#__PURE__*/React.createElement("b", null, "no entran en el denominador"), " de la distribución. Por eso cada territorio informa, junto a su total categorizado, el número de establecimientos sin categoría vigente.")), /*#__PURE__*/React.createElement("div", {
     className: "note"
+  }, /*#__PURE__*/React.createElement("h4", null, "Alertas"), /*#__PURE__*/React.createElement("p", null, "La pestaña ", /*#__PURE__*/React.createElement("b", null, "Alertas"), " reúne a los establecimientos en las situaciones más críticas según su trayectoria: Insuficiente en ", /*#__PURE__*/React.createElement("b", null, "2 o más evaluaciones seguidas"), " ", "(con tarjetas para 3 y para 4 o más), sin categoría en el año vigente tras 2 o más evaluaciones seguidas en Insuficiente, recaída en Insuficiente, primer descenso a Insuficiente y descenso sostenido sin llegar a Insuficiente. Cada establecimiento entra en una sola alerta por nivel."), /*#__PURE__*/React.createElement("p", null, "Las evaluaciones se cuentan sobre la serie del establecimiento. Como entre 2020 y 2025 no hubo categorización, ", /*#__PURE__*/React.createElement("b", null, "2019 y 2026 son evaluaciones seguidas"), ". Un año sin categoría dentro de una racha de Insuficiente no la corta: la marca", " ", /*#__PURE__*/React.createElement("b", null, "con interrupción"), " y conserva su gravedad. Las alertas se calculan desde la Categoría de Desempeño ", CatData.ANIO_ALERTAS_DESDE, "; en los territorios con un año vigente anterior se muestra un aviso.")), /*#__PURE__*/React.createElement("div", {
+    className: "note"
   }, /*#__PURE__*/React.createElement("h4", null, "Cobertura temporal"), /*#__PURE__*/React.createElement("p", null, "La serie cubre ", /*#__PURE__*/React.createElement("b", null, fmtRangoAnios(CatData.YEARS)), ". La Categoría de Desempeño en enseñanza básica está disponible desde 2016 y en enseñanza media desde 2017. La enseñanza básica y la media ", /*#__PURE__*/React.createElement("b", null, "nunca se combinan"), " en una misma cifra: el selector de nivel gobierna toda la vista."), parciales.map(c => /*#__PURE__*/React.createElement("p", {
     key: c.anio
   }, "El año ", /*#__PURE__*/React.createElement("b", null, c.anio), " tiene ", /*#__PURE__*/React.createElement("b", null, "cobertura parcial"), ": en esta versión incluye solo ", fmtSleps(c.nombres), ", con la categoría recopilada desde la ficha de cada establecimiento en el portal de la Agencia. El resto del país se incorporará cuando se disponga de la base nacional.")), /*#__PURE__*/React.createElement("p", null, "El ", /*#__PURE__*/React.createElement("b", null, "Simce 2019"), " se aplicó sin condiciones óptimas (estallido social) y se mantuvo la última categoría sin consecuencias. En ", /*#__PURE__*/React.createElement("b", null, "2020"), " se repitió la categoría de 2019 (misma base de cálculo) y ", /*#__PURE__*/React.createElement("b", null, "entre 2021 y 2025 no hubo una nueva categorización"), "; el ", /*#__PURE__*/React.createElement("b", null, "Simce 2022"), ", aunque se aplicó, no se usó para ordenar. La ", /*#__PURE__*/React.createElement("b", null, "Categoría de Desempeño 2026"), " se calculó con resultados hasta 2025."))), /*#__PURE__*/React.createElement("div", {
@@ -2491,7 +2819,7 @@ function App() {
   const [modal, setModal] = React.useState(false);
   const [comunasOff, setComunasOff] = React.useState(() => new Set());
   const [depesOff, setDepesOff] = React.useState(() => new Set());
-  const [hoja, setHoja] = React.useState("territorio"); // territorio | comparar
+  const [hoja, setHoja] = React.useState("territorio"); // territorio | comparar | alertas
   const [cmpDep, setCmpDep] = React.useState(null); // null = todas las dependencias
 
   const anioVig = CatData.anioVigenteDe(entity); // año vigente de la entidad (D-S33-9)
@@ -2572,9 +2900,12 @@ function App() {
     }, {
       value: "comparar",
       label: "Comparar territorios"
+    }, {
+      value: "alertas",
+      label: "Alertas"
     }],
     onChange: setHoja
-  })), hoja === "territorio" && /*#__PURE__*/React.createElement("div", {
+  })), hoja !== "comparar" && /*#__PURE__*/React.createElement("div", {
     className: "control-group"
   }, /*#__PURE__*/React.createElement("span", {
     className: "control-label"
@@ -2592,7 +2923,14 @@ function App() {
     value: nivel,
     options: nivelOpts,
     onChange: setNivel
-  }))), hoja === "territorio" ? /*#__PURE__*/React.createElement("main", {
+  }))), hoja === "alertas" ? /*#__PURE__*/React.createElement("main", {
+    className: "app-main"
+  }, /*#__PURE__*/React.createElement(AlertasSheet, {
+    entity: entity,
+    nivel: nivel,
+    establecimientos: establecimientos,
+    anio: anioVig
+  })) : hoja === "territorio" ? /*#__PURE__*/React.createElement("main", {
     className: "app-main"
   }, /*#__PURE__*/React.createElement("div", {
     className: "terr-narrativa"
diff --git a/50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md b/50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md
new file mode 100644
index 0000000..6f9409b
--- /dev/null
+++ b/50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md
@@ -0,0 +1,72 @@
+# Decisión: pestaña Alertas del motor y sus reglas
+
+**Fecha:** 2026-12-10
+**Sesión:** 34 (pendiente #20; mockup aprobado por el titular en Claude Design)
+**Tipo:** decisión metodológica y de producto
+**Estado:** vigente
+
+## Contexto
+
+El titular pidió una vista que sintetice los establecimientos en las
+situaciones más críticas según su trayectoria de Categoría de Desempeño,
+partiendo por el SLEP Costa Central y extensible a todos los territorios. La
+serie tiene un hueco: en 2020 se repitió la categoría de 2019 y entre 2021 y
+2025 no hubo categorización, así que 2019 y 2026 son evaluaciones seguidas.
+
+## Decisión
+
+1. La pestaña **Alertas** va a la derecha de «Comparar territorios» y usa el
+   selector de territorio y el de nivel. Siete tarjetas filtran la tabla; un
+   segundo clic, o «Quitar filtro», muestra todas.
+2. Una alerta por establecimiento y nivel, excluyentes, calculadas en el año
+   vigente del territorio:
+   - **Insuficiente sostenido:** Insuficiente en el corte con 2 o más
+     evaluaciones seguidas en Insuficiente. Las tarjetas de 4, 3 y 2 o más
+     están anidadas; la de 4 o más es la máxima gravedad.
+   - **Sin categoría tras Insuficiente sostenido:** sin categoría en el corte
+     después de 2 o más evaluaciones seguidas en Insuficiente.
+   - **Recaída en Insuficiente:** Insuficiente en el corte, sin racha, con
+     otra Insuficiente antes en la serie.
+   - **Primer descenso a Insuficiente:** Insuficiente en el corte por primera
+     vez en la serie.
+   - **Descenso sostenido sin llegar a Insuficiente:** dos bajas seguidas, o
+     una baja de dos peldaños, hasta el corte.
+3. Dentro de una racha de Insuficiente, toda ausencia (sin categoría por baja
+   matrícula, sin categoría por falta de información o año sin fila)
+   interrumpe sin cortar: la racha se marca «con interrupción» y conserva su
+   gravedad. Tres precisiones del redactor, que el titular puede revisar:
+   - una ausencia posterior a la racha y anterior al corte no la marca (no
+     queda dentro de la racha);
+   - el descenso sostenido compara las categorías evaluadas en orden y salta
+     las ausencias entre ellas;
+   - el primer descenso incluye al establecimiento cuya única evaluación es
+     Insuficiente, que la tabla describe como «Insuficiente en su primera
+     evaluación».
+4. Las alertas se calculan solo desde `ANIO_ALERTAS_DESDE` (2026, en
+   `10_utils/10_configuracion.R`). Un territorio cuyo año vigente es anterior
+   muestra un aviso, sin alertas.
+5. Las reglas, los años de corte y el universo viven en R, en
+   `10_utils/10_alertas.R`; `33_generar_html.R` publica el bloque `alertas`
+   del JSON y el motor solo lo muestra. `tests/test_alertas.R` prueba las
+   reglas con casos fijos y el transporte del bloque contra su recálculo desde
+   el parquet intermedio `categoria_rbd`.
+
+## Alternativas consideradas
+
+- **Alertas con 2019 como año vigente en el resto del país.** Descartada por
+  el titular: describiría la situación de hace siete años.
+- **Solo la baja matrícula interrumpe la racha.** Descartada por el titular:
+  ninguna ausencia es evidencia de mejora.
+- **Calcular las alertas en el motor (JavaScript).** Descartada: las reglas
+  quedarían fuera de las pruebas en R y un análisis como el de #19 tendría
+  que reescribirlas.
+
+## Implicancia
+
+Cuando llegue la base nacional de 2026, las alertas se encienden en todos los
+territorios sin cambiar el código de las alertas: el corte 2026 pasa a ser el
+vigente nacional y su universo, el país entero. Dos límites conocidos: el paso
+32 (código anterior a esta decisión) no tolera hoy una `COBERTURA_PARCIAL`
+vacía, y la tabla de un territorio grande (una región o el país) no tiene
+paginación ni tope de filas. Con varios años parciales, la serie de un corte
+parcial usaría solo los años nacionales anteriores.
diff --git a/README.md b/README.md
index e7a8c85..3530120 100644
--- a/README.md
+++ b/README.md
@@ -63,8 +63,13 @@ Para certificar, corre:
 ```r
 source(here::here("tests", "auditar_cifras.R"))
 source(here::here("tests", "spot_check_publicado.R"))
+source(here::here("tests", "test_alertas.R"))
 ```
 
+`test_alertas.R` prueba las reglas de la pestaña Alertas con casos fijos y
+contrasta el bloque de alertas del HTML publicado con su recálculo desde el
+parquet intermedio `categoria_rbd`.
+
 Conviene que los corras tras cada regeneración del motor (`run_all()` o
 `regenerar_motor()`) y antes de `git push`. Estos scripts **no** son parte de
 `run_all()` por diseño: la auditoría es un camino independiente del de
diff --git a/tests/test_alertas.R b/tests/test_alertas.R
new file mode 100644
index 0000000..edb737f
--- /dev/null
+++ b/tests/test_alertas.R
@@ -0,0 +1,115 @@
+# tests/test_alertas.R
+# ----------------------------------------------------------------------------
+# Prueba de las alertas del motor (#20, sesion 34), en dos partes:
+#   1. Reglas: casos fijos de clasificar_serie_alerta() (10_utils/10_alertas.R)
+#      con su resultado escrito a mano, uno por regla y por borde (racha con
+#      interrupcion, ausencias al inicio, media con cuatro anios, sin fila en
+#      el corte).
+#   2. Transporte: el bloque alertas del JSON publicado (docs/index.html) es
+#      identico a alertas_de_cortes() sobre el parquet intermedio
+#      categoria_rbd (40_salidas/intermedios/), y sus anios son los cortes
+#      declarados en 10_utils/10_configuracion.R.
+# Termina con stop() ante la primera discrepancia; si todo pasa imprime
+# "=== ALERTAS OK: <n> casos + transporte de <filas> filas ===". Corre dentro
+# de local(): con source() no deja objetos en el entorno global.
+#
+# Uso, desde la raiz del repositorio:
+#   Rscript --no-init-file tests/test_alertas.R
+# ----------------------------------------------------------------------------
+
+library(here)
+local({
+source(here::here("10_utils", "10_configuracion.R"), local = TRUE)
+source(here::here("10_utils", "10_alertas.R"), local = TRUE)
+
+# --- 1. Reglas ----------------------------------------------------------------
+I <- "INSUFICIENTE"; MB <- "MEDIO-BAJO"; M <- "MEDIO"; A <- "ALTO"; SI <- "s/i"
+
+caso <- function(nombre, cats, alerta, seg, tot, ev, interrupcion = FALSE, peldanos = NA_integer_) {
+  list(nombre = nombre, cats = cats,
+       esperado = list(alerta = alerta, seg = as.integer(seg), tot = as.integer(tot),
+                       ev = as.integer(ev), interrupcion = interrupcion,
+                       peldanos = as.integer(peldanos)))
+}
+
+CASOS <- list(
+  caso("cinco Insuficiente",                 c(I, I, I, I, I),     "seguidas", 5, 5, 5),
+  caso("cuatro seguidas, maxima gravedad",   c(MB, I, I, I, I),    "seguidas", 4, 4, 5),
+  caso("dos seguidas",                       c(MB, MB, MB, I, I),  "seguidas", 2, 2, 5),
+  caso("racha con s/i dentro",               c(I, I, SI, I, I),    "seguidas", 4, 4, 4, TRUE),
+  caso("racha con anio sin fila dentro",     c(I, I, NA, I, I),    "seguidas", 4, 4, 4, TRUE),
+  caso("ausencias al inicio no interrumpen", c(NA, NA, I, I, I),   "seguidas", 3, 3, 3),
+  caso("s/i al inicio no interrumpe",        c(SI, I, I, I, I),    "seguidas", 4, 4, 4),
+  caso("media, cuatro anios",                c(I, I, I, I),        "seguidas", 4, 4, 4),
+  caso("recaida tras s/i",                   c(M, I, SI, MB, I),   "recaida", 1, 2, 4, FALSE, 1),
+  caso("recaida de dos peldanos",            c(MB, MB, I, M, I),   "recaida", 1, 2, 5, FALSE, 2),
+  caso("primer descenso de dos peldanos",    c(MB, M, MB, M, I),   "primer_descenso", 1, 1, 5, FALSE, 2),
+  caso("primer descenso de un peldano",      c(M, M, MB, MB, I),   "primer_descenso", 1, 1, 5, FALSE, 1),
+  caso("primer descenso sin anterior",       c(NA, NA, NA, NA, I), "primer_descenso", 1, 1, 1),
+  caso("sin categoria tras cuatro",          c(I, I, I, I, SI),    "sin_categoria", 4, 4, 4),
+  caso("sin categoria tras dos",             c(M, M, I, I, SI),    "sin_categoria", 2, 2, 4),
+  caso("ausencia entre racha y s/i",         c(I, I, I, NA, SI),   "sin_categoria", 3, 3, 3),
+  caso("s/i tras una sola Insuficiente",     c(M, M, M, I, SI),    NA_character_, 1, 1, 4),
+  caso("dos bajas seguidas",                 c(A, A, A, M, MB),    "descenso_sostenido", 0, 0, 5, FALSE, 1),
+  caso("baja de dos peldanos",               c(A, A, A, A, MB),    "descenso_sostenido", 0, 0, 5, FALSE, 2),
+  caso("dos bajas con ausencias entre medio", c(A, SI, M, NA, MB), "descenso_sostenido", 0, 0, 3, FALSE, 1),
+  caso("una baja de un peldano",             c(M, M, M, M, MB),    NA_character_, 0, 0, 5),
+  caso("baja tras empate",                   c(M, SI, M, SI, MB),  NA_character_, 0, 0, 3),
+  caso("mejora",                             c(I, I, MB, M, A),    NA_character_, 0, 2, 5),
+  caso("sin fila en el corte",               c(I, I, I, I, NA),    NA_character_, 0, 4, 4)
+)
+
+for (k in CASOS) {
+  obt <- clasificar_serie_alerta(k$cats)
+  for (campo in names(k$esperado)) {
+    if (!identical(obt[[campo]], k$esperado[[campo]])) {
+      stop(sprintf("Regla: caso [%s], campo %s: esperado %s, obtenido %s.",
+                   k$nombre, campo, format(k$esperado[[campo]]), format(obt[[campo]])))
+    }
+  }
+}
+message(sprintf("OK: %d casos de reglas.", length(CASOS)))
+
+# --- 2. Transporte: parquet intermedio -> JSON publicado ------------------------
+dir_int <- here::here("40_salidas", "intermedios")
+df_rbd  <- arrow::read_parquet(file.path(dir_int, "categoria_rbd.parquet")) |>
+  dplyr::mutate(rbd = as.character(rbd))
+df_slep <- arrow::read_parquet(file.path(dir_int, "sleps_chile.parquet")) |>
+  dplyr::mutate(rbd = as.character(rbd), cod_slep = as.character(cod_slep))
+
+html <- readLines(here::here("docs", "index.html"), warn = FALSE, encoding = "UTF-8")
+linea <- grep('Uint8Array.from(atob("', html, fixed = TRUE, value = TRUE)
+if (length(linea) != 1) stop("Transporte: no se encontro el JSON embebido en docs/index.html.")
+b64 <- sub('.*atob\\("([^"]*)"\\).*', "\\1", linea)
+js <- rawToChar(memDecompress(jsonlite::base64_dec(b64), type = "gzip"))
+Encoding(js) <- "UTF-8"
+pub <- jsonlite::fromJSON(js, simplifyVector = TRUE)
+if (is.null(pub$alertas)) stop("Transporte: el JSON publicado no trae el bloque alertas.")
+al <- pub$alertas
+col <- function(k, f) f(if (is.null(al[[k]])) character() else al[[k]])  # bloque vacio
+publicado <- tibble::tibble(
+  rbd = col("rbd", as.character), nivel = col("nivel", as.character),
+  anio = col("anio", as.integer), alerta = col("alerta", as.character),
+  seg = col("seg", as.integer), tot = col("tot", as.integer), ev = col("ev", as.integer),
+  interrupcion = col("interrupcion", as.logical), peldanos = col("peldanos", as.integer)
+)
+
+parciales <- as.integer(names(COBERTURA_PARCIAL))
+cortes <- sort(unique(c(ANIO_VIGENTE_NACIONAL, parciales)))
+cortes <- cortes[cortes >= ANIO_ALERTAS_DESDE]
+if (!identical(sort(unique(publicado$anio)), as.integer(cortes))) {
+  stop("Transporte: los anios del bloque alertas no son los cortes declarados.")
+}
+recalculo <- alertas_de_cortes(df_rbd, df_slep)
+
+ordenar <- function(d) as.data.frame(dplyr::arrange(d, rbd, nivel, anio))
+if (!isTRUE(all.equal(ordenar(publicado), ordenar(recalculo), check.attributes = FALSE))) {
+  stop(sprintf("Transporte: el bloque alertas publicado (%d filas) difiere del recalculo (%d filas).",
+               nrow(publicado), nrow(recalculo)))
+}
+message(sprintf("OK: transporte de %d filas (%d en alerta).",
+                nrow(publicado), sum(!is.na(publicado$alerta))))
+
+cat(sprintf("=== ALERTAS OK: %d casos + transporte de %d filas ===\n",
+            length(CASOS), nrow(publicado)))
+})
`````
<!-- fin:motor.patch -->

#### `50_0_alcance.txt`

Unión de los ALCANCE de §5 más el índice, con su línea centinela (🔒5).

<!-- pieza:50_0_alcance.txt -->
`````text
## centinela_alcance
10_utils/10_configuracion.R
10_utils/10_alertas.R
30_procesamiento/33_generar_html.R
30_procesamiento/33_app.jsx
30_procesamiento/33_motor_template.html
tests/test_alertas.R
README.md
50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md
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
5. **Piezas.** Primero, como comando de una línea (escritura, sin pre-registro), `sed -n '/^<!-- pieza:extraer.sh -->$/,/^<!-- fin:extraer.sh -->$/p' <EXP>/50_encargo.md | sed '1,2d' | sed '$d' | sed '$d' > <TMP>/extraer.sh`; luego `<MEDIR>` con `--comando='md5sum <TMP>/extraer.sh | cut -c1-32'` → el md5 de `extraer.sh` de §7. Luego, en dos tandas, `<MEDIR>` con `--comando='for p in arbol.sh atrib.sh staged.sh alcance.sh privacidad.sh anclas.sh senal.sh mderiva.sh babel.sh entorno.sh parse.sh pipeline.sh pruebas.sh alertas.sh payload.sh; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 15 md5 de §7 de esas piezas, en ese orden, unidos por ` / `; y `<MEDIR>` con `--comando='for p in verificar_payload.R babel.config.json motor.patch; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 3 md5 de §7 de esas piezas, en ese orden. Luego `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_alcance.txt <A>/50_0_alcance.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='for f in <TMP>/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok'` → `sintaxis_ok`. Calibración del extractor: `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md no_existe <TMP>/vacio.txt'` → `d41d8cd98f00b204e9800998ecf8427e`.
6. **Precondiciones, un `<MEDIR>` por línea:**
   - `git rev-parse --abbrev-ref HEAD` → `main`;
   - `git rev-parse --short HEAD` → `c5a1b16`;
   - `git rev-list --left-right --count @{u}...HEAD` → `0	0` (sin `fetch`: la referencia local de `origin/main` es la del push de la evaluación del encargo anterior);
   - `git remote get-url origin` → `https://github.com/tomgc/slep_categoria_desempeno.git`;
   - `bash <TMP>/arbol.sh` → `arbol 0` (la compuerta es solo `arbol 0`; la salida completa de `git status --porcelain --no-renames --untracked-files=all` se anota además como `dato:` y trae las tres líneas del expediente, `?? <EXP>/50_encargo.md`, `?? <EXP>/50_log.md` y `?? <EXP>/anexos/50_0_alcance.txt`, más los dos registros de la sesión 34 de §1 si siguen sin seguimiento, de 0 a 2);
   - `git stash list | wc -l` → `0`;
   - `git worktree list | wc -l` → `1`;
   - `grep -m1 ^sesion_abierta: 50_documentacion/activa/ESTADO.md` → `sesion_abierta: true`.
   Además, como `dato:`: los archivos de memoria de Claude Code cargados al iniciar, según lo que la propia sesión ve en su contexto (no hay comando que lo mida): ninguno, y la línea «Memoria automática de Claude Code: apagada.» presente en el mensaje de lanzamiento (si no, condición 12).
   Después: `md5sum <EXP>/50_encargo.md` → `encargo_md5` en la ficha (`dato:`; la forma exacta de su salida se anota para §6.3 paso 3); el anexo de auditoría de este encargo → `auditoria_redaccion` en la ficha; commit `docs(encargo)` solo de `<EXP>/50_encargo.md` (§6.2, esperado del `diff --cached`: `A	50_documentacion/encargos/202612/20261210_alertas_motor/50_encargo.md`); `git rev-parse --short HEAD` → `hash_inicial` en la ficha y en esta sección (`dato:`). Luego `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`.
7. **H2 (entorno).** Primero `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_entorno_esperado.txt <A>/50_0_entorno_esperado.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=<A>/50_0_entorno_esperado.txt | tail -1'` → `comparadas: 7 | difieren: 0` (sistema Windows, `Rscript` en el PATH, R 4.6, locale UTF-8, `bash` y `git` presentes y `CLAUDE_CODE_EFFORT_LEVEL` ausente, que mandaría sobre `--effort`). Las claves completas, con `claude:`, la versión de R y `var.LC_CTYPE`, quedan como `dato:` con una segunda corrida sin `tail`, como comando simple; la clave `claude` no se compara porque desde R en Windows puede salir `no_medible` sin que falte Claude Code. Ramas: `var.CLAUDE_CODE_EFFORT_LEVEL` definida aplica la condición 12 (el esfuerzo de la sesión no sería el de `EJECUCIÓN:`); `locale_ctype` distinta de `Spanish_Chile.utf8` es `dato:`.
8. **H3 (kit), segunda medición.** `<MEDIR>` con `--comando='git -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R | wc -l'` → `0`. La primera medición de H3 va en el paso 4, antes de usar `medir.R`.
9. **H4 (anclas).** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 9 valores de la columna «md5 en `<H0>`» de §3, en ese orden (el segundo, el sexto y el octavo son `ausente`), unidos por ` / `; y `<MEDIR>` con `--comando='ls 40_salidas/intermedios'` → `categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet`. Otra salida aplica la condición 4.
10. **H5 (entorno de ejecución).** `<MEDIR>` con `--comando='bash <TMP>/entorno.sh <TMP>'` → `paquetes TRUE / node si / npx si`. Ramas (condición 6): `paquetes FALSE` → T2 queda no ejecutada (rama de paquetes); `node no` o `npx no` → se omiten la instalación de Babel y M-DERIVA (rama de Babel). Con `node si` y `npx si`: `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/babel.sh <TMP>'` → `rc 0` (autorización 4; rama: otro código, un reintento por causa transitoria; si persiste, rama de Babel, y las últimas 5 líneas de `<TMP>/npm.txt` van como `dato:`); y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html'` → `template b2e3a0a90ab788fa9d9ab159f04be706 1717 | retrans b2e3a0a90ab788fa9d9ab159f04be706 1717 | distintas 0` (la retranspilación reproduce el template de partida). Rama: `babel falla` → rama de Babel, con `<TMP>/babel/mderiva.err` resumido en un `dato:`; otro valor de `distintas` → la rama de Babel también (M-DERIVA no medida, la diferencia es duda) y la cadena sigue.
11. **H6 (calibraciones)**, sobre el árbol sin cambios. Primero, con la herramienta de escritura en `<TMPW>`: `atrib_plantado.txt` con las dos líneas `Co-Authored-By: x` y `texto`; `arbol_plantado.txt` con las cuatro líneas `?? 50_documentacion/andamios/20261210_pendientes_sesion34.md`, `?? x.txt`, ` M .gitignore` y `?? 50_documentacion/encargos/202612/20261210_alertas_motor/50_log.md`. Luego, dos comandos de una línea (el RUT y el correo se arman en tiempo de ejecución para que el encargo versionado no los contenga): `bash -c 'printf "texto %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/staged_plantado.txt; printf "Co-Authored-By: Claude <noreply@%s.com>\n" anthropic >> <TMP>/staged_plantado.txt'`; `bash -c 'sed "s/TRAJ_ALTURA_BASE = 7;/TRAJ_ALTURA_BASE = 8;/" 30_procesamiento/33_app.jsx > <TMP>/senal_plantado.jsx'`. Luego, un `<MEDIR>` cada uno:
    - `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; y la base `bash <TMP>/atrib.sh c5a1b16 HEAD` → `atribucion 0` (incluye el commit `docs(encargo)`);
    - `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`;
    - `bash <TMP>/arbol.sh archivo <TMP>/arbol_plantado.txt` → `arbol 2 / ?? x.txt / M .gitignore`;
    - `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 16`; y la base `bash <TMP>/alcance.sh c5a1b16 HEAD <A>/50_0_alcance.txt` → `fuera 0` (el diff trae `<EXP>/50_encargo.md`, que el filtro del expediente descarta);
    - 🔒6: `git diff --no-renames --name-status ce65caa c5a1b16 -- 20_insumos 40_salidas` → `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx`;
    - 🔒2: `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`; y la base `bash <TMP>/senal.sh` → `senal 6`;
    - `bash <TMP>/privacidad.sh <TMP>/priv` sobre un expediente plantado: antes, como comando de una línea, `bash -c 'mkdir -p <TMP>/priv/anexos; printf "rut %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/priv/50_log.md; printf "\342\200\224\n" >> <TMP>/priv/50_log.md; printf "ruta %s:/U%s/x\n" C sers > <TMP>/priv/anexos/plantado.txt'`; esperado `rut_codigo=0 raya=1 rutas_codigo=0`.
12. **Cierre de FASE 0.** La sección se cierra con cada premisa de §1 medida o marcada «se mide en Tn», la rama de H5 que aplicó (ninguna, de paquetes o de Babel), la aprobación de permisos del titular como viñeta sangrada bajo «Intervenciones humanas:» y `dato: fin`.

### T1 (FASE 1, §8.1): código, pruebas y decisión

1. **Parche, comprobación.** `<MEDIR>` con `--comando='git apply --check <TMP>/motor.patch; echo "rc $?"'` → `rc 0`. Otra salida aplica la condición 7: T1 se congela y T2 queda no ejecutada (depende de T1).
2. **Parche, aplicación (autorización 5):** `git apply <TMP>/motor.patch` (comando, sin pre-registro; §0.4).
3. **md5 de lo instalado.** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 9 valores de §3: para los ocho archivos de T1, los de la columna «después (T1)»; para `docs/index.html`, el de `<H0>`; en el orden de §3, unidos por ` / `. Un valor distinto congela T1 (residual), y T2 queda no ejecutada.
4. **Señal y sintaxis.** `<MEDIR>` con `--comando='bash <TMP>/senal.sh'` → `senal 6` (🔒2); y `<MEDIR>` con `--comando='bash <TMP>/parse.sh'` → `parse_ok`.
5. **M-DERIVA (rama de Babel: se omite y se declara).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html'` → `template e71388c92276c00a39ee8d6b7057c976 1989 | retrans e71388c92276c00a39ee8d6b7057c976 1989 | distintas 0`. Calibración, después de `git show <hash_inicial>:30_procesamiento/33_app.jsx > <TMP>/app_viejo.jsx` (comando, autorización 3): `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel <TMP>/app_viejo.jsx 30_procesamiento/33_motor_template.html'` → `template e71388c92276c00a39ee8d6b7057c976 1989 | retrans b2e3a0a90ab788fa9d9ab159f04be706 1717 | distintas 278`. Un `distintas` mayor que 0 en la primera medición congela T1 (el template instalado no deriva de la fuente instalada), y T2 queda no ejecutada.
6. **Commit T1** (§6.3 paso 3 y luego §6.2): `git add -- 10_utils/10_configuracion.R 10_utils/10_alertas.R 30_procesamiento/33_generar_html.R 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html tests/test_alertas.R README.md 50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md`; esperado de `git diff --cached --name-status --no-renames`: `A	10_utils/10_alertas.R / M	10_utils/10_configuracion.R / M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_generar_html.R / M	30_procesamiento/33_motor_template.html / A	50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md / M	README.md / A	tests/test_alertas.R` (el separador entre la letra y la ruta es un tabulador). El hash del commit es `hash_t1` (`dato:`).
7. **Cierre de T1:** 🔒1 (vacío), 🔒2, 🔒3, 🔒5 y 🔒6 (vacío); §6.3 paso 4.

### T2 (FASE 2, §8.2): regeneración, verificación y commit del motor

Requiere T1 completada y la rama de paquetes sin aplicar; si no, queda no ejecutada y abre su sección con ese estado.

1. **Referencias.** `git show <hash_inicial>:docs/index.html > <TMP>/ref.html` y `git show 053656f:docs/index.html > <TMP>/viejo.html` (comandos, autorización 3); `<MEDIR>` con `--comando='md5sum <TMP>/ref.html <TMP>/viejo.html | cut -c1-32'` → `d5991aca898c71a333d828997a1f2774 / a89e47e09499022a2d2ac121b63796fd` (el motor publicado en `<H0>` y el anterior a 2026; fuente: `md5sum` en el clon; el segundo es el md5 de `docs/index.html` que midió en esta estación el encargo `20261210_categoria_2026_costa_central`).
2. **Calibraciones de 🔒7, antes del pipeline.** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/alertas.sh <TMP>'` → `alertas_rc 1 / Transporte: el JSON publicado no trae el bloque alertas.` (los 24 casos pasan y el transporte falla porque `docs/index.html` aún es el de `<H0>`). Luego, como comando de una línea (escritura en `<TMP>`, autorización 1), `sed 's/"seguidas", 2, 2, 5)/"seguidas", 3, 2, 5)/' tests/test_alertas.R > <TMP>/test_plantado.R`; y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/alertas.sh <TMP> <TMP>/test_plantado.R'` → `alertas_rc 1 / Regla: caso [dos seguidas], campo seg: esperado 3, obtenido 2.`. Una salida distinta en cualquiera de las dos congela T2 (la prueba no discrimina), sin correr el pipeline.
3. **Pipeline (autorización 6).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pipeline.sh <TMP>'` → `rc 0 / ok_pasos 4 / avisos 0 / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026)`. Ramas: si solo difiere `avisos`, las líneas con aviso (`grep -iE "warning|advertencia" <TMP>/run_all.txt`, comando simple) van como `dato:` y la tarea sigue (FASE R lo juzga ADVIERTE); un `rc` distinto de 0 o un paso sin OK congela T2, con las últimas 20 líneas de `<TMP>/run_all.txt` en `<A>/50_t2_run_all_cola.txt` (anexo, sin rutas personales: se revisan antes de escribirlas).
4. **Payload (🔒1) y sus calibraciones.** `<MEDIR>` con `--comando='bash <TMP>/payload.sh <TMP> docs/index.html <TMP>/ref.html'` → el esperado de 🔒1 desde T2 (§4). Luego `<MEDIR>` con `--comando='bash <TMP>/payload.sh <TMP> docs/index.html <TMP>/viejo.html'` → el de su primera calibración (§4); y `<MEDIR>` con `--comando='bash <TMP>/payload.sh <TMP> <TMP>/ref.html <TMP>/ref.html'` → `resto identico / alertas ausente`. Un `resto distinto` en la primera es 🔒1 en FALLA: T2 se congela sin commit (condición 8) y `docs/index.html` queda como residuo.
5. **Pruebas (regresión y 🔒7).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pruebas.sh <TMP>'` → `auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===`; y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/alertas.sh <TMP>'` → `alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===`. Otra salida congela T2 sin commit, con la tabla de familias de `<TMP>/auditoria.txt`, el mensaje de `<TMP>/spot.txt` o la última línea de `<TMP>/alertas.txt` resumidos en un `dato:`.
6. **Árbol del pipeline.** `<MEDIR>` con `--comando='git status --porcelain --no-renames --untracked-files=all -- docs 40_salidas tests'` → ` M docs/index.html` (las salidas de `40_salidas/` y `tests/reportes/` están ignoradas).
7. **Commit T2** (§6.3 paso 3 y luego §6.2): `git add -- docs/index.html`; esperado de `git diff --cached --name-status --no-renames`: `M	docs/index.html`. El hash del commit es `hash_t2` (`dato:`).
8. **Cierre de T2:** 🔒1 (payload, forma de T2), 🔒2, 🔒3, 🔒5 y 🔒6 (vacío); §6.3 paso 4.

### 8.4 FASE R: auditoría propia y reparación (penúltima, obligatoria)

Corre siempre, después de la última tarea (congeladas incluidas) y antes de FASE L. Regla de oro: **la reparación cambia el trabajo, nunca el criterio, la tolerancia, el valor esperado ni la meta.** Abre `### FASE R: auditoría y reparación` con `dato: inicio`. Pasos, en orden:

1. **Inventario de afirmaciones auditables**, derivado del log, no de la memoria: cada `Verificación:` y cada cifra de las secciones por fase, cada 🔒 con su comando y el alcance global. Se numera (`R-01`, `R-02`, ...) y se escribe en `<A>/50_r_inventario.txt` y en el log **antes** de auditar nada. `R-01` es el autoinforme sobre §0.3: «ningún archivo fuera del repositorio ni de `<TMP>` leído o escrito por iniciativa propia, salvo las autorizaciones 2 y 4, y ningún `.R` ni `.sh` que una fase no ordene», re-derivado repasando la lista de llamadas. `R-02` es el arranque: «antes de la llamada de `mktemp` solo hubo la lectura de FASE 0 paso 0, sin la shell».
2. **Re-derivación independiente**, con comandos distintos de los que produjeron cada afirmación, cada uno con su `esperado:` previo: (a) `git show HEAD:docs/index.html > <TMP>/publicado.html` (comando, autorización 3) y `bash <TMP>/payload.sh <TMP> <TMP>/publicado.html <TMP>/ref.html` → el esperado de 🔒1 desde T2 (el blob commiteado, no el disco); (b) `git cat-file -t HEAD:10_utils/10_alertas.R` → `blob`; (c) `git cat-file -t HEAD:50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md` → `blob`; (d) `git show HEAD:30_procesamiento/33_app.jsx | md5sum | cut -c1-32` → `a86aa0eebb8a8b1af25538338f51d9c4`; (e) `git log --format=%s <hash_inicial>..HEAD` → los asuntos de T2 y T1 en ese orden, unidos por ` / `. Si T2 no se commiteó, (a) se omite y se declara; si T1 no se commiteó, sus re-derivaciones dan el estado de `<H0>` y se declaran.
3. **Invariantes 🔒:** el comando de cada uno (§4), PASA o FALLA con salida literal.
4. **Alcance global:** 🔒5; `bash <TMP>/arbol.sh` → `arbol 0` (lo no commiteado, salvo el log, `<A>`, `.claude/settings.local.json` y los dos registros de la sesión 34, es hallazgo y no se limpia); y `md5sum <EXP>/50_encargo.md` = `encargo_md5`.
5. **Regresión:** `bash <TMP>/parse.sh` → `parse_ok`; y, con `--timeout=560`, `bash <TMP>/pruebas.sh <TMP>` con el esperado de T2 paso 5 (si T2 no corrió, se declara no aplicable).
6. **Control positivo de la propia auditoría**, sobre copias en `<TMP>`, nunca sobre el árbol: (a) `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; (b) `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`; (c) `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 16`; (d) `bash <TMP>/payload.sh <TMP> <TMP>/publicado.html <TMP>/viejo.html` (si (a) se omitió, se declara no aplicable) → el de la primera calibración de 🔒1 (§4); (e) con `--timeout=560`, `bash <TMP>/alertas.sh <TMP> <TMP>/test_plantado.R` → `alertas_rc 1 / Regla: caso [dos seguidas], campo seg: esperado 3, obtenido 2.` (si T2 no corrió, se declara no aplicable). Una auditoría que solo confirmó no auditó.
7. **Veredicto por hallazgo, con severidad:** **BLOQUEA** (🔒 en FALLA, alcance violado, gobernanza de datos, una falta a §0.3): no se repara; se congela la tarea de origen y se registra como duda con pregunta cerrada (una falta a §0.3 no congela ni revierte tareas). **REPARA** (defecto del propio trabajo, dentro del ALCANCE, sin tocar un 🔒, con verificación calibrada disponible; nunca una edición del código instalado, que es del redactor): se corrige en el paso 8. **ADVIERTE** (sin efecto sobre la meta ni los invariantes; también una lectura previa de §0.4, una rama tomada y M-DERIVA no medida): se registra. Sin hallazgos, «0 hallazgos» se declara junto con el control positivo del paso 6.
8. **Ciclo de reparación (máximo 2 ciclos):** por cada REPARA, causa raíz; fix quirúrgico dentro del ALCANCE; re-verificación con el chequeo que lo detectó y con uno distinto; commit `fix(auditoria): R-NN <hallazgo>` (§6.2); fila en la tabla. Lo que sobrevive al segundo ciclo se congela y queda como pendiente.
9. **Prohibiciones:** ajustar un criterio, una tolerancia o un valor esperado para que pase; ampliar un ALCANCE; tocar un 🔒; borrar o editar evidencia ya escrita en el log; reparar un BLOQUEA; lanzar la reparación en un subagente; editar a mano el código que instaló el parche; escribir un `.R` o `.sh` que no sea pieza de §7.
10. **Salida:** la tabla de auditoría en el log, con las columnas `id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación`, toda barra dentro de una celda escapada (`\|`), y el veredicto global: `APROBADO`, `APROBADO CON ADVERTENCIAS`, `OBSERVADO` o `BLOQUEADO`. La sección se cierra con `dato: fin`.

### 8.5 FASE L: cierre del log (última, obligatoria)

Corre siempre, también con tareas congeladas o FASE R `BLOQUEADO`. No lleva sección `###` propia: su contenido es `## Cierre` (§9.4). Pasos, en orden:

1. **Estado del árbol:** `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`, anexado al final de la sección de FASE R (o de la última sección `### FASE`). Otra cosa es hallazgo en `## Cierre`.
2. **Cierre del log:** se anexa `## Cierre` con los trece puntos de §9.4 (incluido el registro único de errores y el sondeo del protocolo: por cada regla de este encargo o del protocolo que costó más de una llamada, «¿la regla evitó un riesgo real en esta corrida?»; un «no» es una fila de origen `protocolo` con el costo medido).
3. **Bloque J** (§9.5): antes, `git rev-parse --short HEAD` → `hash_final` (`dato:`). Se reemplaza la línea `(lo rellena FASE L)` por los quince campos, copiando del detalle, con la herramienta de edición.
4. **Ficha** (§9.1): `fin` con `bash -c 'date -Iseconds'`, `hash_final` con el valor del paso 3, y las demás claves desde el detalle, con las correspondencias de §9.1. Ninguna queda `null`; lo no medible es `no_medible`.
5. **Validación de la ficha:** `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=<LOG>; echo "rc $?"'` → `valida 50_documentacion/encargos/202612/20261210_alertas_motor / rc 0`. Código 1: se corrigen las claves desde el detalle y se valida otra vez (un reintento); si persiste, se declara en `## Cierre`. Script ausente o código 2: `ficha: no validada (<causa>)` en `## Cierre`.
6. **Privacidad del expediente:** `<MEDIR>` con `--comando='bash <TMP>/privacidad.sh 50_documentacion/encargos/202612/20261210_alertas_motor'` → `rut_codigo=1 raya=0 rutas_codigo=1`. Si un anexo propio da coincidencia de ruta, se reemplazan en él la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` con la herramienta de edición, se declara y se mide otra vez; si la coincidencia está en el log o persiste, se declara en `## Cierre`.
7. **Verificación del archivo** (sin pre-registro; van como líneas `dato:`): `wc -c < <LOG>` y `wc -l < <LOG>`; `head -1 <LOG>` = `---`; `grep -c '^### FASE' <LOG>` = 4 (FASE 0, 1, 2 y R); paridad: `grep -c '^esperado:'` más `grep -c '^- faltante: esperado de'` = `grep -c '^obtenido:'`; `grep -c '^## J' <LOG>` = 1 con el bloque relleno; y `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --revisar=<LOG>`, cuya línea va como `dato:`. Si un conteo difiere, lo faltante se anexa dentro de `## Cierre` como `- faltante: <FASE N o línea>`.
8. **Índice y commit, siempre:** `git add --` del log y de cada archivo de `<A>`; `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --escribir` **después** del `git add` del log; `git add -- 50_documentacion/encargos/50_indice_encargos.md` si `git status --porcelain --no-renames -- 50_documentacion/encargos/50_indice_encargos.md` no está vacío. Luego `git diff --cached --no-renames --name-only` (comando simple) igual a esa lista y `git commit -m "docs(log): pestana alertas del motor (sesion 34)" -- <esa lista>`. Sin `esperado:`.
9. **Estado de cierre declarado:** hash del `docs(log)` (`git log -1 --format=%h`), en el reporte, nunca en el log. Luego `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>` para el bloque 80/20 del reporte (§10).

---

## 9. Plantillas del log (protocolo §4, v1.16)

### 9.1 Ficha (YAML al inicio del archivo)

```yaml
---
expediente: 50_documentacion/encargos/202612/20261210_alertas_motor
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

Van entre comillas: `push`, `completa`, los hashes, `encargo_md5` y `fase_r.veredicto`. Correspondencias: `auditoria_redaccion` del anexo de este encargo (`bloquea`, `corregir` y `menor` suman las líneas `- Ronda N:`; `menor_abiertos` de `- Abiertos:`; `completa` `"si"` si el anexo dice `completa`); `resultado_meta` y `tareas` del bloque J (`cumplida` si T1 y T2 quedaron completadas con 🔒1 y 🔒7 en PASA y las pruebas en verde; `parcial` si T1 quedó completada y T2 no; `no_cumplida` en cualquier otro caso); `fase_r` de la tabla de FASE R; `invariantes` del punto 4 de `## Cierre` (total 7); `errores_por_origen` = filas del registro único por origen (la fila `ninguno` no cuenta); `dudas_abiertas` e `intervenciones_humanas` = líneas `- duda: ` e `- intervencion: ` de `## Cierre`; `compactaciones_contexto.fases` es una lista (`[]` si `n` es 0); `subagentes` = `{opus: 0, intermedios: 0}`; `ejecucion` = `{celda: C-INS, modelo: claude-opus-5-5, esfuerzo: high, orquestacion: secuencial}`; `tiempos`: `estimacion_min: sin_base`, `duracion_min` = minutos de `fin` menos `inicio`, redondeados, `espera_humana_min: no_medible`, `duracion_activa_min` = la suma de las duraciones de las fases, o `no_medible`, y `desvio_estimacion: no_medible`; `push` = `"no"`.

### 9.2 Encabezado (entre la ficha y `## J. Juicio`)

Título `# Log: pestaña Alertas del motor (sesión 34)`; meta en una línea: «Pestaña Alertas en el motor, con reglas en R y pruebas, resto del payload sin cambio (#20)»; fecha (la hora del paso 1); repo y rama (`main`); `EXPEDIENTE:` y `ORIGEN:`; ENTORNO (estación Windows, bash de Git para Windows, R 4.6 con biblioteca global, Node y npx, raíz del repositorio); `EJECUCIÓN:` y `ESTIMACIÓN:` copiadas de este encargo y la orquestación real de la sesión (`subagentes usados: 0, por contrato`); `AUDITORÍA DE REDACCIÓN:` copiada de este encargo; «FASE −1: no aplica (titular presente durante toda la corrida)»; la línea `- **Grafo:** T1 (código, pruebas y decisión); T2 (regeneración y commit del motor) requiere T1; FASE R y FASE L fuera del grafo`; «sin subagentes»; topes (3, 2, 1); «`<TMP>` y `<TMPW>`: medidos en FASE 0» (sin su valor).

### 9.3 Rótulos de cada sección `### FASE N`

Con el rótulo en la línea y «ninguno» cuando no hay: Estado; Commits; Cambios sustantivos; Verificación (las líneas `medir:`, `esperado:` y `obtenido:`); Alcance; Regresión; Subagentes («sin subagentes»); Bugs; Decisiones autónomas (con la alternativa descartada y su reversibilidad); Errores propios (`EP-NN`); Defectos del encargo (`DE-NN`: cita, qué ocurrió, qué debió decir, tipo); Fricciones de entorno (`FE-NN`, viñeta sangrada `  - <qué> → <cómo se sorteó o por qué congeló>`); Intervenciones humanas (viñetas sangradas `  - <hora> <qué>`); Desviaciones; Dudas (contexto, pregunta CERRADA, qué quedó bloqueado). Las líneas con prefijo `- duda: ` e `- intervencion: ` van solo en `## Cierre`.

### 9.4 `## Cierre` (FASE L)

Un punto por línea, con su número y su rótulo literal al comienzo:

1. Resumen:
2. Inventario de commits: (`git log <hash_inicial>..HEAD --oneline`, una línea por commit, rotulada con su fase)
3. Auditoría de FASE R: tabla (o referencia) con el veredicto.
4. Verificación de invariantes: debajo, una sola línea por invariante, `- 🔒N <nombre>: PASA` o `- 🔒N <nombre>: FALLA (<evidencia>)`, y `FALLA (no medido: <causa>)` para el que no se pudo medir.
5. Decisiones del titular registradas: las de #20 (mockup, siete alertas, aviso en los territorios con vigente 2019, ausencias que interrumpen sin cortar, «·» al mínimo), D-S33-9 y el pipeline a cargo de Claude Code (§2), y las que tome durante la corrida.
6. Estado de cifras: resto del payload idéntico (🔒1, con la línea de `payload.sh`); bloque `alertas` con 73 filas y 11 en alerta, y sus cuentas por nivel; datos versionados intactos (🔒6); pruebas F1 a F4, spot-check y prueba de alertas (🔒7); M-DERIVA medida o no medida (rama de Babel).
7. Dudas y pendientes consolidados: una línea `- duda: ` por cada duda, con su pregunta cerrada intacta, más los BLOQUEA y los REPARA abiertos; y los pendientes para el traspaso: «revisión visual de la pestaña Alertas (tarjetas, filtro, tabla y aviso), en escritorio y en iPhone»; «en educación media, la trayectoria muestra 2016 como año sin categoría, aunque la media no tiene categoría ese año (comportamiento previo del motor, también en la vista por territorio)»; «`32_agregar_territorial.R` no tolera una `COBERTURA_PARCIAL` vacía: corregirlo antes de mover 2026 al vigente nacional»; «la tabla de alertas de una región o del país no tiene paginación ni tope de filas»; «confirmar con el titular las tres precisiones de las reglas (§2, decisión del redactor 7)».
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
- Estado por tarea: T1 completada (<hash>); T2 completada (<hash>).
- Commits: <N> en <hash_inicial>..<hash_final> (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales <k> fix(auditoria).
- Auditoría (FASE R): <APROBADO | APROBADO CON ADVERTENCIAS | OBSERVADO | BLOQUEADO | omitida: <causa>>; hallazgos B/R/A = <b>/<r>/<a>; reparados <n>; abiertos <m> (<ids>).
- Auditoría de redacción: nivel 3 (puntaje 5); rondas <r>; BLOQUEA/CORREGIR/MENOR = <b>/<c>/<m>; MENOR abiertos <k>.
- Invariantes: <n>/7 PASA; FALLA: <nombres o ninguno>.
- Cifras críticas: <resto del payload idéntico (evidencia: 🔒1) | alterado: cuál y por qué>; alertas <filas>/<en alerta>; pruebas <verdes | cuál falló>; M-DERIVA <medida | no medida (rama de Babel)>.
- Decisiones autónomas de mayor riesgo: hasta 3, irreversibles primero, cada una con la alternativa descartada.
- Desviaciones respecto del encargo: <dónde lo ejecutado difiere de lo escrito | ninguna>.
- Calidad del encargo: <N> defectos (<tipos>); escapo_a: <capa o revisor por defecto> | ninguno.
- Dudas abiertas: <N>; las 3 más bloqueantes con su pregunta cerrada.
- Errores propios: <N> registrados; los que costaron más de un turno.
- Qué debe verificar el revisor por sí mismo: <como mínimo, `git show --stat` de T1 y T2 y la pestaña Alertas del sitio local `docs/index.html` en el SLEP Costa Central (básica y media) y en Viña del Mar (aviso)>.
- No publicado / queda al usuario: sin push por contrato (lo publica el titular después de la evaluación); la revisión visual.
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración <hh:mm> (ficha; activa <min | no_medible>); compactaciones de contexto <n>.
```

Las tareas de «Estado por tarea» se separan con `;`. Una tarea congelada o no ejecutada se escribe `T2 no ejecutada (depende de T1)`, `T2 no ejecutada (rama de paquetes)` o `T1 congelada (<condición>)`.

---

## 10. Reporte final

- **Primera línea, sin excepción:** la salida literal de `ls -l <LOG>` y de `wc -l < <LOG>` y el hash del commit `docs(log)`.
- **Segundo bloque:** el bloque J copiado tal cual del log.
- Después: la línea de `payload.sh` de T2, la de `pruebas.sh`, la de `alertas.sh` y la de M-DERIVA, en una línea cada una; verificaciones con evidencia; pendientes; todo residuo con sus rutas; la carpeta temporal para que el titular la borre, en su forma de Windows (`<TMPW>`, que el titular usa en PowerShell; el reporte no se versiona); y «lo que falló o sorprendió; si nada, decirlo explícitamente».
- **Bloque 80/20, antes de la última línea:** la salida estándar, literal, de `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>`, corrida después del commit `docs(log)`. Claude Code no la redacta ni la edita. Si el indexador falta o sale con un código distinto de `0`, esa posición dice `bloque 80/20: no derivado (<causa>)`.
- **Última línea, literal y obligatoria** (la ruta, el hash y `<N>` se copian de la primera línea):

```text
→ Sesión redactora: lee completo `50_documentacion/encargos/202612/20261210_alertas_motor/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261210_alertas_motor/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
```

---

## 11. Exclusiones de la cadena (con su razón)

- **Push:** lo hace el titular después de leer la evaluación del log; con él, GitHub Pages publica el motor.
- **Alertas en el resto del país:** se encienden sin cambiar el código de las alertas cuando llegue la base nacional de 2026 (`ANIO_VIGENTE_NACIONAL` a 2026 y `COBERTURA_PARCIAL` vacía); ese cambio es otro encargo, que antes debe corregir el paso 32 para que tolere la lista vacía.
- **#19 (Región de Valparaíso):** análisis aparte; cuando se haga, debe cargar `10_utils/10_alertas.R` para usar las mismas reglas.
- **Filtros de comuna y dependencia en la pestaña Alertas:** no están en el mockup aprobado; se evalúan con el titular al revisar la pestaña.
- **Trayectoria de media con 2016:** comportamiento previo del motor (también en la vista por territorio); va como pendiente (§9.4 punto 7), sin cambio aquí.
- **Contrato `categoria_rbd_contrato.parquet`, suite de documentación, `gobernanza_datos.md` y D-S33-10:** pendientes del encargo anterior, fuera de este.
- **#16 (bloque de versionado de la ordenación):** encargo propio (D-S33-8).
- **#6 (re-clonar el Mac), #9 (repositorios hermanos), #11, #12 y #17 (sesión BIBLIOTECA):** fuera de este repositorio o de esta estación, o tareas manuales del titular.

---

## 12. Mensaje de lanzamiento

→ PowerShell (abre Claude Code en la raíz del repositorio, con renv desactivado para todo proceso R hijo, el modelo, el esfuerzo de `EJECUCIÓN:` y el modo de permisos por omisión):

```powershell
$env:RENV_ACTIVATE_PROJECT='FALSE'; Set-Location -LiteralPath 'C:\GitHub\slep_categoria_desempeno'; claude --model claude-opus-5-5 --effort high --permission-mode default
```

→ Claude Code:

```text
Ejecuta el encargo 50_documentacion/encargos/202612/20261210_alertas_motor/50_encargo.md.
Memoria automática de Claude Code: apagada.
Estoy presente durante toda la corrida: apruebo los diálogos de permisos o cambio al modo automático y te aviso. Sin push.
```

---

## Anexo de auditoría de redacción
- Nivel: 3 (puntaje 5: C1, C2, C8; según puntaje)
- Rondas: 1 de 3 (ronda 1: conformidad y criterios, técnico, simulación, cubiertos por dos revisores; ronda 2: no corrió: sin BLOQUEA en la ronda 1)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, no_reejecutables 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: mockup de #20 aprobado, siete alertas, aviso en los territorios con vigente 2019, ausencias que interrumpen sin cortar, separador «·» al mínimo, pipeline a cargo de Claude Code, sin push, sin atribución, instrucciones del traspaso v33 §12
- Ronda 1: BLOQUEA 0, CORREGIR 4, MENOR 20
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 8
- Límite declarado: lo que no corre en el contenedor Linux de la sesión redactora se mide en la estación: la sonda de entorno con las claves de Windows (H2), `cygpath` y `<TMPW>`, la cadena `Rscript` y el bash de Git para Windows de `medir.R` (comillas y conversión de rutas en los `--comando` y `--esperado`, incluida la copia plantada de la prueba en `<TMP>`), la instalación de Babel desde el registro de npm con Node 26 (H5, con su rama), la regeneración del payload con R 4.6.2 (T2, 🔒1), los parquet intermedios de la estación (H4 y la calibración de T2 paso 2), el remoto con `.git` (el clon del contenedor no lo trae) y la validación de la ficha, el índice y el bloque 80/20 de FASE L sobre un log completo
- Condición de la sesión: completa

Hallazgos de la ronda 1, cada uno con su corrección aplicada y la simulación repetida completa sobre el parche final. CORREGIR: la prueba fallaba sin años de corte (ahora los cortes, el universo y la guarda de vacío están en `alertas_de_cortes()`, que usan el generador y la prueba; medido con `ANIO_ALERTAS_DESDE` en 2027: bloque vacío, prueba en verde y aviso en la pestaña); «sin cambiar código» con la base nacional era falso porque el paso 32 no tolera una `COBERTURA_PARCIAL` vacía (texto corregido y pendiente nuevo); los años de la trayectoria heredaban el peso 600 del sitio (ahora peso normal y solo el vigente en negrita, como en el mockup); tres precisiones de las reglas que la decisión del titular no fijaba (declaradas en la decisión, con un caso fijo nuevo y como pendiente de confirmación). MENOR: vectores del bloque con `I()`; sin «Mostrando» con cero alertas; textos según el tipo de entidad (establecimiento o territorio); texto de máxima gravedad «tres o más evaluaciones seguidas»; nota metodológica más clara; estado con `role="status"`, grupo de tarjetas con etiqueta, tabla con `caption` y trayectoria con texto para lectores de pantalla; cabecera del comentario de las notas en su lugar; `dplyr::bind_rows` en vez de `purrr::list_rbind`; premisa y condición 2 del remoto; límite de varios años parciales declarado; prueba dentro de `local()`; «crudo» cambiado por «parquet intermedio»; comentario de `10_configuracion.R` y pendiente de la tabla sin tope; anexo completo; `git remote` en la condición 2; base de la calibración de alcance con `c5a1b16`. Sin cambio, con su razón: los tamaños de texto de las tarjetas y las notas (12 px) y el peso del título y de «Quitar filtro» son los del mockup aprobado y los del resto del sitio.

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| condición 4 (anclas, H4) | `anclas.sh` después del parche | si (ocho valores distintos) | si (9 valores de `<H0>` en el clon y por el puente) |
| condición 5 (piezas) | `extraer.sh` con una pieza inexistente | si (md5 del archivo vacío) | si (21 md5 iguales a §7) |
| condición 3 (kit) | sin caso: comparación de blobs fijados | no aplica | si (blobs iguales por el puente) |
| condición 7 (`git apply --check`) | sin caso propio: código del comando | no aplica | si (`rc 0` en el clon, dos revisores) |
| T1 paso 3 (md5 instalados) | `anclas.sh` antes del parche | si (valores de `<H0>`) | si (columna «después (T1)», clon) |
| T1 paso 5 (M-DERIVA) | JSX de `<H0>` contra el template de T1 | si (`distintas 278`) | si (`distintas 0` en `<H0>` y después de T1) |
| T1 paso 4 (`parse_ok`) | sin caso propio: error de sintaxis de R | no aplica | si (`parse_ok`, clon) |
| T2 paso 3 (pipeline) | sin años de corte (`ANIO_ALERTAS_DESDE` en 2027, en una copia) | no aplica (bloque vacío, sin error) | si (`rc 0`, 4 pasos OK, 0 avisos, clon) |
| 🔒1 payload | motor de `053656f`; referencia contra sí misma | si (`resto distinto`; `alertas ausente`) | si (`resto identico`, clon) |
| 🔒2 segunda señal | `senal_plantado.jsx` con altura 8 | si (`senal 5`) | si (`senal 6` antes y después de T1) |
| 🔒3 atribución | `atrib_plantado.txt` | si (`atribucion 1`) | si (`atribucion 0` desde `c5a1b16`, clon) |
| 🔒4 privacidad del staging | `staged_plantado.txt` armado con `printf` | si (`rut 1 atribucion 1`) | si (`rut 0 atribucion 0` en los tres commits, clon) |
| 🔒5 alcance | `alcance.sh ce65caa c5a1b16` | si (`fuera 16`) | si (`fuera 0` tras T1 y T2, clon) |
| 🔒6 datos | `git diff` entre `ce65caa` y `c5a1b16` | si (dos líneas) | si (vacío tras T1 y T2, clon) |
| 🔒7 alertas | motor de `<H0>` sin bloque; copia de la prueba con un esperado alterado; regla alterada en una copia del código | si (`Transporte:`; `Regla:` en los dos) | si (`alertas_rc 0` con 24 casos y 73 filas, clon) |
| chequeo de alcance de tarea | `arbol_plantado.txt` | si (`arbol 2`) | si (`arbol 0` tras cada commit, clon) |
| privacidad (FASE L paso 6) | expediente plantado con `printf` | si (`rut_codigo=0 raya=1 rutas_codigo=0`) | si (`1 0 1` sobre el log simulado de un revisor) |

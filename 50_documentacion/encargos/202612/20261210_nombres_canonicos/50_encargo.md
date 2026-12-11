# Encargo: nombres canónicos de comunas y de establecimientos de Costa Central en el motor (sesión 34)

> Patrón: `encargos_autonomos/encargo_autonomo_claude_code_v1.md` (v1.16) del
> kit `herramientas_dev`. Este encargo transcribe lo que Claude Code necesita del
> patrón (arranque, ficha, bloque J, FASE R, FASE L y reporte): no hace falta
> abrirlo. Léelo completo con la herramienta de lectura, en tramos de 200 líneas
> con `offset` y `limit`, hasta el anexo de auditoría, antes de la llamada de
> `mktemp` (§8.0 paso 1). Redactado por el asistente de análisis en la sesión 34
> (2026-12-10), sobre `main` en `791bce4`, igual a `origin/main`.
> Destino: `50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md`.

```text
EXPEDIENTE: 50_documentacion/encargos/202612/20261210_nombres_canonicos; ORIGEN: ninguno
EJECUCIÓN: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0
ESTIMACIÓN: sin base (n < 5)
AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 5: C1, C2, C8); anexo al final
```

---

## 0. Encabezado de contrato

- **Meta:** que el motor muestre los nombres canónicos (pendiente #21 de la sesión 34): todas las comunas con `nom_comuna_formato` de `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`, y los 73 establecimientos del SLEP Costa Central con el nombre de `20_insumos/auxiliares/caracterizacion_establecimientos.xlsx`; el resto de los establecimientos del país conserva el nombre del directorio oficial, y nada más del payload cambia, salvo el orden de los catálogos de comunas y de establecimientos, que sigue el nombre. Se instala el parche de §7 (paso 30 del pipeline; en `33_app.jsx`, el retiro de `fmtNombrePropio` y un buscador que no distingue tildes, para que «basica» siga encontrando «Escuela Básica»; su template; y una decisión nueva), se regenera el motor y se verifica que solo cambian esos nombres. Dos commits de trabajo (código con su decisión, y motor regenerado), sin push: lo publica el titular después de la evaluación (fuente: decisión del titular de la sesión 34, §2; código redactado y simulado por la sesión redactora, §1).
- **Modo y disciplina:** modo autónomo, todo en este turno. Subagentes: **no se admiten** (`Subagentes: 0` en cada tarea; tampoco los que la herramienta lance por su cuenta para revisar su trabajo). Si la sesión quedó en `ultracode`, el encargo manda: 0 subagentes, y el encabezado del log lo declara.
- **Abreviaturas.** `<EXP>` es `50_documentacion/encargos/202612/20261210_nombres_canonicos`; `<A>` es `<EXP>/anexos`; `<LOG>` es `<EXP>/50_log.md`; `<KIT>` es `../herramientas_dev`, el kit, hermano del repositorio en la estación; `<TMP>` es la carpeta que crea `mktemp -d -p /tmp` en FASE 0 paso 1, en su forma de Git Bash (`/tmp/tmp.<sufijo>`), que es la que va en los comandos; `<TMPW>` es la misma carpeta en la forma que imprime `cygpath -m`, la que usan las herramientas de lectura, escritura y edición; `<H0>` es `791bce4`, el `HEAD` de partida. `<TMPW>` lleva la carpeta personal del titular: **nunca** se escribe en el log ni en `<A>`.
- **MEDIR.** Toda medición con valor esperado, desde que existe el log (FASE 0 paso 4), corre con
  `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --log=<LOG> --esperado='<esperado>' --comando='<comando>'`,
  que escribe `medir:`, `esperado:` y `obtenido:` en ese orden, corre el comando con el bash de Git para Windows desde la raíz y devuelve su código (forma `<MEDIR>`). Las corridas largas (instalación de Babel, M-DERIVA, pipeline, pruebas, verificación de nombres) agregan `--timeout=560`, y la herramienta de shell se llama con un plazo de 600000 ms. Ningún `--comando` de este encargo lleva comillas dobles internas con `|` o `^`.
- **Un esperado literal por medición, de 20 líneas o menos.** `medir.R` manda a un anexo toda salida de más de 20 líneas y entonces su `obtenido:` no puede coincidir: ninguna medición de este encargo con esperado literal pasa de 20 líneas.
- **Esperado literal, sin alternativas.** Cada `esperado:` es una sola salida literal. Donde el encargo prevé otra salida legítima, la nombra junto a la medición como **rama**: el ejecutor no reescribe el esperado; deja el `obtenido:` como salió, anota en un `dato:` qué rama aplica y sigue la regla de la rama.

### 0.1 Contrato de entorno

1. **ENTORNO:** Claude Code en la estación Windows del titular (`estacion_windows`), con la herramienta de shell en el bash de Git para Windows, lanzado con el directorio de trabajo en la raíz del repositorio `slep_categoria_desempeno` (se comprueba en FASE 0 paso 1) y con `claude --model claude-opus-5-5 --effort high --permission-mode default` (§12). R es 4.6 con la **biblioteca global** del usuario: todo `Rscript` de este encargo lleva `--no-init-file` (el `.Rprofile` del repositorio activa renv, cuya biblioteca no está restaurada en esta estación). Node y npx están en el `PATH` (H5). **Presencia del titular:** presente de punta a punta; aprueba cada diálogo de permisos, o activa el modo automático de permisos y lo anota como intervención; por eso no hay FASE −1. **Red:** solo la instalación de Babel en `<TMP>` (autorización 4). Sin `git fetch` y sin push. Todo bloque de más de una línea va en un `.sh` de §7; `bash -c '...'` queda para un comando de una línea; nunca un heredoc. **Archivos que escribe la herramienta de escritura en Windows:** pueden salir con CRLF; por eso todo archivo que se instala en el repositorio llega por el parche de §7 (extraído con `extraer.sh`, con LF) y se verifica por md5.
2. **INSUMOS:** este archivo; el repositorio en `<H0>`; los dos auxiliares canónicos versionados de `20_insumos/auxiliares/` (`20261126_directorio_slep_total_comuna.xlsx` y `caracterizacion_establecimientos.xlsx`, md5 en §3), que lee el paso 30 y la pieza `verificar_nombres.R`; los parquet intermedios de `40_salidas/intermedios/` (ignorados), que el pipeline reescribe en T2; las piezas de §7, extraídas de este encargo en FASE 0 paso 5; del kit, `encargos_autonomos/medir.R`, `encargos_autonomos/sonda_entorno.R`, `encargos_autonomos/98_indexar_encargos.R` y `plantillas/10_locale.R` (este último lo ejecutan `medir.R` y `sonda_entorno.R` por su cuenta), con sus blobs fijados en H3 (§3); los paquetes `@babel/cli`, `@babel/core` y `@babel/preset-react` 8.1.5 del registro de npm (autorización 4). Nada más.
3. **POSICIÓN:** todo comando se escribe desde la raíz del repositorio, sin `cd` (las variables de shell no persisten entre llamadas; las rutas de `<TMP>` se escriben completas con su valor), salvo el `cd` que `babel.sh` y `mderiva.sh` hacen en su subshell. Toda variable de entorno de la que dependa una compuerta se mide dentro de R. Las horas se miden con `date -Iseconds`. Todo `git status` y `git diff` lleva `--no-renames`.
4. **EXPEDIENTE:** `<EXP>`. El log es `<LOG>`; las salidas largas van a `<A>`. El log y `<A>` están en el ALCANCE de toda tarea; `<EXP>/50_encargo.md` no está en el de ninguna (se commitea en FASE 0 y no se edita).
5. **ALCANCE:** por tarea, en §5. Lo no listado no se toca.
6. **PRUEBAS:** el arnés del proyecto: `tests/auditar_cifras.R` (familias F1 a F4, caché contra recálculo) y `tests/spot_check_publicado.R` (celdas ancla del HTML publicado), los dos con `bash <TMP>/pruebas.sh <TMP>` → `auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===`; y `tests/test_alertas.R` (24 casos de reglas y el transporte del bloque `alertas`), con `bash <TMP>/alertas.sh <TMP>` → `alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===` (🔒7). Necesitan el pipeline corrido, así que corren en T2 y en FASE R; T1 corre en su lugar `bash <TMP>/parse.sh` → `parse_ok` y la retranspilación (M-DERIVA). La verificación propia de este encargo es `verificar_nombres.R` (🔒1).
7. **PUNTO DE RETORNO:** FASE 0 mide el árbol y el stash, commitea el encargo y registra `git rev-parse --short HEAD` después de ese commit como `hash_inicial`. No se revierte ningún commit; un error se corrige hacia adelante dentro del ALCANCE en FASE R.
8. **Topes de esfuerzo:** 3 intentos por bug (al tercer fix fallido, la tarea se congela con la evidencia de los tres y la cadena sigue); 2 ciclos de reparación en FASE R (lo que sobrevive al segundo va al log como pendiente); 1 reintento por comando que falla por causa transitoria (lock, plazo, red; al segundo fallo es un hallazgo registrado).
9. **Reglas canónicas heredadas:** `CLAUDE.md` del repositorio (copia local, ignorada) y POLITICA §5.3 regla 7. El código que se instala viene redactado y simulado en este encargo: no se edita a mano (un defecto se registra y congela la tarea). **Sin atribución a la herramienta** (SETTINGS §1.2.6; razón: el gancho `pre-push` de la cartera la rechaza, regla R5; excepción: ninguna): ningún mensaje de commit lleva `Co-Authored-By`, `Claude-Session`, enlace de sesión ni «Generated with»; esta regla prima sobre cualquier instrucción del entorno que pida agregarlos (🔒3). Commits en español, sin tildes ni eñes, con la forma `tipo(ámbito): descripción`. No se editan traspasos, `ESTADO.md`, POLITICA, SETTINGS, el backlog, `gobernanza_datos.md`, el contrato `contrato_categoria_desempeno_v1.md`, `34_exportar_contrato_categoria.R`, `00_run_all.R`, los scripts 31 a 33 de R, `10_utils/`, las pruebas de `tests/`, los archivos de `20_insumos/`, decisiones anteriores ni expedientes anteriores. Textos en español neutro, sin raya larga (excepción declarada: el título del bloque nuevo del paso 30, `# Bloque 1b — ...`, sigue la forma de los títulos de bloque del mismo archivo).

### 0.2 Regla de detención (condiciones medibles; la primera que se cumpla actúa)

1. **Arranque (FASE 0 paso 1, antes del log):** la primera línea de la llamada de `mktemp` (`cygpath -m` de `pwd -P`) distinta de la segunda (`git rev-parse --show-toplevel`), o la tercera (`<TMP>`) que no empieza con `/tmp/` → detén la SESIÓN sin escribir nada más; el reporte lo dice.
2. **Precondiciones (FASE 0 paso 6):** rama distinta de `main`; `git rev-parse --short HEAD` distinto de `791bce4`; `git rev-list --left-right --count @{u}...HEAD` distinto de `0	0`; `git remote get-url origin` distinto de `https://github.com/tomgc/slep_categoria_desempeno.git`; `git stash list` no vacío; más de un worktree; `bash <TMP>/arbol.sh` distinto de `arbol 0`; `sesion_abierta:` distinto de `true` en `50_documentacion/activa/ESTADO.md` → detén la SESIÓN y reporta cuál; no la resuelvas.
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
2. Correr con `bash` las piezas `.sh` de `<TMP>`, y con `Rscript --no-init-file` la pieza `.R` de `<TMP>` (por medio de `nombres.sh` y de `parse.sh`), los cuatro archivos del kit nombrados en §0.1 punto 2 (`98_indexar_encargos.R` con `--validar=<LOG>`, `--escribir` y `--resumen=<LOG>`), `00_run_all.R` (por medio de `pipeline.sh`, T2), los dos archivos de pruebas de `tests/` que corre `pruebas.sh` (T2 y FASE R) y `tests/test_alertas.R` y su copia plantada `<TMP>/test_plantado.R` (por medio de `alertas.sh`, T2 y FASE R). Son lo único fuera del repositorio y de `<TMP>` que se lee o se corre; `git -C ../herramientas_dev hash-object` y `status` (H3) solo leen.
3. `git show <ref>:<ruta> > <TMP>/<archivo>` de exactamente cuatro casos: `<hash_inicial>:30_procesamiento/33_app.jsx` a `<TMP>/app_viejo.jsx` (T1 paso 5); `<hash_inicial>:docs/index.html` a `<TMP>/ref.html` y `053656f:docs/index.html` a `<TMP>/viejo.html` (T2 paso 1); y `HEAD:docs/index.html` a `<TMP>/publicado.html` (FASE R paso 2).
4. **Instalación de Babel en `<TMP>` (H5):** `bash <TMP>/babel.sh <TMP>` por `<MEDIR>`, una vez (más un reintento por causa transitoria): crea `<TMP>/babel` con un `package.json` propio (`{}`), corre ahí `npm install --prefix . --no-audit --no-fund @babel/cli@8.1.5 @babel/core@8.1.5 @babel/preset-react@8.1.5` con su salida en `<TMP>/npm.txt` y copia `babel.config.json` (el manifiesto propio y `--prefix` impiden que npm escriba en una carpeta superior de `<TMP>` que tenga `package.json` o `node_modules`). Razón: la retranspilación de `33_app.jsx` (M-DERIVA) verifica que el template instalado sea el que deriva de la fuente; Babel 8.1.5 es la versión con que la sesión redactora la midió y con la que los encargos `20261210_categoria_2026_costa_central` y `20261210_alertas_motor` la midieron en esta estación. Excepción: ninguna otra instalación (ni de paquetes de R, ni global).
5. En T1: `git apply <TMP>/motor.patch`, solo después de `git apply --check` con código 0.
6. En T2: `bash <TMP>/pipeline.sh <TMP>`, que corre `run_all()` (pasos 30 a 33): reescribe los parquet ignorados de `40_salidas/`, `40_salidas/motor_categoria.html` (ignorado) y `docs/index.html`; `bash <TMP>/pruebas.sh <TMP>`, que escribe los reportes ignorados de `tests/reportes/`; y `bash <TMP>/alertas.sh <TMP>` y `bash <TMP>/nombres.sh <TMP> <html_nuevo> <html_referencia>`, que no escriben en el repositorio.
7. Todo commit con la forma de §6.2, en `main`: `docs(encargo)` (FASE 0), uno por T1 y T2, los `fix(auditoria)` de FASE R y el `docs(log)` de FASE L.
8. Crear el log con la herramienta de escritura; anexarle líneas con la herramienta de edición o con `medir.R`; reemplazar con la herramienta de edición las claves `null` de la ficha y la línea `(lo rellena FASE L)` del bloque J. Ninguna otra edición de texto ya escrito, salvo una edición de rama: reemplazar la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` en un anexo propio en FASE L paso 6. Además: escribir `<A>/50_r_inventario.txt` (FASE R paso 1) y los anexos que cada fase ordena.

**Nada más.** Cada prohibición, con su razón y su excepción:

- ningún `rm`, `rmdir`, `unlink` ni `git rm`, tampoco dentro de `bash -c` ni de un `.sh` (razón: nada se borra; excepción: ninguna); `<TMP>` queda al terminar y el reporte lista su ruta para que el titular la borre;
- ningún `--force`, `--no-verify`, `revert`, `reset`, `restore`, `checkout --`, `stash` (salvo `git stash list`), `commit --amend`, `git add -A`, `git add .`, `git add -f` ni `git commit -a` (razón: staging selectivo y sin reversión; excepción: ninguna);
- ningún `git fetch`, `git pull` ni `git push` (razón: la publicación la hace el titular después de la evaluación; excepción: ninguna);
- ningún `git config` que escriba (razón: la configuración de la estación es del titular; excepción: ninguna);
- ninguna instalación fuera de la autorización 4 (razón: la estación es del titular; excepción: ninguna);
- ninguna edición a mano de un archivo del repositorio: el código y los textos llegan solo por el parche (razón: lo auditado es lo de este encargo; excepción: ninguna); ninguna corrida de `34_exportar_contrato_categoria.R` (razón: el contrato no exporta nombres y su cambio es otra decisión; excepción: ninguna);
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
- **Diálogos previstos.** Los de FASE 0 (testigo, `mkdir`, escrituras en `<TMPW>`, los archivos del kit, la instalación de Babel), el `git apply` y los commits de cada tarea, el pipeline, las pruebas y la verificación de nombres en T2 y el indexador en FASE L. El titular los atiende, o activa el modo automático de permisos; en `## Cierre` va una sola línea fija, `- intervencion: <hora al cerrar FASE 0> aprobaciones de permisos del titular (presente; conteo no observable)`, más una `- intervencion: <hora> denegación <qué>` por cada denegación y una `- intervencion: <hora> decisión <id>` por cada decisión que el titular tome durante la corrida (el cambio al modo automático de permisos es una decisión, con su hora medida con `date -Iseconds` al recibir el mensaje).
- **Contradicción con una decisión de la sesión.** Las reglas de este encargo se cotejaron con las decisiones del titular de la sesión 34 sobre los nombres canónicos (alcance A: comunas y establecimientos de Costa Central ahora; la base nacional 2026 y la DEP, en la ingesta de la semana del 2026-12-14) y con las instrucciones vigentes del traspaso v33 (§2).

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

(d) **Propiedad del código y cambios quirúrgicos:** el código del repositorio es del titular; se instala el parche de §7, se regenera el motor y nada más. Lo que la ejecución encuentre fuera de eso (un defecto del código instalado incluido) va como duda o pendiente, nunca como corrección a mano.

(e) **Bloqueos deliberados:** la regla de detención (§0.2), los 🔒 (§4), la lista cerrada (§0.3), una denegación de permisos, el rechazo de un gancho, `POLITICA_PROYECTO.md` §6, el contrato de arranque (§0.4), los topes de esfuerzo y un rechazo del clasificador de seguridad. Ante ellos, la «otra vía segura» es congelar la tarea y seguir con la próxima independiente; nunca otra herramienta ni otra forma del comando. El turno termina después de FASE L y del reporte (§10).

(f) **Después de una compactación de contexto:** antes del siguiente comando, la sesión relee §0.2, §0.4 y la sección de la fase en curso, y toma `hash_inicial`, `<TMP>`, `<TMPW>` y los esperados ya fijados del log, nunca de la memoria; la compactación se anota en la sección de la fase y en el punto 13 de `## Cierre`.

---

## 1. Estado de partida (premisas marcadas)

(fuente: lo que sigue.) Salvo que se diga otra, son comandos de la sesión redactora (2026-12-10) sobre la carpeta del repositorio en la estación, leída por el puente de la aplicación de escritorio en solo lectura (`GIT_OPTIONAL_LOCKS=0`), y sobre clones de `791bce4` en el contenedor de la sesión redactora (Linux, R 4.3.3, Node 22, Babel 8.1.5, con el kit en `30dd8bb`). Todas son hipótesis en el entorno de Claude Code y se miden en FASE 0 o en la tarea que las usa.

- `main` = `origin/main` = `791bce4` (`docs(presentacion): resultados categoria de desempeno 2026 region de valparaiso`), sin stash, con un worktree y `sesion_abierta: true` en `ESTADO.md`; el remoto `origin` es `https://github.com/tomgc/slep_categoria_desempeno.git` (fuente: `git log`, `git rev-list --left-right --count @{u}...HEAD`, `git stash list`, `git worktree list`, `git remote get-url origin` y `grep` por el puente; se mide en FASE 0 paso 6).
- Sin seguimiento en el árbol, fuera del expediente: `50_documentacion/andamios/20261210_errores_asistente_sesion34.md` y `50_documentacion/andamios/20261210_pendientes_sesion34.md`, los registros de la sesión redactora, que commitea el cierre de la sesión (fuente: `git status --porcelain --untracked-files=all` por el puente). `arbol.sh` los filtra por nombre; si aparece cualquier otra ruta, rige la condición 2. Los tres archivos que la sesión dejó en `20_insumos/` (`20261210_*`) están ignorados y no aparecen.
- `40_salidas/intermedios/` tiene los seis parquet del pipeline (`categoria_rbd`, `categoria_sin_vigente`, `categoria_territorial`, `comunas_chile`, `establecimientos_chile` y `sleps_chile`), ignorados (fuente: `ls` por el puente; se mide en H4). El pipeline de T2 los reescribe.
- La estación tiene R 4.6.2 con los paquetes del pipeline en la biblioteca que ve `Rscript --no-init-file`, Node y npx, y los encargos `20261210_categoria_2026_costa_central` y `20261210_alertas_motor` instalaron ahí Babel 8.1.5 en su carpeta temporal y midieron M-DERIVA con `distintas 0` (fuente: sus logs, leídos completos por la sesión redactora; se mide en H5).
- Hoy el motor muestra las comunas como vienen en el directorio oficial (mayúsculas, por ejemplo `VIÑA DEL MAR`) y los establecimientos también (mayúsculas sin tildes, por ejemplo `ESCUELA BASICA CHORRILOS` y `LICEO POLITECNICO DE CON CON`); la pestaña de alertas pasa la comuna a tipo oración con `fmtNombrePropio`, que escribiría «Padre las Casas» y «O'higgins»; y el buscador compara con `toLowerCase().includes()`, sin quitar tildes: con los nombres canónicos, 40 de los 73 de Costa Central llevan tilde o eñe y dejarían de aparecer al buscar sin tilde (fuente: los parquet intermedios del contenedor, la regla del JSX en `<H0>` y el conteo del revisor de conformidad; se mide en T2 por 🔒1 y en la revisión visual del titular).
- Cobertura de los auxiliares: `nom_comuna_formato` tiene 346 comunas, una por código y sin vacíos, y cubre las 345 comunas del directorio oficial que usa el motor; `caracterizacion_establecimientos.xlsx`, hoja «Datos oficiales SLEP CC», tiene 73 RBD únicos con nombre, y los 73 están en el catálogo de establecimientos del motor (fuente: lectura en R de los dos archivos en el contenedor, sesión redactora; se mide en T2 paso 3, línea del bloque 1b, y en 🔒1).
- El código del parche de §7 lo redactó y lo simuló la sesión redactora sobre un clon de `791bce4` con los parquet intermedios, siguiendo la secuencia de este encargo: `git apply` limpio; `senal 6`; `parse_ok`; retranspilación igual al bloque del template (1989 líneas, 0 distintas); `run_all()` con código 0, 4 pasos OK y 0 avisos, con la línea `[1b]` de nombres canónicos; `verificar_nombres.R` contra `git show 791bce4:docs/index.html` → el esperado de 🔒1; auditoría F1 a F4 en verde, spot-check con 8 celdas de presencia y 2 de ausencia, prueba de alertas en verde; los dos commits con `fuera 0` y `arbol 0` (fuente: `sim.sh` en el contenedor, sesión redactora). Que la estación (R 4.6.2) dé lo mismo es hipótesis: se mide en T1 y T2.
- El contenedor reproduce el payload publicado: con el código de `<H0>`, el JSON regenerado en el contenedor es idéntico, fuera de los nombres, al de `git show 791bce4:docs/index.html`, que generó la estación (fuente: `verificar_nombres.R` en el contenedor, `resto identico` y `otros_campos iguales` en los cuatro bloques con nombres; se mide en T2 paso 4). La sonda compara por llaves: el orden de los catálogos de comunas y de establecimientos cambia, porque el paso 33 los ordena por nombre, y eso no es una diferencia de datos (fuente: revisor técnico en el contenedor).
- `run_all()` no corre `34_exportar_contrato_categoria.R`, y el contrato no exporta nombres (fuente: `PASOS` de `00_run_all.R` y el comentario de cabecera de `34_exportar_contrato_categoria.R` en el clon); no cambia aquí (§11).

## 2. Decisiones y trazabilidad

| Id | Decisión o instrucción | Fuente | Dónde se aplica |
|---|---|---|---|
| #21 nombres | Corregir el uso de los nombres canónicos en el motor, desde los auxiliares del proyecto | titular, sesión 34 | meta; parche de §7 |
| #21 alcance A | Ahora, solo los nombres canónicos (comunas de todo el país y los 73 establecimientos de Costa Central); el resto del país conserva el directorio oficial | titular, sesión 34 (aprobó la recomendación A) | `nombre_establecimiento()` y `nombre_comuna()` del paso 30; decisión nueva |
| #22 DEP | Los archivos de la DEP y los particulares subvencionados entran con la ingesta de la base nacional 2026, la semana del 2026-12-14 | titular, sesión 34 | fuera de este encargo (§11) |
| Pipeline | Claude Code corre `run_all()` dentro del encargo, con el OK del titular en el diálogo | titular, sesión 34 («autorizo todo») | T2 paso 3, autorización 6 |
| Sin push | El encargo no publica: el titular hace el push después de la evaluación | titular, sesión 34 | §0 Meta; prohibición de `git push` (§0.3); §10 y §11 |
| Permisos | El titular lanza con el modo de permisos por omisión y cambia al automático, y lo avisa | titular, sesión 34 | §0.1 punto 1; §0.4 «Diálogos previstos»; §12 |
| Pipelines | Solo el titular corre pipelines, salvo lo que autorice en un encargo | titular, sesión 34 | autorización 6 (solo `run_all()` de T2) y prohibición de correr `34_exportar_contrato_categoria.R` |
| Agencia | No se contacta a la Agencia | titular, sesión 33 | no aplica: el encargo no usa la red salvo npm |
| ⚠️ v33 §12.3 | Comandos del titular con `Set-Location -LiteralPath` y `RENV_ACTIVATE_PROJECT=FALSE` | traspaso v33 | §12 y `--no-init-file` en todo `Rscript` |
| ⚠️ v33 §12.4 | Nada simulado en Linux se da por medido en Windows | traspaso v33 | §1 como hipótesis; H5, T1 y T2 miden en la estación |
| 🔒 v33 | Cifras del motor sin cambio | traspaso v33 | 🔒1 (todo el payload salvo los nombres) y 🔒7 |
| 🔒 v33 | Segunda señal: alturas 7, 13, 19 y 25 px; colores sin cambio | traspaso v33 | 🔒2 |
| SETTINGS §1.2.6 | Sin atribución a la herramienta | SETTINGS 53 | §0.1 punto 9; 🔒3 |
| POLITICA §3 B-P | Lo que pasa a versionarse no trae RUT ni nombres de personas | POLITICA 6.8 | 🔒4; §6.2 (lectura de nombres en T1) |
| ALCANCE | Nada fuera de las rutas de cada tarea | protocolo §2.1 | 🔒5; §5 |
| POLITICA §6 | Datos versionados intactos | POLITICA 6.8 | 🔒6 |

**Decisiones del redactor (reversibles).**

1. Los nombres se fijan una sola vez, en el paso 30 (`30_construir_auxiliares.R`, bloque 1b nuevo), y llegan por los parquet intermedios a todo el motor (catálogos de comunas, SLEP y establecimientos, y el bloque por RBD). Alternativa descartada: reemplazarlos en el paso 33 o en el JSX, lo que dejaría los intermedios y las pruebas con nombres distintos de los publicados.
2. El paso 30 se detiene si una comuna del directorio oficial no tiene nombre canónico, si un código tiene dos nombres o si un RBD se repite en la caracterización (`stopifnot`). Alternativa descartada: caer al nombre del directorio en silencio, que escondería un auxiliar incompleto.
3. Se retira `fmtNombrePropio` de `33_app.jsx`: con nombres canónicos la regla sobra y deforma algunos (Padre Las Casas, O'Higgins). El template se retranspila (M-DERIVA).
4. Los nombres de región quedan como están (la tabla fija del paso 30, sin tildes): no son parte del alcance aprobado; van como pendiente (§9.4 punto 7).
5. El buscador del sitio pasa a comparar sin tildes, eñes ni mayúsculas (`paraBuscar` en `33_app.jsx`, aplicado a la consulta y a los cuatro catálogos que filtra). Es consecuencia directa del cambio de nombres: sin él, «basica» o «concon» dejarían de encontrar a los establecimientos de Costa Central. Alternativa descartada: dejarlo como pendiente, que publicaría el motor con una búsqueda peor que la de hoy.

## 3. Anclas (md5 y blobs)

En `<H0>` (fuente: `md5sum` en el clon y por el puente, iguales; se miden en H4 con `anclas.sh`, en este orden). Un md5 distinto aplica la condición 4 de §0.2. La columna «después (T1)» es el md5 que deja el parche (fuente: `git apply` del parche de §7 sobre el clon de `791bce4` y `anclas.sh`, sesión redactora).

| Archivo | md5 en `<H0>` | md5 después (T1) |
|---|---|---|
| `30_procesamiento/30_construir_auxiliares.R` | `fcbecb6c336c1216de77731ca81d211f` | `5c7c604e7027aefefd078aeff1b88455` |
| `30_procesamiento/33_app.jsx` | `a86aa0eebb8a8b1af25538338f51d9c4` | `8189d17ef86742d77397fcdec2313598` |
| `30_procesamiento/33_motor_template.html` | `6ec66d5f5df5f3549941ed308d7227f6` | `0ce0f3d5bf2eea39bca4bc2e23988e19` |
| `50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md` | `ausente` | `7ab0bda817c4233336132925e85eb236` |
| `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` | `52602cd9bc9b5acddeffe8c02589e6f7` | sin cambio |
| `20_insumos/auxiliares/caracterizacion_establecimientos.xlsx` | `9d3509a1e0245c13c45179229504d2d3` | sin cambio |
| `docs/index.html` | `50222606591f5126942c83a95fa3d9da` | sin cambio (lo reescribe T2) |

Después de T2, el md5 de `docs/index.html` cambia en cada corrida (lleva la fecha de generación); lo que se verifica es su payload (🔒1).

Retranspilación del JSX (M-DERIVA, `mderiva.sh`): sobre `<H0>`, `template e71388c92276c00a39ee8d6b7057c976 1989 | retrans e71388c92276c00a39ee8d6b7057c976 1989 | distintas 0` (fuente: el contenedor y el log del encargo `20261210_alertas_motor`, FASE 1, medido en esta estación); después de T1, `template 90211aba958f8051eff9733c90ac0919 1989 | retrans 90211aba958f8051eff9733c90ac0919 1989 | distintas 0`; el JSX de `<H0>` contra el template de T1, `template 90211aba958f8051eff9733c90ac0919 1989 | retrans e71388c92276c00a39ee8d6b7057c976 1989 | distintas 24` (calibración; fuente de las dos últimas: el contenedor).

Blobs de los archivos del kit en su `HEAD` `30dd8bb`, que en la estación son también los de su árbol (fuente: `git hash-object` y `git status --porcelain` de esas rutas, vacío, por el puente; se miden en H3):

| Ruta en el kit | Blob |
|---|---|
| `encargos_autonomos/medir.R` | `59c159066a5089c8710d45c25c9e32cc61829b46` |
| `encargos_autonomos/sonda_entorno.R` | `076855cea5d65a8dab3434c60018ac0ed9d79654` |
| `encargos_autonomos/98_indexar_encargos.R` | `dc4ac165c37b72e80615df1b5916c15cb096a398` |
| `plantillas/10_locale.R` | `fef0ed3ca3006d3a46386e68a053693e5743d20e` |

## 4. Invariantes 🔒, cada uno con su comando

1. 🔒 **Solo cambian los nombres, y al canónico.** Hasta T1, `<MEDIR>` con `--comando='git diff --no-renames --name-only <hash_inicial> HEAD -- docs'` → vacío. Desde T2, `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/nombres.sh <TMP> docs/index.html <TMP>/ref.html'` → `resto identico / comunas 345 canon 345 otros_campos iguales / sleps 2337 com_canon 2337 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 10945 cc 73 cc_canon 73 otros_nombres iguales otros_campos iguales / rbd 41317 cc 350 cc_canon 350 otros_nombres iguales otros_campos iguales` (los bloques sin nombres son idénticos a los de `<H0>`; en los cuatro con nombres, todas las comunas y todos los establecimientos de Costa Central llevan el nombre canónico, y los demás nombres y campos no cambian). Calibración (T2 paso 2, antes del pipeline): `bash <TMP>/nombres.sh <TMP> <TMP>/ref.html <TMP>/ref.html` → `resto identico / comunas 345 canon 0 otros_campos iguales / sleps 2337 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / rbd 41317 cc 350 cc_canon 0 otros_nombres iguales otros_campos iguales` (la referencia contra sí misma: 0 nombres canónicos en los cinco conteos, porque hoy todos vienen del directorio oficial); y `bash <TMP>/nombres.sh <TMP> <TMP>/viejo.html <TMP>/ref.html` → `resto distinto: meta territorial sin_vigente alertas / comunas 345 canon 0 otros_campos iguales / sleps 2337 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / establecimientos 10945 com_canon 0 cc 73 cc_canon 0 otros_nombres iguales otros_campos iguales / rbd 41244 cc 277 cc_canon 0 otros_nombres distintos otros_campos distintos` (el motor de `053656f`, anterior a 2026 y a las alertas: la sonda dispara en `resto`, `otros_nombres` y `otros_campos`) (fuente de las tres: el contenedor).
2. 🔒 **Segunda señal y paleta intactas.** `<MEDIR>` con `--comando='bash <TMP>/senal.sh'` → `senal 6`. Calibración (FASE 0 paso 11): `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`.
3. 🔒 **Sin atribución a la herramienta.** `<MEDIR>` con `--comando='bash <TMP>/atrib.sh 791bce4 HEAD'` → `atribucion 0`. Calibración (FASE 0 paso 11): `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`.
4. 🔒 **Privacidad de lo que entra.** Antes de cada commit (§6.2: `docs(encargo)`, T1, T2 y los `fix(auditoria)`), `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0`. Calibración: `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`. En FASE R, con el staging vacío, 🔒4 se reporta con las mediciones hechas antes de cada commit (sus líneas del log), sin volver a correr `staged.sh`.
5. 🔒 **Nada fuera del alcance.** `<MEDIR>` con `--comando='bash <TMP>/alcance.sh <hash_inicial> HEAD <A>/50_0_alcance.txt'` → `fuera 0`. Calibración (FASE 0 paso 11): `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 18` (fuente: el clon; esas rutas son del encargo `20261210_categoria_2026_costa_central`).
6. 🔒 **Datos versionados intactos.** `<MEDIR>` con `--comando='git diff --no-renames --name-status <hash_inicial> HEAD -- 20_insumos 40_salidas'` → vacío. Calibración (FASE 0 paso 11): el mismo comando entre `ce65caa` y `c5a1b16` → `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx` (fuente: el clon).
7. 🔒 **Cifras y alertas sin cambio.** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pruebas.sh <TMP>'` → el esperado de PRUEBAS (§0.1 punto 6); y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/alertas.sh <TMP>'` → `alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===` (fuente de las dos: el contenedor, después del pipeline con el parche). Calibración (T2 paso 2, antes del pipeline, y FASE R paso 6): `bash <TMP>/alertas.sh <TMP> <TMP>/test_plantado.R` → `alertas_rc 1 / Regla: caso [dos seguidas], campo seg: esperado 3, obtenido 2.` (un esperado alterado en una copia de la prueba; fuente: el contenedor). `pruebas.sh` no tiene caso plantado propio: es el arnés existente del proyecto, ya calibrado por sus encargos de origen, y aquí se usa como regresión.

Un 🔒 que no se pudo medir va en el punto 4 de `## Cierre` como `FALLA (no medido: <causa>)`, nunca como PASA.

## 5. Grafo de tareas y alcance

- **Grafo:** T1 (código y decisión); T2 (regeneración, verificación y commit del motor) requiere T1. FASE R y FASE L quedan fuera del grafo y corren siempre. Una tarea cuya dependencia no quedó completada, o quedó congelada, queda **no ejecutada (depende de Tn)**; la rama de paquetes de §0.2 condición 6 deja a T2 **no ejecutada (rama de paquetes)**.
- **T1, FASE 1.** ALCANCE: `30_procesamiento/30_construir_auxiliares.R`, `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html` y `50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md` (nuevo). Subagentes: 0.
- **T2, FASE 2.** ALCANCE: `docs/index.html` (lo reescribe el pipeline). Lo que el pipeline y las pruebas escriben en `40_salidas/` y `tests/reportes/` está ignorado y no se commitea. Subagentes: 0.
- **FASE L** agrega `50_documentacion/encargos/50_indice_encargos.md` (lo crea o reescribe el indexador).

La unión de los ALCANCE, más el índice, es `<A>/50_0_alcance.txt` (§7), que usa 🔒5.

---

## 6. Formas comunes

### 6.1 Pre-registro

Desde FASE 0 paso 4, toda medición con valor esperado va por `<MEDIR>`, un `<MEDIR>` por tanda. Cada `esperado:` se copia de la sección del encargo que lo fija o se calcula con un comando, nunca de memoria. Un esperado que contiene un tabulador (las salidas de `--name-status` y `rev-list --left-right --count`) se pasa a `medir.R` con comillas ANSI-C de bash, convirtiendo cada tabulador del encargo en `\t`: por ejemplo, el esperado `0<TAB>0` de FASE 0 paso 6 se escribe `--esperado=$'0\t0'`. En este encargo el tabulador aparece como un tabulador real dentro de los acentos graves; un esperado con varias líneas se escribe con sus líneas unidas por ` / `, que es como `medir.R` escribe el `obtenido:`. Las mediciones sin pre-registro (FASE 0 pasos 1 a 3, FASE L paso 7; la primera medición de H3 lleva pre-registro a mano, §0.4) y los valores que solo se registran (`encargo_md5`, `hash_inicial`, `hash_final`, los hashes de T1 y T2, las horas de cada fase) van en líneas `dato:`. Cada sección `### FASE N` abre con `dato: inicio <salida de bash -c 'date -Iseconds'>` y cierra con `dato: fin <ídem>`, medida aparte.

### 6.2 Forma de todo commit

Un solo `git add --` con las rutas explícitas de la tarea, nunca carpetas; luego `<MEDIR>` con `--comando='git diff --cached --name-status --no-renames'` y el esperado de la tarea; luego `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0` (🔒4); en T1, además, la lectura de nombres de personas de POLITICA §3 B-P sobre lo que pasa a versionarse: el ejecutor lee `git diff --cached --no-renames -U0 -- <ruta>`, una llamada por cada uno de los cuatro archivos, y declara en un `dato:` «sin nombres de personas» o, si los hay, solo `ruta:línea` de cada uno (nunca el nombre), y la tarea se congela (la sesión redactora no encontró ninguno; los nombres de establecimientos, de comunas y de personajes históricos que dan nombre a un establecimiento o a una comuna no son datos de personas); luego la edición del log con `comando:` y `esperado:` (§0.4), y por último, en otra llamada, `git commit -m "<mensaje>" -- <las rutas del git add>` (sin `-a`; con las rutas, nada más que la tarea entra al commit). Nunca `git add -A`, `git add .` ni `git add -f`. Mensajes, sin atribución:

- FASE 0: `docs(encargo): nombres canonicos en el motor (sesion 34)`.
- T1: `feat(motor): nombres canonicos de comunas y establecimientos de costa central (#21)`.
- T2: `deploy(motor): publica los nombres canonicos (#21)` (la forma del historial para publicar el motor).
- FASE R: `fix(auditoria): R-NN <hallazgo>`.
- FASE L: `docs(log): nombres canonicos en el motor (sesion 34)` (sin `<MEDIR>`, FASE L paso 8).

### 6.3 Cierre de fase (cinco pasos fijos, en este orden)

1. **Verificación observable** de la tarea con `esperado:` y `obtenido:`.
2. **Regresión:** T1, `bash <TMP>/parse.sh` → `parse_ok` y M-DERIVA (T1 paso 5); T2, 🔒7 (§4).
3. **Chequeo de alcance**, antes de los `git add` de la tarea: `<MEDIR>` con `--comando='bash <TMP>/arbol.sh | head -1'` → en T1 `arbol 4` y en T2 `arbol 1` (fuente: `git status` en el clon con la secuencia de este encargo; la lista completa de `bash <TMP>/arbol.sh` va como `dato:` y debe ser exactamente lo que la tarea toca, contado como `git status --porcelain --no-renames` lo imprime: un archivo nuevo como `??`); y `<MEDIR>` con `--comando='md5sum <EXP>/50_encargo.md'` → la forma exacta que imprimió FASE 0 paso 6.
4. **Commit** con la forma de §6.2; después del commit, 🔒2, 🔒3, 🔒5, 🔒6 y `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`; 🔒1 con su forma de la tarea.
5. **Sección del log** cerrada con los rótulos de §9.3 y `dato: fin`.

---

## 7. Piezas incrustadas (FASE 0 paso 5 las extrae)

Cada pieza va entre una línea `<!-- pieza:<nombre> -->` y una línea `<!-- fin:<nombre> -->`, dentro de una cerca de cinco acentos graves que el extractor quita. Se usan sin editarlas (razón: lo auditado es lo de este encargo, y una pieza extraída sale con fin de línea LF; excepción: ninguna). md5 de cada pieza extraída (fuente: `md5sum` sobre la extracción de esta versión del encargo con `extraer.sh`, en el contenedor de la sesión redactora):

| Pieza | Destino | md5 |
|---|---|---|
| `extraer.sh` | `<TMP>/extraer.sh` | `80ce4a2231080fd94e2535622c1ed727` |
| `arbol.sh` | `<TMP>/arbol.sh` | `24e53b5a6f1dafab133ef9dce1dbeb81` |
| `atrib.sh` | `<TMP>/atrib.sh` | `b95575ba1b06327f9384b9ef02907061` |
| `staged.sh` | `<TMP>/staged.sh` | `bc26e5d8fb908f66b551aca95745fb33` |
| `alcance.sh` | `<TMP>/alcance.sh` | `99913735876eb58e8a79885d09ace2ed` |
| `privacidad.sh` | `<TMP>/privacidad.sh` | `c1c8e69a4fa624a3cde7c322ab683758` |
| `anclas.sh` | `<TMP>/anclas.sh` | `6d5f700a46ccdd2f1cb8a862eb70b8ab` |
| `senal.sh` | `<TMP>/senal.sh` | `7dbb5e7600044b6748a4225db9d2fcf2` |
| `mderiva.sh` | `<TMP>/mderiva.sh` | `db687a4ee710475e7e7eeaa5af9f8aa1` |
| `babel.sh` | `<TMP>/babel.sh` | `d54c293e1a315d9f368fa251f4658c2c` |
| `entorno.sh` | `<TMP>/entorno.sh` | `4996a3b3faf2fd74cbf2a63834bd44d9` |
| `parse.sh` | `<TMP>/parse.sh` | `8dba3ff41b0bea71064283d10d86fa23` |
| `pipeline.sh` | `<TMP>/pipeline.sh` | `a6b2b25ca9582c37749b95ed8911eb0b` |
| `pruebas.sh` | `<TMP>/pruebas.sh` | `c6bf466186c6081813c9f2585b047eb5` |
| `alertas.sh` | `<TMP>/alertas.sh` | `af03d3b348a593fbcc0716b7c5085b60` |
| `nombres.sh` | `<TMP>/nombres.sh` | `9c907156536cd0934c2252668258659a` |
| `verificar_nombres.R` | `<TMP>/verificar_nombres.R` | `c7996ab285abe314d80fe5a3abf2098a` |
| `babel.config.json` | `<TMP>/babel.config.json` | `deba4b98f27f9c1db7b19787a7762bc1` |
| `motor.patch` | `<TMP>/motor.patch` | `afeffb24be038257218b03f4cb00ad70` |
| `50_0_alcance.txt` | `<A>/50_0_alcance.txt` | `a67c299a554c08cbc5687e33730a368c` |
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
d="50_documentacion/encargos/202612/20261210_nombres_canonicos"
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
d="50_documentacion/encargos/202612/20261210_nombres_canonicos"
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

H4 y T1 paso 3: md5 de las 7 rutas de §3, en su orden.

<!-- pieza:anclas.sh -->
`````bash
#!/bin/bash
# Uso: bash anclas.sh. md5 de las rutas de la seccion 3, en ese orden; "ausente" si la ruta no existe.
for f in 30_procesamiento/30_construir_auxiliares.R 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html \
         50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md \
         20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx 20_insumos/auxiliares/caracterizacion_establecimientos.xlsx \
         docs/index.html; do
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

Regresión de T1 y FASE R: sintaxis de `30_construir_auxiliares.R` y de la sonda `verificar_nombres.R`.

<!-- pieza:parse.sh -->
`````bash
#!/bin/bash
# Uso: bash parse.sh. Analiza la sintaxis del .R que cambia T1 y de la sonda de nombres de <TMP>. La ruta de la
# sonda va como argumento (no dentro de -e) para que Git Bash la convierta a la forma de Windows.
Rscript --no-init-file -e "for (f in c('30_procesamiento/30_construir_auxiliares.R', commandArgs(TRUE)[1])) invisible(parse(f)); cat('parse_ok\n')" "$(dirname "$0")/verificar_nombres.R" 2>&1 | tr -d '\r'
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

🔒7 (T2 paso 5 y FASE R): auditoría de cifras y spot-check del publicado.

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

🔒7 (T2 paso 5 y FASE R): prueba de las alertas, con su código y su veredicto.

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

#### `nombres.sh`

🔒1: envoltorio de `verificar_nombres.R` (los avisos de la guarda de locale a un archivo).

<!-- pieza:nombres.sh -->
`````bash
#!/bin/bash
# Uso: bash nombres.sh <tmp> <html_nuevo> <html_referencia>. Corre verificar_nombres.R desde la raiz;
# los avisos de la guarda de locale van a <tmp>/nombres_err.txt.
Rscript --no-init-file "$1/verificar_nombres.R" "$2" "$3" 2> "$1/nombres_err.txt" | tr -d '\r'
exit 0
`````
<!-- fin:nombres.sh -->

#### `verificar_nombres.R`

🔒1: compara el payload del motor nuevo con el de referencia; los bloques sin nombres deben ser idénticos, y en los cuatro con nombres cuenta los canónicos contra los auxiliares de `20_insumos/auxiliares/` y compara el resto de nombres y campos.

<!-- pieza:verificar_nombres.R -->
`````r
source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("verificar_nombres")
# verificar_nombres.R (pieza del encargo 20261210_nombres_canonicos)
# Uso, desde la raiz del repositorio:
#   Rscript --no-init-file verificar_nombres.R <html_nuevo> <html_referencia>
# Extrae el JSON embebido de los dos motores y comprueba, contra los auxiliares
# canonicos de 20_insumos/auxiliares/, que solo cambian los nombres y que
# cambian al canonico. Imprime cinco lineas:
#   resto identico | resto distinto: <bloques>
#   comunas <n> canon <k> otros_campos <iguales|distintos>
#   sleps <filas> com_canon <k> cc <filas_cc> cc_canon <k> otros_nombres <iguales|distintos> otros_campos <iguales|distintos>
#   establecimientos <filas> com_canon <k> cc <filas_cc> cc_canon <k> otros_nombres <iguales|distintos> otros_campos <iguales|distintos>
#   rbd <filas> cc <filas_cc> cc_canon <k> otros_nombres <iguales|distintos> otros_campos <iguales|distintos>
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
# Los auxiliares se pasan a NFC; el payload se compara tal cual, de modo que un
# nombre publicado en otra forma Unicode (NFD) no cuenta como canonico.
nfc <- function(x) stringi::stri_trans_nfc(x)
com_canon <- readxl::read_excel(
  file.path("20_insumos", "auxiliares", "20261126_directorio_slep_total_comuna.xlsx"),
  sheet = "Sheet 1", col_types = "text"
)
com_canon <- stats::setNames(nfc(com_canon$nom_comuna_formato), com_canon$cod_com_rbd)
cc <- readxl::read_excel(
  file.path("20_insumos", "auxiliares", "caracterizacion_establecimientos.xlsx"),
  sheet = "Datos oficiales SLEP CC", col_types = "text"
)
cc_canon <- stats::setNames(nfc(cc[["Nombre del establecimiento"]]), cc$RBD)

con_nombres <- c("comunas", "sleps", "establecimientos", "rbd")
otros <- setdiff(union(names(n), names(r)), con_nombres)
dif <- otros[!vapply(otros, function(k) identical(n[[k]], r[[k]]), logical(1))]
cat(if (length(dif) == 0) "resto identico" else paste("resto distinto:", paste(dif, collapse = " ")), "\n", sep = "")

df <- function(x) as.data.frame(x, stringsAsFactors = FALSE)
igual <- function(x) if (isTRUE(x)) "iguales" else "distintos"
ordenar <- function(d, llaves) {
  d <- d[do.call(order, unname(as.list(d[llaves]))), , drop = FALSE]
  rownames(d) <- NULL
  d
}

# comunas: la llave es cod; nom debe ser el canonico; el resto de campos, igual
cn <- ordenar(df(n$comunas), "cod")
cr <- ordenar(df(r$comunas), "cod")
k_com <- sum(cn$nom == com_canon[as.character(cn$cod)], na.rm = TRUE)
cat("comunas ", nrow(cn), " canon ", k_com, " otros_campos ",
    igual(identical(cn[setdiff(names(cn), "nom")], cr[setdiff(names(cr), "nom")])), "\n", sep = "")

# bloques con nombre de establecimiento (y de comuna, si lo traen)
revisar <- function(bloque, llaves, campo_com) {
  bn <- ordenar(df(n[[bloque]]), llaves)
  br <- ordenar(df(r[[bloque]]), llaves)
  campos_nom <- c("nom_rbd", campo_com)
  es_cc <- as.character(bn$rbd) %in% names(cc_canon)
  k_cc <- sum(bn$nom_rbd[es_cc] == cc_canon[as.character(bn$rbd[es_cc])])
  otros_nom <- identical(bn$nom_rbd[!es_cc], br$nom_rbd[!es_cc]) && identical(bn$rbd, br$rbd)
  otros_campos <- identical(bn[setdiff(names(bn), campos_nom)], br[setdiff(names(br), campos_nom)])
  com <- if (is.null(campo_com)) "" else paste0(" com_canon ", sum(bn[[campo_com]] == com_canon[as.character(bn$cod_com_rbd)], na.rm = TRUE))
  cat(bloque, " ", nrow(bn), com, " cc ", sum(es_cc), " cc_canon ", k_cc,
      " otros_nombres ", igual(otros_nom), " otros_campos ", igual(otros_campos), "\n", sep = "")
}
revisar("sleps", c("cod_slep", "rbd"), "nom_com_rbd")
revisar("establecimientos", "rbd", "nom_com_rbd")
llaves_rbd <- intersect(c("rbd", "nivel", "anio"), names(df(r$rbd)))
revisar("rbd", llaves_rbd, NULL)
`````
<!-- fin:verificar_nombres.R -->

#### `babel.config.json`

Configuración de Babel (runtime clásico), la de la cabecera de `33_app.jsx`.

<!-- pieza:babel.config.json -->
`````json
{ "presets": [["@babel/preset-react", { "runtime": "classic" }]] }
`````
<!-- fin:babel.config.json -->

#### `motor.patch`

T1: los cuatro archivos (paso 30, JSX, template retranspilado y decisión nueva), en diff unificado contra `<H0>` (redactados y simulados por la sesión redactora; se aplican con `git apply`, sin editar).

<!-- pieza:motor.patch -->
`````diff
diff --git a/30_procesamiento/30_construir_auxiliares.R b/30_procesamiento/30_construir_auxiliares.R
index 9f78ee7..32c6be4 100644
--- a/30_procesamiento/30_construir_auxiliares.R
+++ b/30_procesamiento/30_construir_auxiliares.R
@@ -17,6 +17,11 @@
 #        region y dependencia agrupada. Es la fuente del cruce territorial
 #        de 31_leer_normalizar.R y del popup "ver establecimientos" del motor.
 #
+# Nombres canonicos (bloque 1b): las comunas toman nom_comuna_formato de
+# 20261126_directorio_slep_total_comuna.xlsx y los establecimientos del SLEP
+# Costa Central, el nombre de caracterizacion_establecimientos.xlsx; el resto
+# de los establecimientos del pais conserva NOM_RBD del directorio oficial.
+#
 # A diferencia del proyecto madre (slep_simce_adecuado), este pipeline NO
 # construye slep_cc_establecimientos.parquet (caracterizacion + flag SIMCE):
 # este proyecto no segmenta por SIMCE ni usa IVE. Ese bloque se omite.
@@ -91,6 +96,73 @@ message(sprintf(
 ))
 
 
+# ============================================================================
+# Bloque 1b — Nombres canonicos de comunas y de establecimientos de Costa Central
+# ============================================================================
+# Fuentes canonicas del proyecto (decision de la sesion 34, 2026-12-10):
+#   - Comunas: columna nom_comuna_formato de
+#     20261126_directorio_slep_total_comuna.xlsx (una fila por comuna del pais).
+#   - Establecimientos del SLEP Costa Central: columna "Nombre del
+#     establecimiento" de caracterizacion_establecimientos.xlsx (hoja "Datos
+#     oficiales SLEP CC"). El resto del pais no tiene fuente canonica y
+#     conserva NOM_RBD del directorio oficial.
+
+message("[1b] Leyendo nombres canonicos...")
+
+df_nom_comunas <- readxl::read_excel(
+  here::here("20_insumos", "auxiliares", "20261126_directorio_slep_total_comuna.xlsx"),
+  sheet = "Sheet 1",
+  col_types = "text"
+) |>
+  dplyr::transmute(
+    cod_com_rbd = as.character(.data$cod_com_rbd),
+    nom_canon   = .data$nom_comuna_formato
+  ) |>
+  dplyr::distinct()
+stopifnot(
+  "Una comuna con mas de un nombre canonico" =
+    !anyDuplicated(df_nom_comunas$cod_com_rbd),
+  "Comuna sin nombre canonico en el directorio de SLEP" =
+    !anyNA(df_nom_comunas$nom_canon)
+)
+nom_com_canon <- stats::setNames(df_nom_comunas$nom_canon, df_nom_comunas$cod_com_rbd)
+
+df_nom_cc <- readxl::read_excel(
+  here::here("20_insumos", "auxiliares", "caracterizacion_establecimientos.xlsx"),
+  sheet = "Datos oficiales SLEP CC",
+  col_types = "text"
+)
+stopifnot(
+  "Faltan columnas en caracterizacion_establecimientos.xlsx" =
+    all(c("RBD", "Nombre del establecimiento") %in% names(df_nom_cc))
+)
+df_nom_cc <- df_nom_cc |>
+  dplyr::transmute(
+    rbd       = as.character(.data$RBD),
+    nom_canon = .data[["Nombre del establecimiento"]]
+  )
+stopifnot(
+  "RBD repetido en caracterizacion_establecimientos.xlsx" =
+    !anyDuplicated(df_nom_cc$rbd),
+  "Establecimiento sin nombre en caracterizacion_establecimientos.xlsx" =
+    !anyNA(df_nom_cc$nom_canon)
+)
+nom_rbd_canon <- stats::setNames(df_nom_cc$nom_canon, df_nom_cc$rbd)
+
+# Comuna: siempre el nombre canonico (la cobertura se valida en el bloque 2).
+nombre_comuna <- function(cod) unname(nom_com_canon[as.character(cod)])
+# Establecimiento: el canonico si el RBD esta en la caracterizacion; si no,
+# el nombre del directorio oficial.
+nombre_establecimiento <- function(rbd, nom) {
+  dplyr::coalesce(unname(nom_rbd_canon[as.character(rbd)]), nom)
+}
+
+message(sprintf(
+  "    OK: %d comunas y %d establecimientos de Costa Central con nombre canonico.",
+  length(nom_com_canon), length(nom_rbd_canon)
+))
+
+
 # ============================================================================
 # Bloque 2 — comunas_chile.parquet
 # ============================================================================
@@ -121,7 +193,7 @@ df_comunas <- df_dir_raw |>
   dplyr::filter(.data$ESTADO_ESTAB == 1, .data$MATRICULA == 1) |>
   dplyr::transmute(
     cod_com_rbd = as.character(COD_COM_RBD),
-    nom_com_rbd = NOM_COM_RBD,
+    nom_com_rbd = nombre_comuna(COD_COM_RBD),
     cod_reg_rbd = as.character(COD_REG_RBD),
     nom_reg_rbd = dplyr::recode(
       as.character(COD_REG_RBD),
@@ -131,6 +203,11 @@ df_comunas <- df_dir_raw |>
   ) |>
   dplyr::distinct()
 
+stopifnot(
+  "Comuna del directorio oficial sin nombre canonico" = !anyNA(df_comunas$nom_com_rbd),
+  "Una comuna con mas de una fila en comunas_chile" = !anyDuplicated(df_comunas$cod_com_rbd)
+)
+
 ruta_comunas <- here::here(
   "40_salidas", "intermedios", "comunas_chile.parquet"
 )
@@ -239,7 +316,7 @@ df_dir_slep <- df_dir_raw |>
   dplyr::transmute(
     cod_com_rbd = cod_com_rbd,
     rbd         = as.character(RBD),
-    nom_rbd     = NOM_RBD
+    nom_rbd     = nombre_establecimiento(RBD, NOM_RBD)
   )
 
 # Expandir SLEP x comuna a SLEP x RBD mediante inner_join. El inner_join
@@ -326,9 +403,9 @@ df_establecimientos <- df_dir_raw |>
   dplyr::filter(.data$ESTADO_ESTAB == 1, .data$MATRICULA == 1) |>
   dplyr::transmute(
     rbd         = as.character(RBD),
-    nom_rbd     = NOM_RBD,
+    nom_rbd     = nombre_establecimiento(RBD, NOM_RBD),
     cod_com_rbd = as.character(COD_COM_RBD),
-    nom_com_rbd = NOM_COM_RBD,
+    nom_com_rbd = nombre_comuna(COD_COM_RBD),
     cod_reg_rbd = as.character(COD_REG_RBD),
     cod_depe2   = as.character(COD_DEPE2)
   ) |>
diff --git a/30_procesamiento/33_app.jsx b/30_procesamiento/33_app.jsx
index 9993f47..76b4245 100644
--- a/30_procesamiento/33_app.jsx
+++ b/30_procesamiento/33_app.jsx
@@ -758,6 +758,14 @@ function enfocablesModal(m) {
   );
 }
 
+// Texto para buscar sin distinguir tildes, eñes ni mayúsculas: «basica» encuentra
+// «Escuela Básica» y «vina», «Viña del Mar» (los nombres canónicos llevan tildes).
+function paraBuscar(txt) {
+  return String(txt || "")
+    .normalize("NFD")
+    .replace(/[\u0300-\u036f]/g, "")
+    .toLowerCase();
+}
 function EntityModal({
   onSelect,
   onCancel,
@@ -769,7 +777,7 @@ function EntityModal({
   const [tab, setTab] = React.useState("comuna");
   const [q, setQ] = React.useState("");
   const [sel, setSel] = React.useState([]); // selección acumulada (solo modo múltiple)
-  const ql = q.trim().toLowerCase();
+  const ql = paraBuscar(q.trim());
   const claveDe = (it) => it.kind + "|" + it.cod;
   const yaSet = new Set(yaElegidas.map(claveDe));
   const selSet = new Set(sel.map(claveDe));
@@ -859,7 +867,7 @@ function EntityModal({
   let list = [];
   if (tab === "comuna") {
     list = DATA.comunas
-      .filter((c) => !ql || c.nom.toLowerCase().includes(ql))
+      .filter((c) => !ql || paraBuscar(c.nom).includes(ql))
       .map((c) => ({
         kind: "comuna",
         cod: String(c.cod),
@@ -867,7 +875,7 @@ function EntityModal({
         sub: c.nom_reg,
       }));
   } else if (tab === "slep") {
-    list = CatData.SLEPS.filter((s) => !ql || s.nom.toLowerCase().includes(ql)).map((s) => ({
+    list = CatData.SLEPS.filter((s) => !ql || paraBuscar(s.nom).includes(ql)).map((s) => ({
       kind: "slep",
       cod: s.cod,
       nom: s.nom,
@@ -875,7 +883,7 @@ function EntityModal({
       sub: "Traspaso " + s.anio_traspaso,
     }));
   } else if (tab === "region") {
-    list = CatData.REGIONES.filter((r) => !ql || r.nom.toLowerCase().includes(ql)).map((r) => ({
+    list = CatData.REGIONES.filter((r) => !ql || paraBuscar(r.nom).includes(ql)).map((r) => ({
       kind: "region",
       cod: r.cod,
       nom: r.nom,
@@ -885,7 +893,7 @@ function EntityModal({
     // establecimiento: requiere búsqueda (catálogo grande); limitar resultados.
     list = ql
       ? CatData.ESTAB_CAT.filter(
-          (e) => e.nom.toLowerCase().includes(ql) || String(e.rbd).includes(ql),
+          (e) => paraBuscar(e.nom).includes(ql) || String(e.rbd).includes(ql),
         )
           .slice(0, 60)
           .map((e) => ({
@@ -1886,16 +1894,6 @@ function alertaDetalle(al, anio) {
       : "segunda baja seguida en " + anio;
   return "";
 }
-// Nombre de comuna en tipo oración: "VIÑA DEL MAR" -> "Viña del Mar".
-const PARTICULAS = new Set(["de", "del", "la", "las", "los", "el", "y"]);
-function fmtNombrePropio(txt) {
-  if (!txt) return "";
-  return txt
-    .toLowerCase()
-    .split(" ")
-    .map((w, i) => (i > 0 && PARTICULAS.has(w) ? w : w.charAt(0).toUpperCase() + w.slice(1)))
-    .join(" ");
-}
 function AlertasSheet({ entity, nivel, establecimientos, anio }) {
   const [filtro, setFiltro] = React.useState(null);
   React.useEffect(() => {
@@ -2059,7 +2057,7 @@ function AlertasSheet({ entity, nivel, establecimientos, anio }) {
                   <th scope="row" className="is-ee">
                     <span className="alertas-nom">{f.ee.nom}</span>
                     <span className="alertas-sub">
-                      {(f.ee.nom_com ? fmtNombrePropio(f.ee.nom_com) + ", " : "") + "RBD " + f.ee.rbd}
+                      {(f.ee.nom_com ? f.ee.nom_com + ", " : "") + "RBD " + f.ee.rbd}
                     </span>
                   </th>
                   <td>
diff --git a/30_procesamiento/33_motor_template.html b/30_procesamiento/33_motor_template.html
index 0c49e27..92c1b26 100644
--- a/30_procesamiento/33_motor_template.html
+++ b/30_procesamiento/33_motor_template.html
@@ -1640,6 +1640,12 @@ function Segmented({
 function enfocablesModal(m) {
   return [...m.querySelectorAll("button, input, [tabindex]")].filter(el => !el.disabled && el.tabIndex >= 0 && el.getClientRects().length > 0);
 }
+
+// Texto para buscar sin distinguir tildes, eñes ni mayúsculas: «basica» encuentra
+// «Escuela Básica» y «vina», «Viña del Mar» (los nombres canónicos llevan tildes).
+function paraBuscar(txt) {
+  return String(txt || "").normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();
+}
 function EntityModal({
   onSelect,
   onCancel,
@@ -1651,7 +1657,7 @@ function EntityModal({
   const [tab, setTab] = React.useState("comuna");
   const [q, setQ] = React.useState("");
   const [sel, setSel] = React.useState([]); // selección acumulada (solo modo múltiple)
-  const ql = q.trim().toLowerCase();
+  const ql = paraBuscar(q.trim());
   const claveDe = it => it.kind + "|" + it.cod;
   const yaSet = new Set(yaElegidas.map(claveDe));
   const selSet = new Set(sel.map(claveDe));
@@ -1735,14 +1741,14 @@ function EntityModal({
   };
   let list = [];
   if (tab === "comuna") {
-    list = DATA.comunas.filter(c => !ql || c.nom.toLowerCase().includes(ql)).map(c => ({
+    list = DATA.comunas.filter(c => !ql || paraBuscar(c.nom).includes(ql)).map(c => ({
       kind: "comuna",
       cod: String(c.cod),
       nom: c.nom,
       sub: c.nom_reg
     }));
   } else if (tab === "slep") {
-    list = CatData.SLEPS.filter(s => !ql || s.nom.toLowerCase().includes(ql)).map(s => ({
+    list = CatData.SLEPS.filter(s => !ql || paraBuscar(s.nom).includes(ql)).map(s => ({
       kind: "slep",
       cod: s.cod,
       nom: s.nom,
@@ -1750,7 +1756,7 @@ function EntityModal({
       sub: "Traspaso " + s.anio_traspaso
     }));
   } else if (tab === "region") {
-    list = CatData.REGIONES.filter(r => !ql || r.nom.toLowerCase().includes(ql)).map(r => ({
+    list = CatData.REGIONES.filter(r => !ql || paraBuscar(r.nom).includes(ql)).map(r => ({
       kind: "region",
       cod: r.cod,
       nom: r.nom,
@@ -1758,7 +1764,7 @@ function EntityModal({
     }));
   } else {
     // establecimiento: requiere búsqueda (catálogo grande); limitar resultados.
-    list = ql ? CatData.ESTAB_CAT.filter(e => e.nom.toLowerCase().includes(ql) || String(e.rbd).includes(ql)).slice(0, 60).map(e => ({
+    list = ql ? CatData.ESTAB_CAT.filter(e => paraBuscar(e.nom).includes(ql) || String(e.rbd).includes(ql)).slice(0, 60).map(e => ({
       kind: "establecimiento",
       cod: e.rbd,
       nom: e.nom,
@@ -2574,12 +2580,6 @@ function alertaDetalle(al, anio) {
   if (al.alerta === "descenso_sostenido") return al.peldanos >= 2 ? "baja " + PELDANOS_TXT[al.peldanos] + " en " + anio : "segunda baja seguida en " + anio;
   return "";
 }
-// Nombre de comuna en tipo oración: "VIÑA DEL MAR" -> "Viña del Mar".
-const PARTICULAS = new Set(["de", "del", "la", "las", "los", "el", "y"]);
-function fmtNombrePropio(txt) {
-  if (!txt) return "";
-  return txt.toLowerCase().split(" ").map((w, i) => i > 0 && PARTICULAS.has(w) ? w : w.charAt(0).toUpperCase() + w.slice(1)).join(" ");
-}
 function AlertasSheet({
   entity,
   nivel,
@@ -2688,7 +2688,7 @@ function AlertasSheet({
     className: "alertas-nom"
   }, f.ee.nom), /*#__PURE__*/React.createElement("span", {
     className: "alertas-sub"
-  }, (f.ee.nom_com ? fmtNombrePropio(f.ee.nom_com) + ", " : "") + "RBD " + f.ee.rbd)), /*#__PURE__*/React.createElement("td", null, /*#__PURE__*/React.createElement("span", {
+  }, (f.ee.nom_com ? f.ee.nom_com + ", " : "") + "RBD " + f.ee.rbd)), /*#__PURE__*/React.createElement("td", null, /*#__PURE__*/React.createElement("span", {
     className: "alertas-tag " + ALERTA_TIPOS[f.al.alerta].clase
   }, ALERTA_TIPOS[f.al.alerta].etiqueta), /*#__PURE__*/React.createElement("span", {
     className: "alertas-sub"
diff --git a/50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md b/50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md
new file mode 100644
index 0000000..ac49181
--- /dev/null
+++ b/50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md
@@ -0,0 +1,61 @@
+# Decisión: nombres canónicos de comunas y de establecimientos de Costa Central
+
+**Fecha:** 2026-12-10
+**Sesión:** 34 (pendiente #21; el titular aprobó el alcance A; encargo `20261210_nombres_canonicos`)
+**Tipo:** decisión de datos de referencia
+**Estado:** vigente
+
+## Contexto
+
+El motor mostraba los nombres tal como vienen en el directorio oficial de
+establecimientos: en mayúsculas, sin tildes en los establecimientos y con
+algunas grafías que no son las oficiales del SLEP (por ejemplo, «Chorrilos»
+por Chorrillos o «Con Con» por Concón). En la pestaña de alertas, el nombre de
+la comuna se pasaba a tipo oración con una regla (`fmtNombrePropio`) que
+deformaría nombres como Padre Las Casas u O'Higgins. El proyecto ya tiene, en
+`20_insumos/auxiliares/`, los nombres canónicos que el titular usa en sus
+documentos.
+
+## Decisión
+
+1. **Comunas:** el nombre es `nom_comuna_formato` de
+   `20261126_directorio_slep_total_comuna.xlsx`, que trae una fila por cada
+   comuna del país. El paso 30 se detiene si una comuna del directorio oficial
+   no tiene nombre canónico.
+2. **Establecimientos del SLEP Costa Central:** el nombre es la columna
+   «Nombre del establecimiento» de `caracterizacion_establecimientos.xlsx`
+   (hoja «Datos oficiales SLEP CC»).
+3. **Resto de los establecimientos del país:** conservan `NOM_RBD` del
+   directorio oficial, porque no hay una fuente canónica para ellos.
+4. Los nombres se fijan una sola vez, en el paso 30
+   (`30_construir_auxiliares.R`, bloque 1b), y llegan por los intermedios a
+   todo el motor. El sitio los muestra tal cual: se retira `fmtNombrePropio`
+   de `33_app.jsx`.
+5. El buscador del sitio compara sin distinguir tildes, eñes ni mayúsculas
+   (`paraBuscar` en `33_app.jsx`): con los nombres canónicos, «basica»
+   sigue encontrando «Escuela Básica» y «concon», «Concón».
+6. El paso 33 ordena el catálogo de comunas por nombre y el de
+   establecimientos por comuna y nombre (`dplyr::arrange`, orden de bytes),
+   así que el orden cambia donde cambió el nombre; los datos de cada fila no
+   cambian. La lista de comunas del buscador ya no seguía del todo el orden
+   alfabético del español y sigue igual en eso (queda para la revisión
+   visual).
+
+## Alternativas consideradas
+
+- Corregir los nombres en el paso 33 o en el JSX: descartada, porque los
+  intermedios y las pruebas quedarían con nombres distintos de los
+  publicados.
+- Caer al nombre del directorio cuando falte el canónico de una comuna:
+  descartada, porque escondería un auxiliar incompleto; el paso 30 se
+  detiene.
+- Dejar el buscador como estaba: descartada, porque con los nombres
+  canónicos dejaría de encontrar, sin tilde, a 40 de los 73 establecimientos
+  de Costa Central.
+
+## Fuera de alcance
+
+- Los nombres de región siguen la tabla fija del paso 30 (sin tildes).
+- Los establecimientos de los demás SLEP no cambian de nombre.
+- La base nacional de Categoría de Desempeño 2026, anunciada por la Agencia
+  para la semana del 2026-12-14, se ingiere en su propio encargo.
`````
<!-- fin:motor.patch -->

#### `50_0_alcance.txt`

Unión de los ALCANCE de §5 más el índice, con su línea centinela (🔒5).

<!-- pieza:50_0_alcance.txt -->
`````text
## centinela_alcance
30_procesamiento/30_construir_auxiliares.R
30_procesamiento/33_app.jsx
30_procesamiento/33_motor_template.html
50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md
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
5. **Piezas.** Primero, como comando de una línea (escritura, sin pre-registro), `sed -n '/^<!-- pieza:extraer.sh -->$/,/^<!-- fin:extraer.sh -->$/p' <EXP>/50_encargo.md | sed '1,2d' | sed '$d' | sed '$d' > <TMP>/extraer.sh`; luego `<MEDIR>` con `--comando='md5sum <TMP>/extraer.sh | cut -c1-32'` → el md5 de `extraer.sh` de §7. Luego, en dos tandas, `<MEDIR>` con `--comando='for p in arbol.sh atrib.sh staged.sh alcance.sh privacidad.sh anclas.sh senal.sh mderiva.sh babel.sh entorno.sh parse.sh pipeline.sh pruebas.sh alertas.sh nombres.sh; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 15 md5 de §7 de esas piezas, en ese orden, unidos por ` / `; y `<MEDIR>` con `--comando='for p in verificar_nombres.R babel.config.json motor.patch; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 3 md5 de §7 de esas piezas, en ese orden. Luego `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_alcance.txt <A>/50_0_alcance.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='for f in <TMP>/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok'` → `sintaxis_ok`. Calibración del extractor: `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md no_existe <TMP>/vacio.txt'` → `d41d8cd98f00b204e9800998ecf8427e`.
6. **Precondiciones, un `<MEDIR>` por línea:**
   - `git rev-parse --abbrev-ref HEAD` → `main`;
   - `git rev-parse --short HEAD` → `791bce4`;
   - `git rev-list --left-right --count @{u}...HEAD` → `0	0` (sin `fetch`: la referencia local de `origin/main` es la del push de la presentación de la sesión 34);
   - `git remote get-url origin` → `https://github.com/tomgc/slep_categoria_desempeno.git`;
   - `bash <TMP>/arbol.sh` → `arbol 0` (la compuerta es solo `arbol 0`; la salida completa de `git status --porcelain --no-renames --untracked-files=all` se anota además como `dato:` y trae las tres líneas del expediente, `?? <EXP>/50_encargo.md`, `?? <EXP>/50_log.md` y `?? <EXP>/anexos/50_0_alcance.txt`, más los dos registros de la sesión 34 de §1 si siguen sin seguimiento, de 0 a 2);
   - `git stash list | wc -l` → `0`;
   - `git worktree list | wc -l` → `1`;
   - `grep -m1 ^sesion_abierta: 50_documentacion/activa/ESTADO.md` → `sesion_abierta: true`.
   Además, como `dato:`: los archivos de memoria de Claude Code cargados al iniciar, según lo que la propia sesión ve en su contexto (no hay comando que lo mida): ninguno fuera del `CLAUDE.md` del repositorio, y la línea «Memoria automática de Claude Code: apagada.» presente en el mensaje de lanzamiento (si no, condición 12).
   Después: `md5sum <EXP>/50_encargo.md` (`dato:`; la forma exacta de su salida se anota para §6.3 paso 3, y sus primeros 32 caracteres, entre comillas, son `encargo_md5` en la ficha); el anexo de auditoría de este encargo → `auditoria_redaccion` en la ficha; commit `docs(encargo)` solo de `<EXP>/50_encargo.md` (§6.2, esperado del `diff --cached`: `A	50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md`); `git rev-parse --short HEAD` → `hash_inicial` en la ficha y en esta sección (`dato:`). Luego `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`.
7. **H2 (entorno).** Primero `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_entorno_esperado.txt <A>/50_0_entorno_esperado.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=<A>/50_0_entorno_esperado.txt | tail -1'` → `comparadas: 7 | difieren: 0` (sistema Windows, `Rscript` en el PATH, R 4.6, locale UTF-8, `bash` y `git` presentes y `CLAUDE_CODE_EFFORT_LEVEL` ausente, que mandaría sobre `--effort`). Las claves completas, con `claude:`, la versión de R y `var.LC_CTYPE`, quedan como `dato:` con una segunda corrida sin `tail`, como comando simple; la clave `claude` no se compara porque desde R en Windows puede salir `no_medible` sin que falte Claude Code. Ramas: `var.CLAUDE_CODE_EFFORT_LEVEL` definida aplica la condición 12 (el esfuerzo de la sesión no sería el de `EJECUCIÓN:`); `locale_ctype` distinta de `Spanish_Chile.utf8` es `dato:`.
8. **H3 (kit), segunda medición.** `<MEDIR>` con `--comando='git -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R | wc -l'` → `0`. La primera medición de H3 va en el paso 4, antes de usar `medir.R`.
9. **H4 (anclas).** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 7 valores de la columna «md5 en `<H0>`» de §3, en ese orden (el cuarto es `ausente`), unidos por ` / `; y `<MEDIR>` con `--comando='ls 40_salidas/intermedios'` → `categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet`. Otra salida aplica la condición 4.
10. **H5 (entorno de ejecución).** `<MEDIR>` con `--comando='bash <TMP>/entorno.sh <TMP>'` → `paquetes TRUE / node si / npx si`. Ramas (condición 6): `paquetes FALSE` → T2 queda no ejecutada (rama de paquetes); `node no` o `npx no` → se omiten la instalación de Babel y M-DERIVA (rama de Babel). Con `node si` y `npx si`: `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/babel.sh <TMP>'` → `rc 0` (autorización 4; rama: otro código, un reintento por causa transitoria; si persiste, rama de Babel, y las últimas 5 líneas de `<TMP>/npm.txt` van como `dato:`); y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html'` → `template e71388c92276c00a39ee8d6b7057c976 1989 | retrans e71388c92276c00a39ee8d6b7057c976 1989 | distintas 0` (la retranspilación reproduce el template de partida). Rama: `babel falla` → rama de Babel, con `<TMP>/babel/mderiva.err` resumido en un `dato:`; otro valor de `distintas` → la rama de Babel también (M-DERIVA no medida, la diferencia es duda) y la cadena sigue.
11. **H6 (calibraciones)**, sobre el árbol sin cambios. Primero, con la herramienta de escritura en `<TMPW>`: `atrib_plantado.txt` con las dos líneas `Co-Authored-By: x` y `texto`; `arbol_plantado.txt` con las cuatro líneas `?? 50_documentacion/andamios/20261210_pendientes_sesion34.md`, `?? x.txt`, ` M .gitignore` y `?? 50_documentacion/encargos/202612/20261210_nombres_canonicos/50_log.md`. Luego, dos comandos de una línea (el RUT y el correo se arman en tiempo de ejecución para que el encargo versionado no los contenga): `bash -c 'printf "texto %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/staged_plantado.txt; printf "Co-Authored-By: Claude <noreply@%s.com>\n" anthropic >> <TMP>/staged_plantado.txt'`; `bash -c 'sed "s/TRAJ_ALTURA_BASE = 7;/TRAJ_ALTURA_BASE = 8;/" 30_procesamiento/33_app.jsx > <TMP>/senal_plantado.jsx'`. Luego, un `<MEDIR>` cada uno:
    - `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; y la base `bash <TMP>/atrib.sh 791bce4 HEAD` → `atribucion 0` (incluye el commit `docs(encargo)`);
    - `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`;
    - `bash <TMP>/arbol.sh archivo <TMP>/arbol_plantado.txt` → `arbol 2 / ?? x.txt / M .gitignore`;
    - `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 18`; y la base `bash <TMP>/alcance.sh 791bce4 HEAD <A>/50_0_alcance.txt` → `fuera 0` (el diff trae `<EXP>/50_encargo.md`, que el filtro del expediente descarta);
    - 🔒6: `git diff --no-renames --name-status ce65caa c5a1b16 -- 20_insumos 40_salidas` → `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx`;
    - 🔒2: `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`; y la base `bash <TMP>/senal.sh` → `senal 6`;
    - `bash <TMP>/privacidad.sh <TMP>/priv` sobre un expediente plantado: antes, como comando de una línea, `bash -c 'mkdir -p <TMP>/priv/anexos; printf "rut %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/priv/50_log.md; printf "\342\200\224\n" >> <TMP>/priv/50_log.md; printf "ruta %s:/U%s/x\n" C sers > <TMP>/priv/anexos/plantado.txt'`; esperado `rut_codigo=0 raya=1 rutas_codigo=0`.
12. **Cierre de FASE 0.** La sección se cierra con cada premisa de §1 medida o marcada «se mide en Tn», la rama de H5 que aplicó (ninguna, de paquetes o de Babel), la aprobación de permisos del titular como viñeta sangrada bajo «Intervenciones humanas:» y `dato: fin`.

### 8.1 T1 (FASE 1): código y decisión

1. **Parche, comprobación.** `<MEDIR>` con `--comando='git apply --check <TMP>/motor.patch; echo "rc $?"'` → `rc 0`. Otra salida aplica la condición 7: T1 se congela y T2 queda no ejecutada (depende de T1).
2. **Parche, aplicación (autorización 5):** `git apply <TMP>/motor.patch` (comando, sin pre-registro; §0.4).
3. **md5 de lo instalado.** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 7 valores de §3: para los cuatro archivos de T1, los de la columna «después (T1)»; para los dos auxiliares y `docs/index.html`, los de `<H0>`; en el orden de §3, unidos por ` / `. Un valor distinto congela T1 (residual), y T2 queda no ejecutada.
4. **Señal y sintaxis.** `<MEDIR>` con `--comando='bash <TMP>/senal.sh'` → `senal 6` (🔒2); y `<MEDIR>` con `--comando='bash <TMP>/parse.sh'` → `parse_ok`.
5. **M-DERIVA (rama de Babel: se omite y se declara).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html'` → `template 90211aba958f8051eff9733c90ac0919 1989 | retrans 90211aba958f8051eff9733c90ac0919 1989 | distintas 0`. Calibración, después de `git show <hash_inicial>:30_procesamiento/33_app.jsx > <TMP>/app_viejo.jsx` (comando, autorización 3): `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel <TMP>/app_viejo.jsx 30_procesamiento/33_motor_template.html'` → `template 90211aba958f8051eff9733c90ac0919 1989 | retrans e71388c92276c00a39ee8d6b7057c976 1989 | distintas 24`. Un `distintas` mayor que 0 en la primera medición congela T1 (el template instalado no deriva de la fuente instalada), y T2 queda no ejecutada.
6. **Commit T1** (§6.3 paso 3 y luego §6.2): `git add -- 30_procesamiento/30_construir_auxiliares.R 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html 50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md`; esperado de `git diff --cached --name-status --no-renames`: `M	30_procesamiento/30_construir_auxiliares.R / M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_motor_template.html / A	50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md` (el separador entre la letra y la ruta es un tabulador). El hash del commit es `hash_t1` (`dato:`).
7. **Cierre de T1:** 🔒1 (vacío), 🔒2, 🔒3, 🔒5 y 🔒6 (vacío); §6.3 paso 4.

### 8.2 T2 (FASE 2): regeneración, verificación y commit del motor

Requiere T1 completada y la rama de paquetes sin aplicar; si no, queda no ejecutada y abre su sección con ese estado.

1. **Referencias.** `git show <hash_inicial>:docs/index.html > <TMP>/ref.html` y `git show 053656f:docs/index.html > <TMP>/viejo.html` (comandos, autorización 3); `<MEDIR>` con `--comando='md5sum <TMP>/ref.html <TMP>/viejo.html | cut -c1-32'` → `50222606591f5126942c83a95fa3d9da / a89e47e09499022a2d2ac121b63796fd` (el motor publicado en `<H0>` y el anterior a 2026; fuente: `md5sum` en el clon; el segundo es el md5 que midió en esta estación el encargo `20261210_categoria_2026_costa_central`).
2. **Calibraciones de 🔒1 y 🔒7, antes del pipeline.** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/nombres.sh <TMP> <TMP>/ref.html <TMP>/ref.html'` → el esperado de la primera calibración de 🔒1 (§4); y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/nombres.sh <TMP> <TMP>/viejo.html <TMP>/ref.html'` → el de la segunda. Luego, como comando de una línea (escritura en `<TMP>`, autorización 1), `sed 's/"seguidas", 2, 2, 5)/"seguidas", 3, 2, 5)/' tests/test_alertas.R > <TMP>/test_plantado.R`; y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/alertas.sh <TMP> <TMP>/test_plantado.R'` → la calibración de 🔒7 (§4). Una salida distinta en cualquiera de las tres congela T2 (la sonda o la prueba no discrimina), sin correr el pipeline.
3. **Pipeline (autorización 6).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pipeline.sh <TMP>'` → `rc 0 / ok_pasos 4 / avisos 0 / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026)`. Luego `<MEDIR>` con `--comando='grep -m1 "nombre canonico" <TMP>/run_all.txt | tr -s " " | cut -d" " -f2-'` → `OK: 346 comunas y 73 establecimientos de Costa Central con nombre canonico.` (el bloque 1b corrió). Ramas: si solo difiere `avisos`, las líneas con aviso (`grep -iE "warning|advertencia" <TMP>/run_all.txt`, comando simple) van como `dato:` y la tarea sigue (FASE R lo juzga ADVIERTE); un `rc` distinto de 0 o un paso sin OK congela T2, con las últimas 20 líneas de `<TMP>/run_all.txt` en `<A>/50_t2_run_all_cola.txt` (anexo, sin rutas personales: se revisan antes de escribirlas). Si el paso 30 se detuvo en un `stopifnot` de nombres canónicos, su mensaje va como `dato:`.
4. **Nombres (🔒1).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/nombres.sh <TMP> docs/index.html <TMP>/ref.html'` → el esperado de 🔒1 desde T2 (§4). Otra salida es 🔒1 en FALLA: T2 se congela sin commit (condición 8) y `docs/index.html` queda como residuo.
5. **Pruebas (🔒7).** Las dos mediciones de 🔒7 (§4). Otra salida congela T2 sin commit, con la tabla de familias de `<TMP>/auditoria.txt`, el mensaje de `<TMP>/spot.txt` o la última línea de `<TMP>/alertas.txt` resumidos en un `dato:`.
6. **Árbol del pipeline.** `<MEDIR>` con `--comando='git status --porcelain --no-renames --untracked-files=all -- docs 40_salidas tests'` → ` M docs/index.html`, con el espacio inicial (las salidas de `40_salidas/` y `tests/reportes/` están ignoradas).
7. **Commit T2** (§6.3 paso 3 y luego §6.2): `git add -- docs/index.html`; esperado de `git diff --cached --name-status --no-renames`: `M	docs/index.html`. El hash del commit es `hash_t2` (`dato:`).
8. **Cierre de T2:** 🔒1 (nombres, forma de T2), 🔒2, 🔒3, 🔒5 y 🔒6 (vacío); §6.3 paso 4.

### 8.3 FASE R: auditoría propia y reparación (penúltima, obligatoria)

Corre siempre, después de la última tarea (congeladas incluidas) y antes de FASE L; ninguna tarea del grafo la tiene por descendiente. Regla de oro: **la reparación cambia el trabajo, nunca el criterio, la tolerancia, el valor esperado ni la meta.** Abre `### FASE R: auditoría y reparación` con `dato: inicio`. Pasos, en orden:

1. **Inventario de afirmaciones auditables.** Se deriva del log, no de la memoria: cada `Verificación:` y cada cifra de las secciones por fase, cada 🔒 con su comando y el alcance global. Se numera (`R-01`, `R-02`, ...) y se escribe en `<A>/50_r_inventario.txt` y en el log **antes** de auditar nada: lo que no está en el inventario no se auditó. `R-01` es el autoinforme sobre §0.3: «ningún archivo fuera del repositorio ni de `<TMP>` leído o escrito por iniciativa propia, salvo las autorizaciones 2 y 4, y ningún `.R` ni `.sh` que una fase no ordene», re-derivado repasando la lista de llamadas. `R-02` es el arranque: «antes de la llamada de `mktemp` solo hubo la lectura de FASE 0 paso 0, sin la shell».
2. **Re-derivación independiente:** cada afirmación se re-deriva con un comando distinto del que la produjo, con su `esperado:` previo: (a) `git show HEAD:docs/index.html > <TMP>/publicado.html` (comando, autorización 3) y, con `--timeout=560`, `bash <TMP>/nombres.sh <TMP> <TMP>/publicado.html <TMP>/ref.html` → el esperado de 🔒1 desde T2 (el blob commiteado, no el disco); (b) `git cat-file -t HEAD:50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md` → `blob`; (c) `git show HEAD:30_procesamiento/30_construir_auxiliares.R | md5sum | cut -c1-32` → `5c7c604e7027aefefd078aeff1b88455`; (d) `git show HEAD:30_procesamiento/33_app.jsx | grep -c fmtNombrePropio` → `0`; (e) `git log --format=%s <hash_inicial>..HEAD` → los asuntos de T2 y T1 en ese orden, unidos por ` / `. **Filas de texto:** la afirmación «el texto instalado es el auditado» se re-deriva por md5, pero «el texto instalado no contradice el resto del archivo ni sus reglas» se juzga releyendo el diff de cada archivo de T1 contra su blob de partida, archivo por archivo (`git diff --no-renames <hash_inicial> HEAD -- <ruta>`, una llamada por archivo; el del template puede leerse por tramos): la identidad de md5 no la reemplaza. Si T2 no se commiteó, (a) se omite y se declara; si T1 no se commiteó, sus re-derivaciones dan el estado de `<H0>` y se declaran. Panel adversarial: no aplica (subagentes 0, por contrato). Al citar en el log lo que se relee de los diffs, no se copia el título `# Bloque 1b — ...` del paso 30 (lleva raya larga y FASE L paso 6 la cuenta en el log).
3. **Invariantes 🔒:** el comando de cada uno (§4), PASA o FALLA con salida literal.
4. **Alcance global:** 🔒5; `bash <TMP>/arbol.sh` → `arbol 0`, o, si una tarea se congeló, `arbol <n>` con exactamente las rutas declaradas como `residuo:` (rama); cualquier otra ruta no commiteada, salvo el log, `<A>`, `.claude/settings.local.json` y los dos registros de la sesión 34, es hallazgo y no se limpia; y `md5sum <EXP>/50_encargo.md` = `encargo_md5`, o BLOQUEA.
5. **Regresión completa:** `bash <TMP>/parse.sh` → `parse_ok`; y 🔒7 con sus dos mediciones (§4), con `esperado:` y `obtenido:` (si T2 no corrió, se declara no aplicable).
6. **Control positivo de la propia auditoría**, sobre copias en `<TMP>`, nunca sobre el árbol: (a) `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; (b) `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`; (c) `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 18`; (d) con `--timeout=560`, `bash <TMP>/nombres.sh <TMP> <TMP>/viejo.html <TMP>/ref.html` → la segunda calibración de 🔒1 (§4); (e) con `--timeout=560`, `bash <TMP>/alertas.sh <TMP> <TMP>/test_plantado.R` → la calibración de 🔒7 (§4). Rama: si T2 no llegó a su paso 2 (T2 no ejecutada o congelada antes), `<TMP>/viejo.html`, `<TMP>/ref.html` y `<TMP>/test_plantado.R` no existen, y (d) y (e) se declaran no aplicables (ADVIERTE), como el paso 5. Una auditoría que solo confirmó no auditó.
7. **Veredicto por hallazgo, con severidad:**
   - **BLOQUEA:** gobernanza de datos, 🔒 en FALLA, datos alterados, alcance violado, historia divergente, una falta a §0.3. No se repara: se congela la tarea de origen, se registra como duda con pregunta cerrada (una falta a §0.3 no congela ni revierte tareas), y si compromete el repositorio completo se detiene la sesión y se pasa a FASE L.
   - **REPARA:** defecto del propio trabajo, dentro del ALCANCE, que no toca un 🔒 y tiene verificación calibrada disponible (nunca una edición del código instalado, que es del redactor). Se corrige en el ciclo del paso 8.
   - **ADVIERTE:** discrepancia sin efecto sobre la meta ni los invariantes, o riesgo que esta sesión no puede medir (también una lectura previa de §0.4, una rama tomada y M-DERIVA no medida). Se registra, no se corrige.

   Sin hallazgos: «0 hallazgos» se declara junto con el control positivo del paso 6, o no se declara.
8. **Ciclo de reparación (máximo 2 ciclos):** por cada REPARA, (a) causa raíz, no síntoma; (b) fix quirúrgico dentro del ALCANCE; (c) re-verificación con el mismo chequeo que lo detectó, que ahora debe pasar, y con uno distinto; (d) regresión; (e) commit propio `fix(auditoria): R-NN <hallazgo>` (§6.2); (f) fila en la tabla de auditoría. Cerrado el ciclo, se repiten los pasos 2 a 5 sobre lo tocado: las reparaciones también se auditan. Un hallazgo que sobrevive al segundo ciclo, o cuya reparación destapa un hallazgo nuevo en otra parte, se congela y se registra como pendiente.
9. **Prohibiciones de la fase:** ajustar un criterio, una tolerancia o un valor esperado para que pase; ampliar un ALCANCE; tocar un 🔒; borrar o editar evidencia ya escrita en el log; reparar un BLOQUEA; lanzar la reparación en un subagente; editar a mano el código que instaló el parche; escribir un `.R` o `.sh` que no sea pieza de §7.
10. **Salida:** la tabla de auditoría en el log, con las columnas fijas `id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación`, toda barra dentro de una celda escapada (`\|`), y el veredicto global: `APROBADO` (sin BLOQUEA ni REPARA abierto), `APROBADO CON ADVERTENCIAS`, `OBSERVADO` (REPARA abiertos tras dos ciclos) o `BLOQUEADO`. El veredicto va al bloque J. La sección se cierra con `dato: fin`.

### 8.4 FASE L: cierre del log (última, obligatoria)

Corre siempre, también con tareas congeladas o FASE R `BLOQUEADO`. No lleva sección `###` propia: su contenido es `## Cierre` (§9.4). Pasos, en orden:

1. **Estado del árbol:** `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0` (rama: si una tarea se congeló, `arbol <n>` con exactamente las rutas declaradas como `residuo:`), anexado al final de la sección de FASE R (o de la última sección `### FASE`). Otra cosa es hallazgo en `## Cierre`.
2. **Cierre del log:** se anexa `## Cierre` con los trece puntos de §9.4 (incluido el registro único de errores y el sondeo del protocolo: por cada regla de este encargo o del protocolo que costó más de una llamada, «¿la regla evitó un riesgo real en esta corrida?»; un «no» es una fila de origen `protocolo` con el costo medido).
3. **Bloque J** (§9.5): antes, `git rev-parse --short HEAD` → `hash_final` (`dato:`). Se reemplaza la línea `(lo rellena FASE L)` por los quince campos, copiando del detalle, con la herramienta de edición.
4. **Ficha** (§9.1): `fin` con `bash -c 'date -Iseconds'`, `hash_final` con el valor del paso 3, y las demás claves desde el detalle, con las correspondencias de §9.1. Ninguna queda `null`; lo no medible es `no_medible`.
5. **Validación de la ficha:** primero `<MEDIR>` con `--comando='test -f ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R; echo "rc $?"'` → `rc 0`; luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=<LOG>; echo "rc $?"'` → `valida 50_documentacion/encargos/202612/20261210_nombres_canonicos / rc 0`. Código 1: se corrigen las claves desde el detalle y se valida otra vez (un reintento); si persiste, se declara en `## Cierre`. Script ausente o código 2: `ficha: no validada (<causa>)` en `## Cierre`.
6. **Privacidad del expediente:** `<MEDIR>` con `--comando='bash <TMP>/privacidad.sh 50_documentacion/encargos/202612/20261210_nombres_canonicos'` → `rut_codigo=1 raya=0 rutas_codigo=1`; y una lectura del log y de los anexos confirma que no traen filas de datos ni nombres de personas (los nombres de establecimientos y comunas citados como evidencia no son filas de datos). Un RUT se reemplaza por un conteo o un hash antes del commit, y la sustitución se declara en `## Cierre`. Si un anexo propio da coincidencia de ruta, se reemplazan en él la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` con la herramienta de edición, se declara y se mide otra vez; si la coincidencia está en el log o persiste, se declara en `## Cierre`.
7. **Verificación del archivo** (exenta de pre-registro: sus valores esperados los fija esta regla, y una línea `esperado:` propia alteraría el conteo que mide; van como líneas `dato:`): `ls -l <LOG>` y `wc -l < <LOG>`; `head -1 <LOG>` = `---`; el archivo termina en salto de línea (`[ "$(tail -c 1 <LOG> | wc -l)" -eq 1 ] && echo fin_ok`, para que `wc -l` cuente bien); `grep -c '^### FASE' <LOG>` = 4 (FASE 0, 1, 2 y R; una tarea no ejecutada aporta igual su sección con `Estado: no ejecutada`); paridad: `grep -c '^esperado:'` más `grep -c '^- faltante: esperado de'` = `grep -c '^obtenido:'`; `grep -c '^## J' <LOG>` = 1 con el bloque relleno; y `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --revisar=<LOG>`, cuya línea va como `dato:`. Si un conteo difiere, lo faltante se anexa dentro de `## Cierre` como `- faltante: <FASE N o línea>` con su estado real (nunca como sección `###` después del cierre); el chequeo de secciones se da por cumplido cuando lo contado más esas líneas iguala lo esperado. Un `obtenido:` faltante se repone, en la línea siguiente a su `- faltante:`, como `obtenido: no_medible (faltante: <qué>)`; un `esperado:` faltante se declara con `- faltante: esperado de <qué>`. Las mediciones de este paso van en líneas `dato:`, nunca con `esperado:` ni `obtenido:`; las que se escriben en `## Cierre` después de medir llevan `(escrito después: FASE L)`, declarado. No se ajusta el conteo de otro modo. Cada `esperado:` hecho fuera de `medir.R` que este encargo no declaró como excepción (§0.4) es una fila de origen `ejecucion` del registro.
8. **Índice y commit, siempre:** `git add --` del log y de cada archivo de `<A>`; `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --escribir` **después** del `git add` del log; `git add -- 50_documentacion/encargos/50_indice_encargos.md` si `git status --porcelain --no-renames -- 50_documentacion/encargos/50_indice_encargos.md` no está vacío. Luego `git diff --cached --no-renames --name-only` (comando simple) igual a esa lista y `git commit -m "docs(log): nombres canonicos en el motor (sesion 34)" -- <esa lista>`. Sin `esperado:`.
9. **Estado de cierre declarado:** hash del `docs(log)` (`git log -1 --format=%h`), en el reporte, nunca en el log. Luego `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>` para el bloque 80/20 del reporte (§10).

---

## 9. Plantillas del log (protocolo §4, v1.16)

### 9.1 Ficha (YAML al inicio del archivo)

```yaml
---
expediente: 50_documentacion/encargos/202612/20261210_nombres_canonicos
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

Van entre comillas: `push`, `completa`, los hashes, `encargo_md5` y `fase_r.veredicto`. Correspondencias: `auditoria_redaccion` del anexo de este encargo (`bloquea`, `corregir` y `menor` suman las líneas `- Ronda N:`; `menor_abiertos` de `- Abiertos:`; `completa` `"si"` si el anexo dice `completa`); `resultado_meta` y `tareas` del bloque J (`cumplida` si T1 y T2 quedaron completadas con 🔒1 y 🔒7 en PASA; `parcial` si T1 quedó completada y T2 no; `no_cumplida` en cualquier otro caso); `fase_r` de la tabla de FASE R; `invariantes` del punto 4 de `## Cierre` (total 7); `errores_por_origen` = filas del registro único por origen (la fila `ninguno` no cuenta); `dudas_abiertas` e `intervenciones_humanas` = líneas `- duda: ` e `- intervencion: ` de `## Cierre`; `compactaciones_contexto.fases` es una lista (`[]` si `n` es 0); `subagentes` = `{opus: 0, intermedios: 0}`; `ejecucion` = `{celda: C-INS, modelo: claude-opus-5-5, esfuerzo: high, orquestacion: secuencial}`; `tiempos`: `estimacion_min: sin_base`, `duracion_min` = minutos de `fin` menos `inicio`, redondeados, `espera_humana_min: no_medible`, `duracion_activa_min` = la suma de las duraciones de las fases, o `no_medible`, y `desvio_estimacion: no_medible`; `push` = `"no"`.

### 9.2 Encabezado (entre la ficha y `## J. Juicio`)

Título `# Log: nombres canónicos en el motor (sesión 34)`; meta en una línea: «Nombres canónicos de comunas y de establecimientos de Costa Central en el motor, resto del payload sin cambio (#21)»; fecha (la hora del paso 1); repo y rama (`main`); `EXPEDIENTE:` y `ORIGEN:`; ENTORNO (estación Windows, bash de Git para Windows, R 4.6 con biblioteca global, Node y npx, raíz del repositorio); `EJECUCIÓN:` y `ESTIMACIÓN:` copiadas de este encargo y la orquestación real de la sesión (`subagentes usados: 0, por contrato`); `AUDITORÍA DE REDACCIÓN:` copiada de este encargo; «FASE −1: no aplica (titular presente durante toda la corrida)»; la línea `- **Grafo:** T1 (código y decisión); T2 (regeneración y commit del motor) requiere T1; FASE R y FASE L fuera del grafo`; «sin subagentes»; topes (3, 2, 1); «`<TMP>` y `<TMPW>`: medidos en FASE 0» (sin su valor).

### 9.3 Rótulos de cada sección `### FASE N`

Los títulos son literales: `### FASE 0: arranque, log, punto de retorno y calibraciones`, `### FASE 1: T1, código y decisión`, `### FASE 2: T2, regeneración, verificación y commit del motor` y `### FASE R: auditoría y reparación`. Con el rótulo en la línea y «ninguno» cuando no hay: Estado; Commits; Cambios sustantivos; Verificación (las líneas `medir:`, `esperado:` y `obtenido:`); Alcance; Regresión; Subagentes («sin subagentes»); Bugs; Decisiones autónomas (con la alternativa descartada y su reversibilidad); Errores propios (`EP-NN`); Defectos del encargo (`DE-NN`: cita, qué ocurrió, qué debió decir, tipo); Fricciones de entorno (`FE-NN`, viñeta sangrada `  - <qué> → <cómo se sorteó o por qué congeló>`); Intervenciones humanas (viñetas sangradas `  - <hora> <qué>`); Desviaciones; Dudas (contexto, pregunta CERRADA, qué quedó bloqueado). Las líneas con prefijo `- duda: ` e `- intervencion: ` van solo en `## Cierre`.

### 9.4 `## Cierre` (FASE L)

Un punto por línea, con su número y su rótulo literal al comienzo:

1. Resumen:
2. Inventario de commits: (`git log <hash_inicial>..HEAD --oneline`, una línea por commit, rotulada con su fase)
3. Auditoría de FASE R: tabla (o referencia) con el veredicto.
4. Verificación de invariantes: debajo, una sola línea por invariante, `- 🔒N <nombre>: PASA` o `- 🔒N <nombre>: FALLA (<evidencia>)`, y `FALLA (no medido: <causa>)` para el que no se pudo medir.
5. Decisiones del titular registradas: #21 (nombres canónicos desde los auxiliares) con el alcance A, #22 (la DEP y los particulares subvencionados con la base nacional) y el pipeline a cargo de Claude Code (§2), y las que tome durante la corrida.
6. Estado de cifras: payload idéntico fuera de los nombres y nombres canónicos en los cuatro bloques (🔒1, con las líneas de `nombres.sh`); datos versionados intactos (🔒6); pruebas F1 a F4, spot-check y prueba de alertas (🔒7); M-DERIVA medida o no medida (rama de Babel).
7. Dudas y pendientes consolidados: una línea `- duda: ` por cada duda, con su pregunta cerrada intacta, más los BLOQUEA y los REPARA abiertos; y los pendientes para el traspaso: «revisión visual de los nombres en el motor (buscador con y sin tildes, lista de establecimientos, comparación y pestaña Alertas), en escritorio y en iPhone»; «los nombres de región siguen sin tildes (tabla fija del paso 30): decidir si se toman de `nombre_region` del directorio de SLEP»; «los establecimientos de los otros SLEP conservan el nombre del directorio oficial, sin fuente canónica».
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
- Auditoría de redacción: nivel 3 (puntaje 5); rondas <r>; BLOQUEA/CORREGIR/MENOR = <b>/<c>/<m>; MENOR abiertos <k> | incompleta: <capas que faltaron>.
- Invariantes: <n>/7 PASA; FALLA: <nombres o ninguno>.
- Cifras críticas: <payload idéntico fuera de los nombres, con 345 comunas y 73 establecimientos de Costa Central canónicos (evidencia: 🔒1) | alterado: cuál y por qué>; pruebas <verdes | cuál falló>; M-DERIVA <medida | no medida (rama de Babel)>.
- Decisiones autónomas de mayor riesgo: hasta 3, irreversibles primero, cada una con la alternativa descartada.
- Desviaciones respecto del encargo: <dónde lo ejecutado difiere de lo escrito | ninguna>.
- Calidad del encargo: <N> defectos (<tipos>); escapo_a: <capa o revisor por defecto> | ninguno.
- Dudas abiertas: <N>; las 3 más bloqueantes con su pregunta cerrada.
- Errores propios: <N> registrados; los que costaron más de un turno.
- Qué debe verificar el revisor por sí mismo: <como mínimo, `git show --stat` de T1 y T2 y el sitio local `docs/index.html`: el buscador con «basica» y «concon» sin tilde, la lista de establecimientos del SLEP Costa Central y la pestaña Alertas>.
- No publicado / queda al usuario: sin push por contrato (lo publica el titular después de la evaluación); la revisión visual.
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración <hh:mm> (ficha; activa <min | no_medible>); compactaciones de contexto <n>.
```

Las tareas de «Estado por tarea» se separan con `;`. Una tarea congelada o no ejecutada se escribe `T2 no ejecutada (depende de T1)`, `T2 no ejecutada (rama de paquetes)` o `T1 congelada (<condición>)`.

---

## 10. Reporte final

- **Primera línea, sin excepción:** la salida literal de `ls -l <LOG>` y de `wc -l < <LOG>` y el hash del commit `docs(log)`.
- **Segundo bloque:** el bloque J copiado tal cual del log.
- Después: las líneas de `nombres.sh` de T2, la de `pruebas.sh`, la de `alertas.sh` y la de M-DERIVA, en una línea cada una; verificaciones con evidencia; pendientes; todo residuo con sus rutas; la carpeta temporal para que el titular la borre, en su forma de Windows (`<TMPW>`, que el titular usa en PowerShell; el reporte no se versiona); y «lo que falló o sorprendió; si nada, decirlo explícitamente».
- **Bloque 80/20, antes de la última línea:** la salida estándar, literal, de `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>`, corrida después del commit `docs(log)`. Claude Code no la redacta ni la edita. Si el indexador falta o sale con un código distinto de `0`, esa posición dice `bloque 80/20: no derivado (<causa>)`.
- **Última línea, literal y obligatoria** (la ruta, el hash y `<N>` se copian de la primera línea):

```text
→ Sesión redactora: lee completo `50_documentacion/encargos/202612/20261210_nombres_canonicos/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261210_nombres_canonicos/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
```

---

## 11. Exclusiones de la cadena (con su razón)

- **Push:** lo hace el titular después de leer la evaluación del log; con él, GitHub Pages publica el motor.
- **Base nacional 2026, archivos de la DEP y particulares subvencionados (#22):** se ingieren con la base nacional que la Agencia libera la semana del 2026-12-14, y la DEP queda como control de cotejo (fuente: decisión del titular de la sesión 34 sobre #22).
- **Nombres de región:** fuera del alcance aprobado; pendiente (§9.4 punto 7).
- **Establecimientos de los otros SLEP:** sin fuente canónica en el proyecto; conservan el nombre del directorio oficial.
- **Pendientes del motor de la sesión 34** (paso 32 con `COBERTURA_PARCIAL` vacía, tabla de alertas sin paginación, trayectoria de media con 2016, precisiones de las reglas, revisión visual de la pestaña Alertas): fuera de este encargo (fuente: andamio de pendientes de la sesión 34 y log del encargo `20261210_alertas_motor`).
- **Contrato, suite de documentación, `gobernanza_datos.md` y D-S33-10:** fuera de este encargo.

---

## 12. Mensaje de lanzamiento

→ PowerShell (abre Claude Code en la raíz del repositorio, con renv desactivado para todo proceso R hijo, el modelo, el esfuerzo de `EJECUCIÓN:` y el modo de permisos por omisión):

```powershell
$env:RENV_ACTIVATE_PROJECT='FALSE'; Set-Location -LiteralPath 'C:\GitHub\slep_categoria_desempeno'; claude --model claude-opus-5-5 --effort high --permission-mode default
```

→ Claude Code:

```text
Ejecuta el encargo 50_documentacion/encargos/202612/20261210_nombres_canonicos/50_encargo.md.
Memoria automática de Claude Code: apagada.
Estoy presente durante toda la corrida: apruebo los diálogos de permisos o cambio al modo automático y te aviso. Sin push.
```

---

## Anexo de auditoría de redacción
- Nivel: 3 (puntaje 5: C1, C2, C8; según puntaje)
- Rondas: 2 de 3 (ronda 1: conformidad y criterios, técnico, simulación, cubiertos por dos revisores; ronda 2: revisor nuevo, porque la ronda 1 dejó un BLOQUEA)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, no_reejecutables 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: #21 nombres canónicos desde los auxiliares, alcance A (comunas y los 73 de Costa Central), #22 fuera (DEP y particulares subvencionados con la base nacional), pipeline a cargo de Claude Code, sin push, sin atribución, instrucciones del traspaso v33 §12, lanzamiento con permisos por omisión y cambio al modo automático
- Ronda 1: BLOQUEA 1, CORREGIR 9, MENOR 19
- Ronda 2: BLOQUEA 0, CORREGIR 2, MENOR 5
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 8
- Límite declarado: lo que no corre en el contenedor Linux de la sesión redactora se mide en la estación: la sonda de entorno con las claves de Windows (H2), `cygpath` y `<TMPW>`, la cadena `Rscript` y el bash de Git para Windows de `medir.R` y de `parse.sh` (conversión de la ruta de `<TMP>` pasada como argumento), la instalación de Babel desde el registro de npm (H5, con su rama), la regeneración del payload con R 4.6.2 (T2, 🔒1), el remoto con `.git` y la validación de la ficha, el índice y el bloque 80/20 de FASE L sobre un log completo
- Condición de la sesión: completa

Hallazgos y correcciones. Ronda 1, BLOQUEA: `parse.sh` ponía la ruta de `<TMP>` dentro de `-e`, que Git Bash no convierte (ahora va como argumento). CORREGIR: faltaba la calibración de 🔒7 (repuesta con `test_plantado.R`); la calibración de 🔒1 solo probaba la rama que confirma (agregada la del motor de `053656f`, que dispara en `resto`, `otros_nombres` y `otros_campos`); el buscador dejaba de encontrar sin tilde a 40 de los 73 establecimientos de Costa Central (el parche agrega `paraBuscar`, decisión del redactor 5, declarada en la decisión nueva); filas faltantes en la trazabilidad (sin push, permisos, 🔒4, 🔒5 y 🔒6); FASE R y FASE L transcritas completas; residuo exceptuado en el árbol de FASE R y FASE L; puntaje de auditoría corregido a 5; el hallazgo funcional del revisor técnico es el mismo del buscador. MENOR: premisas con el paso donde se miden; memoria «fuera del `CLAUDE.md`»; la sonda ya no normaliza el payload a NFC; procedencia de la DEP como control; §0.5 (d) y (e) completos; numeración de §8 y títulos literales de las secciones del log; argumentos de `nombres.sh` en la autorización 6; sin nombres de establecimientos en el bloque J; «deformaría» en la decisión; `encargo_md5` con sus primeros 32 caracteres; raya larga del título del bloque 1b declarada como excepción; alternativa `incompleta` en el J; cambio de orden de los catálogos declarado; espacio inicial del esperado de T2 paso 6. Ronda 2, CORREGIR: paso 7 de FASE L completo (paridad, `faltante`, `escrito después`, filas `ejecucion`, `ls -l`); rama de FASE R paso 6 (d) y (e) cuando T2 no llegó a su paso 2. MENOR: la decisión nueva trae «Alternativas consideradas», el alcance A aprobado y el orden de los catálogos precisado; panel adversarial declarado no aplicable; el título con raya larga no se cita en el log; el encargo viaja a la estación byte a byte (puente de la aplicación); `paraBuscar` se presenta al titular en la entrega.

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| condición 4 (anclas, H4) | `anclas.sh` después del parche | si (cuatro valores distintos) | si (7 valores de `<H0>` en el clon y por el puente) |
| condición 5 (piezas) | `extraer.sh` con una pieza inexistente | si (md5 del archivo vacío) | si (21 md5 iguales a §7) |
| condición 3 (kit) | sin caso: comparación de blobs fijados | no aplica | si (blobs iguales por el puente) |
| condición 7 (`git apply --check`) | sin caso propio: código del comando | no aplica | si (`rc 0` en el clon, tres revisores) |
| T1 paso 3 (md5 instalados) | `anclas.sh` antes del parche | si (valores de `<H0>`) | si (columna «después (T1)», clon) |
| T1 paso 5 (M-DERIVA) | JSX de `<H0>` contra el template de T1 | si (`distintas 24`) | si (`distintas 0` en `<H0>` y después de T1) |
| T1 paso 4 (`parse_ok`) | ruta inexistente como argumento de `parse.sh` | si (error de lectura, revisor de conformidad) | si (`parse_ok`, clon) |
| T2 paso 3 (pipeline) | sin caso propio: código y pasos de `run_all()` | no aplica | si (`rc 0`, 4 pasos OK, 0 avisos, línea del bloque 1b, clon) |
| 🔒1 nombres | referencia contra sí misma; motor de `053656f` contra la referencia | si (`canon 0` en los cinco conteos; `resto distinto`, `otros_nombres distintos`, `otros_campos distintos`) | si (los conteos completos e `iguales` después del pipeline, clon) |
| 🔒2 segunda señal | `senal_plantado.jsx` con altura 8 | si (`senal 5`) | si (`senal 6` antes y después de T1) |
| 🔒3 atribución | `atrib_plantado.txt` | si (`atribucion 1`) | si (`atribucion 0` desde `791bce4`, clon) |
| 🔒4 privacidad del staging | `staged_plantado.txt` armado con `printf` | si (`rut 1 atribucion 1`) | si (`rut 0 atribucion 0` en los tres commits, clon) |
| 🔒5 alcance | `alcance.sh ce65caa c5a1b16` | si (`fuera 18`) | si (`fuera 0` tras T1 y T2, clon) |
| 🔒6 datos | `git diff` entre `ce65caa` y `c5a1b16` | si (dos líneas) | si (vacío tras T1 y T2, clon) |
| 🔒7 cifras y alertas | copia de la prueba de alertas con un esperado alterado | si (`alertas_rc 1`, `Regla:`) | si (auditoría, spot-check y alertas en verde, clon); `pruebas.sh` sin caso propio (arnés existente, calibrado por sus encargos de origen) |
| chequeo de alcance de tarea | `arbol_plantado.txt` | si (`arbol 2`) | si (`arbol 0` tras cada commit, clon) |
| privacidad (FASE L paso 6) | expediente plantado con `printf` | si (`rut_codigo=0 raya=1 rutas_codigo=0`) | si (`1 0 1` sobre el log simulado de un revisor) |

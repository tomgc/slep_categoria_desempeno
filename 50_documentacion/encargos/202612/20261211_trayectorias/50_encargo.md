# Encargo: vista de trayectorias de los Servicios Locales (sesión 35)

> Patrón: `encargos_autonomos/encargo_autonomo_claude_code_v1.md` (v1.16) del
> kit `herramientas_dev`. Este encargo transcribe lo que Claude Code necesita del
> patrón (arranque, ficha, bloque J, FASE R, FASE L y reporte): no hace falta
> abrirlo. Léelo completo con la herramienta de lectura, en tramos de 200 líneas
> con `offset` y `limit`, hasta el anexo de auditoría, antes de la llamada de
> `mktemp` (§8.0 paso 1). Redactado por el asistente de análisis en la sesión 35
> (2026-12-11), sobre `main` en `c38448e`, igual a `origin/main`.
> Destino: `50_documentacion/encargos/202612/20261211_trayectorias/50_encargo.md`.

```text
EXPEDIENTE: 50_documentacion/encargos/202612/20261211_trayectorias; ORIGEN: ninguno
EJECUCIÓN: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0
ESTIMACIÓN: sin base (n < 5)
AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 5: C1, C2, C8); anexo al final
```

---

## 0. Encabezado de contrato

- **Meta:** instalar la vista de trayectorias de los Servicios Locales que el titular aprobó en la sesión 35: (a) un paso nuevo del pipeline, `30_procesamiento/35_generar_trayectorias.R`, con su plantilla `35_trayectorias_template.html`, que escribe `40_salidas/trayectorias.html` y `docs/trayectorias.html` desde los parquet intermedios, sin datos propios; (b) el paso 35 en `run_all()`; (c) un enlace a la vista en el encabezado del motor (`33_app.jsx` y su template retranspilado), sin cambio del payload; (d) la prueba nueva `tests/test_trayectorias.R`, que contrasta la vista publicada con un recálculo propio; (e) la decisión `20261211_decision_trayectorias.md` y el `README.md`. Se instala el parche de §7, se corre el pipeline y se verifica que el payload del motor no cambia. Dos commits de trabajo (código con su decisión y su prueba; motor y vista regenerados), sin push: lo publica el titular después de la evaluación (fuente: decisiones del titular de la sesión 35, §2; código redactado y simulado por la sesión redactora, §1).
- **Modo y disciplina:** modo autónomo, todo en este turno. Subagentes: **no se admiten** (`Subagentes: 0` en cada tarea; tampoco los que la herramienta lance por su cuenta para revisar su trabajo). Si la sesión quedó en `ultracode`, el encargo manda: 0 subagentes, y el encabezado del log lo declara.
- **Abreviaturas.** `<EXP>` es `50_documentacion/encargos/202612/20261211_trayectorias`; `<A>` es `<EXP>/anexos`; `<LOG>` es `<EXP>/50_log.md`; el kit es `../herramientas_dev`, hermano del repositorio en la estación; `<TMP>` es la carpeta que crea `mktemp -d -p /tmp` en FASE 0 paso 1, en su forma de Git Bash (`/tmp/tmp.<sufijo>`), que es la que va en los comandos; `<TMPW>` es la misma carpeta en la forma que imprime `cygpath -m`, la que usan las herramientas de lectura, escritura y edición; `<H0>` es `c38448e`, el `HEAD` de partida. `<TMPW>` lleva la carpeta personal del titular: **nunca** se escribe en el log ni en `<A>`.
- **MEDIR.** Toda medición con valor esperado, desde que existe el log (FASE 0 paso 4), corre con
  `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --log=<LOG> --esperado='<esperado>' --comando='<comando>'`,
  que escribe `medir:`, `esperado:` y `obtenido:` en ese orden, corre el comando con el bash de Git para Windows desde la raíz y devuelve su código (forma `<MEDIR>`). Las corridas largas (instalación de Babel, M-DERIVA, pipeline, pruebas, comparación del payload) agregan `--timeout=560`, y la herramienta de shell se llama con un plazo de 600000 ms. Ningún `--comando` de este encargo lleva comillas dobles internas con `|` o `^`.
- **Un esperado literal por medición, de 20 líneas o menos.** `medir.R` manda a un anexo toda salida de más de 20 líneas y entonces su `obtenido:` no puede coincidir: ninguna medición de este encargo con esperado literal pasa de 20 líneas.
- **Esperado literal, sin alternativas.** Cada `esperado:` es una sola salida literal. Donde el encargo prevé otra salida legítima, la nombra junto a la medición como **rama**: el ejecutor no reescribe el esperado; deja el `obtenido:` como salió, anota en un `dato:` qué rama aplica y sigue la regla de la rama.

### 0.1 Contrato de entorno

1. **ENTORNO:** Claude Code en la estación Windows del titular (`estacion_windows`), con la herramienta de shell en el bash de Git para Windows, lanzado por el titular con herdr, con el directorio de trabajo en la raíz del repositorio `slep_categoria_desempeno` (se comprueba en FASE 0 paso 1), el modelo y el esfuerzo de `EJECUCIÓN:` y el **modo automático de permisos** (§12). R es 4.6 con la **biblioteca global** del usuario: todo `Rscript` de este encargo lleva `--no-init-file` (el `.Rprofile` del repositorio activa renv, cuya biblioteca no está restaurada en esta estación). Node y npx están en el `PATH` (H5). **Presencia del titular:** lanza y queda disponible; el modo automático de permisos cubre los diálogos, por eso no hay FASE −1. **Red:** solo la instalación de Babel en `<TMP>` (autorización 4). Sin `git fetch` y sin push. Todo bloque de más de una línea va en un `.sh` de §7; `bash -c '...'` queda para un comando de una línea; nunca un heredoc. **Archivos que escribe la herramienta de escritura en Windows:** pueden salir con CRLF; por eso todo archivo que se instala en el repositorio llega por el parche de §7 (extraído con `extraer.sh`, con LF) y se verifica por md5.
2. **INSUMOS:** este archivo; el repositorio en `<H0>`; los parquet intermedios de `40_salidas/intermedios/` (ignorados), que el pipeline reescribe en T2 y que leen el paso 35 y la prueba nueva; los insumos de `20_insumos/` que lee `run_all()`, sin cambio; las piezas de §7, extraídas de este encargo en FASE 0 paso 5; del kit, `encargos_autonomos/medir.R`, `encargos_autonomos/sonda_entorno.R`, `encargos_autonomos/98_indexar_encargos.R` y `plantillas/10_locale.R` (este último lo ejecutan `medir.R` y `sonda_entorno.R` por su cuenta), con sus blobs fijados en H3 (§3); los paquetes `@babel/cli`, `@babel/core` y `@babel/preset-react` 8.1.5 del registro de npm (autorización 4). Nada más.
3. **POSICIÓN:** todo comando se escribe desde la raíz del repositorio, sin `cd` (las variables de shell no persisten entre llamadas; las rutas de `<TMP>` se escriben completas con su valor), salvo el `cd` que `babel.sh` y `mderiva.sh` hacen en su subshell. Toda variable de entorno de la que dependa una compuerta se mide dentro de R. Las horas se miden con `date -Iseconds`. Todo `git status` y `git diff` lleva `--no-renames`.
4. **EXPEDIENTE:** `<EXP>`. El log es `<LOG>`; las salidas largas van a `<A>`. El log y `<A>` están en el ALCANCE de toda tarea; `<EXP>/50_encargo.md` no está en el de ninguna (se commitea en FASE 0 y no se edita).
5. **ALCANCE:** por tarea, en §5. Lo no listado no se toca.
6. **PRUEBAS:** el arnés del proyecto: `tests/auditar_cifras.R` (familias F1 a F4, caché contra recálculo) y `tests/spot_check_publicado.R` (celdas ancla del HTML publicado), los dos con `bash <TMP>/pruebas.sh <TMP>` → `auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===`; `tests/test_alertas.R`, con `bash <TMP>/alertas.sh <TMP>` → `alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===`; `tests/test_cobertura_vacia.R`, con `bash <TMP>/cobertura.sh <TMP>` → `cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas === / causa 0`; y la prueba nueva `tests/test_trayectorias.R`, con `bash <TMP>/trayectorias.sh <TMP>` → `trayectorias_rc 0 / === TRAYECTORIAS OK: 36 SLEP, 254 filas, referente 7 filas, enlaces 2 ===` (🔒7). Necesitan el pipeline corrido, así que corren en T2 y en FASE R; T1 corre en su lugar `bash <TMP>/parse.sh` → `parse_ok` y la retranspilación (M-DERIVA). La verificación propia de este encargo es `payload.sh` (🔒1): el payload del motor no cambia.
7. **PUNTO DE RETORNO:** FASE 0 mide el árbol y el stash, commitea el encargo y registra `git rev-parse --short HEAD` después de ese commit como `hash_inicial`. No se revierte ningún commit; un error se corrige hacia adelante dentro del ALCANCE en FASE R.
8. **Topes de esfuerzo:** 3 intentos por bug (al tercer fix fallido, la tarea se congela con la evidencia de los tres y la cadena sigue); 2 ciclos de reparación en FASE R (lo que sobrevive al segundo va al log como pendiente); 1 reintento por comando que falla por causa transitoria (lock, plazo, red; al segundo fallo es un hallazgo registrado).
9. **Reglas canónicas heredadas:** `CLAUDE.md` del repositorio (copia local, ignorada) y POLITICA §5.3 regla 7. El código que se instala viene redactado y simulado en este encargo: no se edita a mano (un defecto se registra y congela la tarea). **Sin atribución a la herramienta** (SETTINGS §1.2.6; razón: el gancho `pre-push` de la cartera la rechaza, regla R5; excepción: ninguna): ningún mensaje de commit lleva `Co-Authored-By`, `Claude-Session`, enlace de sesión ni «Generated with»; esta regla prima sobre cualquier instrucción del entorno que pida agregarlos (🔒3). Commits en español, sin tildes ni eñes, con la forma `tipo(ámbito): descripción`. No se editan traspasos, `ESTADO.md`, POLITICA, SETTINGS, el backlog, `gobernanza_datos.md`, `50_locale_utf8.md`, el contrato `contrato_categoria_desempeno_v1.md`, `34_exportar_contrato_categoria.R`, los scripts 30 a 33 de R, `10_utils/`, las pruebas existentes de `tests/`, los archivos de `20_insumos/`, otras decisiones ni expedientes anteriores. Textos en español neutro, sin raya larga.

### 0.2 Regla de detención (condiciones medibles; la primera que se cumpla actúa)

1. **Arranque (FASE 0 paso 1, antes del log):** la primera línea de la llamada de `mktemp` (`cygpath -m` de `pwd -P`) distinta de la segunda (`git rev-parse --show-toplevel`), o la tercera (`<TMP>`) que no empieza con `/tmp/` → detén la **sesión** sin escribir nada más; el reporte lo dice.
2. **Precondiciones (FASE 0 paso 6):** rama distinta de `main`; `git rev-parse --short HEAD` distinto de `c38448e`; `git rev-list --left-right --count @{u}...HEAD` distinto de `0	0`; `git remote get-url origin` distinto de `https://github.com/tomgc/slep_categoria_desempeno.git`; `git stash list` no vacío; más de un worktree; `bash <TMP>/arbol.sh` distinto de `arbol 0`; `sesion_abierta:` distinto de `true` en `50_documentacion/activa/ESTADO.md` → detén la **sesión** y reporta cuál; no la resuelvas.
3. **Kit (H3):** un blob de los cuatro archivos del kit distinto del de §3, o uno de ellos con cambios locales → detén la **sesión**.
4. **Anclas (H4):** un md5 de §3 distinto del esperado, o la lista de `40_salidas/intermedios/` distinta de §8.0 paso 9 → detén la **sesión** (el repositorio cambió desde la redacción).
5. **Piezas:** una pieza extraída con md5 distinto del de §7 → detén la **sesión**.
6. **Entorno de ejecución (H5):** `paquetes FALSE` → T2 queda no ejecutada (rama de paquetes: el pipeline y las pruebas no corren sin los paquetes, y este encargo no instala paquetes de R), T1 sigue; `node no` o `npx no`, o la instalación de Babel con un código distinto de 0 → la retranspilación (M-DERIVA) queda no medida, es ADVIERTE en FASE R y la cadena sigue (rama de Babel).
7. **Parche:** `git apply --check` del parche con código distinto de 0 → congela T1 y T2 queda no ejecutada (no se aplica a mano ni por otra vía).
8. **Invariante:** un 🔒 en FALLA al cierre de una fase → congela la tarea de esa fase y sus descendientes; si se midió después del commit, la tarea queda congelada con su commit (no se revierte) y sus archivos modificados se anotan como `residuo:`.
9. **Denegación:** un comando autorizado rechazado (por el titular o por el clasificador del modo automático) → en una tarea, congela la tarea en curso y sus descendientes, con la cita literal en la sección de la fase; antes del log (FASE 0 pasos 1 a 3), detén la **sesión** como en la condición 1; en FASE 0, una denegación de `babel.sh` o de `mderiva.sh` aplica la rama de Babel (condición 6) y cualquier otra, la condición 12; en FASE R y FASE L, se registra como duda y la fase sigue. Nunca se reintenta por otra vía.
10. **md5 del encargo:** `md5sum <EXP>/50_encargo.md` distinto de `encargo_md5` al cerrar una fase → congela esa tarea y sus descendientes.
11. **Sesión detenida con el log ya creado:** la tarea en curso queda congelada; las tareas sin ejecutar abren igual su sección con `Estado: no ejecutada (sesión detenida: condición N)`. FASE R se omite y el bloque J lo declara como `omitida: condición N` (también en `fase_r.veredicto`). FASE L corre siempre, y su paso 7 espera las secciones que existan más una línea `- faltante: FASE R (omitida: condición N)`. Si la sesión se detuvo antes del commit `docs(encargo)`, FASE L corre los pasos 1 a 7 y no hace commit: el log queda sin seguimiento y se declara en el reporte; lo que necesita `hash_inicial` se anota `no_medible`.
12. **Residual:** cualquier estado, conteo o resultado no enumerado en este encargo → congela **esta** tarea, regístrala como duda (contexto en una línea, pregunta **cerrada**, qué quedó bloqueado) y sigue con la próxima tarea independiente. Fuera de una tarea: en FASE 0, detén la **sesión**; en FASE R y FASE L, se registra como duda y la fase sigue. **Residuo de una tarea congelada:** sus archivos sin commitear se dejan como están, se anotan como `residuo:` y no se limpian.

### 0.3 Autorizaciones (lista cerrada)

1. `mktemp -d -p /tmp` (una vez, FASE 0 paso 1); `mkdir -p <A>`; el testigo de FASE 0 paso 3; extraer las piezas de este encargo con el `sed` de FASE 0 paso 5 y con `bash <TMP>/extraer.sh`, hacia `<TMP>` y `<A>`; escribir con la herramienta de escritura en `<TMPW>` los archivos plantados de H6 (`atrib_plantado.txt`, `arbol_plantado.txt`) y con los `printf`, el `sed` y el `mkdir` de H6 `staged_plantado.txt`, `senal_plantado.jsx` y el expediente plantado de `privacidad.sh` (`<TMP>/priv`); y con `plantar.sh` (T2 paso 5), la carpeta `<TMP>/plant` con las dos vistas plantadas.
2. Correr con `bash` las piezas `.sh` de `<TMP>`, y con `Rscript --no-init-file` la pieza `.R` de `<TMP>` (por medio de `payload.sh` y de `parse.sh`), los cuatro archivos del kit nombrados en §0.1 punto 2 (`98_indexar_encargos.R` con `--validar=<LOG>`, `--escribir` y `--resumen=<LOG>`), `00_run_all.R` (por medio de `pipeline.sh`, T2), los dos archivos de pruebas de `tests/` que corre `pruebas.sh` (T2 y FASE R), `tests/test_alertas.R` (por medio de `alertas.sh`), `tests/test_cobertura_vacia.R` (por medio de `cobertura.sh`) y `tests/test_trayectorias.R`, con o sin la carpeta plantada `<TMP>/plant` (por medio de `trayectorias.sh`), en T2 y FASE R. Son lo único fuera del repositorio y de `<TMP>` que se lee o se corre; `git -C ../herramientas_dev hash-object` y `git --no-optional-locks -C ../herramientas_dev status` (H3) solo leen. `test_cobertura_vacia.R` escribe y borra su propia copia en el temporal de R (`tempdir()`).
3. `git show <ref>:<ruta> > <TMP>/<archivo>` de exactamente cinco casos: `<hash_inicial>:30_procesamiento/33_app.jsx` a `<TMP>/app_viejo.jsx` (T1 paso 5); `<hash_inicial>:docs/index.html` a `<TMP>/ref.html` y `053656f:docs/index.html` a `<TMP>/viejo.html` (T2 paso 1); y `HEAD:docs/index.html` a `<TMP>/publicado.html` y `HEAD:docs/trayectorias.html` a `<TMP>/trayectorias_publicada.html` (FASE R paso 2).
4. **Instalación de Babel en `<TMP>` (H5):** `bash <TMP>/babel.sh <TMP>` por `<MEDIR>`, una vez (más un reintento por causa transitoria): crea `<TMP>/babel` con un `package.json` propio (`{}`), corre ahí `npm install --prefix . --no-audit --no-fund @babel/cli@8.1.5 @babel/core@8.1.5 @babel/preset-react@8.1.5` con su salida en `<TMP>/npm.txt` y copia `babel.config.json`. Razón: la retranspilación de `33_app.jsx` (M-DERIVA) verifica que el template instalado sea el que deriva de la fuente; Babel 8.1.5 es la versión con que la sesión redactora la midió y con la que los encargos de la sesión 34 la midieron en esta estación. Excepción: ninguna otra instalación (ni de paquetes de R, ni global).
5. En T1: `git apply <TMP>/trayectorias.patch`, solo después de `git apply --check` con código 0.
6. En T2: `bash <TMP>/pipeline.sh <TMP>`, que corre `run_all()` (pasos 30 a 33 y 35): reescribe los parquet ignorados de `40_salidas/`, `40_salidas/motor_categoria.html` y `40_salidas/trayectorias.html` (ignorados), `docs/index.html` y `docs/trayectorias.html`; `bash <TMP>/pruebas.sh <TMP>`, que escribe los reportes ignorados de `tests/reportes/`; y `bash <TMP>/alertas.sh`, `bash <TMP>/cobertura.sh`, `bash <TMP>/trayectorias.sh` y `bash <TMP>/payload.sh` con sus argumentos de §4, que no escriben en el repositorio.
7. Todo commit con la forma de §6.2, en `main`: `docs(encargo)` (FASE 0), uno por T1 y T2, los `fix(auditoria)` de FASE R y el `docs(log)` de FASE L.
8. Crear el log con la herramienta de escritura; anexarle líneas con la herramienta de edición o con `medir.R`; reemplazar con la herramienta de edición las claves `null` de la ficha y la línea `(lo rellena FASE L)` del bloque J. Ninguna otra edición de texto ya escrito, salvo las de rama: corregir en FASE L pasos 5 y 7 las claves de la ficha que el validador lista o que cambie una fila nueva del registro, declarándolo en `## Cierre`; reemplazar un RUT por un conteo o un hash en FASE L paso 6; y reemplazar la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` en un anexo propio en FASE L paso 6. Además: escribir `<A>/50_r_inventario.txt` (FASE R paso 1) y, con la herramienta de escritura, los anexos que cada fase ordena (el de la cola del pipeline, T2 paso 3, después de leer `<TMPW>/run_all.txt` con la herramienta de lectura).

**Nada más.** Cada prohibición, con su razón y su excepción:

- ningún `rm`, `rmdir`, `unlink` ni `git rm`, tampoco dentro de `bash -c` ni de un `.sh` (razón: nada se borra; excepción: ninguna; el `unlink()` interno de `test_cobertura_vacia.R` sobre su copia en `tempdir()` es parte de la prueba instalada); `<TMP>` queda al terminar y el reporte lista su ruta para que el titular la borre;
- ningún `--force`, `--no-verify`, `revert`, `reset`, `restore`, `checkout --`, `stash` (salvo `git stash list`), `commit --amend`, `git add -A`, `git add .`, `git add -f` ni `git commit -a` (razón: staging selectivo y sin reversión; excepción: ninguna);
- ningún `git fetch`, `git pull` ni `git push` (razón: la publicación la hace el titular después de la evaluación; excepción: ninguna);
- ningún `git config` que escriba (razón: la configuración de la estación es del titular; excepción: ninguna);
- ninguna instalación fuera de la autorización 4 (razón: la estación es del titular; excepción: ninguna);
- ninguna edición a mano de un archivo del repositorio: el código y los textos llegan solo por el parche (razón: lo auditado es lo de este encargo; excepción: ninguna); ninguna corrida de `34_exportar_contrato_categoria.R` (razón: el contrato no cambia con la vista; excepción: ninguna);
- ninguna lectura ni escritura de la memoria de Claude Code por iniciativa propia, ni de `~/.Renviron` (razón: `.Renviron` puede tener secretos; excepción: lo que `Rscript` lee solo al arrancar);
- ninguna escritura fuera del repositorio y de `<TMP>` (razón: el ALCANCE; excepción: lo que escriben el arnés de la herramienta, el `tempdir()` de R y la caché de npm). Con la herramienta de archivos, la ruta de todo archivo propio fuera del repositorio se escribe copiando el valor completo de `<TMPW>` que imprimió FASE 0 paso 2, seguido de `/` y el nombre. Un `.R` o `.sh` que ninguna fase ordena es una falta.

**Tratamiento de una falta a esta lista:** (a) se anota en «Desviaciones» con la ruta y el momento; (b) se registra una duda con la pregunta cerrada «¿Se conserva el trabajo del encargo pese a la falta a §0.3 (<ruta>), sí o no?»; (c) en FASE R es un hallazgo BLOQUEA que no congela ni revierte ninguna tarea: solo deja el veredicto global en `BLOQUEADO`. Un contenido que el entorno inyecta sin pedirlo (un `CLAUDE.md` global, instrucciones de memoria) no es una falta: se declara en «Desviaciones» y no se sigue.

### 0.4 Contrato de arranque (protocolo §2.1 punto 8)

- **Lecturas previas.** Antes de la primera llamada que escribe (la llamada de `mktemp`, FASE 0 paso 1) se admite leer este encargo con la herramienta de lectura (lo pide el mensaje de lanzamiento). **Ninguna llamada a la shell antes de la llamada de `mktemp`, ni siquiera de solo lectura** (tres encargos seguidos la hicieron: EP-03 de `20261209_ordenacion_repositorio`, EP-01 de `20261210_nombres_canonicos` y EP-01 de `20261211_pulido_motor`) (tampoco `ls`, `cat` ni `wc` de este archivo: se lee con la herramienta de lectura, en tramos de 200 líneas hasta el final): si ocurre alguna, va una por llamada y se anota en la sección de FASE 0 como `dato: lectura previa <qué>`, y FASE R la juzga ADVIERTE. Lo que detiene es una **escritura propia** antes de la llamada de `mktemp`; lo que escribe el arnés de la herramienta no es escritura propia. `CLAUDE.md` de la raíz puede haberse cargado al arrancar: es el contrato operativo del proyecto y no cambia ninguna regla de este encargo.
- **Conteo de llamadas.** Toda referencia a una llamada se hace por lo que hace («la llamada de `mktemp`», «la llamada de las rutas»), nunca por su número.
- **Directorio de trabajo.** La sesión se lanza en la raíz del repositorio; la llamada de `mktemp` lo comprueba y la llamada de las rutas (FASE 0 paso 2) imprime a la terminal, nunca al log, `<TMPW>`.
- **Pre-registro antes del log.** Los pasos 1 a 3 de FASE 0 corren antes de que exista el log y no llevan `esperado:`: su resultado se copia al log, al crearlo, como líneas `dato:`, y la excepción se declara en la sección de FASE 0.
- **Pre-registro con el log abierto.** Desde FASE 0 paso 4, toda medición con valor esperado corre con `<MEDIR>`. Lo que `medir.R` no puede correr en este encargo son los commits, el `git apply` y la primera medición de H3 (segunda excepción, abajo). Un commit lleva su `esperado:` en una **edición del log distinta y anterior a la llamada que corre el comando**, nunca en la misma tanda. La forma: la edición escribe `comando: <el git commit literal>` y `esperado: [main <hash>] <asunto>` (con el texto `<hash>`), y el `obtenido:`, que es la primera línea de la salida de `git commit`, se anexa después con la marca `(escrito después: <fase>)`; `medir.R --revisar` los cuenta como `sin_medir`, y es la excepción declarada de este encargo; la segunda excepción, con la misma forma y la marca `(escrito después: FASE 0)`, es la primera medición de H3 en FASE 0 paso 4, que verifica `medir.R` antes de usarlo. El `git apply` (sin `--check`) no lleva `esperado:`: su efecto lo mide el `<MEDIR>` de `anclas.sh` que lo sigue.
- **Una llamada por tanda, siempre.** En los tres encargos de la sesión 34 la ejecución juntó llamadas dependientes en una misma tanda (EP-02 y EP-03 del encargo `20261210_nombres_canonicos`). Aquí: **un `<MEDIR>` por tanda y nada más en esa tanda**; ninguna edición del log en la tanda de un `<MEDIR>`; la edición con el esperado de un commit, el commit y la edición de su `obtenido:` van en tres tandas sucesivas; un comando de escritura en `<TMP>` (un `sed`, un `git show`) va en su propia tanda, antes del `<MEDIR>` que lo usa. Antes de cada edición del log, la herramienta de lectura lo vuelve a leer desde un `offset` que cubra el final, y la edición se ancla en las últimas líneas del archivo.
- **Testigo de permisos.** La primera escritura con la herramienta de archivos es `<TMPW>/00_testigo.txt` (FASE 0 paso 3), escrito, leído y editado con las herramientas. Si el modo de permisos escribe `.claude/settings.local.json` en la raíz, es escritura del arnés: la ignora el `.gitignore` común y `arbol.sh` la filtra; no se commitea y se declara en «Desviaciones».
- **Esperas.** Ninguna espera suelta.
- **Memoria y búsquedas.** El titular lanza con la memoria automática de Claude Code apagada y lo confirma con la línea literal «Memoria automática de Claude Code: apagada.» (FASE 0 paso 6 la anota). Las búsquedas en el repositorio van por `git ls-files` o `git grep`, no por las herramientas de búsqueda propias de la herramienta.
- **Shell de la herramienta.** Es el bash de Git para Windows: los argumentos con forma de ruta POSIX (`/tmp/...`) que reciben programas nativos (`Rscript`, `git`) los convierte la shell a la forma de Windows; por eso los comandos usan `<TMP>` y las herramientas de archivos `<TMPW>`. Un código de salida se mide dentro del comando (`echo "rc $?"`). `grep -c` imprime `0` con código `1` sin coincidencias, y ese código no es falla.
- **Permisos.** El titular lanza en modo automático de permisos (§12). En `## Cierre` va una sola línea fija, `- intervencion: <hora al cerrar FASE 0> modo automático de permisos (titular disponible; conteo de aprobaciones no observable)`, más una `- intervencion: <hora> denegación <qué>` por cada denegación (del titular o del clasificador) y una `- intervencion: <hora> decisión <id>` por cada decisión que el titular tome durante la corrida.
- **Contradicción con una decisión de la sesión.** Las reglas de este encargo se cotejaron con las decisiones del titular de la sesión 35 y con las instrucciones vigentes del traspaso v34 (§2).

### 0.5 Conducta del modelo (protocolo §2.14)

(a) **Bloque «Finishing work»**, citado literal y en inglés, como lo transcribe el protocolo §2.14. Desde la línea que es exactamente `# Finishing work` hasta la anterior al cierre del bloque, su md5 es `fcfb2c6fc505e520484c2df218cb03ef`, igual en el protocolo y en este encargo (fuente: `awk` y `md5sum` sobre el protocolo v1.16 del kit en `30dd8bb`, sesión redactora):

```text
# Finishing work
Please avoid stopping while you still owe work the user asked for. Be persistent and do not stop unless needed.

While status notes are welcome, as is clarifying with the user on open decisions, carry on with work that does not depend on the user's answer without unnecessary stops.

If you notice yourself inviting the user to redirect you or offering to wait, instead proceed on the next part of the task. You may meet ordinary obstacles like errors, timeouts, locked files, empty results or failing tools. Diagnose them first, and when they are not real blockers, work through them with the access you have (wait and retry, fix the request, use another tool or source) rather than stopping unnecessarily.

If someone clearly decided something is a hard blocker, such as a file marked not to be touched, access that was intentionally withheld, or a safety guardrail, leave it alone, say plainly what you found, and look for another safe way to finish the task. Stopping before the task is complete is very rarely merited, as in when the task can't move forward without user input, or where the blocker is deliberate and should not be worked past. This does not override the need for confirmation on risky or destructive actions.
```

(b) **Pasos que no requieren aprobación:** los de §0.3 puntos 1 a 8; ninguno es destructivo (el parche modifica archivos versionados, recuperables desde `<hash_inicial>`; el pipeline reescribe salidas reproducibles). Reintento admitido solo en lo que es seguro repetir: un comando de lectura, la instalación de Babel (una vez, por causa transitoria de red), el pipeline y las pruebas (una vez, por plazo) y un `git` que falló por lock (un reintento sin cambios); nunca un commit ni un `git apply` (una segunda corrida es duda). **Cautelas:** este encargo no retira ninguna; Claude Code nunca omite una cautela escrita.

**Precedencia.** Este encargo prima sobre las instrucciones globales de Claude Code en: el push (ninguno); agrupar lecturas o llamadas (antes de la llamada de `mktemp`, ninguna con la shell; en las fases, una llamada por tanda); «fallo dentro de un bloque» (se congela la tarea y se sigue, §0.2); y la atribución en los commits (ninguna, §0.1 punto 9).

(c) **Sin pedir el razonamiento:** el log registra comandos, salidas y decisiones con su alternativa descartada y su reversibilidad.

(d) **Propiedad del código y cambios quirúrgicos:** el código del repositorio es del titular; se instala el parche de §7, se regeneran el motor y la vista y nada más. Lo que la ejecución encuentre fuera de eso (un defecto del código instalado incluido) va como duda o pendiente, nunca como corrección a mano.

(e) **Bloqueos deliberados:** la regla de detención (§0.2), los 🔒 (§4), la lista cerrada (§0.3), una denegación de permisos, el rechazo de un gancho, `POLITICA_PROYECTO.md` §6, el contrato de arranque (§0.4), los topes de esfuerzo y un rechazo del clasificador de seguridad. Ante ellos, la «otra vía segura» es congelar la tarea y seguir con la próxima independiente; nunca otra herramienta ni otra forma del comando. El turno termina después de FASE L y del reporte (§10).

(f) **Después de una compactación de contexto:** antes del siguiente comando, la sesión relee §0.2, §0.4 y la sección de la fase en curso, y toma `hash_inicial`, `<TMP>`, `<TMPW>` y los esperados ya fijados del log, nunca de la memoria; la compactación se anota en la sección de la fase y en el punto 13 de `## Cierre`.

---

## 1. Estado de partida (premisas marcadas)

(fuente: lo que sigue.) Salvo que se diga otra, son comandos de la sesión redactora (2026-12-11) sobre la carpeta del repositorio en la estación, leída por el puente de la aplicación de escritorio en solo lectura (`GIT_OPTIONAL_LOCKS=0`), y sobre clones de `c38448e` en el contenedor de la sesión redactora (Linux, R 4.3.3, Node 22, Babel 8.1.5, Chrome sin interfaz, con el kit en `30dd8bb`). Todas son hipótesis en el entorno de Claude Code y se miden en FASE 0 o en la tarea que las usa.

- `main` = `origin/main` = `c38448e` (`docs(evaluacion): pulido del motor`), sin stash, con un worktree y `sesion_abierta: true` en `ESTADO.md`; el remoto `origin` es `https://github.com/tomgc/slep_categoria_desempeno.git` (fuente: `git rev-parse`, `git stash list`, `git worktree list` y `grep` de `ESTADO.md` por el puente, y `git ls-remote origin` en el clon; se mide en FASE 0 paso 6).
- El árbol de la estación tiene una sola ruta sin seguimiento, `50_documentacion/andamios/20261211_errores_asistente_sesion35.md`, el registro de errores de la sesión 35, que `arbol.sh` filtra junto con `20261211_pendientes_sesion35.md` si aparece (fuente: `git status --porcelain --untracked-files=all` por el puente). Cualquier otra ruta aplica la condición 2.
- `40_salidas/intermedios/` tiene los seis parquet del pipeline, ignorados (fuente: `ls` por el puente; se mide en H4). El pipeline de T2 los reescribe.
- La estación tiene R 4.6.2 con los paquetes del pipeline en la biblioteca que ve `Rscript --no-init-file`, Node y npx, y el encargo `20261211_pulido_motor` instaló ahí Babel 8.1.5 en su carpeta temporal y midió M-DERIVA con `distintas 0` (fuente: su log, leído completo por la sesión redactora; se mide en H5).
- Hoy el pipeline tiene los pasos 30 a 33 en `run_all()`; `34_exportar_contrato_categoria.R` se corre aparte y el número 35 está libre (fuente: `PASOS` de `00_run_all.R` y `git ls-files 30_procesamiento` en `<H0>`). `docs/` está excluida del censo de estructura como raíz de GitHub Pages (fuente: primera fila de `50_documentacion/activa/50_excepciones_estructura.md`), así que `docs/trayectorias.html` no necesita fila nueva.
- El paso 35 lee `categoria_rbd`, `sleps_chile`, `establecimientos_chile` y `comunas_chile` de `40_salidas/intermedios/`, y `COBERTURA_PARCIAL` de `10_utils/10_configuracion.R`; con los datos de `<H0>`, 2026 tiene filas solo para Costa Central (64 filas establecimiento×nivel categorizadas, 52 de básica y 12 de media, de 59 RBD), y el referente municipal no tiene 2026 (fuente: `table(categoria, anio)` de `categoria_rbd` en el clon; premisa sin medición propia en el encargo: la prueba nueva, 🔒7, contrasta todas las filas publicadas con su recálculo). El paso 35 aplica la cobertura parcial como el paso 32 aunque `categoria_rbd` traiga 2026 de otros SLEP, y con `COBERTURA_PARCIAL` vacía publica el 2026 de todos (fuente: la sesión redactora y el revisor técnico simularon en el contenedor la base nacional, con la lista declarada y vacía: 254 y 324 filas).
- El código del parche de §7 lo redactó y lo simuló la sesión redactora sobre un clon de `c38448e`, siguiendo la secuencia de este encargo: `git apply` limpio; `senal 6`; `parse_ok`; retranspilación igual al bloque del template (2020 líneas, 0 distintas); `run_all()` con código 0, 5 pasos OK y 0 avisos; `payload.sh` → `payload identico 10 bloques` contra el motor de `<H0>`; auditoría F1 a F4 en verde, spot-check con 8 celdas de presencia y 2 de ausencia, prueba de alertas, prueba de cobertura vacía y prueba nueva de trayectorias en verde; los dos commits con `fuera 0` y `arbol 0` (fuente: `sim.sh` en el contenedor, sesión redactora). Además, en Chrome sin interfaz sobre los archivos simulados: el encabezado del motor muestra el enlace «Ver las trayectorias de los Servicios Locales», que abre `trayectorias.html`; la vista abre en el grupo «Región de Valparaíso» con seis Servicios Locales, Educación Básica, 2026, y avisa que 2026 se incorpora con la base nacional para los cinco que no son Costa Central; el enlace «Volver al motor de comparación» abre `index.html`; 0 errores de página (fuente: `ui.py` con Playwright, sesión redactora). Que la estación (R 4.6.2) dé lo mismo es hipótesis: se mide en T1 y T2.
- El JSON del motor regenerado con el parche es idéntico, bloque por bloque, al de `<H0>`; el base64 embebido cambia igual en cada corrida (la compresión no es determinista entre corridas), por eso 🔒1 compara el JSON descomprimido y no el texto (fuente: comparación de los bloques en el contenedor).

## 2. Decisiones y trazabilidad

| Id | Decisión o instrucción | Fuente | Dónde se aplica |
|---|---|---|---|
| D35-V1 vista | Vista de trayectorias con la forma de balanza (opción A), sus etiquetas, cifras con variación en pp, orden, reproducción y filtros en dos filas, tal como quedó en el prototipo aprobado, salvo el grupo inicial y el número del paso (decisiones del redactor 1 y 2) y dos correcciones de la revisión técnica que el titular no vio en el prototipo (decisión del redactor 8); todo se le informa con la entrega y queda sujeto a su visto bueno antes del lanzamiento | titular, sesión 35 («listo, aprobado») | parche de §7: `35_trayectorias_template.html`; decisión nueva, puntos 1 a 3 |
| D35-V2 instalación | Instalar la vista como paso del pipeline y enlazarla desde el motor, sin el 2026 del portal | titular, sesión 35 (aprobó la ruta propuesta: «Apruebo») | parche: `35_generar_trayectorias.R`, `00_run_all.R`, `33_app.jsx` y su template; decisión nueva, puntos 4 a 6 |
| D35-5 pipeline | Claude Code corre `run_all()` y las pruebas dentro del encargo aprobado | titular, sesión 35 («hazlo todo») y CÓMO TRABAJO del mensaje de apertura | autorizaciones 2 y 6 |
| D35-6 lanzamiento | Claude Code se lanza con herdr, en modo automático de permisos; solo el bloque «→ Claude Code:» | titular, apertura de la sesión 35; traspaso v34 §12.2 | §0.1 punto 1; §0.4 «Permisos»; §12 (desviación declarada del protocolo §2.13.7: no se entrega el comando `claude --model … --effort`) |
| Sin push | El encargo no publica: el titular hace el push después de la evaluación | séptima decisión del redactor, como en los encargos de las sesiones 34 y 35 | prohibición de `git push` (§0.3); §10 y §11 |
| D35-7 Agencia | No se contacta a la Agencia | titular, apertura de la sesión 35 | no aplica: el encargo no usa la red salvo npm |
| ⚠️ v34 §12.1 | No nombrar un establecimiento que no salga de la salida de un script | traspaso v34 | el log y el reporte citan RBD y conteos, nunca nombres de establecimientos (§9.4 punto 6) |
| ⚠️ v34 §12.3 | No dar por bueno un entregable visual con una vista previa sustituta | traspaso v34 | la revisión visual del titular en el sitio publicado queda como pendiente (§9.4 punto 7); la prueba en Chrome sin interfaz del contenedor no la reemplaza; el titular revisó el prototipo publicado como página propia, no el sitio |
| ⚠️ v34 §12.4 | No reemplazar 2026 de Costa Central por la base nacional sin cotejarla con la DEP | traspaso v34 | no aplica: el encargo no toca datos 2026 ni `COBERTURA_PARCIAL`; la vista muestra 2026 solo donde el pipeline ya lo trae |
| ✅ v34 §12.5 | Leer `10_configuracion.R`, `31_leer_normalizar.R`, `32_agregar_territorial.R` y las tres decisiones de 2026-12-10 antes de redactar el encargo de #22 | traspaso v34 | no aplica: este encargo no es el de #22; el paso 35 lee `COBERTURA_PARCIAL` de `10_configuracion.R`, leído por la sesión redactora |
| 🔒 v34 §12.7 | Cifras 2016-2019 y nombres canónicos sin cambio | traspaso v34 | 🔒1 (el payload del motor no cambia) y 🔒7 |
| 🔒 v34 §12.8 | Segunda señal: alturas 7, 13, 19 y 25 px; colores sin cambio | traspaso v34 | 🔒2 |
| D35-7 atribución (SETTINGS §1.2.6) | Sin atribución a la herramienta | SETTINGS 53; titular, apertura de la sesión 35 | §0.1 punto 9; 🔒3 y 🔒4 |
| POLITICA §3 B-P | Lo que pasa a versionarse no trae RUT ni nombres de personas | POLITICA 6.8 | 🔒4; §6.2 (lectura de nombres en T1) |
| D35-7 PowerShell | Todo comando para el titular en PowerShell con `Set-Location -LiteralPath`, y en R con `RENV_ACTIVATE_PROJECT=FALSE` y `Rscript --no-init-file` | titular, apertura de la sesión 35 | §10 (comandos del reporte para el titular) |
| ✅ v34 §12.6 | Citar los pendientes por su contenido, no solo por su número | traspaso v34 | §9.4 punto 7 y §11 |
| Estilo | Español neutro sin voseo, sin raya larga, sin mayúsculas sostenidas salvo siglas, sin verde para «bueno», sin modo oscuro | preferencias del titular | plantilla de la vista: Medio y Alto en azul, Insuficiente en rojo, sin `prefers-color-scheme` ni `text-transform`; textos del parche sin raya larga (🔒4, `raya` de `staged.sh` sobre lo que entra al repositorio) |
| ALCANCE | Nada fuera de las rutas de cada tarea | protocolo §2.1 | 🔒5; §5 |
| POLITICA §6 | Datos versionados intactos | POLITICA 6.8 | 🔒6 |

**Decisiones del redactor (reversibles).**

1. El paso es el 35 (el 34 es el contrato, que se corre aparte) y va al final de `run_all()`, después del motor: lee solo parquet intermedios, así que no depende del paso 33. Alternativa descartada: numerarlo 36, como se nombró en la sesión, que dejaría un hueco sin razón.
2. Grupo inicial: la región del Servicio Local propio (`COD_SLEP_PROPIO <- "503"` en el paso 35), con el nombre de región de `comunas_chile.parquet`; después, una cohorte por año de traspaso. Reemplaza el grupo «Con 2026» del prototipo, que tras la base nacional abarcaría a todos los SLEP. Alternativa descartada: un selector con las 16 regiones, que no cabe en la primera fila de filtros.
3. Cobertura parcial: con `COBERTURA_PARCIAL` declarada, los SLEP no declarados y el referente dicen «Sin datos de 2026 hasta la base nacional» y el aviso los lista; con la lista vacía (#22) no hay aviso ni nota. Alternativa descartada: ocultar 2026 hasta la base nacional, que escondería el dato de Costa Central que ya publica el motor.
4. Dos copias de la vista, `40_salidas/trayectorias.html` (enlace a `motor_categoria.html`) y `docs/trayectorias.html` (enlace a `index.html`), para que el enlace de vuelta funcione en las dos carpetas; la prueba exige que solo difieran en ese enlace. Alternativa descartada: una sola copia en `docs/`, que dejaría `40_salidas/` sin el producto canónico (el `README.md` fija `40_salidas/` como fuente de verdad y `docs/` como copia derivada).
5. La prueba nueva recalcula con R base (`table()`), sin `dplyr`, para no repetir el código del paso que verifica, y cruza además cada SLEP con `categoria_territorial.parquet`, que calcula el paso 32; se calibra con una salida plantada (las dos vistas con un conteo alterado), que prueba que detecta un error del sujeto y no solo de su recálculo. Alternativa descartada: comparar contra un archivo de cifras esperadas fijo, que habría que rehacer con la base nacional.
6. `50_documentacion/activa/50_locale_utf8.md` no se actualiza aunque el paso 35 sea un invocador suelto más de la guarda: es el registro de la instalación de la guarda (con md5 de esa fecha), no un inventario vivo. Alternativa descartada: editarlo aquí, fuera de la meta.
7. El encargo no hace push: lo publica el titular después de leer la evaluación del log, como en los encargos de las sesiones 34 y 35. Alternativa descartada: push al cerrar FASE L, que publicaría el sitio antes de la evaluación.
8. Dos correcciones a la vista aprobada, de la revisión técnica: (a) etiquetas, cifras, variación en pp y orden usan un solo redondeo, el de los conteos de cada año (en el prototipo, la variación de un SLEP de la cohorte 2025 decía «+8 pp» entre 86% y 93%); durante la animación las cifras recorren los enteros de un año al otro; (b) cada nivel ofrece solo sus años con categoría (en el prototipo, Media 2016 aparecía vacía con un aviso de «sin categoría» para todos). Además, botones con nombre accesible, grupos con rótulo, aviso como región viva y sin animación con movimiento reducido. Alternativa descartada: instalar el prototipo tal cual, con esas contradicciones.

## 3. Anclas (md5 y blobs)

En `<H0>` (fuente: `md5sum` en el clon y por el puente, iguales para los cinco archivos que existen; se miden en H4 con `anclas.sh`, en este orden). Un md5 distinto aplica la condición 4 de §0.2. La columna «después (T1)» es el md5 que deja el parche (fuente: `git apply` del parche de §7 sobre el clon de `c38448e` y `anclas.sh`, sesión redactora).

| Archivo | md5 en `<H0>` | md5 después (T1) |
|---|---|---|
| `00_run_all.R` | `1ef59c7b711e225ac79ef5e5dc6ceea8` | `f70a262d86c4ed7dcb7fa29d69056739` |
| `30_procesamiento/33_app.jsx` | `845a5d82d2781dd088514e0e548d8f2f` | `2098b2d0edf57dd9e173284d68a77d66` |
| `30_procesamiento/33_motor_template.html` | `8bc96c248d05ec8fdf7683f0d00b5be5` | `e3e9d8ef984b205703510cf8284f28f1` |
| `30_procesamiento/35_generar_trayectorias.R` | `ausente` | `e88bd747e4c49481eba04167b0eae213` |
| `30_procesamiento/35_trayectorias_template.html` | `ausente` | `14ea157628cbfbef15fa776a03338602` |
| `50_documentacion/activa/decisiones/20261211_decision_trayectorias.md` | `ausente` | `fbacc5c722211c6e497bc83eea8b6cb3` |
| `README.md` | `b9c824b166f06365b92e9a377b643add` | `e0c8959547bca7921bfa7ea1ebe19b84` |
| `tests/test_trayectorias.R` | `ausente` | `ab8ce7a441a7ba0313046d1d3376135f` |
| `docs/index.html` | `2ad1435ec7576bdf164697dd6c533563` | sin cambio (lo reescribe T2) |
| `docs/trayectorias.html` | `ausente` | `ausente` (lo crea T2) |

Después de T2, el md5 de `docs/index.html` cambia en cada corrida (lleva la fecha de generación y un base64 que no se repite); lo que se verifica es su payload (🔒1). El de `docs/trayectorias.html` no lleva fecha: T2 paso 6 lo mide con su esperado (y su rama) y FASE R lo compara con el blob commiteado.

Retranspilación del JSX (M-DERIVA, `mderiva.sh`): sobre `<H0>`, `template 5aadb12ff4803d73a45ffb1761b9ce54 2016 | retrans 5aadb12ff4803d73a45ffb1761b9ce54 2016 | distintas 0` (fuente: el contenedor y el log del encargo `20261211_pulido_motor`, medido en esta estación); después de T1, `template ceac9105b6f3874546f7050c4bbc33a5 2020 | retrans ceac9105b6f3874546f7050c4bbc33a5 2020 | distintas 0`; el JSX de `<H0>` contra el template de T1, `template ceac9105b6f3874546f7050c4bbc33a5 2020 | retrans 5aadb12ff4803d73a45ffb1761b9ce54 2016 | distintas 6` (calibración; fuente de las dos últimas: el contenedor).

Blobs de los archivos del kit en su `HEAD` `30dd8bb`, que en la estación son también los de su árbol (fuente: `git hash-object` y `git status --porcelain` de esas rutas, vacío, por el puente; se miden en H3):

| Ruta en el kit | Blob |
|---|---|
| `encargos_autonomos/medir.R` | `59c159066a5089c8710d45c25c9e32cc61829b46` |
| `encargos_autonomos/sonda_entorno.R` | `076855cea5d65a8dab3434c60018ac0ed9d79654` |
| `encargos_autonomos/98_indexar_encargos.R` | `dc4ac165c37b72e80615df1b5916c15cb096a398` |
| `plantillas/10_locale.R` | `fef0ed3ca3006d3a46386e68a053693e5743d20e` |

## 4. Invariantes 🔒, cada uno con su comando

1. 🔒 **El payload del motor no cambia.** Hasta T1, `<MEDIR>` con `--comando='git diff --no-renames --name-only <hash_inicial> HEAD -- docs'` → vacío (`--esperado=''`). Desde T2, `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/payload.sh <TMP> docs/index.html <TMP>/ref.html'` → `payload identico 10 bloques` (el JSON embebido en el motor nuevo es idéntico, bloque por bloque y sin la fecha de generación, al de `<H0>`). Calibración (T2 paso 2, antes del pipeline): `bash <TMP>/payload.sh <TMP> <TMP>/ref.html <TMP>/ref.html` → `payload identico 10 bloques`; y `bash <TMP>/payload.sh <TMP> <TMP>/viejo.html <TMP>/ref.html` → `payload distinto: meta regiones comunas sleps establecimientos territorial sin_vigente rbd alertas ` (el motor de `053656f`, anterior a 2026, a las alertas y a los nombres canónicos: la sonda dispara; la línea termina en un espacio) (fuente de las tres: el contenedor).
2. 🔒 **Segunda señal y paleta intactas.** `<MEDIR>` con `--comando='bash <TMP>/senal.sh'` → `senal 6`. Calibración (FASE 0 paso 11): `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`.
3. 🔒 **Sin atribución a la herramienta.** `<MEDIR>` con `--comando='bash <TMP>/atrib.sh c38448e HEAD'` → `atribucion 0`. Calibración (FASE 0 paso 11): `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`.
4. 🔒 **Privacidad de lo que entra.** Antes de cada commit (§6.2: `docs(encargo)`, T1, T2 y los `fix(auditoria)`), `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0 raya 0`. Calibración: `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1 raya 1`. En FASE R, con el staging vacío, 🔒4 se reporta con las mediciones hechas antes de cada commit (sus líneas del log), sin volver a correr `staged.sh`.
5. 🔒 **Nada fuera del alcance.** `<MEDIR>` con `--comando='bash <TMP>/alcance.sh <hash_inicial> HEAD <A>/50_0_alcance.txt'` → `fuera 0`. Calibración (FASE 0 paso 11): `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 18` (fuente: el clon; esas rutas son del encargo `20261210_categoria_2026_costa_central`).
6. 🔒 **Datos versionados intactos.** `<MEDIR>` con `--comando='git diff --no-renames --name-status <hash_inicial> HEAD -- 20_insumos 40_salidas'` → vacío (`--esperado=''`). Calibración (FASE 0 paso 11): el mismo comando entre `ce65caa` y `c5a1b16` → `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx` (fuente: el clon).
7. 🔒 **Cifras, alertas, cobertura vacía y trayectorias.** Las cuatro mediciones de PRUEBAS (§0.1 punto 6), cada una con `<MEDIR>`, `--timeout=560` y su esperado: `--comando='bash <TMP>/pruebas.sh <TMP>'`, `--comando='bash <TMP>/alertas.sh <TMP>'`, `--comando='bash <TMP>/cobertura.sh <TMP>'` y `--comando='bash <TMP>/trayectorias.sh <TMP>'` (fuente de las cuatro: el contenedor, después del pipeline con el parche). Calibraciones de la prueba nueva: antes del pipeline (T2 paso 2), `bash <TMP>/trayectorias.sh <TMP>` → `trayectorias_rc 1 / No existe docs/trayectorias.html.` (en `<H0>` la vista no existe); y después del pipeline (T2 paso 5 y FASE R paso 6), sobre una salida plantada (las dos vistas copiadas por `plantar.sh` a `<TMP>/plant`, con el primer conteo de Alto alterado igual en las dos), `bash <TMP>/trayectorias.sh <TMP> <TMP>/plant` → `trayectorias_rc 1 / Cifras distintas en el SLEP 1303.` (el primer SLEP del JSON: la prueba detecta un error en el sujeto, no en su propio recálculo; fuente de las dos: el contenedor). `pruebas.sh`, `alertas.sh` y `cobertura.sh` no tienen caso plantado propio: son pruebas existentes del proyecto y aquí se usan como regresión. `alertas.sh` se calibró con su copia plantada en el encargo `20261210_alertas_motor` y otra vez en `20261211_pulido_motor` (T2 paso 2, `alertas_rc 1`); `cobertura.sh`, con el paso 32 de partida en `20261211_pulido_motor` (T2 paso 3, `causa 1`); la auditoría y el spot-check son del commit `cf473eb` (2026-06-13), anterior a los expedientes de encargos, y los usan como regresión todos los encargos de 202612.

Un 🔒 que no se pudo medir va en el punto 4 de `## Cierre` como `FALLA (no medido: <causa>)`, nunca como PASA.

## 5. Grafo de tareas y alcance

- **Grafo:** T1 (código, decisión y prueba); T2 (regeneración, verificación y commit del motor y de la vista) requiere T1. FASE R y FASE L quedan fuera del grafo y corren siempre. Una tarea cuya dependencia no quedó completada, o quedó congelada, queda **no ejecutada (depende de Tn)**; la rama de paquetes de §0.2 condición 6 deja a T2 **no ejecutada (rama de paquetes)**.
- **T1, FASE 1.** ALCANCE: `00_run_all.R`, `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html`, `30_procesamiento/35_generar_trayectorias.R` (nuevo), `30_procesamiento/35_trayectorias_template.html` (nuevo), `50_documentacion/activa/decisiones/20261211_decision_trayectorias.md` (nuevo), `README.md` y `tests/test_trayectorias.R` (nuevo). Subagentes: 0.
- **T2, FASE 2.** ALCANCE: `docs/index.html` y `docs/trayectorias.html` (nuevo); los reescribe el pipeline. Lo que el pipeline y las pruebas escriben en `40_salidas/` y `tests/reportes/` está ignorado y no se commitea. Subagentes: 0.
- **FASE L** agrega `50_documentacion/encargos/50_indice_encargos.md` (lo crea o reescribe el indexador).

La unión de los ALCANCE, más el índice, es `<A>/50_0_alcance.txt` (§7), que usa 🔒5.

---

## 6. Formas comunes

### 6.1 Pre-registro

Desde FASE 0 paso 4, toda medición con valor esperado va por `<MEDIR>`, un `<MEDIR>` por tanda. Cada `esperado:` se copia de la sección del encargo que lo fija o se calcula con un comando, nunca de memoria. Un esperado que contiene un tabulador (las salidas de `--name-status` y `rev-list --left-right --count`) se pasa a `medir.R` con comillas ANSI-C de bash, convirtiendo cada tabulador del encargo en `\t`: por ejemplo, el esperado `0<TAB>0` de FASE 0 paso 6 se escribe `--esperado=$'0\t0'`. En este encargo el tabulador aparece como un tabulador real dentro de los acentos graves; un esperado con varias líneas se escribe con sus líneas unidas por ` / `, que es como `medir.R` escribe el `obtenido:`. Las mediciones sin pre-registro (FASE 0 pasos 1 a 3, FASE L paso 7; la primera medición de H3 lleva pre-registro a mano, §0.4) y los valores que solo se registran (`encargo_md5`, `hash_inicial`, `hash_final`, los hashes de T1 y T2, las horas de cada fase) van en líneas `dato:`. Cada sección `### FASE N` abre con `dato: inicio <salida de bash -c 'date -Iseconds'>` y cierra con `dato: fin <ídem>`, medida aparte.

### 6.2 Forma de todo commit

Un solo `git add --` con las rutas explícitas de la tarea, nunca carpetas; luego `<MEDIR>` con `--comando='git diff --cached --name-status --no-renames'` y el esperado de la tarea; luego `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0 raya 0` (🔒4); en T1, además, la lectura de nombres de personas de POLITICA §3 B-P sobre lo que pasa a versionarse: el ejecutor lee el staging en dos llamadas, `git diff --cached --no-renames -U0 -- 30_procesamiento/35_trayectorias_template.html` (unos 24 KB) y `git diff --cached --no-renames -U0 -- . ':!30_procesamiento/35_trayectorias_template.html'` (unos 26 KB entre los otros siete archivos; fuente de los tamaños: `wc -c` en el clon), porque una sola llamada de unos 50 KB pasaría el tope de salida de la herramienta de shell (la lectura en pocas llamadas responde a DP-02 del encargo `20261210_alertas_motor`), y declara en un `dato:` «sin nombres de personas» o, si los hay, solo `ruta:línea` de cada uno (nunca el nombre), y la tarea se congela (la sesión redactora no encontró ninguno; los nombres de regiones, comunas, Servicios Locales y establecimientos, también los que llevan el nombre de un personaje histórico, no son datos de personas); luego la edición del log con `comando:` y `esperado:` (§0.4), y por último, en otra tanda, `git commit -m "<mensaje>" -- <las rutas del git add>` (sin `-a`; con las rutas, nada más que la tarea entra al commit). Nunca `git add -A`, `git add .` ni `git add -f`. Mensajes, sin atribución:

- FASE 0: `docs(encargo): vista de trayectorias (sesion 35)`.
- T1: `feat(trayectorias): paso 35 con la vista de trayectorias de los SLEP y enlace desde el motor`.
- T2: `deploy(motor): publica la vista de trayectorias y el enlace del motor` (la forma del historial para publicar el motor).
- FASE R: `fix(auditoria): R-NN <hallazgo>`.
- FASE L: `docs(log): vista de trayectorias (sesion 35)` (sin `<MEDIR>`, FASE L paso 8).

### 6.3 Cierre de fase (cinco pasos fijos, en este orden)

1. **Verificación observable** de la tarea con `esperado:` y `obtenido:`.
2. **Regresión:** T1, `bash <TMP>/parse.sh` → `parse_ok` y M-DERIVA, que son las mediciones de T1 pasos 4 y 5 (no se repiten); T2, 🔒7 (§4), que son las de T2 paso 5. Los 🔒 del paso 4 de este cierre son los que cada tarea nombra en su último paso, medidos después del commit; en T1, 🔒2 se mide también antes del commit (T1 paso 4), y el punto 4 de `## Cierre` toma la medición del cierre.
3. **Chequeo de alcance**, antes de los `git add` de la tarea: `<MEDIR>` con `--comando='bash <TMP>/arbol.sh | head -1'` → en T1 `arbol 8` y en T2 `arbol 2` (fuente: `git status` en el clon con la secuencia de este encargo; la lista completa de `bash <TMP>/arbol.sh` va como `dato:` y debe ser exactamente lo que la tarea toca, contado como `git status --porcelain --no-renames` lo imprime: un archivo nuevo como `??`); y `<MEDIR>` con `--comando='md5sum <EXP>/50_encargo.md'` → la forma exacta que imprimió FASE 0 paso 6.
4. **Commit** con la forma de §6.2; después del commit, 🔒2, 🔒3, 🔒5, 🔒6 y `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`; 🔒1 con su forma de la tarea.
5. **Sección del log** cerrada con los rótulos de §9.3 y `dato: fin`.

---

## 7. Piezas incrustadas (FASE 0 paso 5 las extrae)

Cada pieza va entre una línea `<!-- pieza:<nombre> -->` y una línea `<!-- fin:<nombre> -->`, dentro de una cerca de cinco acentos graves que el extractor quita. Se usan sin editarlas (razón: lo auditado es lo de este encargo, y una pieza extraída sale con fin de línea LF; excepción: ninguna). md5 de cada pieza extraída (fuente: `md5sum` sobre la extracción de esta versión del encargo con `extraer.sh`, en el contenedor de la sesión redactora):

| Pieza | Destino | md5 |
|---|---|---|
| `extraer.sh` | `<TMP>/extraer.sh` | `80ce4a2231080fd94e2535622c1ed727` |
| `arbol.sh` | `<TMP>/arbol.sh` | `f43400ca4317591f29bc972097a3938c` |
| `atrib.sh` | `<TMP>/atrib.sh` | `b95575ba1b06327f9384b9ef02907061` |
| `staged.sh` | `<TMP>/staged.sh` | `c0d3ad5d6ff711747ff1758a74f99353` |
| `alcance.sh` | `<TMP>/alcance.sh` | `9f7351991259a1a4507387a4eacd7bcb` |
| `privacidad.sh` | `<TMP>/privacidad.sh` | `c1c8e69a4fa624a3cde7c322ab683758` |
| `anclas.sh` | `<TMP>/anclas.sh` | `0e5eb2f81f76a70035ccc183ac709307` |
| `senal.sh` | `<TMP>/senal.sh` | `7dbb5e7600044b6748a4225db9d2fcf2` |
| `mderiva.sh` | `<TMP>/mderiva.sh` | `db687a4ee710475e7e7eeaa5af9f8aa1` |
| `babel.sh` | `<TMP>/babel.sh` | `d54c293e1a315d9f368fa251f4658c2c` |
| `entorno.sh` | `<TMP>/entorno.sh` | `4996a3b3faf2fd74cbf2a63834bd44d9` |
| `esfuerzo.sh` | `<TMP>/esfuerzo.sh` | `c504a4b4342626150619a0f0f51272f5` |
| `parse.sh` | `<TMP>/parse.sh` | `1350a52b53edd8880f5777894616d392` |
| `pipeline.sh` | `<TMP>/pipeline.sh` | `d98c62e39fc4f47edf03a0dac335cf4d` |
| `pruebas.sh` | `<TMP>/pruebas.sh` | `c6bf466186c6081813c9f2585b047eb5` |
| `alertas.sh` | `<TMP>/alertas.sh` | `af03d3b348a593fbcc0716b7c5085b60` |
| `cobertura.sh` | `<TMP>/cobertura.sh` | `f0e013f7464d1175ae28d659319f7fa6` |
| `trayectorias.sh` | `<TMP>/trayectorias.sh` | `f36ba6c83aaf7b9025c8817ef7d462eb` |
| `plantar.sh` | `<TMP>/plantar.sh` | `a4428739cfe001ee05220ff8b67f78b8` |
| `payload.sh` | `<TMP>/payload.sh` | `bfa6ec46105910b1651a3d4595f8836a` |
| `payload.R` | `<TMP>/payload.R` | `dc9ba6f45ec0fd0d48880c5a51558afa` |
| `babel.config.json` | `<TMP>/babel.config.json` | `deba4b98f27f9c1db7b19787a7762bc1` |
| `trayectorias.patch` | `<TMP>/trayectorias.patch` | `355609dc797ffd347558a47fb27d07e5` |
| `50_0_alcance.txt` | `<A>/50_0_alcance.txt` | `9d6e2f6885759331b232497c3449a0b2` |
| `50_0_entorno_esperado.txt` | `<A>/50_0_entorno_esperado.txt` | `d50ecc37a6273a40759200b981d9c0c7` |

`extraer.sh` es la única que no se extrae con `extraer.sh`: FASE 0 paso 5 la extrae con `sed`. **Desviación declarada del protocolo §2.5 paso 2 y §2.7 paso 4:** `arbol.sh` filtra, además del expediente y de `.claude/settings.local.json`, los dos registros de la sesión 35 en `50_documentacion/andamios/` (§1), que la sesión redactora escribe en la estación y no pertenecen a ninguna tarea. **Desviación declarada del protocolo §2.13.5 punto 2:** las sondas van a `<TMP>` y no a `<A>`, porque son medios de un solo uso con su md5 fijado aquí; el encargo versionado las conserva. La sonda en R abre con la guarda de locale del proyecto (`10_utils/10_locale.R`), y se corre desde la raíz. Los auxiliares escriben en `<TMP>` sus listas intermedias. Los `grep -c` de los auxiliares salen con código `1` sin coincidencias: los `.sh` no usan `set -e` (salvo `extraer.sh`) y terminan con `exit 0`.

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

Conteo del árbol fuera del expediente, de `.claude/settings.local.json` y de los registros de la sesión 35 (precondiciones, cierres de fase, FASE R y FASE L); con `archivo`, sobre una lista plantada.

<!-- pieza:arbol.sh -->
`````bash
#!/bin/bash
# Uso: bash arbol.sh | bash arbol.sh archivo <lista>. Cuenta las lineas de git status (o de la lista) fuera del expediente,
# de .claude/settings.local.json y de los registros de la sesion 35 en andamios/, y las imprime debajo del conteo.
d="50_documentacion/encargos/202612/20261211_trayectorias"
t="$(dirname "$0")"
if [ "$1" = archivo ]; then tr -d '\r' < "$2" > "$t/arbol_lineas.txt"; else git status --porcelain --no-renames --untracked-files=all > "$t/arbol_lineas.txt"; fi
grep -v "^?? $d/" "$t/arbol_lineas.txt" | grep -vxF '?? .claude/settings.local.json' \
  | grep -vE '^\?\? 50_documentacion/andamios/20261211_(errores_asistente|pendientes)_sesion35\.md$' > "$t/arbol_final.txt"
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

🔒4: RUT, atribución y raya larga en las líneas agregadas del staging (la raya, fuera del expediente de encargos), o en un archivo plantado.

<!-- pieza:staged.sh -->
`````bash
#!/bin/bash
# Uso: bash staged.sh | bash staged.sh plantado <archivo>. Lineas agregadas en el staging (o en un archivo) con patron de RUT de R3,
# con atribucion a la herramienta (patron canonico de SETTINGS 1.2.6) y con raya larga; la raya se cuenta fuera del expediente
# de encargos, porque el encargo cita como contexto del parche lineas del README con raya que no cambia.
r='(^|[^0-9])[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]([^0-9]|$)'
p='^[[:space:]]*(co-authored-by:.*(claude|anthropic)|claude-session:|(🤖[[:space:]]*)?generated with .?claude)'
t="$(dirname "$0")"
if [ "$1" = plantado ]; then
  sed 's/^/+/' "$2" > "$t/staged_lineas.txt"; cp "$t/staged_lineas.txt" "$t/staged_raya.txt"
else
  git diff --cached --no-renames -U0 | grep -E '^\+' | grep -v '^+++' > "$t/staged_lineas.txt"
  git diff --cached --no-renames -U0 -- . ':!50_documentacion/encargos' | grep -E '^\+' | grep -v '^+++' > "$t/staged_raya.txt"
fi
a=$(grep -cE "$r" "$t/staged_lineas.txt")
b=$(cut -c2- "$t/staged_lineas.txt" | awk -v p="$p" 'tolower($0) ~ p' | wc -l | tr -d ' ')
c=$(grep -c "$(printf '\342\200\224')" "$t/staged_raya.txt")
echo "rut $a atribucion $b raya $c"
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
d="50_documentacion/encargos/202612/20261211_trayectorias"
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

H4 y T1 paso 3: md5 de las 10 rutas de §3, en su orden.

<!-- pieza:anclas.sh -->
`````bash
#!/bin/bash
# Uso: bash anclas.sh. md5 de las rutas de la seccion 3, en ese orden; "ausente" si la ruta no existe.
for f in 00_run_all.R 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html \
         30_procesamiento/35_generar_trayectorias.R 30_procesamiento/35_trayectorias_template.html \
         50_documentacion/activa/decisiones/20261211_decision_trayectorias.md README.md tests/test_trayectorias.R \
         docs/index.html docs/trayectorias.html; do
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

#### `esfuerzo.sh`

H2: valor de `CLAUDE_CODE_EFFORT_LEVEL` visto desde R (la sonda del kit solo dice si está definida).

<!-- pieza:esfuerzo.sh -->
`````bash
#!/bin/bash
# Uso: bash esfuerzo.sh. Valor de CLAUDE_CODE_EFFORT_LEVEL visto desde R (la variable manda sobre --effort), o "ausente".
Rscript --no-init-file -e "cat(Sys.getenv('CLAUDE_CODE_EFFORT_LEVEL', 'ausente'), '\n', sep = '')" 2>/dev/null | tr -d '\r'
exit 0
`````
<!-- fin:esfuerzo.sh -->

#### `parse.sh`

Regresión de T1 y FASE R: sintaxis de `00_run_all.R`, del paso 35, de la prueba nueva y de la sonda `payload.R`.

<!-- pieza:parse.sh -->
`````bash
#!/bin/bash
# Uso: bash parse.sh. Analiza la sintaxis de los .R que cambia T1 y de la sonda del payload de <TMP>. La ruta de la
# sonda va como argumento (no dentro de -e) para que Git Bash la convierta a la forma de Windows.
Rscript --no-init-file -e "for (f in c('00_run_all.R', '30_procesamiento/35_generar_trayectorias.R', 'tests/test_trayectorias.R', commandArgs(TRUE)[1])) invisible(parse(f)); cat('parse_ok\n')" "$(dirname "$0")/payload.R" 2>&1 | tr -d '\r'
exit 0
`````
<!-- fin:parse.sh -->

#### `pipeline.sh`

T2 paso 3: `run_all()` con su código, los pasos OK, los avisos y las líneas de cobertura parcial, de alertas y del paso 35.

<!-- pieza:pipeline.sh -->
`````bash
#!/bin/bash
# Uso: bash pipeline.sh <tmp>. Corre run_all() (pasos 30 a 33 y 35) desde la raiz con Rscript --no-init-file,
# guarda la salida en <tmp>/run_all.txt e imprime el codigo, los pasos OK, los avisos, la linea de cobertura
# parcial y la de alertas del resumen del paso 33 y la linea final del paso 35, con los espacios seguidos reducidos a uno.
t="$1"
Rscript --no-init-file -e "source('00_run_all.R'); run_all()" > "$t/run_all.txt" 2>&1
echo "rc $?"
echo "ok_pasos $(grep -cE '\[run_all\] \[INFO\] Paso 3[0-5] OK' "$t/run_all.txt")"
echo "avisos $(grep -ciE 'warning|advertencia' "$t/run_all.txt")"
grep -m1 'Cobertura parcial: 2026' "$t/run_all.txt" | tr -d '\r' | sed 's/^ *//; s/  */ /g'
grep -m1 'Alertas: ' "$t/run_all.txt" | tr -d '\r' | sed 's/^ *//; s/  */ /g'
grep -m1 '35_generar_trayectorias.R: OK' "$t/run_all.txt" | tr -d '\r' | sed 's/^ *//; s/  */ /g'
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

#### `cobertura.sh`

🔒7 (T2 paso 5 y FASE R): prueba de cobertura vacía, con su código, su veredicto y la causa del defecto que corrigió el encargo `20261211_pulido_motor`.

<!-- pieza:cobertura.sh -->
`````bash
#!/bin/bash
# Uso: bash cobertura.sh <tmp> [<carpeta>]. Corre tests/test_cobertura_vacia.R desde la raiz (con <carpeta> como
# carpeta alternativa de los pasos 32 y 33, para la calibracion), guarda su salida en <tmp>/cobertura.txt e imprime
# su codigo, su veredicto (la linea "=== COBERTURA VACIA OK ... ===" o el paso que fallo) y cuantas veces aparece
# la causa del defecto que corrige el encargo (la columna cod_slep ausente).
t="$1"
if [ -n "$2" ]; then Rscript --no-init-file tests/test_cobertura_vacia.R "$2" > "$t/cobertura.txt" 2>&1; else Rscript --no-init-file tests/test_cobertura_vacia.R > "$t/cobertura.txt" 2>&1; fi
echo "cobertura_rc $?"
grep -m1 -oE '=== COBERTURA VACIA OK.*===|Paso 3[23] con COBERTURA_PARCIAL vacia' "$t/cobertura.txt" | tr -d '\r'
echo "causa $(grep -c 'Column .cod_slep. not found' "$t/cobertura.txt")"
exit 0
`````
<!-- fin:cobertura.sh -->

#### `trayectorias.sh`

🔒7 (T2 pasos 2 y 5 y FASE R): prueba nueva de la vista de trayectorias, sobre la raíz o sobre la carpeta plantada, con su código y su veredicto.

<!-- pieza:trayectorias.sh -->
`````bash
#!/bin/bash
# Uso: bash trayectorias.sh <tmp> [<carpeta>]. Corre tests/test_trayectorias.R desde la raiz (con <carpeta> como origen
# alternativo de las dos vistas, para la calibracion con una salida plantada), guarda su salida en <tmp>/trayectorias.txt
# e imprime su codigo y su veredicto: la linea "=== TRAYECTORIAS OK" o el mensaje del stop() de la primera discrepancia.
t="$1"
if [ -n "$2" ]; then Rscript --no-init-file tests/test_trayectorias.R "$2" > "$t/trayectorias.txt" 2>&1; else Rscript --no-init-file tests/test_trayectorias.R > "$t/trayectorias.txt" 2>&1; fi
echo "trayectorias_rc $?"
grep -m1 -E '=== TRAYECTORIAS OK|^Error' "$t/trayectorias.txt" | tr -d '\r' | sed -E 's/^Error[^:]*: //'
exit 0
`````
<!-- fin:trayectorias.sh -->

#### `plantar.sh`

🔒7 (T2 paso 5): copia las dos vistas publicadas a `<TMP>/plant` con un conteo de Alto alterado, para calibrar la prueba nueva con una salida defectuosa.

<!-- pieza:plantar.sh -->
`````bash
#!/bin/bash
# Uso: bash plantar.sh <tmp>. Copia las dos vistas publicadas a <tmp>/plant/docs y <tmp>/plant/40_salidas, con el primer
# conteo de Alto del JSON alterado igual en las dos (un 9 delante), e imprime cuantas lineas cambiaron en cada copia.
for d in docs 40_salidas; do
  mkdir -p "$1/plant/$d"
  sed '0,/"alto":\[/s/"alto":\[\([0-9]*\)/"alto":[9\1/' "$d/trayectorias.html" > "$1/plant/$d/trayectorias.html"
  echo "$d $(diff "$d/trayectorias.html" "$1/plant/$d/trayectorias.html" | grep -c '^>')"
done
exit 0
`````
<!-- fin:plantar.sh -->

#### `payload.sh`

🔒1: envoltorio de `payload.R` (los avisos de la guarda de locale a un archivo).

<!-- pieza:payload.sh -->
`````bash
#!/bin/bash
# Uso: bash payload.sh <tmp> <html_nuevo> <html_referencia>. Corre payload.R desde la raiz;
# los avisos de la guarda de locale van a <tmp>/payload_err.txt.
Rscript --no-init-file "$1/payload.R" "$2" "$3" 2> "$1/payload_err.txt" | tr -d '\r'
exit 0
`````
<!-- fin:payload.sh -->

#### `payload.R`

🔒1: compara, bloque por bloque y sin la fecha de generación, el JSON embebido de dos motores.

<!-- pieza:payload.R -->
`````r
source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("payload")
# payload.R (pieza del encargo 20261211_trayectorias)
# Uso, desde la raiz del repositorio:
#   Rscript --no-init-file payload.R <html_nuevo> <html_referencia>
# Extrae el JSON embebido de los dos motores (atob de gzip en base64) y los
# compara bloque por bloque, sin la fecha de generacion. Imprime una linea:
#   payload identico <n> bloques | payload distinto: <bloques que difieren>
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
b <- union(names(r), names(n))
dif <- b[!vapply(b, function(k) identical(n[[k]], r[[k]]), logical(1))]
if (length(dif) == 0) cat("payload identico", length(b), "bloques\n") else cat("payload distinto:", paste(dif, collapse = " "), "\n")
`````
<!-- fin:payload.R -->

#### `babel.config.json`

Configuración de Babel (runtime clásico), la de la cabecera de `33_app.jsx`.

<!-- pieza:babel.config.json -->
`````json
{ "presets": [["@babel/preset-react", { "runtime": "classic" }]] }
`````
<!-- fin:babel.config.json -->

#### `trayectorias.patch`

Parche de T1 (`git apply`): `00_run_all.R`, `33_app.jsx` y su template retranspilado, el paso 35 y su plantilla, la decisión nueva, `README.md` y `tests/test_trayectorias.R`. Lo redactó y lo simuló la sesión redactora (§1).

<!-- pieza:trayectorias.patch -->
`````diff
diff --git a/00_run_all.R b/00_run_all.R
index 7a0fdf2..37f3534 100644
--- a/00_run_all.R
+++ b/00_run_all.R
@@ -7,6 +7,7 @@
 #   31. 31_leer_normalizar.R       lee 7 xlsx, normaliza categoria, cruza RBD
 #   32. 32_agregar_territorial.R   conteo de EE por territorio x nivel x anio
 #   33. 33_generar_html.R          motor HTML autocontenido (producto final)
+#   35. 35_generar_trayectorias.R  vista de trayectorias de los SLEP (enlazada desde el motor)
 #
 # Solo orquesta: cero logica de negocio, no modifica scripts de estacion,
 # sin cache automatico por timestamp (saltar pasos es decision explicita).
@@ -46,7 +47,7 @@ source(file.path(raiz, "10_utils", "10_configuracion.R"))
 # Definicion de pasos
 # ============================================================================
 # Cada paso: id (entero, coincide con el prefijo del script), etiqueta
-# (descriptiva), ruta (relativa a la raiz). Los cuatro scripts existen; su
+# (descriptiva), ruta (relativa a la raiz). Los cinco scripts existen; su
 # presencia se valida en tiempo de ejecucion, no al definir PASOS.
 
 PASOS <- list(
@@ -57,7 +58,9 @@ PASOS <- list(
   list(id = 32L, etiqueta = "Agregar territorial (conteo de EE)",
        ruta = file.path("30_procesamiento", "32_agregar_territorial.R")),
   list(id = 33L, etiqueta = "Generar motor HTML autocontenido",
-       ruta = file.path("30_procesamiento", "33_generar_html.R"))
+       ruta = file.path("30_procesamiento", "33_generar_html.R")),
+  list(id = 35L, etiqueta = "Generar vista de trayectorias de los SLEP",
+       ruta = file.path("30_procesamiento", "35_generar_trayectorias.R"))
 )
 
 
@@ -67,7 +70,7 @@ PASOS <- list(
 
 #' Ejecutar el pipeline completo o un subconjunto de pasos.
 #'
-#' Los pasos se identifican por su numero de prefijo (30, 31, 32, 33).
+#' Los pasos se identifican por su numero de prefijo (30, 31, 32, 33, 35).
 #'
 #' @param from Integer. Primer paso a ejecutar (default: el menor disponible).
 #' @param to Integer. Ultimo paso a ejecutar (default: el mayor disponible).
diff --git a/30_procesamiento/33_app.jsx b/30_procesamiento/33_app.jsx
index 31dfdf3..1d4f85f 100644
--- a/30_procesamiento/33_app.jsx
+++ b/30_procesamiento/33_app.jsx
@@ -717,6 +717,10 @@ function Header() {
             Medio, Medio-Bajo, Insuficiente), comparando comunas, SLEPs, regiones o un
             establecimiento individual.
           </p>
+          {/* sesión 35: enlace a la vista de trayectorias (paso 35, misma carpeta) */}
+          <p className="app-enlace">
+            <a href="trayectorias.html">Ver las trayectorias de los Servicios Locales</a>
+          </p>
           {/* #15 (D-S33-9): aviso de cobertura parcial, uno por año parcial */}
           {CatData.COBERTURA.map((c) => (
             <p key={c.anio} className="app-aviso-cobertura" role="note">
diff --git a/30_procesamiento/33_motor_template.html b/30_procesamiento/33_motor_template.html
index 6c2c3c2..5ad022b 100644
--- a/30_procesamiento/33_motor_template.html
+++ b/30_procesamiento/33_motor_template.html
@@ -197,6 +197,10 @@ body {
   background: rgba(255,246,224,0.08);
 }
 .app-aviso-cobertura strong { font-weight: var(--fw-bold); }
+.app-enlace { margin: var(--space-3) 0 0; font-size: var(--fs-body); }
+.app-enlace a { color: var(--cream); text-decoration: underline; text-underline-offset: 3px; }
+.app-enlace a:hover { color: var(--paper); }
+.app-enlace a:focus-visible { outline: 2px solid var(--coral); outline-offset: 2px; }
 
 /* Main */
 .app-main { flex: 1; max-width: 1600px; margin: 0 auto; width: 100%; }
@@ -1618,7 +1622,11 @@ function Header() {
     className: "app-subtitle"
   }, "Datos " + fmtRangoAnios(CatData.YEARS) + " · Sistema de Aseguramiento de la Calidad de la Educación"), /*#__PURE__*/React.createElement("p", {
     className: "app-objective"
-  }, "Herramienta de análisis interno del SLEP Costa Central para visualizar cómo se distribuyen los establecimientos según su ", /*#__PURE__*/React.createElement("strong", null, "Categoría de Desempeño"), " (Alto, Medio, Medio-Bajo, Insuficiente), comparando comunas, SLEPs, regiones o un establecimiento individual."), CatData.COBERTURA.map(c => /*#__PURE__*/React.createElement("p", {
+  }, "Herramienta de análisis interno del SLEP Costa Central para visualizar cómo se distribuyen los establecimientos según su ", /*#__PURE__*/React.createElement("strong", null, "Categoría de Desempeño"), " (Alto, Medio, Medio-Bajo, Insuficiente), comparando comunas, SLEPs, regiones o un establecimiento individual."), /*#__PURE__*/React.createElement("p", {
+    className: "app-enlace"
+  }, /*#__PURE__*/React.createElement("a", {
+    href: "trayectorias.html"
+  }, "Ver las trayectorias de los Servicios Locales")), CatData.COBERTURA.map(c => /*#__PURE__*/React.createElement("p", {
     key: c.anio,
     className: "app-aviso-cobertura",
     role: "note"
diff --git a/30_procesamiento/35_generar_trayectorias.R b/30_procesamiento/35_generar_trayectorias.R
new file mode 100644
index 0000000..fd916f1
--- /dev/null
+++ b/30_procesamiento/35_generar_trayectorias.R
@@ -0,0 +1,159 @@
+# 35_generar_trayectorias.R
+# ----------------------------------------------------------------------------
+# Construye la vista de trayectorias de los Servicios Locales: una barra por
+# Servicio Local que reparte sus establecimientos categorizados entre
+# Insuficiente y Medio-Bajo (a la izquierda) y Medio y Alto (a la derecha), y
+# se desliza al recorrer los años (decisión del titular, sesión 35).
+#
+# Insumos (40_salidas/intermedios/):
+#   - categoria_rbd.parquet          (categoría por establecimiento×nivel×anio)
+#   - sleps_chile.parquet            (catálogo de SLEP × RBD, con año de traspaso)
+#   - establecimientos_chile.parquet (dependencia vigente, para el referente)
+#   - comunas_chile.parquet          (región de cada comuna, con su nombre)
+#   y 30_procesamiento/35_trayectorias_template.html.
+#
+# Salidas:
+#   - 40_salidas/trayectorias.html  (producto canónico; enlace a motor_categoria.html)
+#   - docs/trayectorias.html        (publicación en GitHub Pages; enlace a index.html)
+#   Las dos difieren solo en el enlace de vuelta al motor.
+#
+# Reglas:
+#   - Conteo de establecimientos, sin ponderar por matrícula (invariante).
+#   - Denominador: los establecimientos con una de las cuatro categorías;
+#     los sin categoría (s/i) quedan fuera, como en el motor.
+#   - Referente municipal: establecimientos con dependencia municipal en el
+#     directorio vigente (cod_depe2 "1") que no están en el catálogo de SLEP.
+#   - Cobertura parcial (D-S33-9): los años de COBERTURA_PARCIAL quedan solo
+#     para los SLEP declarados (el referente no los tiene), como en el paso 32;
+#     la vista avisa que el resto llega con la base nacional. Con la lista
+#     vacía no hay aviso.
+#   - Años por nivel: la vista ofrece en cada nivel solo los años con
+#     categoría (Educación Media empieza en 2017).
+#   - Grupo inicial: los SLEP de la región del Servicio Local propio
+#     (COD_SLEP_PROPIO); después, uno por cohorte de traspaso.
+#
+# Uso:
+#   source(here::here("30_procesamiento", "35_generar_trayectorias.R"))
+# ----------------------------------------------------------------------------
+
+library(here)
+source(here::here("10_utils", "10_configuracion.R"))  # guarda de locale UTF-8 (POLITICA 5.2bis)
+
+# Servicio Local propio: fija el grupo inicial (su región).
+COD_SLEP_PROPIO <- "503"
+CAT4 <- c("INSUFICIENTE", "MEDIO-BAJO", "MEDIO", "ALTO")
+
+message("[35] Generando la vista de trayectorias...")
+
+ruta_int <- function(f) here::here("40_salidas", "intermedios", f)
+rbd_cat <- arrow::read_parquet(ruta_int("categoria_rbd.parquet")) |>
+  dplyr::transmute(rbd = as.character(rbd), nivel, anio = as.integer(anio), categoria)
+sleps <- arrow::read_parquet(ruta_int("sleps_chile.parquet")) |>
+  dplyr::distinct(cod_slep = as.character(cod_slep), nombre_slep,
+                  anio_traspaso = as.integer(anio_traspaso),
+                  cod_com_rbd = as.character(cod_com_rbd), rbd = as.character(rbd))
+estab <- arrow::read_parquet(ruta_int("establecimientos_chile.parquet")) |>
+  dplyr::transmute(rbd = as.character(rbd), cod_depe2 = as.character(cod_depe2))
+comunas <- arrow::read_parquet(ruta_int("comunas_chile.parquet")) |>
+  dplyr::distinct(cod_com_rbd = as.character(cod_com_rbd),
+                  cod_reg_rbd = as.character(cod_reg_rbd), nom_reg_rbd)
+
+stopifnot(
+  "categoria_rbd trae una categoria desconocida" =
+    all(rbd_cat$categoria %in% c(CAT4, "s/i")),
+  "el SLEP propio no esta en el catalogo" = COD_SLEP_PROPIO %in% sleps$cod_slep
+)
+
+# Distribución por grupo, nivel y año (solo las cuatro categorías).
+distribuir <- function(df, por) {
+  d <- df |>
+    dplyr::filter(categoria %in% CAT4) |>
+    dplyr::count(dplyr::across(dplyr::all_of(c(por, "nivel", "anio"))), categoria) |>
+    tidyr::pivot_wider(names_from = categoria, values_from = n, values_fill = 0L)
+  for (k in CAT4) if (!k %in% names(d)) d[[k]] <- 0L
+  d |>
+    dplyr::mutate(dplyr::across(dplyr::all_of(CAT4), as.integer),
+                  n = ALTO + MEDIO + `MEDIO-BAJO` + INSUFICIENTE) |>
+    dplyr::arrange(dplyr::across(dplyr::all_of(c(por, "nivel", "anio"))))
+}
+
+d_slep <- distribuir(dplyr::inner_join(rbd_cat, dplyr::distinct(sleps, cod_slep, rbd),
+                                       by = "rbd", relationship = "many-to-many"),
+                     "cod_slep")
+
+# Región de cada SLEP: la de la mayoría de sus comunas (un SLEP no cruza regiones).
+reg_slep <- sleps |>
+  dplyr::distinct(cod_slep, cod_com_rbd) |>
+  dplyr::inner_join(comunas, by = "cod_com_rbd") |>
+  dplyr::count(cod_slep, cod_reg_rbd, nom_reg_rbd) |>
+  dplyr::slice_max(n, n = 1, by = cod_slep, with_ties = FALSE)
+cat_slep <- sleps |>
+  dplyr::distinct(cod_slep, nombre_slep, anio_traspaso) |>
+  dplyr::left_join(dplyr::select(reg_slep, cod_slep, cod_reg_rbd, nom_reg_rbd), by = "cod_slep") |>
+  dplyr::arrange(anio_traspaso, nombre_slep)
+stopifnot(
+  "un SLEP aparece con mas de un nombre o traspaso" = !anyDuplicated(cat_slep$cod_slep),
+  "un SLEP quedo sin region" = !anyNA(cat_slep$cod_reg_rbd)
+)
+
+muni <- estab |> dplyr::filter(cod_depe2 == "1", !rbd %in% sleps$rbd)
+d_ref <- distribuir(dplyr::mutate(dplyr::inner_join(rbd_cat, muni, by = "rbd"), g = "ref"), "g")
+
+# Cobertura parcial (D-S33-9), como el paso 32: un anio parcial solo queda para
+# los SLEP declarados; el referente no lo tiene hasta la base nacional.
+anios_parciales <- as.integer(names(COBERTURA_PARCIAL))
+declarado <- function(cod, anio) {
+  vapply(seq_along(cod), function(i) {
+    !anio[i] %in% anios_parciales ||
+      cod[i] %in% as.character(COBERTURA_PARCIAL[[as.character(anio[i])]])
+  }, logical(1))
+}
+d_slep <- d_slep[declarado(d_slep$cod_slep, d_slep$anio), ]
+d_ref <- d_ref[!d_ref$anio %in% anios_parciales, ]
+
+fila <- function(d) list(nivel = I(d$nivel), anio = I(d$anio), n = I(d$n), alto = I(d$ALTO),
+                         medio = I(d$MEDIO), mb = I(d$`MEDIO-BAJO`), insuf = I(d$INSUFICIENTE))
+propio <- cat_slep[cat_slep$cod_slep == COD_SLEP_PROPIO, ]
+cobertura <- lapply(names(COBERTURA_PARCIAL), function(a) {
+  cods <- as.character(COBERTURA_PARCIAL[[a]])
+  list(anio = as.integer(a), sleps = I(cods),
+       nombres = I(cat_slep$nombre_slep[match(cods, cat_slep$cod_slep)]))
+})
+anios_de <- function(nv) I(sort(unique(c(d_slep$anio[d_slep$nivel == nv], d_ref$anio[d_ref$nivel == nv]))))
+DATA <- list(
+  anios = I(sort(unique(c(d_slep$anio, d_ref$anio)))),
+  anios_nivel = list(basica = anios_de("basica"), media = anios_de("media")),
+  region_inicial = list(cod = propio$cod_reg_rbd, nom = propio$nom_reg_rbd),
+  cobertura = cobertura,
+  sleps = lapply(seq_len(nrow(cat_slep)), function(i) {
+    cs <- cat_slep[i, ]
+    c(list(cod = cs$cod_slep, nom = cs$nombre_slep, traspaso = cs$anio_traspaso,
+           region = cs$cod_reg_rbd),
+      fila(d_slep[d_slep$cod_slep == cs$cod_slep, ]))
+  }),
+  referente = fila(d_ref)
+)
+json <- jsonlite::toJSON(DATA, auto_unbox = TRUE, na = "null")
+
+plantilla_path <- here::here("30_procesamiento", "35_trayectorias_template.html")
+plantilla <- paste(readLines(plantilla_path, encoding = "UTF-8", warn = FALSE), collapse = "\n")
+for (ph in c("__DATA__", "__ENLACE_MOTOR__")) {
+  if (!grepl(ph, plantilla, fixed = TRUE)) stop("La plantilla no contiene el placeholder ", ph, ".")
+}
+html <- sub("__DATA__", json, plantilla, fixed = TRUE)
+
+escribir <- function(ruta, enlace) {
+  dir.create(dirname(ruta), recursive = TRUE, showWarnings = FALSE)
+  con <- file(ruta, open = "wb")
+  writeBin(charToRaw(enc2utf8(gsub("__ENLACE_MOTOR__", enlace, html, fixed = TRUE))), con)
+  close(con)
+  message(sprintf("    OK: %s (%.0f KB)", fs::path_rel(ruta, here::here()), file.info(ruta)$size / 1024))
+}
+escribir(here::here("40_salidas", "trayectorias.html"), "motor_categoria.html")
+escribir(here::here("docs", "trayectorias.html"), "index.html")
+
+message(sprintf(
+  "35_generar_trayectorias.R: OK. SLEP %d (filas %d), referente %d filas, anios %s, region inicial %s (%d SLEP)",
+  nrow(cat_slep), nrow(d_slep), nrow(d_ref), paste(DATA$anios, collapse = " "), propio$cod_reg_rbd,
+  sum(cat_slep$cod_reg_rbd == propio$cod_reg_rbd)
+))
diff --git a/30_procesamiento/35_trayectorias_template.html b/30_procesamiento/35_trayectorias_template.html
new file mode 100644
index 0000000..c5e2f06
--- /dev/null
+++ b/30_procesamiento/35_trayectorias_template.html
@@ -0,0 +1,310 @@
+<!DOCTYPE html>
+<html lang="es">
+<head>
+<meta charset="utf-8">
+<meta name="viewport" content="width=device-width, initial-scale=1">
+<title>Trayectorias de los Servicios Locales: Categoría de Desempeño</title>
+<style>
+:root{--cream:#FFF6E0;--paper:#FFFFFF;--line:#E7DFC9;--ink:#1C1212;--ink2:#2E2230;--fg3:#5E5E5E;--b2:#8A7F68;
+--hdr:#0B3A5C;--coral:#E88663;--plum:#4A2746;--cream200:#F4E9CC;--cream50:#FFFBEF;
+--ins:#D0112D;--mb:#E05D2F;--med:#2A8FD9;--alto:#0062A0;--ins-txt:#B30F27;
+--font:system-ui,-apple-system,"Segoe UI",Roboto,"Helvetica Neue",Arial,sans-serif}
+*{box-sizing:border-box}
+body{margin:0;background:var(--cream);color:var(--ink);font:15px/1.5 var(--font)}
+header{background:var(--hdr);color:var(--cream);padding:26px 40px 20px;border-bottom:4px solid var(--coral)}
+header h1{margin:0;font-size:26px}
+header p{margin:6px 0 0;color:#DCE6EC;font-size:14px;max-width:920px}
+header .volver{display:inline-block;margin-bottom:10px;color:var(--cream);font-size:14px;text-decoration:underline;text-underline-offset:3px}
+header .volver:hover{color:#FFFFFF}
+header .volver:focus-visible{outline:2px solid var(--coral);outline-offset:2px}
+footer{max-width:1240px;margin:0 auto;padding:0 32px 32px;font-size:13px;color:var(--fg3)}
+main{max-width:1240px;margin:0 auto;padding:18px 32px 48px}
+.barra{position:sticky;top:0;z-index:5;display:flex;flex-direction:column;gap:14px;background:var(--paper);
+  border:1px solid var(--line);border-radius:8px;padding:12px 16px;margin-bottom:18px;box-shadow:0 2px 8px rgba(74,39,70,.06)}
+.lbl{font-size:13px;color:var(--fg3);margin-right:8px}
+.seg{display:inline-flex;flex-wrap:nowrap;white-space:nowrap;background:var(--cream200);border-radius:8px;padding:3px;gap:2px;align-items:center}
+.seg button{border:0;background:transparent;padding:6px 12px;border-radius:6px;font:inherit;color:var(--ink2);cursor:pointer}
+.seg button small{color:var(--fg3);margin-left:4px}
+.seg button[aria-pressed=true]{background:var(--paper);box-shadow:0 1px 3px rgba(0,0,0,.12);font-weight:600}
+.seg .hueco{color:var(--fg3);padding:6px 12px;border-left:1px dashed var(--b2);border-right:1px dashed var(--b2)}
+.btn{border:1px solid var(--b2);background:var(--paper);border-radius:6px;padding:7px 14px;font:inherit;cursor:pointer}
+#play{display:inline-flex;align-items:center;justify-content:center;width:40px;height:40px;padding:0;margin-right:var(--g);border:0;border-radius:50%;
+  background:var(--hdr);color:var(--cream);cursor:pointer;box-shadow:0 1px 3px rgba(11,58,92,.25);transition:background .2s;vertical-align:middle}
+#play:hover{background:#0F4A74}
+#play:focus-visible{outline:2px solid var(--coral);outline-offset:2px}
+#play svg{flex:none}
+.ctl-anio{display:inline-flex;align-items:center}
+.f1{display:flex;flex-wrap:wrap;align-items:center}
+.f1 .seg{flex-wrap:wrap;white-space:normal}
+.f2{--g:22px;display:flex;flex-wrap:nowrap;align-items:center;gap:var(--g);white-space:nowrap}
+.f2 > span{display:inline-flex;align-items:center}
+@media (max-width:1140px){.f2{--g:14px}.f2 .seg button,.f2 .seg .hueco{padding:6px 9px}}
+@media (max-width:1000px){.barra{font-size:14px}.f2{--g:10px}.f2 .seg button,.f2 .seg .hueco{padding:5px 7px}.lbl{margin-right:5px}#play{width:34px;height:34px}}
+@media (max-width:880px){.f2{flex-wrap:wrap}}
+.ley{display:flex;gap:14px;font-size:13px;color:var(--ink2);flex-wrap:wrap;justify-content:flex-end;margin:-6px 0 14px}
+.ley i{display:inline-block;width:12px;height:12px;border-radius:3px;margin-right:5px;vertical-align:-1px}
+.ley i.pt{width:10px;height:10px;border-radius:50%;background:var(--alto);vertical-align:0}
+.ley i.pt.claro{opacity:.3}
+section{background:var(--paper);border:1px solid var(--line);border-radius:8px;padding:18px 22px 22px;margin-bottom:22px}
+section h2{margin:0;font-size:19px}
+.que{margin:4px 0 14px;color:var(--ink2);font-size:14px;max-width:920px}
+.aviso{font-size:13px;color:var(--ink2);background:var(--cream50);border-left:3px solid var(--coral);padding:6px 10px;margin:0 0 12px}
+.fila{display:grid;grid-template-columns:170px 1fr 190px;align-items:center;gap:12px;padding:6px 0 8px;border-top:1px solid var(--line)}
+.fila.ref .nom{color:var(--plum)}
+.nom{font-weight:600;font-size:14px}
+.nom small{display:block;font-weight:400;color:var(--fg3);font-size:13px;line-height:1.35;margin-top:2px}
+.pista{position:relative;height:70px}
+.etqs{position:absolute;top:0;left:0;right:0;height:20px}
+.etq{position:absolute;top:2px;transform:translateX(-50%);font-size:12px;color:var(--ink2);font-variant-numeric:tabular-nums;
+  white-space:nowrap}
+.barras{position:absolute;top:22px;left:0;right:0;height:26px}
+.seg-b{position:absolute;top:0;height:26px;border-right:2px solid #fff}
+.fila.ref .seg-b{opacity:.55}
+.eje0{position:absolute;top:-4px;bottom:-4px;left:50%;border-left:2px solid var(--ink2)}
+.huella{position:absolute;top:54px;left:0;right:0;height:12px}
+.huella span{position:absolute;top:2px;width:8px;height:8px;margin-left:-4px;border-radius:50%;background:var(--alto);opacity:.25;transition:opacity .6s}
+.huella span.fut,.huella span.act{opacity:0}
+.huella i.mov{position:absolute;top:1px;width:10px;height:10px;margin-left:-5px;border-radius:50%;background:var(--alto);box-shadow:0 0 0 2px #fff;z-index:1}
+.cifra{font-size:14px;text-align:right;font-variant-numeric:tabular-nums;line-height:1.45}
+.cifra .az{color:var(--alto)}
+.cifra .ro{color:var(--ins-txt)}
+.cifra b{font-weight:700}
+.cifra .dl{font-size:12px;color:var(--fg3);margin-top:1px}
+.cifra .dl.ph{opacity:.55}
+.cifra{min-height:78px;display:flex;flex-direction:column;justify-content:center;transition:opacity .5s}
+.cifra.off{opacity:0}
+.vacia{transition:opacity .5s}
+#filas{display:flex;flex-direction:column}
+.escala{display:grid;grid-template-columns:170px 1fr 190px;gap:12px;font-size:12px;color:var(--fg3);margin-bottom:2px}
+.escala div{display:flex;justify-content:space-between}
+.vacia{position:absolute;z-index:2;top:24px;left:50%;transform:translateX(-50%);background:var(--paper);padding:0 8px;text-align:center;font-size:13px;color:var(--fg3)}
+#tip{position:fixed;pointer-events:none;background:#fff;border:1px solid #C8BDA0;border-radius:6px;padding:8px 10px;font-size:13px;box-shadow:0 8px 24px rgba(74,39,70,.15);display:none;z-index:10}
+.notas summary{cursor:pointer;font-weight:600}
+.notas p{max-width:920px;font-size:14px}
+@media (max-width:900px){main{padding:12px}.fila,.escala{grid-template-columns:110px 1fr}.cifra{grid-column:1 / -1;text-align:left}}
+@media (prefers-reduced-motion:reduce){*,*::before,*::after{transition:none!important;animation:none!important}}
+</style>
+</head>
+<body>
+<header>
+  <a class="volver" href="__ENLACE_MOTOR__">← Volver al motor de comparación</a>
+  <h1>Trayectorias de los Servicios Locales con la Categoría de Desempeño</h1>
+  <p>Cada barra reparte los establecimientos categorizados de un Servicio Local: a la izquierda Medio-Bajo e Insuficiente, a la derecha Medio y Alto. Al cambiar de año, las barras se deslizan; los puntos de abajo marcan dónde terminaba el lado azul en los años anteriores.</p>
+</header>
+<main>
+  <div class="barra">
+    <div class="f1"><span><span class="lbl">Grupo</span><span class="seg" id="grupos" role="group" aria-label="Grupo"></span></span></div>
+    <div class="f2">
+    <span><span class="lbl">Nivel</span><span class="seg" id="niveles" role="group" aria-label="Nivel"></span></span>
+    <span class="ctl-anio"><button id="play" type="button" aria-label="Reproducir el itinerario" title="Reproducir el itinerario"><svg width="14" height="14" viewBox="0 0 12 12" aria-hidden="true"><path d="M3 1.4v9.2L10.6 6z" fill="currentColor"/></svg></button><span class="lbl">Año</span><span class="seg" id="anios" role="group" aria-label="Año"></span></span>
+    <span><span class="lbl">Orden</span><span class="seg" id="orden" role="group" aria-label="Orden"></span></span>
+    </div>
+  </div>
+  <section>
+    <h2 id="titulo"></h2>
+    <p class="que" id="sub"></p>
+    <span class="ley"><span><i style="background:var(--ins)"></i>Insuficiente</span><span><i style="background:var(--mb)"></i>Medio-Bajo</span><span><i style="background:var(--med)"></i>Medio</span><span><i style="background:var(--alto)"></i>Alto</span><span><i class="pt claro"></i>Años anteriores</span><span><i class="pt"></i>Año seleccionado</span></span>
+    <div class="aviso" id="aviso" aria-live="polite" hidden></div>
+    <div class="escala"><span></span><div><span>100%</span><span>50%</span><span>0%</span><span>50%</span><span>100%</span></div><span></span></div>
+    <div id="filas"></div>
+  </section>
+  <details class="notas">
+    <summary>Notas metodológicas</summary>
+    <p>Los porcentajes se calculan sobre los establecimientos categorizados de cada Servicio Local en el nivel y el año elegidos; los que quedan sin categoría (por baja matrícula o falta de información) no entran en el denominador, como en el motor. Se redondean sin decimales con el método del mayor resto, así que siempre suman 100%; un segmento en 0% no lleva etiqueta.</p>
+    <p>Entre 2020 y 2025 no hubo una nueva categorización: 2019 y 2026 son evaluaciones seguidas. La fila de referencia reúne a los establecimientos que el directorio oficial registra como municipales, fuera de los Servicios Locales.</p>
+    <p>El cambio desde el año anterior compara cada porcentaje (Medio o Alto, Insuficiente) con el último año categorizado previo, en puntos porcentuales (pp).</p>
+    <p id="nota-cobertura" hidden></p>
+  </details>
+</main>
+<footer>Fuente: Agencia de Calidad de la Educación, Categoría de Desempeño por establecimiento (enseñanza básica y media). Elaboración: Área de Monitoreo y Seguimiento de Procesos y Resultados Educativos, SLEP Costa Central.</footer>
+<div id="tip"></div>
+<script>
+"use strict";
+var DATA = __DATA__;
+var NIV = {basica: "Educación Básica", media: "Educación Media"};
+var K = ["ins", "mb", "med", "alto"];
+// Animación cuadro a cuadro: las barras interpolan los porcentajes exactos y las cifras, los enteros
+// redondeados de cada año (un solo redondeo, el de redondear(), para etiquetas, cifras, variación y orden).
+var REDUCIDO = !!(window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches);
+function sinEase(k) { return -(Math.cos(Math.PI * k) - 1) / 2; }
+function fmtD(d, anio) { d = Math.round(d); return (d > 0 ? "+" : d < 0 ? "−" : "") + Math.abs(d) + " pp desde " + anio; }
+function dibujar(f, v, r, d) {
+  var tot = v.ins + v.mb + v.med + v.alto, vis = Math.min(1, tot / 60);
+  f._mov.style.left = (50 + (v.med + v.alto) / 2) + "%"; f._mov.style.opacity = vis;
+  var pos = {ins: [50 - (v.ins + v.mb) / 2, v.ins / 2], mb: [50 - v.mb / 2, v.mb / 2], med: [50, v.med / 2], alto: [50 + v.med / 2, v.alto / 2]};
+  f._segs.forEach(function(b) { var k = b.dataset.k; b.style.left = pos[k][0] + "%"; b.style.width = pos[k][1] + "%"; });
+  var centros = K.map(function(k) { return {k: k, x: pos[k][0] + pos[k][1] / 2, v: r[k], raw: v[k] / (tot || 1) * 100}; });
+  var GAP = 4.5, ult = null;
+  centros.forEach(function(o) { if (o.v > 0) { if (ult && o.x - ult.x < GAP) o.x = ult.x + GAP; ult = o; } });
+  f._etqs.forEach(function(t, i) { var o = centros[i];
+    t.style.left = o.x + "%"; t.style.opacity = o.v > 0 ? vis * Math.min(1, o.raw / 1.5) : 0;
+    if (o.v > 0) t.removeAttribute("aria-hidden"); else t.setAttribute("aria-hidden", "true");
+    var txt = o.v + "%"; if (t._txt !== txt) { t.textContent = txt; t._txt = txt; } });
+  var cf = f._cifra;
+  cf.vma.textContent = (r.med + r.alto) + "%"; cf.vins.textContent = r.ins + "%";
+  [[cf.dma, "ma"], [cf.dins, "ins"]].forEach(function(x) {
+    var el = x[0]; el.classList.toggle("ph", !d);
+    var txt = d ? fmtD(d[x[1]], d.anio) : "Sin año anterior"; if (el._txt !== txt) { el.textContent = txt; el._txt = txt; } });
+}
+var ANIM = null;
+function animar(dur) {
+  if (ANIM) cancelAnimationFrame(ANIM);
+  var filasEl = Array.prototype.slice.call(document.querySelectorAll("#filas .fila"));
+  filasEl.forEach(function(f) {
+    f._from = f._v || {ins: 0, mb: 0, med: 0, alto: 0};
+    f._fromR = f._vR || {ins: 0, mb: 0, med: 0, alto: 0};
+    f._dfrom = f._d && f._dtgt ? f._d : f._dtgt;
+  });
+  var t0 = performance.now();
+  if (REDUCIDO) dur = 1;
+  (function paso(t) {
+    var k = Math.min(1, (t - t0) / dur), e = sinEase(k);
+    filasEl.forEach(function(f) {
+      var v = {}, r = {}; K.forEach(function(q) { v[q] = f._from[q] + (f._tgt[q] - f._from[q]) * e;
+        r[q] = Math.round(f._fromR[q] + (f._tgtR[q] - f._fromR[q]) * e); });
+      var d = f._dtgt ? {ma: f._dfrom.ma + (f._dtgt.ma - f._dfrom.ma) * e, ins: f._dfrom.ins + (f._dtgt.ins - f._dfrom.ins) * e, anio: f._dtgt.anio} : null;
+      f._v = v; f._vR = r; f._d = d; dibujar(f, v, r, d);
+    });
+    ANIM = k < 1 ? requestAnimationFrame(paso) : null;
+  })(t0);
+}
+function mil(x) { return String(x).replace(/\B(?=(\d{3})+(?!\d))/g, "."); }
+// Años con categoría en el nivel elegido (Educación Media empieza en 2017).
+function anios() { return DATA.anios_nivel[S.nivel].slice().sort(function(a, b) { return a - b; }); }
+function serie(o, nivel) {
+  var out = [];
+  for (var i = 0; i < o.anio.length; i++) if (o.nivel[i] === nivel)
+    out.push({anio: o.anio[i], n: o.n[i], c: {ins: o.insuf[i], mb: o.mb[i], med: o.medio[i], alto: o.alto[i]}});
+  return out.sort(function(a, b) { return a.anio - b.anio; });
+}
+// Porcentajes enteros que suman 100 (mayor resto).
+function redondear(c, n) {
+  var base = {}, resto = [], suma = 0;
+  K.forEach(function(k) { var v = 100 * c[k] / n; base[k] = Math.floor(v); suma += base[k]; resto.push([k, v - base[k]]); });
+  resto.sort(function(a, b) { return b[1] - a[1]; });
+  for (var i = 0; i < 100 - suma; i++) base[resto[i][0]]++;
+  return base;
+}
+var GRUPOS = [];
+var RI = DATA.region_inicial;
+GRUPOS.push({v: "region", lbl: "Región de " + RI.nom, titulo: "Servicios Locales de la Región de " + RI.nom,
+  sleps: DATA.sleps.filter(function(s) { return s.region === RI.cod; })});
+// Cobertura parcial: año -> SLEP con ese año incorporado (los demás esperan la base nacional).
+var PARCIAL = {};
+DATA.cobertura.forEach(function(c) { PARCIAL[c.anio] = c.sleps; });
+function pendiente(cod) { return PARCIAL[S.anio] != null && (cod === "ref" || PARCIAL[S.anio].indexOf(cod) < 0); }
+var porCoh = {};
+DATA.sleps.forEach(function(s) { (porCoh[s.traspaso] = porCoh[s.traspaso] || []).push(s); });
+Object.keys(porCoh).map(Number).sort().forEach(function(c) { GRUPOS.push({v: "t" + c, lbl: "Cohorte " + c, sub: porCoh[c].length, sleps: porCoh[c]}); });
+var S = {grupo: GRUPOS[0].v, nivel: "basica", anio: null, timer: null, orden: "alfa"};
+S.anio = anios()[anios().length - 1];
+function grupo() { return GRUPOS.filter(function(g) { return g.v === S.grupo; })[0]; }
+
+function tip(ev, h) { var t = document.getElementById("tip"); if (!h) { t.style.display = "none"; return; } t.innerHTML = h; t.style.display = "block"; t.style.left = Math.min(ev.clientX + 14, innerWidth - 300) + "px"; t.style.top = ev.clientY + 14 + "px"; }
+function seg(id, items, act, fn) {
+  var c = document.getElementById(id); c.innerHTML = "";
+  items.forEach(function(it) {
+    if (it.antes) { var h = document.createElement("span"); h.className = "hueco"; h.textContent = it.antes; c.appendChild(h); }
+    var b = document.createElement("button"); b.type = "button"; b.innerHTML = it.lbl + (it.sub != null ? "<small>" + it.sub + "</small>" : "");
+    if (it.sub != null) b.setAttribute("aria-label", it.lbl + ", " + it.sub + (it.sub === 1 ? " Servicio Local" : " Servicios Locales"));
+    b.setAttribute("aria-pressed", String(it.v === act)); b.onclick = function() { fn(it.v); }; c.appendChild(b);
+  });
+}
+var COL = {ins: "var(--ins)", mb: "var(--mb)", med: "var(--med)", alto: "var(--alto)"};
+var NOMBRE = {ins: "Insuficiente", mb: "Medio-Bajo", med: "Medio", alto: "Alto"};
+
+function filas() {
+  var g = grupo(), c = document.getElementById("filas"); c.innerHTML = "";
+  var lista = [{cod: "ref", nom: "Referente municipal", sub: "Fuera de los SLEP", pre: "", obj: DATA.referente, ref: true}]
+    .concat(g.sleps.map(function(s) { return {cod: s.cod, nom: s.nom, sub: "Traspaso " + s.traspaso, pre: "Traspaso " + s.traspaso + ", ", obj: s}; }));
+  lista.forEach(function(e) {
+    var f = document.createElement("div"); f.className = "fila" + (e.ref ? " ref" : ""); f.dataset.cod = e.cod;
+    f.innerHTML = "<div class='nom'>" + e.nom + "<small class='sub'>" + e.sub + "</small></div>" +
+      "<div class='pista'><div class='etqs'>" + K.map(function(k) { return "<span class='etq' data-k='" + k + "'></span>"; }).join("") + "</div>" +
+      "<div class='barras'>" + K.map(function(k) { return "<div class='seg-b' data-k='" + k + "' style='background:" + COL[k] + "'></div>"; }).join("") +
+      "<div class='eje0'></div></div><div class='huella'></div><div class='vacia' hidden></div></div><div class='cifra'><div class='az'><b class='v-ma'></b> en Medio o Alto</div><div class='dl d-ma'></div>" +
+      "<div class='ro'><b class='v-ins'></b> en Insuficiente</div><div class='dl d-ins'></div></div>";
+    var hu = f.querySelector(".huella");
+    var mv = document.createElement("i"); mv.className = "mov"; hu.appendChild(mv); f._mov = mv;
+    serie(e.obj, S.nivel).forEach(function(p) { var d = document.createElement("span"); d.dataset.anio = p.anio; d.style.left = (50 + 50 * (p.c.med + p.c.alto) / p.n) + "%"; hu.appendChild(d); });
+    f.querySelector(".pista").addEventListener("mousemove", function(ev) {
+      var p = serie(e.obj, S.nivel).filter(function(q) { return q.anio === S.anio; })[0];
+      tip(ev, p ? "<b>" + e.nom + ", " + p.anio + "</b><br>" + mil(p.n) + " establecimientos categorizados<br>" +
+        K.slice().reverse().map(function(k) { return NOMBRE[k] + ": " + mil(p.c[k]); }).join("<br>") +
+        "" : null);
+    });
+    f.querySelector(".pista").addEventListener("mouseleave", function(ev) { tip(ev, null); });
+    f._segs = Array.prototype.slice.call(f.querySelectorAll(".seg-b"));
+    f._etqs = Array.prototype.slice.call(f.querySelectorAll(".etq"));
+    f._cifra = {vma: f.querySelector(".v-ma"), vins: f.querySelector(".v-ins"), dma: f.querySelector(".d-ma"), dins: f.querySelector(".d-ins")};
+    f._e = e; c.appendChild(f);
+  });
+}
+function pintar() {
+  var g = grupo(), faltan = [], esperan = [];
+  var filasEl = Array.prototype.slice.call(document.querySelectorAll("#filas .fila"));
+  var antes = {}; filasEl.forEach(function(f) { antes[f.dataset.cod] = f.getBoundingClientRect().top; });
+  filasEl.forEach(function(f) {
+    var e = f._e, se = serie(e.obj, S.nivel), p = se.filter(function(q) { return q.anio === S.anio; })[0];
+    var r = p ? redondear(p.c, p.n) : {ins: 0, mb: 0, med: 0, alto: 0};
+    f._ma = p ? r.med + r.alto : -1;
+    var prev = se.filter(function(q) { return q.anio < S.anio; }).pop(), rp = p && prev ? redondear(prev.c, prev.n) : null;
+    // Destino de la animación: porcentajes exactos y variación entera desde el año anterior.
+    f._tgt = p ? {ins: 100 * p.c.ins / p.n, mb: 100 * p.c.mb / p.n, med: 100 * p.c.med / p.n, alto: 100 * p.c.alto / p.n} : {ins: 0, mb: 0, med: 0, alto: 0};
+    f._tgtR = r;
+    f._dtgt = rp ? {ma: (r.med + r.alto) - (rp.med + rp.alto), ins: r.ins - rp.ins, anio: prev.anio} : null;
+    f.querySelectorAll(".huella span").forEach(function(d) { var a = +d.dataset.anio; d.className = a === S.anio ? "act" : (a > S.anio ? "fut" : ""); });
+    f.querySelector(".sub").innerHTML = e.sub + "<br>" +
+      (p ? mil(p.n) + (p.n === 1 ? " establecimiento" : " establecimientos") : (e.ref || pendiente(e.cod) ? "Sin datos de " : "Sin categoría ") + S.anio);
+    f.querySelector(".vacia").hidden = !!p;
+    f.querySelector(".vacia").textContent = pendiente(e.cod) ? "Sin datos de " + S.anio + " hasta la base nacional" : e.ref ? "Sin datos de " + S.anio : "Sin categoría " + S.anio;
+    f.querySelector(".cifra").classList.toggle("off", !p);
+    if (!p && !e.ref) (pendiente(e.cod) ? esperan : faltan).push(e.nom);
+  });
+  var cont = document.getElementById("filas");
+  var orden = filasEl.slice(1);
+  orden.sort(S.orden === "pct" ? function(x, y) { return y._ma - x._ma || x._e.nom.localeCompare(y._e.nom, "es"); }
+    : function(x, y) { return x._e.nom.localeCompare(y._e.nom, "es"); });
+  [filasEl[0]].concat(orden).forEach(function(f) { cont.appendChild(f); });
+  filasEl.forEach(function(f) {
+    var dy = antes[f.dataset.cod] - f.getBoundingClientRect().top;
+    if (dy && !REDUCIDO) { f.style.transition = "none"; f.style.transform = "translateY(" + dy + "px)";
+      requestAnimationFrame(function() { requestAnimationFrame(function() { f.style.transition = "transform 1.6s cubic-bezier(.37,0,.63,1)"; f.style.transform = ""; }); }); }
+  });
+  var av = document.getElementById("aviso");
+  var txt = [], az = function(x, y) { return x.localeCompare(y, "es"); };
+  esperan.sort(az); faltan.sort(az);
+  if (esperan.length) txt.push(S.anio + " se incorpora con la base nacional para " + esperan.join(", ") + ".");
+  if (faltan.length) txt.push("Sin categoría " + S.anio + " en " + NIV[S.nivel].toLowerCase() + ": " + faltan.join(", ") + ".");
+  av.hidden = !txt.length;
+  av.textContent = txt.join(" ");
+  document.getElementById("titulo").textContent = (g.titulo || g.lbl) + ", " + NIV[S.nivel] + ", " + S.anio;
+  document.getElementById("sub").textContent = "Avanzar es que la barra se mueva hacia la derecha: más establecimientos en Medio o Alto y menos en Medio-Bajo o Insuficiente.";
+}
+function controles() {
+  seg("grupos", GRUPOS, S.grupo, function(v) { S.grupo = v; todo(true); });
+  seg("niveles", [{v: "basica", lbl: "Básica"}, {v: "media", lbl: "Media"}], S.nivel, function(v) {
+    S.nivel = v; if (anios().indexOf(S.anio) < 0) S.anio = anios()[anios().length - 1]; todo(true); });
+  seg("orden", [{v: "alfa", lbl: "A-Z"}, {v: "pct", lbl: "Medio o Alto"}], S.orden, function(v) { S.orden = v; todo(); });
+  var A = anios();
+  seg("anios", A.map(function(a, i) { return {v: a, lbl: a, antes: i > 0 && a - A[i - 1] > 1 ? "Sin categorización" : null}; }), S.anio, function(v) { parar(); S.anio = v; todo(); });
+}
+var PASO = 2300;
+var ICO_PLAY = '<svg width="14" height="14" viewBox="0 0 12 12" aria-hidden="true"><path d="M3 1.4v9.2L10.6 6z" fill="currentColor"/></svg>', ICO_PAUSA = '<svg width="14" height="14" viewBox="0 0 12 12" aria-hidden="true"><rect x="2.2" y="1.6" width="2.8" height="8.8" rx=".8" fill="currentColor"/><rect x="7" y="1.6" width="2.8" height="8.8" rx=".8" fill="currentColor"/></svg>';
+function todo(rearmar, dur) { controles(); if (rearmar) filas(); pintar(); animar(dur || 1400); }
+function parar() { if (S.timer) { clearInterval(S.timer); S.timer = null; var b = document.getElementById("play"); b.innerHTML = ICO_PLAY; b.setAttribute("aria-label", "Reproducir el itinerario"); b.title = "Reproducir el itinerario"; } }
+document.getElementById("play").onclick = function() {
+  if (S.timer) { parar(); return; }
+  var A = anios(), i = 0; S.anio = A[0]; todo();
+  var bp = document.getElementById("play"); bp.innerHTML = ICO_PAUSA; bp.setAttribute("aria-label", "Pausa"); bp.title = "Pausa";
+  S.timer = setInterval(function() { i++; if (i >= A.length) { parar(); return; } S.anio = A[i]; todo(false, PASO); }, PASO);
+};
+if (DATA.cobertura.length) {
+  var nc = document.getElementById("nota-cobertura"); nc.hidden = false;
+  nc.textContent = DATA.cobertura.map(function(c) { return "Cobertura parcial de " + c.anio + ": está incorporado solo para " +
+    c.nombres.join(", ") + "; los demás Servicios Locales y el referente municipal lo tendrán con la base nacional."; }).join(" ");
+}
+todo(true);
+</script>
+</body>
+</html>
diff --git a/50_documentacion/activa/decisiones/20261211_decision_trayectorias.md b/50_documentacion/activa/decisiones/20261211_decision_trayectorias.md
new file mode 100644
index 0000000..a3ae452
--- /dev/null
+++ b/50_documentacion/activa/decisiones/20261211_decision_trayectorias.md
@@ -0,0 +1,68 @@
+# Decisión: vista de trayectorias de los Servicios Locales
+
+**Fecha:** 2026-12-11
+**Sesión:** 35
+**Tipo:** decisión de producto y técnica
+**Estado:** vigente
+
+## Contexto
+
+El proyecto `slep_simce_adecuado` tiene un visualizador tipo gapminder que
+muestra el recorrido de los Servicios Locales y los municipios por los años.
+El titular pidió una vista equivalente con la Categoría de Desempeño, que
+mantuviera la idea de un itinerario móvil por los años, y la preparó con la
+sesión 35 mientras llega la base nacional 2026. Revisó tres propuestas y
+eligió la balanza de categorías (opción A), con ajustes sucesivos sobre un
+prototipo.
+
+## Decisión
+
+1. **Forma.** Una barra por Servicio Local: Insuficiente y Medio-Bajo a la
+   izquierda del eje, Medio y Alto a la derecha. Etiquetas flotantes con el
+   porcentaje entero de cada segmento (método del mayor resto, suman 100; sin
+   etiqueta en 0%). A la derecha, «% en Medio o Alto» en azul y «% en
+   Insuficiente» en rojo, del mismo tamaño, cada uno con su variación en
+   puntos porcentuales desde el año categorizado anterior («Sin año anterior»
+   en el primero). Etiquetas, cifras, variación y orden usan un solo redondeo,
+   el de los conteos de cada año, para que la vista no se contradiga. Bajo la barra, puntos con el borde del lado azul en los años
+   anteriores y uno que acompaña al año seleccionado.
+2. **Movimiento.** Barras, etiquetas, cifras y punto se interpolan juntos
+   cuadro a cuadro (1,4 s al elegir un año; en la reproducción, un tramo por
+   año de 2,3 s, sin pausa entre tramos).
+3. **Controles.** Grupo (la región del Servicio Local propio y una cohorte por
+   año de traspaso), nivel, año (con el tramo «Sin categorización» entre 2019
+   y 2026), orden («A-Z» o «Medio o Alto») y un botón redondo de reproducir y
+   pausa a la izquierda de «Año». Los filtros quedan en dos filas. Cada nivel
+   ofrece solo sus años con categoría: Educación Media empieza en 2017. Con
+   movimiento reducido en el sistema, la vista cambia sin animación.
+4. **Cifras.** Conteo de establecimientos categorizados, sin ponderar por
+   matrícula; los sin categoría quedan fuera del denominador, como en el
+   motor. Referente municipal: los establecimientos con dependencia municipal
+   en el directorio vigente que no están en el catálogo de SLEP.
+5. **Cobertura parcial.** Como en el paso 32, los años de `COBERTURA_PARCIAL`
+   quedan solo para los SLEP declarados y el referente no los tiene, aunque
+   `categoria_rbd` traiga más; para los demás y para el referente, la vista dice
+   «Sin datos de 2026 hasta la base nacional». Con la lista vacía no hay aviso:
+   la ingesta de la base nacional (#22) completa la vista sin tocar el paso 35.
+6. **Publicación.** El paso 35 escribe `40_salidas/trayectorias.html` y
+   `docs/trayectorias.html`, que difieren solo en el enlace de vuelta al motor;
+   el encabezado del motor enlaza a `trayectorias.html`.
+   `tests/test_trayectorias.R` contrasta la vista publicada con un recálculo
+   propio desde los parquet intermedios y con `categoria_territorial.parquet`
+   del paso 32.
+
+## Alternativas consideradas
+
+- **Gapminder de dos ejes** (% en Medio o Alto frente a % en Insuficiente,
+  con burbuja por tamaño). Descartada por el titular: la zona imposible del
+  gráfico quedaba como un triángulo gris.
+- **Franjas apiladas al 100% y plano de pendientes** (opciones B y C).
+  Descartadas por el titular a favor de la balanza.
+- **Completar 2026 de los otros SLEP de la región con la ficha del portal.**
+  Usado solo en el prototipo; la vista instalada lee únicamente el pipeline,
+  para no publicar cifras sin cotejar con la base nacional.
+
+## Implicancia
+
+La vista no lee datos propios: toma los parquet que ya produce el pipeline.
+Hasta la base nacional, 2026 aparece solo para Costa Central.
diff --git a/README.md b/README.md
index 58a23fa..62fbe64 100644
--- a/README.md
+++ b/README.md
@@ -46,6 +46,9 @@ Etapas (carpeta `30_procesamiento/`):
 3. `32_agregar_territorial.R` — agregación territorial (conteo de EE).
 4. `33_generar_html.R` — construye `40_salidas/motor_categoria.html` y copia a
    `docs/index.html` para publicación.
+5. `35_generar_trayectorias.R`: construye la vista de trayectorias de los
+   Servicios Locales (`40_salidas/trayectorias.html` y `docs/trayectorias.html`),
+   enlazada desde el encabezado del motor.
 
 El motor HTML embebe **inline** React 18.3.1, ReactDOM 18.3.1, D3 v7 y pako (los
 cuatro versionados en `10_utils/`). La única dependencia de red en runtime es
@@ -65,6 +68,7 @@ source(here::here("tests", "auditar_cifras.R"))
 source(here::here("tests", "spot_check_publicado.R"))
 source(here::here("tests", "test_alertas.R"))
 source(here::here("tests", "test_cobertura_vacia.R"))
+source(here::here("tests", "test_trayectorias.R"))
 ```
 
 `test_alertas.R` prueba las reglas de la pestaña Alertas con casos fijos y
@@ -72,7 +76,8 @@ contrasta el bloque de alertas del HTML publicado con su recálculo desde el
 parquet intermedio `categoria_rbd`. `test_cobertura_vacia.R` corre los pasos 32
 y 33 en una copia temporal con 2026 como año vigente nacional y
 `COBERTURA_PARCIAL` vacía, la configuración que tendrá el motor cuando llegue
-la base nacional 2026.
+la base nacional 2026. `test_trayectorias.R` contrasta las cifras de la vista
+de trayectorias publicada con su recálculo desde los parquet intermedios.
 
 Conviene que los corras tras cada regeneración del motor (`run_all()` o
 `regenerar_motor()`) y antes de `git push`. Estos scripts **no** son parte de
@@ -101,8 +106,11 @@ para la base de esta clasificación.
 
 El sitio se sirve desde la carpeta `docs/` en la rama `main` (modelo de archivo
 único). `docs/index.html` es una copia derivada de `40_salidas/motor_categoria.html`,
-regenerada automáticamente en cada corrida del paso 33. La fuente de verdad es
-`40_salidas/`; `docs/` no se edita a mano.
+regenerada automáticamente en cada corrida del paso 33. `docs/trayectorias.html`
+la escribe el paso 35 junto con `40_salidas/trayectorias.html`; las dos difieren
+solo en el enlace de vuelta al motor. `regenerar_motor()` no corre el paso 35:
+para la vista, `run_all()` o `run_all(only = 35)`. La fuente de verdad es `40_salidas/`;
+`docs/` no se edita a mano.
 
 Para activar Pages: Settings → Pages → Source: Deploy from a branch → Branch:
 `main` / carpeta `/docs`.
diff --git a/tests/test_trayectorias.R b/tests/test_trayectorias.R
new file mode 100644
index 0000000..388065b
--- /dev/null
+++ b/tests/test_trayectorias.R
@@ -0,0 +1,150 @@
+# tests/test_trayectorias.R
+# ----------------------------------------------------------------------------
+# Prueba de la vista de trayectorias (paso 35, sesion 35), en cuatro partes:
+#   1. Publicacion: docs/trayectorias.html y 40_salidas/trayectorias.html
+#      existen, no les queda ningun placeholder y difieren solo en el enlace
+#      de vuelta al motor (index.html y motor_categoria.html).
+#   2. Cifras: el bloque DATA publicado es identico a un recalculo propio,
+#      con R base, desde los parquet intermedios (40_salidas/intermedios/):
+#      conteo de establecimientos por SLEP (y por el referente municipal),
+#      nivel y anio, en las cuatro categorias, sin s/i; y n es su suma. Las
+#      filas de cada SLEP coinciden ademas con categoria_territorial.parquet
+#      (tipo slep), que calcula el paso 32 con otro codigo.
+#   3. Cobertura: en cada anio de COBERTURA_PARCIAL solo tienen filas los
+#      SLEP declarados, el referente no lo tiene y el bloque cobertura del
+#      JSON repite esa lista.
+#   4. Catalogo: los anios por nivel son los de las filas publicadas y la
+#      region inicial es la del SLEP propio (503).
+# Con un argumento, lee las dos copias desde esa carpeta (<carpeta>/docs y
+# <carpeta>/40_salidas) en lugar de la raiz: es la forma de calibrarla con una
+# salida plantada.
+# Termina con stop() ante la primera discrepancia; si todo pasa imprime
+# "=== TRAYECTORIAS OK: <s> SLEP, <f> filas, referente <r> filas, enlaces 2 ===".
+# Corre dentro de local(): con source() no deja objetos en el entorno global.
+#
+# Uso, desde la raiz del repositorio:
+#   Rscript --no-init-file tests/test_trayectorias.R
+# ----------------------------------------------------------------------------
+
+library(here)
+local({
+source(here::here("10_utils", "10_configuracion.R"), local = TRUE)
+
+# --- 1. Publicacion -----------------------------------------------------------
+base <- commandArgs(TRUE)[1]
+leer <- function(carpeta, archivo) {
+  ruta <- if (is.na(base)) here::here(carpeta, archivo) else file.path(base, carpeta, archivo)
+  if (!file.exists(ruta)) stop("No existe ", carpeta, "/", archivo, ".", call. = FALSE)
+  paste(readLines(ruta, encoding = "UTF-8", warn = FALSE), collapse = "\n")
+}
+pub <- leer("docs", "trayectorias.html")
+can <- leer("40_salidas", "trayectorias.html")
+for (ph in c("__DATA__", "__ENLACE_MOTOR__")) {
+  if (grepl(ph, pub, fixed = TRUE) || grepl(ph, can, fixed = TRUE)) stop("Queda el placeholder ", ph, ".", call. = FALSE)
+}
+if (!grepl('href="index.html"', pub, fixed = TRUE)) stop("docs/trayectorias.html no enlaza index.html.", call. = FALSE)
+if (!grepl('href="motor_categoria.html"', can, fixed = TRUE)) stop("40_salidas/trayectorias.html no enlaza motor_categoria.html.", call. = FALSE)
+if (!identical(sub('href="index.html"', 'href="motor_categoria.html"', pub, fixed = TRUE), can)) {
+  stop("Las dos copias difieren en algo mas que el enlace al motor.", call. = FALSE)
+}
+
+# --- 2. Cifras ----------------------------------------------------------------
+lin <- regmatches(pub, regexpr("var DATA = [^\n]*;", pub))
+if (length(lin) != 1) stop("No se encontro la linea var DATA del HTML publicado.", call. = FALSE)
+D <- jsonlite::fromJSON(sub(";$", "", sub("^var DATA = ", "", lin)), simplifyVector = TRUE)
+
+int <- function(f) as.data.frame(arrow::read_parquet(here::here("40_salidas", "intermedios", f)))
+rbd <- int("categoria_rbd.parquet")
+rbd <- rbd[rbd$categoria %in% c("INSUFICIENTE", "MEDIO-BAJO", "MEDIO", "ALTO"), c("rbd", "nivel", "anio", "categoria")]
+rbd$rbd <- as.character(rbd$rbd)
+sl <- unique(int("sleps_chile.parquet")[, c("cod_slep", "rbd")])
+sl$rbd <- as.character(sl$rbd); sl$cod_slep <- as.character(sl$cod_slep)
+es <- int("establecimientos_chile.parquet")
+muni <- setdiff(as.character(es$rbd[as.character(es$cod_depe2) == "1"]), sl$rbd)
+
+contar <- function(df) {
+  if (nrow(df) == 0) return(data.frame(nivel = character(), anio = integer(), n = integer(),
+                                       alto = integer(), medio = integer(), mb = integer(), insuf = integer()))
+  t <- as.data.frame.matrix(table(paste(df$nivel, df$anio, sep = "|"),
+                                  factor(df$categoria, c("INSUFICIENTE", "MEDIO-BAJO", "MEDIO", "ALTO"))))
+  k <- do.call(rbind, strsplit(rownames(t), "|", fixed = TRUE))
+  o <- data.frame(nivel = k[, 1], anio = as.integer(k[, 2]),
+                  alto = t$ALTO, medio = t$MEDIO, mb = t$`MEDIO-BAJO`, insuf = t$INSUFICIENTE)
+  o$n <- o$alto + o$medio + o$mb + o$insuf
+  o[order(o$nivel, o$anio), c("nivel", "anio", "n", "alto", "medio", "mb", "insuf")]
+}
+como_df <- function(x) {
+  if (length(x$nivel) == 0) return(contar(rbd[0, ]))
+  o <- data.frame(nivel = x$nivel, anio = as.integer(x$anio), n = as.integer(x$n), alto = as.integer(x$alto),
+                  medio = as.integer(x$medio), mb = as.integer(x$mb), insuf = as.integer(x$insuf))
+  o[order(o$nivel, o$anio), ]
+}
+iguales <- function(a, b) { rownames(a) <- NULL; rownames(b) <- NULL; isTRUE(all.equal(a, b, check.attributes = FALSE)) }
+
+# Cobertura parcial, como el paso 32: un anio parcial solo para los SLEP declarados.
+parcial <- as.integer(names(COBERTURA_PARCIAL))
+vigente <- function(df, cod) {
+  if (cod == "ref") return(df[!df$anio %in% parcial, ])
+  ok <- vapply(df$anio, function(a) !a %in% parcial || cod %in% as.character(COBERTURA_PARCIAL[[as.character(a)]]), logical(1))
+  df[ok, ]
+}
+ter <- int("categoria_territorial.parquet")
+ter <- ter[ter$tipo_entidad == "slep", ]
+
+cods <- sort(unique(sl$cod_slep))
+if (!identical(sort(as.character(D$sleps$cod)), cods)) stop("La lista de SLEP del JSON no es la del catalogo.", call. = FALSE)
+filas <- 0L
+for (i in seq_len(nrow(D$sleps))) {
+  s <- D$sleps[i, ]
+  pub_i <- como_df(lapply(D$sleps[c("nivel", "anio", "n", "alto", "medio", "mb", "insuf")], `[[`, i))
+  ref_i <- vigente(contar(rbd[rbd$rbd %in% sl$rbd[sl$cod_slep == s$cod], ]), s$cod)
+  if (!iguales(pub_i, ref_i)) stop("Cifras distintas en el SLEP ", s$cod, ".", call. = FALSE)
+  t_i <- ter[ter$cod_entidad == s$cod, ]
+  t_n <- unique(t_i[, c("nivel", "anio", "n_categorizados")])
+  t_n <- t_n[order(t_n$nivel, t_n$anio), ]
+  if (!identical(paste(pub_i$nivel, pub_i$anio, pub_i$n), paste(t_n$nivel, t_n$anio, t_n$n_categorizados))) {
+    stop("Las filas del SLEP ", s$cod, " no coinciden con categoria_territorial.", call. = FALSE)
+  }
+  t_a <- t_i[t_i$categoria == "ALTO", ]
+  t_a <- t_a[match(paste(pub_i$nivel, pub_i$anio), paste(t_a$nivel, t_a$anio)), ]
+  if (!identical(as.integer(ifelse(is.na(t_a$n_ee), 0L, t_a$n_ee)), pub_i$alto)) {
+    stop("Alto del SLEP ", s$cod, " no coincide con categoria_territorial.", call. = FALSE)
+  }
+  if (any(pub_i$n != pub_i$alto + pub_i$medio + pub_i$mb + pub_i$insuf)) stop("n no es la suma en el SLEP ", s$cod, ".", call. = FALSE)
+  filas <- filas + nrow(pub_i)
+}
+pub_r <- como_df(D$referente)
+if (!iguales(pub_r, vigente(contar(rbd[rbd$rbd %in% muni, ]), "ref"))) stop("Cifras distintas en el referente municipal.", call. = FALSE)
+
+# --- 3. Cobertura -------------------------------------------------------------
+cob <- D$cobertura
+for (a in names(COBERTURA_PARCIAL)) {
+  decl <- sort(as.character(COBERTURA_PARCIAL[[a]]))
+  con_filas <- D$sleps$cod[vapply(D$sleps$anio, function(x) as.integer(a) %in% x, logical(1))]
+  if (!all(con_filas %in% decl)) stop("En ", a, " tienen filas SLEP no declarados en COBERTURA_PARCIAL.", call. = FALSE)
+  if (as.integer(a) %in% pub_r$anio) stop("En ", a, " el referente tiene filas.", call. = FALSE)
+  j <- which(as.integer(cob$anio) == as.integer(a))
+  if (length(j) != 1 || !identical(sort(as.character(unlist(cob$sleps[j]))), decl)) {
+    stop("El bloque cobertura del JSON no repite COBERTURA_PARCIAL para ", a, ".", call. = FALSE)
+  }
+}
+if (length(COBERTURA_PARCIAL) == 0 && length(cob) > 0) stop("El JSON trae cobertura parcial con la lista vacia.", call. = FALSE)
+
+# --- 4. Catalogo --------------------------------------------------------------
+for (nv in c("basica", "media")) {
+  todos <- c(unlist(D$sleps$anio)[unlist(D$sleps$nivel) == nv], pub_r$anio[pub_r$nivel == nv])
+  if (!identical(as.integer(D$anios_nivel[[nv]]), sort(unique(as.integer(todos))))) {
+    stop("Los anios de ", nv, " no son los de las filas publicadas.", call. = FALSE)
+  }
+}
+com <- unique(int("comunas_chile.parquet")[, c("cod_com_rbd", "cod_reg_rbd", "nom_reg_rbd")])
+c503 <- unique(as.character(int("sleps_chile.parquet")$cod_com_rbd[as.character(int("sleps_chile.parquet")$cod_slep) == "503"]))
+r503 <- unique(com[as.character(com$cod_com_rbd) %in% c503, c("cod_reg_rbd", "nom_reg_rbd")])
+if (nrow(r503) != 1 || !identical(as.character(D$region_inicial$cod), as.character(r503$cod_reg_rbd)) ||
+    !identical(D$region_inicial$nom, r503$nom_reg_rbd)) {
+  stop("La region inicial no es la del SLEP 503.", call. = FALSE)
+}
+
+message(sprintf("=== TRAYECTORIAS OK: %d SLEP, %d filas, referente %d filas, enlaces 2 ===",
+                nrow(D$sleps), filas, nrow(pub_r)))
+})
`````
<!-- fin:trayectorias.patch -->

#### `50_0_alcance.txt`

Unión de los ALCANCE de §5 más el índice, con su línea centinela (🔒5).

<!-- pieza:50_0_alcance.txt -->
`````text
## centinela_alcance
00_run_all.R
30_procesamiento/33_app.jsx
30_procesamiento/33_motor_template.html
30_procesamiento/35_generar_trayectorias.R
30_procesamiento/35_trayectorias_template.html
50_documentacion/activa/decisiones/20261211_decision_trayectorias.md
README.md
tests/test_trayectorias.R
docs/index.html
docs/trayectorias.html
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
`````
<!-- fin:50_0_entorno_esperado.txt -->

---

## 8. Fases

### 8.0 FASE 0: arranque, log, punto de retorno y calibraciones

En este orden. Los pasos 1 a 3 corren antes de que exista el log y quedan como líneas `dato:` (§0.4); desde el paso 4, cada medición con pre-registro (§6.1). Una medición de FASE 0 que no da su esperado y no tiene rama propia aplica la condición 12 (detén la **sesión**).

0. **Lecturas previas, sin escribir nada y sin la shell:** este encargo, con la herramienta de lectura (tramos de 200 líneas).
1. **La llamada de `mktemp`** (primera llamada a la shell y primera que escribe), de una línea:
   `bash -c 'cygpath -m "$(pwd -P)"; git rev-parse --show-toplevel; mktemp -d -p /tmp; date -Iseconds'`.
   Imprime cuatro líneas: el directorio de trabajo, la raíz, `<TMP>` y la hora de inicio. Las dos primeras iguales y la tercera empieza con `/tmp/` (condición 1).
2. **La llamada de las rutas**, de una línea, que imprime a la terminal (nunca al log): `bash -c 'cygpath -m <TMP>'`, con el valor de `<TMP>` del paso 1. Esa salida es `<TMPW>`.
3. **Testigo de permisos:** con la herramienta de escritura, `<TMPW>/00_testigo.txt` con la línea `testigo`; leerlo con la herramienta de lectura y editarlo con la de edición para que diga `testigo editado`.
4. **Log.** Primero `mkdir -p <A>` (comando). Luego crea `<LOG>` con la herramienta de escritura: la ficha de §9.1 (valores `null` salvo `expediente`, `repo`, `protocolo`, `origen` e `inicio`, este con la hora del paso 1), el encabezado de §9.2, el slot `## J. Juicio` con la sola línea `(lo rellena FASE L)`, el encabezado `## Registro por fase` y la sección `### FASE 0: arranque, log, punto de retorno y calibraciones` abierta con `dato: inicio <hora del paso 1>`, debajo la declaración de la excepción de pre-registro de los pasos 1 a 3 y sus resultados como `dato:` (directorio = raíz: sí o no; `<TMP>` creado bajo `/tmp/`, sin su valor; testigo escrito, leído y editado; la línea de lanzamiento de §12; más cualquier `dato: lectura previa`). Luego, antes de cualquier `<MEDIR>`, la **primera medición de H3**, con pre-registro a mano (segunda excepción de §0.4): una edición del log escribe `comando: bash -c 'for f in encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R; do git -C ../herramientas_dev hash-object $f; done'` y `esperado:` con los cuatro blobs de §3 en ese orden, unidos por ` / `; en otra tanda se corre el comando, y su salida, unida igual, se anexa en otra tanda como `obtenido: <salida> (escrito después: FASE 0)`. Una diferencia aplica la condición 3. (`medir.R` aún no está verificado y no puede medirse a sí mismo.) Después, `<MEDIR>` con `--comando='grep -c "$(printf "\r")" <LOG>'` → `0` (rama: otro número es `dato:` y duda, y la sesión sigue); y `<MEDIR>` con `--comando='grep -c "$(printf "\r")" <EXP>/50_encargo.md'` → `0` (con CRLF el extractor da piezas distintas; otro número aplica la condición 12).
5. **Piezas.** Primero, como comando de una línea (escritura, sin pre-registro), `sed -n '/^<!-- pieza:extraer.sh -->$/,/^<!-- fin:extraer.sh -->$/p' <EXP>/50_encargo.md | sed '1,2d' | sed '$d' | sed '$d' > <TMP>/extraer.sh`; luego `<MEDIR>` con `--comando='md5sum <TMP>/extraer.sh | cut -c1-32'` → el md5 de `extraer.sh` de §7. Luego, en tandas separadas, `<MEDIR>` con `--comando='for p in arbol.sh atrib.sh staged.sh alcance.sh privacidad.sh anclas.sh senal.sh mderiva.sh babel.sh entorno.sh esfuerzo.sh parse.sh pipeline.sh; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 13 md5 de §7 de esas piezas, en ese orden, unidos por ` / `; `<MEDIR>` con `--comando='for p in pruebas.sh alertas.sh cobertura.sh trayectorias.sh plantar.sh payload.sh payload.R babel.config.json trayectorias.patch; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 9 md5 de §7 de esas piezas, en ese orden. Luego `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_alcance.txt <A>/50_0_alcance.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='for f in <TMP>/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok'` → `sintaxis_ok`. Calibración del extractor: `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md no_existe <TMP>/vacio.txt'` → `d41d8cd98f00b204e9800998ecf8427e`.
6. **Precondiciones, un `<MEDIR>` por tanda:**
   - `git rev-parse --abbrev-ref HEAD` → `main`;
   - `git rev-parse --short HEAD` → `c38448e`;
   - `git rev-list --left-right --count @{u}...HEAD` → `0	0` (sin `fetch`: la referencia local de `origin/main` es la del push de la evaluación de `20261211_pulido_motor`);
   - `git remote get-url origin` → `https://github.com/tomgc/slep_categoria_desempeno.git`;
   - `bash <TMP>/arbol.sh` → `arbol 0` (la compuerta es solo `arbol 0`; la salida completa de `git status --porcelain --no-renames --untracked-files=all` se anota además como `dato:` y trae las tres líneas del expediente, `?? <EXP>/50_encargo.md`, `?? <EXP>/50_log.md` y `?? <EXP>/anexos/50_0_alcance.txt`, más los registros de la sesión 35 de §1 si existen: hoy uno, el de errores);
   - `git stash list | wc -l` → `0`;
   - `git worktree list | wc -l` → `1`;
   - `grep -m1 ^sesion_abierta: 50_documentacion/activa/ESTADO.md` → `sesion_abierta: true`.
   Además, como `dato:`: los archivos de memoria de Claude Code cargados al iniciar, según lo que la propia sesión ve en su contexto (no hay comando que lo mida): ninguno fuera del `CLAUDE.md` del repositorio, y la línea «Memoria automática de Claude Code: apagada.» presente en el mensaje de lanzamiento (si no, condición 12).
   Después: `md5sum <EXP>/50_encargo.md` (`dato:`; la forma exacta de su salida se anota para §6.3 paso 3, y sus primeros 32 caracteres, entre comillas, son `encargo_md5` en la ficha); el anexo de auditoría de este encargo → `auditoria_redaccion` en la ficha; commit `docs(encargo)` solo de `<EXP>/50_encargo.md` (§6.2, esperado del `diff --cached`: `A	50_documentacion/encargos/202612/20261211_trayectorias/50_encargo.md`); `git rev-parse --short HEAD` → `hash_inicial` en la ficha y en esta sección (`dato:`). Luego `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`.
7. **H2 (entorno).** Primero `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_entorno_esperado.txt <A>/50_0_entorno_esperado.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=<A>/50_0_entorno_esperado.txt | tail -1'` → `comparadas: 6 | difieren: 0` (sistema Windows, `Rscript` en el PATH, R 4.6, locale UTF-8, `bash` y `git` presentes). Luego `<MEDIR>` con `--comando='bash <TMP>/esfuerzo.sh'` → `ausente` (`CLAUDE_CODE_EFFORT_LEVEL` manda sobre el esfuerzo del lanzamiento; la sonda solo dice si está definida, no su valor; el encargo `20261211_pulido_motor`, también lanzado con herdr, midió `ausente`). Las claves completas, con `claude:`, la versión de R y `var.LC_CTYPE`, quedan como `dato:` con una segunda corrida sin `tail`, como comando simple; la clave `claude` no se compara porque desde R en Windows puede salir `no_medible` sin que falte Claude Code. Ramas: `esfuerzo.sh` con `high` es `dato:` y la sesión sigue (es el esfuerzo de `EJECUCIÓN:`); con otro valor aplica la condición 12; `locale_ctype` distinta de `Spanish_Chile.utf8` es `dato:`.
8. **H3 (kit), segunda medición.** `<MEDIR>` con `--comando='git --no-optional-locks -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R | wc -l'` → `0`. La primera medición de H3 va en el paso 4, antes de usar `medir.R`.
9. **H4 (anclas).** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 10 valores de la columna «md5 en `<H0>`» de §3, en ese orden (el cuarto, el quinto, el sexto, el octavo y el décimo son `ausente`), unidos por ` / `; y `<MEDIR>` con `--comando='ls 40_salidas/intermedios'` → `categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet`. Otra salida aplica la condición 4.
10. **H5 (entorno de ejecución).** `<MEDIR>` con `--comando='bash <TMP>/entorno.sh <TMP>'` → `paquetes TRUE / node si / npx si`. Ramas (condición 6): `paquetes FALSE` → T2 queda no ejecutada (rama de paquetes); `node no` o `npx no` → se omiten la instalación de Babel y M-DERIVA (rama de Babel). Con `node si` y `npx si`: `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/babel.sh <TMP>'` → `rc 0` (autorización 4; rama: otro código, un reintento si `grep -m1 '^npm error code' <TMP>/npm.txt` muestra un código de red, `ECONNRESET` o `ETIMEDOUT`; si persiste o es otro, rama de Babel, y solo esa línea de código va como `dato:`, nunca las líneas con rutas de `npm.txt`; una denegación, rama de Babel); y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html'` → `template 5aadb12ff4803d73a45ffb1761b9ce54 2016 | retrans 5aadb12ff4803d73a45ffb1761b9ce54 2016 | distintas 0` (la retranspilación reproduce el template de partida). Rama: `babel falla` → rama de Babel, con el tipo de error de `<TMP>/babel/mderiva.err` en un `dato:`, sin rutas; otro valor de `distintas` → la rama de Babel también (M-DERIVA no medida, la diferencia es duda) y la cadena sigue.
11. **H6 (calibraciones)**, sobre el árbol sin cambios. Primero, con la herramienta de escritura en `<TMPW>`: `atrib_plantado.txt` con las dos líneas `Co-Authored-By: x` y `texto`; `arbol_plantado.txt` con las cuatro líneas `?? 50_documentacion/andamios/20261211_pendientes_sesion35.md`, `?? x.txt`, ` M .gitignore` y `?? 50_documentacion/encargos/202612/20261211_trayectorias/50_log.md`. Luego, dos comandos de una línea, cada uno en su tanda (el RUT y el correo se arman en tiempo de ejecución para que el encargo versionado no los contenga): `bash -c 'printf "texto %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/staged_plantado.txt; printf "Co-Authored-By: Claude <noreply@%s.com>\n" anthropic >> <TMP>/staged_plantado.txt; printf "\342\200\224\n" >> <TMP>/staged_plantado.txt'`; `bash -c 'sed "s/TRAJ_ALTURA_BASE = 7;/TRAJ_ALTURA_BASE = 8;/" 30_procesamiento/33_app.jsx > <TMP>/senal_plantado.jsx'`. Luego, un `<MEDIR>` por tanda:
    - `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; y la base `bash <TMP>/atrib.sh c38448e HEAD` → `atribucion 0` (incluye el commit `docs(encargo)`);
    - `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1 raya 1`;
    - `bash <TMP>/arbol.sh archivo <TMP>/arbol_plantado.txt` → `arbol 2 / ?? x.txt / M .gitignore`;
    - `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 18`; y la base `bash <TMP>/alcance.sh c38448e HEAD <A>/50_0_alcance.txt` → `fuera 0` (el diff trae `<EXP>/50_encargo.md`, que el filtro del expediente descarta);
    - 🔒6: `git diff --no-renames --name-status ce65caa c5a1b16 -- 20_insumos 40_salidas` → `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx`;
    - 🔒2: `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`; y la base `bash <TMP>/senal.sh` → `senal 6`;
    - `bash <TMP>/privacidad.sh <TMP>/priv` sobre un expediente plantado: antes, en su tanda, como comando de una línea, `bash -c 'mkdir -p <TMP>/priv/anexos; printf "rut %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/priv/50_log.md; printf "\342\200\224\n" >> <TMP>/priv/50_log.md; printf "ruta %s:/U%s/x\n" C sers > <TMP>/priv/anexos/plantado.txt'`; esperado `rut_codigo=0 raya=1 rutas_codigo=0`.
12. **Cierre de FASE 0.** La sección se cierra con cada premisa de §1 medida o marcada «se mide en Tn», la rama de H5 que aplicó (ninguna, de paquetes o de Babel), el modo automático de permisos como viñeta sangrada bajo «Intervenciones humanas:» y `dato: fin`.

### 8.1 T1 (FASE 1): código, decisión y prueba

1. **Parche, comprobación.** `<MEDIR>` con `--comando='git apply --check <TMP>/trayectorias.patch; echo "rc $?"'` → `rc 0`. Otra salida aplica la condición 7: T1 se congela y T2 queda no ejecutada (depende de T1).
2. **Parche, aplicación (autorización 5):** `git apply <TMP>/trayectorias.patch` (comando, sin pre-registro; §0.4).
3. **md5 de lo instalado.** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 10 valores de §3: para los ocho archivos de T1, los de la columna «después (T1)»; para `docs/index.html`, el de `<H0>`; para `docs/trayectorias.html`, `ausente`; en el orden de §3, unidos por ` / `. Un valor distinto congela T1 (residual), y T2 queda no ejecutada.
4. **Señal y sintaxis.** `<MEDIR>` con `--comando='bash <TMP>/senal.sh'` → `senal 6` (🔒2); y `<MEDIR>` con `--comando='bash <TMP>/parse.sh'` → `parse_ok`.
5. **M-DERIVA (rama de Babel: se omite y se declara).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html'` → `template ceac9105b6f3874546f7050c4bbc33a5 2020 | retrans ceac9105b6f3874546f7050c4bbc33a5 2020 | distintas 0`. Calibración, después de `git show <hash_inicial>:30_procesamiento/33_app.jsx > <TMP>/app_viejo.jsx` (comando en su tanda, autorización 3): `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel <TMP>/app_viejo.jsx 30_procesamiento/33_motor_template.html'` → `template ceac9105b6f3874546f7050c4bbc33a5 2020 | retrans 5aadb12ff4803d73a45ffb1761b9ce54 2016 | distintas 6`. Un `distintas` mayor que 0 en la primera medición congela T1 (el template instalado no deriva de la fuente instalada), y T2 queda no ejecutada.
6. **Commit T1** (§6.3 paso 3 y luego §6.2): `git add -- 00_run_all.R 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html 30_procesamiento/35_generar_trayectorias.R 30_procesamiento/35_trayectorias_template.html 50_documentacion/activa/decisiones/20261211_decision_trayectorias.md README.md tests/test_trayectorias.R`; esperado de `git diff --cached --name-status --no-renames`: `M	00_run_all.R / M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_motor_template.html / A	30_procesamiento/35_generar_trayectorias.R / A	30_procesamiento/35_trayectorias_template.html / A	50_documentacion/activa/decisiones/20261211_decision_trayectorias.md / M	README.md / A	tests/test_trayectorias.R` (el separador entre la letra y la ruta es un tabulador). El hash del commit es `hash_t1` (`dato:`).
7. **Cierre de T1:** 🔒1 (vacío), 🔒2, 🔒3, 🔒5 y 🔒6 (vacío); §6.3 paso 4.

### 8.2 T2 (FASE 2): regeneración, verificación y commit del motor y de la vista

Requiere T1 completada y la rama de paquetes sin aplicar; si no, queda no ejecutada y abre su sección con ese estado.

1. **Referencias.** `git show <hash_inicial>:docs/index.html > <TMP>/ref.html` y, en otra tanda, `git show 053656f:docs/index.html > <TMP>/viejo.html` (comandos, autorización 3); `<MEDIR>` con `--comando='md5sum <TMP>/ref.html <TMP>/viejo.html | cut -c1-32'` → `2ad1435ec7576bdf164697dd6c533563 / a89e47e09499022a2d2ac121b63796fd` (el motor publicado en `<H0>` y el anterior a 2026; fuente: `md5sum` en el clon y por el puente; el segundo lo midió en esta estación el encargo `20261211_pulido_motor`).
2. **Calibraciones antes del pipeline.** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/payload.sh <TMP> <TMP>/ref.html <TMP>/ref.html'` → `payload identico 10 bloques`; `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/payload.sh <TMP> <TMP>/viejo.html <TMP>/ref.html'` → la segunda calibración de 🔒1 (§4); `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/trayectorias.sh <TMP>'` → `trayectorias_rc 1 / No existe docs/trayectorias.html.`; y `<MEDIR>` con `--comando='grep -c trayectorias.html <TMP>/ref.html'` → `0` (el motor de `<H0>` no enlaza la vista). Una salida distinta en cualquiera de estas mediciones congela T2 (la sonda o la prueba no discrimina), sin correr el pipeline.
3. **Pipeline (autorización 6).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pipeline.sh <TMP>'` → `rc 0 / ok_pasos 5 / avisos 0 / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026) / 35_generar_trayectorias.R: OK. SLEP 36 (filas 254), referente 7 filas, anios 2016 2017 2018 2019 2026, region inicial 5 (6 SLEP)`. Ramas: si solo difiere `avisos`, las líneas con aviso (`grep -iE "warning|advertencia" <TMP>/run_all.txt`, comando simple) van como `dato:` y la tarea sigue (FASE R lo juzga ADVIERTE); un `rc` distinto de 0 o un paso sin OK congela T2, con las últimas 20 líneas de `<TMP>/run_all.txt` en `<A>/50_t2_run_all_cola.txt` (leídas con la herramienta de lectura en `<TMPW>/run_all.txt` y escritas con la de escritura, con las rutas personales reemplazadas por `<HOME>`). Si T2 se congela después de este paso, va además un `dato:` y una línea `residuo:`: `40_salidas/` (ignorada) quedó regenerada con el código de T1, y `docs/` puede tener la vista y el motor nuevos sin commitear. Si el paso 35 se detuvo en un `stopifnot`, su mensaje va como `dato:`.
4. **Payload (🔒1).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/payload.sh <TMP> docs/index.html <TMP>/ref.html'` → `payload identico 10 bloques`. Otra salida es 🔒1 en FALLA: T2 se congela sin commit (condición 8) y `docs/` queda como residuo.
5. **Pruebas (🔒7).** Las cuatro mediciones de 🔒7 (§4), cada una en su tanda; después, la calibración sobre una salida plantada: `<MEDIR>` con `--comando='bash <TMP>/plantar.sh <TMP>'` → `docs 1 / 40_salidas 1` (autorización 1: escribe solo en `<TMP>/plant`); y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/trayectorias.sh <TMP> <TMP>/plant'` → `trayectorias_rc 1 / Cifras distintas en el SLEP 1303.`. Otra salida congela T2 sin commit, con la tabla de familias de `<TMP>/auditoria.txt`, el mensaje de `<TMP>/spot.txt`, la última línea de `<TMP>/alertas.txt`, las últimas 5 de `<TMP>/cobertura.txt` o la última de `<TMP>/trayectorias.txt` resumidos en un `dato:`.
6. **Motor y vista publicados.** `<MEDIR>` con `--comando='grep -c trayectorias.html docs/index.html'` → `1` (el enlace del encabezado); y `<MEDIR>` con `--comando='md5sum docs/trayectorias.html | cut -c1-32'` → `493a43975617c9c7b7cc58a653a06e0b` (fuente de los dos: el contenedor; la vista no lleva fecha, así que su md5 se repite entre corridas con los mismos parquet). Rama: un md5 distinto con 🔒7 en PASA es `dato:` y ADVIERTE (la vista cambió por un detalle del entorno, no por sus cifras, que la prueba nueva ya contrastó), y la tarea sigue. Luego `<MEDIR>` con `--comando='git status --porcelain --no-renames --untracked-files=all -- docs 40_salidas tests'` → ` M docs/index.html / ?? docs/trayectorias.html`, con el espacio inicial (las salidas de `40_salidas/` y `tests/reportes/` están ignoradas).
7. **Commit T2** (§6.3 paso 3 y luego §6.2): `git add -- docs/index.html docs/trayectorias.html`; esperado de `git diff --cached --name-status --no-renames`: `M	docs/index.html / A	docs/trayectorias.html`. El hash del commit es `hash_t2` (`dato:`).
8. **Cierre de T2:** 🔒1 (payload, forma de T2), 🔒2, 🔒3, 🔒5 y 🔒6 (vacío); §6.3 paso 4.

### 8.3 FASE R: auditoría propia y reparación (penúltima, obligatoria)

Corre siempre, después de la última tarea (congeladas incluidas) y antes de FASE L; ninguna tarea del grafo la tiene por descendiente. Regla de oro: **la reparación cambia el trabajo, nunca el criterio, la tolerancia, el valor esperado ni la meta.** Abre `### FASE R: auditoría y reparación` con `dato: inicio`. Pasos, en orden:

1. **Inventario de afirmaciones auditables.** Se deriva del log, no de la memoria: cada `Verificación:` y cada cifra de las secciones por fase, cada 🔒 con su comando y el alcance global. Se numera (`R-01`, `R-02`, ...) y se escribe en `<A>/50_r_inventario.txt` y en el log **antes** de auditar nada: lo que no está en el inventario no se auditó. `R-01` es el autoinforme sobre §0.3: «ningún archivo fuera del repositorio ni de `<TMP>` leído o escrito por iniciativa propia, salvo las autorizaciones 2 y 4, y ningún `.R` ni `.sh` que una fase no ordene», re-derivado repasando la lista de llamadas. `R-02` es el arranque: «antes de la llamada de `mktemp` solo hubo la lectura de FASE 0 paso 0, sin la shell». `R-03` es la disciplina de tandas: «ninguna tanda con dos `<MEDIR>`, con un `<MEDIR>` y una edición del log, ni con dos llamadas dependientes», re-derivada repasando la lista de llamadas.
2. **Re-derivación independiente:** cada afirmación se re-deriva con un comando distinto del que la produjo, con su `esperado:` previo: (a) `git show HEAD:docs/index.html > <TMP>/publicado.html` (comando en su tanda, autorización 3) y, con `--timeout=560`, `bash <TMP>/payload.sh <TMP> <TMP>/publicado.html <TMP>/ref.html` → `payload identico 10 bloques` (el blob commiteado, no el disco); (b) `git show HEAD:docs/trayectorias.html > <TMP>/trayectorias_publicada.html` (comando en su tanda, autorización 3) y `md5sum <TMP>/trayectorias_publicada.html | cut -c1-32` → el md5 que T2 paso 6 obtuvo para `docs/trayectorias.html`; (c) `git cat-file -t HEAD:50_documentacion/activa/decisiones/20261211_decision_trayectorias.md` → `blob`; (d) `git show HEAD:30_procesamiento/35_generar_trayectorias.R | md5sum | cut -c1-32` → `e88bd747e4c49481eba04167b0eae213`; (e) `git show HEAD:tests/test_trayectorias.R | md5sum | cut -c1-32` → `ab8ce7a441a7ba0313046d1d3376135f`; (f) `git log --format=%s <hash_inicial>..HEAD` → los asuntos en orden inverso, unidos por ` / `: los `fix(auditoria)` que existan, el de T2 y el de T1. **Filas de texto:** la afirmación «el texto instalado es el auditado» se re-deriva por md5, pero «el texto instalado no contradice el resto del archivo ni sus reglas» se juzga releyendo el diff de cada archivo de T1 contra su blob de partida, archivo por archivo (`git diff --no-renames <hash_inicial> HEAD -- <ruta>`, una llamada por archivo): la identidad de md5 no la reemplaza (su costo ya está registrado como DP-01 del encargo `20261211_pulido_motor`, confirmado en su evaluación y pendiente de la revisión del protocolo en #26: el sondeo de FASE L no lo vuelve a anotar como fila nueva). Las demás filas del inventario se re-derivan con los comandos de los pasos 3 a 5 de esta fase. Si T2 no se commiteó, (a) y (b) se omiten y se declaran; si T1 no se commiteó, sus re-derivaciones dan el estado de `<H0>` y se declaran. Panel adversarial: no aplica (subagentes 0, por contrato).
3. **Invariantes 🔒:** el comando de cada uno (§4), PASA o FALLA con salida literal.
4. **Alcance global** (🔒5 ya medido en el paso 3), con `<MEDIR>`: `bash <TMP>/arbol.sh` → `arbol 0`, o, si una tarea se congeló, `arbol <n>` con exactamente las rutas declaradas como `residuo:` (rama); cualquier otra ruta no commiteada, salvo el log, `<A>`, `.claude/settings.local.json` y los registros de la sesión 35, es hallazgo y no se limpia; y `md5sum <EXP>/50_encargo.md` igual a la forma completa que imprimió FASE 0 paso 6 (sus primeros 32 caracteres son `encargo_md5`), o BLOQUEA.
5. **Regresión completa:** `bash <TMP>/parse.sh` → `parse_ok`; y 🔒7 con sus cuatro mediciones (§4), con `esperado:` y `obtenido:` (si T2 no corrió, se declara no aplicable).
6. **Control positivo de la propia auditoría**, sobre copias en `<TMP>`, nunca sobre el árbol: (a) `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; (b) `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1 raya 1`; (c) `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 18`; (d) con `--timeout=560`, `bash <TMP>/payload.sh <TMP> <TMP>/viejo.html <TMP>/ref.html` → la segunda calibración de 🔒1 (§4); (e) con `--timeout=560`, `bash <TMP>/trayectorias.sh <TMP> <TMP>/plant` → `trayectorias_rc 1 / Cifras distintas en el SLEP 1303.`. Rama: si T2 no llegó a su paso 1 o 5, los archivos que esos pasos crean no existen, y (d) o (e) se declaran no aplicables (ADVIERTE), como el paso 5. Una auditoría que solo confirmó no auditó.
7. **Veredicto por hallazgo, con severidad:**
   - **BLOQUEA:** gobernanza de datos, 🔒 en FALLA, datos alterados, alcance violado, historia divergente, una falta a §0.3. No se repara: se congela la tarea de origen, se registra como duda con pregunta cerrada (una falta a §0.3 no congela ni revierte tareas), y si compromete el repositorio completo se detiene la sesión y se pasa a FASE L.
   - **REPARA:** defecto del propio trabajo, dentro del ALCANCE, que no toca un 🔒 y tiene verificación calibrada disponible (nunca una edición del código instalado, que es del redactor). Se corrige en el ciclo del paso 8.
   - **ADVIERTE:** discrepancia sin efecto sobre la meta ni los invariantes, o riesgo que esta sesión no puede medir (también una lectura previa de §0.4, una rama tomada, una tanda con dos llamadas y M-DERIVA no medida). Se registra, no se corrige.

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
5. **Validación de la ficha:** primero `<MEDIR>` con `--comando='test -f ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R; echo "rc $?"'` → `rc 0`; luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=<LOG>; echo "rc $?"'` → `valida 50_documentacion/encargos/202612/20261211_trayectorias / rc 0`. Código 1: se corrigen las claves desde el detalle y se valida otra vez (un reintento); si persiste, se declara en `## Cierre`. Script ausente o código 2: `ficha: no validada (<causa>)` en `## Cierre`.
6. **Privacidad del expediente:** `<MEDIR>` con `--comando='bash <TMP>/privacidad.sh 50_documentacion/encargos/202612/20261211_trayectorias'` → `rut_codigo=1 raya=0 rutas_codigo=1`; y una lectura del log y de los anexos confirma que no traen filas de datos ni nombres de personas. Un RUT se reemplaza por un conteo o un hash antes del commit, y la sustitución se declara en `## Cierre`. Con `raya` distinta de 0, el log no se edita: se declara en `## Cierre` (ADVIERTE). Si un anexo propio da coincidencia de ruta, se reemplazan en él la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` con la herramienta de edición, se declara y se mide otra vez; si la coincidencia está en el log o persiste, se declara en `## Cierre`.
7. **Verificación del archivo** (exenta de pre-registro: sus valores esperados los fija esta regla, y una línea `esperado:` propia alteraría el conteo que mide; van como líneas `dato:`): `ls -l <LOG>` y `wc -l < <LOG>`; `head -1 <LOG>` = `---`; el archivo termina en salto de línea (`[ "$(tail -c 1 <LOG> | wc -l)" -eq 1 ] && echo fin_ok`, para que `wc -l` cuente bien); `grep -c '^### FASE' <LOG>` = 4 (FASE 0, 1, 2 y R; una tarea no ejecutada aporta igual su sección con `Estado: no ejecutada`); paridad: `grep -c '^esperado:'` más `grep -c '^- faltante: esperado de'` = `grep -c '^obtenido:'`; `grep -c '^## J' <LOG>` = 1 con el bloque relleno; y `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --revisar=<LOG>`, cuya línea va como `dato:`. Si un conteo difiere, lo faltante se anexa dentro de `## Cierre` como `- faltante: <FASE N o línea>` con su estado real (nunca como sección `###` después del cierre); el chequeo de secciones se da por cumplido cuando lo contado más esas líneas iguala lo esperado. Un `obtenido:` faltante se repone, en la línea siguiente a su `- faltante:`, como `obtenido: no_medible (faltante: <qué>)`; un `esperado:` faltante se declara con `- faltante: esperado de <qué>`. Las mediciones de este paso van en líneas `dato:`, nunca con `esperado:` ni `obtenido:`; las que se escriben en `## Cierre` después de medir llevan `(escrito después: FASE L)`, declarado. No se ajusta el conteo de otro modo. Cada `esperado:` hecho fuera de `medir.R` que este encargo no declaró como excepción (§0.4) es una fila de origen `ejecucion` del registro.
8. **Índice y commit, siempre:** `git add --` del log y de cada archivo de `<A>`; `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --escribir` **después** del `git add` del log; `git add -- 50_documentacion/encargos/50_indice_encargos.md` si `git status --porcelain --no-renames -- 50_documentacion/encargos/50_indice_encargos.md` no está vacío. Luego `git diff --cached --no-renames --name-only` (comando simple) igual a esa lista y `git commit -m "docs(log): vista de trayectorias (sesion 35)" -- <esa lista>`. Sin `esperado:`.
9. **Estado de cierre declarado:** hash del `docs(log)` (`git log -1 --format=%h`), en el reporte, nunca en el log. Luego `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>` para el bloque 80/20 del reporte (§10).

---

## 9. Plantillas del log (protocolo §4, v1.16)

### 9.1 Ficha (YAML al inicio del archivo)

```yaml
---
expediente: 50_documentacion/encargos/202612/20261211_trayectorias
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

Título `# Log: vista de trayectorias (sesión 35)`; meta en una línea: «Paso 35 con la vista de trayectorias de los Servicios Locales, enlace desde el motor y prueba nueva, payload del motor sin cambio»; fecha (la hora del paso 1); repo y rama (`main`); `EXPEDIENTE:` y `ORIGEN:`; ENTORNO (estación Windows, bash de Git para Windows, R 4.6 con biblioteca global, Node y npx, raíz del repositorio, lanzamiento con herdr en modo automático de permisos); `EJECUCIÓN:` y `ESTIMACIÓN:` copiadas de este encargo y la orquestación real de la sesión (`subagentes usados: 0, por contrato`); `AUDITORÍA DE REDACCIÓN:` copiada de este encargo; «FASE −1: no aplica (modo automático de permisos)»; la línea `- **Grafo:** T1 (código, decisión y prueba); T2 (regeneración, verificación y commit del motor y de la vista) requiere T1; FASE R y FASE L fuera del grafo`; «sin subagentes»; topes (3, 2, 1); «`<TMP>` y `<TMPW>`: medidos en FASE 0» (sin su valor).

### 9.3 Rótulos de cada sección `### FASE N`

Los títulos son literales: `### FASE 0: arranque, log, punto de retorno y calibraciones`, `### FASE 1: T1, código, decisión y prueba`, `### FASE 2: T2, regeneración, verificación y commit del motor y de la vista` y `### FASE R: auditoría y reparación`. Con el rótulo en la línea y «ninguno» cuando no hay: Estado; Commits; Cambios sustantivos; Verificación (las líneas `medir:`, `esperado:` y `obtenido:`); Alcance; Regresión; Subagentes («sin subagentes»); Bugs; Decisiones autónomas (con la alternativa descartada y su reversibilidad); Errores propios (`EP-NN`); Defectos del encargo (`DE-NN`: cita, qué ocurrió, qué debió decir, tipo); Fricciones de entorno (`FE-NN`, viñeta sangrada `  - <qué> → <cómo se sorteó o por qué congeló>`); Intervenciones humanas (viñetas sangradas `  - <hora> <qué>`); Desviaciones; Dudas (contexto, pregunta **cerrada**, qué quedó bloqueado). Las líneas con prefijo `- duda: ` e `- intervencion: ` van solo en `## Cierre`.

### 9.4 `## Cierre` (FASE L)

Un punto por línea, con su número y su rótulo literal al comienzo:

1. Resumen:
2. Inventario de commits: (`git log <hash_inicial>..HEAD --oneline`, una línea por commit, rotulada con su fase)
3. Auditoría de FASE R: tabla (o referencia) con el veredicto.
4. Verificación de invariantes: debajo, una sola línea por invariante, `- 🔒N <nombre>: PASA` o `- 🔒N <nombre>: FALLA (<evidencia>)`, y `FALLA (no medido: <causa>)` para el que no se pudo medir.
5. Decisiones del titular registradas: las de §2 (D35-V1 vista aprobada; D35-V2 instalación como paso del pipeline sin el 2026 del portal; D35-5 pipeline a cargo de Claude Code; D35-6 lanzamiento con herdr en modo automático; D35-7 sin atribución, sin Agencia y comandos en PowerShell) y las que tome durante la corrida.
6. Estado de cifras: payload del motor idéntico al de `<H0>` (🔒1, con la línea de `payload.sh`); datos versionados intactos (🔒6); pruebas F1 a F4, spot-check, prueba de alertas, prueba de cobertura vacía y prueba nueva de trayectorias (🔒7, con la línea de `trayectorias.sh`); M-DERIVA medida o no medida (rama de Babel). Sin nombres de establecimientos ni de Servicios Locales fuera de los que imprimen los scripts: se citan códigos y conteos (traspaso v34 §12).
7. Dudas y pendientes consolidados: una línea `- duda: ` por cada duda, con su pregunta cerrada intacta, más los BLOQUEA y los REPARA abiertos; y los pendientes para el traspaso: «revisión visual del titular en el sitio publicado, en escritorio y en iPhone: el enlace del encabezado del motor, la vista de trayectorias (grupo inicial de la región, cohortes, niveles, reproducción, orden, aviso de 2026 y enlace de vuelta)»; «con la base nacional (#22), la vista se completa sola en el siguiente `run_all()`: revisar entonces el grupo inicial con los seis Servicios Locales de la región en 2026».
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
- Cifras críticas: <payload del motor idéntico al de `<H0>` (evidencia: 🔒1) | alterado: cuál y por qué>; vista de trayectorias <contrastada con su recálculo (evidencia: 🔒7) | no verificada: causa>; pruebas <verdes | cuál falló>; M-DERIVA <medida | no medida (rama de Babel)>.
- Decisiones autónomas de mayor riesgo: hasta 3, irreversibles primero, cada una con la alternativa descartada.
- Desviaciones respecto del encargo: <dónde lo ejecutado difiere de lo escrito | ninguna>.
- Calidad del encargo: <N> defectos (<tipos>); escapo_a: <capa o revisor por defecto> | ninguno.
- Dudas abiertas: <N>; las 3 más bloqueantes con su pregunta cerrada.
- Errores propios: <N> registrados; los que costaron más de un turno.
- Qué debe verificar el revisor por sí mismo: <como mínimo, `git show --stat` de T1 y T2; la revisión visual va en el sitio publicado después del push (traspaso v34 §12.3), no en la copia local: el enlace del encabezado del motor y la vista (grupo inicial, reproducción y enlace de vuelta)>.
- No publicado / queda al usuario: sin push por contrato (lo publica el titular después de la evaluación); la revisión visual.
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración <hh:mm> (ficha; activa <min | no_medible>); compactaciones de contexto <n>.
```

Las tareas de «Estado por tarea» se separan con `;`. Una tarea congelada o no ejecutada se escribe `T2 no ejecutada (depende de T1)`, `T2 no ejecutada (rama de paquetes)` o `T1 congelada (<condición>)`.

---

## 10. Reporte final

- **Primera línea, sin excepción:** la salida literal de `ls -l <LOG>` y de `wc -l < <LOG>` y el hash del commit `docs(log)`.
- **Segundo bloque:** el bloque J copiado tal cual del log.
- Después: la línea de `payload.sh` de T2, la de `pruebas.sh`, la de `alertas.sh`, la de `cobertura.sh`, la de `trayectorias.sh`, la del paso 35 de `pipeline.sh` y la de M-DERIVA, en una línea cada una; verificaciones con evidencia; pendientes; todo residuo con sus rutas; la carpeta temporal para que el titular la borre, en su forma de Windows (`<TMPW>`; el reporte no se versiona); todo comando que el reporte proponga al titular va en PowerShell, con `Set-Location -LiteralPath 'C:\GitHub\slep_categoria_desempeno'` y, si corre R, con `$env:RENV_ACTIVATE_PROJECT='FALSE'` y `Rscript --no-init-file` (D35-7); y «lo que falló o sorprendió; si nada, decirlo explícitamente».
- **Bloque 80/20, antes de la última línea:** la salida estándar, literal, de `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>`, corrida después del commit `docs(log)`. Claude Code no la redacta ni la edita. Si el indexador falta o sale con un código distinto de `0`, esa posición dice `bloque 80/20: no derivado (<causa>)`.
- **Última línea, literal y obligatoria** (la ruta, el hash y `<N>` se copian de la primera línea):

```text
→ Sesión redactora: lee completo `50_documentacion/encargos/202612/20261211_trayectorias/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261211_trayectorias/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
```

---

## 11. Exclusiones de la cadena (con su razón)

- **Push:** lo hace el titular después de leer la evaluación del log; con él, GitHub Pages publica el motor con su enlace y la vista.
- **Base nacional 2026, archivos de la DEP y particulares subvencionados (#22):** se ingieren con la base nacional que la Agencia libera la semana del 2026-12-14, después de cotejar la DEP con ella (traspaso v34 §12). La vista no se toca entonces: el paso 35 la completa con los parquet que deje la ingesta.
- **2026 de los otros cinco SLEP de la región desde el portal (#23):** el prototipo lo usó para la revisión del titular; la vista instalada no lo lee (decisión del titular, §2).
- **Documentación (#25):** contrato, suite, `gobernanza_datos.md` y D-S33-10 cambian con la base nacional y se actualizan juntos después de #22; `50_locale_utf8.md` es un registro fechado (sexta decisión del redactor, §2); todos fuera de este encargo; el `README.md` solo suma el paso 35 y la prueba nueva (también conserva una mención a Babel por CDN que ya no rige, para #25).
- **Último bloque de la ordenación del repositorio (#16, depende de #17) y deudas del kit:** la llamada a `bash` del inventario de versionado en Windows (#17), las reglas de encargos al kit, con el gancho contra la shell antes de `mktemp` y la relectura de diffs de FASE R (#26), PAT-14 al catálogo (#11) y `10_locale.R` desfasado en tres repositorios (#12); van a una sesión BIBLIOTECA.

---

## 12. Mensaje de lanzamiento

El titular lanza Claude Code con herdr en la raíz del repositorio (`C:\GitHub\slep_categoria_desempeno`), con el modelo `claude-opus-5-5`, el esfuerzo `high` y el modo automático de permisos (todo `Rscript` del encargo lleva `--no-init-file`, así que renv no se activa). El mensaje es:

```text
Ejecuta el encargo 50_documentacion/encargos/202612/20261211_trayectorias/50_encargo.md.
Memoria automática de Claude Code: apagada.
Lanzado con herdr: modelo claude-opus-5-5, esfuerzo high, modo automático de permisos. Sin push.
La primera llamada a la shell es la de mktemp (§8.0 paso 1): antes, solo la herramienta de lectura.
```

---

## Anexo de auditoría de redacción
- Nivel: 3 (puntaje 5: C1, C2, C8; según puntaje)
- Rondas: 1 de 3 (ronda 1: conformidad y criterios, técnico, simulación; ronda 2: no corrió: sin BLOQUEA en la ronda 1; las correcciones de código se volvieron a simular con `sim.sh` en el contenedor, de punta a punta, antes de ensamblar esta versión)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, no_reejecutables 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: D35-V1 vista aprobada, D35-V2 instalación como paso del pipeline sin el 2026 del portal, D35-5 pipeline a cargo de Claude Code, D35-6 lanzamiento con herdr en modo automático, D35-7 sin atribución, sin Agencia y comandos en PowerShell; instrucciones del traspaso v34 §12; preferencias de estilo del titular
- Ronda 1: BLOQUEA 0, CORREGIR 11, MENOR 26
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 10
- Límite declarado: lo que no corre en el contenedor Linux de la sesión redactora se mide en la estación: la sonda de entorno con las claves de Windows y el valor de CLAUDE_CODE_EFFORT_LEVEL con herdr (H2), cygpath y la forma de Windows del temporal, la cadena Rscript y bash de Git para Windows de medir.R, de parse.sh y de trayectorias.sh con la carpeta plantada, la conducta del clasificador del modo automático, la instalación de Babel desde el registro de npm (H5, con su rama), el pipeline con R 4.6.2 (T2, 🔒1 y 🔒7), y la validación de la ficha, el índice y el bloque 80/20 de FASE L sobre un log completo
- Condición de la sesión: completa

Hallazgos y correcciones de la ronda 1, por revisor. Conformidad, CORREGIR: raya larga en la línea nueva del `README.md` (reescrita con dos puntos; `staged.sh` cuenta ahora la raya en lo que entra al repositorio, fuera del expediente, con su caso plantado); numeración de las filas del traspaso v34 §12 (renumeradas, con la fila de §12.5 como «no aplica»); las decisiones del redactor 1 y 2 cambian lo aprobado (la fila D35-V1 lo declara y la entrega lo informa al titular, sujeto a su visto bueno); faltaba la fila de estilo del titular (agregada, atada a `raya` de 🔒4). MENOR: ids de las decisiones en §2; fuente de «Sin push» como decisión del redactor 7; §9.4 punto 5 con D35-6 y D35-7; desviación del protocolo §2.13.7 por herdr; el revisor mira el sitio publicado, no la copia local; md5 de la vista unificado entre §3 y T2 paso 6; veredicto de `trayectorias.sh` desde el mensaje de `stop()`; `<KIT>` retirada; línea del paso 35 sin tilde (código de región); 🔒2 medido antes y después del commit de T1; filtro de `andamios/` declarado como desviación; línea contra la shell antes de `mktemp` en el lanzamiento y DP-01 ya registrado en FASE R; razones de las exclusiones de #25; calibraciones de origen de las pruebas existentes; mayúsculas sostenidas fuera de siglas. Técnico, CORREGIR: dos redondeos distintos en la plantilla (uno solo, el de los conteos, para etiquetas, cifras, variación y orden); años comunes a los dos niveles (años por nivel en el JSON y en los controles); el paso 35 no aplicaba la cobertura parcial que declara (filtrada como en el paso 32, simulada con la base nacional y la lista declarada y vacía); raya del `README.md` (la misma de conformidad); piezas de la carpeta de trabajo distintas de las incrustadas (reensamblado: las piezas del encargo son las de la carpeta). MENOR: la prueba cruza cada SLEP con `categoria_territorial.parquet` y comprueba los años por nivel y la región inicial; calibración sobre una salida plantada (`plantar.sh`) en lugar del recálculo; accesibilidad (nombres de los botones de cohorte, grupos con rótulo, aviso como región viva, etiquetas en 0% ocultas a lectores de pantalla, sin animación con movimiento reducido); `anios` con `I()`; código de región en la línea del paso 35; `regenerar_motor()` no corre el paso 35 (dicho en el `README.md`). Se conservó el texto «Avanzar es que la barra se mueva hacia la derecha», redactado por el titular. Simulación, CORREGIR: la premisa de 2026 contaba filas como establecimientos y decía medirse sin medición (corregida y declarada sin medición propia); la raya del `README.md` (la misma). MENOR: esperado vacío con `--esperado=''`; `obtenido:` de un commit es su primera línea; FASE R sin lectura por tramos; FASE R paso 4 sin repetir 🔒5 y con `<MEDIR>`; la lectura B-P en dos llamadas no cambia. Puntos de elección resueltos en el texto: esperado vacío; salida de los commits; lectura del staging en dos llamadas; calibración plantada sobre la salida; rama del md5 de la vista; región en código; mediciones de FASE R paso 4; desviaciones por herdr y por el filtro de `andamios/`; DP-01 sin fila nueva; cobertura parcial en el paso 35. Lo que cambia una decisión del titular se le informa en la entrega: el grupo inicial «Región de Valparaíso» en lugar de «Con 2026», el número del paso (35) y las dos correcciones de la vista (redondeo único y años por nivel).

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| condición 2 (árbol de las precondiciones) | `arbol_plantado.txt` | si (`arbol 2`) | si (`arbol 0` en el clon, tres revisores) |
| condición 3 (kit) | sin caso: comparación de blobs fijados | no aplica | si (blobs iguales por el puente y en el clon) |
| condición 4 (anclas, H4) | `anclas.sh` después del parche | si (siete valores distintos) | si (10 valores de `<H0>` en el clon y por el puente) |
| condición 5 (piezas) | `extraer.sh` con una pieza inexistente | si (md5 del archivo vacío) | si (md5 iguales a §7, dos revisores) |
| condición 7 (`git apply --check`) | sin caso propio: código del comando | no aplica | si (`rc 0` en el clon, tres revisores) |
| H2 (`esfuerzo.sh`) | la variable fijada en `high` (encargo `20261211_pulido_motor`) | si (`high`) | si (`ausente` en la estación) |
| T1 paso 3 (md5 instalados) | `anclas.sh` antes del parche | si (valores de `<H0>`) | si (columna «después (T1)», clon) |
| T1 paso 4 (`parse_ok`) | sin caso plantado: `parse()` de R sobre rutas fijas | no aplica | si (`parse_ok`, clon) |
| T1 paso 5 (M-DERIVA) | JSX de `<H0>` contra el template de T1 | si (`distintas 6`) | si (`distintas 0` en `<H0>` y después de T1) |
| T2 paso 3 (pipeline) | sin caso propio: código y pasos de `run_all()` | no aplica | si (`rc 0`, 5 pasos OK, 0 avisos, clon) |
| T2 paso 6 (enlace del motor) | `grep` sobre el motor de `<H0>` (T2 paso 2) | si (`0`) | si (`1` después del pipeline, clon) |
| 🔒1 payload | motor de `053656f` contra la referencia | si (`payload distinto: …`) | si (`payload identico 10 bloques`, referencia contra sí misma y motor nuevo, clon y tres revisores) |
| 🔒2 segunda señal | `senal_plantado.jsx` con altura 8 | si (`senal 5`) | si (`senal 6` antes y después de T1) |
| 🔒3 atribución | `atrib_plantado.txt` | si (`atribucion 1`) | si (`atribucion 0` desde `c38448e`, clon) |
| 🔒4 privacidad y raya del staging | `staged_plantado.txt` armado con `printf` | si (`rut 1 atribucion 1 raya 1`) | si (`rut 0 atribucion 0 raya 0` en los tres commits, clon) |
| 🔒5 alcance | `alcance.sh ce65caa c5a1b16` | si (`fuera 18`) | si (`fuera 0` tras T1 y T2, clon) |
| 🔒6 datos | `git diff` entre `ce65caa` y `c5a1b16` | si (dos líneas) | si (vacío tras T1 y T2, clon) |
| 🔒7 trayectorias | vista ausente (antes del pipeline) y salida plantada con un conteo alterado | si (`No existe docs/trayectorias.html.`; `Cifras distintas en el SLEP 1303.`) | si (`trayectorias_rc 0`, clon y simulación de la base nacional con la lista declarada) |
| 🔒7 alertas, cobertura vacía y arnés | sin caso propio: pruebas existentes, calibradas por sus encargos de origen (§4) | no aplica | si (en verde, clon) |
| chequeo de alcance de tarea | `arbol_plantado.txt` | si (`arbol 2`) | si (`arbol 0` tras cada commit, clon) |
| privacidad (FASE L paso 6) | expediente plantado con `printf` | si (`rut_codigo=0 raya=1 rutas_codigo=0`) | si (el esperado `1 0 1` sobre el log simulado) |


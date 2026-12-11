# Encargo: pulido del motor antes de la base nacional 2026 (sesión 35)

> Patrón: `encargos_autonomos/encargo_autonomo_claude_code_v1.md` (v1.16) del
> kit `herramientas_dev`. Este encargo transcribe lo que Claude Code necesita del
> patrón (arranque, ficha, bloque J, FASE R, FASE L y reporte): no hace falta
> abrirlo. Léelo completo con la herramienta de lectura, en tramos de 200 líneas
> con `offset` y `limit`, hasta el anexo de auditoría, antes de la llamada de
> `mktemp` (§8.0 paso 1). Redactado por el asistente de análisis en la sesión 35
> (2026-12-11), sobre `main` en `829881e`, igual a `origin/main`.
> Destino: `50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md`.

```text
EXPEDIENTE: 50_documentacion/encargos/202612/20261211_pulido_motor; ORIGEN: ninguno
EJECUCIÓN: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0
ESTIMACIÓN: sin base (n < 5)
AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 5: C1, C2, C8); anexo al final
```

---

## 0. Encabezado de contrato

- **Meta:** cerrar el pendiente #24 (pulido del motor) antes de la base nacional 2026: (a) los nombres de región del motor salen de `nombre_region` de `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`, con tildes; (b) la trayectoria, su leyenda y la cabecera de la tabla de Alertas muestran solo los años con categoría del nivel elegido (Educación Media sin 2016); (c) la tabla de Alertas muestra 50 filas y un botón «Mostrar 50 más» (en el último tramo, las que quedan); (d) el paso 32 tolera una `COBERTURA_PARCIAL` vacía, con una prueba nueva que corre los pasos 32 y 33 con 2026 como vigente nacional y la lista vacía; (e) la decisión de alertas registra las tres precisiones como confirmadas por el titular, y una decisión nueva registra (a) a (d). Se instala el parche de §7, se regenera el motor y se verifica que del payload solo cambian los nombres de región. Dos commits de trabajo (código con sus decisiones y su prueba; motor regenerado), sin push: lo publica el titular después de la evaluación (fuente: decisiones del titular de la sesión 35, §2; código redactado y simulado por la sesión redactora, §1).
- **Modo y disciplina:** modo autónomo, todo en este turno. Subagentes: **no se admiten** (`Subagentes: 0` en cada tarea; tampoco los que la herramienta lance por su cuenta para revisar su trabajo). Si la sesión quedó en `ultracode`, el encargo manda: 0 subagentes, y el encabezado del log lo declara.
- **Abreviaturas.** `<EXP>` es `50_documentacion/encargos/202612/20261211_pulido_motor`; `<A>` es `<EXP>/anexos`; `<LOG>` es `<EXP>/50_log.md`; `<KIT>` es `../herramientas_dev`, el kit, hermano del repositorio en la estación; `<TMP>` es la carpeta que crea `mktemp -d -p /tmp` en FASE 0 paso 1, en su forma de Git Bash (`/tmp/tmp.<sufijo>`), que es la que va en los comandos; `<TMPW>` es la misma carpeta en la forma que imprime `cygpath -m`, la que usan las herramientas de lectura, escritura y edición; `<H0>` es `829881e`, el `HEAD` de partida. `<TMPW>` lleva la carpeta personal del titular: **nunca** se escribe en el log ni en `<A>`.
- **MEDIR.** Toda medición con valor esperado, desde que existe el log (FASE 0 paso 4), corre con
  `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --log=<LOG> --esperado='<esperado>' --comando='<comando>'`,
  que escribe `medir:`, `esperado:` y `obtenido:` en ese orden, corre el comando con el bash de Git para Windows desde la raíz y devuelve su código (forma `<MEDIR>`). Las corridas largas (instalación de Babel, M-DERIVA, pipeline, pruebas, verificación de regiones) agregan `--timeout=560`, y la herramienta de shell se llama con un plazo de 600000 ms. Ningún `--comando` de este encargo lleva comillas dobles internas con `|` o `^`.
- **Un esperado literal por medición, de 20 líneas o menos.** `medir.R` manda a un anexo toda salida de más de 20 líneas y entonces su `obtenido:` no puede coincidir: ninguna medición de este encargo con esperado literal pasa de 20 líneas.
- **Esperado literal, sin alternativas.** Cada `esperado:` es una sola salida literal. Donde el encargo prevé otra salida legítima, la nombra junto a la medición como **rama**: el ejecutor no reescribe el esperado; deja el `obtenido:` como salió, anota en un `dato:` qué rama aplica y sigue la regla de la rama.

### 0.1 Contrato de entorno

1. **ENTORNO:** Claude Code en la estación Windows del titular (`estacion_windows`), con la herramienta de shell en el bash de Git para Windows, lanzado por el titular con herdr, con el directorio de trabajo en la raíz del repositorio `slep_categoria_desempeno` (se comprueba en FASE 0 paso 1), el modelo y el esfuerzo de `EJECUCIÓN:` y el **modo automático de permisos** (§12). R es 4.6 con la **biblioteca global** del usuario: todo `Rscript` de este encargo lleva `--no-init-file` (el `.Rprofile` del repositorio activa renv, cuya biblioteca no está restaurada en esta estación). Node y npx están en el `PATH` (H5). **Presencia del titular:** lanza y queda disponible; el modo automático de permisos cubre los diálogos, por eso no hay FASE −1. **Red:** solo la instalación de Babel en `<TMP>` (autorización 4). Sin `git fetch` y sin push. Todo bloque de más de una línea va en un `.sh` de §7; `bash -c '...'` queda para un comando de una línea; nunca un heredoc. **Archivos que escribe la herramienta de escritura en Windows:** pueden salir con CRLF; por eso todo archivo que se instala en el repositorio llega por el parche de §7 (extraído con `extraer.sh`, con LF) y se verifica por md5.
2. **INSUMOS:** este archivo; el repositorio en `<H0>`; el auxiliar versionado `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` (md5 en §3), que lee el paso 30 y la pieza `verificar_regiones.R`; los parquet intermedios de `40_salidas/intermedios/` (ignorados), que el pipeline reescribe en T2 y que lee la prueba nueva; los insumos de `20_insumos/` que lee `run_all()` (entre ellos `matricula_rbd_ense.parquet`, que también copia la prueba nueva), sin cambio; las piezas de §7, extraídas de este encargo en FASE 0 paso 5; del kit, `encargos_autonomos/medir.R`, `encargos_autonomos/sonda_entorno.R`, `encargos_autonomos/98_indexar_encargos.R` y `plantillas/10_locale.R` (este último lo ejecutan `medir.R` y `sonda_entorno.R` por su cuenta), con sus blobs fijados en H3 (§3); los paquetes `@babel/cli`, `@babel/core` y `@babel/preset-react` 8.1.5 del registro de npm (autorización 4). Nada más.
3. **POSICIÓN:** todo comando se escribe desde la raíz del repositorio, sin `cd` (las variables de shell no persisten entre llamadas; las rutas de `<TMP>` se escriben completas con su valor), salvo el `cd` que `babel.sh` y `mderiva.sh` hacen en su subshell. Toda variable de entorno de la que dependa una compuerta se mide dentro de R. Las horas se miden con `date -Iseconds`. Todo `git status` y `git diff` lleva `--no-renames`.
4. **EXPEDIENTE:** `<EXP>`. El log es `<LOG>`; las salidas largas van a `<A>`. El log y `<A>` están en el ALCANCE de toda tarea; `<EXP>/50_encargo.md` no está en el de ninguna (se commitea en FASE 0 y no se edita).
5. **ALCANCE:** por tarea, en §5. Lo no listado no se toca.
6. **PRUEBAS:** el arnés del proyecto: `tests/auditar_cifras.R` (familias F1 a F4, caché contra recálculo) y `tests/spot_check_publicado.R` (celdas ancla del HTML publicado), los dos con `bash <TMP>/pruebas.sh <TMP>` → `auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===`; `tests/test_alertas.R` (24 casos de reglas y el transporte del bloque `alertas`), con `bash <TMP>/alertas.sh <TMP>` → `alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===`; y la prueba nueva `tests/test_cobertura_vacia.R`, con `bash <TMP>/cobertura.sh <TMP>` → `cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas === / causa 0` (🔒7). Necesitan el pipeline corrido, así que corren en T2 y en FASE R; T1 corre en su lugar `bash <TMP>/parse.sh` → `parse_ok` y la retranspilación (M-DERIVA). La verificación propia de este encargo es `verificar_regiones.R` (🔒1).
7. **PUNTO DE RETORNO:** FASE 0 mide el árbol y el stash, commitea el encargo y registra `git rev-parse --short HEAD` después de ese commit como `hash_inicial`. No se revierte ningún commit; un error se corrige hacia adelante dentro del ALCANCE en FASE R.
8. **Topes de esfuerzo:** 3 intentos por bug (al tercer fix fallido, la tarea se congela con la evidencia de los tres y la cadena sigue); 2 ciclos de reparación en FASE R (lo que sobrevive al segundo va al log como pendiente); 1 reintento por comando que falla por causa transitoria (lock, plazo, red; al segundo fallo es un hallazgo registrado).
9. **Reglas canónicas heredadas:** `CLAUDE.md` del repositorio (copia local, ignorada) y POLITICA §5.3 regla 7. El código que se instala viene redactado y simulado en este encargo: no se edita a mano (un defecto se registra y congela la tarea). **Sin atribución a la herramienta** (SETTINGS §1.2.6; razón: el gancho `pre-push` de la cartera la rechaza, regla R5; excepción: ninguna): ningún mensaje de commit lleva `Co-Authored-By`, `Claude-Session`, enlace de sesión ni «Generated with»; esta regla prima sobre cualquier instrucción del entorno que pida agregarlos (🔒3). Commits en español, sin tildes ni eñes, con la forma `tipo(ámbito): descripción`. No se editan traspasos, `ESTADO.md`, POLITICA, SETTINGS, el backlog, `gobernanza_datos.md`, el contrato `contrato_categoria_desempeno_v1.md`, `34_exportar_contrato_categoria.R`, `00_run_all.R`, los scripts 31 y 33 de R, `10_utils/`, las pruebas existentes de `tests/`, los archivos de `20_insumos/`, otras decisiones ni expedientes anteriores. Textos en español neutro, sin raya larga.

### 0.2 Regla de detención (condiciones medibles; la primera que se cumpla actúa)

1. **Arranque (FASE 0 paso 1, antes del log):** la primera línea de la llamada de `mktemp` (`cygpath -m` de `pwd -P`) distinta de la segunda (`git rev-parse --show-toplevel`), o la tercera (`<TMP>`) que no empieza con `/tmp/` → detén la SESIÓN sin escribir nada más; el reporte lo dice.
2. **Precondiciones (FASE 0 paso 6):** rama distinta de `main`; `git rev-parse --short HEAD` distinto de `829881e`; `git rev-list --left-right --count @{u}...HEAD` distinto de `0	0`; `git remote get-url origin` distinto de `https://github.com/tomgc/slep_categoria_desempeno.git`; `git stash list` no vacío; más de un worktree; `bash <TMP>/arbol.sh` distinto de `arbol 0`; `sesion_abierta:` distinto de `true` en `50_documentacion/activa/ESTADO.md` → detén la SESIÓN y reporta cuál; no la resuelvas.
3. **Kit (H3):** un blob de los cuatro archivos del kit distinto del de §3, o uno de ellos con cambios locales → detén la SESIÓN.
4. **Anclas (H4):** un md5 de §3 distinto del esperado, o la lista de `40_salidas/intermedios/` distinta de §8.0 paso 9 → detén la SESIÓN (el repositorio cambió desde la redacción).
5. **Piezas:** una pieza extraída con md5 distinto del de §7 → detén la SESIÓN.
6. **Entorno de ejecución (H5):** `paquetes FALSE` → T2 queda no ejecutada (rama de paquetes: el pipeline y las pruebas no corren sin los paquetes, y este encargo no instala paquetes de R), T1 sigue; `node no` o `npx no`, o la instalación de Babel con un código distinto de 0 → la retranspilación (M-DERIVA) queda no medida, es ADVIERTE en FASE R y la cadena sigue (rama de Babel).
7. **Parche:** `git apply --check` del parche con código distinto de 0 → congela T1 y T2 queda no ejecutada (no se aplica a mano ni por otra vía).
8. **Invariante:** un 🔒 en FALLA al cierre de una fase → congela la tarea de esa fase y sus descendientes; si se midió después del commit, la tarea queda congelada con su commit (no se revierte) y sus archivos modificados se anotan como `residuo:`.
9. **Denegación:** un comando autorizado rechazado (por el titular o por el clasificador del modo automático) → en una tarea, congela la tarea en curso y sus descendientes, con la cita literal en la sección de la fase; antes del log (FASE 0 pasos 1 a 3), detén la SESIÓN como en la condición 1; en FASE 0, una denegación de `babel.sh` o de `mderiva.sh` aplica la rama de Babel (condición 6) y cualquier otra, la condición 12; en FASE R y FASE L, se registra como duda y la fase sigue. Nunca se reintenta por otra vía.
10. **md5 del encargo:** `md5sum <EXP>/50_encargo.md` distinto de `encargo_md5` al cerrar una fase → congela esa tarea y sus descendientes.
11. **Sesión detenida con el log ya creado:** la tarea en curso queda congelada; las tareas sin ejecutar abren igual su sección con `Estado: no ejecutada (sesión detenida: condición N)`. FASE R se omite y el bloque J lo declara como `omitida: condición N` (también en `fase_r.veredicto`). FASE L corre siempre, y su paso 7 espera las secciones que existan más una línea `- faltante: FASE R (omitida: condición N)`. Si la sesión se detuvo antes del commit `docs(encargo)`, FASE L corre los pasos 1 a 7 y no hace commit: el log queda sin seguimiento y se declara en el reporte; lo que necesita `hash_inicial` se anota `no_medible`.
12. **Residual:** cualquier estado, conteo o resultado no enumerado en este encargo → congela ESTA tarea, regístrala como duda (contexto en una línea, pregunta CERRADA, qué quedó bloqueado) y sigue con la próxima tarea independiente. Fuera de una tarea: en FASE 0, detén la SESIÓN; en FASE R y FASE L, se registra como duda y la fase sigue. **Residuo de una tarea congelada:** sus archivos sin commitear se dejan como están, se anotan como `residuo:` y no se limpian.

### 0.3 Autorizaciones (lista cerrada)

1. `mktemp -d -p /tmp` (una vez, FASE 0 paso 1); `mkdir -p <A>`; el testigo de FASE 0 paso 3; extraer las piezas de este encargo con el `sed` de FASE 0 paso 5 y con `bash <TMP>/extraer.sh`, hacia `<TMP>` y `<A>`; escribir con la herramienta de escritura en `<TMPW>` los archivos plantados de H6 (`atrib_plantado.txt`, `arbol_plantado.txt`) y con los `printf`, el `sed` y el `mkdir` de H6 `staged_plantado.txt`, `senal_plantado.jsx` y el expediente plantado de `privacidad.sh` (`<TMP>/priv`); con el `sed` de T2 paso 2, `<TMP>/test_plantado.R`; y con los comandos de T2 paso 2, la carpeta `<TMP>/viejo` y sus tres archivos.
2. Correr con `bash` las piezas `.sh` de `<TMP>`, y con `Rscript --no-init-file` la pieza `.R` de `<TMP>` (por medio de `regiones.sh` y de `parse.sh`), los cuatro archivos del kit nombrados en §0.1 punto 2 (`98_indexar_encargos.R` con `--validar=<LOG>`, `--escribir` y `--resumen=<LOG>`), `00_run_all.R` (por medio de `pipeline.sh`, T2), los dos archivos de pruebas de `tests/` que corre `pruebas.sh` (T2 y FASE R), `tests/test_alertas.R` y su copia plantada `<TMP>/test_plantado.R` (por medio de `alertas.sh`, T2 y FASE R) y `tests/test_cobertura_vacia.R`, con o sin la carpeta `<TMP>/viejo` (por medio de `cobertura.sh`, T2 y FASE R). Son lo único fuera del repositorio y de `<TMP>` que se lee o se corre; `git -C ../herramientas_dev hash-object` y `git --no-optional-locks -C ../herramientas_dev status` (H3) solo leen. `test_cobertura_vacia.R` escribe y borra su propia copia en el temporal de R (`tempdir()`).
3. `git show <ref>:<ruta> > <TMP>/<archivo>` de exactamente cinco casos: `<hash_inicial>:30_procesamiento/33_app.jsx` a `<TMP>/app_viejo.jsx` (T1 paso 5); `<hash_inicial>:docs/index.html` a `<TMP>/ref.html` y `053656f:docs/index.html` a `<TMP>/viejo.html` (T2 paso 1); `<hash_inicial>:30_procesamiento/32_agregar_territorial.R` a `<TMP>/viejo/32_agregar_territorial.R` (T2 paso 2); y `HEAD:docs/index.html` a `<TMP>/publicado.html` (FASE R paso 2).
4. **Instalación de Babel en `<TMP>` (H5):** `bash <TMP>/babel.sh <TMP>` por `<MEDIR>`, una vez (más un reintento por causa transitoria): crea `<TMP>/babel` con un `package.json` propio (`{}`), corre ahí `npm install --prefix . --no-audit --no-fund @babel/cli@8.1.5 @babel/core@8.1.5 @babel/preset-react@8.1.5` con su salida en `<TMP>/npm.txt` y copia `babel.config.json`. Razón: la retranspilación de `33_app.jsx` (M-DERIVA) verifica que el template instalado sea el que deriva de la fuente; Babel 8.1.5 es la versión con que la sesión redactora la midió y con la que los encargos de la sesión 34 la midieron en esta estación. Excepción: ninguna otra instalación (ni de paquetes de R, ni global).
5. En T1: `git apply <TMP>/motor.patch`, solo después de `git apply --check` con código 0.
6. En T2: `bash <TMP>/pipeline.sh <TMP>`, que corre `run_all()` (pasos 30 a 33): reescribe los parquet ignorados de `40_salidas/`, `40_salidas/motor_categoria.html` (ignorado) y `docs/index.html`; `bash <TMP>/pruebas.sh <TMP>`, que escribe los reportes ignorados de `tests/reportes/`; y `bash <TMP>/alertas.sh`, `bash <TMP>/cobertura.sh` y `bash <TMP>/regiones.sh` con sus argumentos de §4, que no escriben en el repositorio.
7. Todo commit con la forma de §6.2, en `main`: `docs(encargo)` (FASE 0), uno por T1 y T2, los `fix(auditoria)` de FASE R y el `docs(log)` de FASE L.
8. Crear el log con la herramienta de escritura; anexarle líneas con la herramienta de edición o con `medir.R`; reemplazar con la herramienta de edición las claves `null` de la ficha y la línea `(lo rellena FASE L)` del bloque J. Ninguna otra edición de texto ya escrito, salvo las de rama: corregir en FASE L pasos 5 y 7 las claves de la ficha que el validador lista o que cambie una fila nueva del registro, declarándolo en `## Cierre`; reemplazar un RUT por un conteo o un hash en FASE L paso 6; y reemplazar la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` en un anexo propio en FASE L paso 6. Además: escribir `<A>/50_r_inventario.txt` (FASE R paso 1) y, con la herramienta de escritura, los anexos que cada fase ordena (el de la cola del pipeline, T2 paso 3, después de leer `<TMPW>/run_all.txt` con la herramienta de lectura).

**Nada más.** Cada prohibición, con su razón y su excepción:

- ningún `rm`, `rmdir`, `unlink` ni `git rm`, tampoco dentro de `bash -c` ni de un `.sh` (razón: nada se borra; excepción: ninguna; el `unlink()` interno de `test_cobertura_vacia.R` sobre su copia en `tempdir()` es parte de la prueba instalada); `<TMP>` queda al terminar y el reporte lista su ruta para que el titular la borre;
- ningún `--force`, `--no-verify`, `revert`, `reset`, `restore`, `checkout --`, `stash` (salvo `git stash list`), `commit --amend`, `git add -A`, `git add .`, `git add -f` ni `git commit -a` (razón: staging selectivo y sin reversión; excepción: ninguna);
- ningún `git fetch`, `git pull` ni `git push` (razón: la publicación la hace el titular después de la evaluación; excepción: ninguna);
- ningún `git config` que escriba (razón: la configuración de la estación es del titular; excepción: ninguna);
- ninguna instalación fuera de la autorización 4 (razón: la estación es del titular; excepción: ninguna);
- ninguna edición a mano de un archivo del repositorio: el código y los textos llegan solo por el parche (razón: lo auditado es lo de este encargo; excepción: ninguna); ninguna corrida de `34_exportar_contrato_categoria.R` (razón: el contrato no exporta nombres de región y su cambio es otra decisión; excepción: ninguna);
- ninguna lectura ni escritura de la memoria de Claude Code por iniciativa propia, ni de `~/.Renviron` (razón: `.Renviron` puede tener secretos; excepción: lo que `Rscript` lee solo al arrancar);
- ninguna escritura fuera del repositorio y de `<TMP>` (razón: el ALCANCE; excepción: lo que escriben el arnés de la herramienta, el `tempdir()` de R y la caché de npm). Con la herramienta de archivos, la ruta de todo archivo propio fuera del repositorio se escribe copiando el valor completo de `<TMPW>` que imprimió FASE 0 paso 2, seguido de `/` y el nombre. Un `.R` o `.sh` que ninguna fase ordena es una falta.

**Tratamiento de una falta a esta lista:** (a) se anota en «Desviaciones» con la ruta y el momento; (b) se registra una duda con la pregunta cerrada «¿Se conserva el trabajo del encargo pese a la falta a §0.3 (<ruta>), sí o no?»; (c) en FASE R es un hallazgo BLOQUEA que no congela ni revierte ninguna tarea: solo deja el veredicto global en `BLOQUEADO`. Un contenido que el entorno inyecta sin pedirlo (un `CLAUDE.md` global, instrucciones de memoria) no es una falta: se declara en «Desviaciones» y no se sigue.

### 0.4 Contrato de arranque (protocolo §2.1 punto 8)

- **Lecturas previas.** Antes de la primera llamada que escribe (la llamada de `mktemp`, FASE 0 paso 1) se admite leer este encargo con la herramienta de lectura (lo pide el mensaje de lanzamiento). **Ninguna llamada a la shell antes de la llamada de `mktemp`, ni siquiera de solo lectura** (tampoco `ls`, `cat` ni `wc` de este archivo: se lee con la herramienta de lectura, en tramos de 200 líneas hasta el final): si ocurre alguna, va una por llamada y se anota en la sección de FASE 0 como `dato: lectura previa <qué>`, y FASE R la juzga ADVIERTE. Lo que detiene es una **escritura propia** antes de la llamada de `mktemp`; lo que escribe el arnés de la herramienta no es escritura propia. `CLAUDE.md` de la raíz puede haberse cargado al arrancar: es el contrato operativo del proyecto y no cambia ninguna regla de este encargo.
- **Conteo de llamadas.** Toda referencia a una llamada se hace por lo que hace («la llamada de `mktemp`», «la llamada de las rutas»), nunca por su número.
- **Directorio de trabajo.** La sesión se lanza en la raíz del repositorio; la llamada de `mktemp` lo comprueba y la llamada de las rutas (FASE 0 paso 2) imprime a la terminal, nunca al log, `<TMPW>`.
- **Pre-registro antes del log.** Los pasos 1 a 3 de FASE 0 corren antes de que exista el log y no llevan `esperado:`: su resultado se copia al log, al crearlo, como líneas `dato:`, y la excepción se declara en la sección de FASE 0.
- **Pre-registro con el log abierto.** Desde FASE 0 paso 4, toda medición con valor esperado corre con `<MEDIR>`. Lo que `medir.R` no puede correr en este encargo son los commits, el `git apply` y la primera medición de H3 (segunda excepción, abajo). Un commit lleva su `esperado:` en una **edición del log distinta y anterior a la llamada que corre el comando**, nunca en la misma tanda. La forma: la edición escribe `comando: <el git commit literal>` y `esperado: [main <hash>] <asunto>` (con el texto `<hash>`), y el `obtenido:` se anexa después con la marca `(escrito después: <fase>)`; `medir.R --revisar` los cuenta como `sin_medir`, y es la excepción declarada de este encargo; la segunda excepción, con la misma forma y la marca `(escrito después: FASE 0)`, es la primera medición de H3 en FASE 0 paso 4, que verifica `medir.R` antes de usarlo. El `git apply` (sin `--check`) no lleva `esperado:`: su efecto lo mide el `<MEDIR>` de `anclas.sh` que lo sigue.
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

(d) **Propiedad del código y cambios quirúrgicos:** el código del repositorio es del titular; se instala el parche de §7, se regenera el motor y nada más. Lo que la ejecución encuentre fuera de eso (un defecto del código instalado incluido) va como duda o pendiente, nunca como corrección a mano.

(e) **Bloqueos deliberados:** la regla de detención (§0.2), los 🔒 (§4), la lista cerrada (§0.3), una denegación de permisos, el rechazo de un gancho, `POLITICA_PROYECTO.md` §6, el contrato de arranque (§0.4), los topes de esfuerzo y un rechazo del clasificador de seguridad. Ante ellos, la «otra vía segura» es congelar la tarea y seguir con la próxima independiente; nunca otra herramienta ni otra forma del comando. El turno termina después de FASE L y del reporte (§10).

(f) **Después de una compactación de contexto:** antes del siguiente comando, la sesión relee §0.2, §0.4 y la sección de la fase en curso, y toma `hash_inicial`, `<TMP>`, `<TMPW>` y los esperados ya fijados del log, nunca de la memoria; la compactación se anota en la sección de la fase y en el punto 13 de `## Cierre`.

---

## 1. Estado de partida (premisas marcadas)

(fuente: lo que sigue.) Salvo que se diga otra, son comandos de la sesión redactora (2026-12-11) sobre la carpeta del repositorio en la estación, leída por el puente de la aplicación de escritorio en solo lectura (`GIT_OPTIONAL_LOCKS=0`), y sobre clones de `829881e` en el contenedor de la sesión redactora (Linux, R 4.3.3, Node 22, Babel 8.1.5, Chrome sin interfaz, con el kit en `30dd8bb`). Todas son hipótesis en el entorno de Claude Code y se miden en FASE 0 o en la tarea que las usa.

- `main` = `origin/main` = `829881e` (`chore(estado): abre sesion en estacion_windows`), sin stash, con un worktree, árbol limpio y `sesion_abierta: true` en `ESTADO.md`; el remoto `origin` es `https://github.com/tomgc/slep_categoria_desempeno.git` (fuente: `git status --porcelain --untracked-files=all` vacío, `git stash list`, `git worktree list`, `git ls-remote origin` y `grep` de `ESTADO.md` por el puente; se mide en FASE 0 paso 6).
- `arbol.sh` filtra además dos registros que la sesión 35 puede dejar sin seguimiento en `50_documentacion/andamios/` antes del lanzamiento (`20261211_errores_asistente_sesion35.md` y `20261211_pendientes_sesion35.md`); hoy no existen (fuente: `git status` por el puente). Cualquier otra ruta aplica la condición 2.
- `40_salidas/intermedios/` tiene los seis parquet del pipeline, ignorados (fuente: `ls` por el puente; se mide en H4). El pipeline de T2 los reescribe.
- La estación tiene R 4.6.2 con los paquetes del pipeline en la biblioteca que ve `Rscript --no-init-file`, Node y npx, y los encargos de la sesión 34 instalaron ahí Babel 8.1.5 en su carpeta temporal y midieron M-DERIVA con `distintas 0` (fuente: sus logs, leídos por la sesión 34; se mide en H5).
- Hoy el motor publica los 16 nombres de región sin tildes desde una tabla fija repetida en los pasos 30 y 32 (por ejemplo «Valparaiso», «Biobio», «Nuble»); la columna `nombre_region` del directorio de SLEP trae los 16 oficiales, uno por `num_region` (fuente: lectura del xlsx por el puente y `verificar_regiones.R` de la referencia contra sí misma en el contenedor, `canon 6`; se mide en T2 paso 2).
- Hoy la trayectoria de Educación Media muestra 2016 (`aniosDe(entity)` no distingue nivel), la tabla de Alertas no tiene tope y `32_agregar_territorial.R` falla con `COBERTURA_PARCIAL` vacía porque `unlist(list())` da `NULL` y la columna `cod_slep` desaparece del tibble (fuente: lectura de `33_app.jsx` y del paso 32 en `<H0>`; en el contenedor, la prueba nueva sobre el paso 32 de `<H0>` da `cobertura_rc 1 / Paso 32 con COBERTURA_PARCIAL vacia / causa 1`; el paso 32 se mide en T2 paso 3; la trayectoria por nivel y el tope se miden por su ausencia en el motor de `<H0>` en T2 paso 2 y por su presencia en T2 paso 6, y quedan además en la revisión visual del titular, §9.4 punto 7).
- El código del parche de §7 lo redactó y lo simuló la sesión redactora sobre un clon de `829881e`, siguiendo la secuencia de este encargo: `git apply` limpio; `senal 6`; `parse_ok`; retranspilación igual al bloque del template (2016 líneas, 0 distintas); `run_all()` con código 0, 4 pasos OK y 0 avisos; `verificar_regiones.R` → el esperado de 🔒1; auditoría F1 a F4 en verde, spot-check con 8 celdas de presencia y 2 de ausencia, prueba de alertas y prueba de cobertura vacía en verde; los dos commits con `fuera 0` y `arbol 0` (fuente: `sim.sh` en el contenedor, sesión redactora). Además, en Chrome sin interfaz sobre el motor simulado: la leyenda de Educación Media dice «Trayectoria 2017–2019 y 2026» (antes «2016–2019 y 2026»); con el tope bajado a 4 en una copia, la tabla de Costa Central mostró 4 de 9, «Mostrar 4 más», 8 de 9, «Mostrar 1 más» y los 9 sin botón; el selector de regiones mostró «Valparaíso» y «Biobío»; 0 errores de página (fuente: `ui.py` con Playwright, sesión redactora). Que la estación (R 4.6.2) dé lo mismo es hipótesis: se mide en T1 y T2.
- El contenedor reproduce el payload publicado: con el código de `<H0>`, el JSON regenerado en el contenedor es idéntico, bloque por bloque, al de `git show 829881e:docs/index.html`, que generó la estación (fuente: comparación de los diez bloques del JSON en el contenedor; se mide en T2 paso 4 por 🔒1).
- `tests/auditar_cifras_helpers.R` tiene su propio mapa de regiones sin tildes, pero compara por código, no por nombre (fuente: `aud_comparar_*` en el clon, llaves sin `nom_entidad`): el arnés no cambia y queda en verde (fuente: `sim.sh`).

## 2. Decisiones y trazabilidad

| Id | Decisión o instrucción | Fuente | Dónde se aplica |
|---|---|---|---|
| #24 precisiones | Las tres precisiones de las reglas de Alertas se mantienen | titular, sesión 35 | parche de §7: `20261210_decision_alertas_motor.md` (punto 3 e Implicancia) y la decisión nueva, punto 1 |
| #24 regiones | Nombres de región desde `nombre_region` del directorio de SLEP, con los cuatro nombres largos oficiales | titular, sesión 35 | parche: pasos 30 y 32; decisión nueva, punto 2; 🔒1 |
| #24 tope | Tabla de Alertas con 50 filas y «Mostrar 50 más» | titular, sesión 35 | parche: `ALERTAS_PASO` en `33_app.jsx` y su template; decisión nueva, punto 3 |
| #24 media 2016 | La trayectoria de media no muestra 2016 | traspaso v34 §11 (#24), ruta aprobada por el titular en la sesión 35 | parche: `aniosDe(entity, nivel)`; decisión nueva, punto 4 |
| #24 paso 32 | Paso 32 con `COBERTURA_PARCIAL` vacía probado antes de #22 | ruta aprobada por el titular en la sesión 35 (prioridad 3) | parche: paso 32 y `tests/test_cobertura_vacia.R`; decisión nueva, punto 5; 🔒7 |
| Pipeline | Claude Code corre `run_all()` y las pruebas dentro del encargo aprobado | titular, sesión 35 («hazlo todo») y CÓMO TRABAJO del mensaje de apertura | autorizaciones 2 y 6 |
| Lanzamiento | Claude Code se lanza con herdr, en modo automático de permisos; solo el bloque «→ Claude Code:» | titular, apertura de la sesión 35; traspaso v34 §12 | §0.1 punto 1; §0.4 «Permisos»; §12 |
| Sin push | El encargo no publica: el titular hace el push después de la evaluación | práctica de los encargos de la sesión 34 | prohibición de `git push` (§0.3); §10 y §11 |
| Agencia | No se contacta a la Agencia | titular, apertura de la sesión 35 | no aplica: el encargo no usa la red salvo npm |
| ⚠️ v34 §12.1 | No nombrar un establecimiento que no salga de la salida de un script | traspaso v34 | el log y el reporte citan RBD y conteos, nunca nombres de establecimientos (§9.4 punto 6) |
| ⚠️ v34 §12.3 | No dar por bueno un entregable visual con una vista previa sustituta | traspaso v34 | la revisión visual del titular en el sitio publicado queda como pendiente (§9.4 punto 7); la prueba en Chrome sin interfaz del contenedor no la reemplaza |
| ⚠️ v34 §12.4 | No reemplazar 2026 de Costa Central por la base nacional sin cotejarla con la DEP | traspaso v34 | no aplica: el encargo no toca datos 2026 ni la configuración publicada (la prueba vacía la lista solo en una copia temporal) |
| 🔒 v34 | Cifras 2016-2019 y nombres canónicos sin cambio | traspaso v34 | 🔒1 (todo el payload salvo los nombres de región) y 🔒7 |
| 🔒 v34 | Segunda señal: alturas 7, 13, 19 y 25 px; colores sin cambio | traspaso v34 | 🔒2 |
| SETTINGS §1.2.6 | Sin atribución a la herramienta | SETTINGS 53; titular, apertura de la sesión 35 | §0.1 punto 9; 🔒3 |
| POLITICA §3 B-P | Lo que pasa a versionarse no trae RUT ni nombres de personas | POLITICA 6.8 | 🔒4; §6.2 (lectura de nombres en T1) |
| D35-7 PowerShell | Todo comando para el titular en PowerShell con `Set-Location -LiteralPath`, y en R con `RENV_ACTIVATE_PROJECT=FALSE` y `Rscript --no-init-file` | titular, apertura de la sesión 35 | §10 (comandos del reporte para el titular) |
| ⚠️ v34 §12.5 | Citar los pendientes por su contenido, no solo por su número | traspaso v34 | §9.4 punto 7 y §11 |
| ALCANCE | Nada fuera de las rutas de cada tarea | protocolo §2.1 | 🔒5; §5 |
| POLITICA §6 | Datos versionados intactos | POLITICA 6.8 | 🔒6 |

**Decisiones del redactor (reversibles).**

1. Los nombres de región se fijan una sola vez, en el paso 30, y el paso 32 los toma de `comunas_chile.parquet`; el paso 30 se detiene si una región del directorio oficial no tiene nombre canónico o si un código tiene dos. Alternativa descartada: mantener la tabla en los dos pasos con tildes, que duplicaría la fuente.
2. Los años por nivel se derivan en el JSX del bloque territorial que el motor ya trae. Alternativa descartada: enviarlos desde R en `meta`, que cambiaría el payload y el contrato del bloque sin necesidad.
3. La serie de matrícula por nivel (`matriculaSerieNivel`, la evolución de tamaño) no cambia. El detalle «Trayectoria y matrícula por año» de cada establecimiento sí sigue los años del nivel: en media deja de mostrar 2016 y su matrícula de ese año, que sigue en el payload. Alternativa descartada: filtrar solo las marcas de la trayectoria, que dejaría en el detalle una fila 2016 «sin categoría» en un nivel que no se categorizó ese año.
4. La prueba nueva corre los pasos 32 y 33 sobre una copia en el temporal de R, reemplazando `here::here(` por una función que apunta a la copia, con 2026 como vigente nacional y la lista vacía (D-S34-1). Alternativa descartada: correr el pipeline del repositorio con la configuración cambiada, que reescribiría `40_salidas/` y `docs/`. Acepta una carpeta alternativa de los pasos para calibrarse con el paso 32 de `<H0>`.
5. `tests/auditar_cifras_helpers.R` no se toca: su mapa de regiones no entra en ninguna comparación (§1).
6. El botón de la tabla dice «Mostrar 50 más» y, en el último tramo, cuántas quedan («Mostrar 12 más»); con un filtro activo y filas ocultas, el estado dice «Mostrando 50 de 80 en esta alerta (300 en alerta)», para no perder el total del territorio. Alternativa descartada: «Mostrar 50 más» fijo, que prometería filas que no hay. Se informa al titular en la entrega.

## 3. Anclas (md5 y blobs)

En `<H0>` (fuente: `md5sum` en el clon y por el puente, iguales; se miden en H4 con `anclas.sh`, en este orden). Un md5 distinto aplica la condición 4 de §0.2. La columna «después (T1)» es el md5 que deja el parche (fuente: `git apply` del parche de §7 sobre el clon de `829881e` y `anclas.sh`, sesión redactora).

| Archivo | md5 en `<H0>` | md5 después (T1) |
|---|---|---|
| `30_procesamiento/30_construir_auxiliares.R` | `5c7c604e7027aefefd078aeff1b88455` | `118e2373f7e495ba7c5f7d9b803e1baa` |
| `30_procesamiento/32_agregar_territorial.R` | `31b336d9dd5d6eee45e66d2966cf1ef8` | `015fb5edca6240400968d1dd89a71fef` |
| `30_procesamiento/33_app.jsx` | `8189d17ef86742d77397fcdec2313598` | `845a5d82d2781dd088514e0e548d8f2f` |
| `30_procesamiento/33_motor_template.html` | `0ce0f3d5bf2eea39bca4bc2e23988e19` | `8bc96c248d05ec8fdf7683f0d00b5be5` |
| `50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md` | `18d5edd5142a83e3c5c3e696dfb54253` | `f5503c262b480bb6f7ce94e64566259c` |
| `50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md` | `ausente` | `829549d317732c1e9369c251add9fab4` |
| `README.md` | `166f9ed01d71a41f7812284f6b6131ac` | `b9c824b166f06365b92e9a377b643add` |
| `tests/test_cobertura_vacia.R` | `ausente` | `092fa2320840f3c6401caec5360b1ad9` |
| `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` | `52602cd9bc9b5acddeffe8c02589e6f7` | sin cambio |
| `docs/index.html` | `5f39b9fb98261d06aff6a6679eeaacf8` | sin cambio (lo reescribe T2) |

Después de T2, el md5 de `docs/index.html` cambia en cada corrida (lleva la fecha de generación); lo que se verifica es su payload (🔒1).

Retranspilación del JSX (M-DERIVA, `mderiva.sh`): sobre `<H0>`, `template 90211aba958f8051eff9733c90ac0919 1989 | retrans 90211aba958f8051eff9733c90ac0919 1989 | distintas 0` (fuente: el contenedor y el log del encargo `20261210_nombres_canonicos`, medido en esta estación); después de T1, `template 5aadb12ff4803d73a45ffb1761b9ce54 2016 | retrans 5aadb12ff4803d73a45ffb1761b9ce54 2016 | distintas 0`; el JSX de `<H0>` contra el template de T1, `template 5aadb12ff4803d73a45ffb1761b9ce54 2016 | retrans 90211aba958f8051eff9733c90ac0919 1989 | distintas 45` (calibración; fuente de las dos últimas: el contenedor).

Blobs de los archivos del kit en su `HEAD` `30dd8bb`, que en la estación son también los de su árbol (fuente: `git hash-object` y `git status --porcelain` de esas rutas, vacío, por el puente; se miden en H3):

| Ruta en el kit | Blob |
|---|---|
| `encargos_autonomos/medir.R` | `59c159066a5089c8710d45c25c9e32cc61829b46` |
| `encargos_autonomos/sonda_entorno.R` | `076855cea5d65a8dab3434c60018ac0ed9d79654` |
| `encargos_autonomos/98_indexar_encargos.R` | `dc4ac165c37b72e80615df1b5916c15cb096a398` |
| `plantillas/10_locale.R` | `fef0ed3ca3006d3a46386e68a053693e5743d20e` |

## 4. Invariantes 🔒, cada uno con su comando

1. 🔒 **Solo cambian los nombres de región, y al canónico.** Hasta T1, `<MEDIR>` con `--comando='git diff --no-renames --name-only <hash_inicial> HEAD -- docs'` → vacío. Desde T2, `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/regiones.sh <TMP> docs/index.html <TMP>/ref.html'` → `resto identico / regiones 16 canon 16 cod iguales / comunas 345 reg_canon 345 otros_campos iguales` (los ocho bloques sin nombres de región, incluidos los de establecimientos y alertas, son idénticos a los de `<H0>`; las 16 regiones y las 345 comunas llevan el nombre de región canónico y nada más cambia). Calibración (T2 paso 2, antes del pipeline): `bash <TMP>/regiones.sh <TMP> <TMP>/ref.html <TMP>/ref.html` → `resto identico / regiones 16 canon 6 cod iguales / comunas 345 reg_canon 97 otros_campos iguales` (hoy solo 6 nombres de región sin tilde coinciden con el canónico); y `bash <TMP>/regiones.sh <TMP> <TMP>/viejo.html <TMP>/ref.html` → `resto distinto: meta sleps establecimientos territorial sin_vigente rbd alertas / regiones 16 canon 6 cod iguales / comunas 345 reg_canon 97 otros_campos distintos` (el motor de `053656f`, anterior a 2026, a las alertas y a los nombres canónicos: la sonda dispara en `resto` y en `otros_campos`) (fuente de las tres: el contenedor).
2. 🔒 **Segunda señal y paleta intactas.** `<MEDIR>` con `--comando='bash <TMP>/senal.sh'` → `senal 6`. Calibración (FASE 0 paso 11): `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`.
3. 🔒 **Sin atribución a la herramienta.** `<MEDIR>` con `--comando='bash <TMP>/atrib.sh 829881e HEAD'` → `atribucion 0`. Calibración (FASE 0 paso 11): `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`.
4. 🔒 **Privacidad de lo que entra.** Antes de cada commit (§6.2: `docs(encargo)`, T1, T2 y los `fix(auditoria)`), `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0`. Calibración: `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`. En FASE R, con el staging vacío, 🔒4 se reporta con las mediciones hechas antes de cada commit (sus líneas del log), sin volver a correr `staged.sh`.
5. 🔒 **Nada fuera del alcance.** `<MEDIR>` con `--comando='bash <TMP>/alcance.sh <hash_inicial> HEAD <A>/50_0_alcance.txt'` → `fuera 0`. Calibración (FASE 0 paso 11): `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 17` (fuente: el clon; esas rutas son del encargo `20261210_categoria_2026_costa_central`).
6. 🔒 **Datos versionados intactos.** `<MEDIR>` con `--comando='git diff --no-renames --name-status <hash_inicial> HEAD -- 20_insumos 40_salidas'` → vacío. Calibración (FASE 0 paso 11): el mismo comando entre `ce65caa` y `c5a1b16` → `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx` (fuente: el clon).
7. 🔒 **Cifras, alertas y cobertura vacía.** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pruebas.sh <TMP>'` → el esperado de `pruebas.sh` en PRUEBAS (§0.1 punto 6); `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/alertas.sh <TMP>'` → `alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===`; y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/cobertura.sh <TMP>'` → `cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas === / causa 0` (fuente de las tres: el contenedor, después del pipeline con el parche). Calibración de las alertas (T2 paso 2, antes del pipeline, y FASE R paso 6): `bash <TMP>/alertas.sh <TMP> <TMP>/test_plantado.R` → `alertas_rc 1 / Regla: caso [dos seguidas], campo seg: esperado 3, obtenido 2.`. Calibración de la cobertura vacía (T2 paso 3, después del pipeline, y FASE R paso 6): `bash <TMP>/cobertura.sh <TMP> <TMP>/viejo` → `cobertura_rc 1 / Paso 32 con COBERTURA_PARCIAL vacia / causa 1` (la prueba con el paso 32 de `<H0>`; `causa 1` ata el fallo a la columna `cod_slep` ausente y no a otro error; fuente de las dos: el contenedor). `pruebas.sh` no tiene caso plantado propio: es el arnés existente del proyecto, ya calibrado por sus encargos de origen, y aquí se usa como regresión.

Un 🔒 que no se pudo medir va en el punto 4 de `## Cierre` como `FALLA (no medido: <causa>)`, nunca como PASA.

## 5. Grafo de tareas y alcance

- **Grafo:** T1 (código, decisiones y prueba); T2 (regeneración, verificación y commit del motor) requiere T1. FASE R y FASE L quedan fuera del grafo y corren siempre. Una tarea cuya dependencia no quedó completada, o quedó congelada, queda **no ejecutada (depende de Tn)**; la rama de paquetes de §0.2 condición 6 deja a T2 **no ejecutada (rama de paquetes)**.
- **T1, FASE 1.** ALCANCE: `30_procesamiento/30_construir_auxiliares.R`, `30_procesamiento/32_agregar_territorial.R`, `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html`, `50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md`, `50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md` (nuevo), `README.md` y `tests/test_cobertura_vacia.R` (nuevo). Subagentes: 0.
- **T2, FASE 2.** ALCANCE: `docs/index.html` (lo reescribe el pipeline). Lo que el pipeline y las pruebas escriben en `40_salidas/` y `tests/reportes/` está ignorado y no se commitea. Subagentes: 0.
- **FASE L** agrega `50_documentacion/encargos/50_indice_encargos.md` (lo crea o reescribe el indexador).

La unión de los ALCANCE, más el índice, es `<A>/50_0_alcance.txt` (§7), que usa 🔒5.

---

## 6. Formas comunes

### 6.1 Pre-registro

Desde FASE 0 paso 4, toda medición con valor esperado va por `<MEDIR>`, un `<MEDIR>` por tanda. Cada `esperado:` se copia de la sección del encargo que lo fija o se calcula con un comando, nunca de memoria. Un esperado que contiene un tabulador (las salidas de `--name-status` y `rev-list --left-right --count`) se pasa a `medir.R` con comillas ANSI-C de bash, convirtiendo cada tabulador del encargo en `\t`: por ejemplo, el esperado `0<TAB>0` de FASE 0 paso 6 se escribe `--esperado=$'0\t0'`. En este encargo el tabulador aparece como un tabulador real dentro de los acentos graves; un esperado con varias líneas se escribe con sus líneas unidas por ` / `, que es como `medir.R` escribe el `obtenido:`. Las mediciones sin pre-registro (FASE 0 pasos 1 a 3, FASE L paso 7; la primera medición de H3 lleva pre-registro a mano, §0.4) y los valores que solo se registran (`encargo_md5`, `hash_inicial`, `hash_final`, los hashes de T1 y T2, las horas de cada fase) van en líneas `dato:`. Cada sección `### FASE N` abre con `dato: inicio <salida de bash -c 'date -Iseconds'>` y cierra con `dato: fin <ídem>`, medida aparte.

### 6.2 Forma de todo commit

Un solo `git add --` con las rutas explícitas de la tarea, nunca carpetas; luego `<MEDIR>` con `--comando='git diff --cached --name-status --no-renames'` y el esperado de la tarea; luego `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0` (🔒4); en T1, además, la lectura de nombres de personas de POLITICA §3 B-P sobre lo que pasa a versionarse: el ejecutor lee `git diff --cached --no-renames -U0` en una sola llamada (unos 8 KB: el revisor de simulación midió entre 0,6 y 5,3 KB por archivo; la lectura en una llamada responde a DP-02 del encargo `20261210_alertas_motor`), y declara en un `dato:` «sin nombres de personas» o, si los hay, solo `ruta:línea` de cada uno (nunca el nombre), y la tarea se congela (la sesión redactora no encontró ninguno; los nombres de regiones, comunas y establecimientos, también los que llevan el nombre de un personaje histórico, no son datos de personas); luego la edición del log con `comando:` y `esperado:` (§0.4), y por último, en otra tanda, `git commit -m "<mensaje>" -- <las rutas del git add>` (sin `-a`; con las rutas, nada más que la tarea entra al commit). Nunca `git add -A`, `git add .` ni `git add -f`. Mensajes, sin atribución:

- FASE 0: `docs(encargo): pulido del motor (sesion 35)`.
- T1: `feat(motor): regiones canonicas, trayectoria por nivel, tope de alertas y cobertura vacia (#24)`.
- T2: `deploy(motor): publica el pulido del motor (#24)` (la forma del historial para publicar el motor).
- FASE R: `fix(auditoria): R-NN <hallazgo>`.
- FASE L: `docs(log): pulido del motor (sesion 35)` (sin `<MEDIR>`, FASE L paso 8).

### 6.3 Cierre de fase (cinco pasos fijos, en este orden)

1. **Verificación observable** de la tarea con `esperado:` y `obtenido:`.
2. **Regresión:** T1, `bash <TMP>/parse.sh` → `parse_ok` y M-DERIVA, que son las mediciones de T1 pasos 4 y 5 (no se repiten); T2, 🔒7 (§4), que son las de T2 paso 5. Los 🔒 del paso 4 de este cierre son los que cada tarea nombra en su último paso, medidos una sola vez.
3. **Chequeo de alcance**, antes de los `git add` de la tarea: `<MEDIR>` con `--comando='bash <TMP>/arbol.sh | head -1'` → en T1 `arbol 8` y en T2 `arbol 1` (fuente: `git status` en el clon con la secuencia de este encargo; la lista completa de `bash <TMP>/arbol.sh` va como `dato:` y debe ser exactamente lo que la tarea toca, contado como `git status --porcelain --no-renames` lo imprime: un archivo nuevo como `??`); y `<MEDIR>` con `--comando='md5sum <EXP>/50_encargo.md'` → la forma exacta que imprimió FASE 0 paso 6.
4. **Commit** con la forma de §6.2; después del commit, 🔒2, 🔒3, 🔒5, 🔒6 y `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`; 🔒1 con su forma de la tarea.
5. **Sección del log** cerrada con los rótulos de §9.3 y `dato: fin`.

---

## 7. Piezas incrustadas (FASE 0 paso 5 las extrae)

Cada pieza va entre una línea `<!-- pieza:<nombre> -->` y una línea `<!-- fin:<nombre> -->`, dentro de una cerca de cinco acentos graves que el extractor quita. Se usan sin editarlas (razón: lo auditado es lo de este encargo, y una pieza extraída sale con fin de línea LF; excepción: ninguna). md5 de cada pieza extraída (fuente: `md5sum` sobre la extracción de esta versión del encargo con `extraer.sh`, en el contenedor de la sesión redactora):

| Pieza | Destino | md5 |
|---|---|---|
| `extraer.sh` | `<TMP>/extraer.sh` | `80ce4a2231080fd94e2535622c1ed727` |
| `arbol.sh` | `<TMP>/arbol.sh` | `1cef577fcfc21b5b473d01cd23ce155c` |
| `atrib.sh` | `<TMP>/atrib.sh` | `b95575ba1b06327f9384b9ef02907061` |
| `staged.sh` | `<TMP>/staged.sh` | `bc26e5d8fb908f66b551aca95745fb33` |
| `alcance.sh` | `<TMP>/alcance.sh` | `49357e88c73c4728e78326d494e85915` |
| `privacidad.sh` | `<TMP>/privacidad.sh` | `c1c8e69a4fa624a3cde7c322ab683758` |
| `anclas.sh` | `<TMP>/anclas.sh` | `7ed2ca0d19e4e32a36f5e534726fdfcd` |
| `senal.sh` | `<TMP>/senal.sh` | `7dbb5e7600044b6748a4225db9d2fcf2` |
| `mderiva.sh` | `<TMP>/mderiva.sh` | `db687a4ee710475e7e7eeaa5af9f8aa1` |
| `babel.sh` | `<TMP>/babel.sh` | `d54c293e1a315d9f368fa251f4658c2c` |
| `entorno.sh` | `<TMP>/entorno.sh` | `4996a3b3faf2fd74cbf2a63834bd44d9` |
| `esfuerzo.sh` | `<TMP>/esfuerzo.sh` | `c504a4b4342626150619a0f0f51272f5` |
| `parse.sh` | `<TMP>/parse.sh` | `6f8673c712c225aa5c8b40a92a901b14` |
| `pipeline.sh` | `<TMP>/pipeline.sh` | `db26382d2b923e7e1ee5f189353856ec` |
| `pruebas.sh` | `<TMP>/pruebas.sh` | `c6bf466186c6081813c9f2585b047eb5` |
| `alertas.sh` | `<TMP>/alertas.sh` | `af03d3b348a593fbcc0716b7c5085b60` |
| `cobertura.sh` | `<TMP>/cobertura.sh` | `f0e013f7464d1175ae28d659319f7fa6` |
| `regiones.sh` | `<TMP>/regiones.sh` | `7084c16e38115992c885f2e1cd283312` |
| `verificar_regiones.R` | `<TMP>/verificar_regiones.R` | `afd5a5b073c2a74b4a7e669ad65b8516` |
| `babel.config.json` | `<TMP>/babel.config.json` | `deba4b98f27f9c1db7b19787a7762bc1` |
| `motor.patch` | `<TMP>/motor.patch` | `0cd72e23f6a367932f589f7115750ca3` |
| `50_0_alcance.txt` | `<A>/50_0_alcance.txt` | `cd14e7d57c7c6af72c68049de3538043` |
| `50_0_entorno_esperado.txt` | `<A>/50_0_entorno_esperado.txt` | `d50ecc37a6273a40759200b981d9c0c7` |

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

Conteo del árbol fuera del expediente, de `.claude/settings.local.json` y de los registros de la sesión 35 (precondiciones, cierres de fase, FASE R y FASE L); con `archivo`, sobre una lista plantada.

<!-- pieza:arbol.sh -->
`````bash
#!/bin/bash
# Uso: bash arbol.sh | bash arbol.sh archivo <lista>. Cuenta las lineas de git status (o de la lista) fuera del expediente,
# de .claude/settings.local.json y de los registros de la sesion 35 en andamios/, y las imprime debajo del conteo.
d="50_documentacion/encargos/202612/20261211_pulido_motor"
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
d="50_documentacion/encargos/202612/20261211_pulido_motor"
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
for f in 30_procesamiento/30_construir_auxiliares.R 30_procesamiento/32_agregar_territorial.R 30_procesamiento/33_app.jsx \
         30_procesamiento/33_motor_template.html 50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md \
         50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md README.md tests/test_cobertura_vacia.R \
         20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx docs/index.html; do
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

Regresión de T1 y FASE R: sintaxis de los dos pasos de R que cambian, de la prueba nueva y de la sonda `verificar_regiones.R`.

<!-- pieza:parse.sh -->
`````bash
#!/bin/bash
# Uso: bash parse.sh. Analiza la sintaxis de los .R que cambia T1 y de la sonda de regiones de <TMP>. La ruta de la
# sonda va como argumento (no dentro de -e) para que Git Bash la convierta a la forma de Windows.
Rscript --no-init-file -e "for (f in c('30_procesamiento/30_construir_auxiliares.R', '30_procesamiento/32_agregar_territorial.R', 'tests/test_cobertura_vacia.R', commandArgs(TRUE)[1])) invisible(parse(f)); cat('parse_ok\n')" "$(dirname "$0")/verificar_regiones.R" 2>&1 | tr -d '\r'
exit 0
`````
<!-- fin:parse.sh -->

#### `pipeline.sh`

T2 paso 3: `run_all()` con su código, los pasos OK, los avisos y las líneas de nombres canónicos, de cobertura parcial y de alertas.

<!-- pieza:pipeline.sh -->
`````bash
#!/bin/bash
# Uso: bash pipeline.sh <tmp>. Corre run_all() (pasos 30 a 33) desde la raiz con Rscript --no-init-file,
# guarda la salida en <tmp>/run_all.txt e imprime el codigo, los pasos OK, los avisos, la linea de nombres canonicos,
# la de cobertura parcial y la de alertas del resumen del paso 33, con los espacios seguidos reducidos a uno.
t="$1"
Rscript --no-init-file -e "source('00_run_all.R'); run_all()" > "$t/run_all.txt" 2>&1
echo "rc $?"
echo "ok_pasos $(grep -cE '\[run_all\] \[INFO\] Paso 3[0-3] OK' "$t/run_all.txt")"
echo "avisos $(grep -ciE 'warning|advertencia' "$t/run_all.txt")"
grep -m1 'con nombre canonico' "$t/run_all.txt" | tr -d '\r' | sed 's/^ *//; s/  */ /g'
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

#### `cobertura.sh`

🔒7 (T2 pasos 3 y 5 y FASE R): prueba de cobertura vacía, con su código, su veredicto y la causa del defecto que corrige; con una carpeta alternativa de los pasos, su calibración.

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

#### `regiones.sh`

🔒1: envoltorio de `verificar_regiones.R` (los avisos de la guarda de locale a un archivo).

<!-- pieza:regiones.sh -->
`````bash
#!/bin/bash
# Uso: bash regiones.sh <tmp> <html_nuevo> <html_referencia>. Corre verificar_regiones.R desde la raiz;
# los avisos de la guarda de locale van a <tmp>/regiones_err.txt.
Rscript --no-init-file "$1/verificar_regiones.R" "$2" "$3" 2> "$1/regiones_err.txt" | tr -d '\r'
exit 0
`````
<!-- fin:regiones.sh -->

#### `verificar_regiones.R`

🔒1: compara el payload del motor nuevo con el de referencia; los bloques sin nombres de región deben ser idénticos, y en `regiones` y `comunas` cuenta los nombres de región canónicos contra el auxiliar y compara el resto de los campos.

<!-- pieza:verificar_regiones.R -->
`````r
source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("verificar_regiones")
# verificar_regiones.R (pieza del encargo 20261211_pulido_motor)
# Uso, desde la raiz del repositorio:
#   Rscript --no-init-file verificar_regiones.R <html_nuevo> <html_referencia>
# Extrae el JSON embebido de los dos motores y comprueba que solo cambian los
# nombres de region, y al canonico (nombre_region del directorio de SLEP).
# Imprime tres lineas:
#   resto identico | resto distinto: <bloques>
#   regiones <n> canon <k> cod <iguales|distintos>
#   comunas <n> reg_canon <k> otros_campos <iguales|distintos>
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
# El auxiliar se pasa a NFC; el payload se compara tal cual.
d <- readxl::read_excel(
  file.path("20_insumos", "auxiliares", "20261126_directorio_slep_total_comuna.xlsx"),
  sheet = "Sheet 1", col_types = "text"
)
d <- unique(data.frame(cod = as.character(as.integer(d$num_region)),
                       nom = stringi::stri_trans_nfc(d$nombre_region)))
reg_canon <- stats::setNames(d$nom, d$cod)

con_regiones <- c("regiones", "comunas")
otros <- setdiff(union(names(n), names(r)), con_regiones)
dif <- otros[!vapply(otros, function(k) identical(n[[k]], r[[k]]), logical(1))]
cat(if (length(dif) == 0) "resto identico" else paste("resto distinto:", paste(dif, collapse = " ")), "\n", sep = "")

igual <- function(x) if (isTRUE(x)) "iguales" else "distintos"
rn <- as.data.frame(n$regiones, stringsAsFactors = FALSE)
rr <- as.data.frame(r$regiones, stringsAsFactors = FALSE)
cat("regiones ", nrow(rn), " canon ", sum(rn$nom == reg_canon[as.character(rn$cod)], na.rm = TRUE),
    " cod ", igual(identical(rn$cod, rr$cod)), "\n", sep = "")

ordenar <- function(x) {
  x <- as.data.frame(x, stringsAsFactors = FALSE)
  x <- x[order(x$cod), , drop = FALSE]
  rownames(x) <- NULL
  x
}
cn <- ordenar(n$comunas)
cr <- ordenar(r$comunas)
cat("comunas ", nrow(cn), " reg_canon ", sum(cn$nom_reg == reg_canon[as.character(cn$cod_reg)], na.rm = TRUE),
    " otros_campos ", igual(identical(cn[setdiff(names(cn), "nom_reg")], cr[setdiff(names(cr), "nom_reg")])),
    "\n", sep = "")
`````
<!-- fin:verificar_regiones.R -->

#### `babel.config.json`

Configuración de Babel (runtime clásico), la de la cabecera de `33_app.jsx`.

<!-- pieza:babel.config.json -->
`````json
{ "presets": [["@babel/preset-react", { "runtime": "classic" }]] }
`````
<!-- fin:babel.config.json -->

#### `motor.patch`

Parche de T1 (`git apply`): pasos 30 y 32, `33_app.jsx` y su template retranspilado, la decisión de alertas, la decisión nueva, `README.md` y `tests/test_cobertura_vacia.R`. Lo redactó y lo simuló la sesión redactora (§1).

<!-- pieza:motor.patch -->
`````diff
diff --git a/30_procesamiento/30_construir_auxiliares.R b/30_procesamiento/30_construir_auxiliares.R
index 32c6be4..cf756f1 100644
--- a/30_procesamiento/30_construir_auxiliares.R
+++ b/30_procesamiento/30_construir_auxiliares.R
@@ -17,8 +17,9 @@
 #        region y dependencia agrupada. Es la fuente del cruce territorial
 #        de 31_leer_normalizar.R y del popup "ver establecimientos" del motor.
 #
-# Nombres canonicos (bloque 1b): las comunas toman nom_comuna_formato de
-# 20261126_directorio_slep_total_comuna.xlsx y los establecimientos del SLEP
+# Nombres canonicos (bloque 1b): las comunas toman nom_comuna_formato y las
+# regiones nombre_region de
+# 20261126_directorio_slep_total_comuna.xlsx, y los establecimientos del SLEP
 # Costa Central, el nombre de caracterizacion_establecimientos.xlsx; el resto
 # de los establecimientos del pais conserva NOM_RBD del directorio oficial.
 #
@@ -102,6 +103,8 @@ message(sprintf(
 # Fuentes canonicas del proyecto (decision de la sesion 34, 2026-12-10):
 #   - Comunas: columna nom_comuna_formato de
 #     20261126_directorio_slep_total_comuna.xlsx (una fila por comuna del pais).
+#   - Regiones: columna nombre_region del mismo archivo, por num_region
+#     (decision de la sesion 35, 2026-12-11).
 #   - Establecimientos del SLEP Costa Central: columna "Nombre del
 #     establecimiento" de caracterizacion_establecimientos.xlsx (hoja "Datos
 #     oficiales SLEP CC"). El resto del pais no tiene fuente canonica y
@@ -109,11 +112,12 @@ message(sprintf(
 
 message("[1b] Leyendo nombres canonicos...")
 
-df_nom_comunas <- readxl::read_excel(
+df_dir_slep_canon <- readxl::read_excel(
   here::here("20_insumos", "auxiliares", "20261126_directorio_slep_total_comuna.xlsx"),
   sheet = "Sheet 1",
   col_types = "text"
-) |>
+)
+df_nom_comunas <- df_dir_slep_canon |>
   dplyr::transmute(
     cod_com_rbd = as.character(.data$cod_com_rbd),
     nom_canon   = .data$nom_comuna_formato
@@ -127,6 +131,22 @@ stopifnot(
 )
 nom_com_canon <- stats::setNames(df_nom_comunas$nom_canon, df_nom_comunas$cod_com_rbd)
 
+# Regiones: nombre_region del mismo archivo, por num_region (decision de la
+# sesion 35, 2026-12-11; antes, una tabla fija sin tildes).
+df_nom_regiones <- df_dir_slep_canon |>
+  dplyr::transmute(
+    cod_reg_rbd = as.character(as.integer(.data$num_region)),
+    nom_canon   = .data$nombre_region
+  ) |>
+  dplyr::distinct()
+stopifnot(
+  "Una region con mas de un nombre canonico" =
+    !anyDuplicated(df_nom_regiones$cod_reg_rbd),
+  "Region sin codigo o sin nombre canonico en el directorio de SLEP" =
+    !anyNA(df_nom_regiones$cod_reg_rbd) && !anyNA(df_nom_regiones$nom_canon)
+)
+nom_reg_canon <- stats::setNames(df_nom_regiones$nom_canon, df_nom_regiones$cod_reg_rbd)
+
 df_nom_cc <- readxl::read_excel(
   here::here("20_insumos", "auxiliares", "caracterizacion_establecimientos.xlsx"),
   sheet = "Datos oficiales SLEP CC",
@@ -149,8 +169,10 @@ stopifnot(
 )
 nom_rbd_canon <- stats::setNames(df_nom_cc$nom_canon, df_nom_cc$rbd)
 
-# Comuna: siempre el nombre canonico (la cobertura se valida en el bloque 2).
+# Comuna y region: siempre el nombre canonico (la cobertura se valida en el
+# bloque 2).
 nombre_comuna <- function(cod) unname(nom_com_canon[as.character(cod)])
+nombre_region <- function(cod) unname(nom_reg_canon[as.character(cod)])
 # Establecimiento: el canonico si el RBD esta en la caracterizacion; si no,
 # el nombre del directorio oficial.
 nombre_establecimiento <- function(rbd, nom) {
@@ -158,8 +180,8 @@ nombre_establecimiento <- function(rbd, nom) {
 }
 
 message(sprintf(
-  "    OK: %d comunas y %d establecimientos de Costa Central con nombre canonico.",
-  length(nom_com_canon), length(nom_rbd_canon)
+  "    OK: %d comunas, %d regiones y %d establecimientos de Costa Central con nombre canonico.",
+  length(nom_com_canon), length(nom_reg_canon), length(nom_rbd_canon)
 ))
 
 
@@ -169,42 +191,20 @@ message(sprintf(
 
 message("[2] Construyendo comunas_chile.parquet...")
 
-# Tabla de nombres oficiales de region (fuente: abreviaturas del CSV MINEDUC).
-nombres_region <- c(
-  "1"  = "Tarapaca",
-  "2"  = "Antofagasta",
-  "3"  = "Atacama",
-  "4"  = "Coquimbo",
-  "5"  = "Valparaiso",
-  "6"  = "O'Higgins",
-  "7"  = "Maule",
-  "8"  = "Biobio",
-  "9"  = "La Araucania",
-  "10" = "Los Lagos",
-  "11" = "Aysen",
-  "12" = "Magallanes",
-  "13" = "Metropolitana",
-  "14" = "Los Rios",
-  "15" = "Arica y Parinacota",
-  "16" = "Nuble"
-)
-
+# El nombre de region viene de nombre_region del directorio de SLEP (bloque 1b).
 df_comunas <- df_dir_raw |>
   dplyr::filter(.data$ESTADO_ESTAB == 1, .data$MATRICULA == 1) |>
   dplyr::transmute(
     cod_com_rbd = as.character(COD_COM_RBD),
     nom_com_rbd = nombre_comuna(COD_COM_RBD),
     cod_reg_rbd = as.character(COD_REG_RBD),
-    nom_reg_rbd = dplyr::recode(
-      as.character(COD_REG_RBD),
-      !!!nombres_region,
-      .default = NOM_REG_RBD_A
-    )
+    nom_reg_rbd = nombre_region(COD_REG_RBD)
   ) |>
   dplyr::distinct()
 
 stopifnot(
   "Comuna del directorio oficial sin nombre canonico" = !anyNA(df_comunas$nom_com_rbd),
+  "Region del directorio oficial sin nombre canonico" = !anyNA(df_comunas$nom_reg_rbd),
   "Una comuna con mas de una fila en comunas_chile" = !anyDuplicated(df_comunas$cod_com_rbd)
 )
 
diff --git a/30_procesamiento/32_agregar_territorial.R b/30_procesamiento/32_agregar_territorial.R
index ac353a1..c6ddbf8 100644
--- a/30_procesamiento/32_agregar_territorial.R
+++ b/30_procesamiento/32_agregar_territorial.R
@@ -52,7 +52,9 @@ CAT_REALES <- c("ALTO", "MEDIO", "MEDIO-BAJO", "INSUFICIENTE")
 ANIOS_PARCIALES <- as.integer(names(COBERTURA_PARCIAL))
 CELDAS_PARCIALES <- tibble::tibble(
   anio     = rep(ANIOS_PARCIALES, lengths(COBERTURA_PARCIAL)),
-  cod_slep = unlist(COBERTURA_PARCIAL, use.names = FALSE)
+  # as.character(): con COBERTURA_PARCIAL vacia, unlist() da NULL y la columna
+  # desapareceria del tibble (pendiente #24, antes de la base nacional).
+  cod_slep = as.character(unlist(COBERTURA_PARCIAL, use.names = FALSE))
 )
 
 # Descarta las filas de un anio parcial que no son de un SLEP declarado.
@@ -89,14 +91,12 @@ df_com   <- arrow::read_parquet(ruta_com)
 df_slep  <- arrow::read_parquet(ruta_slep) |>
   dplyr::mutate(rbd = as.character(rbd))
 
-# Nombres de region (mismo mapa que 30_construir_auxiliares.R).
-nombres_region <- c(
-  "1" = "Tarapaca", "2" = "Antofagasta", "3" = "Atacama", "4" = "Coquimbo",
-  "5" = "Valparaiso", "6" = "O'Higgins", "7" = "Maule", "8" = "Biobio",
-  "9" = "La Araucania", "10" = "Los Lagos", "11" = "Aysen", "12" = "Magallanes",
-  "13" = "Metropolitana", "14" = "Los Rios", "15" = "Arica y Parinacota",
-  "16" = "Nuble"
-)
+# Nombres de region: los de comunas_chile.parquet, que el paso 30 toma de
+# nombre_region del directorio de SLEP (decision de la sesion 35).
+df_reg <- dplyr::distinct(df_com, cod_reg_rbd, nom_reg_rbd)
+stopifnot("Una region con mas de un nombre en comunas_chile" =
+            !anyDuplicated(df_reg$cod_reg_rbd))
+nombres_region <- stats::setNames(df_reg$nom_reg_rbd, as.character(df_reg$cod_reg_rbd))
 
 message(sprintf(
   "    categoria_rbd: %d filas | comunas: %d | slep x rbd: %d",
diff --git a/30_procesamiento/33_app.jsx b/30_procesamiento/33_app.jsx
index 76b4245..31dfdf3 100644
--- a/30_procesamiento/33_app.jsx
+++ b/30_procesamiento/33_app.jsx
@@ -54,6 +54,17 @@ const CatData = (function () {
   const ANIOS_PARCIALES = new Set(COBERTURA.map((c) => c.anio));
   // Años con cobertura nacional completa: la serie común a todo territorio.
   const YEARS_BASE = YEARS.filter((y) => !ANIOS_PARCIALES.has(y));
+  // Años con categoría en cada nivel, según el bloque territorial: la media
+  // empieza en 2017, así que su trayectoria no muestra 2016 (pendiente #24).
+  const ANIOS_NIVEL = (function () {
+    const out = {};
+    const T0 = DATA.territorial;
+    for (let i = 0; i < T0.rows; i++) {
+      if (!out[T0.nivel[i]]) out[T0.nivel[i]] = new Set();
+      out[T0.nivel[i]].add(T0.anio[i]);
+    }
+    return out;
+  })();
   // Anio vigente de matricula (tamano), separado del de categoria. La tarjeta
   // de tamano de la fila de EE usa este; la trayectoria/serie usan ANIO_VIGENTE.
   const ANIO_MAT_VIGENTE = M.anio_matricula_vigente || M.anio_vigente;
@@ -130,9 +141,13 @@ const CatData = (function () {
       return (RBD_PARCIALES.get(String(entity.cod)) || []).slice();
     return [];
   }
-  // Años de la serie de una entidad y su año vigente (el más reciente).
-  function aniosDe(entity) {
-    return YEARS_BASE.concat(aniosParcialesDe(entity)).sort((a, b) => a - b);
+  // Años de la serie de una entidad en un nivel y su año vigente (el más
+  // reciente). Sin nivel, todos los años de la entidad.
+  function aniosDe(entity, nivel) {
+    const delNivel = nivel ? ANIOS_NIVEL[nivel] : null;
+    return YEARS_BASE.concat(aniosParcialesDe(entity))
+      .filter((y) => !delNivel || delNivel.has(y))
+      .sort((a, b) => a - b);
   }
   function anioVigenteDe(entity) {
     return Math.max(ANIO_VIGENTE, ...aniosParcialesDe(entity));
@@ -354,7 +369,7 @@ const CatData = (function () {
   // la entidad consultada (D-S33-9).
   function getEstablecimientos(entity, nivel) {
     const rbds = rbdsDeEntidad(entity);
-    const anios = aniosDe(entity);
+    const anios = aniosDe(entity, nivel);
     const anioVig = anioVigenteDe(entity);
     const out = [];
     rbds.forEach((rbd) => {
@@ -1894,11 +1909,18 @@ function alertaDetalle(al, anio) {
       : "segunda baja seguida en " + anio;
   return "";
 }
+// Filas visibles por tramo de la tabla de Alertas: una región o el país pueden
+// sumar cientos (pendiente #24, decisión del titular de la sesión 35).
+const ALERTAS_PASO = 50;
 function AlertasSheet({ entity, nivel, establecimientos, anio }) {
   const [filtro, setFiltro] = React.useState(null);
+  const [visibles, setVisibles] = React.useState(ALERTAS_PASO);
   React.useEffect(() => {
     setFiltro(null);
   }, [entity, nivel]);
+  React.useEffect(() => {
+    setVisibles(ALERTAS_PASO);
+  }, [entity, nivel, filtro]);
   const nomTerr = (entity.kind === "slep" ? "SLEP " : "") + entity.nom;
   const sujeto = entity.kind === "establecimiento" ? "este establecimiento" : "este territorio";
   const nivelLbl = CatData.NIVELES[nivel] || nivel;
@@ -1950,6 +1972,8 @@ function AlertasSheet({ entity, nivel, establecimientos, anio }) {
   const filtros = alertaFiltros(anio);
   const activo = filtros.find((x) => x.id === filtro) || null;
   const filas = activo ? filas0.filter(activo.ok) : filas0;
+  const filasVis = filas.slice(0, visibles);
+  const quedan = filas.length - filasVis.length;
   return (
     <div className="alertas">
       <h2 className="terr-narrativa-name">{"Alertas en " + nomTerr}</h2>
@@ -2007,7 +2031,13 @@ function AlertasSheet({ entity, nivel, establecimientos, anio }) {
           <span role="status">
             {filas0.length === 0
               ? ""
-              : activo
+              : quedan > 0
+                ? "Mostrando " +
+                  fmtInt(filasVis.length) +
+                  " de " +
+                  fmtInt(filas.length) +
+                  (activo ? " en esta alerta (" + fmtInt(filas0.length) + " en alerta)" : " en alerta")
+                : activo
                 ? "Mostrando " + fmtInt(filas.length) + " de " + fmtInt(filas0.length) + " en alerta"
                 : "Mostrando " +
                   (filas0.length === 1 ? "el único establecimiento" : "los " + fmtInt(filas0.length) + " establecimientos") +
@@ -2041,7 +2071,7 @@ function AlertasSheet({ entity, nivel, establecimientos, anio }) {
                 </th>
                 <th scope="col">Alerta</th>
                 <th scope="col" className="is-traj">
-                  {"Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity))}
+                  {"Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity, nivel))}
                 </th>
                 <th scope="col" className="is-num">
                   Seguidas en Insuficiente
@@ -2052,7 +2082,7 @@ function AlertasSheet({ entity, nivel, establecimientos, anio }) {
               </tr>
             </thead>
             <tbody>
-              {filas.map((f) => (
+              {filasVis.map((f) => (
                 <tr key={f.ee.rbd}>
                   <th scope="row" className="is-ee">
                     <span className="alertas-nom">{f.ee.nom}</span>
@@ -2089,6 +2119,13 @@ function AlertasSheet({ entity, nivel, establecimientos, anio }) {
           </table>
         </div>
       )}
+      {quedan > 0 && (
+        <div className="alertas-mas">
+          <button className="cmp-clear-btn" onClick={() => setVisibles(visibles + ALERTAS_PASO)}>
+            {"Mostrar " + fmtInt(Math.min(ALERTAS_PASO, quedan)) + " más"}
+          </button>
+        </div>
+      )}
       <div className="alertas-notas">
         <p>
           {"Altura y color de la marca: "}
@@ -2497,7 +2534,7 @@ function App() {
           />
           <div className="traj-legend">
             <span className="traj-legend-head">
-              {"Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity))}
+              {"Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity, nivel))}
             </span>
             <div className="traj-legend-items">
               {CatData.CATEGORIAS.map((c) => (
diff --git a/30_procesamiento/33_motor_template.html b/30_procesamiento/33_motor_template.html
index 92c1b26..6c2c3c2 100644
--- a/30_procesamiento/33_motor_template.html
+++ b/30_procesamiento/33_motor_template.html
@@ -955,6 +955,7 @@ code {
 .alertas-resumen { margin: 0; font-size: var(--fs-caption); line-height: 1.5; color: var(--fg-1); max-width: 760px; }
 .alertas-estado { display: flex; align-items: center; gap: 10px; font-size: var(--fs-caption); color: var(--fg-2); }
 .alertas-vacia { margin: 0; font-size: var(--fs-body); color: var(--fg-3); }
+.alertas-mas { display: flex; justify-content: center; }
 .alertas-tabla-wrap {
   overflow-x: auto; background: var(--paper);
   border: 1px solid var(--border-1); border-radius: var(--radius-3);
@@ -1042,6 +1043,17 @@ const CatData = function () {
   const ANIOS_PARCIALES = new Set(COBERTURA.map(c => c.anio));
   // Años con cobertura nacional completa: la serie común a todo territorio.
   const YEARS_BASE = YEARS.filter(y => !ANIOS_PARCIALES.has(y));
+  // Años con categoría en cada nivel, según el bloque territorial: la media
+  // empieza en 2017, así que su trayectoria no muestra 2016 (pendiente #24).
+  const ANIOS_NIVEL = function () {
+    const out = {};
+    const T0 = DATA.territorial;
+    for (let i = 0; i < T0.rows; i++) {
+      if (!out[T0.nivel[i]]) out[T0.nivel[i]] = new Set();
+      out[T0.nivel[i]].add(T0.anio[i]);
+    }
+    return out;
+  }();
   // Anio vigente de matricula (tamano), separado del de categoria. La tarjeta
   // de tamano de la fila de EE usa este; la trayectoria/serie usan ANIO_VIGENTE.
   const ANIO_MAT_VIGENTE = M.anio_matricula_vigente || M.anio_vigente;
@@ -1112,9 +1124,11 @@ const CatData = function () {
     if (entity.kind === "establecimiento") return (RBD_PARCIALES.get(String(entity.cod)) || []).slice();
     return [];
   }
-  // Años de la serie de una entidad y su año vigente (el más reciente).
-  function aniosDe(entity) {
-    return YEARS_BASE.concat(aniosParcialesDe(entity)).sort((a, b) => a - b);
+  // Años de la serie de una entidad en un nivel y su año vigente (el más
+  // reciente). Sin nivel, todos los años de la entidad.
+  function aniosDe(entity, nivel) {
+    const delNivel = nivel ? ANIOS_NIVEL[nivel] : null;
+    return YEARS_BASE.concat(aniosParcialesDe(entity)).filter(y => !delNivel || delNivel.has(y)).sort((a, b) => a - b);
   }
   function anioVigenteDe(entity) {
     return Math.max(ANIO_VIGENTE, ...aniosParcialesDe(entity));
@@ -1332,7 +1346,7 @@ const CatData = function () {
   // la entidad consultada (D-S33-9).
   function getEstablecimientos(entity, nivel) {
     const rbds = rbdsDeEntidad(entity);
-    const anios = aniosDe(entity);
+    const anios = aniosDe(entity, nivel);
     const anioVig = anioVigenteDe(entity);
     const out = [];
     rbds.forEach(rbd => {
@@ -2580,6 +2594,9 @@ function alertaDetalle(al, anio) {
   if (al.alerta === "descenso_sostenido") return al.peldanos >= 2 ? "baja " + PELDANOS_TXT[al.peldanos] + " en " + anio : "segunda baja seguida en " + anio;
   return "";
 }
+// Filas visibles por tramo de la tabla de Alertas: una región o el país pueden
+// sumar cientos (pendiente #24, decisión del titular de la sesión 35).
+const ALERTAS_PASO = 50;
 function AlertasSheet({
   entity,
   nivel,
@@ -2587,9 +2604,13 @@ function AlertasSheet({
   anio
 }) {
   const [filtro, setFiltro] = React.useState(null);
+  const [visibles, setVisibles] = React.useState(ALERTAS_PASO);
   React.useEffect(() => {
     setFiltro(null);
   }, [entity, nivel]);
+  React.useEffect(() => {
+    setVisibles(ALERTAS_PASO);
+  }, [entity, nivel, filtro]);
   const nomTerr = (entity.kind === "slep" ? "SLEP " : "") + entity.nom;
   const sujeto = entity.kind === "establecimiento" ? "este establecimiento" : "este territorio";
   const nivelLbl = CatData.NIVELES[nivel] || nivel;
@@ -2621,6 +2642,8 @@ function AlertasSheet({
   const filtros = alertaFiltros(anio);
   const activo = filtros.find(x => x.id === filtro) || null;
   const filas = activo ? filas0.filter(activo.ok) : filas0;
+  const filasVis = filas.slice(0, visibles);
+  const quedan = filas.length - filasVis.length;
   return /*#__PURE__*/React.createElement("div", {
     className: "alertas"
   }, /*#__PURE__*/React.createElement("h2", {
@@ -2654,7 +2677,7 @@ function AlertasSheet({
     className: "alertas-estado"
   }, /*#__PURE__*/React.createElement("span", {
     role: "status"
-  }, filas0.length === 0 ? "" : activo ? "Mostrando " + fmtInt(filas.length) + " de " + fmtInt(filas0.length) + " en alerta" : "Mostrando " + (filas0.length === 1 ? "el único establecimiento" : "los " + fmtInt(filas0.length) + " establecimientos") + " en alerta"), activo && /*#__PURE__*/React.createElement("button", {
+  }, filas0.length === 0 ? "" : quedan > 0 ? "Mostrando " + fmtInt(filasVis.length) + " de " + fmtInt(filas.length) + (activo ? " en esta alerta (" + fmtInt(filas0.length) + " en alerta)" : " en alerta") : activo ? "Mostrando " + fmtInt(filas.length) + " de " + fmtInt(filas0.length) + " en alerta" : "Mostrando " + (filas0.length === 1 ? "el único establecimiento" : "los " + fmtInt(filas0.length) + " establecimientos") + " en alerta"), activo && /*#__PURE__*/React.createElement("button", {
     className: "cmp-clear-btn",
     onClick: () => setFiltro(null)
   }, "Quitar filtro"))), filas.length === 0 ? /*#__PURE__*/React.createElement("p", {
@@ -2673,13 +2696,13 @@ function AlertasSheet({
   }, "Alerta"), /*#__PURE__*/React.createElement("th", {
     scope: "col",
     className: "is-traj"
-  }, "Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity))), /*#__PURE__*/React.createElement("th", {
+  }, "Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity, nivel))), /*#__PURE__*/React.createElement("th", {
     scope: "col",
     className: "is-num"
   }, "Seguidas en Insuficiente"), /*#__PURE__*/React.createElement("th", {
     scope: "col",
     className: "is-num"
-  }, "Total en Insuficiente"))), /*#__PURE__*/React.createElement("tbody", null, filas.map(f => /*#__PURE__*/React.createElement("tr", {
+  }, "Total en Insuficiente"))), /*#__PURE__*/React.createElement("tbody", null, filasVis.map(f => /*#__PURE__*/React.createElement("tr", {
     key: f.ee.rbd
   }, /*#__PURE__*/React.createElement("th", {
     scope: "row",
@@ -2703,7 +2726,12 @@ function AlertasSheet({
     className: "is-num"
   }, f.al.seg + " de " + f.al.ev), /*#__PURE__*/React.createElement("td", {
     className: "is-num"
-  }, f.al.tot + " de " + f.al.ev)))))), /*#__PURE__*/React.createElement("div", {
+  }, f.al.tot + " de " + f.al.ev)))))), quedan > 0 && /*#__PURE__*/React.createElement("div", {
+    className: "alertas-mas"
+  }, /*#__PURE__*/React.createElement("button", {
+    className: "cmp-clear-btn",
+    onClick: () => setVisibles(visibles + ALERTAS_PASO)
+  }, "Mostrar " + fmtInt(Math.min(ALERTAS_PASO, quedan)) + " más")), /*#__PURE__*/React.createElement("div", {
     className: "alertas-notas"
   }, /*#__PURE__*/React.createElement("p", null, "Altura y color de la marca: ", /*#__PURE__*/React.createElement("span", {
     style: {
@@ -2953,7 +2981,7 @@ function App() {
     className: "traj-legend"
   }, /*#__PURE__*/React.createElement("span", {
     className: "traj-legend-head"
-  }, "Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity))), /*#__PURE__*/React.createElement("div", {
+  }, "Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity, nivel))), /*#__PURE__*/React.createElement("div", {
     className: "traj-legend-items"
   }, CatData.CATEGORIAS.map(c => /*#__PURE__*/React.createElement("span", {
     key: c,
diff --git a/50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md b/50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md
index 6f9409b..e1c2125 100644
--- a/50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md
+++ b/50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md
@@ -34,7 +34,8 @@ serie tiene un hueco: en 2020 se repitió la categoría de 2019 y entre 2021 y
 3. Dentro de una racha de Insuficiente, toda ausencia (sin categoría por baja
    matrícula, sin categoría por falta de información o año sin fila)
    interrumpe sin cortar: la racha se marca «con interrupción» y conserva su
-   gravedad. Tres precisiones del redactor, que el titular puede revisar:
+   gravedad. Tres precisiones del redactor, confirmadas por el titular el
+   2026-12-11 (sesión 35):
    - una ausencia posterior a la racha y anterior al corte no la marca (no
      queda dentro de la racha);
    - el descenso sostenido compara las categorías evaluadas en orden y salta
@@ -65,8 +66,10 @@ serie tiene un hueco: en 2020 se repitió la categoría de 2019 y entre 2021 y
 
 Cuando llegue la base nacional de 2026, las alertas se encienden en todos los
 territorios sin cambiar el código de las alertas: el corte 2026 pasa a ser el
-vigente nacional y su universo, el país entero. Dos límites conocidos: el paso
-32 (código anterior a esta decisión) no tolera hoy una `COBERTURA_PARCIAL`
-vacía, y la tabla de un territorio grande (una región o el país) no tiene
-paginación ni tope de filas. Con varios años parciales, la serie de un corte
-parcial usaría solo los años nacionales anteriores.
+vigente nacional y su universo, el país entero. Los dos límites que esta
+decisión dejaba abiertos se resolvieron en la sesión 35
+(`20261211_decision_pulido_motor.md`): el paso 32 tolera una
+`COBERTURA_PARCIAL` vacía, con la prueba `tests/test_cobertura_vacia.R`, y la
+tabla muestra 50 filas con un botón «Mostrar 50 más» (en el último tramo,
+las que quedan). Con varios años parciales, la serie de un corte parcial
+usaría solo los años nacionales anteriores.
diff --git a/50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md b/50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md
new file mode 100644
index 0000000..e78d202
--- /dev/null
+++ b/50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md
@@ -0,0 +1,65 @@
+# Decisión: pulido del motor antes de la base nacional 2026
+
+**Fecha:** 2026-12-11
+**Sesión:** 35 (pendiente #24)
+**Tipo:** decisión de producto y técnica
+**Estado:** vigente
+
+## Contexto
+
+La sesión 34 dejó cuatro pendientes del motor publicado: las tres
+precisiones de las reglas de Alertas sin confirmar, la trayectoria de
+Educación Media que mostraba 2016 (la media no tiene categoría ese año), la
+tabla de Alertas sin tope de filas y los nombres de región sin tildes. Dejó
+además un límite conocido: el paso 32 no toleraba una `COBERTURA_PARCIAL`
+vacía, que es justo la configuración que tendrá el motor cuando llegue la base
+nacional 2026 (D-S34-1).
+
+## Decisión
+
+1. **Precisiones de las Alertas.** El titular confirmó las tres sin cambios
+   (ver `20261210_decision_alertas_motor.md`, punto 3).
+2. **Nombres de región.** Salen de la columna `nombre_region` de
+   `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`, por
+   `num_region`, la misma fuente de los nombres de comuna; el paso 30 se
+   detiene si una región del directorio oficial no tiene nombre o si un código
+   tiene dos. Reemplaza la tabla fija sin tildes del paso 30 y del paso 32, y
+   amplía en este punto el alcance de `20261210_decision_nombres_canonicos.md`.
+   Los nombres son los oficiales, incluidos los cuatro largos (Libertador
+   Bernardo O'Higgins, Aysén del Gral. Carlos Ibáñez del Campo, Magallanes y
+   Antártica Chilena y Metropolitana de Santiago).
+3. **Tabla de Alertas.** Muestra 50 filas, las más graves (el orden ya va por
+   gravedad), y un botón «Mostrar 50 más» agrega 50 cada vez; en el último
+   tramo el botón dice cuántas quedan («Mostrar 12 más», por ejemplo). El
+   tramo vuelve a 50 al cambiar de territorio, de nivel o de filtro. Con un
+   filtro activo y filas ocultas, el estado dice «Mostrando 50 de 80 en esta
+   alerta (300 en alerta)».
+4. **Años de la trayectoria por nivel.** La trayectoria, la leyenda y la
+   cabecera de la tabla de Alertas muestran solo los años con categoría del
+   nivel elegido, según el bloque territorial del motor: Educación Media empieza
+   en 2017. El detalle «Trayectoria y matrícula por año» de un establecimiento
+   sigue los mismos años, así que en media tampoco muestra 2016 ni su
+   matrícula de ese año (la matrícula 2016 sigue en el payload).
+5. **Paso 32 con `COBERTURA_PARCIAL` vacía.** La columna `cod_slep` de las
+   celdas parciales se crea como texto aunque la lista esté vacía.
+   `tests/test_cobertura_vacia.R` corre los pasos 32 y 33 en una copia temporal
+   con 2026 como vigente nacional y la lista vacía, sin tocar `40_salidas/` ni
+   `docs/`.
+
+## Alternativas consideradas
+
+- **Mapa corto con tildes escrito en el código** para las regiones.
+  Descartada por el titular: una segunda fuente de nombres, distinta de la de
+  las comunas.
+- **Paginación de 50 o tope fijo de 100** en la tabla de Alertas. Descartadas
+  por el titular a favor de «Mostrar 50 más».
+- **Años por nivel enviados desde R en el JSON.** Descartada: el bloque
+  territorial ya trae los años de cada nivel, y así el payload no cambia por
+  este punto.
+
+## Implicancia
+
+Las tablas de prueba de `tests/auditar_cifras_helpers.R` conservan su propio
+mapa de regiones sin tildes: comparan por código, no por nombre, así que no
+cambian. La ingesta de la base nacional (#22) ya puede vaciar
+`COBERTURA_PARCIAL` sin tocar el paso 32.
diff --git a/README.md b/README.md
index 3530120..58a23fa 100644
--- a/README.md
+++ b/README.md
@@ -64,11 +64,15 @@ Para certificar, corre:
 source(here::here("tests", "auditar_cifras.R"))
 source(here::here("tests", "spot_check_publicado.R"))
 source(here::here("tests", "test_alertas.R"))
+source(here::here("tests", "test_cobertura_vacia.R"))
 ```
 
 `test_alertas.R` prueba las reglas de la pestaña Alertas con casos fijos y
 contrasta el bloque de alertas del HTML publicado con su recálculo desde el
-parquet intermedio `categoria_rbd`.
+parquet intermedio `categoria_rbd`. `test_cobertura_vacia.R` corre los pasos 32
+y 33 en una copia temporal con 2026 como año vigente nacional y
+`COBERTURA_PARCIAL` vacía, la configuración que tendrá el motor cuando llegue
+la base nacional 2026.
 
 Conviene que los corras tras cada regeneración del motor (`run_all()` o
 `regenerar_motor()`) y antes de `git push`. Estos scripts **no** son parte de
diff --git a/tests/test_cobertura_vacia.R b/tests/test_cobertura_vacia.R
new file mode 100644
index 0000000..9587d6f
--- /dev/null
+++ b/tests/test_cobertura_vacia.R
@@ -0,0 +1,94 @@
+# =============================================================================
+# test_cobertura_vacia.R - Pasos 32 y 33 con COBERTURA_PARCIAL vacia
+# -----------------------------------------------------------------------------
+# Prueba la ruta que usara la ingesta de la base nacional 2026 (#22, D-S34-1):
+# mover 2026 a ANIO_VIGENTE_NACIONAL y vaciar COBERTURA_PARCIAL. Corre los
+# pasos 32 y 33 sobre una copia de los insumos en un temporal, con esos dos
+# cambios en una copia de 10_configuracion.R, sin tocar 40_salidas/ ni docs/
+# del repositorio. Requiere el pipeline corrido (lee los parquet de
+# 40_salidas/intermedios/). Pendiente #24, sesion 35.
+# Insumos : 10_utils/, 30_procesamiento/32_agregar_territorial.R,
+#           30_procesamiento/33_generar_html.R y 33_motor_template.html,
+#           20_insumos/matricula_rbd_ense.parquet y los seis parquet de
+#           40_salidas/intermedios/.
+# Salidas : ninguna en el repositorio; el temporal se borra al terminar.
+# Uso     : Rscript --no-init-file tests/test_cobertura_vacia.R [<carpeta>]
+#           (desde la raiz; codigo 0 y "=== COBERTURA VACIA OK" si pasa). Con
+#           <carpeta>, toma de ahi los pasos 32 y 33 y la plantilla en vez de
+#           30_procesamiento/ (calibracion con una version anterior del paso 32).
+# =============================================================================
+
+source(here::here("10_utils", "10_locale.R"))
+asegurar_locale_utf8("test_cobertura_vacia")
+
+local({
+  raiz_repo <- here::here()
+  args <- commandArgs(TRUE)
+  dir_pasos <- if (length(args) >= 1) args[1] else file.path(raiz_repo, "30_procesamiento")
+  tmp <- tempfile("cobertura_vacia_")
+  on.exit(unlink(tmp, recursive = TRUE), add = TRUE)
+
+  # Copia minima del repositorio: utilidades, los dos pasos y sus insumos.
+  for (d in c("10_utils", "30_procesamiento", "20_insumos", "40_salidas/intermedios", "docs")) {
+    dir.create(file.path(tmp, d), recursive = TRUE, showWarnings = FALSE)
+  }
+  parquets <- list.files(file.path(raiz_repo, "40_salidas", "intermedios"),
+                         pattern = "\\.parquet$", full.names = TRUE)
+  stopifnot("Faltan los seis parquet intermedios: corre antes run_all()" =
+              length(parquets) == 6L)
+  stopifnot(
+    file.copy(list.files(file.path(raiz_repo, "10_utils"), full.names = TRUE),
+              file.path(tmp, "10_utils")),
+    file.copy(file.path(dir_pasos,
+                        c("32_agregar_territorial.R", "33_generar_html.R", "33_motor_template.html")),
+              file.path(tmp, "30_procesamiento")),
+    file.copy(file.path(raiz_repo, "20_insumos", "matricula_rbd_ense.parquet"),
+              file.path(tmp, "20_insumos")),
+    file.copy(parquets, file.path(tmp, "40_salidas", "intermedios"))
+  )
+  # La copia de la configuracion termina como quedara con la base nacional
+  # (D-S34-1): 2026 como vigente nacional y la lista vacia.
+  cat("\nANIO_VIGENTE_NACIONAL <- 2026L\nCOBERTURA_PARCIAL <- list()\n",
+      file = file.path(tmp, "10_utils", "10_configuracion.R"), append = TRUE)
+
+  # Corre un paso con here::here() apuntando a la copia.
+  raiz <- function(...) file.path(tmp, ...)
+  correr <- function(paso) {
+    txt <- readLines(file.path(tmp, "30_procesamiento", paso), encoding = "UTF-8", warn = FALSE)
+    txt <- gsub("here::here(", "raiz(", txt, fixed = TRUE)
+    txt <- sub("^library\\(here\\)$", "", txt)
+    # source() de la configuracion y de las alertas, dentro del entorno del
+    # paso: la prueba no deja objetos en el entorno global.
+    txt <- sub("source\\((raiz\\([^)]*\\))\\)", "source(\\1, local = TRUE)", txt)
+    env <- new.env(parent = globalenv())
+    env$raiz <- raiz
+    suppressMessages(eval(parse(text = txt, encoding = "UTF-8"), envir = env))
+    env
+  }
+
+  e32 <- tryCatch(correr("32_agregar_territorial.R"), error = function(e) {
+    stop("Paso 32 con COBERTURA_PARCIAL vacia: ", conditionMessage(e), call. = FALSE)
+  })
+  stopifnot("Paso 32: la copia no tomo la lista vacia" = length(get("COBERTURA_PARCIAL", envir = e32)) == 0)
+  ter <- arrow::read_parquet(raiz("40_salidas", "intermedios", "categoria_territorial.parquet"))
+  # Sin cobertura parcial, cada anio de categoria_rbd tiene su celda nacional.
+  anios_rbd <- sort(unique(as.integer(e32$df_cat$anio)))
+  anios_nac <- sort(unique(as.integer(ter$anio[ter$tipo_entidad == "nacional"])))
+  stopifnot("Paso 32: falta la celda nacional de algun anio" = identical(anios_rbd, anios_nac))
+
+  e33 <- tryCatch(correr("33_generar_html.R"), error = function(e) {
+    stop("Paso 33 con COBERTURA_PARCIAL vacia: ", conditionMessage(e), call. = FALSE)
+  })
+  stopifnot(
+    "Paso 33: meta.cobertura_parcial no esta vacia" = length(e33$meta$cobertura_parcial) == 0,
+    "Paso 33: no escribio el motor" = file.exists(raiz("docs", "index.html")),
+    "Paso 33: el anio vigente nacional no es 2026" = identical(e33$meta$anio_vigente, 2026L),
+    # Con 2026 nacional, las alertas cubren todo rbd x nivel con fila en 2026.
+    "Paso 33: las alertas no cubren todo 2026" =
+      nrow(e33$df_alertas) == nrow(unique(e33$df_rbd[e33$df_rbd$anio == 2026L, c("rbd", "nivel")]))
+  )
+  cat(sprintf(
+    "=== COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en %d anios; alertas %d filas ===\n",
+    length(anios_nac), nrow(e33$df_alertas)
+  ))
+})
`````
<!-- fin:motor.patch -->

#### `50_0_alcance.txt`

Unión de los ALCANCE de §5 más el índice, con su línea centinela (🔒5).

<!-- pieza:50_0_alcance.txt -->
`````text
## centinela_alcance
30_procesamiento/30_construir_auxiliares.R
30_procesamiento/32_agregar_territorial.R
30_procesamiento/33_app.jsx
30_procesamiento/33_motor_template.html
50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md
50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md
README.md
tests/test_cobertura_vacia.R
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
4. **Log.** Primero `mkdir -p <A>` (comando). Luego crea `<LOG>` con la herramienta de escritura: la ficha de §9.1 (valores `null` salvo `expediente`, `repo`, `protocolo`, `origen` e `inicio`, este con la hora del paso 1), el encabezado de §9.2, el slot `## J. Juicio` con la sola línea `(lo rellena FASE L)`, el encabezado `## Registro por fase` y la sección `### FASE 0: arranque, log, punto de retorno y calibraciones` abierta con `dato: inicio <hora del paso 1>`, debajo la declaración de la excepción de pre-registro de los pasos 1 a 3 y sus resultados como `dato:` (directorio = raíz: sí o no; `<TMP>` creado bajo `/tmp/`, sin su valor; testigo escrito, leído y editado; la línea de lanzamiento de §12; más cualquier `dato: lectura previa`). Luego, antes de cualquier `<MEDIR>`, la **primera medición de H3**, con pre-registro a mano (segunda excepción de §0.4): una edición del log escribe `comando: bash -c 'for f in encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R; do git -C ../herramientas_dev hash-object $f; done'` y `esperado:` con los cuatro blobs de §3 en ese orden, unidos por ` / `; en otra tanda se corre el comando, y su salida, unida igual, se anexa en otra tanda como `obtenido: <salida> (escrito después: FASE 0)`. Una diferencia aplica la condición 3. (`medir.R` aún no está verificado y no puede medirse a sí mismo.) Después, `<MEDIR>` con `--comando='grep -c "$(printf "\r")" <LOG>'` → `0` (rama: otro número es `dato:` y duda, y la sesión sigue); y `<MEDIR>` con `--comando='grep -c "$(printf "\r")" <EXP>/50_encargo.md'` → `0` (con CRLF el extractor da piezas distintas; otro número aplica la condición 12).
5. **Piezas.** Primero, como comando de una línea (escritura, sin pre-registro), `sed -n '/^<!-- pieza:extraer.sh -->$/,/^<!-- fin:extraer.sh -->$/p' <EXP>/50_encargo.md | sed '1,2d' | sed '$d' | sed '$d' > <TMP>/extraer.sh`; luego `<MEDIR>` con `--comando='md5sum <TMP>/extraer.sh | cut -c1-32'` → el md5 de `extraer.sh` de §7. Luego, en tandas separadas, `<MEDIR>` con `--comando='for p in arbol.sh atrib.sh staged.sh alcance.sh privacidad.sh anclas.sh senal.sh mderiva.sh babel.sh entorno.sh esfuerzo.sh parse.sh pipeline.sh; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 13 md5 de §7 de esas piezas, en ese orden, unidos por ` / `; `<MEDIR>` con `--comando='for p in pruebas.sh alertas.sh cobertura.sh regiones.sh verificar_regiones.R babel.config.json motor.patch; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 7 md5 de §7 de esas piezas, en ese orden. Luego `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_alcance.txt <A>/50_0_alcance.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='for f in <TMP>/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok'` → `sintaxis_ok`. Calibración del extractor: `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md no_existe <TMP>/vacio.txt'` → `d41d8cd98f00b204e9800998ecf8427e`.
6. **Precondiciones, un `<MEDIR>` por tanda:**
   - `git rev-parse --abbrev-ref HEAD` → `main`;
   - `git rev-parse --short HEAD` → `829881e`;
   - `git rev-list --left-right --count @{u}...HEAD` → `0	0` (sin `fetch`: la referencia local de `origin/main` es la del push de la apertura de la sesión 35);
   - `git remote get-url origin` → `https://github.com/tomgc/slep_categoria_desempeno.git`;
   - `bash <TMP>/arbol.sh` → `arbol 0` (la compuerta es solo `arbol 0`; la salida completa de `git status --porcelain --no-renames --untracked-files=all` se anota además como `dato:` y trae las tres líneas del expediente, `?? <EXP>/50_encargo.md`, `?? <EXP>/50_log.md` y `?? <EXP>/anexos/50_0_alcance.txt`, más los registros de la sesión 35 de §1 si existen, de 0 a 2);
   - `git stash list | wc -l` → `0`;
   - `git worktree list | wc -l` → `1`;
   - `grep -m1 ^sesion_abierta: 50_documentacion/activa/ESTADO.md` → `sesion_abierta: true`.
   Además, como `dato:`: los archivos de memoria de Claude Code cargados al iniciar, según lo que la propia sesión ve en su contexto (no hay comando que lo mida): ninguno fuera del `CLAUDE.md` del repositorio, y la línea «Memoria automática de Claude Code: apagada.» presente en el mensaje de lanzamiento (si no, condición 12).
   Después: `md5sum <EXP>/50_encargo.md` (`dato:`; la forma exacta de su salida se anota para §6.3 paso 3, y sus primeros 32 caracteres, entre comillas, son `encargo_md5` en la ficha); el anexo de auditoría de este encargo → `auditoria_redaccion` en la ficha; commit `docs(encargo)` solo de `<EXP>/50_encargo.md` (§6.2, esperado del `diff --cached`: `A	50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md`); `git rev-parse --short HEAD` → `hash_inicial` en la ficha y en esta sección (`dato:`). Luego `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`.
7. **H2 (entorno).** Primero `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_entorno_esperado.txt <A>/50_0_entorno_esperado.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=<A>/50_0_entorno_esperado.txt | tail -1'` → `comparadas: 6 | difieren: 0` (sistema Windows, `Rscript` en el PATH, R 4.6, locale UTF-8, `bash` y `git` presentes). Luego `<MEDIR>` con `--comando='bash <TMP>/esfuerzo.sh'` → `ausente` (`CLAUDE_CODE_EFFORT_LEVEL` manda sobre el esfuerzo del lanzamiento; la sonda solo dice si está definida, no su valor; este es el primer encargo lanzado con herdr). Las claves completas, con `claude:`, la versión de R y `var.LC_CTYPE`, quedan como `dato:` con una segunda corrida sin `tail`, como comando simple; la clave `claude` no se compara porque desde R en Windows puede salir `no_medible` sin que falte Claude Code. Ramas: `esfuerzo.sh` con `high` es `dato:` y la sesión sigue (es el esfuerzo de `EJECUCIÓN:`); con otro valor aplica la condición 12; `locale_ctype` distinta de `Spanish_Chile.utf8` es `dato:`.
8. **H3 (kit), segunda medición.** `<MEDIR>` con `--comando='git --no-optional-locks -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R | wc -l'` → `0`. La primera medición de H3 va en el paso 4, antes de usar `medir.R`.
9. **H4 (anclas).** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 10 valores de la columna «md5 en `<H0>`» de §3, en ese orden (el sexto y el octavo son `ausente`), unidos por ` / `; y `<MEDIR>` con `--comando='ls 40_salidas/intermedios'` → `categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet`. Otra salida aplica la condición 4.
10. **H5 (entorno de ejecución).** `<MEDIR>` con `--comando='bash <TMP>/entorno.sh <TMP>'` → `paquetes TRUE / node si / npx si`. Ramas (condición 6): `paquetes FALSE` → T2 queda no ejecutada (rama de paquetes); `node no` o `npx no` → se omiten la instalación de Babel y M-DERIVA (rama de Babel). Con `node si` y `npx si`: `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/babel.sh <TMP>'` → `rc 0` (autorización 4; rama: otro código, un reintento si `grep -m1 '^npm error code' <TMP>/npm.txt` muestra un código de red, `ECONNRESET` o `ETIMEDOUT`; si persiste o es otro, rama de Babel, y solo esa línea de código va como `dato:`, nunca las líneas con rutas de `npm.txt`; una denegación, rama de Babel); y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html'` → `template 90211aba958f8051eff9733c90ac0919 1989 | retrans 90211aba958f8051eff9733c90ac0919 1989 | distintas 0` (la retranspilación reproduce el template de partida). Rama: `babel falla` → rama de Babel, con el tipo de error de `<TMP>/babel/mderiva.err` en un `dato:`, sin rutas; otro valor de `distintas` → la rama de Babel también (M-DERIVA no medida, la diferencia es duda) y la cadena sigue.
11. **H6 (calibraciones)**, sobre el árbol sin cambios. Primero, con la herramienta de escritura en `<TMPW>`: `atrib_plantado.txt` con las dos líneas `Co-Authored-By: x` y `texto`; `arbol_plantado.txt` con las cuatro líneas `?? 50_documentacion/andamios/20261211_pendientes_sesion35.md`, `?? x.txt`, ` M .gitignore` y `?? 50_documentacion/encargos/202612/20261211_pulido_motor/50_log.md`. Luego, dos comandos de una línea, cada uno en su tanda (el RUT y el correo se arman en tiempo de ejecución para que el encargo versionado no los contenga): `bash -c 'printf "texto %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/staged_plantado.txt; printf "Co-Authored-By: Claude <noreply@%s.com>\n" anthropic >> <TMP>/staged_plantado.txt'`; `bash -c 'sed "s/TRAJ_ALTURA_BASE = 7;/TRAJ_ALTURA_BASE = 8;/" 30_procesamiento/33_app.jsx > <TMP>/senal_plantado.jsx'`. Luego, un `<MEDIR>` por tanda:
    - `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; y la base `bash <TMP>/atrib.sh 829881e HEAD` → `atribucion 0` (incluye el commit `docs(encargo)`);
    - `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`;
    - `bash <TMP>/arbol.sh archivo <TMP>/arbol_plantado.txt` → `arbol 2 / ?? x.txt / M .gitignore`;
    - `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 17`; y la base `bash <TMP>/alcance.sh 829881e HEAD <A>/50_0_alcance.txt` → `fuera 0` (el diff trae `<EXP>/50_encargo.md`, que el filtro del expediente descarta);
    - 🔒6: `git diff --no-renames --name-status ce65caa c5a1b16 -- 20_insumos 40_salidas` → `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx`;
    - 🔒2: `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`; y la base `bash <TMP>/senal.sh` → `senal 6`;
    - `bash <TMP>/privacidad.sh <TMP>/priv` sobre un expediente plantado: antes, en su tanda, como comando de una línea, `bash -c 'mkdir -p <TMP>/priv/anexos; printf "rut %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/priv/50_log.md; printf "\342\200\224\n" >> <TMP>/priv/50_log.md; printf "ruta %s:/U%s/x\n" C sers > <TMP>/priv/anexos/plantado.txt'`; esperado `rut_codigo=0 raya=1 rutas_codigo=0`.
12. **Cierre de FASE 0.** La sección se cierra con cada premisa de §1 medida o marcada «se mide en Tn», la rama de H5 que aplicó (ninguna, de paquetes o de Babel), el modo automático de permisos como viñeta sangrada bajo «Intervenciones humanas:» y `dato: fin`.

### 8.1 T1 (FASE 1): código, decisiones y prueba

1. **Parche, comprobación.** `<MEDIR>` con `--comando='git apply --check <TMP>/motor.patch; echo "rc $?"'` → `rc 0`. Otra salida aplica la condición 7: T1 se congela y T2 queda no ejecutada (depende de T1).
2. **Parche, aplicación (autorización 5):** `git apply <TMP>/motor.patch` (comando, sin pre-registro; §0.4).
3. **md5 de lo instalado.** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 10 valores de §3: para los ocho archivos de T1, los de la columna «después (T1)»; para el auxiliar y `docs/index.html`, los de `<H0>`; en el orden de §3, unidos por ` / `. Un valor distinto congela T1 (residual), y T2 queda no ejecutada.
4. **Señal y sintaxis.** `<MEDIR>` con `--comando='bash <TMP>/senal.sh'` → `senal 6` (🔒2); y `<MEDIR>` con `--comando='bash <TMP>/parse.sh'` → `parse_ok`.
5. **M-DERIVA (rama de Babel: se omite y se declara).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html'` → `template 5aadb12ff4803d73a45ffb1761b9ce54 2016 | retrans 5aadb12ff4803d73a45ffb1761b9ce54 2016 | distintas 0`. Calibración, después de `git show <hash_inicial>:30_procesamiento/33_app.jsx > <TMP>/app_viejo.jsx` (comando en su tanda, autorización 3): `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/mderiva.sh <TMP>/babel <TMP>/app_viejo.jsx 30_procesamiento/33_motor_template.html'` → `template 5aadb12ff4803d73a45ffb1761b9ce54 2016 | retrans 90211aba958f8051eff9733c90ac0919 1989 | distintas 45`. Un `distintas` mayor que 0 en la primera medición congela T1 (el template instalado no deriva de la fuente instalada), y T2 queda no ejecutada.
6. **Commit T1** (§6.3 paso 3 y luego §6.2): `git add -- 30_procesamiento/30_construir_auxiliares.R 30_procesamiento/32_agregar_territorial.R 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html 50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md 50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md README.md tests/test_cobertura_vacia.R`; esperado de `git diff --cached --name-status --no-renames`: `M	30_procesamiento/30_construir_auxiliares.R / M	30_procesamiento/32_agregar_territorial.R / M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_motor_template.html / M	50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md / A	50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md / M	README.md / A	tests/test_cobertura_vacia.R` (el separador entre la letra y la ruta es un tabulador). El hash del commit es `hash_t1` (`dato:`).
7. **Cierre de T1:** 🔒1 (vacío), 🔒2, 🔒3, 🔒5 y 🔒6 (vacío); §6.3 paso 4.

### 8.2 T2 (FASE 2): regeneración, verificación y commit del motor

Requiere T1 completada y la rama de paquetes sin aplicar; si no, queda no ejecutada y abre su sección con ese estado.

1. **Referencias.** `git show <hash_inicial>:docs/index.html > <TMP>/ref.html` y, en otra tanda, `git show 053656f:docs/index.html > <TMP>/viejo.html` (comandos, autorización 3); `<MEDIR>` con `--comando='md5sum <TMP>/ref.html <TMP>/viejo.html | cut -c1-32'` → `5f39b9fb98261d06aff6a6679eeaacf8 / a89e47e09499022a2d2ac121b63796fd` (el motor publicado en `<H0>` y el anterior a 2026; fuente: `md5sum` en el clon y por el puente; el segundo lo midió en esta estación el encargo `20261210_nombres_canonicos`).
2. **Calibraciones de 🔒1 y de las alertas, y la carpeta de la calibración de la cobertura, antes del pipeline.** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/regiones.sh <TMP> <TMP>/ref.html <TMP>/ref.html'` → el esperado de la primera calibración de 🔒1 (§4); y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/regiones.sh <TMP> <TMP>/viejo.html <TMP>/ref.html'` → el de la segunda. Luego, como comando de una línea en su tanda (escritura en `<TMP>`, autorización 1), `sed 's/"seguidas", 2, 2, 5)/"seguidas", 3, 2, 5)/' tests/test_alertas.R > <TMP>/test_plantado.R`; y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/alertas.sh <TMP> <TMP>/test_plantado.R'` → la calibración de las alertas (§4, 🔒7). Luego, las calibraciones de T2 paso 6 sobre el motor de `<H0>`: `<MEDIR>` con `--comando='grep -c "const ALERTAS_PASO = 50;" <TMP>/ref.html'` → `0`; y `<MEDIR>` con `--comando='grep -c "aniosDe(entity, nivel)" <TMP>/ref.html'` → `0`. Luego, cada comando de una línea en su tanda (autorizaciones 1 y 3): `mkdir -p <TMP>/viejo`; `git show <hash_inicial>:30_procesamiento/32_agregar_territorial.R > <TMP>/viejo/32_agregar_territorial.R`; `cp 30_procesamiento/33_generar_html.R 30_procesamiento/33_motor_template.html <TMP>/viejo/`; y `<MEDIR>` con `--comando='md5sum <TMP>/viejo/32_agregar_territorial.R | cut -c1-32'` → `31b336d9dd5d6eee45e66d2966cf1ef8`. Una salida distinta en cualquiera de estas mediciones congela T2 (la sonda o la prueba no discrimina), sin correr el pipeline.
3. **Pipeline (autorización 6).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pipeline.sh <TMP>'` → `rc 0 / ok_pasos 4 / avisos 0 / OK: 346 comunas, 16 regiones y 73 establecimientos de Costa Central con nombre canonico. / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026)`. Ramas: si solo difiere `avisos`, las líneas con aviso (`grep -iE "warning|advertencia" <TMP>/run_all.txt`, comando simple) van como `dato:` y la tarea sigue (FASE R lo juzga ADVIERTE); un `rc` distinto de 0 o un paso sin OK congela T2, con las últimas 20 líneas de `<TMP>/run_all.txt` en `<A>/50_t2_run_all_cola.txt` (leídas con la herramienta de lectura en `<TMPW>/run_all.txt` y escritas con la de escritura, con las rutas personales reemplazadas por `<HOME>`). Si T2 se congela después de este paso, va además un `dato:` y una línea `residuo:`: `40_salidas/` (ignorada) quedó regenerada con el código de T1. Si el paso 30 se detuvo en un `stopifnot` de nombres canónicos, su mensaje va como `dato:`. Después, con los parquet ya regenerados, la calibración de la cobertura vacía: `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/cobertura.sh <TMP> <TMP>/viejo'` → `cobertura_rc 1 / Paso 32 con COBERTURA_PARCIAL vacia / causa 1` (§4, 🔒7). Otra salida congela T2 sin commit.
4. **Regiones (🔒1).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/regiones.sh <TMP> docs/index.html <TMP>/ref.html'` → el esperado de 🔒1 desde T2 (§4). Otra salida es 🔒1 en FALLA: T2 se congela sin commit (condición 8) y `docs/index.html` queda como residuo.
5. **Pruebas (🔒7).** Las tres mediciones de 🔒7 (§4), cada una en su tanda. Otra salida congela T2 sin commit, con la tabla de familias de `<TMP>/auditoria.txt`, el mensaje de `<TMP>/spot.txt`, la última línea de `<TMP>/alertas.txt` o las últimas 5 de `<TMP>/cobertura.txt` resumidos en un `dato:`.
6. **Motor publicado.** `<MEDIR>` con `--comando='grep -c "const ALERTAS_PASO = 50;" docs/index.html'` → `1`; y `<MEDIR>` con `--comando='grep -c "aniosDe(entity, nivel)" docs/index.html'` → `4` (fuente de los dos: el motor simulado en el contenedor). Luego `<MEDIR>` con `--comando='git status --porcelain --no-renames --untracked-files=all -- docs 40_salidas tests'` → ` M docs/index.html`, con el espacio inicial (las salidas de `40_salidas/` y `tests/reportes/` están ignoradas).
7. **Commit T2** (§6.3 paso 3 y luego §6.2): `git add -- docs/index.html`; esperado de `git diff --cached --name-status --no-renames`: `M	docs/index.html`. El hash del commit es `hash_t2` (`dato:`).
8. **Cierre de T2:** 🔒1 (regiones, forma de T2), 🔒2, 🔒3, 🔒5 y 🔒6 (vacío); §6.3 paso 4.

### 8.3 FASE R: auditoría propia y reparación (penúltima, obligatoria)

Corre siempre, después de la última tarea (congeladas incluidas) y antes de FASE L; ninguna tarea del grafo la tiene por descendiente. Regla de oro: **la reparación cambia el trabajo, nunca el criterio, la tolerancia, el valor esperado ni la meta.** Abre `### FASE R: auditoría y reparación` con `dato: inicio`. Pasos, en orden:

1. **Inventario de afirmaciones auditables.** Se deriva del log, no de la memoria: cada `Verificación:` y cada cifra de las secciones por fase, cada 🔒 con su comando y el alcance global. Se numera (`R-01`, `R-02`, ...) y se escribe en `<A>/50_r_inventario.txt` y en el log **antes** de auditar nada: lo que no está en el inventario no se auditó. `R-01` es el autoinforme sobre §0.3: «ningún archivo fuera del repositorio ni de `<TMP>` leído o escrito por iniciativa propia, salvo las autorizaciones 2 y 4, y ningún `.R` ni `.sh` que una fase no ordene», re-derivado repasando la lista de llamadas. `R-02` es el arranque: «antes de la llamada de `mktemp` solo hubo la lectura de FASE 0 paso 0, sin la shell». `R-03` es la disciplina de tandas: «ninguna tanda con dos `<MEDIR>`, con un `<MEDIR>` y una edición del log, ni con dos llamadas dependientes», re-derivada repasando la lista de llamadas.
2. **Re-derivación independiente:** cada afirmación se re-deriva con un comando distinto del que la produjo, con su `esperado:` previo: (a) `git show HEAD:docs/index.html > <TMP>/publicado.html` (comando en su tanda, autorización 3) y, con `--timeout=560`, `bash <TMP>/regiones.sh <TMP> <TMP>/publicado.html <TMP>/ref.html` → el esperado de 🔒1 desde T2 (el blob commiteado, no el disco); (b) `git cat-file -t HEAD:50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md` → `blob`; (c) `git show HEAD:30_procesamiento/32_agregar_territorial.R | md5sum | cut -c1-32` → `015fb5edca6240400968d1dd89a71fef`; (d) `git show HEAD:tests/test_cobertura_vacia.R | md5sum | cut -c1-32` → `092fa2320840f3c6401caec5360b1ad9`; (e) `git log --format=%s <hash_inicial>..HEAD` → los asuntos en orden inverso, unidos por ` / `: los `fix(auditoria)` que existan, el de T2 y el de T1. **Filas de texto:** la afirmación «el texto instalado es el auditado» se re-deriva por md5, pero «el texto instalado no contradice el resto del archivo ni sus reglas» se juzga releyendo el diff de cada archivo de T1 contra su blob de partida, archivo por archivo (`git diff --no-renames <hash_inicial> HEAD -- <ruta>`, una llamada por archivo; el del template puede leerse por tramos): la identidad de md5 no la reemplaza. Las demás filas del inventario se re-derivan con los comandos de los pasos 3 a 5 de esta fase. Si T2 no se commiteó, (a) se omite y se declara; si T1 no se commiteó, sus re-derivaciones dan el estado de `<H0>` y se declaran. Panel adversarial: no aplica (subagentes 0, por contrato).
3. **Invariantes 🔒:** el comando de cada uno (§4), PASA o FALLA con salida literal.
4. **Alcance global:** 🔒5; `bash <TMP>/arbol.sh` → `arbol 0`, o, si una tarea se congeló, `arbol <n>` con exactamente las rutas declaradas como `residuo:` (rama); cualquier otra ruta no commiteada, salvo el log, `<A>`, `.claude/settings.local.json` y los registros de la sesión 35, es hallazgo y no se limpia; y `md5sum <EXP>/50_encargo.md` igual a la forma completa que imprimió FASE 0 paso 6 (sus primeros 32 caracteres son `encargo_md5`), o BLOQUEA.
5. **Regresión completa:** `bash <TMP>/parse.sh` → `parse_ok`; y 🔒7 con sus tres mediciones (§4), con `esperado:` y `obtenido:` (si T2 no corrió, se declara no aplicable).
6. **Control positivo de la propia auditoría**, sobre copias en `<TMP>`, nunca sobre el árbol: (a) `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; (b) `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`; (c) `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 17`; (d) con `--timeout=560`, `bash <TMP>/regiones.sh <TMP> <TMP>/viejo.html <TMP>/ref.html` → la segunda calibración de 🔒1 (§4); (e) con `--timeout=560`, `bash <TMP>/alertas.sh <TMP> <TMP>/test_plantado.R` → la calibración de las alertas (§4); (f) con `--timeout=560`, `bash <TMP>/cobertura.sh <TMP> <TMP>/viejo` → la calibración de la cobertura vacía (§4). Rama: si T2 no llegó a su paso 2 o 3, los archivos que esos pasos crean no existen, y (d), (e) o (f) se declaran no aplicables (ADVIERTE), como el paso 5. Una auditoría que solo confirmó no auditó.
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
5. **Validación de la ficha:** primero `<MEDIR>` con `--comando='test -f ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R; echo "rc $?"'` → `rc 0`; luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=<LOG>; echo "rc $?"'` → `valida 50_documentacion/encargos/202612/20261211_pulido_motor / rc 0`. Código 1: se corrigen las claves desde el detalle y se valida otra vez (un reintento); si persiste, se declara en `## Cierre`. Script ausente o código 2: `ficha: no validada (<causa>)` en `## Cierre`.
6. **Privacidad del expediente:** `<MEDIR>` con `--comando='bash <TMP>/privacidad.sh 50_documentacion/encargos/202612/20261211_pulido_motor'` → `rut_codigo=1 raya=0 rutas_codigo=1`; y una lectura del log y de los anexos confirma que no traen filas de datos ni nombres de personas. Un RUT se reemplaza por un conteo o un hash antes del commit, y la sustitución se declara en `## Cierre`. Con `raya` distinta de 0, el log no se edita: se declara en `## Cierre` (ADVIERTE). Si un anexo propio da coincidencia de ruta, se reemplazan en él la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` con la herramienta de edición, se declara y se mide otra vez; si la coincidencia está en el log o persiste, se declara en `## Cierre`.
7. **Verificación del archivo** (exenta de pre-registro: sus valores esperados los fija esta regla, y una línea `esperado:` propia alteraría el conteo que mide; van como líneas `dato:`): `ls -l <LOG>` y `wc -l < <LOG>`; `head -1 <LOG>` = `---`; el archivo termina en salto de línea (`[ "$(tail -c 1 <LOG> | wc -l)" -eq 1 ] && echo fin_ok`, para que `wc -l` cuente bien); `grep -c '^### FASE' <LOG>` = 4 (FASE 0, 1, 2 y R; una tarea no ejecutada aporta igual su sección con `Estado: no ejecutada`); paridad: `grep -c '^esperado:'` más `grep -c '^- faltante: esperado de'` = `grep -c '^obtenido:'`; `grep -c '^## J' <LOG>` = 1 con el bloque relleno; y `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --revisar=<LOG>`, cuya línea va como `dato:`. Si un conteo difiere, lo faltante se anexa dentro de `## Cierre` como `- faltante: <FASE N o línea>` con su estado real (nunca como sección `###` después del cierre); el chequeo de secciones se da por cumplido cuando lo contado más esas líneas iguala lo esperado. Un `obtenido:` faltante se repone, en la línea siguiente a su `- faltante:`, como `obtenido: no_medible (faltante: <qué>)`; un `esperado:` faltante se declara con `- faltante: esperado de <qué>`. Las mediciones de este paso van en líneas `dato:`, nunca con `esperado:` ni `obtenido:`; las que se escriben en `## Cierre` después de medir llevan `(escrito después: FASE L)`, declarado. No se ajusta el conteo de otro modo. Cada `esperado:` hecho fuera de `medir.R` que este encargo no declaró como excepción (§0.4) es una fila de origen `ejecucion` del registro.
8. **Índice y commit, siempre:** `git add --` del log y de cada archivo de `<A>`; `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --escribir` **después** del `git add` del log; `git add -- 50_documentacion/encargos/50_indice_encargos.md` si `git status --porcelain --no-renames -- 50_documentacion/encargos/50_indice_encargos.md` no está vacío. Luego `git diff --cached --no-renames --name-only` (comando simple) igual a esa lista y `git commit -m "docs(log): pulido del motor (sesion 35)" -- <esa lista>`. Sin `esperado:`.
9. **Estado de cierre declarado:** hash del `docs(log)` (`git log -1 --format=%h`), en el reporte, nunca en el log. Luego `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>` para el bloque 80/20 del reporte (§10).

---

## 9. Plantillas del log (protocolo §4, v1.16)

### 9.1 Ficha (YAML al inicio del archivo)

```yaml
---
expediente: 50_documentacion/encargos/202612/20261211_pulido_motor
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

Título `# Log: pulido del motor (sesión 35)`; meta en una línea: «Regiones con nombre canónico, trayectoria por nivel, tope de la tabla de Alertas y paso 32 con cobertura vacía, resto del payload sin cambio (#24)»; fecha (la hora del paso 1); repo y rama (`main`); `EXPEDIENTE:` y `ORIGEN:`; ENTORNO (estación Windows, bash de Git para Windows, R 4.6 con biblioteca global, Node y npx, raíz del repositorio, lanzamiento con herdr en modo automático de permisos); `EJECUCIÓN:` y `ESTIMACIÓN:` copiadas de este encargo y la orquestación real de la sesión (`subagentes usados: 0, por contrato`); `AUDITORÍA DE REDACCIÓN:` copiada de este encargo; «FASE −1: no aplica (modo automático de permisos)»; la línea `- **Grafo:** T1 (código, decisiones y prueba); T2 (regeneración, verificación y commit del motor) requiere T1; FASE R y FASE L fuera del grafo`; «sin subagentes»; topes (3, 2, 1); «`<TMP>` y `<TMPW>`: medidos en FASE 0» (sin su valor).

### 9.3 Rótulos de cada sección `### FASE N`

Los títulos son literales: `### FASE 0: arranque, log, punto de retorno y calibraciones`, `### FASE 1: T1, código, decisiones y prueba`, `### FASE 2: T2, regeneración, verificación y commit del motor` y `### FASE R: auditoría y reparación`. Con el rótulo en la línea y «ninguno» cuando no hay: Estado; Commits; Cambios sustantivos; Verificación (las líneas `medir:`, `esperado:` y `obtenido:`); Alcance; Regresión; Subagentes («sin subagentes»); Bugs; Decisiones autónomas (con la alternativa descartada y su reversibilidad); Errores propios (`EP-NN`); Defectos del encargo (`DE-NN`: cita, qué ocurrió, qué debió decir, tipo); Fricciones de entorno (`FE-NN`, viñeta sangrada `  - <qué> → <cómo se sorteó o por qué congeló>`); Intervenciones humanas (viñetas sangradas `  - <hora> <qué>`); Desviaciones; Dudas (contexto, pregunta CERRADA, qué quedó bloqueado). Las líneas con prefijo `- duda: ` e `- intervencion: ` van solo en `## Cierre`.

### 9.4 `## Cierre` (FASE L)

Un punto por línea, con su número y su rótulo literal al comienzo:

1. Resumen:
2. Inventario de commits: (`git log <hash_inicial>..HEAD --oneline`, una línea por commit, rotulada con su fase)
3. Auditoría de FASE R: tabla (o referencia) con el veredicto.
4. Verificación de invariantes: debajo, una sola línea por invariante, `- 🔒N <nombre>: PASA` o `- 🔒N <nombre>: FALLA (<evidencia>)`, y `FALLA (no medido: <causa>)` para el que no se pudo medir.
5. Decisiones del titular registradas: las de §2 (#24 precisiones, regiones, tope, media 2016 y paso 32; pipeline a cargo de Claude Code) y las que tome durante la corrida.
6. Estado de cifras: payload idéntico fuera de los nombres de región y regiones canónicas (🔒1, con las líneas de `regiones.sh`); datos versionados intactos (🔒6); pruebas F1 a F4, spot-check, prueba de alertas y prueba de cobertura vacía (🔒7); M-DERIVA medida o no medida (rama de Babel). Sin nombres de establecimientos: se citan RBD y conteos (traspaso v34 §12).
7. Dudas y pendientes consolidados: una línea `- duda: ` por cada duda, con su pregunta cerrada intacta, más los BLOQUEA y los REPARA abiertos; y los pendientes para el traspaso: «revisión visual del titular en el sitio publicado, en escritorio y en iPhone: nombres de región con tilde en el selector y en la comparación, trayectoria de Educación Media sin 2016, tabla de Alertas y su botón «Mostrar 50 más» (con los datos de hoy Costa Central tiene menos de 50 alertas, así que el botón se verá con la base nacional), y el detalle de un establecimiento de media sin 2016»; «`tests/auditar_cifras_helpers.R` conserva un mapa de regiones sin tildes que no entra en ninguna comparación».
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
- Cifras críticas: <payload idéntico fuera de los nombres de región, con 16 regiones y 345 comunas con región canónica (evidencia: 🔒1) | alterado: cuál y por qué>; pruebas <verdes | cuál falló>; M-DERIVA <medida | no medida (rama de Babel)>.
- Decisiones autónomas de mayor riesgo: hasta 3, irreversibles primero, cada una con la alternativa descartada.
- Desviaciones respecto del encargo: <dónde lo ejecutado difiere de lo escrito | ninguna>.
- Calidad del encargo: <N> defectos (<tipos>); escapo_a: <capa o revisor por defecto> | ninguno.
- Dudas abiertas: <N>; las 3 más bloqueantes con su pregunta cerrada.
- Errores propios: <N> registrados; los que costaron más de un turno.
- Qué debe verificar el revisor por sí mismo: <como mínimo, `git show --stat` de T1 y T2 y el sitio local `docs/index.html`: el selector de regiones, la trayectoria de Educación Media y la pestaña Alertas>.
- No publicado / queda al usuario: sin push por contrato (lo publica el titular después de la evaluación); la revisión visual.
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración <hh:mm> (ficha; activa <min | no_medible>); compactaciones de contexto <n>.
```

Las tareas de «Estado por tarea» se separan con `;`. Una tarea congelada o no ejecutada se escribe `T2 no ejecutada (depende de T1)`, `T2 no ejecutada (rama de paquetes)` o `T1 congelada (<condición>)`.

---

## 10. Reporte final

- **Primera línea, sin excepción:** la salida literal de `ls -l <LOG>` y de `wc -l < <LOG>` y el hash del commit `docs(log)`.
- **Segundo bloque:** el bloque J copiado tal cual del log.
- Después: las líneas de `regiones.sh` de T2, la de `pruebas.sh`, la de `alertas.sh`, la de `cobertura.sh` y la de M-DERIVA, en una línea cada una; verificaciones con evidencia; pendientes; todo residuo con sus rutas; la carpeta temporal para que el titular la borre, en su forma de Windows (`<TMPW>`; el reporte no se versiona); todo comando que el reporte proponga al titular va en PowerShell, con `Set-Location -LiteralPath 'C:\GitHub\slep_categoria_desempeno'` y, si corre R, con `$env:RENV_ACTIVATE_PROJECT='FALSE'` y `Rscript --no-init-file` (D35-7); y «lo que falló o sorprendió; si nada, decirlo explícitamente».
- **Bloque 80/20, antes de la última línea:** la salida estándar, literal, de `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>`, corrida después del commit `docs(log)`. Claude Code no la redacta ni la edita. Si el indexador falta o sale con un código distinto de `0`, esa posición dice `bloque 80/20: no derivado (<causa>)`.
- **Última línea, literal y obligatoria** (la ruta, el hash y `<N>` se copian de la primera línea):

```text
→ Sesión redactora: lee completo `50_documentacion/encargos/202612/20261211_pulido_motor/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261211_pulido_motor/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
```

---

## 11. Exclusiones de la cadena (con su razón)

- **Push:** lo hace el titular después de leer la evaluación del log; con él, GitHub Pages publica el motor.
- **Base nacional 2026, archivos de la DEP y particulares subvencionados (#22):** se ingieren con la base nacional que la Agencia libera la semana del 2026-12-14, después de cotejar la DEP con ella (traspaso v34 §12). Este encargo solo deja probado el paso 32 con la lista vacía.
- **Recopilación del portal de los otros cinco SLEP (#23):** sin acción hasta la base nacional.
- **Documentación (#25):** contrato, suite, `gobernanza_datos.md` y D-S33-10, fuera de este encargo; el `README.md` solo suma la prueba nueva (también conserva una mención a Babel por CDN que ya no rige, para #25).
- **Último bloque de la ordenación del repositorio (#16, depende de #17) y deudas del kit:** la llamada a `bash` del inventario de versionado en Windows (#17), las reglas de encargos al kit (#26), PAT-14 al catálogo (#11) y `10_locale.R` desfasado en tres repositorios (#12); van a una sesión BIBLIOTECA.
- **Mapa de regiones de `tests/auditar_cifras_helpers.R`:** no entra en ninguna comparación (última decisión del redactor, §2).

---

## 12. Mensaje de lanzamiento

El titular lanza Claude Code con herdr en la raíz del repositorio (`C:\GitHub\slep_categoria_desempeno`), con el modelo `claude-opus-5-5`, el esfuerzo `high` y el modo automático de permisos (todo `Rscript` del encargo lleva `--no-init-file`, así que renv no se activa). El mensaje es:

```text
Ejecuta el encargo 50_documentacion/encargos/202612/20261211_pulido_motor/50_encargo.md.
Memoria automática de Claude Code: apagada.
Lanzado con herdr: modelo claude-opus-5-5, esfuerzo high, modo automático de permisos. Sin push.
```

---

## Anexo de auditoría de redacción
- Nivel: 3 (puntaje 5: C1, C2, C8; según puntaje)
- Rondas: 1 de 3 (ronda 1: conformidad y criterios, técnico, simulación; ronda 2: no corrió: sin BLOQUEA en la ronda 1)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, no_reejecutables 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: D35-1 precisiones de Alertas sin cambio, D35-2 regiones desde nombre_region, D35-3 tabla con 50 filas y «Mostrar 50 más», D35-4 ruta de #24 con el paso 32 incluido, D35-5 pipeline a cargo de Claude Code, D35-6 lanzamiento con herdr en modo automático, D35-7 sin atribución, sin Agencia y comandos en PowerShell; instrucciones del traspaso v34 §12
- Ronda 1: BLOQUEA 0, CORREGIR 10, MENOR 17
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 10
- Límite declarado: lo que no corre en el contenedor Linux de la sesión redactora se mide en la estación: la sonda de entorno con las claves de Windows y el valor de CLAUDE_CODE_EFFORT_LEVEL con herdr (H2), cygpath y la forma de Windows del temporal, la cadena Rscript y bash de Git para Windows de medir.R y de parse.sh, la conducta del clasificador del modo automático, la instalación de Babel desde el registro de npm (H5, con su rama), la regeneración del payload con R 4.6.2 (T2, 🔒1), la prueba de cobertura vacía con las rutas de tempdir() de Windows, y la validación de la ficha, el índice y el bloque 80/20 de FASE L sobre un log completo
- Condición de la sesión: completa

Hallazgos y correcciones de la ronda 1, por revisor. Conformidad, CORREGIR: faltaban las filas de trazabilidad de D35-7 (comandos en PowerShell) y de «citar los pendientes por su contenido» (agregadas, con su aplicación en §10 y §11); el botón dice «Mostrar N más» en el último tramo sin declararlo (decisión del redactor 6 y punto 3 de la decisión nueva); los greps de T2 paso 6 no tenían caso que dispare (calibración sobre el motor de `<H0>`, esperado 0); una premisa citaba el paso equivocado. MENOR: `parse.sh` sin caso plantado (declarado en la tabla); texto del grafo unificado; esperado de FASE R paso 2 (e) con los `fix(auditoria)`; autorización 8 con las ediciones de FASE L pasos 5 a 7; `mkdir` del expediente plantado autorizado; `git --no-optional-locks` en H3; insumos de `20_insumos/` declarados; afirmación de renv de §12 retirada; lectura B-P en una sola llamada (DP-02). Técnico, CORREGIR: el detalle del establecimiento también pierde 2016 en media (declarado en la decisión del redactor 3 y en la decisión nueva); la calibración de la cobertura vacía disparaba con cualquier error (línea `causa` en `cobertura.sh` y la prueba exige los seis parquet). MENOR: la prueba ya no deja objetos en el entorno global (`source(..., local = TRUE)`); la guarda de locale de la prueba con `here::here()`; el estado con filtro conserva el total; textos del botón; residuo de `40_salidas/` si T2 se congela después del pipeline. Simulación, CORREGIR: denegaciones antes del log y en FASE 0 sin rama (condición 9 ampliada); un `dato:` de `npm.txt` podía llevar la carpeta personal (solo el código de error); `CLAUDE_CODE_EFFORT_LEVEL` fijada por herdr detenía la sesión aunque valiera `high` (pieza `esfuerzo.sh`, con rama). MENOR: corrección de claves de la ficha autorizada; rama de `raya` en FASE L paso 6; forma de escritura del anexo de la cola del pipeline. Puntos de elección resueltos en el texto: denegación en FASE 0; reintento de npm; regresión de T1 sin repetir mediciones; lectura B-P en una llamada; anexo de la cola; re-derivaciones de FASE R; forma del md5 en FASE R paso 4; claves de la ficha en FASE L; `raya` en FASE L; esfuerzo fijado por herdr. Lo que cambia una decisión del titular se le informa en la entrega: la etiqueta del último tramo del botón y el detalle de media sin 2016.

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| condición 2 (árbol de las precondiciones) | `arbol_plantado.txt` | si (`arbol 2`) | si (`arbol 0` en el clon, tres revisores) |
| condición 3 (kit) | sin caso: comparación de blobs fijados | no aplica | si (blobs iguales por el puente y en el clon) |
| condición 4 (anclas, H4) | `anclas.sh` después del parche | si (cinco valores distintos) | si (10 valores de `<H0>` en el clon y por el puente) |
| condición 5 (piezas) | `extraer.sh` con una pieza inexistente | si (md5 del archivo vacío) | si (23 md5 iguales a §7, dos revisores) |
| condición 7 (`git apply --check`) | sin caso propio: código del comando | no aplica | si (`rc 0` en el clon, tres revisores) |
| H2 (`esfuerzo.sh`) | la variable fijada en `high` en el contenedor | si (`high`) | si (`ausente`) |
| T1 paso 3 (md5 instalados) | `anclas.sh` antes del parche | si (valores de `<H0>`) | si (columna «después (T1)», clon) |
| T1 paso 4 (`parse_ok`) | sin caso plantado: `parse()` de R sobre rutas fijas | no aplica | si (`parse_ok`, clon) |
| T1 paso 5 (M-DERIVA) | JSX de `<H0>` contra el template de T1 | si (`distintas 45`) | si (`distintas 0` en `<H0>` y después de T1) |
| T2 paso 3 (pipeline) | sin caso propio: código y pasos de `run_all()` | no aplica | si (`rc 0`, 4 pasos OK, 0 avisos, 16 regiones, clon) |
| T2 paso 6 (motor publicado) | los dos `grep` sobre el motor de `<H0>` | si (`0` y `0`) | si (`1` y `4` después del pipeline, clon) |
| 🔒1 regiones | referencia contra sí misma; motor de `053656f` contra la referencia | si (`canon 6`, `reg_canon 97`; `resto distinto`, `otros_campos distintos`) | si (`canon 16`, `reg_canon 345`, `resto identico`, clon) |
| 🔒2 segunda señal | `senal_plantado.jsx` con altura 8 | si (`senal 5`) | si (`senal 6` antes y después de T1) |
| 🔒3 atribución | `atrib_plantado.txt` | si (`atribucion 1`) | si (`atribucion 0` desde `829881e`, clon) |
| 🔒4 privacidad del staging | `staged_plantado.txt` armado con `printf` | si (`rut 1 atribucion 1`) | si (`rut 0 atribucion 0` en los tres commits, clon) |
| 🔒5 alcance | `alcance.sh ce65caa c5a1b16` | si (`fuera 17`) | si (`fuera 0` tras T1 y T2, clon) |
| 🔒6 datos | `git diff` entre `ce65caa` y `c5a1b16` | si (dos líneas) | si (vacío tras T1 y T2, clon) |
| 🔒7 alertas | copia de la prueba con un esperado alterado | si (`alertas_rc 1`, `Regla:`) | si (`alertas_rc 0`, clon) |
| 🔒7 cobertura vacía | la prueba con el paso 32 de `<H0>` | si (`cobertura_rc 1`, `causa 1`) | si (`cobertura_rc 0`, `causa 0`, clon) |
| 🔒7 pruebas del arnés | sin caso propio: arnés existente, calibrado por sus encargos de origen | no aplica | si (auditoría y spot-check en verde, clon) |
| chequeo de alcance de tarea | `arbol_plantado.txt` | si (`arbol 2`) | si (`arbol 0` tras cada commit, clon) |
| privacidad (FASE L paso 6) | expediente plantado con `printf` | si (`rut_codigo=0 raya=1 rutas_codigo=0`) | si (el esperado `1 0 1` sobre un log sin RUT ni rutas, como en los encargos de la sesión 34) |


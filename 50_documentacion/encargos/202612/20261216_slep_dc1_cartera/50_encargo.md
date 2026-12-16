# Encargo: SLEP con traspaso 2027 con la regla de cartera D-C1 (sesión 36)

> Patrón: `encargos_autonomos/encargo_autonomo_claude_code_v1.md` (v1.16) del
> kit `herramientas_dev`. Este encargo transcribe lo que Claude Code necesita del
> patrón (arranque, ficha, bloque J, FASE R, FASE L y reporte): no hace falta
> abrirlo. Léelo completo con la herramienta de lectura, en tramos de 200 líneas
> con `offset` y `limit`, hasta el anexo de auditoría, antes de la llamada de
> `mktemp` (§8.0 paso 1). Redactado por el asistente de análisis en la sesión 36
> (2026-12-16), sobre `main` en `128ecd9`, igual a `origin/main`. Corrige lo que instaló y publicó el encargo `50_documentacion/encargos/202612/20261216_slep_traspaso_2027_bis` (commits `6e99ae6` y `abb5e5a`): el año de traspaso pasa de `agno_traspaso_educ` al año de `agno_mes_traspaso_educ`, la regla de cartera D-C1, y el motor y la vista quedan con 9 SLEP 2027 en vez de 11. Toma de ese encargo, sin cambios, las sondas, el arnés y la secuencia.
> Destino: `50_documentacion/encargos/202612/20261216_slep_dc1_cartera/50_encargo.md`.

```text
EXPEDIENTE: 50_documentacion/encargos/202612/20261216_slep_dc1_cartera; ORIGEN: ninguno
EJECUCIÓN: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0
ESTIMACIÓN: sin base (n < 5)
AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 5: C1, C2, C8); anexo al final
```

---

## 0. Encabezado de contrato

- **Meta:** que el motor y la vista de trayectorias tengan los mismos SLEP con traspaso 2027 que `slep_simce_adecuado` y `slep_idps`, con la regla de cartera D-C1: el año de traspaso de cada comuna es el año de `agno_mes_traspaso_educ` del directorio de SLEP (la columna que registra las postergaciones), no `agno_traspaso_educ`. Con ella entran 9 SLEP y 48 comunas en vez de 11 y 54: Chacabuco y Los Viñedos postergaron su traspaso a 2028 y salen. Se instala el parche de §7 (paso 30 y la decisión del 2026-12-16 revisada), se regeneran el motor y la vista, y se verifica contra lo publicado antes de los SLEP 2027 (`cdec05a`, 36 SLEP) que las filas previas siguen idénticas, que las agregadas son solo de los 9 SLEP nuevos y que el conjunto de sus códigos tiene el md5 de los otros dos productos (`af0f5c2f0c6c7f2f3552cdde8e851c97`). El referente municipal de la vista cambia con la misma regla que el titular aceptó (D36-5). Dos commits de trabajo (código con su decisión; motor y vista regenerados), sin push: el titular publica los tres productos juntos (compuerta D-C1) (fuente: decisiones del titular de la sesión 36 y regla de cartera, §2; código redactado y simulado por la sesión redactora, §1).
- **Modo y disciplina:** modo autónomo, todo en este turno. Subagentes: **no se admiten** (`Subagentes: 0` en cada tarea; tampoco los que la herramienta lance por su cuenta para revisar su trabajo). Si la sesión quedó en `ultracode`, el encargo manda: 0 subagentes, y el encabezado del log lo declara.
- **Abreviaturas.** `<EXP>` es `50_documentacion/encargos/202612/20261216_slep_dc1_cartera`; `<A>` es `<EXP>/anexos`; `<LOG>` es `<EXP>/50_log.md`; `<KIT>` es `../herramientas_dev`, el kit, hermano del repositorio en la estación; `<TMP>` es la carpeta que crea `mktemp -d -p /tmp` en FASE 0 paso 1, en su forma de Git Bash (`/tmp/tmp.<sufijo>`), que es la que va en los comandos; `<TMPW>` es la misma carpeta en la forma que imprime `cygpath -m`, la que usan las herramientas de lectura, escritura y edición; `<H0>` es `128ecd9`, el `HEAD` de partida. `<TMPW>` lleva la carpeta personal del titular: **nunca** se escribe en el log ni en `<A>`.
- **MEDIR.** Toda medición con valor esperado, desde que existe el log (FASE 0 paso 4), corre con
  `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --log=<LOG> --esperado='<esperado>' --comando='<comando>'`,
  que escribe `medir:`, `esperado:` y `obtenido:` en ese orden, corre el comando con el bash de Git para Windows desde la raíz y devuelve su código (forma `<MEDIR>`). Las corridas largas (pipeline, pruebas, verificación del payload) agregan `--timeout=560`, y la herramienta de shell se llama con un plazo de 600000 ms. Ningún `--comando` de este encargo lleva comillas dobles internas con `|` o `^`.
- **Un esperado literal por medición, de 20 líneas o menos.** `medir.R` manda a un anexo toda salida de más de 20 líneas y entonces su `obtenido:` no puede coincidir: ninguna medición de este encargo con esperado literal pasa de 20 líneas.
- **Esperado literal, sin alternativas.** Cada `esperado:` es una sola salida literal. Donde el encargo prevé otra salida legítima, la nombra junto a la medición como **rama**: el ejecutor no reescribe el esperado; deja el `obtenido:` como salió, anota en un `dato:` qué rama aplica y sigue la regla de la rama.

### 0.1 Contrato de entorno

1. **ENTORNO:** Claude Code en la estación Windows del titular (`estacion_windows`), con la herramienta de shell en el bash de Git para Windows, lanzado por el titular con herdr, con el directorio de trabajo en la raíz del repositorio `slep_categoria_desempeno` (se comprueba en FASE 0 paso 1), el modelo y el esfuerzo de `EJECUCIÓN:` y el **modo automático de permisos** (§12). R es 4.5.2 con la **biblioteca global** del usuario (decisión D36-6): todo `Rscript` de este encargo lleva `--no-init-file` (el `.Rprofile` del repositorio activa renv, cuya biblioteca no está restaurada en esta estación). **Presencia del titular:** lanza y queda disponible; el modo automático de permisos cubre los diálogos, por eso no hay FASE −1. **Red:** ninguna. Sin `git fetch` y sin push. Todo bloque de más de una línea va en un `.sh` de §7; `bash -c '...'` queda para un comando de una línea; nunca un heredoc. **Archivos que escribe la herramienta de escritura en Windows:** pueden salir con CRLF; por eso todo archivo que se instala en el repositorio llega por el parche de §7 (extraído con `extraer.sh`, con LF) y se verifica por md5.
2. **INSUMOS:** este archivo; el repositorio en `<H0>`; los auxiliares versionados `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` y `20_insumos/auxiliares/directorio_oficial_ee_publico.csv` (md5 en §3), que lee el paso 30 (y `conjunto.sh` lee `40_salidas/intermedios/sleps_chile.parquet`); los parquet intermedios de `40_salidas/intermedios/` (ignorados), que el pipeline reescribe en T2; los demás insumos de `20_insumos/` que lee `run_all()`, sin cambio; las piezas de §7, extraídas de este encargo en FASE 0 paso 5; del kit, `encargos_autonomos/medir.R`, `encargos_autonomos/sonda_entorno.R`, `encargos_autonomos/98_indexar_encargos.R` y `plantillas/10_locale.R` (este último lo ejecutan `medir.R` y `sonda_entorno.R` por su cuenta), con sus blobs fijados en H3 (§3). Nada más.
3. **POSICIÓN:** todo comando se escribe desde la raíz del repositorio, sin `cd` (las variables de shell no persisten entre llamadas; las rutas de `<TMP>` se escriben completas con su valor). Toda variable de entorno de la que dependa una compuerta se mide dentro de R. Las horas se miden con `date -Iseconds`. Todo `git status` y `git diff` lleva `--no-renames`.
4. **EXPEDIENTE:** `<EXP>`. El log es `<LOG>`; las salidas largas van a `<A>`. El log y `<A>` están en el ALCANCE de toda tarea; `<EXP>/50_encargo.md` no está en el de ninguna (se commitea en FASE 0 y no se edita).
5. **ALCANCE:** por tarea, en §5. Lo no listado no se toca.
6. **PRUEBAS:** el arnés del proyecto: `tests/auditar_cifras.R` (familias F1 a F4, caché contra recálculo) y `tests/spot_check_publicado.R` (celdas ancla del HTML publicado), los dos con `bash <TMP>/pruebas.sh <TMP>` → `auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===`; `tests/test_alertas.R`, con `bash <TMP>/alertas.sh <TMP>` → `alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===`; `tests/test_cobertura_vacia.R`, con `bash <TMP>/cobertura.sh <TMP>` → `cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===`; y `tests/test_trayectorias.R`, con `bash <TMP>/tray.sh <TMP>` → `tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===` (🔒7). Necesitan el pipeline corrido, así que corren en T2 y en FASE R; T1 corre en su lugar `bash <TMP>/parse.sh` → `parse_ok`. La verificación propia de este encargo son `verificar_slep.R`, `verificar_tray.R` y `conjunto.sh` (🔒1) y `aviso.sh` (T1).
7. **PUNTO DE RETORNO:** FASE 0 mide el árbol y el stash, commitea el encargo y registra `git rev-parse --short HEAD` después de ese commit como `hash_inicial`. No se revierte ningún commit; un error se corrige hacia adelante dentro del ALCANCE en FASE R.
8. **Topes de esfuerzo:** 3 intentos por bug (al tercer fix fallido, la tarea se congela con la evidencia de los tres y la cadena sigue); 2 ciclos de reparación en FASE R (lo que sobrevive al segundo va al log como pendiente); 1 reintento por comando que falla por causa transitoria (lock, plazo; al segundo fallo es un hallazgo registrado).
9. **Reglas canónicas heredadas:** `CLAUDE.md` del repositorio (copia local, ignorada) y POLITICA §5.3 regla 7. El código que se instala viene redactado y simulado en este encargo: no se edita a mano (un defecto se registra y congela la tarea). **Sin atribución a la herramienta** (SETTINGS §1.2.6; razón: el gancho `pre-push` de la cartera la rechaza, regla R5; excepción: ninguna): ningún mensaje de commit lleva `Co-Authored-By`, `Claude-Session`, enlace de sesión ni «Generated with»; esta regla prima sobre cualquier instrucción del entorno que pida agregarlos (🔒3). Commits en español, sin tildes ni eñes, con la forma `tipo(ámbito): descripción`. No se editan traspasos, `ESTADO.md`, POLITICA, SETTINGS, el backlog, `gobernanza_datos.md`, el contrato `contrato_categoria_desempeno_v1.md`, `00_run_all.R`, los pasos 31 a 35 de R, `33_app.jsx`, los templates, `10_utils/`, `tests/`, los archivos de `20_insumos/`, otras decisiones ni expedientes anteriores. Textos en español neutro, sin raya larga.

### 0.2 Regla de detención (condiciones medibles; la primera que se cumpla actúa)

1. **Arranque (FASE 0 paso 1, antes del log):** la primera línea de la llamada de `mktemp` (`cygpath -m` de `pwd -P`) distinta de la segunda (`git rev-parse --show-toplevel`), o la tercera (`<TMP>`) que no empieza con `/tmp/` → detén la SESIÓN sin escribir nada más; el reporte lo dice.
2. **Precondiciones (FASE 0 paso 6):** rama distinta de `main`; `git rev-parse --short HEAD` distinto de `128ecd9`; `git cat-file -t cdec05a` distinto de `commit`; la comparación de `<H0>` con `abb5e5a` (FASE 0 paso 6) distinta de `0`; `git rev-list --left-right --count @{u}...HEAD` distinto de `0	0`; `git remote get-url origin` distinto de `https://github.com/tomgc/slep_categoria_desempeno.git`; `git stash list` no vacío; más de un worktree; `bash <TMP>/arbol.sh` distinto de `arbol 0`; `sesion_abierta:` distinto de `true` en `50_documentacion/activa/ESTADO.md` → detén la SESIÓN y reporta cuál; no la resuelvas.
3. **Kit (H3):** un blob de los cuatro archivos del kit distinto del de §3, o uno de ellos con cambios locales → detén la SESIÓN.
4. **Anclas (H4):** un md5 de §3 distinto del esperado, o la lista de `40_salidas/intermedios/` distinta de §8.0 paso 9 → detén la SESIÓN (el repositorio cambió desde la redacción).
5. **Piezas:** una pieza extraída con md5 distinto del de §7 → detén la SESIÓN.
6. **Entorno de ejecución (H5):** `paquetes FALSE` → T2 queda no ejecutada (rama de paquetes: el pipeline y las pruebas no corren sin los paquetes, y este encargo no instala paquetes); T1 sigue.
7. **Parche:** `git apply --check` del parche con código distinto de 0 → congela T1 y T2 queda no ejecutada (no se aplica a mano ni por otra vía).
8. **Invariante:** un 🔒 en FALLA al cierre de una fase → congela la tarea de esa fase y sus descendientes; si se midió después del commit, la tarea queda congelada con su commit (no se revierte) y sus archivos modificados se anotan como `residuo:`.
9. **Denegación:** un comando autorizado rechazado (por el titular o por el clasificador del modo automático) → en una tarea, congela la tarea en curso y sus descendientes, con la cita literal en la sección de la fase; antes del log (FASE 0 pasos 1 a 3), detén la SESIÓN como en la condición 1; en FASE 0, la condición 12; en FASE R y FASE L, se registra como duda y la fase sigue. Nunca se reintenta por otra vía.
10. **md5 del encargo:** `md5sum <EXP>/50_encargo.md` distinto de `encargo_md5` al cerrar una fase → congela esa tarea y sus descendientes.
11. **Sesión detenida con el log ya creado:** la tarea en curso queda congelada; las tareas sin ejecutar abren igual su sección con `Estado: no ejecutada (sesión detenida: condición N)`. FASE R se omite y el bloque J lo declara como `omitida: condición N` (también en `fase_r.veredicto`). FASE L corre siempre, y su paso 7 espera las secciones que existan más una línea `- faltante: FASE R (omitida: condición N)`. Si la sesión se detuvo antes del commit `docs(encargo)`, FASE L corre los pasos 1 a 7 y no hace commit: el log queda sin seguimiento y se declara en el reporte; lo que necesita `hash_inicial` se anota `no_medible`.
12. **Residual:** cualquier estado, conteo o resultado no enumerado en este encargo → congela ESTA tarea, regístrala como duda (contexto en una línea, pregunta CERRADA, qué quedó bloqueado) y sigue con la próxima tarea independiente. Fuera de una tarea: en FASE 0, detén la SESIÓN; en FASE R y FASE L, se registra como duda y la fase sigue. **Residuo de una tarea congelada:** sus archivos sin commitear se dejan como están, se anotan como `residuo:` y no se limpian.

### 0.3 Autorizaciones (lista cerrada)

1. `mktemp -d -p /tmp` (una vez, FASE 0 paso 1); `mkdir -p <A>`; las copias del bloque de constantes que escribe `aviso.sh` en `<TMP>`; el testigo de FASE 0 paso 3; extraer las piezas de este encargo con el `sed` de FASE 0 paso 5 y con `bash <TMP>/extraer.sh`, hacia `<TMP>` y `<A>`; escribir con la herramienta de escritura en `<TMPW>` los archivos plantados de H6 (`atrib_plantado.txt`, `arbol_plantado.txt`) y con los `printf`, el `sed` y el `mkdir` de H6 `staged_plantado.txt`, `senal_plantado.jsx` y el expediente plantado de `privacidad.sh` (`<TMP>/priv`); con el `sed` de T2 paso 2, `<TMP>/tray_plantado.html`; y con el `cp` de T2 paso 1, `<TMP>/sleps_previo.parquet` (copia del intermedio de `<H0>`).
2. Correr con `bash` las piezas `.sh` de `<TMP>`, y con `Rscript --no-init-file` las dos piezas `.R` de `<TMP>` (por medio de `slep.sh`, `trayv.sh` y `parse.sh`), el `Rscript --no-init-file -e` de solo lectura de `conjunto.sh` y las copias del bloque de constantes (por medio de `aviso.sh`), los cuatro archivos del kit nombrados en §0.1 punto 2 (`98_indexar_encargos.R` con `--validar=<LOG>`, `--escribir` y `--resumen=<LOG>`), `00_run_all.R` (por medio de `pipeline.sh`, T2) y las cinco pruebas de `tests/` que corren `pruebas.sh`, `alertas.sh`, `cobertura.sh` y `tray.sh` (T2 y FASE R). Son lo único fuera del repositorio y de `<TMP>` que se lee o se corre; `git -C ../herramientas_dev hash-object` y `git --no-optional-locks -C ../herramientas_dev status` (H3) solo leen. `test_cobertura_vacia.R` escribe y borra su propia copia en el temporal de R (`tempdir()`).
3. `git show <ref>:<ruta> > <TMP>/<archivo>` de exactamente siete casos: `cdec05a:docs/index.html` a `<TMP>/ref.html`, `053656f:docs/index.html` a `<TMP>/viejo.html`, `cdec05a:docs/trayectorias.html` a `<TMP>/tray_ref.html`, `<hash_inicial>:docs/index.html` a `<TMP>/previo.html` y `<hash_inicial>:docs/trayectorias.html` a `<TMP>/tray_previo.html` (T2 paso 1); y `HEAD:docs/index.html` a `<TMP>/publicado.html` y `HEAD:docs/trayectorias.html` a `<TMP>/tray_publicado.html` (FASE R paso 2). Además, `cp 40_salidas/intermedios/sleps_chile.parquet <TMP>/sleps_previo.parquet` (T2 paso 1, antes del pipeline).
4. En T1: `git apply <TMP>/slep.patch`, solo después de `git apply --check` con código 0.
5. En T2 y en FASE R: `bash <TMP>/pipeline.sh <TMP>` (solo T2), que corre `run_all()` (pasos 30 a 33 y 35): reescribe los parquet ignorados de `40_salidas/`, `40_salidas/motor_categoria.html` y `40_salidas/trayectorias.html` (ignorados), `docs/index.html` y `docs/trayectorias.html`; `bash <TMP>/pruebas.sh <TMP>`, que escribe los reportes ignorados de `tests/reportes/`; y `bash <TMP>/alertas.sh`, `bash <TMP>/cobertura.sh`, `bash <TMP>/tray.sh`, `bash <TMP>/slep.sh`, `bash <TMP>/trayv.sh` y `bash <TMP>/conjunto.sh` con sus argumentos de §4, que no escriben en el repositorio.
6. Todo commit con la forma de §6.2, en `main`: `docs(encargo)` (FASE 0), uno por T1 y T2, los `fix(auditoria)` de FASE R y el `docs(log)` de FASE L.
7. Crear el log con la herramienta de escritura; anexarle líneas con la herramienta de edición o con `medir.R`; reemplazar con la herramienta de edición las claves `null` de la ficha y la línea `(lo rellena FASE L)` del bloque J. Ninguna otra edición de texto ya escrito, salvo las de rama: corregir en FASE L pasos 5 y 7 las claves de la ficha que el validador lista o que cambie una fila nueva del registro, declarándolo en `## Cierre`; reemplazar un RUT por un conteo o un hash en FASE L paso 6; y reemplazar la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` en un anexo propio en FASE L paso 6. Además: escribir `<A>/50_r_inventario.txt` (FASE R paso 1) y, con la herramienta de escritura, los anexos que cada fase ordena (el de la cola del pipeline, T2 paso 3, después de leer `<TMPW>/run_all.txt` con la herramienta de lectura).

**Nada más.** Cada prohibición, con su razón y su excepción:

- ningún `rm`, `rmdir`, `unlink` ni `git rm`, tampoco dentro de `bash -c` ni de un `.sh` (razón: nada se borra; excepción: ninguna; el `unlink()` interno de `test_cobertura_vacia.R` sobre su copia en `tempdir()` es parte de la prueba instalada); `<TMP>` queda al terminar y el reporte lista su ruta para que el titular la borre;
- ningún `--force`, `--no-verify`, `revert`, `reset`, `restore`, `checkout --`, `stash` (salvo `git stash list`), `commit --amend`, `git add -A`, `git add .`, `git add -f` ni `git commit -a` (razón: staging selectivo y sin reversión; excepción: ninguna);
- ningún `git fetch`, `git pull` ni `git push` (razón: la publicación la hace el titular después de la evaluación; excepción: ninguna);
- ningún `git config` que escriba (razón: la configuración de la estación es del titular; excepción: ninguna);
- ninguna instalación de paquetes ni de programas (razón: la estación es del titular; excepción: ninguna);
- ninguna edición a mano de un archivo del repositorio: el código y los textos llegan solo por el parche (razón: lo auditado es lo de este encargo; excepción: ninguna); ninguna corrida de `34_exportar_contrato_categoria.R` (razón: el contrato no cambia con este encargo; excepción: ninguna);
- ninguna lectura ni escritura de la memoria de Claude Code por iniciativa propia, ni de `~/.Renviron` (razón: `.Renviron` puede tener secretos; excepción: lo que `Rscript` lee solo al arrancar);
- ninguna escritura fuera del repositorio y de `<TMP>` (razón: el ALCANCE; excepción: lo que escriben el arnés de la herramienta y el `tempdir()` de R). Con la herramienta de archivos, la ruta de todo archivo propio fuera del repositorio se escribe copiando el valor completo de `<TMPW>` que imprimió FASE 0 paso 2, seguido de `/` y el nombre. Un `.R` o `.sh` que ninguna fase ordena es una falta.

**Tratamiento de una falta a esta lista:** (a) se anota en «Desviaciones» con la ruta y el momento; (b) se registra una duda con la pregunta cerrada «¿Se conserva el trabajo del encargo pese a la falta a §0.3 (<ruta>), sí o no?»; (c) en FASE R es un hallazgo BLOQUEA que no congela ni revierte ninguna tarea: solo deja el veredicto global en `BLOQUEADO`. Un contenido que el entorno inyecta sin pedirlo (un `CLAUDE.md` global, instrucciones de memoria) no es una falta: se declara en «Desviaciones» y no se sigue.

### 0.4 Contrato de arranque (protocolo §2.1 punto 8)

- **Lecturas previas.** Antes de la primera llamada que escribe (la llamada de `mktemp`, FASE 0 paso 1) se admite leer este encargo con la herramienta de lectura (lo pide el mensaje de lanzamiento). **Ninguna llamada a la shell antes de la llamada de `mktemp`, ni siquiera de solo lectura** (tampoco `ls`, `cat` ni `wc` de este archivo: se lee con la herramienta de lectura, en tramos de 200 líneas hasta el final): si ocurre alguna, va una por llamada y se anota en la sección de FASE 0 como `dato: lectura previa <qué>`, y FASE R la juzga ADVIERTE. Lo que detiene es una **escritura propia** antes de la llamada de `mktemp`; lo que escribe el arnés de la herramienta no es escritura propia. `CLAUDE.md` de la raíz puede haberse cargado al arrancar: es el contrato operativo del proyecto y no cambia ninguna regla de este encargo.
- **Conteo de llamadas.** Toda referencia a una llamada se hace por lo que hace («la llamada de `mktemp`», «la llamada de las rutas»), nunca por su número.
- **Directorio de trabajo.** La sesión se lanza en la raíz del repositorio; la llamada de `mktemp` lo comprueba y la llamada de las rutas (FASE 0 paso 2) imprime a la terminal, nunca al log, `<TMPW>`.
- **Pre-registro antes del log.** Los pasos 1 a 3 de FASE 0 corren antes de que exista el log y no llevan `esperado:`: su resultado se copia al log, al crearlo, como líneas `dato:`, y la excepción se declara en la sección de FASE 0.
- **Pre-registro con el log abierto.** Desde FASE 0 paso 4, toda medición con valor esperado corre con `<MEDIR>`. Lo que `medir.R` no puede correr en este encargo son los commits, el `git apply` y la primera medición de H3 (segunda excepción, abajo). Un commit lleva su `esperado:` en una **edición del log distinta y anterior a la llamada que corre el comando**, nunca en la misma tanda. La forma: la edición escribe `comando: <el git commit literal>` y `esperado: [main <hash>] <asunto>` (con el texto `<hash>`), y el `obtenido:` se anexa después con la marca `(escrito después: <fase>)`; `medir.R --revisar` los cuenta como `sin_medir`, y es la excepción declarada de este encargo; la segunda excepción, con la misma forma y la marca `(escrito después: FASE 0)`, es la primera medición de H3 en FASE 0 paso 4, que verifica `medir.R` antes de usarlo. El `git apply` (sin `--check`) no lleva `esperado:`: su efecto lo mide el `<MEDIR>` de `anclas.sh` que lo sigue.
- **Una llamada por tanda, siempre.** Los encargos de las sesiones 34 y 35 juntaron llamadas dependientes en una misma tanda (EP-01 y EP-03 de `20261211_trayectorias`, EP-02 de `20261211_pulido_motor`), y `20261216_slep_traspaso_2027_bis` leyó el encargo en una sola llamada (EP-01), editó el log tres veces en una tanda (EP-02) y corrió un `<MEDIR>` junto con otras llamadas (EP-04). Aquí: **un `<MEDIR>` por tanda y nada más en esa tanda**; ninguna edición del log en la tanda de un `<MEDIR>`; la edición con el esperado de un commit, el commit y la edición de su `obtenido:` van en tres tandas sucesivas; un comando de escritura en `<TMP>` (un `sed`, un `git show`) va en su propia tanda, antes del `<MEDIR>` que lo usa. Antes de cada edición del log, la herramienta de lectura lo vuelve a leer desde un `offset` que cubra el final, y la edición se ancla en las últimas líneas del archivo.
- **Testigo de permisos.** La primera escritura con la herramienta de archivos es `<TMPW>/00_testigo.txt` (FASE 0 paso 3), escrito, leído y editado con las herramientas. Si el modo de permisos escribe `.claude/settings.local.json` en la raíz, es escritura del arnés: la ignora el `.gitignore` común y `arbol.sh` la filtra; no se commitea y se declara en «Desviaciones».
- **Esperas.** Ninguna espera suelta.
- **Memoria y búsquedas.** El titular lanza con la memoria automática de Claude Code apagada y lo confirma con la línea literal «Memoria automática de Claude Code: apagada.» (FASE 0 paso 6 la anota). Las búsquedas en el repositorio van por `git ls-files` o `git grep`, no por las herramientas de búsqueda propias de la herramienta.
- **Shell de la herramienta.** Es el bash de Git para Windows: los argumentos con forma de ruta POSIX (`/tmp/...`) que reciben programas nativos (`Rscript`, `git`) los convierte la shell a la forma de Windows; por eso los comandos usan `<TMP>` y las herramientas de archivos `<TMPW>`. Un código de salida se mide dentro del comando (`echo "rc $?"`). `grep -c` imprime `0` con código `1` sin coincidencias, y ese código no es falla.
- **Permisos.** El titular lanza en modo automático de permisos (§12). En `## Cierre` va una sola línea fija, `- intervencion: <hora al cerrar FASE 0> modo automático de permisos (titular disponible; conteo de aprobaciones no observable)`, más una `- intervencion: <hora> denegación <qué>` por cada denegación (del titular o del clasificador) y una `- intervencion: <hora> decisión <id>` por cada decisión que el titular tome durante la corrida.
- **Contradicción con una decisión de la sesión.** Las reglas de este encargo se cotejaron con las decisiones del titular de la sesión 36, con la regla de cartera D-C1 y con las instrucciones vigentes del traspaso v35 (§2).

### 0.5 Conducta del modelo (protocolo §2.14)

(a) **Bloque «Finishing work»**, citado literal y en inglés, como lo transcribe el protocolo §2.14. Desde la línea que es exactamente `# Finishing work` hasta la anterior al cierre del bloque, su md5 es `fcfb2c6fc505e520484c2df218cb03ef`, igual en el protocolo y en este encargo (fuente: `awk` y `md5sum` sobre el protocolo v1.16 del kit en `70c054e`, sesión redactora):

```text
# Finishing work
Please avoid stopping while you still owe work the user asked for. Be persistent and do not stop unless needed.

While status notes are welcome, as is clarifying with the user on open decisions, carry on with work that does not depend on the user's answer without unnecessary stops.

If you notice yourself inviting the user to redirect you or offering to wait, instead proceed on the next part of the task. You may meet ordinary obstacles like errors, timeouts, locked files, empty results or failing tools. Diagnose them first, and when they are not real blockers, work through them with the access you have (wait and retry, fix the request, use another tool or source) rather than stopping unnecessarily.

If someone clearly decided something is a hard blocker, such as a file marked not to be touched, access that was intentionally withheld, or a safety guardrail, leave it alone, say plainly what you found, and look for another safe way to finish the task. Stopping before the task is complete is very rarely merited, as in when the task can't move forward without user input, or where the blocker is deliberate and should not be worked past. This does not override the need for confirmation on risky or destructive actions.
```

(b) **Pasos que no requieren aprobación:** los de §0.3 puntos 1 a 7; ninguno es destructivo (el parche modifica dos archivos versionados, recuperables desde `<hash_inicial>`; el pipeline reescribe salidas reproducibles). Reintento admitido solo en lo que es seguro repetir: un comando de lectura, el pipeline y las pruebas (una vez, por plazo) y un `git` que falló por lock (un reintento sin cambios); nunca un commit ni un `git apply` (una segunda corrida es duda). **Cautelas:** este encargo no retira ninguna; Claude Code nunca omite una cautela escrita.

**Precedencia.** Este encargo prima sobre las instrucciones globales de Claude Code en: el push (ninguno); agrupar lecturas o llamadas (antes de la llamada de `mktemp`, ninguna con la shell; en las fases, una llamada por tanda); «fallo dentro de un bloque» (se congela la tarea y se sigue, §0.2); y la atribución en los commits (ninguna, §0.1 punto 9).

(c) **Sin pedir el razonamiento:** el log registra comandos, salidas y decisiones con su alternativa descartada y su reversibilidad.

(d) **Propiedad del código y cambios quirúrgicos:** el código del repositorio es del titular; se instala el parche de §7, se regeneran el motor y la vista y nada más. Lo que la ejecución encuentre fuera de eso (un defecto del código instalado incluido) va como duda o pendiente, nunca como corrección a mano.

(e) **Bloqueos deliberados:** la regla de detención (§0.2), los 🔒 (§4), la lista cerrada (§0.3), una denegación de permisos, el rechazo de un gancho, `POLITICA_PROYECTO.md` §6, el contrato de arranque (§0.4), los topes de esfuerzo y un rechazo del clasificador de seguridad. Ante ellos, la «otra vía segura» es congelar la tarea y seguir con la próxima independiente; nunca otra herramienta ni otra forma del comando. El turno termina después de FASE L y del reporte (§10).

(f) **Después de una compactación de contexto:** antes del siguiente comando, la sesión relee §0.2, §0.4 y la sección de la fase en curso, y toma `hash_inicial`, `<TMP>`, `<TMPW>` y los esperados ya fijados del log, nunca de la memoria; la compactación se anota en la sección de la fase y en el punto 13 de `## Cierre`.

---

## 1. Estado de partida (premisas marcadas)

(fuente: lo que sigue.) Salvo que se diga otra, son comandos de la sesión redactora (2026-12-16) sobre la carpeta del repositorio en la estación, leída por el puente de la aplicación de escritorio en solo lectura, y sobre una réplica del repositorio en el contenedor de la sesión redactora (Linux, R 4.3.3, con el kit en `70c054e`) cuyo `HEAD` tiene el paso 30 y la decisión con los md5 de `<H0>` (§3). Todas son hipótesis en el entorno de Claude Code y se miden en FASE 0 o en la tarea que las usa.

- `main` = `origin/main` = `128ecd9` (`docs(encargo): evaluacion slep traspaso 2027 bis`), sin stash, con un worktree y `sesion_abierta: true` en `ESTADO.md`; el remoto `origin` es `https://github.com/tomgc/slep_categoria_desempeno.git` (fuente: `git log`, `git status --porcelain` y `git rev-list --left-right --count @{u}...HEAD` → `0 0` por el puente, después del push del titular; se mide en FASE 0 paso 6). El push publicó `6e99ae6` y `abb5e5a` con 11 SLEP 2027: es lo que este encargo corrige.
- Fuera del expediente, el árbol trae una sola ruta sin seguimiento, el registro de errores de la sesión 36 (`?? 50_documentacion/andamios/20261216_errores_asistente_sesion36.md`), que `arbol.sh` filtra junto con un posible `20261216_pendientes_sesion36.md` (fuente: `git status --porcelain` por el puente). Cualquier otra ruta aplica la condición 2.
- `40_salidas/intermedios/` tiene los seis parquet del pipeline, ignorados, escritos por la corrida de `abb5e5a`: `sleps_chile.parquet` trae 11 SLEP 2027 con md5 de conjunto `0ebf62fced09335ace4b908b414ea73e` (fuente: `ls` por el puente; el parquet de la estación leído en el contenedor con la forma de `conjunto.sh`; se mide en H4 y en T2 paso 2). El pipeline de T2 los reescribe.
- R es el 4.5.2 con la biblioteca global, como en `20261216_slep_traspaso_2027_bis`, que corrió con él completo (D36-6; fuente: su log, H2 y H5). `run_all()` emitió allí un aviso, `package 'fs' was built under R version 4.5.3` (fuente: su log, FE-01): T2 paso 3 lo espera.
- `cdec05a` es el commit `docs(encargo): slep con traspaso 2027, reemision (sesion 36)`, el `hash_inicial` de `20261216_slep_traspaso_2027_bis`; su `docs/index.html` y su `docs/trayectorias.html` son lo publicado antes de los SLEP 2027 (36 SLEP), con md5 `2410437ac194aad37b0284fccd4f5788` y `493a43975617c9c7b7cc58a653a06e0b` (fuente: `git log -1 --format="%h %s" cdec05a`, `git cat-file -t cdec05a` → `commit` y `git show cdec05a:<ruta> | md5sum` por el puente; se mide en FASE 0 paso 6 y en T2 paso 1). La réplica no lo tiene: sus referencias salieron de `91df54d`, con los mismos dos md5.
- `<H0>` difiere de `abb5e5a`, el `deploy(motor)` de los 11 SLEP, solo en el expediente de `20261216_slep_traspaso_2027_bis` (log, anexos y evaluación) y en `50_documentacion/encargos/50_indice_encargos.md` (fuente: `git diff --name-only abb5e5a HEAD` por el puente; se mide en FASE 0 paso 6).
- Hoy el paso 30 toma el año de traspaso de `agno_traspaso_educ` (fuente: `30_procesamiento/30_construir_auxiliares.R` en `<H0>`, líneas 276 y 288). La regla de cartera D-C1 toma el año de `agno_mes_traspaso_educ`, como `slep_simce_adecuado` (`30_construir_auxiliares.R`, línea 296) y `slep_idps` (`33_construir_catalogos.R`, línea 138) (fuente: `grep` por el puente; el documento de la regla está en el Project del titular, `claude/decision_cartera_slep_traspaso.md`).
- Con `agno_traspaso_educ`, el directorio de SLEP trae 11 SLEP y 54 comunas con traspaso 2027; con el año de `agno_mes_traspaso_educ`, 9 SLEP y 48 comunas: Chacabuco y Los Viñedos (`2028-1`, tres comunas cada uno) salen, y Del Litoral entra con sus seis comunas de `2027-7` (Santo Domingo trae `2035-1`, el marcador de postergación sin fecha). Ninguna celda de `agno_mes_traspaso_educ` da un año no numérico. En el directorio oficial 2025 esas 48 comunas tienen 720 establecimientos en funcionamiento y con matrícula, con `COD_DEPE` 1 o 2 (fuente: lectura de los dos auxiliares en el contenedor; se mide en T2 por 🔒1, `nuevos 9` y `rbd nuevos 720`).
- Con la regla D-C1, ningún SLEP queda con comunas de dos años dentro de la ventana para `ANIO_EN_CURSO` de 2026 a 2030 (fuente: conteo por SLEP de los años distintos en la ventana, en el contenedor). Por eso la decisión revisada deja la regla para SLEP con comunas de años distintos como condición general, sin nombrar SLEP.
- El parche de §7 lo redactó y lo simuló la sesión redactora sobre la réplica, siguiendo la secuencia de este encargo: `git apply` limpio; los 8 md5 de §3 «después (T1)»; `parse_ok`; `aviso.sh` con 0, 1 y la detención; `run_all()` con código 0, 5 pasos OK y 0 avisos (el contenedor no emite el aviso de `fs`); `verificar_slep.R`, `verificar_tray.R` y `conjunto.sh` → los esperados de 🔒1; auditoría F1 a F4 en verde, spot-check con 8 celdas de presencia y 2 de ausencia, prueba de alertas, prueba de cobertura vacía y prueba de trayectorias (45 SLEP, 317 filas) en verde (fuente: la simulación en el contenedor, sesión redactora). Que la estación dé lo mismo es hipótesis: se mide en T1 y T2.
- Con `agno_mes_traspaso_educ`, `conjunto.sh` da `sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97` en la réplica y en el `sleps_chile.parquet` de `slep_idps` y de `slep_simce_adecuado` de la estación (fuente: los tres parquet leídos en el contenedor, sesión redactora; se mide en T2 por 🔒1).
- El paso 35 define el referente municipal de la vista como los establecimientos con `cod_depe2` igual a `1` que no están en `sleps_chile.parquet` (fuente: `30_procesamiento/35_generar_trayectorias.R`, línea 99). Con los 9 SLEP 2027, el referente baja en todos los años respecto de `cdec05a`: `n` de Educación Básica 2016 a 2019, de 1356, 1356, 1366 y 1370 a 936, 934, 942 y 940, y de Educación Media 2017 a 2019, de 370, 388 y 398 a 246, 258 y 266 (con los 11 SLEP publicados era 876, 874, 883, 882, 224, 236 y 244); los 36 SLEP anteriores de la vista quedan idénticos (fuente: `verificar_tray.R` en el contenedor; se mide en T2 paso 4 por 🔒1). Es la misma regla que el titular aceptó (D36-5).
- Los textos del motor y de la vista no nombran SLEP ni cifras de traspaso: dicen «Traspaso » más el año de cada SLEP y describen el referente como los municipales fuera de los Servicios Locales (fuente: `grep` de «traspaso», «referente» y «municipal» en `33_app.jsx`, `33_motor_template.html` y `35_trayectorias_template.html`, sesión redactora). No cambian (🔒8).
- El año del sistema de la estación es 2026, así que el aviso de `ANIO_EN_CURSO` no se emite (hipótesis, se mide en H5 con `date +%Y`).

## 2. Decisiones y trazabilidad

| Id | Decisión o instrucción | Fuente | Dónde se aplica |
|---|---|---|---|
| D36-1 prioridad | Primera prioridad de la sesión: que los SLEP con traspaso 2027 salgan bajo el filtro SLEP con sus comunas | titular, sesión 36 | meta (§0); 🔒1 (`nuevos 9 (traspaso 2027)`) |
| D36-2 ancla | La rama prospectiva se mide desde el año en curso (2026), no desde el año del directorio: entran los traspasos hasta 2027 | titular, sesión 36 («año siguiente al actual es 2027») | instalado en `<H0>` desde `6e99ae6`, sin cambio; decisión revisada, punto 2 |
| D36-3 constante | `ANIO_EN_CURSO` es una constante con aviso cuando el año del sistema es otro, no la fecha del sistema | titular, sesión 36 (aprobó la recomendación) | bloque de constantes del paso 30, en `<H0>` desde `6e99ae6`, sin cambio; decisión revisada, punto 3; T1 paso 4 (`aviso.sh`) y T2 paso 3 (`anio_en_curso 0`) |
| D36-4 alcance | Solo 2027; 2028 y 2029 entran al actualizar la constante | titular, sesión 36 | decisión revisada, punto 4 y alternativas descartadas; 🔒1 (`traspaso 2027`) |
| D36-6 R 4.5.2 | Se acepta R 4.5.2, el único R instalado en la estación, con su biblioteca global; las cifras las resguarda el 🔒1 | titular, sesión 36 (aprobó la recomendación) | §0.1 punto 1; §1; anexo de entorno (`r_version: ~^4\.5`); 🔒1 |
| D36-5 referente | Se acepta que el referente municipal de la vista de trayectorias pierda los establecimientos de los SLEP 2027 en todos los años, 2016-2019 incluidos; con la regla D-C1 las cifras cambian con la misma regla | titular, sesión 36 (aceptó la recomendación; las cifras nuevas se le informaron antes de aprobar este encargo) | meta (§0); §1; decisión revisada, punto 6; 🔒1 (`verificar_tray.R`, con el referente nuevo literal) |
| D-C1 cartera | El año de traspaso es el año de `agno_mes_traspaso_educ`, igual en `slep_simce_adecuado`, `slep_idps` y `slep_categoria_desempeno`; ninguno publica hasta que los tres den el mismo conjunto de 9 SLEP, comparado por el md5 de los códigos ordenados | titular, 2026-12-16 (documento `claude/decision_cartera_slep_traspaso.md` del Project) | parche de §7 (paso 30 y decisión revisada, punto 1); 🔒1 (`conjunto.sh` → `af0f5c2f…`); §11 (push) |
| D36-7 este encargo | Aplicar D-C1 en este producto; la decisión del 2026-12-16 se revisa con las cifras nuevas; los textos del motor y de la vista no cambian; los nombres con ñ, la parte 1 del #22 y nombrar a los SLEP postergados en la vista quedan fuera | titular, sesión 36 (aprobó el encargo y su alcance) | meta (§0); §5; §11 |
| Pipeline | Claude Code corre `run_all()` y las pruebas dentro del encargo aprobado | CÓMO TRABAJO del mensaje de apertura de la sesión 36 | autorizaciones 2 y 5 |
| Lanzamiento | Claude Code se lanza con herdr, en modo automático de permisos; solo el bloque «→ Claude Code:» con la línea «La primera llamada a la shell es la de mktemp» | titular, apertura de la sesión 36; traspaso v35 §12 | §0.1 punto 1; §0.4; §12 |
| Sin push | El encargo no publica: el titular publica los tres productos juntos cuando den el mismo conjunto de SLEP 2027 (compuerta D-C1) | titular, sesión 36; regla de cartera D-C1 | prohibición de `git push` (§0.3); §10 y §11 |
| Agencia | No se contacta a la Agencia | titular, apertura de la sesión 36 | no aplica: el encargo no usa la red |
| ⚠️ v35 §12.1 | No nombrar un establecimiento que no salga de la salida de un script | traspaso v35 | el log y el reporte citan SLEP, RBD y conteos, nunca nombres de establecimientos (§9.4 punto 6) |
| ⚠️ v35 §12.2 | No dar un comando de terminal para abrir `claude` | traspaso v35 | §12 (solo el mensaje) |
| ⚠️ v35 §12.3 | No dar por bueno un entregable visual con una vista previa sustituta | traspaso v35 | la revisión del titular en el sitio publicado queda como pendiente (§9.4 punto 7) |
| ⚠️ v35 §12.4 | No reemplazar 2026 de Costa Central por la base nacional sin cotejarla con la DEP | traspaso v35 | no aplica: el encargo no toca datos 2026 ni `COBERTURA_PARCIAL` |
| ⚠️ v35 §12.5 | No usar mayúsculas sostenidas en textos de interfaz, salvo siglas | traspaso v35 | no aplica: el encargo no cambia textos de interfaz (🔒8) |
| ✅ v35 §12.8 | Al cerrar, el cierre es siempre el de proyecto: no preguntar el tipo | traspaso v35 | no aplica: el encargo no cierra la sesión |
| ✅ v35 §12.6 | Leer los pasos 10, 31, 32, 35 y las decisiones antes del encargo de #22 | traspaso v35 | no aplica: este encargo no es el de #22 |
| ✅ v35 §12.7 | Citar los pendientes por su contenido, no solo por su número | traspaso v35 | §9.4 punto 7 y §11 |
| 🔒 v35 | Cifras 2016-2019 y nombres canónicos sin cambio | traspaso v35 | 🔒1 (filas previas idénticas en el motor y en los SLEP de la vista; `resto identico`) y 🔒7; la excepción del referente la decidió el titular (D36-5) |
| 🔒 v35 | Segunda señal: alturas 7, 13, 19 y 25 px; colores sin cambio | traspaso v35 | 🔒2 |
| 🔒 v35 | Vista de trayectorias con diseño aprobado: un cambio de forma necesita el visto bueno del titular | traspaso v35 | 🔒8 (template y app sin cambio); la vista solo suma SLEP y la cohorte 2027 |
| SETTINGS §1.2.6 | Sin atribución a la herramienta | SETTINGS 53; titular, apertura de la sesión 36 | §0.1 punto 9; 🔒3 |
| Commits sin atribución | Ningún commit lleva atribución a la herramienta | titular, sesión 36 | 🔒3 y 🔒4 |
| POLITICA §3 B-P | Lo que pasa a versionarse no trae RUT ni nombres de personas | POLITICA 6.8 | 🔒4; §6.2 (lectura de nombres en T1 y T2) |
| PowerShell | Todo comando para el titular en PowerShell con `Set-Location -LiteralPath`, y en R con `RENV_ACTIVATE_PROJECT=FALSE` y `Rscript --no-init-file` | titular, apertura de la sesión 36 | §10 (comandos del reporte para el titular) |
| ALCANCE | Nada fuera de las rutas de cada tarea | protocolo §2.1 | 🔒5; §5 |
| POLITICA §6 | Datos versionados intactos | POLITICA 6.8 | 🔒6 |

**Decisiones del redactor (reversibles).**

1. El paso 30 lee el año como la parte anterior al guion de `agno_mes_traspaso_educ` y se detiene si alguno no es numérico, con la misma forma que `slep_simce_adecuado` (líneas 296 y 299 de su paso 30), y el comentario del bloque 3 nombra la regla. Alternativa descartada: una función común en `10_utils/`, que ampliaría el ALCANCE a un archivo que carga todo el pipeline.
2. La decisión del 2026-12-16 se revisa en el mismo archivo, con una nota en su contexto que explica la primera versión, en vez de una decisión nueva que la reemplace. Alternativa descartada: un archivo nuevo, que dejaría dos decisiones del mismo día sobre el mismo punto.
3. 🔒1 compara contra `cdec05a`, lo publicado antes de los SLEP 2027 (36 SLEP), y no contra lo publicado en `<H0>` (11 SLEP): así la verificación exige filas previas idénticas a la base aprobada y agregadas solo de los 9 SLEP. Lo publicado en `<H0>` entra como calibración (`previo.html`). Alternativa descartada: comparar contra `<H0>`, donde las filas de Chacabuco y Los Viñedos salen y la sonda solo puede decir `previas distintas`.
4. `conjunto.sh` usa la forma del md5 de la regla de cartera (códigos ordenados unidos por comas, sin salto de línea), la que fijó `slep_idps` en su encargo `20261216_slep_proximo_anio_dc1`. Alternativa descartada: comparar las listas de códigos, que obliga a escribir los nueve en el encargo.
5. Las sondas, el arnés y la secuencia de `20261216_slep_traspaso_2027_bis` se reusan sin cambios (los mismos md5 de §7, salvo `arbol.sh` y `alcance.sh`, que llevan la ruta del expediente; `conjunto.sh` es nueva). Alternativa descartada: sondas nuevas, sin la calibración que ya tienen en la estación.

## 3. Anclas (md5 y blobs)

En `<H0>` (fuente: `md5sum` por el puente; se miden en H4 con `anclas.sh`, en este orden). Un md5 distinto aplica la condición 4 de §0.2. La columna «después (T1)» es el md5 que deja el parche (fuente: `git apply` del parche de §7 sobre la réplica y `anclas.sh`, sesión redactora). `docs/index.html` de `<H0>` es el que generó la estación con R 4.5.2 en `abb5e5a`; el de la réplica tiene otro md5 (lleva la fecha de generación).

| Archivo | md5 en `<H0>` | md5 después (T1) |
|---|---|---|
| `30_procesamiento/30_construir_auxiliares.R` | `9bc4d59b06a830beb4dd2fad42fc42cc` | `8e2f27c2b80cf8fb15e10963cdfcbbea` |
| `50_documentacion/activa/decisiones/20261216_decision_slep_traspaso_2027.md` | `5bda146477d8c9342a2b256681365d4c` | `7c5742576147aeac5e68db3e1aa9fb6a` |
| `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` | `52602cd9bc9b5acddeffe8c02589e6f7` | sin cambio |
| `20_insumos/auxiliares/directorio_oficial_ee_publico.csv` | `77135b22bb546292a7e4f7138bc10f4a` | sin cambio |
| `30_procesamiento/35_trayectorias_template.html` | `14ea157628cbfbef15fa776a03338602` | sin cambio |
| `tests/test_trayectorias.R` | `ab8ce7a441a7ba0313046d1d3376135f` | sin cambio |
| `docs/index.html` | `ba8fab9c290f2a6770a90d72c184e435` | sin cambio (lo reescribe T2) |
| `docs/trayectorias.html` | `30e2dca0d4ac024a34f24657d8e52b4b` | sin cambio (lo reescribe T2) |

Después de T2, el md5 de `docs/index.html` cambia en cada corrida (lleva la fecha de generación); lo que se verifica es su payload (🔒1) y la prueba de la vista (🔒7).

Blobs de los archivos del kit en su `HEAD` `70c054e`, que en la estación son también los de su árbol (fuente: `git hash-object` y `git status --porcelain` de esas rutas, vacío, por el puente; se miden en H3):

| Ruta en el kit | Blob |
|---|---|
| `encargos_autonomos/medir.R` | `59c159066a5089c8710d45c25c9e32cc61829b46` |
| `encargos_autonomos/sonda_entorno.R` | `076855cea5d65a8dab3434c60018ac0ed9d79654` |
| `encargos_autonomos/98_indexar_encargos.R` | `dc4ac165c37b72e80615df1b5916c15cb096a398` |
| `plantillas/10_locale.R` | `fef0ed3ca3006d3a46386e68a053693e5743d20e` |

## 4. Invariantes 🔒, cada uno con su comando

1. 🔒 **Solo se agregan los 9 SLEP de la regla D-C1 (y cambia el referente aceptado).** Hasta T1, `<MEDIR>` con `--esperado=''` y `--comando='git diff --no-renames --name-only <hash_inicial> HEAD -- docs'` → vacío. Desde T2, tres mediciones, contra lo publicado antes de los SLEP 2027 (`cdec05a`, 36 SLEP). **Motor:** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/slep.sh <TMP> docs/index.html <TMP>/ref.html'` → `resto identico / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas identicas | rbd nuevos 720 | agregadas 720 de slep nuevo 720 / territorial previas identicas | agregadas 252 de slep nuevo 252 / sin_vigente previas identicas | agregadas 65 de slep nuevo 65` (los siete bloques sin SLEP son idénticos a los de `cdec05a`; toda fila de `cdec05a` sigue igual en `sleps`, `territorial` y `sin_vigente`, sin filas de más, y las agregadas son solo de los nueve SLEP nuevos, todos con traspaso 2027). **Vista:** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/trayv.sh <TMP> docs/trayectorias.html <TMP>/tray_ref.html'` → `resto identico / sleps 36 -> 45 | previas identicas | nuevos 9 (traspaso 2027) / referente n 1356 1356 1366 1370 370 388 398 -> 936 934 942 940 246 258 266` (años, región inicial y cobertura iguales; los 36 SLEP de `cdec05a` idénticos; el referente municipal con la regla que aceptó el titular, D36-5). **Conjunto (D-C1):** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/conjunto.sh <TMP>'` → `sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97` (el mismo conjunto que `slep_simce_adecuado` y `slep_idps`). Calibraciones (T2 paso 2, antes del pipeline, todas; FASE R paso 6, las que nombra): `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/ref.html` → `resto identico / sleps 36 -> 36 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0`; `bash <TMP>/slep.sh <TMP> <TMP>/viejo.html <TMP>/ref.html` → `resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0` (el motor de `053656f`, anterior a 2026, a las alertas y a los nombres canónicos: la sonda dispara en `resto` y en `previas`); `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/viejo.html` → `resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas identicas | agregadas 8 de slep nuevo 0 / sin_vigente previas identicas | agregadas 2 de slep nuevo 0` (con los argumentos invertidos, filas agregadas que no son de un SLEP nuevo: dispara `agregadas X de slep nuevo 0`); `bash <TMP>/slep.sh <TMP> <TMP>/previo.html <TMP>/ref.html` → `resto identico / sleps 36 -> 47 | nuevos 11 (traspaso 2027) | previas identicas | rbd nuevos 803 | agregadas 803 de slep nuevo 803 / territorial previas identicas | agregadas 308 de slep nuevo 308 / sin_vigente previas identicas | agregadas 74 de slep nuevo 74` (lo publicado en `<H0>`: la sonda distingue 11 de 9; fuente: el log de `20261216_slep_traspaso_2027_bis`, T2 paso 4, en esta estación); `bash <TMP>/trayv.sh <TMP> <TMP>/tray_ref.html <TMP>/tray_ref.html` → `resto identico / sleps 36 -> 36 | previas identicas | nuevos 0 (traspaso ) / referente n 1356 1356 1366 1370 370 388 398 -> 1356 1356 1366 1370 370 388 398`; `bash <TMP>/trayv.sh <TMP> <TMP>/tray_previo.html <TMP>/tray_ref.html` → `resto identico / sleps 36 -> 47 | previas identicas | nuevos 11 (traspaso 2027) / referente n 1356 1356 1366 1370 370 388 398 -> 876 874 883 882 224 236 244` (fuente: el log de `20261216_slep_traspaso_2027_bis`, T2 paso 4); sobre una copia de la vista de `cdec05a` con una cifra de un SLEP y el primer año cambiados (T2 paso 2), `bash <TMP>/trayv.sh <TMP> <TMP>/tray_plantado.html <TMP>/tray_ref.html` → `resto distinto: anios / sleps 36 -> 36 | previas distintas | nuevos 0 (traspaso ) / referente n 1356 1356 1366 1370 370 388 398 -> 1356 1356 1366 1370 370 388 398`; y `bash <TMP>/conjunto.sh <TMP> <TMP>/sleps_previo.parquet` → `sleps_2027 11 | md5 0ebf62fced09335ace4b908b414ea73e` (el intermedio de `<H0>`: la sonda distingue 11 de 9) (fuente de las que no nombran otra: el contenedor). Calibración de la vista con los argumentos invertidos (FASE R paso 6, después del pipeline): `bash <TMP>/trayv.sh <TMP> <TMP>/tray_ref.html docs/trayectorias.html` → `resto identico / sleps 45 -> 36 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 1356 1356 1366 1370 370 388 398` (fuente: el contenedor).
2. 🔒 **Segunda señal y paleta intactas.** `<MEDIR>` con `--comando='bash <TMP>/senal.sh'` → `senal 6`. Calibración (FASE 0 paso 11): `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`.
3. 🔒 **Sin atribución a la herramienta.** `<MEDIR>` con `--comando='bash <TMP>/atrib.sh 128ecd9 HEAD'` → `atribucion 0`. Calibración (FASE 0 paso 11): `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`.
4. 🔒 **Privacidad de lo que entra.** Antes de cada commit (§6.2: `docs(encargo)`, T1, T2 y los `fix(auditoria)`), `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0`. Calibración: `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`. En FASE R, con el staging vacío, 🔒4 se reporta con las mediciones hechas antes de cada commit (sus líneas del log), sin volver a correr `staged.sh`.
5. 🔒 **Nada fuera del alcance.** `<MEDIR>` con `--comando='bash <TMP>/alcance.sh <hash_inicial> HEAD <A>/50_0_alcance.txt'` → `fuera 0`. Calibración (FASE 0 paso 11): `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 20` (fuente: el clon; esas rutas son del encargo `20261210_categoria_2026_costa_central`).
6. 🔒 **Datos versionados intactos.** `<MEDIR>` con `--esperado=''` y `--comando='git diff --no-renames --name-status <hash_inicial> HEAD -- 20_insumos 40_salidas'` → vacío. Calibración (FASE 0 paso 11): el mismo comando entre `ce65caa` y `c5a1b16` → `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx` (fuente: el clon).
7. 🔒 **Cifras y pruebas.** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pruebas.sh <TMP>'`, `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/alertas.sh <TMP>'`, `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/cobertura.sh <TMP>'` y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/tray.sh <TMP>'` → los cuatro esperados de PRUEBAS (§0.1 punto 6), cada uno en su tanda (fuente de los cuatro: el contenedor, después del pipeline con el parche). Calibración de la prueba de trayectorias (T2 paso 2, antes del pipeline, con los intermedios de `<H0>`): `bash <TMP>/tray.sh <TMP>` → `tray_rc 0 / === TRAYECTORIAS OK: 47 SLEP, 331 filas, referente 7 filas, enlaces 2 ===` (los intermedios de `<H0>`, de la corrida de `abb5e5a`; fuente: el log de `20261216_slep_traspaso_2027_bis`, T2 paso 5, en esta estación). Las otras tres no tienen caso plantado propio: son el arnés existente del proyecto, calibrado por sus encargos de origen (`20261210_alertas_motor` y `20261211_pulido_motor`), y aquí se usan como regresión.
8. 🔒 **Interfaz sin cambio de forma.** `<MEDIR>` con `--comando='md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32'` → `14ea157628cbfbef15fa776a03338602 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1` (fuente: el clon y el puente). Calibración (FASE 0 paso 11): `md5sum <TMP>/senal_plantado.jsx | cut -c1-32` → `2fc42e62b0f11644e2c1f6f0dc57f578`, distinto del de `33_app.jsx` (fuente: el clon).

Un 🔒 que no se pudo medir va en el punto 4 de `## Cierre` como `FALLA (no medido: <causa>)`, nunca como PASA.

## 5. Grafo de tareas y alcance

- **Grafo:** T1 (paso 30 y decisión); T2 (regeneración, verificación y commit del motor y la vista) requiere T1. FASE R y FASE L quedan fuera del grafo y corren siempre. Una tarea cuya dependencia no quedó completada, o quedó congelada, queda **no ejecutada (depende de Tn)**; la rama de paquetes de §0.2 condición 6 deja a T2 **no ejecutada (rama de paquetes)**.
- **T1, FASE 1.** ALCANCE: `30_procesamiento/30_construir_auxiliares.R` y `50_documentacion/activa/decisiones/20261216_decision_slep_traspaso_2027.md` (se revisa). Subagentes: 0.
- **T2, FASE 2.** ALCANCE: `docs/index.html` y `docs/trayectorias.html` (los reescribe el pipeline). Lo que el pipeline y las pruebas escriben en `40_salidas/` y `tests/reportes/` está ignorado y no se commitea. Subagentes: 0.
- **FASE L** agrega `50_documentacion/encargos/50_indice_encargos.md` (lo crea o reescribe el indexador).

La unión de los ALCANCE, más el índice, es `<A>/50_0_alcance.txt` (§7), que usa 🔒5.

---

## 6. Formas comunes

### 6.1 Pre-registro

Desde FASE 0 paso 4, toda medición con valor esperado va por `<MEDIR>`, un `<MEDIR>` por tanda. Cada `esperado:` se copia de la sección del encargo que lo fija o se calcula con un comando, nunca de memoria. Un esperado que contiene un tabulador (las salidas de `--name-status` y `rev-list --left-right --count`) se pasa a `medir.R` con comillas ANSI-C de bash, convirtiendo cada tabulador del encargo en `\t`: por ejemplo, el esperado `0<TAB>0` de FASE 0 paso 6 se escribe `--esperado=$'0\t0'`. En este encargo el tabulador aparece como un tabulador real dentro de los acentos graves; un esperado con varias líneas se escribe con sus líneas unidas por ` / `, que es como `medir.R` escribe el `obtenido:`. Las mediciones sin pre-registro (FASE 0 pasos 1 a 3, FASE L paso 7; la primera medición de H3 lleva pre-registro a mano, §0.4) y los valores que solo se registran (`encargo_md5`, `hash_inicial`, `hash_final`, los hashes de T1 y T2, las horas de cada fase) van en líneas `dato:`. Cada sección `### FASE N` abre con `dato: inicio <salida de bash -c 'date -Iseconds'>` y cierra con `dato: fin <ídem>`, medida aparte.

### 6.2 Forma de todo commit

Un solo `git add --` con las rutas explícitas de la tarea, nunca carpetas; luego `<MEDIR>` con `--comando='git diff --cached --name-status --no-renames'` y el esperado de la tarea; luego `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0` (🔒4); en T1, además, la lectura de nombres de personas de POLITICA §3 B-P sobre lo que pasa a versionarse: el ejecutor lee `git diff --cached --no-renames -U0` en una sola llamada (unos 6 KB, medido en la réplica), y declara en un `dato:` «sin nombres de personas» o, si los hay, solo `ruta:línea` de cada uno (nunca el nombre), y la tarea se congela (la sesión redactora no encontró ninguno; los nombres de SLEP, regiones y comunas no son datos de personas). En T2 la lectura no aplica: `docs/` es un HTML generado cuyo contenido cubre 🔒1, y se declara en un `dato:`. Luego la edición del log con `comando:` y `esperado:` (§0.4), y por último, en otra tanda, `git commit -m "<mensaje>" -- <las rutas del git add>` (sin `-a`; con las rutas, nada más que la tarea entra al commit). Nunca `git add -A`, `git add .` ni `git add -f`. Mensajes, sin atribución:

- FASE 0: `docs(encargo): slep 2027 con la regla de cartera d-c1 (sesion 36)`.
- T1: `fix(slep): anio de traspaso desde agno_mes_traspaso_educ (regla de cartera d-c1)`.
- T2: `deploy(motor): publica los slep 2027 con la regla de cartera d-c1` (la forma del historial para publicar el motor).
- FASE R: `fix(auditoria): R-NN <hallazgo>`.
- FASE L: `docs(log): slep 2027 con la regla de cartera d-c1 (sesion 36)` (sin `<MEDIR>`, FASE L paso 8).

### 6.3 Cierre de fase (cinco pasos fijos, en este orden)

1. **Verificación observable** de la tarea con `esperado:` y `obtenido:`.
2. **Regresión:** T1, `parse.sh` y `aviso.sh`, que son las mediciones de T1 paso 4 (no se repiten); T2, 🔒7 (§4), que son las de T2 paso 5. Los 🔒 del paso 4 de este cierre son los que cada tarea nombra en su último paso, medidos una sola vez.
3. **Chequeo de alcance**, antes de los `git add` de la tarea: `<MEDIR>` con `--comando='bash <TMP>/arbol.sh | head -1'` → en T1 `arbol 2` y en T2 `arbol 2` (fuente: `git status` en el clon con la secuencia de este encargo; la lista completa de `bash <TMP>/arbol.sh` va como `dato:` y debe ser exactamente lo que la tarea toca, contado como `git status --porcelain --no-renames` lo imprime: un archivo nuevo como `??`); y `<MEDIR>` con `--comando='md5sum <EXP>/50_encargo.md'` → la forma exacta que imprimió FASE 0 paso 6.
4. **Commit** con la forma de §6.2; después del commit, 🔒2, 🔒3, 🔒5, 🔒6, 🔒8 y `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`; 🔒1 con su forma de la tarea.
5. **Sección del log** cerrada con los rótulos de §9.3 y `dato: fin`.

---

## 7. Piezas incrustadas (FASE 0 paso 5 las extrae)

Cada pieza va entre una línea `<!-- pieza:<nombre> -->` y una línea `<!-- fin:<nombre> -->`, dentro de una cerca de cinco acentos graves que el extractor quita. Se usan sin editarlas (razón: lo auditado es lo de este encargo, y una pieza extraída sale con fin de línea LF; excepción: ninguna). md5 de cada pieza extraída (fuente: `md5sum` sobre la extracción de esta versión del encargo con `extraer.sh`, en el contenedor de la sesión redactora):

| Pieza | Destino | md5 |
|---|---|---|
| `extraer.sh` | `<TMP>/extraer.sh` | `80ce4a2231080fd94e2535622c1ed727` |
| `arbol.sh` | `<TMP>/arbol.sh` | `ebab4119b09242bf9f30a4789af735f2` |
| `atrib.sh` | `<TMP>/atrib.sh` | `b95575ba1b06327f9384b9ef02907061` |
| `staged.sh` | `<TMP>/staged.sh` | `bc26e5d8fb908f66b551aca95745fb33` |
| `alcance.sh` | `<TMP>/alcance.sh` | `bc5ace78c750bdf135c96a683003227e` |
| `privacidad.sh` | `<TMP>/privacidad.sh` | `c1c8e69a4fa624a3cde7c322ab683758` |
| `anclas.sh` | `<TMP>/anclas.sh` | `409615dca1cf45802f22b262d3dc5fd0` |
| `senal.sh` | `<TMP>/senal.sh` | `7dbb5e7600044b6748a4225db9d2fcf2` |
| `entorno.sh` | `<TMP>/entorno.sh` | `3ac884e5ff2b5311b96d9de65317402c` |
| `esfuerzo.sh` | `<TMP>/esfuerzo.sh` | `c504a4b4342626150619a0f0f51272f5` |
| `parse.sh` | `<TMP>/parse.sh` | `96713ef455345a4a7941737381fe995c` |
| `pipeline.sh` | `<TMP>/pipeline.sh` | `3fee59bd78b638ecf7d178f616edf5b2` |
| `pruebas.sh` | `<TMP>/pruebas.sh` | `c6bf466186c6081813c9f2585b047eb5` |
| `alertas.sh` | `<TMP>/alertas.sh` | `af03d3b348a593fbcc0716b7c5085b60` |
| `cobertura.sh` | `<TMP>/cobertura.sh` | `266a414c61e3c8fe879b6831dbd867b9` |
| `tray.sh` | `<TMP>/tray.sh` | `93aeee11795485fad54df52ea482a49a` |
| `slep.sh` | `<TMP>/slep.sh` | `3cde732a82599c96ecdfda56afa4e0e1` |
| `verificar_slep.R` | `<TMP>/verificar_slep.R` | `a4fa558f5eec2853b568d4f6843aa319` |
| `trayv.sh` | `<TMP>/trayv.sh` | `06ff619cb72a61af4b605d48fb471218` |
| `verificar_tray.R` | `<TMP>/verificar_tray.R` | `187c90c6103f47029f73f4aefe7d7698` |
| `aviso.sh` | `<TMP>/aviso.sh` | `b53ed1cab4c44b104849eff3bdc3cce5` |
| `conjunto.sh` | `<TMP>/conjunto.sh` | `87a933fda7968295f246efbede2652ea` |
| `slep.patch` | `<TMP>/slep.patch` | `c35e75dba3191cc592824f9655c1baf2` |
| `50_0_alcance.txt` | `<A>/50_0_alcance.txt` | `34c52fbdd12509784d379759769c4c51` |
| `50_0_entorno_esperado.txt` | `<A>/50_0_entorno_esperado.txt` | `98feb61a7ff4ac5610aefa6db31549a1` |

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

Conteo del árbol fuera del expediente, de `.claude/settings.local.json` y de los registros de la sesión 36 (precondiciones, cierres de fase, FASE R y FASE L); con `archivo`, sobre una lista plantada.

<!-- pieza:arbol.sh -->
`````bash
#!/bin/bash
# Uso: bash arbol.sh | bash arbol.sh archivo <lista>. Cuenta las lineas de git status (o de la lista) fuera del expediente,
# de .claude/settings.local.json y de los registros de la sesion 36 en andamios/, y las imprime debajo del conteo.
d="50_documentacion/encargos/202612/20261216_slep_dc1_cartera"
t="$(dirname "$0")"
if [ "$1" = archivo ]; then tr -d '\r' < "$2" > "$t/arbol_lineas.txt"; else git status --porcelain --no-renames --untracked-files=all > "$t/arbol_lineas.txt"; fi
grep -v "^?? $d/" "$t/arbol_lineas.txt" | grep -vxF '?? .claude/settings.local.json' \
  | grep -vE '^\?\? 50_documentacion/andamios/20261216_(errores_asistente|pendientes)_sesion36\.md$' > "$t/arbol_final.txt"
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
d="50_documentacion/encargos/202612/20261216_slep_dc1_cartera"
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

H4 y T1 paso 3: md5 de las 8 rutas de §3, en su orden.

<!-- pieza:anclas.sh -->
`````bash
#!/bin/bash
# Uso: bash anclas.sh. md5 de las rutas de la seccion 3, en ese orden; "ausente" si la ruta no existe.
for f in 30_procesamiento/30_construir_auxiliares.R 50_documentacion/activa/decisiones/20261216_decision_slep_traspaso_2027.md \
         20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx 20_insumos/auxiliares/directorio_oficial_ee_publico.csv \
         30_procesamiento/35_trayectorias_template.html tests/test_trayectorias.R docs/index.html docs/trayectorias.html; do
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

#### `entorno.sh`

H5: paquetes de R del pipeline.

<!-- pieza:entorno.sh -->
`````bash
#!/bin/bash
# Uso: bash entorno.sh <tmp>. Paquetes de R del pipeline en la biblioteca que ve Rscript --no-init-file.
Rscript --no-init-file -e "cat(paste('paquetes', all(vapply(c('arrow','dplyr','tidyr','purrr','tibble','stringr','readxl','readr','janitor','here','fs','jsonlite','rprojroot'), requireNamespace, logical(1), quietly = TRUE))), '\n', sep = '')" 2> "$1/entorno_err.txt" | tr -d '\r'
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

Regresión de T1 y FASE R: sintaxis del paso 30 y de las sondas `verificar_slep.R` y `verificar_tray.R`.

<!-- pieza:parse.sh -->
`````bash
#!/bin/bash
# Uso: bash parse.sh. Analiza la sintaxis del paso 30 y de las sondas verificar_slep.R y verificar_tray.R de <TMP>.
# Las rutas de las sondas van como argumentos (no dentro de -e) para que Git Bash las convierta a la forma de Windows.
Rscript --no-init-file -e "for (f in c('30_procesamiento/30_construir_auxiliares.R', commandArgs(TRUE))) invisible(parse(f)); cat('parse_ok\n')" "$(dirname "$0")/verificar_slep.R" "$(dirname "$0")/verificar_tray.R" 2>&1 | tr -d '\r'
exit 0
`````
<!-- fin:parse.sh -->

#### `pipeline.sh`

T2 paso 3: `run_all()` con su código, los pasos OK, los avisos (también el de `ANIO_EN_CURSO`, contado por su texto) y las líneas de SLEP, de cobertura parcial, de alertas y de la vista.

<!-- pieza:pipeline.sh -->
`````bash
#!/bin/bash
# Uso: bash pipeline.sh <tmp>. Corre run_all() (pasos 30 a 33 y 35) desde la raiz con Rscript --no-init-file,
# guarda la salida en <tmp>/run_all.txt e imprime el codigo, los pasos OK, los avisos, las dos lineas de SLEP del
# paso 30, la de cobertura parcial y la de alertas del paso 33 y la del paso 35, con los espacios seguidos reducidos a uno.
# Cuenta ademas el aviso de ANIO_EN_CURSO por su texto, que no depende del idioma de R.
t="$1"
Rscript --no-init-file -e "source('00_run_all.R'); run_all()" > "$t/run_all.txt" 2>&1
echo "rc $?"
echo "ok_pasos $(grep -cE '\[run_all\] \[INFO\] Paso 3[0-5] OK' "$t/run_all.txt")"
echo "avisos $(grep -ciE 'warning|advertencia|aviso' "$t/run_all.txt")"
echo "anio_en_curso $(grep -c 'ANIO_EN_CURSO es' "$t/run_all.txt")"
for p in 'SLEPs - ' 'traspaso prospectivo' 'Cobertura parcial: 2026' 'Alertas: ' '35_generar_trayectorias.R: OK'; do
  grep -m1 "$p" "$t/run_all.txt" | tr -d '\r' | sed 's/^ *//; s/  */ /g'
done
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

🔒7 (T2 paso 5 y FASE R): prueba de cobertura vacía, con su código y su veredicto.

<!-- pieza:cobertura.sh -->
`````bash
#!/bin/bash
# Uso: bash cobertura.sh <tmp>. Corre tests/test_cobertura_vacia.R desde la raiz, guarda su salida en
# <tmp>/cobertura.txt e imprime su codigo y su veredicto (la linea "=== COBERTURA VACIA OK ... ===" o el paso que fallo).
t="$1"
Rscript --no-init-file tests/test_cobertura_vacia.R > "$t/cobertura.txt" 2>&1
echo "cobertura_rc $?"
grep -m1 -oE '=== COBERTURA VACIA OK.*===|Paso 3[23] con COBERTURA_PARCIAL vacia' "$t/cobertura.txt" | tr -d '\r'
exit 0
`````
<!-- fin:cobertura.sh -->

#### `tray.sh`

🔒7 (T2 pasos 2 y 5 y FASE R): prueba de la vista de trayectorias, con su código y su veredicto.

<!-- pieza:tray.sh -->
`````bash
#!/bin/bash
# Uso: bash tray.sh <tmp>. Corre tests/test_trayectorias.R desde la raiz, guarda su salida en <tmp>/tray.txt
# e imprime su codigo y su veredicto (la linea "=== TRAYECTORIAS OK ... ===" o la primera linea con "Error").
t="$1"
Rscript --no-init-file tests/test_trayectorias.R > "$t/tray.txt" 2>&1
echo "tray_rc $?"
grep -m1 -oE '=== TRAYECTORIAS OK.*===|Error.*' "$t/tray.txt" | tr -d '\r'
exit 0
`````
<!-- fin:tray.sh -->

#### `slep.sh`

🔒1: envoltorio de `verificar_slep.R` (los avisos de la guarda de locale a un archivo).

<!-- pieza:slep.sh -->
`````bash
#!/bin/bash
# Uso: bash slep.sh <tmp> <html_nuevo> <html_referencia>. Corre verificar_slep.R desde la raiz;
# los avisos de la guarda de locale van a <tmp>/slep_err.txt.
Rscript --no-init-file "$1/verificar_slep.R" "$2" "$3" 2> "$1/slep_err.txt" | tr -d '\r'
exit 0
`````
<!-- fin:slep.sh -->

#### `verificar_slep.R`

🔒1: compara el payload del motor nuevo con el de referencia: los bloques sin SLEP deben ser idénticos; en `sleps`, `territorial` y `sin_vigente`, toda fila de la referencia debe seguir igual y las agregadas deben ser solo de SLEP que la referencia no tenía.

<!-- pieza:verificar_slep.R -->
`````r
source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("verificar_slep")
# verificar_slep.R (pieza del encargo 20261216_slep_traspaso_2027)
# Uso, desde la raiz del repositorio:
#   Rscript --no-init-file verificar_slep.R <html_nuevo> <html_referencia>
# Extrae el JSON embebido de los dos motores y comprueba que lo unico que
# cambia es la incorporacion de SLEP nuevos: las filas de la referencia siguen
# identicas y las filas agregadas son solo de SLEP que la referencia no tenia.
# Imprime cuatro lineas:
#   resto identico | resto distinto: <bloques>
#   sleps <n_ref> -> <n_nuevo> | nuevos <k> (traspaso <anios>) | previas <identicas|distintas> | rbd nuevos <m> | agregadas <f> de slep nuevo <g>
#   territorial previas <identicas|distintas> | agregadas <f> de slep nuevo <g>
#   sin_vigente previas <identicas|distintas> | agregadas <f> de slep nuevo <g>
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

con_slep <- c("sleps", "territorial", "sin_vigente")
otros <- setdiff(union(names(n), names(r)), con_slep)
dif <- otros[!vapply(otros, function(k) identical(n[[k]], r[[k]]), logical(1))]
cat(if (length(dif) == 0) "resto identico" else paste("resto distinto:", paste(dif, collapse = " ")), "\n", sep = "")

clave <- function(d) do.call(paste, c(as.list(as.data.frame(d)), sep = "\r"))
# Toda fila de la referencia sigue en el nuevo, y el nuevo no trae mas filas
# que la referencia salvo las agregadas (una fila duplicada o cambiada que
# conserve la vieja no pasa como identica).
previas <- function(nuevo, ref) {
  kn <- clave(nuevo); kr <- clave(ref)
  ok <- all(kr %in% kn) && (length(kn) - length(kr) == sum(!kn %in% kr))
  if (ok) "identicas" else "distintas"
}

sn <- as.data.frame(n$sleps, stringsAsFactors = FALSE)
sr <- as.data.frame(r$sleps, stringsAsFactors = FALSE)
cod_nuevos <- setdiff(unique(sn$cod_slep), unique(sr$cod_slep))
anios <- sort(unique(sn$anio_traspaso[sn$cod_slep %in% cod_nuevos]))
ag <- sn[!clave(sn) %in% clave(sr), , drop = FALSE]
cat("sleps ", length(unique(sr$cod_slep)), " -> ", length(unique(sn$cod_slep)),
    " | nuevos ", length(cod_nuevos), " (traspaso ", paste(anios, collapse = " "), ")",
    " | previas ", previas(sn, sr),
    " | rbd nuevos ", sum(!sn$rbd %in% sr$rbd),
    " | agregadas ", nrow(ag), " de slep nuevo ", sum(ag$cod_slep %in% cod_nuevos), "\n", sep = "")

# territorial y sin_vigente van por columnas, con su conteo en `rows`.
columnas <- function(x) as.data.frame(x[setdiff(names(x), "rows")], stringsAsFactors = FALSE)
agregadas <- function(bloque) {
  bn <- columnas(n[[bloque]])
  br <- columnas(r[[bloque]])
  nuevas <- bn[!clave(bn) %in% clave(br), , drop = FALSE]
  de_nuevo <- nuevas$tipo_entidad == "slep" & nuevas$cod_entidad %in% cod_nuevos
  cat(bloque, " previas ", previas(bn, br), " | agregadas ", nrow(nuevas),
      " de slep nuevo ", sum(de_nuevo), "\n", sep = "")
}
agregadas("territorial")
agregadas("sin_vigente")
`````
<!-- fin:verificar_slep.R -->

#### `trayv.sh`

🔒1 (T2 pasos 2 y 4 y FASE R): envoltorio de `verificar_tray.R` (los avisos de la guarda de locale a un archivo).

<!-- pieza:trayv.sh -->
`````bash
#!/bin/bash
# Uso: bash trayv.sh <tmp> <html_nuevo> <html_referencia>. Corre verificar_tray.R desde la raiz;
# los avisos de la guarda de locale van a <tmp>/trayv_err.txt.
Rscript --no-init-file "$1/verificar_tray.R" "$2" "$3" 2> "$1/trayv_err.txt" | tr -d '\r'
exit 0
`````
<!-- fin:trayv.sh -->

#### `verificar_tray.R`

🔒1: compara el objeto `DATA` de la vista nueva con el de referencia: el resto de `DATA` igual, los SLEP de la referencia idénticos y el conteo del referente municipal de los dos lados.

<!-- pieza:verificar_tray.R -->
`````r
source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("verificar_tray")
# verificar_tray.R (pieza del encargo 20261216_slep_traspaso_2027)
# Uso, desde la raiz del repositorio:
#   Rscript --no-init-file verificar_tray.R <html_nuevo> <html_referencia>
# Extrae el objeto DATA de las dos vistas de trayectorias y comprueba que los
# SLEP de la referencia siguen identicos y que los agregados son SLEP nuevos;
# imprime el conteo del referente municipal en los dos, en el orden del bloque.
# Imprime tres lineas:
#   resto identico | resto distinto: <claves>
#   sleps <n_ref> -> <n_nuevo> | previas <identicas|distintas> | nuevos <k> (traspaso <anios>)
#   referente n <n de la referencia> -> <n del nuevo>
a <- commandArgs(TRUE)
stopifnot(length(a) == 2)
leer <- function(ruta) {
  h <- readLines(ruta, warn = FALSE, encoding = "UTF-8")
  l <- grep("var DATA = ", h, fixed = TRUE, value = TRUE)
  stopifnot(length(l) == 1)
  j <- sub(";[[:space:]]*$", "", sub("^.*?var DATA = ", "", l, perl = TRUE))
  jsonlite::fromJSON(j, simplifyVector = TRUE)
}
n <- leer(a[1])
r <- leer(a[2])

otras <- setdiff(union(names(n), names(r)), c("sleps", "referente"))
dif <- otras[!vapply(otras, function(k) identical(n[[k]], r[[k]]), logical(1))]
cat(if (length(dif) == 0) "resto identico" else paste("resto distinto:", paste(dif, collapse = " ")), "\n", sep = "")

sn <- n$sleps
sr <- r$sleps
fila <- function(d, i) lapply(d, function(col) col[[i]])
previas <- all(vapply(seq_len(nrow(sr)), function(i) {
  k <- match(sr$cod[i], sn$cod)
  !is.na(k) && identical(fila(sr, i), fila(sn, k))
}, logical(1)))
nuevos <- setdiff(sn$cod, sr$cod)
anios <- sort(unique(sn$traspaso[sn$cod %in% nuevos]))
cat("sleps ", nrow(sr), " -> ", nrow(sn), " | previas ", if (previas) "identicas" else "distintas",
    " | nuevos ", length(nuevos), " (traspaso ", paste(anios, collapse = " "), ")\n", sep = "")
cat("referente n ", paste(r$referente$n, collapse = " "), " -> ", paste(n$referente$n, collapse = " "), "\n", sep = "")
`````
<!-- fin:verificar_tray.R -->

#### `aviso.sh`

T1 paso 4: el aviso y la detención del bloque de constantes del paso 30, con la constante en 2026, 2025 y 2024.

<!-- pieza:aviso.sh -->
`````bash
#!/bin/bash
# Uso: bash aviso.sh <tmp>. Corre el bloque de constantes del paso 30 (de "ANIO_DATOS_VIGENTE <- " a "# Bloque 1")
# con ANIO_EN_CURSO en 2026L, 2025L y 2024L, cada uno en su copia en <tmp>, e imprime por cada valor cuantos avisos
# emitio y si se detuvo. Sin el bloque (antes del parche) las tres copias quedan sin ANIO_EN_CURSO.
f=30_procesamiento/30_construir_auxiliares.R
for v in 2026L 2025L 2024L; do
  awk '/^ANIO_DATOS_VIGENTE <- /,/^# Bloque 1/' "$f" | sed "s/^ANIO_EN_CURSO <- 2026L$/ANIO_EN_CURSO <- $v/" > "$1/aviso_$v.R"
  Rscript --no-init-file -e "n <- 0; d <- tryCatch({withCallingHandlers(source(commandArgs(TRUE)[1]), warning = function(w) {n <<- n + 1; invokeRestart('muffleWarning')}); 0}, error = function(e) 1); cat(sprintf('%s avisos %d detencion %d', commandArgs(TRUE)[2], n, d), sep = '\n')" "$1/aviso_$v.R" "$v" 2>/dev/null | tr -d '\r'
done
exit 0
`````
<!-- fin:aviso.sh -->

#### `conjunto.sh`

🔒1 (D-C1, T2 pasos 2 y 4 y FASE R): cuántos SLEP tienen traspaso 2027 en `sleps_chile.parquet` (o en una copia) y el md5 del conjunto de sus códigos.

<!-- pieza:conjunto.sh -->
`````bash
#!/bin/bash
# Uso: bash conjunto.sh <tmp> [<parquet>]. Codigos de los SLEP con traspaso 2027 en sleps_chile.parquet (o en <parquet>):
# imprime cuantos son y el md5 de los codigos ordenados unidos por comas, la forma de la regla de cartera D-C1.
t="$1"
p="${2:-40_salidas/intermedios/sleps_chile.parquet}"
Rscript --no-init-file -e "s <- arrow::read_parquet(commandArgs(TRUE)[1]); x <- sort(unique(as.character(s[['cod_slep']][s[['anio_traspaso']] == 2027L]))); cat(length(x), paste(x, collapse = ','), sep = '\n')" "$p" > "$t/conjunto.txt" 2> "$t/conjunto_err.txt"
n="$(sed -n 1p "$t/conjunto.txt" | tr -d '\r')"
m="$(sed -n 2p "$t/conjunto.txt" | tr -d '\r\n' | md5sum | cut -c1-32)"
echo "sleps_2027 $n | md5 $m"
exit 0
`````
<!-- fin:conjunto.sh -->

#### `slep.patch`

T1: el paso 30 con el año de `agno_mes_traspaso_educ`, su detención y los dos comentarios que nombran la columna, y la decisión del 2026-12-16 revisada.

<!-- pieza:slep.patch -->
`````diff
diff --git a/30_procesamiento/30_construir_auxiliares.R b/30_procesamiento/30_construir_auxiliares.R
index b32bb55..9ab1831 100644
--- a/30_procesamiento/30_construir_auxiliares.R
+++ b/30_procesamiento/30_construir_auxiliares.R
@@ -42,7 +42,7 @@ source(here::here("10_utils", "10_configuracion.R"))  # guarda de locale UTF-8 (
 # Constantes de configuracion
 # ----------------------------------------------------------------------------
 # El directorio oficial es snapshot con corte al 30 de abril del anio vigente.
-# Los SLEP con AGNO_TRASPASO_EDUC <= ANIO_DATOS_VIGENTE figuran con COD_DEPE == 6
+# Los SLEP con anio de traspaso (D-C1) <= ANIO_DATOS_VIGENTE figuran con COD_DEPE == 6
 # (Servicio Local) en el directorio. Los SLEP con traspaso posterior al
 # directorio y hasta el anio siguiente al anio en curso (ANIO_EN_CURSO + 1) aun
 # aparecen como municipales (COD_DEPE 1/2): se incluyen via la rama prospectiva
@@ -243,7 +243,10 @@ message(sprintf(
 # Fuente: 20261126_directorio_slep_total_comuna.xlsx (hoja "Sheet 1", columnas
 # en minusculas), provisto por el titular el 2026-12-09 (sesion 33); reemplaza a
 # 202602_Listado_SLEP_2026_vf.xlsx. Una fila por SLEP x comuna, con COD_COM_RBD disponible. Se
-# joinea con el directorio oficial para obtener los RBDs de cada SLEP.
+# joinea con el directorio oficial para obtener los RBDs de cada SLEP. El anio
+# de traspaso de cada comuna es el anio de agno_mes_traspaso_educ, que registra
+# las postergaciones (regla de cartera D-C1, igual en slep_simce_adecuado y
+# slep_idps); agno_traspaso_educ no se usa.
 #
 # Esquema del parquet resultante (7 columnas):
 #   cod_slep      character   codigo numerico del SLEP (ej. "503")
@@ -273,7 +276,7 @@ df_sleps_raw <- readxl::read_excel(
 )
 
 cols_slep_req <- c(
-  "cod_slep", "nombre_slep_formato", "agno_traspaso_educ", "cod_com_rbd"
+  "cod_slep", "nombre_slep_formato", "agno_mes_traspaso_educ", "cod_com_rbd"
 )
 faltan_slep <- setdiff(cols_slep_req, names(df_sleps_raw))
 stopifnot(
@@ -285,10 +288,11 @@ df_slep_comunas <- df_sleps_raw |>
   dplyr::transmute(
     cod_slep      = as.character(.data$cod_slep),
     nombre_slep   = .data$nombre_slep_formato,
-    anio_traspaso = suppressWarnings(as.integer(.data$agno_traspaso_educ)),
+    anio_traspaso = suppressWarnings(as.integer(sub("-.*$", "", .data$agno_mes_traspaso_educ))),
     cod_com_rbd   = as.character(.data$cod_com_rbd)
   ) |>
   dplyr::distinct()
+stopifnot("Anio de traspaso no numerico en el directorio de SLEP (D-C1)" = !anyNA(df_slep_comunas$anio_traspaso))
 
 message(sprintf(
   "    Directorio de SLEP leido: %d SLEPs, %d combinaciones SLEP x comuna.",
diff --git a/50_documentacion/activa/decisiones/20261216_decision_slep_traspaso_2027.md b/50_documentacion/activa/decisiones/20261216_decision_slep_traspaso_2027.md
index 486f850..4cf37a0 100644
--- a/50_documentacion/activa/decisiones/20261216_decision_slep_traspaso_2027.md
+++ b/50_documentacion/activa/decisiones/20261216_decision_slep_traspaso_2027.md
@@ -3,7 +3,7 @@
 **Fecha:** 2026-12-16
 **Sesión:** 36
 **Tipo:** decisión de producto y técnica
-**Estado:** vigente
+**Estado:** vigente (revisada el mismo día para aplicar la regla de cartera D-C1)
 
 ## Contexto
 
@@ -15,50 +15,65 @@ año del directorio (2025) y no el año en curso (2026). El directorio de SLEP
 (`20261126_directorio_slep_total_comuna.xlsx`) ya trae a los SLEP 2027 con sus
 comunas.
 
+La primera versión de esta decisión tomó el año de traspaso de la columna
+`agno_traspaso_educ`, que no registra las postergaciones, e incluyó once SLEP.
+La regla de cartera D-C1 (titular, 2026-12-16), común a `slep_simce_adecuado`,
+`slep_idps` y este proyecto, fija el año de traspaso en el año de
+`agno_mes_traspaso_educ`; con ella son nueve.
+
 ## Decisión
 
-1. **Referencia de la rama prospectiva.** Se mide desde el año en curso, con la
+1. **Año de traspaso (D-C1).** Es el año de `agno_mes_traspaso_educ` (la parte
+   anterior al guion: `2027-7` es 2027), por comuna. Las comunas que
+   postergaron su traspaso siguen municipales. El paso 30 se detiene si un año
+   no es numérico.
+2. **Referencia de la rama prospectiva.** Se mide desde el año en curso, con la
    constante `ANIO_EN_CURSO <- 2026L` del paso 30. Entran:
    - con `COD_DEPE` 6, los SLEP con traspaso hasta `ANIO_DATOS_VIGENTE`;
    - con `COD_DEPE` 1 o 2 (municipales en el directorio), los SLEP con
      traspaso posterior a `ANIO_DATOS_VIGENTE` y hasta `ANIO_EN_CURSO + 1`.
-2. **Constante y no fecha del sistema.** El año en curso es una constante para
+3. **Constante y no fecha del sistema.** El año en curso es una constante para
    que el pipeline sea reproducible. El paso 30 avisa (`warning`) cuando el año
    del sistema es distinto de `ANIO_EN_CURSO`, para actualizarla cada enero;
    con ese cambio entran los SLEP del año siguiente.
-3. **SLEP con comunas de traspasos distintos.** Entran solo con las comunas
+4. **SLEP con comunas de traspasos distintos.** Entran solo con las comunas
    cuyo traspaso cae en la ventana. Del Litoral (502) entra con sus seis
-   comunas de 2027; la séptima espera a 2029.
-   Esta regla alcanza mientras la ventana llegue a 2027: con `ANIO_EN_CURSO`
-   en 2028 entran las comunas 2029 de Del Litoral, Petorca y Valle Diguillín
-   junto con las anteriores, cada uno queda con dos años de traspaso y el
-   paso 35 se detiene. Antes de esa actualización hace falta una regla para
-   el año de traspaso de un SLEP con comunas de años distintos.
-4. **Presentación.** El motor y la vista de trayectorias muestran a los SLEP
+   comunas de 2027; Santo Domingo tiene su traspaso postergado sin fecha.
+   Esta regla alcanza mientras ningún SLEP quede con comunas de dos años
+   dentro de la ventana: si eso ocurre al actualizar `ANIO_EN_CURSO`, el
+   paso 35 se detiene, y antes hace falta una regla para el año de traspaso
+   de un SLEP con comunas de años distintos.
+5. **Presentación.** El motor y la vista de trayectorias muestran a los SLEP
    nuevos como a los prospectivos de 2026: con su año de traspaso («Traspaso
    2027») y su propia cohorte en la vista, sin cambio de forma.
-5. **Referente municipal de la vista de trayectorias.** Sigue siendo el
+6. **Referente municipal de la vista de trayectorias.** Sigue siendo el
    conjunto de establecimientos municipales que no están en ningún SLEP del
    catálogo. Al entrar los SLEP 2027, sus establecimientos salen del
    referente, y sus cifras cambian en todos los años, 2016-2019 incluidos
-   (Educación Básica 2016 pasa de 1.356 a 876 establecimientos). El titular
+   (Educación Básica 2016 pasa de 1.356 a 936 establecimientos). El titular
    aceptó el cambio: es la misma regla que ya dejó fuera a los SLEP de 2026.
 
 ## Alcance medido
 
-Once SLEP y 54 comunas con traspaso 2027; 803 establecimientos municipales en
-funcionamiento y con matrícula en esas comunas. El motor pasa de 36 a 47 SLEP;
-las filas de comunas, regiones, el país y los 36 SLEP anteriores quedan
-idénticas, y las filas agregadas son solo de los SLEP nuevos. En la vista de
-trayectorias, los 36 SLEP anteriores quedan idénticos y cambia el referente
-municipal (punto 5).
+Nueve SLEP y 48 comunas con traspaso 2027: Antofagasta, del Litoral, del
+Reloncaví, Hanga Roa, La Quebrada, Los Cerezos, Los Copihues, Talagante y
+Valle Cachapoal; 720 establecimientos municipales en funcionamiento y con
+matrícula en esas comunas. Chacabuco y Los Viñedos postergaron su traspaso a
+2028 y no entran. El motor pasa de 36 a 45 SLEP; las filas de comunas,
+regiones, el país y los 36 SLEP anteriores quedan idénticas, y las filas
+agregadas son solo de los SLEP nuevos. En la vista de trayectorias, los 36
+SLEP anteriores quedan idénticos y cambia el referente municipal (punto 6). El
+conjunto de los nueve códigos es el mismo de `slep_simce_adecuado` y
+`slep_idps`.
 
 ## Alternativas descartadas
 
 - Leer el año de la fecha del sistema: cambia las salidas según el día en que
   corre el pipeline.
+- Tomar el año de `agno_traspaso_educ`: no registra las postergaciones y deja
+  este producto distinto de los otros dos de la cartera (D-C1).
 - Incluir también los traspasos 2028 y 2029: el titular pidió los de 2027; los
-  siguientes entran al actualizar `ANIO_EN_CURSO` (con la regla pendiente del
-  punto 3).
+  siguientes entran al actualizar `ANIO_EN_CURSO` (y hace falta la regla del
+  punto 4 solo si un SLEP queda con comunas de años distintos).
 - Fijar el referente municipal en los SLEP con traspaso hasta 2026: mantenía
   sus cifras, pero exigía una regla nueva en el paso 35.
`````
<!-- fin:slep.patch -->

#### `50_0_alcance.txt`

Unión de los ALCANCE de §5 más el índice, con su línea centinela (🔒5).

<!-- pieza:50_0_alcance.txt -->
`````text
## centinela_alcance
30_procesamiento/30_construir_auxiliares.R
50_documentacion/activa/decisiones/20261216_decision_slep_traspaso_2027.md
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
r_version: ~^4\.5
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
4. **Log.** Primero `mkdir -p <A>` (comando). Luego crea `<LOG>` con la herramienta de escritura: la ficha de §9.1 (valores `null` salvo `expediente`, `repo`, `protocolo`, `origen` e `inicio`, este con la hora del paso 1), el encabezado de §9.2, el slot `## J. Juicio` con la sola línea `(lo rellena FASE L)`, el encabezado `## Registro por fase` y la sección `### FASE 0: arranque, log, punto de retorno y calibraciones` abierta con `dato: inicio <hora del paso 1>`, debajo la declaración de la excepción de pre-registro de los pasos 1 a 3 y sus resultados como `dato:` (directorio = raíz: sí o no; `<TMP>` creado bajo `/tmp/`, sin su valor; testigo escrito, leído y editado; el mensaje de lanzamiento de §12, sus cuatro líneas unidas por ` / `; más cualquier `dato: lectura previa`). Luego, antes de cualquier `<MEDIR>`, la **primera medición de H3**, con pre-registro a mano (segunda excepción de §0.4): una edición del log escribe `comando: bash -c 'for f in encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R; do git -C ../herramientas_dev hash-object $f; done'` y `esperado:` con los cuatro blobs de §3 en ese orden, unidos por ` / `; en otra tanda se corre el comando, y su salida, unida igual, se anexa en otra tanda como `obtenido: <salida> (escrito después: FASE 0)`. Una diferencia aplica la condición 3. (`medir.R` aún no está verificado y no puede medirse a sí mismo.) Después, `<MEDIR>` con `--comando='grep -c "$(printf "\r")" <LOG>'` → `0` (rama: otro número es `dato:` y duda, y la sesión sigue); y `<MEDIR>` con `--comando='grep -c "$(printf "\r")" <EXP>/50_encargo.md'` → `0` (con CRLF el extractor da piezas distintas; otro número aplica la condición 12).
5. **Piezas.** Primero, como comando de una línea (escritura, sin pre-registro), `sed -n '/^<!-- pieza:extraer.sh -->$/,/^<!-- fin:extraer.sh -->$/p' <EXP>/50_encargo.md | sed '1,2d' | sed '$d' | sed '$d' > <TMP>/extraer.sh`; luego `<MEDIR>` con `--comando='md5sum <TMP>/extraer.sh | cut -c1-32'` → el md5 de `extraer.sh` de §7. Luego, en tandas separadas, `<MEDIR>` con `--comando='for p in arbol.sh atrib.sh staged.sh alcance.sh privacidad.sh anclas.sh senal.sh entorno.sh esfuerzo.sh parse.sh aviso.sh; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 11 md5 de §7 de esas piezas, en ese orden, unidos por ` / `; `<MEDIR>` con `--comando='for p in pipeline.sh pruebas.sh alertas.sh cobertura.sh tray.sh slep.sh verificar_slep.R trayv.sh verificar_tray.R conjunto.sh slep.patch; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 11 md5 de §7 de esas piezas, en ese orden. Luego `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_alcance.txt <A>/50_0_alcance.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='for f in <TMP>/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok'` → `sintaxis_ok`. Calibración del extractor: `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md no_existe <TMP>/vacio.txt'` → `d41d8cd98f00b204e9800998ecf8427e`.
6. **Precondiciones, un `<MEDIR>` por tanda:**
   - `git rev-parse --abbrev-ref HEAD` → `main`;
   - `git rev-parse --short HEAD` → `128ecd9`;
   - `git diff --no-renames --name-only abb5e5a HEAD | grep -v 20261216_slep_traspaso_2027_bis/ | grep -vx 50_documentacion/encargos/50_indice_encargos.md | wc -l` → `0` (entre el `deploy(motor)` de los 11 SLEP y `<H0>` solo cambiaron el índice de encargos y el expediente de ese encargo);
   - `git cat-file -t cdec05a` → `commit` (la referencia de 🔒1 existe antes de commitear T1);
   - `git rev-list --left-right --count @{u}...HEAD` → `0	0` (sin `fetch`: la referencia local de `origin/main` es la del push del titular, que publicó `128ecd9`);
   - `git remote get-url origin` → `https://github.com/tomgc/slep_categoria_desempeno.git`;
   - `bash <TMP>/arbol.sh` → `arbol 0` (la compuerta es solo `arbol 0`; la salida completa de `git status --porcelain --no-renames --untracked-files=all` se anota además como `dato:` y trae las tres líneas del expediente, `?? <EXP>/50_encargo.md`, `?? <EXP>/50_log.md` y `?? <EXP>/anexos/50_0_alcance.txt`, más los registros de la sesión 36 de §1, de 1 a 2);
   - `git stash list | wc -l` → `0`;
   - `git worktree list | wc -l` → `1`;
   - `grep -m1 ^sesion_abierta: 50_documentacion/activa/ESTADO.md` → `sesion_abierta: true`.
   Además, como `dato:`: los archivos de memoria de Claude Code cargados al iniciar, según lo que la propia sesión ve en su contexto (no hay comando que lo mida): ninguno fuera del `CLAUDE.md` del repositorio, y la línea «Memoria automática de Claude Code: apagada.» presente en el mensaje de lanzamiento (si falta esa línea, condición 12; un archivo o una instrucción de memoria que inyecta el entorno es `dato:` y va a «Desviaciones», §0.3).
   Después: `md5sum <EXP>/50_encargo.md` (`dato:`; la forma exacta de su salida se anota para §6.3 paso 3, y sus primeros 32 caracteres, entre comillas, son `encargo_md5` en la ficha); el anexo de auditoría de este encargo → `auditoria_redaccion` en la ficha; commit `docs(encargo)` solo de `<EXP>/50_encargo.md` (§6.2, esperado del `diff --cached`: `A	50_documentacion/encargos/202612/20261216_slep_dc1_cartera/50_encargo.md`); `git rev-parse --short HEAD` → `hash_inicial` en la ficha y en esta sección (`dato:`). Luego `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`.
7. **H2 (entorno).** Primero `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_entorno_esperado.txt <A>/50_0_entorno_esperado.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=<A>/50_0_entorno_esperado.txt | tail -1'` → `comparadas: 6 | difieren: 0` (sistema Windows, `Rscript` en el PATH, R 4.5, locale UTF-8, `bash` y `git` presentes; rama: `r_version` distinta de 4.5 vuelve a aplicar la condición 12). Luego `<MEDIR>` con `--comando='bash <TMP>/esfuerzo.sh'` → `ausente` (`CLAUDE_CODE_EFFORT_LEVEL` manda sobre el esfuerzo del lanzamiento; la sonda solo dice si está definida, no su valor). Las claves completas, con `claude:`, la versión de R y `var.LC_CTYPE`, quedan como `dato:` con una segunda corrida sin `tail`, como comando simple; la clave `claude` no se compara porque desde R en Windows puede salir `no_medible` sin que falte Claude Code. Ramas: `esfuerzo.sh` con `high` es `dato:` y la sesión sigue (es el esfuerzo de `EJECUCIÓN:`); con otro valor aplica la condición 12; `locale_ctype` distinta de `Spanish_Chile.utf8` es `dato:`.
8. **H3 (kit), segunda medición.** `<MEDIR>` con `--comando='git --no-optional-locks -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R | wc -l'` → `0`. La primera medición de H3 va en el paso 4, antes de usar `medir.R`.
9. **H4 (anclas).** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 8 valores de la columna «md5 en `<H0>`» de §3, en ese orden, unidos por ` / `; y `<MEDIR>` con `--comando='ls 40_salidas/intermedios'` → `categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet`. Otra salida aplica la condición 4.
10. **H5 (entorno de ejecución).** `<MEDIR>` con `--comando='bash <TMP>/entorno.sh <TMP>'` → `paquetes TRUE`. Rama (condición 6): `paquetes FALSE` → T2 queda no ejecutada (rama de paquetes). Luego `<MEDIR>` con `--comando='date +%Y'` → `2026` (el año que fija `ANIO_EN_CURSO`; rama: otro año es `dato:`, los esperados de T1 paso 4 y de `anio_en_curso` en T2 paso 3 cambian y esas mediciones quedan como duda, sin congelar).
11. **H6 (calibraciones)**, sobre el árbol sin cambios. Primero, con la herramienta de escritura en `<TMPW>`: `atrib_plantado.txt` con las dos líneas `Co-Authored-By: x` y `texto`; `arbol_plantado.txt` con las cuatro líneas `?? 50_documentacion/andamios/20261216_pendientes_sesion36.md`, `?? x.txt`, ` M .gitignore` y `?? 50_documentacion/encargos/202612/20261216_slep_dc1_cartera/50_log.md`. Luego, dos comandos de una línea, cada uno en su tanda (el RUT y el correo se arman en tiempo de ejecución para que el encargo versionado no los contenga): `bash -c 'printf "texto %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/staged_plantado.txt; printf "Co-Authored-By: Claude <noreply@%s.com>\n" anthropic >> <TMP>/staged_plantado.txt'`; `bash -c 'sed "s/TRAJ_ALTURA_BASE = 7;/TRAJ_ALTURA_BASE = 8;/" 30_procesamiento/33_app.jsx > <TMP>/senal_plantado.jsx'`. Luego, un `<MEDIR>` por tanda:
    - `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; y la base `bash <TMP>/atrib.sh 128ecd9 HEAD` → `atribucion 0` (incluye el commit `docs(encargo)`);
    - `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`;
    - `bash <TMP>/arbol.sh archivo <TMP>/arbol_plantado.txt` → `arbol 2 / ?? x.txt / M .gitignore`;
    - `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 20`; y la base `bash <TMP>/alcance.sh 128ecd9 HEAD <A>/50_0_alcance.txt` → `fuera 0` (el diff trae `<EXP>/50_encargo.md`, que el filtro del expediente descarta);
    - 🔒6: `git diff --no-renames --name-status ce65caa c5a1b16 -- 20_insumos 40_salidas` → `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx`;
    - 🔒2: `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`; y la base `bash <TMP>/senal.sh` → `senal 6`;
    - 🔒8: `md5sum <TMP>/senal_plantado.jsx | cut -c1-32` → `2fc42e62b0f11644e2c1f6f0dc57f578`; y la base, el comando de 🔒8 de §4 → sus tres md5;
    - el aviso en `<H0>`, que ya tiene el bloque de constantes desde `6e99ae6`: `bash <TMP>/aviso.sh <TMP>` → `2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1` (los casos 2025L y 2024L son su control positivo; el parche no toca el bloque);
    - `bash <TMP>/privacidad.sh <TMP>/priv` sobre un expediente plantado: antes, en su tanda, como comando de una línea, `bash -c 'mkdir -p <TMP>/priv/anexos; printf "rut %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/priv/50_log.md; printf "\342\200\224\n" >> <TMP>/priv/50_log.md; printf "ruta %s:/U%s/x\n" C sers > <TMP>/priv/anexos/plantado.txt'`; esperado `rut_codigo=0 raya=1 rutas_codigo=0`.
12. **Cierre de FASE 0.** La sección se cierra con cada premisa de §1 medida o marcada «se mide en Tn», la rama de H5 que aplicó (ninguna o de paquetes), el modo automático de permisos como viñeta sangrada bajo «Intervenciones humanas:» y `dato: fin`.

### 8.1 T1 (FASE 1): paso 30 y decisión

1. **Parche, comprobación.** `<MEDIR>` con `--comando='git apply --check <TMP>/slep.patch; echo "rc $?"'` → `rc 0`. Otra salida aplica la condición 7: T1 se congela y T2 queda no ejecutada (depende de T1).
2. **Parche, aplicación (autorización 4):** `git apply <TMP>/slep.patch` (comando, sin pre-registro; §0.4).
3. **md5 de lo instalado.** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 8 valores de §3: para los dos archivos de T1, los de la columna «después (T1)»; para los demás, los de `<H0>`; en el orden de §3, unidos por ` / `. Un valor distinto congela T1 (residual), y T2 queda no ejecutada.
4. **Sintaxis y aviso.** `<MEDIR>` con `--comando='bash <TMP>/parse.sh'` → `parse_ok`; y `<MEDIR>` con `--comando='bash <TMP>/aviso.sh <TMP>'` → `2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1` (el bloque, que el parche no toca, no avisa con el año en curso, avisa con otro año y se detiene con un año anterior al del directorio; es regresión; fuente: el contenedor). Su calibración va en FASE 0 paso 11. Rama: con `date +%Y` distinto de `2026` en H5, la salida es `dato:` y duda, sin congelar (con 2027, el esperado del bloque sería `2026L avisos 1 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1`). Otra salida congela T1.
5. **Commit T1** (§6.3 paso 3 y luego §6.2): `git add -- 30_procesamiento/30_construir_auxiliares.R 50_documentacion/activa/decisiones/20261216_decision_slep_traspaso_2027.md`; esperado de `git diff --cached --name-status --no-renames`: `M	30_procesamiento/30_construir_auxiliares.R / M	50_documentacion/activa/decisiones/20261216_decision_slep_traspaso_2027.md` (el separador entre la letra y la ruta es un tabulador). El hash del commit es `hash_t1` (`dato:`).
6. **Cierre de T1:** 🔒1 (vacío), 🔒2, 🔒3, 🔒5, 🔒6 (vacío) y 🔒8; §6.3 paso 4.

### 8.2 T2 (FASE 2): regeneración, verificación y commit del motor y la vista

Requiere T1 completada y la rama de paquetes sin aplicar; si no, queda no ejecutada y abre su sección con ese estado.

1. **Referencias.** Cada uno en su tanda (comandos, autorización 3): `git show cdec05a:docs/index.html > <TMP>/ref.html`, `git show 053656f:docs/index.html > <TMP>/viejo.html`, `git show cdec05a:docs/trayectorias.html > <TMP>/tray_ref.html`, `git show <hash_inicial>:docs/index.html > <TMP>/previo.html`, `git show <hash_inicial>:docs/trayectorias.html > <TMP>/tray_previo.html` y `cp 40_salidas/intermedios/sleps_chile.parquet <TMP>/sleps_previo.parquet`. Luego `<MEDIR>` con `--comando='md5sum <TMP>/ref.html <TMP>/viejo.html <TMP>/tray_ref.html <TMP>/previo.html <TMP>/tray_previo.html | cut -c1-32'` → `2410437ac194aad37b0284fccd4f5788 / a89e47e09499022a2d2ac121b63796fd / 493a43975617c9c7b7cc58a653a06e0b / ba8fab9c290f2a6770a90d72c184e435 / 30e2dca0d4ac024a34f24657d8e52b4b` (el motor publicado antes de los SLEP 2027, el anterior a 2026, la vista publicada antes de los SLEP 2027 y el motor y la vista de `<H0>`; fuente: `git show` y `md5sum` por el puente).
2. **Calibraciones, antes del pipeline.** Un `<MEDIR>` por tanda, con `--timeout=560`, con los esperados de §4 🔒1: `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/ref.html`; `bash <TMP>/slep.sh <TMP> <TMP>/viejo.html <TMP>/ref.html`; `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/viejo.html`; `bash <TMP>/slep.sh <TMP> <TMP>/previo.html <TMP>/ref.html`; `bash <TMP>/trayv.sh <TMP> <TMP>/tray_ref.html <TMP>/tray_ref.html`; `bash <TMP>/trayv.sh <TMP> <TMP>/tray_previo.html <TMP>/tray_ref.html`; y `bash <TMP>/conjunto.sh <TMP> <TMP>/sleps_previo.parquet`. Luego, como comando de una línea en su tanda (autorización 1), `bash -c 'sed "s/\"n\":\[42,45,46,46,8,8,8\]/\"n\":[43,45,46,46,8,8,8]/; s/\"anios\":\[2016,/\"anios\":[2015,/" <TMP>/tray_ref.html > <TMP>/tray_plantado.html'` (cambia dos bytes: el primer conteo de un SLEP de 2018 y el primer año), y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/trayv.sh <TMP> <TMP>/tray_plantado.html <TMP>/tray_ref.html'` → la calibración de la vista plantada (§4). Luego `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/tray.sh <TMP>'` → la calibración de la prueba de trayectorias (§4, 🔒7). Una salida distinta en una de las ocho de 🔒1 congela T2 (la sonda no discrimina), sin correr el pipeline; la de `conjunto.sh` sobre la copia tiene rama: otra salida es `dato:` y la tarea sigue (los intermedios de la estación pueden no ser los de `abb5e5a`), y FASE R la juzga ADVIERTE. Rama de la de trayectorias: otra salida (los intermedios de la estación pueden no ser los de `<H0>`) es `dato:` y la tarea sigue; FASE R la juzga ADVIERTE.
3. **Pipeline (autorización 5).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pipeline.sh <TMP>'` → `rc 0 / ok_pasos 5 / avisos 1 / anio_en_curso 0 / OK: 45 SLEPs - 216 comunas - 3057 establecimientos. / Incluye 19 SLEP(s) con traspaso prospectivo 2026 a 2027 (RBDs municipales). / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026) / 35_generar_trayectorias.R: OK. SLEP 45 (filas 317), referente 7 filas, anios 2016 2017 2018 2019 2026, region inicial 5 (8 SLEP)` (fuente: el contenedor, `run_all()` con el parche, salvo `avisos 1`, el aviso de `fs` que emitió la estación en `20261216_slep_traspaso_2027_bis`). Después, siempre y una sola vez, `grep -iE -A1 "warning|advertencia|aviso" <TMP>/run_all.txt` (comando simple, en su tanda) va como `dato:`: el aviso esperado es `package 'fs' was built under R version 4.5.3`. Ramas: si solo difiere `avisos`, o el aviso es otro, ese `dato:` basta y la tarea sigue (FASE R lo juzga ADVIERTE; si el aviso es el de `ANIO_EN_CURSO`, el año del sistema no es 2026 y se declara; un aviso «package ... was built under R version», posible con R 4.5.2, es `dato:` con el nombre del paquete); un `anio_en_curso` distinto de 0 es `dato:` y duda (el año del sistema no es 2026) y la tarea sigue; un `rc` distinto de 0 o un paso sin OK congela T2, con las últimas 20 líneas de `<TMP>/run_all.txt` en `<A>/50_t2_run_all_cola.txt` (antes, `wc -l < <TMP>/run_all.txt` como comando simple, para leer con la herramienta de lectura desde ese `offset` en `<TMPW>/run_all.txt`; se escriben con la de escritura, con las rutas personales reemplazadas por `<HOME>`). Si T2 se congela después de este paso, va además un `dato:` y una línea `residuo:` por cada ruta que imprima `git status --porcelain --no-renames -- docs` (el paso 33 escribe `docs/index.html` antes de que corra el paso 35), más `40_salidas/` (ignorada), regenerada con el código de T1.
4. **Payload y conjunto (🔒1).** Las tres mediciones de 🔒1 desde T2 (§4), motor, vista y conjunto, cada una en su tanda. Otra salida es 🔒1 en FALLA: T2 se congela sin commit (condición 8) y `docs/index.html` y `docs/trayectorias.html` quedan como `residuo:`.
5. **Pruebas (🔒7).** Las cuatro mediciones de 🔒7 (§4), cada una en su tanda. Otra salida congela T2 sin commit, con `docs/index.html` y `docs/trayectorias.html` como `residuo:`, y con la tabla de familias de `<TMP>/auditoria.txt`, el mensaje de `<TMP>/spot.txt`, la última línea de `<TMP>/alertas.txt`, las últimas 5 de `<TMP>/cobertura.txt` o las de `<TMP>/tray.txt` resumidos en un `dato:`.
6. **Árbol de la tarea.** `<MEDIR>` con `--comando='git status --porcelain --no-renames --untracked-files=all -- docs 40_salidas tests'` → ` M docs/index.html /  M docs/trayectorias.html`, con el espacio inicial de cada línea (las salidas de `40_salidas/` y `tests/reportes/` están ignoradas).
7. **Commit T2** (§6.3 paso 3 y luego §6.2): `git add -- docs/index.html docs/trayectorias.html`; esperado de `git diff --cached --name-status --no-renames`: `M	docs/index.html / M	docs/trayectorias.html`. El hash del commit es `hash_t2` (`dato:`).
8. **Cierre de T2:** 🔒1 (payload, forma de T2), 🔒2, 🔒3, 🔒5, 🔒6 (vacío) y 🔒8; §6.3 paso 4.

### 8.3 FASE R: auditoría propia y reparación (penúltima, obligatoria)

Corre siempre, después de la última tarea (congeladas incluidas) y antes de FASE L; ninguna tarea del grafo la tiene por descendiente. Regla de oro: **la reparación cambia el trabajo, nunca el criterio, la tolerancia, el valor esperado ni la meta.** Abre `### FASE R: auditoría y reparación` con `dato: inicio`. Pasos, en orden:

1. **Inventario de afirmaciones auditables.** Se deriva del log, no de la memoria: cada `Verificación:` y cada cifra de las secciones por fase, cada 🔒 con su comando y el alcance global. Se numera (`R-01`, `R-02`, ...) y se escribe en `<A>/50_r_inventario.txt` y en el log **antes** de auditar nada: lo que no está en el inventario no se auditó. `R-01` es el autoinforme sobre §0.3: «ningún archivo fuera del repositorio ni de `<TMP>` leído o escrito por iniciativa propia, salvo la autorización 2, y ningún `.R` ni `.sh` que una fase no ordene», re-derivado repasando la lista de llamadas. `R-02` es el arranque: «antes de la llamada de `mktemp` solo hubo la lectura de FASE 0 paso 0, sin la shell». `R-03` es la disciplina de tandas: «ninguna tanda con dos `<MEDIR>`, con un `<MEDIR>` y una edición del log, ni con dos llamadas dependientes», re-derivada repasando la lista de llamadas.
2. **Re-derivación independiente:** cada afirmación se re-deriva con un comando distinto del que la produjo, con su `esperado:` previo: (a) `git show HEAD:docs/index.html > <TMP>/publicado.html` (comando en su tanda, autorización 3) y, con `--timeout=560`, `bash <TMP>/slep.sh <TMP> <TMP>/publicado.html <TMP>/ref.html` → el esperado de 🔒1 desde T2 (el blob commiteado, no el disco); (b) `git cat-file -t HEAD:50_documentacion/activa/decisiones/20261216_decision_slep_traspaso_2027.md` → `blob`; (c) `git show HEAD:30_procesamiento/30_construir_auxiliares.R | md5sum | cut -c1-32` → `8e2f27c2b80cf8fb15e10963cdfcbbea`; (d) `git log --format=%s <hash_inicial>..HEAD` → los asuntos en orden inverso, unidos por ` / `: los `fix(auditoria)` que existan, el de T2 y el de T1; (e) `git show HEAD:docs/trayectorias.html > <TMP>/tray_publicado.html` (comando en su tanda, autorización 3) y, con `--timeout=560`, `bash <TMP>/trayv.sh <TMP> <TMP>/tray_publicado.html <TMP>/tray_ref.html` → el esperado de la vista de 🔒1 desde T2; (f) `git grep -c -F agno_mes_traspaso_educ HEAD -- 30_procesamiento/30_construir_auxiliares.R` → `HEAD:30_procesamiento/30_construir_auxiliares.R:3` y, en otra tanda, `git grep -c -F agno_traspaso_educ HEAD -- 30_procesamiento/30_construir_auxiliares.R` → `HEAD:30_procesamiento/30_construir_auxiliares.R:1` (la única línea con la columna anterior, aun sin distinguir mayúsculas, es el comentario que dice que no se usa; el comentario de constantes pasa a decir «anio de traspaso (D-C1)»; fuente: la réplica). **Filas de texto:** la afirmación «el texto instalado es el auditado» se re-deriva por md5, pero «el texto instalado no contradice el resto del archivo ni sus reglas» se juzga releyendo el diff de cada archivo de T1 contra su blob de partida, archivo por archivo (`git diff --no-renames <hash_inicial> HEAD -- <ruta>`, una llamada por archivo), una sola vez: la identidad de md5 no la reemplaza. Las demás filas del inventario se re-derivan con los comandos de los pasos 3 a 5 de esta fase. Si T2 no se commiteó, (a) y (e) se omiten y se declaran; si T1 no se commiteó, sus re-derivaciones dan el estado de `<H0>` y se declaran. Panel adversarial: no aplica (subagentes 0, por contrato).
3. **Invariantes 🔒:** el comando de 🔒1 a 🔒3, 🔒5, 🔒6 y 🔒8 (§4), PASA o FALLA con salida literal; 🔒4 con las mediciones previas a cada commit (§4); 🔒7 corre una sola vez, en el paso 5.
4. **Alcance global:** 🔒5; `bash <TMP>/arbol.sh` → `arbol 0`, o, si una tarea se congeló, `arbol <n>` con exactamente las rutas declaradas como `residuo:` (rama); cualquier otra ruta no commiteada, salvo el log, `<A>`, `.claude/settings.local.json` y los registros de la sesión 36, es hallazgo y no se limpia; y `md5sum <EXP>/50_encargo.md` igual a la forma completa que imprimió FASE 0 paso 6 (sus primeros 32 caracteres son `encargo_md5`), o BLOQUEA.
5. **Regresión completa:** `bash <TMP>/parse.sh` → `parse_ok`; y 🔒7 con sus cuatro mediciones (§4), con `esperado:` y `obtenido:` (si T2 no corrió, se declara no aplicable).
6. **Control positivo de la propia auditoría**, sobre copias en `<TMP>`, nunca sobre el árbol: (a) `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; (b) `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`; (c) `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 20`; (d) con `--timeout=560`, `bash <TMP>/slep.sh <TMP> <TMP>/viejo.html <TMP>/ref.html` → la segunda calibración de 🔒1 (§4); (e) con `--timeout=560`, `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/viejo.html` → la tercera; (f) con `--timeout=560`, `bash <TMP>/trayv.sh <TMP> <TMP>/tray_ref.html docs/trayectorias.html` → la calibración de la vista con los argumentos invertidos (§4); (g) con `--timeout=560`, `bash <TMP>/trayv.sh <TMP> <TMP>/tray_plantado.html <TMP>/tray_ref.html` → la de la vista plantada; (h) con `--timeout=560`, `bash <TMP>/conjunto.sh <TMP> <TMP>/sleps_previo.parquet` → la calibración del conjunto (§4). Rama: si T2 no llegó a sus pasos 1 y 2, los archivos de `<TMP>` que esos pasos crean no existen y (d) a (h) se declaran no aplicables (ADVIERTE), como el paso 5; si T2 no corrió el pipeline, (f) tampoco aplica. Una auditoría que solo confirmó no auditó.
7. **Veredicto por hallazgo, con severidad:**
   - **BLOQUEA:** gobernanza de datos, 🔒 en FALLA, datos alterados, alcance violado, historia divergente, una falta a §0.3. No se repara: se congela la tarea de origen, se registra como duda con pregunta cerrada (una falta a §0.3 no congela ni revierte tareas), y si compromete el repositorio completo se detiene la sesión y se pasa a FASE L.
   - **REPARA:** defecto del propio trabajo, dentro del ALCANCE, que no toca un 🔒 y tiene verificación calibrada disponible (nunca una edición del código instalado, que es del redactor). Se corrige en el ciclo del paso 8.
   - **ADVIERTE:** discrepancia sin efecto sobre la meta ni los invariantes, o riesgo que esta sesión no puede medir (también una lectura previa de §0.4, una rama tomada y una tanda con dos llamadas). Se registra, no se corrige.

   Sin hallazgos: «0 hallazgos» se declara junto con el control positivo del paso 6, o no se declara.
8. **Ciclo de reparación (máximo 2 ciclos):** por cada REPARA, (a) causa raíz, no síntoma; (b) fix quirúrgico dentro del ALCANCE; (c) re-verificación con el mismo chequeo que lo detectó, que ahora debe pasar, y con uno distinto; (d) regresión; (e) commit propio `fix(auditoria): R-NN <hallazgo>` (§6.2); (f) fila en la tabla de auditoría. Cerrado el ciclo, se repiten los pasos 2 a 5 sobre lo tocado: las reparaciones también se auditan. Un hallazgo que sobrevive al segundo ciclo, o cuya reparación destapa un hallazgo nuevo en otra parte, se congela y se registra como pendiente.
9. **Prohibiciones de la fase:** ajustar un criterio, una tolerancia o un valor esperado para que pase; ampliar un ALCANCE; tocar un 🔒; borrar o editar evidencia ya escrita en el log; reparar un BLOQUEA; lanzar la reparación en un subagente; editar a mano el código que instaló el parche; escribir un `.R` o `.sh` que no sea pieza de §7.
10. **Salida:** la tabla de auditoría en el log, **una fila por hallazgo** (nunca dos hallazgos en una fila; los conteos B/R/A del bloque J y `fase_r` de la ficha cuentan las filas de la tabla con esa severidad, que es lo que cruza el validador), con las columnas fijas `id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación`, toda barra dentro de una celda escapada (`\|`), y el veredicto global: `APROBADO` (sin BLOQUEA ni REPARA abierto), `APROBADO CON ADVERTENCIAS`, `OBSERVADO` (REPARA abiertos tras dos ciclos) o `BLOQUEADO`. El veredicto va al bloque J. La sección se cierra con `dato: fin`.

### 8.4 FASE L: cierre del log (última, obligatoria)

Corre siempre, también con tareas congeladas o FASE R `BLOQUEADO`. No lleva sección `###` propia: su contenido es `## Cierre` (§9.4). Pasos, en orden:

1. **Estado del árbol:** `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0` (rama: si una tarea se congeló, `arbol <n>` con exactamente las rutas declaradas como `residuo:`), anexado al final de la sección de FASE R (o de la última sección `### FASE`). Otra cosa es hallazgo en `## Cierre`.
2. **Cierre del log:** primero `bash -c 'date -Iseconds'` → `fin` (`dato:` al final de la sección de FASE R; el punto 13 de `## Cierre`, la duración del bloque J y la ficha la citan). Luego se anexa `## Cierre` con los trece puntos de §9.4 (incluido el registro único de errores y el sondeo del protocolo: por cada regla de este encargo o del protocolo que costó más de una llamada, «¿la regla evitó un riesgo real en esta corrida?»; un «no» es una fila de origen `protocolo` con el costo medido).
3. **Bloque J** (§9.5): antes, `git rev-parse --short HEAD` → `hash_final` (`dato:`). Se reemplaza la línea `(lo rellena FASE L)` por los quince campos, copiando del detalle, con la herramienta de edición.
4. **Ficha** (§9.1): `fin` con el valor del paso 2, `hash_final` con el valor del paso 3, y las demás claves desde el detalle, con las correspondencias de §9.1. Ninguna queda `null`; lo no medible es `no_medible`.
5. **Validación de la ficha:** primero `<MEDIR>` con `--comando='test -f ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R; echo "rc $?"'` → `rc 0`; luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=<LOG>; echo "rc $?"'` → `valida 50_documentacion/encargos/202612/20261216_slep_dc1_cartera / rc 0`. Código 1: se corrigen las claves desde el detalle y se valida otra vez (un reintento); si persiste, se declara en `## Cierre`. Script ausente o código 2: `ficha: no validada (<causa>)` en `## Cierre`.
6. **Privacidad del expediente:** `<MEDIR>` con `--comando='bash <TMP>/privacidad.sh 50_documentacion/encargos/202612/20261216_slep_dc1_cartera'` → `rut_codigo=1 raya=0 rutas_codigo=1`; y una lectura del log y de los anexos confirma que no traen filas de datos ni nombres de personas. Un RUT se reemplaza por un conteo o un hash antes del commit, y la sustitución se declara en `## Cierre`. Con `raya` distinta de 0, el log no se edita: se declara en `## Cierre` (ADVIERTE). Si un anexo propio da coincidencia de ruta, se reemplazan en él la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` con la herramienta de edición, se declara y se mide otra vez; si la coincidencia está en el log o persiste, se declara en `## Cierre`.
7. **Verificación del archivo** (exenta de pre-registro: sus valores esperados los fija esta regla, y una línea `esperado:` propia alteraría el conteo que mide; van como líneas `dato:`): `wc -c < <LOG>` y `wc -l < <LOG>` (sin `ls -l`, que trae la cuenta del titular; su salida va solo al reporte, §10); `head -1 <LOG>` = `---`; el archivo termina en salto de línea (`[ "$(tail -c 1 <LOG> | wc -l)" -eq 1 ] && echo fin_ok`, para que `wc -l` cuente bien); `grep -c '^### FASE' <LOG>` = 4 (FASE 0, 1, 2 y R; una tarea no ejecutada aporta igual su sección con `Estado: no ejecutada`); paridad: `grep -c '^esperado:'` más `grep -c '^- faltante: esperado de'` = `grep -c '^obtenido:'`; `grep -c '^## J' <LOG>` = 1 con el bloque relleno; y `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --revisar=<LOG>`, cuya línea va como `dato:`. Si un conteo difiere, lo faltante se anexa dentro de `## Cierre` como `- faltante: <FASE N o línea>` con su estado real (nunca como sección `###` después del cierre); el chequeo de secciones se da por cumplido cuando lo contado más esas líneas iguala lo esperado. Un `obtenido:` faltante se repone, en la línea siguiente a su `- faltante:`, como `obtenido: no_medible (faltante: <qué>)`; un `esperado:` faltante se declara con `- faltante: esperado de <qué>`. Las mediciones de este paso van en líneas `dato:`, nunca con `esperado:` ni `obtenido:`; las que se escriben en `## Cierre` después de medir llevan `(escrito después: FASE L)`, declarado. No se ajusta el conteo de otro modo. Cada `esperado:` hecho fuera de `medir.R` que este encargo no declaró como excepción (§0.4) es una fila de origen `ejecucion` del registro.
8. **Índice y commit, siempre:** `git add --` del log y de cada archivo de `<A>`; `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --escribir` **después** del `git add` del log; `git add -- 50_documentacion/encargos/50_indice_encargos.md` si `git status --porcelain --no-renames -- 50_documentacion/encargos/50_indice_encargos.md` no está vacío. Luego `git diff --cached --no-renames --name-only` (comando simple) igual a esa lista y `git commit -m "docs(log): slep 2027 con la regla de cartera d-c1 (sesion 36)" -- <esa lista>`. Sin `esperado:`.
9. **Estado de cierre declarado:** hash del `docs(log)` (`git log -1 --format=%h`), en el reporte, nunca en el log. Luego `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>` para el bloque 80/20 del reporte (§10).

---

## 9. Plantillas del log (protocolo §4, v1.16)

### 9.1 Ficha (YAML al inicio del archivo)

```yaml
---
expediente: 50_documentacion/encargos/202612/20261216_slep_dc1_cartera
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

Van entre comillas: `push`, `completa`, los hashes, `encargo_md5` y `fase_r.veredicto`. Correspondencias: `auditoria_redaccion` del anexo de este encargo (`bloquea`, `corregir` y `menor` suman las líneas `- Ronda N:`; `menor_abiertos` de `- Abiertos:`; `completa` `"si"` si el anexo dice `completa`); `resultado_meta` y `tareas` del bloque J (`cumplida` si T1 y T2 quedaron completadas con 🔒1 y 🔒7 en PASA; `parcial` si T1 quedó completada y T2 no; `no_cumplida` en cualquier otro caso); `fase_r` de la tabla de FASE R; `invariantes` del punto 4 de `## Cierre` (total 8); `errores_por_origen` = filas del registro único por origen (la fila `ninguno` no cuenta); `dudas_abiertas` e `intervenciones_humanas` = líneas `- duda: ` e `- intervencion: ` de `## Cierre`; `compactaciones_contexto.fases` es una lista (`[]` si `n` es 0); `subagentes` = `{opus: 0, intermedios: 0}`; `ejecucion` = `{celda: C-INS, modelo: claude-opus-5-5, esfuerzo: high, orquestacion: secuencial}`; `tiempos`: `estimacion_min: sin_base`, `duracion_min` = minutos de `fin` menos `inicio`, redondeados, `espera_humana_min: no_medible`, `duracion_activa_min` = la suma de las duraciones de las fases, o `no_medible`, y `desvio_estimacion: no_medible`; `push` = `"no"`.

### 9.2 Encabezado (entre la ficha y `## J. Juicio`)

Título `# Log: SLEP con traspaso 2027 con la regla de cartera D-C1 (sesión 36)`; meta en una línea: «El motor y la vista quedan con los 9 SLEP 2027 de la regla de cartera D-C1, el mismo conjunto que `slep_simce_adecuado` y `slep_idps`; filas publicadas antes de los SLEP 2027 sin cambio»; fecha (la hora del paso 1); repo y rama (`main`); `EXPEDIENTE:` y `ORIGEN:` (ninguno); ENTORNO (estación Windows, bash de Git para Windows, R con la versión medida en H2 y biblioteca global, raíz del repositorio, lanzamiento con herdr en modo automático de permisos); `EJECUCIÓN:` y `ESTIMACIÓN:` copiadas de este encargo y la orquestación real de la sesión (`subagentes usados: 0, por contrato`); `AUDITORÍA DE REDACCIÓN:` copiada de este encargo; «FASE −1: no aplica (modo automático de permisos)»; la línea `- **Grafo:** T1 (paso 30 y decisión); T2 (regeneración, verificación y commit del motor y la vista) requiere T1; FASE R y FASE L fuera del grafo`; «sin subagentes»; topes (3, 2, 1); «`<TMP>` y `<TMPW>`: medidos en FASE 0» (sin su valor).

### 9.3 Rótulos de cada sección `### FASE N`

Los títulos son literales: `### FASE 0: arranque, log, punto de retorno y calibraciones`, `### FASE 1: T1, paso 30 y decisión`, `### FASE 2: T2, regeneración, verificación y commit del motor y la vista` y `### FASE R: auditoría y reparación`. Con el rótulo en la línea y «ninguno» cuando no hay: Estado; Commits; Cambios sustantivos; Verificación (las líneas `medir:`, `esperado:` y `obtenido:`); Alcance; Regresión; Subagentes («sin subagentes»); Bugs; Decisiones autónomas (con la alternativa descartada y su reversibilidad); Errores propios (`EP-NN`); Defectos del encargo (`DE-NN`: cita, qué ocurrió, qué debió decir, tipo); Fricciones de entorno (`FE-NN`, viñeta sangrada `  - <qué> → <cómo se sorteó o por qué congeló>`); Intervenciones humanas (viñetas sangradas `  - <hora> <qué>`); Desviaciones; Dudas (contexto, pregunta CERRADA, qué quedó bloqueado). Las líneas con prefijo `- duda: ` e `- intervencion: ` van solo en `## Cierre`.

### 9.4 `## Cierre` (FASE L)

Un punto por línea, con su número y su rótulo literal al comienzo:

1. Resumen:
2. Inventario de commits: (`git log <hash_inicial>..HEAD --oneline`, una línea por commit, rotulada con su fase)
3. Auditoría de FASE R: tabla (o referencia) con el veredicto.
4. Verificación de invariantes: debajo, una sola línea por invariante, `- 🔒N <nombre>: PASA` o `- 🔒N <nombre>: FALLA (<evidencia>)`, y `FALLA (no medido: <causa>)` para el que no se pudo medir.
5. Decisiones del titular registradas: las de §2 (D36-1 a D36-7 y la regla de cartera D-C1; sin push, PowerShell y pipeline a cargo de Claude Code) y las que tome durante la corrida.
6. Estado de cifras: filas publicadas antes de los SLEP 2027 idénticas y filas agregadas solo de los nueve SLEP nuevos (🔒1, con las líneas de `slep.sh`); el conjunto de sus códigos con el md5 de la regla de cartera (🔒1, con la línea de `conjunto.sh`); en la vista, los 36 SLEP previos idénticos y el referente municipal con la regla que aceptó el titular (D36-5, con la línea de `trayv.sh`); datos versionados intactos (🔒6); pruebas F1 a F4, spot-check, alertas, cobertura vacía y trayectorias (🔒7). Sin nombres de establecimientos: se citan SLEP, RBD y conteos (traspaso v35 §12).
7. Dudas y pendientes consolidados: una línea `- duda: ` por cada duda, con su pregunta cerrada intacta, más los BLOQUEA y los REPARA abiertos; y los pendientes para el traspaso: «compuerta D-C1: el titular publica `slep_simce_adecuado`, `slep_idps` y este producto juntos, después de que la sesión redactora cruce el md5 del conjunto de los tres»; «revisión del titular en el sitio publicado: los nueve SLEP con traspaso 2027 en el filtro SLEP, con sus comunas y la etiqueta "Traspaso 2027", y la cohorte 2027 en la vista de trayectorias, sin Chacabuco ni Los Viñedos»; «`ANIO_EN_CURSO` se actualiza en enero de 2027 (el paso 30 lo avisa), y con ella entran los SLEP con traspaso 2028»; «la misma regla en `slep_paes` y la revisión de `slep_ficha_establecimiento`, que usa `agno_traspaso_educ` para su marca referencial»; «nombrar a los SLEP postergados en la vista, como hizo `slep_simce_adecuado`, es un cambio de forma que necesita el visto bueno del titular».
8. Registro de errores: una sola tabla, una fila por evento de las fases y por cada fila del sondeo del protocolo, con este encabezado fijo:

   | id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
   |---|---|---|---|---|---|---|---|---|---|---|---|

   `origen`: `ejecucion`, `encargo`, `protocolo` o `entorno`; `id`: `EP-NN`, `DE-NN`, `DP-NN` o `FE-NN`. `tipo`: para `encargo`, `premisa_refutada`, `residual_disparada`, `alcance_insuficiente`, `ambiguedad_interpretada`, `insumo_faltante`, `paso_inejecutable`, `texto_instalado_impreciso` o `costo_desproporcionado`; para `protocolo`, `regla_inviable`, `regla_contradictoria`, `regla_ambigua` o `costo_desproporcionado`; para `ejecucion`, `lectura_agrupada`, `medicion_en_tanda`, `medicion_sin_preregistro`, `cifra_sin_medir`, `comando_fuera_de_forma`, `ruta_absoluta`, `edicion_del_log`, `orden_de_pasos`, `esperado_mal_transcrito`, `ficha_invalida`, `invariante_mal_citado` u `otro`; para `entorno`, una palabra en snake_case (`pausa` para toda detención ajena al titular). `costo`: `ninguno`, `rehecho`, `tarea_congelada`, `llamadas_extra <n>` o `minutos <n>`. `escapo_a`: en `encargo`, `capa1`, `conformidad`, `tecnico`, `simulacion`, `segunda_ronda`, `no_detectable` o `ninguna_capa_lo_cubre`; en los demás orígenes, `no_aplica`. `patron`: `PAT-NN`, `PAT-NUEVO-<slug>` u `otro`; `regla_propuesta`: una frase o `ninguna`. Sin eventos: el encabezado y una sola fila cuya primera celda es `ninguno`. En el log, la tabla va sin cercas.
9. Notas para el revisor: qué mirar con ojo crítico.
10. Estado de cierre: qué quedó commiteado (sin push: lo publica el titular después de la evaluación y cuando los tres productos den el mismo conjunto, compuerta D-C1) y qué queda al titular.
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
- Invariantes: <n>/8 PASA; FALLA: <nombres o ninguno>.
- Cifras críticas: <filas previas idénticas y 9 SLEP nuevos con traspaso 2027, 720 RBD, conjunto con md5 `af0f5c2f…`; referente de la vista con la regla aceptada (evidencia: 🔒1) | alterado: cuál y por qué>; pruebas <verdes | cuál falló>.
- Decisiones autónomas de mayor riesgo: hasta 3, irreversibles primero, cada una con la alternativa descartada.
- Desviaciones respecto del encargo: <dónde lo ejecutado difiere de lo escrito | ninguna>.
- Calidad del encargo: <N> defectos (<tipos>); escapo_a: <capa o revisor por defecto> | ninguno.
- Dudas abiertas: <N>; las 3 más bloqueantes con su pregunta cerrada.
- Errores propios: <N> registrados; los que costaron más de un turno.
- Qué debe verificar el revisor por sí mismo: <como mínimo, `git show --stat` de T1 y T2 y el sitio local `docs/index.html`: el filtro SLEP con los nueve SLEP nuevos y sus comunas, sin Chacabuco ni Los Viñedos, y `docs/trayectorias.html` con la cohorte 2027>.
- No publicado / queda al usuario: sin push por contrato (lo publica el titular después de la evaluación y cuando los tres productos den el mismo conjunto, compuerta D-C1); la revisión en el sitio publicado.
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración <hh:mm> (ficha; activa <min | no_medible>); compactaciones de contexto <n>.
```

Las tareas de «Estado por tarea» se separan con `;`. Una tarea congelada o no ejecutada se escribe `T2 no ejecutada (depende de T1)`, `T2 no ejecutada (rama de paquetes)` o `T1 congelada (<condición>)`.

---

## 10. Reporte final

- **Primera línea, sin excepción:** la salida literal de `ls -l <LOG>` y de `wc -l < <LOG>` y el hash del commit `docs(log)` (el reporte no se versiona).
- **Segundo bloque:** el bloque J copiado tal cual del log.
- Después: las líneas de `slep.sh`, `trayv.sh` y `conjunto.sh` de T2, la de `pipeline.sh`, la de `aviso.sh`, la de `pruebas.sh`, la de `alertas.sh`, la de `cobertura.sh` y la de `tray.sh`, en una línea cada una; verificaciones con evidencia; pendientes; todo residuo con sus rutas; la carpeta temporal para que el titular la borre, en su forma de Windows (`<TMPW>`; el reporte no se versiona); todo comando que el reporte proponga al titular va en PowerShell, con `Set-Location -LiteralPath 'C:\GitHub\slep_categoria_desempeno'` y, si corre R, con `$env:RENV_ACTIVATE_PROJECT='FALSE'` y `Rscript --no-init-file` (fila «PowerShell» de §2); y «lo que falló o sorprendió; si nada, decirlo explícitamente».
- **Bloque 80/20, antes de la última línea:** la salida estándar, literal, de `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>`, corrida después del commit `docs(log)`. Claude Code no la redacta ni la edita. Si el indexador falta o sale con un código distinto de `0`, esa posición dice `bloque 80/20: no derivado (<causa>)`.
- **Última línea, literal y obligatoria** (la ruta, el hash y `<N>` se copian de la primera línea):

```text
→ Sesión redactora: lee completo `50_documentacion/encargos/202612/20261216_slep_dc1_cartera/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261216_slep_dc1_cartera/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
```

---

## 11. Exclusiones de la cadena (con su razón)

- **Push:** lo hace el titular después de leer la evaluación del log y cuando los tres productos den el mismo conjunto (compuerta D-C1); con él, GitHub Pages publica el motor y la vista.
- **SLEP con traspaso 2028 y 2029:** entran al actualizar `ANIO_EN_CURSO` (D36-4).
- **Recopilación 2026 del portal de los otros cinco SLEP de la región (#23):** sin acción hasta la base nacional; la vista instalada no la usa.
- **Re-clonar el Mac (#6) y medir `--fg-3` y `--border-2` en los repositorios hermanos (#9):** tareas manuales o de otros repositorios.
- **Los otros repositorios:** `slep_simce_adecuado` y `slep_idps` ya aplican D-C1 (sin push); `slep_paes` y `slep_ficha_establecimiento` van en sus propias sesiones.
- **Nombres de establecimientos con ñ:** esperan que `slep_ficha_establecimiento` amplíe su diccionario D1 y fije el md5 de sus reglas; van en un encargo propio de este repositorio (D36-7).
- **Nombrar a los SLEP postergados en la vista:** es un cambio de forma (🔒8) que necesita el visto bueno del titular (D36-7).
- **Base nacional 2026, archivos de la DEP y particulares subvencionados (#22), con la normalización tolerante de etiquetas del paso 31 y F3 de `auditar_cifras.R`:** siguen a la espera de la base nacional; la sesión redactora los dejó como prioridad siguiente.
- **Documentación (#25):** contrato v2, suite, `gobernanza_datos.md`, D-S33-10 y los tres textos imprecisos del encargo de trayectorias, fuera de este encargo.
- **Último bloque de la ordenación del repositorio (#16, depende de #17) y deudas del kit:** la llamada a `bash` del inventario de versionado en Windows (#17), las reglas de encargos al kit (#26), PAT-14 al catálogo (#11) y `10_locale.R` desfasado en tres repositorios (#12); van a una sesión BIBLIOTECA.

---

## 12. Mensaje de lanzamiento

El titular lanza Claude Code con herdr en la raíz del repositorio (`C:\GitHub\slep_categoria_desempeno`), con el modelo `claude-opus-5-5`, el esfuerzo `high` y el modo automático de permisos (todo `Rscript` del encargo lleva `--no-init-file`, así que renv no se activa). El mensaje es:

```text
Ejecuta el encargo 50_documentacion/encargos/202612/20261216_slep_dc1_cartera/50_encargo.md.
La primera llamada a la shell es la de mktemp.
Memoria automática de Claude Code: apagada.
Lanzado con herdr: modelo claude-opus-5-5, esfuerzo high, modo automático de permisos. Sin push.
```

---

## Anexo de auditoría de redacción
- Nivel: 3 (puntaje 5: C1, C2, C8; según puntaje)
- Rondas: 1 de 3 (ronda 1: un revisor con los papeles de conformidad, técnico y simulación, sobre la diferencia con `20261216_slep_traspaso_2027_bis`, que pasó tres rondas en sus dos versiones y corrió completo en la estación; ronda 2: no corrió: sin BLOQUEA en la ronda 1)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, no_reejecutables 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: D36-1 a D36-7, la regla de cartera D-C1 con su compuerta, pipeline a cargo de Claude Code, lanzamiento con herdr, sin push, sin Agencia, commits sin atribución, comandos en PowerShell; instrucciones del traspaso v35 §12
- Ronda 1: BLOQUEA 0, CORREGIR 4, MENOR 6
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 2
- MENOR abiertos: CF-09, el documento de la regla de cartera en el Project del titular decía «sin push» para este repositorio (se actualiza fuera del encargo; FASE 0 paso 6 mide el estado real); TEC-02, dos líneas nuevas del paso 30 pasan de 80 columnas, con la misma forma que el paso 30 de `slep_simce_adecuado` (decisión del redactor 1)
- Puntos de elección resueltos (niveles 2 y 3): 4
- Límite declarado: lo que no corre en el contenedor Linux de la sesión redactora se mide en la estación: R 4.5.2 de Windows con su biblioteca y el aviso de `fs` (T2 paso 3), el `docs/index.html` de `<H0>` generado por la estación (`ba8fab9c…`, H4 y T2 paso 1) y sus salidas de calibración con 11 SLEP, que salen del log de `20261216_slep_traspaso_2027_bis`, el commit `cdec05a` (la réplica no lo tiene: sus referencias son las de `91df54d`, con los mismos md5), el intermedio de la estación para `conjunto.sh` y la prueba de trayectorias antes del pipeline (con rama), la sonda de entorno, `cygpath` y la forma de Windows del temporal, la cadena Rscript y bash de Git para Windows de medir.R, la conducta del clasificador del modo automático y la validación de la ficha, el índice y el bloque 80/20 de FASE L
- Condición de la sesión: completa

Hallazgos y correcciones de la ronda 1. CORREGIR: CF-01, las filas D36-2 y D36-3 de §2 citaban el parche anterior y `avisos 0` (ahora apuntan a lo instalado en `<H0>` y a la decisión revisada); CF-02, el anexo era el del encargo anterior (reescrito); CF-03, `cdec05a` no tenía premisa ni medición (ahora con su asunto y fuente en §1 y con `git cat-file -t cdec05a` en FASE 0 paso 6 y en la condición 2); CF-04, el comentario de constantes del paso 30 seguía nombrando `AGNO_TRASPASO_EDUC` (el parche lo cambia, con los md5 de §3, FASE R (c) y §7 recalculados y el pipeline simulado otra vez). MENOR corregidos: CF-05 (§0.5 b), CF-06 (alternativa descartada de la decisión), CF-07 (compuerta en §9.4 punto 10 y en el bloque J), CF-08 (tamaño del diff de T1) y TEC-01 (un solo `grep` de avisos en T2 paso 3). El revisor reportó además un incidente propio en la réplica de la sesión redactora (commits de prueba en un worktree compartido), reparado sin efecto sobre el borrador ni sobre la estación.

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| condición 2 (comparación de `<H0>` con `abb5e5a`) | sin caso propio: misma forma que la comparación con `91df54d` del encargo anterior, calibrada con un commit de prueba | no aplica | si (`0` por el puente) |
| condición 2 (`cdec05a` existe) | sin caso: tipo de objeto | no aplica | si (`commit` por el puente) |
| condición 2 (árbol de las precondiciones) | `arbol_plantado.txt` | si (`arbol 2`) | si (`arbol 0` por el puente, con el registro de la sesión 36 filtrado) |
| condición 3 (kit) | sin caso: comparación de blobs fijados | no aplica | si (blobs iguales por el puente) |
| condición 4 (anclas, H4) | `anclas.sh` después del parche | si (dos valores distintos) | si (8 valores de `<H0>` por el puente) |
| condición 5 (piezas) | `extraer.sh` con una pieza inexistente | si (md5 del archivo vacío) | si (25 md5 iguales a §7, revisor) |
| condición 7 (`git apply --check`) | sin caso propio: código del comando | no aplica | si (`rc 0` en la réplica, revisor) |
| T1 paso 3 (md5 instalados) | `anclas.sh` antes del parche | si (valores de `<H0>`) | si (columna «después (T1)», réplica) |
| T1 paso 4 (`aviso.sh`) | la constante en 2025L y 2024L en copias (FASE 0 paso 11) | si (`avisos 1`; `detencion 1`) | si (`avisos 0 detencion 0` con 2026L) |
| T2 paso 3 (pipeline) | sin caso propio: código y pasos de `run_all()` | no aplica | si (`rc 0`, 5 pasos OK, `anio_en_curso 0`, réplica; `avisos 1` es el de la estación) |
| 🔒1 motor | referencia contra sí misma; motor de `053656f` en los dos sentidos; lo publicado con 11 SLEP | si (`previas distintas`; `agregadas 8 de slep nuevo 0`; `nuevos 11`, `rbd nuevos 803`) | si (`nuevos 9`, `rbd nuevos 720`, `agregadas 720 de slep nuevo 720`, réplica y revisor) |
| 🔒1 vista | vista de `cdec05a` con una cifra y el primer año cambiados; la vista con 11 SLEP; la nueva con los argumentos invertidos | si (`resto distinto: anios`; `nuevos 11` y referente 876; referente invertido) | si (`nuevos 9`, referente 936, réplica y revisor) |
| 🔒1 conjunto | el intermedio de la estación con 11 SLEP | si (`sleps_2027 11 \| md5 0ebf62fc…`) | si (`sleps_2027 9 \| md5 af0f5c2f…` en la réplica y en los parquet de `slep_simce_adecuado` y `slep_idps`) |
| 🔒2 segunda señal | `senal_plantado.jsx` con altura 8 | si (`senal 5`) | si (`senal 6`) |
| 🔒3 atribución | `atrib_plantado.txt` | si (`atribucion 1`) | si (`atribucion 0`, réplica) |
| 🔒4 privacidad del staging | `staged_plantado.txt` armado con `printf` | si (`rut 1 atribucion 1`) | si (`rut 0 atribucion 0`, réplica) |
| 🔒5 alcance | `alcance.sh ce65caa c5a1b16` | si (`fuera 20`) | si (`fuera 0` tras T1 y T2, réplica) |
| 🔒6 datos | `git diff` entre `ce65caa` y `c5a1b16` | si (dos líneas) | si (vacío, réplica) |
| 🔒7 trayectorias | la prueba con los intermedios de `<H0>` (11 SLEP) | si (`47 SLEP, 331 filas`, log del encargo anterior) | si (`45 SLEP, 317 filas` después del pipeline, réplica) |
| 🔒7 pruebas del arnés | sin caso propio: arnés existente | no aplica | si (en verde, réplica) |
| 🔒8 interfaz | md5 de `senal_plantado.jsx` | si (md5 distinto) | si (tres md5 de `<H0>`) |
| FASE R (f) columna leída | sin caso: conteo de líneas | no aplica | si (`3` y `1` sobre el paso 30 parchado, réplica y revisor) |
| privacidad (FASE L paso 6) | expediente plantado con `printf` | si (`rut_codigo=0 raya=1 rutas_codigo=0`) | si (`1 0 1` en los encargos anteriores) |

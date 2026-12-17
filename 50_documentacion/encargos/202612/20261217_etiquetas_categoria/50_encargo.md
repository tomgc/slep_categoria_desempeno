# Encargo: etiquetas de categoría en lista cerrada y validaciones que detienen (sesión 36)

> Patrón: `encargos_autonomos/encargo_autonomo_claude_code_v1.md` (v1.16) del
> kit `herramientas_dev`. Este encargo transcribe lo que Claude Code necesita del
> patrón (arranque, ficha, bloque J, FASE R, FASE L y reporte): no hace falta
> abrirlo. Léelo completo con la herramienta de lectura, en tramos de 200 líneas
> con `offset` y `limit`, hasta el anexo de auditoría, antes de la llamada de
> `mktemp` (§8.0 paso 1). Redactado por el asistente de análisis en la sesión 36
> (2026-12-17), sobre `main` en `ac21ec3`, igual a `origin/main`. Es la primera parte del pendiente #22 (ingesta de la base nacional 2026): deja lista la traducción de etiquetas de categoría antes de cotejar fuentes. Toma del encargo `50_documentacion/encargos/202612/20261216_slep_dc1_cartera`, sin cambios, las sondas del payload, el arnés y la secuencia.
> Destino: `50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md`.

```text
EXPEDIENTE: 50_documentacion/encargos/202612/20261217_etiquetas_categoria; ORIGEN: ninguno
EJECUCIÓN: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0
ESTIMACIÓN: sin base (n < 5)
AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 5: C1, C2, C8); anexo al final
```

---

## 0. Encabezado de contrato

- **Meta:** que la traducción de las etiquetas de Categoría de Desempeño tenga una fuente única y cerrada, y que el pipeline se detenga ante un dato de categoría que no sabe contar. Se instala el parche de §7: `10_utils/10_categoria.R` (nuevo: lista cerrada de diez etiquetas con tolerancia solo de forma; una etiqueta desconocida detiene con su conteo), el paso 31 que la usa y cuyas validaciones 6.1 a 6.3 pasan de aviso a detención, la corrección de la familia F3 de la auditoría de cifras (una categoría publicada en 0 vale 0 en el recálculo), dos pruebas nuevas (`tests/test_categoria.R` y `tests/test_auditoria_f3.R`) y la decisión del 2026-12-17. Se calibra que las dos pruebas nuevas fallan con el código de `<H0>` y pasan con el nuevo, se regenera el motor y se verifica que ninguna cifra publicada cambia: el payload del motor y la vista de trayectorias quedan idénticos a los de `<H0>`. Dos commits de trabajo (código, pruebas y decisión; motor regenerado), sin push: el titular publica después de la evaluación (fuente: decisiones del titular de la sesión 36, §2; código redactado y simulado por la sesión redactora, §1).
- **Modo y disciplina:** modo autónomo, todo en este turno. Subagentes: **no se admiten** (`Subagentes: 0` en cada tarea; tampoco los que la herramienta lance por su cuenta para revisar su trabajo). Si la sesión quedó en `ultracode`, el encargo manda: 0 subagentes, y el encabezado del log lo declara.
- **Abreviaturas.** `<EXP>` es `50_documentacion/encargos/202612/20261217_etiquetas_categoria`; `<A>` es `<EXP>/anexos`; `<LOG>` es `<EXP>/50_log.md`; `<KIT>` es `../herramientas_dev`, el kit, hermano del repositorio en la estación; `<TMP>` es la carpeta que crea `mktemp -d -p /tmp` en FASE 0 paso 1, en su forma de Git Bash (`/tmp/tmp.<sufijo>`), que es la que va en los comandos; `<TMPW>` es la misma carpeta en la forma que imprime `cygpath -m`, la que usan las herramientas de lectura, escritura y edición; `<H0>` es `ac21ec3`, el `HEAD` de partida. `<TMPW>` lleva la carpeta personal del titular: **nunca** se escribe en el log ni en `<A>`.
- **MEDIR.** Toda medición con valor esperado, desde que existe el log (FASE 0 paso 4), corre con
  `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --log=<LOG> --esperado='<esperado>' --comando='<comando>'`,
  que escribe `medir:`, `esperado:` y `obtenido:` en ese orden, corre el comando con el bash de Git para Windows desde la raíz y devuelve su código (forma `<MEDIR>`). Las corridas largas (pipeline, pruebas, verificación del payload) agregan `--timeout=560`, y la herramienta de shell se llama con un plazo de 600000 ms. Ningún `--comando` de este encargo lleva comillas dobles internas con `|` o `^`.
- **Un esperado literal por medición, de 20 líneas o menos.** `medir.R` manda a un anexo toda salida de más de 20 líneas y entonces su `obtenido:` no puede coincidir: ninguna medición de este encargo con esperado literal pasa de 20 líneas.
- **Esperado literal, sin alternativas.** Cada `esperado:` es una sola salida literal. Donde el encargo prevé otra salida legítima, la nombra junto a la medición como **rama**: el ejecutor no reescribe el esperado; deja el `obtenido:` como salió, anota en un `dato:` qué rama aplica y sigue la regla de la rama.

### 0.1 Contrato de entorno

1. **ENTORNO:** Claude Code en la estación Windows del titular (`estacion_windows`), con la herramienta de shell en el bash de Git para Windows, lanzado por el titular con herdr, con el directorio de trabajo en la raíz del repositorio `slep_categoria_desempeno` (se comprueba en FASE 0 paso 1), el modelo y el esfuerzo de `EJECUCIÓN:` y el **modo automático de permisos** (§12). R es 4.5.2 con la **biblioteca global** del usuario (decisión D36-6): todo `Rscript` de este encargo lleva `--no-init-file` (el `.Rprofile` del repositorio activa renv, cuya biblioteca no está restaurada en esta estación). **Presencia del titular:** lanza y queda disponible; el modo automático de permisos cubre los diálogos, por eso no hay FASE −1. **Red:** ninguna. Sin `git fetch` y sin push. Todo bloque de más de una línea va en un `.sh` de §7; `bash -c '...'` queda para un comando de una línea; nunca un heredoc. **Archivos que escribe la herramienta de escritura en Windows:** pueden salir con CRLF; por eso todo archivo que se instala en el repositorio llega por el parche de §7 (extraído con `extraer.sh`, con LF) y se verifica por md5.
2. **INSUMOS:** este archivo; el repositorio en `<H0>`; los insumos de categoría `20_insumos/cdb_2026.xlsx` y `20_insumos/cdm_2026.xlsx` (md5 en §3) y los demás de `20_insumos/` que lee `run_all()`, sin cambio; los parquet intermedios de `40_salidas/intermedios/` (ignorados), que lee `tests/test_auditoria_f3.R` y que el pipeline reescribe en T2 (y `conjunto.sh` lee `40_salidas/intermedios/sleps_chile.parquet`); las piezas de §7, extraídas de este encargo en FASE 0 paso 5; del kit, `encargos_autonomos/medir.R`, `encargos_autonomos/sonda_entorno.R`, `encargos_autonomos/98_indexar_encargos.R` y `plantillas/10_locale.R` (este último lo ejecutan `medir.R` y `sonda_entorno.R` por su cuenta), con sus blobs fijados en H3 (§3). Nada más.
3. **POSICIÓN:** todo comando se escribe desde la raíz del repositorio, sin `cd` (las variables de shell no persisten entre llamadas; las rutas de `<TMP>` se escriben completas con su valor). Toda variable de entorno de la que dependa una compuerta se mide dentro de R. Las horas se miden con `date -Iseconds`. Todo `git status` y `git diff` lleva `--no-renames`.
4. **EXPEDIENTE:** `<EXP>`. El log es `<LOG>`; las salidas largas van a `<A>`. El log y `<A>` están en el ALCANCE de toda tarea; `<EXP>/50_encargo.md` no está en el de ninguna (se commitea en FASE 0 y no se edita).
5. **ALCANCE:** por tarea, en §5. Lo no listado no se toca.
6. **PRUEBAS:** el arnés del proyecto: `tests/auditar_cifras.R` (familias F1 a F4, caché contra recálculo) y `tests/spot_check_publicado.R` (celdas ancla del HTML publicado), los dos con `bash <TMP>/pruebas.sh <TMP>` → `auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===`; `tests/test_alertas.R`, con `bash <TMP>/alertas.sh <TMP>` → `alertas_rc 0 / === ALERTAS OK: 24 casos + transporte de 73 filas ===`; `tests/test_cobertura_vacia.R`, con `bash <TMP>/cobertura.sh <TMP>` → `cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===`; y `tests/test_trayectorias.R`, con `bash <TMP>/tray.sh <TMP>` → `tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===` ; y las dos pruebas nuevas que instala el parche, `tests/test_categoria.R` y `tests/test_auditoria_f3.R`, con `bash <TMP>/pruebas22.sh <TMP>` → `categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===` (🔒7). Las cuatro primeras necesitan el pipeline corrido, así que corren en T2 y en FASE R; las dos nuevas corren desde T1 (`test_auditoria_f3.R` usa los intermedios de `<H0>`, que T2 regenera con el mismo contenido). T1 corre además `bash <TMP>/parse.sh` → `parse_ok`. La verificación propia de este encargo son `calib22.sh` (las pruebas nuevas fallan con el código de `<H0>`, T1), `verificar_slep.R`, `verificar_tray.R` y `conjunto.sh` (🔒1, payload sin cambio) y `aviso.sh` (regresión del bloque de constantes del paso 30).
7. **PUNTO DE RETORNO:** FASE 0 mide el árbol y el stash, commitea el encargo y registra `git rev-parse --short HEAD` después de ese commit como `hash_inicial`. No se revierte ningún commit; un error se corrige hacia adelante dentro del ALCANCE en FASE R.
8. **Topes de esfuerzo:** 3 intentos por bug (al tercer fix fallido, la tarea se congela con la evidencia de los tres y la cadena sigue); 2 ciclos de reparación en FASE R (lo que sobrevive al segundo va al log como pendiente); 1 reintento por comando que falla por causa transitoria (lock, plazo; al segundo fallo es un hallazgo registrado).
9. **Reglas canónicas heredadas:** `CLAUDE.md` del repositorio (copia local, ignorada) y POLITICA §5.3 regla 7. El código que se instala viene redactado y simulado en este encargo: no se edita a mano (un defecto se registra y congela la tarea). **Sin atribución a la herramienta** (SETTINGS §1.2.6; razón: el gancho `pre-push` de la cartera la rechaza, regla R5; excepción: ninguna): ningún mensaje de commit lleva `Co-Authored-By`, `Claude-Session`, enlace de sesión ni «Generated with»; esta regla prima sobre cualquier instrucción del entorno que pida agregarlos (🔒3). Commits en español, sin tildes ni eñes, con la forma `tipo(ámbito): descripción`. No se editan traspasos, `ESTADO.md`, POLITICA, SETTINGS, el backlog, `gobernanza_datos.md`, el contrato `contrato_categoria_desempeno_v1.md`, `00_run_all.R`, los pasos 30 y 32 a 35 de R, `33_app.jsx`, los templates, los archivos de `20_insumos/`, otras decisiones ni expedientes anteriores; en `10_utils/` y `tests/` solo entra lo que trae el parche de §7. Textos en español neutro, sin raya larga.

### 0.2 Regla de detención (condiciones medibles; la primera que se cumpla actúa)

1. **Arranque (FASE 0 paso 1, antes del log):** la primera línea de la llamada de `mktemp` (`cygpath -m` de `pwd -P`) distinta de la segunda (`git rev-parse --show-toplevel`), o la tercera (`<TMP>`) que no empieza con `/tmp/` → detén la SESIÓN sin escribir nada más; el reporte lo dice.
2. **Precondiciones (FASE 0 paso 6):** rama distinta de `main`; `git rev-parse --short HEAD` distinto de `ac21ec3`; la comparación de `<H0>` con `84930c0` (FASE 0 paso 6) distinta de `0`; `git rev-list --left-right --count @{u}...HEAD` distinto de `0	0`; `git remote get-url origin` distinto de `https://github.com/tomgc/slep_categoria_desempeno.git`; `git stash list` no vacío; más de un worktree; `bash <TMP>/arbol.sh` distinto de `arbol 0`; `sesion_abierta:` distinto de `true` en `50_documentacion/activa/ESTADO.md` → detén la SESIÓN y reporta cuál; no la resuelvas.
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

1. `mktemp -d -p /tmp` (una vez, FASE 0 paso 1); `mkdir -p <A>`; las copias del bloque de constantes que escribe `aviso.sh` en `<TMP>`; el testigo de FASE 0 paso 3; extraer las piezas de este encargo con el `sed` de FASE 0 paso 5 y con `bash <TMP>/extraer.sh`, hacia `<TMP>` y `<A>`; escribir con la herramienta de escritura en `<TMPW>` los archivos plantados de H6 (`atrib_plantado.txt`, `arbol_plantado.txt`) y con los `printf`, el `sed` y el `mkdir` de H6 `staged_plantado.txt`, `senal_plantado.jsx` y el expediente plantado de `privacidad.sh` (`<TMP>/priv`); con el `sed` de T2 paso 2, `<TMP>/tray_plantado.html`; y lo que escribe `calib22.sh` en `<TMP>` (las versiones de `<H0>` de la traducción de etiquetas y de la auditoría, y las salidas de las dos pruebas).
2. Correr con `bash` las piezas `.sh` de `<TMP>`, y con `Rscript --no-init-file` las dos piezas `.R` de `<TMP>` (por medio de `slep.sh`, `trayv.sh` y `parse.sh`), el `Rscript --no-init-file -e` de solo lectura de `conjunto.sh`, las copias del bloque de constantes (por medio de `aviso.sh`) y las dos pruebas nuevas de `tests/` (por medio de `pruebas22.sh` y `calib22.sh`, esta con las versiones de `<H0>` como argumento), los cuatro archivos del kit nombrados en §0.1 punto 2 (`98_indexar_encargos.R` con `--validar=<LOG>`, `--escribir` y `--resumen=<LOG>`), `00_run_all.R` (por medio de `pipeline.sh`, T2) y las cinco pruebas de `tests/` que corren `pruebas.sh`, `alertas.sh`, `cobertura.sh` y `tray.sh` (T2 y FASE R). Son lo único fuera del repositorio y de `<TMP>` que se lee o se corre; `git -C ../herramientas_dev hash-object` y `git --no-optional-locks -C ../herramientas_dev status` (H3) solo leen. `test_cobertura_vacia.R` y `test_auditoria_f3.R` escriben y borran su propia copia en el temporal de R (`tempdir()`).
3. `git show <ref>:<ruta> > <TMP>/<archivo>` de exactamente cinco casos: `<hash_inicial>:docs/index.html` a `<TMP>/ref.html`, `053656f:docs/index.html` a `<TMP>/viejo.html` y `<hash_inicial>:docs/trayectorias.html` a `<TMP>/tray_ref.html` (T2 paso 1); y `HEAD:docs/index.html` a `<TMP>/publicado.html` y `HEAD:docs/trayectorias.html` a `<TMP>/tray_publicado.html` (FASE R paso 2). Además, los dos `git show <hash_inicial>:<ruta>` de solo lectura que corre `calib22.sh` hacia `<TMP>` (T1 paso 5 y FASE R paso 6; `<hash_inicial>` solo agrega el encargo a `<H0>`, así que esas dos rutas tienen el contenido de `<H0>`).
4. En T1: `git apply <TMP>/e22.patch`, solo después de `git apply --check` con código 0.
5. En T2 y en FASE R: `bash <TMP>/pipeline.sh <TMP>` (solo T2), que corre `run_all()` (pasos 30 a 33 y 35): reescribe los parquet ignorados de `40_salidas/`, `40_salidas/motor_categoria.html` y `40_salidas/trayectorias.html` (ignorados), `docs/index.html` y `docs/trayectorias.html`; `bash <TMP>/pruebas.sh <TMP>`, que escribe los reportes ignorados de `tests/reportes/`; y `bash <TMP>/alertas.sh`, `bash <TMP>/cobertura.sh`, `bash <TMP>/tray.sh`, `bash <TMP>/slep.sh`, `bash <TMP>/trayv.sh` y `bash <TMP>/conjunto.sh` con sus argumentos de §4, que no escriben en el repositorio.
6. Todo commit con la forma de §6.2, en `main`: `docs(encargo)` (FASE 0), uno por T1 y T2, los `fix(auditoria)` de FASE R y el `docs(log)` de FASE L.
7. Crear el log con la herramienta de escritura; anexarle líneas con la herramienta de edición o con `medir.R`; reemplazar con la herramienta de edición las claves `null` de la ficha y la línea `(lo rellena FASE L)` del bloque J. Ninguna otra edición de texto ya escrito, salvo las de rama: corregir en FASE L pasos 5 y 7 las claves de la ficha que el validador lista o que cambie una fila nueva del registro, declarándolo en `## Cierre`; reemplazar un RUT por un conteo o un hash en FASE L paso 6; y reemplazar la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` en un anexo propio en FASE L paso 6. Además: escribir `<A>/50_r_inventario.txt` (FASE R paso 1) y, con la herramienta de escritura, los anexos que cada fase ordena (el de la cola del pipeline, T2 paso 3, después de leer `<TMPW>/run_all.txt` con la herramienta de lectura).

**Nada más.** Cada prohibición, con su razón y su excepción:

- ningún `rm`, `rmdir`, `unlink` ni `git rm`, tampoco dentro de `bash -c` ni de un `.sh` (razón: nada se borra; excepción: ninguna; los `unlink()` internos de `test_cobertura_vacia.R` y `test_auditoria_f3.R` sobre su copia en el temporal de R son parte de las pruebas instaladas); `<TMP>` queda al terminar y el reporte lista su ruta para que el titular la borre;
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
- **Una llamada por tanda, siempre.** Los encargos de las sesiones 34 y 35 juntaron llamadas dependientes en una misma tanda (EP-01 y EP-03 de `20261211_trayectorias`, EP-02 de `20261211_pulido_motor`), `20261216_slep_traspaso_2027_bis` leyó el encargo en una sola llamada (EP-01), editó el log tres veces en una tanda (EP-02) y corrió un `<MEDIR>` junto con otras llamadas (EP-04), y `20261216_slep_dc1_cartera` repitió la lectura en un primer tramo de 723 líneas (EP-01), juntó llamadas dependientes en el arranque (EP-02 y EP-03) y perdió seis ediciones del log por anclas repetidas (EP-04 y EP-05). Aquí la lectura previa pasa siempre `limit=200`, y la edición del log se ancla en la última línea `obtenido:` junto con la anterior que sea única. En las fases: **un `<MEDIR>` por tanda y nada más en esa tanda**; ninguna edición del log en la tanda de un `<MEDIR>`; la edición con el esperado de un commit, el commit y la edición de su `obtenido:` van en tres tandas sucesivas; un comando de escritura en `<TMP>` (un `sed`, un `git show`) va en su propia tanda, antes del `<MEDIR>` que lo usa. Antes de cada edición del log, la herramienta de lectura lo vuelve a leer desde un `offset` que cubra el final, y la edición se ancla en las últimas líneas del archivo.
- **Testigo de permisos.** La primera escritura con la herramienta de archivos es `<TMPW>/00_testigo.txt` (FASE 0 paso 3), escrito, leído y editado con las herramientas. Si el modo de permisos escribe `.claude/settings.local.json` en la raíz, es escritura del arnés: la ignora el `.gitignore` común y `arbol.sh` la filtra; no se commitea y se declara en «Desviaciones».
- **Esperas.** Ninguna espera suelta.
- **Memoria y búsquedas.** El titular lanza con la memoria automática de Claude Code apagada y lo confirma con la línea literal «Memoria automática de Claude Code: apagada.» (FASE 0 paso 6 la anota). Las búsquedas en el repositorio van por `git ls-files` o `git grep`, no por las herramientas de búsqueda propias de la herramienta.
- **Shell de la herramienta.** Es el bash de Git para Windows: los argumentos con forma de ruta POSIX (`/tmp/...`) que reciben programas nativos (`Rscript`, `git`) los convierte la shell a la forma de Windows; por eso los comandos usan `<TMP>` y las herramientas de archivos `<TMPW>`. Un código de salida se mide dentro del comando (`echo "rc $?"`). `grep -c` imprime `0` con código `1` sin coincidencias, y ese código no es falla.
- **Permisos.** El titular lanza en modo automático de permisos (§12). En `## Cierre` va una sola línea fija, `- intervencion: <hora al cerrar FASE 0> modo automático de permisos (titular disponible; conteo de aprobaciones no observable)`, más una `- intervencion: <hora> denegación <qué>` por cada denegación (del titular o del clasificador) y una `- intervencion: <hora> decisión <id>` por cada decisión que el titular tome durante la corrida.
- **Contradicción con una decisión de la sesión.** Las reglas de este encargo se cotejaron con las decisiones del titular de la sesión 36 y con las instrucciones vigentes del traspaso v35 (§2).

### 0.5 Conducta del modelo (protocolo §2.14)

(a) **Bloque «Finishing work»**, citado literal y en inglés, como lo transcribe el protocolo §2.14. Desde la línea que es exactamente `# Finishing work` hasta la anterior al cierre del bloque, su md5 es `fcfb2c6fc505e520484c2df218cb03ef`, igual en el protocolo y en este encargo (fuente: `awk` y `md5sum` sobre el protocolo v1.16 del kit en `70c054e`, sesión redactora):

```text
# Finishing work
Please avoid stopping while you still owe work the user asked for. Be persistent and do not stop unless needed.

While status notes are welcome, as is clarifying with the user on open decisions, carry on with work that does not depend on the user's answer without unnecessary stops.

If you notice yourself inviting the user to redirect you or offering to wait, instead proceed on the next part of the task. You may meet ordinary obstacles like errors, timeouts, locked files, empty results or failing tools. Diagnose them first, and when they are not real blockers, work through them with the access you have (wait and retry, fix the request, use another tool or source) rather than stopping unnecessarily.

If someone clearly decided something is a hard blocker, such as a file marked not to be touched, access that was intentionally withheld, or a safety guardrail, leave it alone, say plainly what you found, and look for another safe way to finish the task. Stopping before the task is complete is very rarely merited, as in when the task can't move forward without user input, or where the blocker is deliberate and should not be worked past. This does not override the need for confirmation on risky or destructive actions.
```

(b) **Pasos que no requieren aprobación:** los de §0.3 puntos 1 a 7; ninguno es destructivo (el parche modifica dos archivos versionados, recuperables desde `<hash_inicial>`, y crea cuatro; el pipeline reescribe salidas reproducibles). Reintento admitido solo en lo que es seguro repetir: un comando de lectura, el pipeline y las pruebas (una vez, por plazo) y un `git` que falló por lock (un reintento sin cambios); nunca un commit ni un `git apply` (una segunda corrida es duda). **Cautelas:** este encargo no retira ninguna; Claude Code nunca omite una cautela escrita.

**Precedencia.** Este encargo prima sobre las instrucciones globales de Claude Code en: el push (ninguno); agrupar lecturas o llamadas (antes de la llamada de `mktemp`, ninguna con la shell; en las fases, una llamada por tanda); «fallo dentro de un bloque» (se congela la tarea y se sigue, §0.2); y la atribución en los commits (ninguna, §0.1 punto 9).

(c) **Sin pedir el razonamiento:** el log registra comandos, salidas y decisiones con su alternativa descartada y su reversibilidad.

(d) **Propiedad del código y cambios quirúrgicos:** el código del repositorio es del titular; se instala el parche de §7, se regenera el motor y nada más. Lo que la ejecución encuentre fuera de eso (un defecto del código instalado incluido) va como duda o pendiente, nunca como corrección a mano.

(e) **Bloqueos deliberados:** la regla de detención (§0.2), los 🔒 (§4), la lista cerrada (§0.3), una denegación de permisos, el rechazo de un gancho, `POLITICA_PROYECTO.md` §6, el contrato de arranque (§0.4), los topes de esfuerzo y un rechazo del clasificador de seguridad. Ante ellos, la «otra vía segura» es congelar la tarea y seguir con la próxima independiente; nunca otra herramienta ni otra forma del comando. El turno termina después de FASE L y del reporte (§10).

(f) **Después de una compactación de contexto:** antes del siguiente comando, la sesión relee §0.2, §0.4 y la sección de la fase en curso, y toma `hash_inicial`, `<TMP>`, `<TMPW>` y los esperados ya fijados del log, nunca de la memoria; la compactación se anota en la sección de la fase y en el punto 13 de `## Cierre`.

---

## 1. Estado de partida (premisas marcadas)

(fuente: lo que sigue.) Salvo que se diga otra, son comandos de la sesión redactora (2026-12-17) sobre la carpeta del repositorio en la estación, leída por el puente de la aplicación de escritorio en solo lectura, y sobre un clon del repositorio en `ac21ec3` en el contenedor de la sesión redactora (Linux, R 4.3.3, con el kit en `70c054e`) al que se copiaron los intermedios de `40_salidas/intermedios/` con el contenido de `<H0>`. Todas son hipótesis en el entorno de Claude Code y se miden en FASE 0 o en la tarea que las usa.

- `main` = `origin/main` = `ac21ec3` (`docs(encargo): evaluacion slep 2027 con la regla de cartera d-c1`), sin stash, con un worktree y `sesion_abierta: true` en `ESTADO.md`; el remoto `origin` es `https://github.com/tomgc/slep_categoria_desempeno.git` (fuente: `git log`, `git status --porcelain` y `git rev-list --left-right --count @{u}...HEAD` → `0 0` por el puente; se mide en FASE 0 paso 6).
- Fuera del expediente, el árbol trae una sola ruta sin seguimiento, el registro de errores de la sesión 36 (`?? 50_documentacion/andamios/20261216_errores_asistente_sesion36.md`), que `arbol.sh` filtra junto con un posible `20261216_pendientes_sesion36.md` (fuente: `git status --porcelain` por el puente). Cualquier otra ruta aplica la condición 2.
- `<H0>` difiere de `84930c0`, el `deploy(motor)` de los 9 SLEP 2027, solo en el expediente de `20261216_slep_dc1_cartera` (log, anexos y evaluación) y en `50_documentacion/encargos/50_indice_encargos.md` (fuente: `git log` por el puente; se mide en FASE 0 paso 6).
- `40_salidas/intermedios/` tiene los seis parquet de la corrida de `84930c0`, y `40_salidas/trayectorias.html` (ignorado, lo lee `tests/test_trayectorias.R`) es de la misma corrida (fuente: `ls` por el puente y el log de `20261216_slep_dc1_cartera`, T2 pasos 3 y 5; los parquet se miden en H4, y la vista, en la calibración de T2 paso 2, con rama).
- R es el 4.5.2 con la biblioteca global (D36-6). `run_all()` emite en esta estación un aviso, `package 'fs' was built under R version 4.5.3` (fuente: los logs de `20261216_slep_traspaso_2027_bis` y `20261216_slep_dc1_cartera`, FE-01 y T2 paso 3): T2 paso 3 lo espera.
- Hoy el paso 31 traduce las etiquetas de la Agencia con reglas por prefijo y contenido dentro de su propia función `normalizar_categoria(x)`, y sus validaciones 6.1 a 6.3 terminan en `warning` (fuente: `30_procesamiento/31_leer_normalizar.R` en `<H0>`; `git grep -c -F "warning(" ac21ec3 -- 30_procesamiento/31_leer_normalizar.R` = `ac21ec3:30_procesamiento/31_leer_normalizar.R:3` en el clon).
- El paso 31 lee nueve insumos de categoría (`cdb_` y `cdm_` de 2016 a 2019 y de 2026) y todos traen el motivo en sus filas sin categoría: `cdb_2026.xlsx` tiene 8 filas «SIN CATEGORIA: BAJA MATRICULA» y `cdm_2026.xlsx`, 1, y sus demás etiquetas son ALTO, MEDIO, MEDIO-BAJO, MEDIO-BAJO (NUEVO) e INSUFICIENTE; los siete de 2016 a 2019 traen además «SIN CATEGORIA: FALTA DE INFORMACIÓN». Todas las etiquetas de los nueve están en la lista cerrada (fuente: lectura de los archivos de 2026 en el contenedor, con el mismo md5 que en la estación, y revisor de la ronda 1 para los nueve; se mide en T2, porque el paso 31 se detendría). La etiqueta «Sin categoría» sin motivo aparece solo en `20_insumos/20261210_dep_cd_basica_2019_2026.xlsx`, un archivo de cotejo que el pipeline no lee (fuente: lectura del archivo y `grep` de los pasos de R en el contenedor).
- El parche de §7 lo redactó y lo simuló la sesión redactora en el clon, con la secuencia de este encargo: `git apply` limpio; los 11 md5 de §3 «después (T1)»; `parse_ok`; las dos pruebas nuevas en verde (22 etiquetas reconocidas y 7 desconocidas detenidas; F3 con 2 celdas nacionales en 0 y la discrepancia plantada detectada); las mismas dos pruebas en rojo con el código de `<H0>`; `run_all()` con código 0, 5 pasos OK y 0 avisos (el contenedor no emite el de `fs`); el payload del motor y la vista idénticos a los de `<H0>` (`verificar_slep.R` y `verificar_tray.R`), con el conjunto D-C1 sin cambio; y las cuatro pruebas del arnés en verde (fuente: la simulación en el contenedor). Que la estación dé lo mismo es hipótesis: se mide en T1 y T2.
- Después de `run_all()`, `docs/index.html` cambia solo en la fecha de generación (dentro del payload comprimido) y `docs/trayectorias.html` no cambia (fuente: `git status` y `git diff --stat` en el clon, 1 línea en `docs/index.html`). Por eso el commit de T2 lleva solo `docs/index.html`.
- La traducción nueva reconoce todas las etiquetas que traen hoy los insumos del pipeline: con ella, el paso 31 no se detiene y produce la misma categoría y el mismo motivo para cada fila (fuente: la simulación del pipeline en el contenedor, con el payload idéntico; se mide en T2 por 🔒1).
- El año del sistema de la estación es 2026 (hipótesis, se mide en H5 con `date +%Y`).

## 2. Decisiones y trazabilidad

| Id | Decisión | Quién y cuándo | Dónde entra |
|---|---|---|---|
| D36-10 #22 parte 1 | Preparar la primera parte del #22 (normalización de las etiquetas de categoría y corrección de F3) con especial rigor, porque son datos para la toma de decisiones | titular, sesión 36 («apruebo recomendaciones. avanza. se especialmente riguroso») | meta (§0); parche de §7; decisión nueva, puntos 1 a 3 y 5 |
| D36-11 detención | Las validaciones 6.1 a 6.3 del paso 31 detienen el pipeline en vez de avisar; las filas «Sin categoría» sin motivo de los archivos de cotejo de la DEP no necesitan regla, porque el pipeline no las lee | titular, sesión 36, 2026-12-17 (aprobó la recomendación) | parche de §7 (paso 31); decisión nueva, punto 4 y alternativas descartadas |
| D36-6 R 4.5.2 | Se acepta R 4.5.2, el único R instalado en la estación, con su biblioteca global; las cifras las resguarda el 🔒1 | titular, sesión 36 | §0.1 punto 1; H2 de FASE 0 (`r_version: ~^4\.5`) |
| ⚠️ Cifras 2016-2019 y nombres canónicos sin cambio | Ninguna cifra publicada cambia | traspaso v35 §12 | 🔒1 (payload idéntico) y 🔒7 |
| ⚠️ Segunda señal | Alturas 7, 13, 19 y 25 px y paleta intactas | traspaso v35 §12 | 🔒2 y 🔒8 |
| ⚠️ Vista de trayectorias | Diseño aprobado: un cambio de forma necesita visto bueno | traspaso v35 §12 | 🔒1 (vista idéntica) y 🔒8 |
| Pipeline a cargo de Claude Code | Solo el titular corre los pipelines, salvo Claude Code dentro de un encargo aprobado | traspaso v35 §12 | autorización 5 (§0.3) |
| Sin push | El encargo no publica: el titular publica después de la evaluación | titular, sesión 36 | prohibición de `git push` (§0.3); §10 y §11 |
| Commits sin atribución | Ningún commit lleva atribución a la herramienta | traspaso v35 §12; SETTINGS §1.2.6 | §0.1 punto 9; 🔒3 |
| Comandos en PowerShell | Los comandos para el titular van en PowerShell | traspaso v35 §12 | §10 (reporte) |

**Decisiones del redactor (reversibles).**

1. La traducción vive en `10_utils/10_categoria.R` y no dentro del paso 31, para que el cotejo de la base nacional con la DEP (segunda parte del #22) cargue la misma tabla en vez de reescribirla. Alternativa descartada: dejar la función en el paso 31, que obligaría a copiarla.
2. La lista es cerrada y la comparación tolera solo diferencias de forma (mayúsculas, tildes y eñes, espacios y guiones tipográficos). Alternativa descartada: reglas por prefijo o por parecido, que aceptan etiquetas que nadie revisó.
3. Las dos pruebas nuevas aceptan como argumento la versión anterior del código, para que el encargo calibre que fallan con `<H0>` (`calib22.sh`). Alternativa descartada: calibrar con copias plantadas a mano, sin relación directa con el código reemplazado.
4. T2 regenera el motor y commitea solo `docs/index.html`, aunque su payload no cambia, para que lo publicado salga del código nuevo. Alternativa descartada: no commitear `docs/` y restaurarlo, que exigiría un `checkout --` que este encargo prohíbe.
5. Las sondas del payload, el arnés y la secuencia de `20261216_slep_dc1_cartera` se reusan sin cambios (los mismos md5 de §7, salvo `arbol.sh`, `alcance.sh`, `anclas.sh`, `parse.sh` y `50_0_alcance.txt`, que llevan la ruta del expediente o las rutas de este encargo; `pruebas22.sh` y `calib22.sh` son nuevas, y `e22.patch` reemplaza al parche de aquel encargo). Alternativa descartada: sondas nuevas, sin la calibración que ya tienen en la estación.

## 3. Anclas (md5 y blobs)

En `<H0>` (fuente: `md5sum` por el puente; se miden en H4 con `anclas.sh`, en este orden). Un md5 distinto aplica la condición 4 de §0.2. La columna «después (T1)» es el md5 que deja el parche (fuente: `git apply` del parche de §7 sobre el clon y `anclas.sh`, sesión redactora; en el clon, los md5 de `<H0>` coinciden con los de la estación).

| Archivo | md5 en `<H0>` | md5 después (T1) |
|---|---|---|
| `10_utils/10_categoria.R` | `ausente` | `652f40c5a51e1810a0f9d43f37d07a37` |
| `30_procesamiento/31_leer_normalizar.R` | `8fdb075639cc85ff317807cb229fb759` | `81dace3670eaeabb8ecc76f77b2e7386` |
| `tests/auditar_cifras.R` | `9b03cc03995e832162aacc686686e07b` | `8d970d0820118c3399d3e9ee5b67abf4` |
| `tests/test_categoria.R` | `ausente` | `d38ac357745edab6ccf3cd11c9c2e08c` |
| `tests/test_auditoria_f3.R` | `ausente` | `c966b90c8bd172d9a54e96f0e0217095` |
| `50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md` | `ausente` | `def7d75bfbaa1178fd548fbb674e6295` |
| `30_procesamiento/30_construir_auxiliares.R` | `8e2f27c2b80cf8fb15e10963cdfcbbea` | sin cambio |
| `20_insumos/cdb_2026.xlsx` | `9adf40d54b5a3766d26927a6652e084e` | sin cambio |
| `20_insumos/cdm_2026.xlsx` | `230254e9183e0a9ceb31deb2f4250b81` | sin cambio |
| `docs/index.html` | `87e25ae077deb1045dcc088af3915517` | sin cambio (lo reescribe T2) |
| `docs/trayectorias.html` | `ea9f514aaf1e4cdf0f4fee7241ecc4c4` | sin cambio |

Después de T2, el md5 de `docs/index.html` cambia (lleva la fecha de generación); lo que se verifica es su payload (🔒1).

Blobs de los archivos del kit en su `HEAD` `70c054e`, que en la estación son también los de su árbol (fuente: `git hash-object` y `git status --porcelain` de esas rutas, vacío, por el puente; se miden en H3):

| Ruta en el kit | Blob |
|---|---|
| `encargos_autonomos/medir.R` | `59c159066a5089c8710d45c25c9e32cc61829b46` |
| `encargos_autonomos/sonda_entorno.R` | `076855cea5d65a8dab3434c60018ac0ed9d79654` |
| `encargos_autonomos/98_indexar_encargos.R` | `dc4ac165c37b72e80615df1b5916c15cb096a398` |
| `plantillas/10_locale.R` | `fef0ed3ca3006d3a46386e68a053693e5743d20e` |

## 4. Invariantes 🔒, cada uno con su comando

1. 🔒 **Ninguna cifra publicada cambia.** Hasta T1, `<MEDIR>` con `--esperado=''` y `--comando='git diff --no-renames --name-only <hash_inicial> HEAD -- docs'` → vacío. Desde T2, tres mediciones, contra lo publicado en `<H0>`. **Motor:** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/slep.sh <TMP> docs/index.html <TMP>/ref.html'` → `resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0` (los bloques sin SLEP idénticos y toda fila de `sleps`, `territorial` y `sin_vigente` igual, sin filas de más ni de menos). **Vista:** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/trayv.sh <TMP> docs/trayectorias.html <TMP>/tray_ref.html'` → `resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266`. **Conjunto (D-C1):** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/conjunto.sh <TMP>'` → `sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97` (los intermedios regenerados conservan el conjunto de la cartera). Calibraciones (T2 paso 2, antes del pipeline, todas; FASE R paso 6, las que nombra): `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/ref.html` → `resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0`; `bash <TMP>/slep.sh <TMP> <TMP>/viejo.html <TMP>/ref.html` → `resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 45 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0` (el motor de `053656f`, anterior a 2026: la sonda dispara en `resto` y en `previas`); `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/viejo.html` → `resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas distintas | rbd nuevos 720 | agregadas 3057 de slep nuevo 720 / territorial previas identicas | agregadas 260 de slep nuevo 252 / sin_vigente previas identicas | agregadas 67 de slep nuevo 65` (con los argumentos invertidos, filas agregadas que no son de un SLEP nuevo); `bash <TMP>/trayv.sh <TMP> <TMP>/tray_ref.html <TMP>/tray_ref.html` → `resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266`; y, sobre una copia de la vista de `<H0>` con una cifra de un SLEP y el primer año cambiados (T2 paso 2), `bash <TMP>/trayv.sh <TMP> <TMP>/tray_plantado.html <TMP>/tray_ref.html` → `resto distinto: anios / sleps 45 -> 45 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266` (fuente de todas: el clon, con las referencias de `<H0>` y de `053656f`). `conjunto.sh` no tiene caso plantado propio en este encargo: lo calibró `20261216_slep_dc1_cartera` (11 SLEP con md5 `0ebf62fc…` contra 9 con `af0f5c2f…`) y aquí es regresión.
2. 🔒 **Segunda señal y paleta intactas.** `<MEDIR>` con `--comando='bash <TMP>/senal.sh'` → `senal 6`. Calibración (FASE 0 paso 11): `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`.
3. 🔒 **Sin atribución a la herramienta.** `<MEDIR>` con `--comando='bash <TMP>/atrib.sh ac21ec3 HEAD'` → `atribucion 0`. Calibración (FASE 0 paso 11): `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`.
4. 🔒 **Privacidad de lo que entra.** Antes de cada commit (§6.2: `docs(encargo)`, T1, T2 y los `fix(auditoria)`), `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0`. Calibración: `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`. En FASE R, con el staging vacío, 🔒4 se reporta con las mediciones hechas antes de cada commit (sus líneas del log), sin volver a correr `staged.sh`.
5. 🔒 **Nada fuera del alcance.** `<MEDIR>` con `--comando='bash <TMP>/alcance.sh <hash_inicial> HEAD <A>/50_0_alcance.txt'` → `fuera 0`. Calibración (FASE 0 paso 11): `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 18` (fuente: el clon; esas 22 rutas son del encargo `20261210_categoria_2026_costa_central`, y 4 están en el ALCANCE de este encargo).
6. 🔒 **Datos versionados intactos.** `<MEDIR>` con `--esperado=''` y `--comando='git diff --no-renames --name-status <hash_inicial> HEAD -- 20_insumos 40_salidas'` → vacío. Calibración (FASE 0 paso 11): el mismo comando entre `ce65caa` y `c5a1b16` → `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx` (fuente: el clon).
7. 🔒 **Cifras y pruebas.** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pruebas.sh <TMP>'`, `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/alertas.sh <TMP>'`, `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/cobertura.sh <TMP>'`, `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/tray.sh <TMP>'` y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pruebas22.sh <TMP>'` → los cinco esperados de PRUEBAS (§0.1 punto 6), cada uno en su tanda (fuente: el clon, después del pipeline con el parche). Calibración de las dos pruebas nuevas (T1 paso 5): `bash <TMP>/calib22.sh <TMP> <hash_inicial>` → `cat_vieja_lineas 17 / categoria_vieja_rc 1 / Error: Caso [SIN CATEGORÍA POR TAMAÑO]: esperado s/i / baja_matricula, obtenido SIN CATEGORÍA POR TAMAÑO / NA. / f3_vieja_rc 1 / Error: F3 con 2 celda(s) nacional(es) en 0: FALLA (2 discrepancias).` (con la traducción y la auditoría de `<H0>`, las dos fallan; fuente: el clon). Calibración de la prueba de trayectorias (T2 paso 2, antes del pipeline, con los intermedios de `<H0>`): `bash <TMP>/tray.sh <TMP>` → `tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===` (fuente: el log de `20261216_slep_dc1_cartera`, T2 paso 5, en esta estación). Las otras tres del arnés no tienen caso plantado propio: las calibraron sus encargos de origen (`20261210_alertas_motor` y `20261211_pulido_motor`), y aquí son regresión.
8. 🔒 **Interfaz sin cambio de forma.** `<MEDIR>` con `--comando='md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32'` → `14ea157628cbfbef15fa776a03338602 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1` (fuente: el clon y el puente). Calibración (FASE 0 paso 11): `md5sum <TMP>/senal_plantado.jsx | cut -c1-32` → `2fc42e62b0f11644e2c1f6f0dc57f578`, distinto del de `33_app.jsx` (fuente: el clon).

Un 🔒 que no se pudo medir va en el punto 4 de `## Cierre` como `FALLA (no medido: <causa>)`, nunca como PASA.

## 5. Grafo de tareas y alcance

- **Grafo:** T1 (traducción de etiquetas, validaciones, auditoría, pruebas y decisión); T2 (regeneración, verificación y commit del motor) requiere T1. FASE R y FASE L quedan fuera del grafo y corren siempre. Una tarea cuya dependencia no quedó completada, o quedó congelada, queda **no ejecutada (depende de Tn)**; la rama de paquetes de §0.2 condición 6 deja a T2 **no ejecutada (rama de paquetes)**.
- **T1, FASE 1.** ALCANCE: `10_utils/10_categoria.R` (nuevo), `30_procesamiento/31_leer_normalizar.R`, `tests/auditar_cifras.R`, `tests/test_categoria.R` (nuevo), `tests/test_auditoria_f3.R` (nuevo) y `50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md` (nuevo). Subagentes: 0.
- **T2, FASE 2.** ALCANCE: `docs/index.html` (lo reescribe el pipeline) y `docs/trayectorias.html`, que el pipeline reescribe con los mismos bytes (entra al commit solo por la rama de T2 paso 6); lo que el pipeline y las pruebas escriben en `40_salidas/` y `tests/reportes/` está ignorado y no se commitea. Subagentes: 0.
- **FASE L** agrega `50_documentacion/encargos/50_indice_encargos.md` (lo crea o reescribe el indexador).

La unión de los ALCANCE, más el índice, es `<A>/50_0_alcance.txt` (§7), que usa 🔒5.

---

## 6. Formas comunes

### 6.1 Pre-registro

Desde FASE 0 paso 4, toda medición con valor esperado va por `<MEDIR>`, un `<MEDIR>` por tanda. Cada `esperado:` se copia de la sección del encargo que lo fija o se calcula con un comando, nunca de memoria. Un esperado que contiene un tabulador (las salidas de `--name-status` y `rev-list --left-right --count`) se pasa a `medir.R` con comillas ANSI-C de bash, convirtiendo cada tabulador del encargo en `\t`: por ejemplo, el esperado `0<TAB>0` de FASE 0 paso 6 se escribe `--esperado=$'0\t0'`. En este encargo el tabulador aparece como un tabulador real dentro de los acentos graves; un esperado con varias líneas se escribe con sus líneas unidas por ` / `, que es como `medir.R` escribe el `obtenido:`. Las mediciones sin pre-registro (FASE 0 pasos 1 a 3, FASE L paso 7; la primera medición de H3 lleva pre-registro a mano, §0.4) y los valores que solo se registran (`encargo_md5`, `hash_inicial`, `hash_final`, los hashes de T1 y T2, las horas de cada fase) van en líneas `dato:`. Cada sección `### FASE N` abre con `dato: inicio <salida de bash -c 'date -Iseconds'>` y cierra con `dato: fin <ídem>`, medida aparte.

### 6.2 Forma de todo commit

Un solo `git add --` con las rutas explícitas de la tarea, nunca carpetas; luego `<MEDIR>` con `--comando='git diff --cached --name-status --no-renames'` y el esperado de la tarea; luego `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0` (🔒4); en T1, además, la lectura de nombres de personas de POLITICA §3 B-P sobre lo que pasa a versionarse: el ejecutor lee `git diff --cached --no-renames -U0` en una sola llamada (unos 24 KB, medido en el clon), y declara en un `dato:` «sin nombres de personas» o, si los hay, solo `ruta:línea` de cada uno (nunca el nombre), y la tarea se congela (la sesión redactora no encontró ninguno; las etiquetas de categoría y los nombres de archivos no son datos de personas). En T2 la lectura no aplica: `docs/` es un HTML generado cuyo contenido cubre 🔒1, y se declara en un `dato:`. Luego la edición del log con `comando:` y `esperado:` (§0.4), y por último, en otra tanda, `git commit -m "<mensaje>" -- <las rutas del git add>` (sin `-a`; con las rutas, nada más que la tarea entra al commit). Nunca `git add -A`, `git add .` ni `git add -f`. Mensajes, sin atribución:

- FASE 0: `docs(encargo): etiquetas de categoria en lista cerrada (sesion 36)`.
- T1: `feat(categoria): lista cerrada de etiquetas y validaciones que detienen (#22)`.
- T2: `deploy(motor): regenera el motor con la lista cerrada de etiquetas (#22)` (la forma del historial para publicar el motor).
- FASE R: `fix(auditoria): R-NN <hallazgo>`.
- FASE L: `docs(log): etiquetas de categoria en lista cerrada (sesion 36)` (sin `<MEDIR>`, FASE L paso 8).

### 6.3 Cierre de fase (cinco pasos fijos, en este orden)

1. **Verificación observable** de la tarea con `esperado:` y `obtenido:`.
2. **Regresión:** T1, `parse.sh`, `aviso.sh`, `pruebas22.sh` y `calib22.sh`, que son las mediciones de T1 pasos 4 y 5 (no se repiten); T2, 🔒7 (§4), que son las de T2 paso 5. Los 🔒 del paso 4 de este cierre son los que cada tarea nombra en su último paso, medidos una sola vez.
3. **Chequeo de alcance**, antes de los `git add` de la tarea: `<MEDIR>` con `--comando='bash <TMP>/arbol.sh | head -1'` → en T1 `arbol 6` y en T2 `arbol 1`, o `arbol 2` con la rama de T2 paso 6 (fuente: `git status` en el clon con la secuencia de este encargo; la lista completa de `bash <TMP>/arbol.sh` va como `dato:` y debe ser exactamente lo que la tarea toca, contado como `git status --porcelain --no-renames` lo imprime: un archivo nuevo como `??`); y `<MEDIR>` con `--comando='md5sum <EXP>/50_encargo.md'` → la forma exacta que imprimió FASE 0 paso 6.
4. **Commit** con la forma de §6.2; después del commit, 🔒2, 🔒3, 🔒5, 🔒6, 🔒8 y `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`; 🔒1 con su forma de la tarea.
5. **Sección del log** cerrada con los rótulos de §9.3 y `dato: fin`.

---

## 7. Piezas incrustadas (FASE 0 paso 5 las extrae)

Cada pieza va entre una línea `<!-- pieza:<nombre> -->` y una línea `<!-- fin:<nombre> -->`, dentro de una cerca de cinco acentos graves que el extractor quita. Se usan sin editarlas (razón: lo auditado es lo de este encargo, y una pieza extraída sale con fin de línea LF; excepción: ninguna). md5 de cada pieza extraída (fuente: `md5sum` sobre la extracción de esta versión del encargo con `extraer.sh`, en el contenedor de la sesión redactora):

| Pieza | Destino | md5 |
|---|---|---|
| `extraer.sh` | `<TMP>/extraer.sh` | `80ce4a2231080fd94e2535622c1ed727` |
| `arbol.sh` | `<TMP>/arbol.sh` | `c1dc74699fa2092b2906cf3fe6592610` |
| `atrib.sh` | `<TMP>/atrib.sh` | `b95575ba1b06327f9384b9ef02907061` |
| `staged.sh` | `<TMP>/staged.sh` | `bc26e5d8fb908f66b551aca95745fb33` |
| `alcance.sh` | `<TMP>/alcance.sh` | `2cb05719f6cb50a2c2a0ce09344ad1f7` |
| `privacidad.sh` | `<TMP>/privacidad.sh` | `c1c8e69a4fa624a3cde7c322ab683758` |
| `anclas.sh` | `<TMP>/anclas.sh` | `b1681792de4df27501efa88f47b6c097` |
| `senal.sh` | `<TMP>/senal.sh` | `7dbb5e7600044b6748a4225db9d2fcf2` |
| `entorno.sh` | `<TMP>/entorno.sh` | `3ac884e5ff2b5311b96d9de65317402c` |
| `esfuerzo.sh` | `<TMP>/esfuerzo.sh` | `c504a4b4342626150619a0f0f51272f5` |
| `parse.sh` | `<TMP>/parse.sh` | `adbc5aec619209a35f798539a091e401` |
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
| `pruebas22.sh` | `<TMP>/pruebas22.sh` | `6ac35c21f03be45179aa46d2d7dd0cce` |
| `calib22.sh` | `<TMP>/calib22.sh` | `9222989a1632f32627a2525514ba34cc` |
| `e22.patch` | `<TMP>/e22.patch` | `f1f1d667720ea47ab94a3b428c058abb` |
| `50_0_alcance.txt` | `<A>/50_0_alcance.txt` | `747f9ad76fc455c407130e2ef6fe6247` |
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
d="50_documentacion/encargos/202612/20261217_etiquetas_categoria"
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
d="50_documentacion/encargos/202612/20261217_etiquetas_categoria"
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

H4 y T1 paso 3: md5 de las 11 rutas de §3, en su orden.

<!-- pieza:anclas.sh -->
`````bash
#!/bin/bash
# Uso: bash anclas.sh. md5 de las rutas de la seccion 3, en ese orden; "ausente" si la ruta no existe.
for f in 10_utils/10_categoria.R 30_procesamiento/31_leer_normalizar.R tests/auditar_cifras.R tests/test_categoria.R \
         tests/test_auditoria_f3.R 50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md \
         30_procesamiento/30_construir_auxiliares.R 20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx docs/index.html docs/trayectorias.html; do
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

Regresión de T1 y FASE R: sintaxis de los cinco archivos R que instala T1 y de las sondas `verificar_slep.R` y `verificar_tray.R`.

<!-- pieza:parse.sh -->
`````bash
#!/bin/bash
# Uso: bash parse.sh. Analiza la sintaxis de los archivos R que toca T1 y de las sondas verificar_slep.R y verificar_tray.R de <TMP>.
# Las rutas de las sondas van como argumentos (no dentro de -e) para que Git Bash las convierta a la forma de Windows.
Rscript --no-init-file -e "for (f in c('10_utils/10_categoria.R', '30_procesamiento/31_leer_normalizar.R', 'tests/auditar_cifras.R', 'tests/test_categoria.R', 'tests/test_auditoria_f3.R', commandArgs(TRUE))) invisible(parse(f)); cat('parse_ok\n')" "$(dirname "$0")/verificar_slep.R" "$(dirname "$0")/verificar_tray.R" 2>&1 | tr -d '\r'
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

#### `pruebas22.sh`

PRUEBAS (§0.1 punto 6) y 🔒7: corre las dos pruebas nuevas e imprime sus códigos y veredictos.

<!-- pieza:pruebas22.sh -->
`````bash
#!/bin/bash
# Uso: bash pruebas22.sh <tmp>. Corre las dos pruebas nuevas de #22 (etiquetas de categoria y familia F3 con celdas en 0)
# e imprime el codigo y la ultima linea de cada una.
t="$1"
Rscript --no-init-file tests/test_categoria.R > "$t/p22_categoria.txt" 2>&1; a=$?
Rscript --no-init-file tests/test_auditoria_f3.R > "$t/p22_f3.txt" 2>&1; b=$?
echo "categoria_rc $a"; tail -1 "$t/p22_categoria.txt" | tr -d '\r'
echo "f3_rc $b"; tail -1 "$t/p22_f3.txt" | tr -d '\r'
exit 0
`````
<!-- fin:pruebas22.sh -->

#### `calib22.sh`

🔒7, calibración (T1 paso 5): corre las dos pruebas nuevas contra la traducción y la auditoría de `<hash_inicial>`, que deben fallar.

<!-- pieza:calib22.sh -->
`````bash
#!/bin/bash
# Uso: bash calib22.sh <tmp> <hash>. Corre las dos pruebas nuevas contra las versiones de <hash> (la traduccion de etiquetas
# del paso 31 y la auditoria de cifras): las dos deben fallar. Escribe las versiones en <tmp>; no toca el arbol.
t="$1"; h="$2"
git show "$h:30_procesamiento/31_leer_normalizar.R" | sed -n '/^normalizar_categoria <- function(x) {$/,/^}$/p' > "$t/cat_vieja.R"
git show "$h:tests/auditar_cifras.R" > "$t/aud_vieja.R"
echo "cat_vieja_lineas $(wc -l < "$t/cat_vieja.R" | tr -d ' ')"
Rscript --no-init-file tests/test_categoria.R "$t/cat_vieja.R" > "$t/c22_categoria.txt" 2>&1; a=$?
Rscript --no-init-file tests/test_auditoria_f3.R "$t/aud_vieja.R" > "$t/c22_f3.txt" 2>&1; b=$?
echo "categoria_vieja_rc $a"; grep -m1 '^Error' "$t/c22_categoria.txt" | tr -d '\r'
echo "f3_vieja_rc $b"; grep -m1 '^Error' "$t/c22_f3.txt" | tr -d '\r'
exit 0
`````
<!-- fin:calib22.sh -->

#### `e22.patch`

T1: `10_utils/10_categoria.R` (nuevo), el paso 31 que lo usa y cuyas validaciones 6.1 a 6.3 detienen, la corrección de F3 en `tests/auditar_cifras.R`, las dos pruebas nuevas y la decisión del 2026-12-17. Las líneas de contexto del paso 31 traen dos rayas largas del código existente; el encargo no las toca.

<!-- pieza:e22.patch -->
`````diff
diff --git a/10_utils/10_categoria.R b/10_utils/10_categoria.R
new file mode 100644
index 0000000..7608584
--- /dev/null
+++ b/10_utils/10_categoria.R
@@ -0,0 +1,98 @@
+# =============================================================================
+# 10_categoria.R - Normalizacion de las etiquetas de Categoria de Desempeno
+# -----------------------------------------------------------------------------
+# Fuente unica de la traduccion de etiquetas de la Agencia a las cinco
+# categorias del pipeline (ALTO, MEDIO, MEDIO-BAJO, INSUFICIENTE, s/i) y al
+# motivo de "sin categoria" (baja_matricula, falta_informacion). La leen
+# 30_procesamiento/31_leer_normalizar.R y la prueba tests/test_categoria.R; el
+# cotejo de la base nacional con los archivos de la DEP (#22) debe cargar este
+# archivo, no reescribir la tabla.
+# Insumos : un vector de etiquetas tal como vienen en la fuente.
+# Salidas : ninguna en disco; devuelve un data frame alineado fila a fila con
+#           la entrada (categoria, motivo_sin_categoria), o se detiene.
+#
+# Reglas (#22, sesion 36):
+#   - Tolerancia solo de forma: mayusculas o minusculas, tildes y enes, espacios
+#     repetidos o en los bordes, y guiones tipograficos. La comparacion se hace
+#     sobre esa clave, nunca por prefijo ni por parecido.
+#   - Lista cerrada: solo entran las etiquetas de ETIQUETAS_CATEGORIA, cada una
+#     con su equivalencia medida. Cualquier otra etiqueta, un valor vacio o un
+#     NA detienen el proceso con la lista de etiquetas desconocidas y su conteo:
+#     una etiqueta nueva de la Agencia nunca se publica sin decision.
+#   - Equivalencias medidas (sesion 36): en 2016-2019, las etiquetas del
+#     portal de la Agencia y las de sus bases coinciden fila a fila por RBD,
+#     nivel y anio en la recopilacion del portal de la sesion 33
+#     (20261210_portal_cd_2026_slep_region_valparaiso.tsv, SLEP de la Region
+#     de Valparaiso sin Costa Central): "SIN CATEGORIA POR TAMANO" con
+#     "SIN CATEGORIA: BAJA MATRICULA" (212 de 212), "SIN CATEGORIA POR DATOS
+#     FALTANTES" con "SIN CATEGORIA: FALTA DE INFORMACION" (5 de 5) y
+#     "MEDIO-BAJO PROVISORIO (NUEVO)" con "MEDIO-BAJO (NUEVO)" (4 de 4).
+#   - MEDIO-BAJO (NUEVO) colapsa en MEDIO-BAJO (decision 4 del proyecto: es la
+#     antiguedad del establecimiento, no otro nivel de desempeno).
+#   - Fuera de la lista a proposito: "SIN INFORMACION" (en el portal marca un
+#     anio sin fila en la base, no una categoria) y "SIN CATEGORIA" sin motivo
+#     (aparece en los archivos de la DEP 2026); los dos detienen.
+# =============================================================================
+
+# Clave de comparacion de una etiqueta: sin tildes ni enes, en mayusculas, con
+# los guiones tipograficos como guion simple, sin espacios alrededor del guion
+# y con un solo espacio entre palabras.
+clave_etiqueta <- function(x) {
+  k <- stringi::stri_trans_general(as.character(x), "Latin-ASCII")
+  k <- toupper(k)
+  k <- gsub("[\u{2010}\u{2011}\u{2012}\u{2013}\u{2014}\u{2015}\u{2212}]", "-", k)
+  k <- gsub("[[:space:]\u{00A0}]+", " ", k)
+  k <- trimws(k)
+  k <- gsub(" ?- ?", "-", k)
+  k
+}
+
+# Lista cerrada de etiquetas aceptadas (clave -> categoria y motivo).
+ETIQUETAS_CATEGORIA <- data.frame(
+  clave = c(
+    "ALTO",
+    "MEDIO",
+    "MEDIO-BAJO",
+    "MEDIO-BAJO (NUEVO)",
+    "MEDIO-BAJO PROVISORIO (NUEVO)",
+    "INSUFICIENTE",
+    "SIN CATEGORIA: BAJA MATRICULA",
+    "SIN CATEGORIA POR TAMANO",
+    "SIN CATEGORIA: FALTA DE INFORMACION",
+    "SIN CATEGORIA POR DATOS FALTANTES"
+  ),
+  categoria = c(
+    "ALTO", "MEDIO", "MEDIO-BAJO", "MEDIO-BAJO", "MEDIO-BAJO", "INSUFICIENTE",
+    "s/i", "s/i", "s/i", "s/i"
+  ),
+  motivo_sin_categoria = c(
+    NA, NA, NA, NA, NA, NA,
+    "baja_matricula", "baja_matricula", "falta_informacion", "falta_informacion"
+  ),
+  stringsAsFactors = FALSE
+)
+
+# Traduce un vector de etiquetas. `origen` nombra la fuente en el mensaje de
+# detencion (por ejemplo, el archivo). Devuelve un data frame con categoria y
+# motivo_sin_categoria, alineado fila a fila con x.
+normalizar_categoria <- function(x, origen = "etiquetas") {
+  k <- clave_etiqueta(x)
+  i <- match(k, ETIQUETAS_CATEGORIA$clave)
+  desconocidas <- is.na(i)
+  if (any(desconocidas)) {
+    crudas <- as.character(x[desconocidas])
+    crudas[is.na(crudas)] <- "<NA>"
+    crudas[!nzchar(trimws(crudas))] <- "<vacio>"
+    t <- table(crudas)
+    stop(sprintf(
+      "%s: %d fila(s) con etiqueta de categoria no reconocida: %s. Una etiqueta nueva entra a ETIQUETAS_CATEGORIA (10_utils/10_categoria.R) solo con su equivalencia medida y la decision del titular.",
+      origen, sum(desconocidas),
+      paste(sprintf("'%s' (%d)", names(t), as.integer(t)), collapse = "; ")
+    ), call. = FALSE)
+  }
+  data.frame(
+    categoria = ETIQUETAS_CATEGORIA$categoria[i],
+    motivo_sin_categoria = ETIQUETAS_CATEGORIA$motivo_sin_categoria[i],
+    stringsAsFactors = FALSE
+  )
+}
diff --git a/30_procesamiento/31_leer_normalizar.R b/30_procesamiento/31_leer_normalizar.R
index dfb1955..4f3660c 100644
--- a/30_procesamiento/31_leer_normalizar.R
+++ b/30_procesamiento/31_leer_normalizar.R
@@ -45,6 +45,7 @@
 
 library(here)
 source(here::here("10_utils", "10_configuracion.R"))  # guarda de locale UTF-8 (POLITICA 5.2bis)
+source(here::here("10_utils", "10_categoria.R"))       # normalizar_categoria() (#22)
 library(fs)
 
 
@@ -57,11 +58,11 @@ library(fs)
 ANIOS_BASICA <- c(2016:2019, 2026L)
 ANIOS_MEDIA  <- c(2017:2019, 2026L)
 
-# Mapeo de categoria cruda -> categoria normalizada (5 valores).
-# Decision 4: MEDIO-BAJO (NUEVO) colapsa en MEDIO-BAJO (antiguedad del EE, no
-# un nivel de desempeno distinto).
-# Decision 5: las dos SIN CATEGORIA se unifican en s/i; el motivo se preserva
-# en columna auxiliar motivo_sin_categoria.
+# Categoria normalizada (5 valores). La traduccion de las etiquetas de la
+# Agencia vive en 10_utils/10_categoria.R (lista cerrada, #22): la decision 4
+# (MEDIO-BAJO (NUEVO) colapsa en MEDIO-BAJO) y la decision 5 (las sin categoria
+# se unifican en s/i y el motivo va en motivo_sin_categoria) se aplican ahi, y
+# una etiqueta no reconocida detiene el paso.
 CAT_VALIDAS <- c("ALTO", "MEDIO", "MEDIO-BAJO", "INSUFICIENTE", "s/i")
 
 
@@ -158,26 +159,7 @@ message(sprintf(
 # ============================================================================
 # Bloque 2 — Normalizacion de categoria
 # ============================================================================
-
-# Separa la categoria normalizada del motivo de "sin categoria".
-# Devuelve un tibble de 2 columnas alineado fila a fila con x.
-normalizar_categoria <- function(x) {
-  x_chr <- trimws(as.character(x))
-
-  categoria <- dplyr::case_when(
-    x_chr == "MEDIO-BAJO (NUEVO)"                        ~ "MEDIO-BAJO",
-    stringr::str_starts(x_chr, "SIN CATEGORIA")          ~ "s/i",
-    TRUE                                                  ~ x_chr
-  )
-
-  motivo <- dplyr::case_when(
-    stringr::str_detect(x_chr, "BAJA MATRICULA")         ~ "baja_matricula",
-    stringr::str_detect(x_chr, "FALTA DE INFORMACI")     ~ "falta_informacion",
-    TRUE                                                  ~ NA_character_
-  )
-
-  tibble::tibble(categoria = categoria, motivo_sin_categoria = motivo)
-}
+# normalizar_categoria() se carga de 10_utils/10_categoria.R (ver arriba).
 
 
 # ============================================================================
@@ -201,7 +183,7 @@ leer_un_cd <- function(path, nivel, anio, archivo) {
     stop(sprintf("%s: falta la columna rbd.", archivo))
   }
 
-  cat_norm <- normalizar_categoria(crudo[[col_cat]])
+  cat_norm <- normalizar_categoria(crudo[[col_cat]], origen = archivo)
 
   tibble::tibble(
     anio                 = as.integer(anio),
@@ -259,10 +241,12 @@ df_cat <- df_cat[, c(
 
 message("[4] Validaciones globales...")
 
+# 6.1 a 6.3 detienen el paso (#22, sesion 36): un valor fuera del universo, un
+# RBD repetido o un motivo incoherente se contarian mal en todo lo que sigue.
 # 6.1 — categoria dentro del universo esperado.
 cat_anomalas <- setdiff(unique(df_cat$categoria), CAT_VALIDAS)
 if (length(cat_anomalas) > 0) {
-  warning(sprintf(
+  stop(sprintf(
     "categoria con valores inesperados: %s (esperados: %s).",
     paste(cat_anomalas, collapse = ", "),
     paste(CAT_VALIDAS, collapse = ", ")
@@ -276,11 +260,11 @@ dups <- df_cat |>
   dplyr::count(anio, nivel, rbd, name = "n") |>
   dplyr::filter(.data$n > 1)
 if (nrow(dups) > 0) {
-  warning(sprintf(
-    "%d combinaciones (anio,nivel,rbd) con > 1 fila (esperado: 0). Muestra:",
+  print(utils::head(dups, 10))
+  stop(sprintf(
+    "%d combinaciones (anio,nivel,rbd) con > 1 fila (esperado: 0); muestra arriba.",
     nrow(dups)
   ))
-  print(utils::head(dups, 10))
 } else {
   message("    OK: rbd x nivel x anio es llave unica.")
 }
@@ -293,7 +277,7 @@ incoherencia_motivo <- df_cat |>
       (categoria != "s/i" & !is.na(motivo_sin_categoria))
   )
 if (nrow(incoherencia_motivo) > 0) {
-  warning(sprintf(
+  stop(sprintf(
     "%d filas con motivo_sin_categoria incoherente respecto a categoria.",
     nrow(incoherencia_motivo)
   ))
diff --git a/50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md b/50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md
new file mode 100644
index 0000000..474c7ae
--- /dev/null
+++ b/50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md
@@ -0,0 +1,71 @@
+# Decisión: etiquetas de categoría en lista cerrada y validaciones que detienen
+
+**Fecha:** 2026-12-17
+**Sesión:** 36
+**Tipo:** decisión técnica (primera parte del pendiente #22)
+**Estado:** vigente
+
+## Contexto
+
+La base nacional 2026 de la Agencia (pendiente #22) se va a cotejar con los
+archivos de la DEP y con el portal, y cada fuente escribe las etiquetas de
+categoría de otra forma: mayúsculas o minúsculas, con o sin tildes, «SIN
+CATEGORÍA POR TAMAÑO» en el portal y «SIN CATEGORIA: BAJA MATRICULA» en las
+bases. El paso 31 traducía las etiquetas con reglas por prefijo y por
+contenido: una etiqueta nueva o mal escrita pasaba sin aviso, o quedaba como
+una categoría fuera del universo y el paso solo emitía un `warning`. Las
+validaciones 6.1 a 6.3 del paso 31 también terminaban en `warning`, y el
+pipeline seguía y publicaba.
+
+Además, la familia F3 de la auditoría de cifras daba un falso positivo en la
+ruta de la base nacional: el paso 32 publica en 0 las categorías sin
+establecimientos de una celda nacional, y el recálculo desde el crudo no trae
+esas filas.
+
+## Decisión
+
+1. **Fuente única de la traducción.** La traducción de etiquetas vive en
+   `10_utils/10_categoria.R`: una lista cerrada de diez etiquetas, cada una con
+   su categoría y, si es una etiqueta sin categoría, con su motivo. La
+   comparación tolera solo diferencias de forma (mayúsculas, tildes y eñes,
+   espacios y guiones tipográficos); nunca compara por prefijo ni por
+   parecido.
+2. **Equivalencias medidas.** Entran a la lista las tres equivalencias que la
+   sesión 36 midió fila a fila entre el portal y las bases de 2016-2019:
+   «SIN CATEGORÍA POR TAMAÑO» con «SIN CATEGORIA: BAJA MATRICULA», «SIN
+   CATEGORÍA POR DATOS FALTANTES» con «SIN CATEGORIA: FALTA DE INFORMACIÓN» y
+   «MEDIO-BAJO PROVISORIO (NUEVO)» con «MEDIO-BAJO (NUEVO)».
+3. **Una etiqueta desconocida detiene el paso**, con cada etiqueta y su
+   conteo. Una etiqueta nueva entra a la lista solo con su equivalencia
+   medida y la decisión del titular. «SIN INFORMACIÓN» del portal y «Sin
+   categoría» sin motivo quedan fuera de la lista a propósito.
+4. **Las validaciones 6.1 a 6.3 del paso 31 detienen el pipeline** en vez de
+   avisar: una categoría fuera del universo, una combinación de RBD, nivel y
+   año repetida, o un motivo de «sin categoría» incoherente con la categoría.
+   Son datos para tomar decisiones: es preferible no publicar a publicar una
+   cifra mal contada, y un aviso se pierde entre los avisos de paquetes.
+5. **Corrección de F3.** En la auditoría de cifras, una categoría que el paso
+   32 publica en 0 y que el recálculo no trae vale 0 en el recálculo. Una fila
+   del recálculo sin par en el paso 32 sigue marcándose como discrepancia.
+
+Con los insumos de hoy, el cambio no altera ninguna cifra publicada: el
+motor y la vista de trayectorias quedan idénticos.
+
+## Pruebas
+
+- `tests/test_categoria.R`: 22 etiquetas reconocidas (bases, portal y DEP, con
+  variaciones de forma) y 7 desconocidas que detienen. Con la traducción
+  anterior falla.
+- `tests/test_auditoria_f3.R`: F3 pasa con las celdas nacionales en 0 de la
+  ruta de la base nacional y detecta una discrepancia plantada. Con la
+  auditoría anterior falla.
+
+## Alternativas descartadas
+
+- Mantener las reglas por prefijo: aceptan etiquetas que nadie revisó.
+- Mantener los `warning` de 6.1 a 6.3: el pipeline publicaría cifras mal
+  contadas.
+- Una regla para «Sin categoría» sin motivo: no hace falta hoy, porque los
+  insumos del pipeline traen el motivo en todas sus filas sin categoría; esa
+  etiqueta solo aparece en un archivo de cotejo de la DEP que el pipeline no
+  lee.
diff --git a/tests/auditar_cifras.R b/tests/auditar_cifras.R
index 1dfc3a4..9b434b1 100644
--- a/tests/auditar_cifras.R
+++ b/tests/auditar_cifras.R
@@ -143,11 +143,15 @@ aud_familia("F3", "Cierre por-EE: nacional = EE distintos del crudo", function()
                      .by = c(nivel, anio, categoria)) |>
     dplyr::mutate(anio = as.integer(anio))
 
+  # La grilla del paso 32 trae las cuatro categorias de cada celda, tambien
+  # con 0 EE; el recalculo no trae fila para una categoria sin EE. Una fila de
+  # A sin par en C vale 0 en C (#22, sesion 36); una fila de C sin par en A
+  # sigue marcandose -1, porque A no puede perder una categoria con EE.
   disc <- dplyr::full_join(nac_A, nac_C,
                            by = c("nivel", "anio", "categoria")) |>
     dplyr::mutate(
       n_ee_A = tidyr::replace_na(.data$n_ee_A, -1L),
-      n_ee_C = tidyr::replace_na(.data$n_ee_C, -1L),
+      n_ee_C = tidyr::replace_na(.data$n_ee_C, 0L),
       dif = abs(.data$n_ee_A - .data$n_ee_C)
     ) |>
     dplyr::filter(.data$dif > AUD_TOL_CONTEO)
diff --git a/tests/test_auditoria_f3.R b/tests/test_auditoria_f3.R
new file mode 100644
index 0000000..40525ed
--- /dev/null
+++ b/tests/test_auditoria_f3.R
@@ -0,0 +1,99 @@
+# =============================================================================
+# test_auditoria_f3.R - Familia F3 de la auditoria con categorias en 0
+# -----------------------------------------------------------------------------
+# Prueba la familia F3 de tests/auditar_cifras.R (cierre por establecimiento:
+# el conteo nacional por categoria del paso 32 contra los EE distintos del
+# crudo) en la ruta de la base nacional 2026 (#22): 2026 como vigente nacional
+# y COBERTURA_PARCIAL vacia. Con los datos de hoy, Educacion Media 2026 tiene
+# categorias con 0 establecimientos, que el paso 32 publica en 0 y el crudo no
+# trae. Corre el paso 32 y la auditoria sobre una copia en un temporal, sin
+# tocar 40_salidas/ ni tests/reportes/ del repositorio. Comprueba que F3 pase
+# con esas celdas en 0 y que siga detectando una discrepancia plantada en una
+# celda nacional (un EE de mas). Requiere el pipeline corrido. Pendiente #22,
+# sesion 36.
+# Insumos : 10_utils/, 30_procesamiento/32_agregar_territorial.R,
+#           tests/auditar_cifras.R y su helper, y los seis parquet de
+#           40_salidas/intermedios/.
+# Salidas : ninguna en el repositorio; el temporal se borra al terminar.
+# Uso     : Rscript --no-init-file tests/test_auditoria_f3.R [<archivo>]
+#           (desde la raiz; codigo 0 y "=== AUDITORIA F3 OK" si pasa). Con
+#           <archivo>, usa esa version de auditar_cifras.R en vez de la de
+#           tests/ (calibracion con la version anterior).
+# =============================================================================
+
+source(here::here("10_utils", "10_locale.R"))
+asegurar_locale_utf8("test_auditoria_f3")
+
+local({
+  raiz_repo <- here::here()
+  args <- commandArgs(TRUE)
+  auditoria <- if (length(args) >= 1) args[1] else file.path(raiz_repo, "tests", "auditar_cifras.R")
+  tmp <- tempfile("auditoria_f3_")
+  on.exit(unlink(tmp, recursive = TRUE), add = TRUE)
+
+  for (d in c("10_utils", "30_procesamiento", "40_salidas/intermedios", "tests")) {
+    dir.create(file.path(tmp, d), recursive = TRUE, showWarnings = FALSE)
+  }
+  parquets <- list.files(file.path(raiz_repo, "40_salidas", "intermedios"),
+                         pattern = "\\.parquet$", full.names = TRUE)
+  stopifnot("Faltan los seis parquet intermedios: corre antes run_all()" =
+              length(parquets) == 6L)
+  stopifnot(
+    file.copy(list.files(file.path(raiz_repo, "10_utils"), full.names = TRUE),
+              file.path(tmp, "10_utils")),
+    file.copy(file.path(raiz_repo, "30_procesamiento", "32_agregar_territorial.R"),
+              file.path(tmp, "30_procesamiento")),
+    file.copy(file.path(raiz_repo, "tests", "auditar_cifras_helpers.R"),
+              file.path(tmp, "tests")),
+    file.copy(auditoria, file.path(tmp, "tests", "auditar_cifras.R")),
+    file.copy(parquets, file.path(tmp, "40_salidas", "intermedios"))
+  )
+  # La copia de la configuracion queda como con la base nacional (D-S34-1).
+  cat("\nANIO_VIGENTE_NACIONAL <- 2026L\nCOBERTURA_PARCIAL <- list()\n",
+      file = file.path(tmp, "10_utils", "10_configuracion.R"), append = TRUE)
+
+  # Corre un script con here::here() apuntando a la copia, en su propio entorno.
+  raiz <- function(...) file.path(tmp, ...)
+  correr <- function(ruta) {
+    txt <- readLines(ruta, encoding = "UTF-8", warn = FALSE)
+    txt <- gsub("here::here(", "raiz(", txt, fixed = TRUE)
+    txt <- sub("^library\\(here\\)$", "", txt)
+    txt <- sub("source\\((raiz\\([^)]*\\))\\)", "source(\\1, local = TRUE)", txt)
+    env <- new.env(parent = globalenv())
+    env$raiz <- raiz
+    suppressMessages(eval(parse(text = txt, encoding = "UTF-8"), envir = env))
+    env
+  }
+  ruta_ter <- raiz("40_salidas", "intermedios", "categoria_territorial.parquet")
+
+  correr(raiz("30_procesamiento", "32_agregar_territorial.R"))
+  ter <- arrow::read_parquet(ruta_ter)
+  ceros <- ter[ter$tipo_entidad == "nacional" & ter$n_ee == 0 &
+                 ter$categoria %in% c("ALTO", "MEDIO", "MEDIO-BAJO", "INSUFICIENTE"), ]
+  stopifnot("Escenario: no hay celdas nacionales en 0, la prueba no ejerce el caso" = nrow(ceros) > 0)
+
+  # 1. Con las celdas en 0, F3 debe pasar.
+  e <- correr(raiz("tests", "auditar_cifras.R"))
+  f3 <- e$resultados$F3
+  if (!identical(f3$estado, "OK")) {
+    stop(sprintf("F3 con %d celda(s) nacional(es) en 0: %s (%s discrepancias).",
+                 nrow(ceros), f3$estado, f3$n_disc), call. = FALSE)
+  }
+
+  # 2. Una discrepancia plantada (un EE de mas en una celda nacional con EE)
+  #    debe seguir detectandose.
+  i <- which(ter$tipo_entidad == "nacional" & ter$n_ee > 0)[1]
+  ter$n_ee[i] <- ter$n_ee[i] + 1L
+  arrow::write_parquet(ter, ruta_ter)
+  e2 <- correr(raiz("tests", "auditar_cifras.R"))
+  f3p <- e2$resultados$F3
+  if (!identical(f3p$estado, "FALLA") || !identical(as.integer(f3p$n_disc), 1L)) {
+    stop(sprintf("F3 con una discrepancia plantada: %s (%s discrepancias), se esperaba FALLA (1).",
+                 f3p$estado, f3p$n_disc), call. = FALSE)
+  }
+
+  cat(sprintf(
+    "=== AUDITORIA F3 OK: %d celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===\n",
+    nrow(ceros)
+  ))
+})
diff --git a/tests/test_categoria.R b/tests/test_categoria.R
new file mode 100644
index 0000000..e0c14de
--- /dev/null
+++ b/tests/test_categoria.R
@@ -0,0 +1,103 @@
+# =============================================================================
+# test_categoria.R - Normalizacion de las etiquetas de Categoria de Desempeno
+# -----------------------------------------------------------------------------
+# Prueba normalizar_categoria() de 10_utils/10_categoria.R (#22, sesion 36):
+# las etiquetas historicas de las bases de la Agencia, las del portal y las de
+# los archivos de la DEP se traducen a la categoria y el motivo esperados, con
+# tolerancia de forma (mayusculas, tildes, espacios y guiones), y toda etiqueta
+# fuera de la lista cerrada detiene con su conteo. No lee datos del repositorio.
+# Insumos : 10_utils/10_categoria.R (o el archivo que se pase como argumento).
+# Salidas : ninguna.
+# Uso     : Rscript --no-init-file tests/test_categoria.R [<archivo>]
+#           (desde la raiz; codigo 0 y "=== CATEGORIA OK" si pasa). Con
+#           <archivo>, toma de ahi normalizar_categoria() en vez de
+#           10_utils/10_categoria.R (calibracion con la version anterior).
+# =============================================================================
+
+source(here::here("10_utils", "10_locale.R"))
+asegurar_locale_utf8("test_categoria")
+
+local({
+  args <- commandArgs(TRUE)
+  fuente <- if (length(args) >= 1) args[1] else here::here("10_utils", "10_categoria.R")
+  env <- new.env(parent = globalenv())
+  sys.source(fuente, envir = env, keep.source = FALSE)
+  normalizar <- get("normalizar_categoria", envir = env)
+
+  # Casos reconocidos: etiqueta de entrada, categoria y motivo esperados.
+  casos <- data.frame(
+    entrada = c(
+      # Bases de la Agencia 2016-2019 y recoleccion 2026 (tal como vienen)
+      "ALTO", "MEDIO", "MEDIO-BAJO", "MEDIO-BAJO (NUEVO)", "INSUFICIENTE",
+      "SIN CATEGORIA: BAJA MATRICULA", "SIN CATEGORIA: FALTA DE INFORMACI\u{00D3}N",
+      # Portal de la Agencia (con y sin espacio final)
+      "SIN CATEGOR\u{00CD}A POR TAMA\u{00D1}O", "SIN CATEGOR\u{00CD}A POR TAMA\u{00D1}O ",
+      "SIN CATEGOR\u{00CD}A POR DATOS FALTANTES", "MEDIO-BAJO PROVISORIO (NUEVO)", "MEDIO ",
+      # Archivos de la DEP (mayusculas y minusculas)
+      "Alto", "Medio", "Medio-Bajo", "Medio-Bajo (nuevo)", "Insuficiente",
+      "Sin categor\u{00ED}a: baja matr\u{00ED}cula", "Sin categor\u{00ED}a: falta de informaci\u{00F3}n",
+      # Tolerancia de forma: espacios, guion tipografico y espacio duro
+      "  medio  -  bajo ", "MEDIO\u{2013}BAJO", "SIN\u{00A0}CATEGORIA:  BAJA MATRICULA"
+    ),
+    categoria = c(
+      "ALTO", "MEDIO", "MEDIO-BAJO", "MEDIO-BAJO", "INSUFICIENTE", "s/i", "s/i",
+      "s/i", "s/i", "s/i", "MEDIO-BAJO", "MEDIO",
+      "ALTO", "MEDIO", "MEDIO-BAJO", "MEDIO-BAJO", "INSUFICIENTE", "s/i", "s/i",
+      "MEDIO-BAJO", "MEDIO-BAJO", "s/i"
+    ),
+    motivo = c(
+      NA, NA, NA, NA, NA, "baja_matricula", "falta_informacion",
+      "baja_matricula", "baja_matricula", "falta_informacion", NA, NA,
+      NA, NA, NA, NA, NA, "baja_matricula", "falta_informacion",
+      NA, NA, "baja_matricula"
+    ),
+    stringsAsFactors = FALSE
+  )
+  stopifnot(nrow(casos) == 22L)
+
+  for (i in seq_len(nrow(casos))) {
+    r <- tryCatch(normalizar(casos$entrada[i]), error = function(e) conditionMessage(e))
+    if (is.character(r)) {
+      stop(sprintf("Caso [%s]: se detuvo y debia reconocerse (%s).", casos$entrada[i], r), call. = FALSE)
+    }
+    if (!identical(r$categoria, casos$categoria[i]) ||
+        !identical(as.character(r$motivo_sin_categoria), as.character(casos$motivo[i]))) {
+      stop(sprintf("Caso [%s]: esperado %s / %s, obtenido %s / %s.",
+                   casos$entrada[i], casos$categoria[i], casos$motivo[i],
+                   r$categoria, r$motivo_sin_categoria), call. = FALSE)
+    }
+  }
+
+  # Un vector completo conserva el orden y el largo.
+  v <- normalizar(casos$entrada)
+  stopifnot("Vector: largo distinto" = nrow(v) == nrow(casos),
+            "Vector: categorias fuera de orden" = identical(v$categoria, casos$categoria))
+
+  # Etiquetas desconocidas: cada una detiene y el mensaje trae la etiqueta.
+  desconocidas <- c(
+    "SIN INFORMACI\u{00D3}N",          # portal: anio sin fila en la base
+    "Sin categor\u{00ED}a",            # DEP 2026: sin motivo
+    "No est\u{00E1} en base 2026",     # DEP
+    "MEDIO BAJO",                      # sin guion: no observada
+    "ALTO*", "", NA
+  )
+  for (d in desconocidas) {
+    m <- tryCatch({ normalizar(c("ALTO", d)); "no se detuvo" }, error = function(e) conditionMessage(e))
+    esperado <- if (is.na(d)) "'<NA>' (1)" else if (!nzchar(d)) "'<vacio>' (1)" else sprintf("'%s' (1)", d)
+    if (!grepl(esperado, m, fixed = TRUE)) {
+      stop(sprintf("Desconocida [%s]: se esperaba una detencion con %s; obtenido: %s.",
+                   if (is.na(d)) "NA" else d, esperado, m), call. = FALSE)
+    }
+  }
+
+  # El mensaje cuenta las repeticiones y nombra el origen.
+  m <- tryCatch({ normalizar(c("SIN INFORMACI\u{00D3}N", "ALTO", "SIN INFORMACI\u{00D3}N"), origen = "cdb_2026.xlsx"); "no se detuvo" },
+                error = function(e) conditionMessage(e))
+  if (!grepl("cdb_2026.xlsx: 2 fila(s)", m, fixed = TRUE) ||
+      !grepl("'SIN INFORMACI\u{00D3}N' (2)", m, fixed = TRUE)) {
+    stop(sprintf("Conteo: se esperaba el origen y '(2)'; obtenido: %s.", m), call. = FALSE)
+  }
+
+  cat(sprintf("=== CATEGORIA OK: %d etiquetas reconocidas + %d desconocidas detenidas ===\n",
+              nrow(casos), length(desconocidas)))
+})
`````
<!-- fin:e22.patch -->

#### `50_0_alcance.txt`

Unión de los ALCANCE de §5 más el índice, con su línea centinela (🔒5).

<!-- pieza:50_0_alcance.txt -->
`````text
## centinela_alcance
10_utils/10_categoria.R
30_procesamiento/31_leer_normalizar.R
tests/auditar_cifras.R
tests/test_categoria.R
tests/test_auditoria_f3.R
50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md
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
5. **Piezas.** Primero, como comando de una línea (escritura, sin pre-registro), `sed -n '/^<!-- pieza:extraer.sh -->$/,/^<!-- fin:extraer.sh -->$/p' <EXP>/50_encargo.md | sed '1,2d' | sed '$d' | sed '$d' > <TMP>/extraer.sh`; luego `<MEDIR>` con `--comando='md5sum <TMP>/extraer.sh | cut -c1-32'` → el md5 de `extraer.sh` de §7. Luego, en tandas separadas, `<MEDIR>` con `--comando='for p in arbol.sh atrib.sh staged.sh alcance.sh privacidad.sh anclas.sh senal.sh entorno.sh esfuerzo.sh parse.sh aviso.sh; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 11 md5 de §7 de esas piezas, en ese orden, unidos por ` / `; `<MEDIR>` con `--comando='for p in pipeline.sh pruebas.sh alertas.sh cobertura.sh tray.sh slep.sh verificar_slep.R trayv.sh verificar_tray.R conjunto.sh pruebas22.sh calib22.sh e22.patch; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 13 md5 de §7 de esas piezas, en ese orden. Luego `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_alcance.txt <A>/50_0_alcance.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='for f in <TMP>/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok'` → `sintaxis_ok`. Calibración del extractor: `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md no_existe <TMP>/vacio.txt'` → `d41d8cd98f00b204e9800998ecf8427e`.
6. **Precondiciones, un `<MEDIR>` por tanda:**
   - `git rev-parse --abbrev-ref HEAD` → `main`;
   - `git rev-parse --short HEAD` → `ac21ec3`;
   - `git diff --no-renames --name-only 84930c0 HEAD | grep -v 20261216_slep_dc1_cartera/ | grep -vx 50_documentacion/encargos/50_indice_encargos.md | wc -l` → `0` (entre el `deploy(motor)` de los 9 SLEP y `<H0>` solo cambiaron el índice de encargos y el expediente de ese encargo);
   - `git rev-list --left-right --count @{u}...HEAD` → `0	0` (sin `fetch`: la referencia local de `origin/main` es la del push del titular, que publicó `ac21ec3`);
   - `git remote get-url origin` → `https://github.com/tomgc/slep_categoria_desempeno.git`;
   - `bash <TMP>/arbol.sh` → `arbol 0` (la compuerta es solo `arbol 0`; la salida completa de `git status --porcelain --no-renames --untracked-files=all` se anota además como `dato:` y trae las tres líneas del expediente, `?? <EXP>/50_encargo.md`, `?? <EXP>/50_log.md` y `?? <EXP>/anexos/50_0_alcance.txt`, más los registros de la sesión 36 de §1, de 1 a 2);
   - `git stash list | wc -l` → `0`;
   - `git worktree list | wc -l` → `1`;
   - `grep -m1 ^sesion_abierta: 50_documentacion/activa/ESTADO.md` → `sesion_abierta: true`.
   Además, como `dato:`: los archivos de memoria de Claude Code cargados al iniciar, según lo que la propia sesión ve en su contexto (no hay comando que lo mida): ninguno fuera del `CLAUDE.md` del repositorio, y la línea «Memoria automática de Claude Code: apagada.» presente en el mensaje de lanzamiento (si falta esa línea, condición 12; un archivo o una instrucción de memoria que inyecta el entorno es `dato:` y va a «Desviaciones», §0.3).
   Después: `md5sum <EXP>/50_encargo.md` (`dato:`; la forma exacta de su salida se anota para §6.3 paso 3, y sus primeros 32 caracteres, entre comillas, son `encargo_md5` en la ficha); el anexo de auditoría de este encargo → `auditoria_redaccion` en la ficha; commit `docs(encargo)` solo de `<EXP>/50_encargo.md` (§6.2, esperado del `diff --cached`: `A	50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md`); `git rev-parse --short HEAD` → `hash_inicial` en la ficha y en esta sección (`dato:`). Luego `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`.
7. **H2 (entorno).** Primero `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_entorno_esperado.txt <A>/50_0_entorno_esperado.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=<A>/50_0_entorno_esperado.txt | tail -1'` → `comparadas: 6 | difieren: 0` (sistema Windows, `Rscript` en el PATH, R 4.5, locale UTF-8, `bash` y `git` presentes; rama: `r_version` distinta de 4.5 vuelve a aplicar la condición 12). Luego `<MEDIR>` con `--comando='bash <TMP>/esfuerzo.sh'` → `ausente` (`CLAUDE_CODE_EFFORT_LEVEL` manda sobre el esfuerzo del lanzamiento; la sonda solo dice si está definida, no su valor). Las claves completas, con `claude:`, la versión de R y `var.LC_CTYPE`, quedan como `dato:` con una segunda corrida sin `tail`, como comando simple; la clave `claude` no se compara porque desde R en Windows puede salir `no_medible` sin que falte Claude Code. Ramas: `esfuerzo.sh` con `high` es `dato:` y la sesión sigue (es el esfuerzo de `EJECUCIÓN:`); con otro valor aplica la condición 12; `locale_ctype` distinta de `Spanish_Chile.utf8` es `dato:`.
8. **H3 (kit), segunda medición.** `<MEDIR>` con `--comando='git --no-optional-locks -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R | wc -l'` → `0`. La primera medición de H3 va en el paso 4, antes de usar `medir.R`.
9. **H4 (anclas).** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 11 valores de la columna «md5 en `<H0>`» de §3, en ese orden, unidos por ` / `; y `<MEDIR>` con `--comando='ls 40_salidas/intermedios'` → `categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet`. Otra salida aplica la condición 4.
10. **H5 (entorno de ejecución).** `<MEDIR>` con `--comando='bash <TMP>/entorno.sh <TMP>'` → `paquetes TRUE`. Rama (condición 6): `paquetes FALSE` → T2 queda no ejecutada (rama de paquetes). Luego `<MEDIR>` con `--comando='date +%Y'` → `2026` (el año que fija `ANIO_EN_CURSO` del paso 30; rama: otro año es `dato:`, los esperados de `aviso.sh` en T1 paso 4 y de `anio_en_curso` en T2 paso 3 cambian y esas mediciones quedan como duda, sin congelar).
11. **H6 (calibraciones)**, sobre el árbol sin cambios. Primero, con la herramienta de escritura en `<TMPW>`: `atrib_plantado.txt` con las dos líneas `Co-Authored-By: x` y `texto`; `arbol_plantado.txt` con las cuatro líneas `?? 50_documentacion/andamios/20261216_pendientes_sesion36.md`, `?? x.txt`, ` M .gitignore` y `?? 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_log.md`. Luego, dos comandos de una línea, cada uno en su tanda (el RUT y el correo se arman en tiempo de ejecución para que el encargo versionado no los contenga): `bash -c 'printf "texto %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/staged_plantado.txt; printf "Co-Authored-By: Claude <noreply@%s.com>\n" anthropic >> <TMP>/staged_plantado.txt'`; `bash -c 'sed "s/TRAJ_ALTURA_BASE = 7;/TRAJ_ALTURA_BASE = 8;/" 30_procesamiento/33_app.jsx > <TMP>/senal_plantado.jsx'`. Luego, un `<MEDIR>` por tanda:
    - `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; y la base `bash <TMP>/atrib.sh ac21ec3 HEAD` → `atribucion 0` (incluye el commit `docs(encargo)`);
    - `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`;
    - `bash <TMP>/arbol.sh archivo <TMP>/arbol_plantado.txt` → `arbol 2 / ?? x.txt / M .gitignore`;
    - `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 18`; y la base `bash <TMP>/alcance.sh ac21ec3 HEAD <A>/50_0_alcance.txt` → `fuera 0` (el diff trae `<EXP>/50_encargo.md`, que el filtro del expediente descarta);
    - 🔒6: `git diff --no-renames --name-status ce65caa c5a1b16 -- 20_insumos 40_salidas` → `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx`;
    - 🔒2: `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`; y la base `bash <TMP>/senal.sh` → `senal 6`;
    - 🔒8: `md5sum <TMP>/senal_plantado.jsx | cut -c1-32` → `2fc42e62b0f11644e2c1f6f0dc57f578`; y la base, el comando de 🔒8 de §4 → sus tres md5;
    - el aviso en `<H0>`, que ya tiene el bloque de constantes desde `6e99ae6`: `bash <TMP>/aviso.sh <TMP>` → `2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1` (los casos 2025L y 2024L son su control positivo; el parche no toca el paso 30);
    - `bash <TMP>/privacidad.sh <TMP>/priv` sobre un expediente plantado: antes, en su tanda, como comando de una línea, `bash -c 'mkdir -p <TMP>/priv/anexos; printf "rut %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/priv/50_log.md; printf "\342\200\224\n" >> <TMP>/priv/50_log.md; printf "ruta %s:/U%s/x\n" C sers > <TMP>/priv/anexos/plantado.txt'`; esperado `rut_codigo=0 raya=1 rutas_codigo=0`.
12. **Cierre de FASE 0.** La sección se cierra con cada premisa de §1 medida o marcada «se mide en Tn», la rama de H5 que aplicó (ninguna o de paquetes), el modo automático de permisos como viñeta sangrada bajo «Intervenciones humanas:» y `dato: fin`.

### 8.1 T1 (FASE 1): traducción de etiquetas, validaciones, auditoría, pruebas y decisión

1. **Parche, comprobación.** `<MEDIR>` con `--comando='git apply --check <TMP>/e22.patch; echo "rc $?"'` → `rc 0`. Otra salida aplica la condición 7: T1 se congela y T2 queda no ejecutada (depende de T1).
2. **Parche, aplicación (autorización 4):** `git apply <TMP>/e22.patch` (comando, sin pre-registro; §0.4).
3. **md5 de lo instalado.** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 11 valores de §3: para los seis archivos de T1, los de la columna «después (T1)»; para los demás, los de `<H0>`; en el orden de §3, unidos por ` / `. Un valor distinto congela T1 (residual), y T2 queda no ejecutada.
4. **Sintaxis y regresión del paso 30.** `<MEDIR>` con `--comando='bash <TMP>/parse.sh'` → `parse_ok`; y `<MEDIR>` con `--comando='bash <TMP>/aviso.sh <TMP>'` → `2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1` (el paso 30 no cambia; fuente: el clon). Rama: con `date +%Y` distinto de `2026` en H5, la salida de `aviso.sh` es `dato:` y duda, sin congelar. Otra salida congela T1.
5. **Pruebas nuevas y su calibración.** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pruebas22.sh <TMP>'` → el esperado de PRUEBAS para las dos pruebas nuevas (§0.1 punto 6); luego, en otra tanda, `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/calib22.sh <TMP> <hash_inicial>'` → la calibración de §4 🔒7 (las dos fallan con el código de `<H0>`). Rama de la calibración: si los dos códigos son `1` y solo difiere el texto de una línea `Error` (por ejemplo, por el idioma de R), la salida es `dato:` y la tarea sigue (FASE R lo juzga ADVIERTE); un código `0` en la calibración congela T1 (la prueba no discrimina). Otra salida de `pruebas22.sh` congela T1.
6. **Commit T1** (§6.3 paso 3 y luego §6.2): `git add -- 10_utils/10_categoria.R 30_procesamiento/31_leer_normalizar.R tests/auditar_cifras.R tests/test_categoria.R tests/test_auditoria_f3.R 50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md`; esperado de `git diff --cached --name-status --no-renames`: `A	10_utils/10_categoria.R / M	30_procesamiento/31_leer_normalizar.R / A	50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md / M	tests/auditar_cifras.R / A	tests/test_auditoria_f3.R / A	tests/test_categoria.R` (el separador entre la letra y la ruta es un tabulador; git las ordena por ruta). El hash del commit es `hash_t1` (`dato:`).
7. **Cierre de T1:** 🔒1 (vacío), 🔒2, 🔒3, 🔒5, 🔒6 (vacío) y 🔒8; §6.3 paso 4.

### 8.2 T2 (FASE 2): regeneración, verificación y commit del motor

Requiere T1 completada y la rama de paquetes sin aplicar; si no, queda no ejecutada y abre su sección con ese estado.

1. **Referencias.** Cada uno en su tanda (comandos, autorización 3): `git show <hash_inicial>:docs/index.html > <TMP>/ref.html`, `git show 053656f:docs/index.html > <TMP>/viejo.html` y `git show <hash_inicial>:docs/trayectorias.html > <TMP>/tray_ref.html`. Luego `<MEDIR>` con `--comando='md5sum <TMP>/ref.html <TMP>/viejo.html <TMP>/tray_ref.html | cut -c1-32'` → `87e25ae077deb1045dcc088af3915517 / a89e47e09499022a2d2ac121b63796fd / ea9f514aaf1e4cdf0f4fee7241ecc4c4` (el motor y la vista de `<H0>` y el motor anterior a 2026; fuente: `md5sum` por el puente y `git show` en el clon).
2. **Calibraciones, antes del pipeline.** Un `<MEDIR>` por tanda, con `--timeout=560`, con los esperados de §4 🔒1: `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/ref.html`; `bash <TMP>/slep.sh <TMP> <TMP>/viejo.html <TMP>/ref.html`; `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/viejo.html`; y `bash <TMP>/trayv.sh <TMP> <TMP>/tray_ref.html <TMP>/tray_ref.html`. Luego, como comando de una línea en su tanda (autorización 1), `bash -c 'sed "s/\"n\":\[42,45,46,46,8,8,8\]/\"n\":[43,45,46,46,8,8,8]/; s/\"anios\":\[2016,/\"anios\":[2015,/" <TMP>/tray_ref.html > <TMP>/tray_plantado.html'` (cambia dos bytes: el primer conteo de un SLEP y el primer año), y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/trayv.sh <TMP> <TMP>/tray_plantado.html <TMP>/tray_ref.html'` → la calibración de la vista plantada (§4). Luego `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/tray.sh <TMP>'` → la calibración de la prueba de trayectorias (§4, 🔒7). Una salida distinta en una de las cinco de 🔒1 congela T2 (la sonda no discrimina), sin correr el pipeline. Rama de la de trayectorias: otra salida (los intermedios de la estación pueden no ser los de `<H0>`) es `dato:` y la tarea sigue; FASE R la juzga ADVIERTE.
3. **Pipeline (autorización 5).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pipeline.sh <TMP>'` → `rc 0 / ok_pasos 5 / avisos 1 / anio_en_curso 0 / OK: 45 SLEPs - 216 comunas - 3057 establecimientos. / Incluye 19 SLEP(s) con traspaso prospectivo 2026 a 2027 (RBDs municipales). / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026) / 35_generar_trayectorias.R: OK. SLEP 45 (filas 317), referente 7 filas, anios 2016 2017 2018 2019 2026, region inicial 5 (8 SLEP)` (fuente: el clon, `run_all()` con el parche, salvo `avisos 1`, el aviso de `fs` que emite la estación). Después, siempre y una sola vez, `grep -iE -A1 "warning|advertencia|aviso" <TMP>/run_all.txt` (comando simple, en su tanda) va como `dato:`: el aviso esperado es `package 'fs' was built under R version 4.5.3`. Ramas: si solo difiere `avisos`, o el aviso es otro, ese `dato:` basta y la tarea sigue (FASE R lo juzga ADVIERTE; un aviso «package ... was built under R version» es `dato:` con el nombre del paquete); un `anio_en_curso` distinto de 0 es `dato:` y duda y la tarea sigue; un `rc` distinto de 0 o un paso sin OK congela T2, con las últimas 20 líneas de `<TMP>/run_all.txt` en `<A>/50_t2_run_all_cola.txt` (antes, `wc -l < <TMP>/run_all.txt` como comando simple, para leer con la herramienta de lectura desde ese `offset` en `<TMPW>/run_all.txt`; se escriben con la de escritura, con las rutas personales reemplazadas por `<HOME>`). Si el paso 31 se detuvo, la línea con «etiqueta de categoria no reconocida», «valores inesperados», «combinaciones» o «motivo_sin_categoria» va además como `dato:` y como duda (un insumo trae un dato que la lista cerrada o las validaciones no aceptan: lo decide el titular). Si T2 se congela después de este paso, va además un `dato:` y una línea `residuo:` por cada ruta que imprima `git status --porcelain --no-renames -- docs`, más `40_salidas/` (ignorada), regenerada con el código de T1.
4. **Payload y conjunto (🔒1).** Las tres mediciones de 🔒1 desde T2 (§4), motor, vista y conjunto, cada una en su tanda. Otra salida es 🔒1 en FALLA: T2 se congela sin commit (condición 8) y `docs/index.html` queda como `residuo:`.
5. **Pruebas (🔒7).** Las cinco mediciones de 🔒7 (§4), cada una en su tanda. Otra salida congela T2 sin commit, con `docs/index.html` como `residuo:`, y con la tabla de familias de `<TMP>/auditoria.txt`, el mensaje de `<TMP>/spot.txt`, la última línea de `<TMP>/alertas.txt`, las últimas 5 de `<TMP>/cobertura.txt`, las de `<TMP>/tray.txt` o las de `<TMP>/p22_categoria.txt` y `<TMP>/p22_f3.txt` resumidos en un `dato:`.
6. **Árbol de la tarea.** `<MEDIR>` con `--comando='git status --porcelain --no-renames --untracked-files=all -- docs 40_salidas tests'` → ` M docs/index.html`, con su espacio inicial (las salidas de `40_salidas/` y `tests/reportes/` están ignoradas; `docs/trayectorias.html` se reescribe con los mismos bytes). Rama: si también aparece ` M docs/trayectorias.html`, es `dato:`, la tarea sigue, el commit lleva las dos rutas (esperado del `diff --cached`: `M	docs/index.html / M	docs/trayectorias.html`) y FASE R lo juzga ADVIERTE (🔒1 ya midió que su contenido no cambió).
7. **Commit T2** (§6.3 paso 3 y luego §6.2): `git add -- docs/index.html`; esperado de `git diff --cached --name-status --no-renames`: `M	docs/index.html`. El hash del commit es `hash_t2` (`dato:`).
8. **Cierre de T2:** 🔒1 con sus tres mediciones (forma de T2), 🔒2, 🔒3, 🔒5, 🔒6 (vacío) y 🔒8; §6.3 paso 4.

### 8.3 FASE R: auditoría propia y reparación (penúltima, obligatoria)

Corre siempre, después de la última tarea (congeladas incluidas) y antes de FASE L; ninguna tarea del grafo la tiene por descendiente. Regla de oro: **la reparación cambia el trabajo, nunca el criterio, la tolerancia, el valor esperado ni la meta.** Abre `### FASE R: auditoría y reparación` con `dato: inicio`. Pasos, en orden:

1. **Inventario de afirmaciones auditables.** Se deriva del log, no de la memoria: cada `Verificación:` y cada cifra de las secciones por fase, cada 🔒 con su comando y el alcance global. Se numera (`R-01`, `R-02`, ...) y se escribe en `<A>/50_r_inventario.txt` y en el log **antes** de auditar nada: lo que no está en el inventario no se auditó. `R-01` es el autoinforme sobre §0.3: «ningún archivo fuera del repositorio ni de `<TMP>` leído o escrito por iniciativa propia, salvo la autorización 2, y ningún `.R` ni `.sh` que una fase no ordene», re-derivado repasando la lista de llamadas. `R-02` es el arranque: «antes de la llamada de `mktemp` solo hubo la lectura de FASE 0 paso 0, sin la shell». `R-03` es la disciplina de tandas: «ninguna tanda con dos `<MEDIR>`, con un `<MEDIR>` y una edición del log, ni con dos llamadas dependientes», re-derivada repasando la lista de llamadas.
2. **Re-derivación independiente:** cada afirmación se re-deriva con un comando distinto del que la produjo, con su `esperado:` previo: (a) `git show HEAD:docs/index.html > <TMP>/publicado.html` (comando en su tanda, autorización 3) y, con `--timeout=560`, `bash <TMP>/slep.sh <TMP> <TMP>/publicado.html <TMP>/ref.html` → el esperado del motor de 🔒1 desde T2 (el blob commiteado, no el disco); (b) `git cat-file -t HEAD:50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md` → `blob`; (c) `git show HEAD:10_utils/10_categoria.R | md5sum | cut -c1-32` → `652f40c5a51e1810a0f9d43f37d07a37` y, en otra tanda, `git show HEAD:30_procesamiento/31_leer_normalizar.R | md5sum | cut -c1-32` → `81dace3670eaeabb8ecc76f77b2e7386`; (d) `git log --format=%s <hash_inicial>..HEAD` → los asuntos en orden inverso, unidos por ` / `: los `fix(auditoria)` que existan, el de T2 y el de T1; (e) `git show HEAD:docs/trayectorias.html > <TMP>/tray_publicado.html` (comando en su tanda, autorización 3) y, con `--timeout=560`, `bash <TMP>/trayv.sh <TMP> <TMP>/tray_publicado.html <TMP>/tray_ref.html` → el esperado de la vista de 🔒1 desde T2; (f) `git grep -c -F "stop(sprintf" HEAD -- 30_procesamiento/31_leer_normalizar.R` → `HEAD:30_procesamiento/31_leer_normalizar.R:9` y, en otra tanda, `<MEDIR>` con `--esperado=''` y `--comando='git grep -c -F "warning(" HEAD -- 30_procesamiento/31_leer_normalizar.R'` → vacío (en `<H0>` eran 6 y 3: las tres validaciones pasan de `warning` a `stop`; fuente: el clon). **Filas de texto:** la afirmación «el texto instalado es el auditado» se re-deriva por md5, pero «el texto instalado no contradice el resto del archivo ni sus reglas» se juzga releyendo el diff de cada archivo de T1 contra su blob de partida, archivo por archivo (`git diff --no-renames <hash_inicial> HEAD -- <ruta>`, una llamada por archivo), una sola vez: la identidad de md5 no la reemplaza. Las demás filas del inventario se re-derivan con los comandos de los pasos 3 a 5 de esta fase. Si T2 no se commiteó, (a) y (e) se omiten y se declaran; si T1 no se commiteó, sus re-derivaciones dan el estado de `<H0>` y se declaran. Panel adversarial: no aplica (subagentes 0, por contrato).
3. **Invariantes 🔒:** el comando de 🔒1 a 🔒3, 🔒5, 🔒6 y 🔒8 (§4), PASA o FALLA con salida literal; 🔒4 con las mediciones previas a cada commit (§4); 🔒7 corre una sola vez, en el paso 5.
4. **Alcance global:** 🔒5; `bash <TMP>/arbol.sh` → `arbol 0`, o, si una tarea se congeló, `arbol <n>` con exactamente las rutas declaradas como `residuo:` (rama); cualquier otra ruta no commiteada, salvo el log, `<A>`, `.claude/settings.local.json` y los registros de la sesión 36, es hallazgo y no se limpia; y `md5sum <EXP>/50_encargo.md` igual a la forma completa que imprimió FASE 0 paso 6 (sus primeros 32 caracteres son `encargo_md5`), o BLOQUEA.
5. **Regresión completa:** `bash <TMP>/parse.sh` → `parse_ok`; y 🔒7 con sus cinco mediciones (§4), con `esperado:` y `obtenido:` (si T2 no corrió, las cuatro del arnés se declaran no aplicables y `pruebas22.sh` corre igual).
6. **Control positivo de la propia auditoría**, sobre copias en `<TMP>`, nunca sobre el árbol: (a) `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; (b) `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`; (c) `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 18`; (d) con `--timeout=560`, `bash <TMP>/slep.sh <TMP> <TMP>/viejo.html <TMP>/ref.html` → la segunda calibración de 🔒1 (§4); (e) con `--timeout=560`, `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/viejo.html` → la tercera; (f) con `--timeout=560`, `bash <TMP>/trayv.sh <TMP> <TMP>/tray_plantado.html <TMP>/tray_ref.html` → la de la vista plantada; (g) con `--timeout=560`, `bash <TMP>/calib22.sh <TMP> <hash_inicial>` → la calibración de las pruebas nuevas (§4 🔒7). Rama: si T2 no llegó a sus pasos 1 y 2, los archivos de `<TMP>` que esos pasos crean no existen y (d) a (f) se declaran no aplicables (ADVIERTE), como el paso 5. Una auditoría que solo confirmó no auditó.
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
5. **Validación de la ficha:** primero `<MEDIR>` con `--comando='test -f ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R; echo "rc $?"'` → `rc 0`; luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=<LOG>; echo "rc $?"'` → `valida 50_documentacion/encargos/202612/20261217_etiquetas_categoria / rc 0`. Código 1: se corrigen las claves desde el detalle y se valida otra vez (un reintento); si persiste, se declara en `## Cierre`. Script ausente o código 2: `ficha: no validada (<causa>)` en `## Cierre`.
6. **Privacidad del expediente:** `<MEDIR>` con `--comando='bash <TMP>/privacidad.sh 50_documentacion/encargos/202612/20261217_etiquetas_categoria'` → `rut_codigo=1 raya=0 rutas_codigo=1`; y una lectura del log y de los anexos confirma que no traen filas de datos ni nombres de personas. Un RUT se reemplaza por un conteo o un hash antes del commit, y la sustitución se declara en `## Cierre`. Con `raya` distinta de 0, el log no se edita: se declara en `## Cierre` (ADVIERTE). Si un anexo propio da coincidencia de ruta, se reemplazan en él la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` con la herramienta de edición, se declara y se mide otra vez; si la coincidencia está en el log o persiste, se declara en `## Cierre`.
7. **Verificación del archivo** (exenta de pre-registro: sus valores esperados los fija esta regla, y una línea `esperado:` propia alteraría el conteo que mide; van como líneas `dato:`): `wc -c < <LOG>` y `wc -l < <LOG>` (sin `ls -l`, que trae la cuenta del titular; su salida va solo al reporte, §10); `head -1 <LOG>` = `---`; el archivo termina en salto de línea (`[ "$(tail -c 1 <LOG> | wc -l)" -eq 1 ] && echo fin_ok`, para que `wc -l` cuente bien); `grep -c '^### FASE' <LOG>` = 4 (FASE 0, 1, 2 y R; una tarea no ejecutada aporta igual su sección con `Estado: no ejecutada`); paridad: `grep -c '^esperado:'` más `grep -c '^- faltante: esperado de'` = `grep -c '^obtenido:'`; `grep -c '^## J' <LOG>` = 1 con el bloque relleno; y `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --revisar=<LOG>`, cuya línea va como `dato:`. Si un conteo difiere, lo faltante se anexa dentro de `## Cierre` como `- faltante: <FASE N o línea>` con su estado real (nunca como sección `###` después del cierre); el chequeo de secciones se da por cumplido cuando lo contado más esas líneas iguala lo esperado. Un `obtenido:` faltante se repone, en la línea siguiente a su `- faltante:`, como `obtenido: no_medible (faltante: <qué>)`; un `esperado:` faltante se declara con `- faltante: esperado de <qué>`. Las mediciones de este paso van en líneas `dato:`, nunca con `esperado:` ni `obtenido:`; las que se escriben en `## Cierre` después de medir llevan `(escrito después: FASE L)`, declarado. No se ajusta el conteo de otro modo. Cada `esperado:` hecho fuera de `medir.R` que este encargo no declaró como excepción (§0.4) es una fila de origen `ejecucion` del registro.
8. **Índice y commit, siempre:** `git add --` del log y de cada archivo de `<A>`; `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --escribir` **después** del `git add` del log; `git add -- 50_documentacion/encargos/50_indice_encargos.md` si `git status --porcelain --no-renames -- 50_documentacion/encargos/50_indice_encargos.md` no está vacío. Luego `git diff --cached --no-renames --name-only` (comando simple) igual a esa lista y `git commit -m "docs(log): etiquetas de categoria en lista cerrada (sesion 36)" -- <esa lista>`. Sin `esperado:`.
9. **Estado de cierre declarado:** hash del `docs(log)` (`git log -1 --format=%h`), en el reporte, nunca en el log. Luego `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>` para el bloque 80/20 del reporte (§10).

---

## 9. Plantillas del log (protocolo §4, v1.16)

### 9.1 Ficha (YAML al inicio del archivo)

```yaml
---
expediente: 50_documentacion/encargos/202612/20261217_etiquetas_categoria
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

Título `# Log: etiquetas de categoría en lista cerrada y validaciones que detienen (sesión 36)`; meta en una línea: «La traducción de etiquetas de categoría tiene una fuente única y cerrada, las validaciones del paso 31 detienen y F3 acepta las categorías en 0; ninguna cifra publicada cambia»; fecha (la hora del paso 1); repo y rama (`main`); `EXPEDIENTE:` y `ORIGEN:` (ninguno); ENTORNO (estación Windows, bash de Git para Windows, R con la versión medida en H2 y biblioteca global, raíz del repositorio, lanzamiento con herdr en modo automático de permisos); `EJECUCIÓN:` y `ESTIMACIÓN:` copiadas de este encargo y la orquestación real de la sesión (`subagentes usados: 0, por contrato`); `AUDITORÍA DE REDACCIÓN:` copiada de este encargo; «FASE −1: no aplica (modo automático de permisos)»; la línea `- **Grafo:** T1 (traducción de etiquetas, validaciones, auditoría, pruebas y decisión); T2 (regeneración, verificación y commit del motor) requiere T1; FASE R y FASE L fuera del grafo`; «sin subagentes»; topes (3, 2, 1); «`<TMP>` y `<TMPW>`: medidos en FASE 0» (sin su valor).

### 9.3 Rótulos de cada sección `### FASE N`

Los títulos son literales: `### FASE 0: arranque, log, punto de retorno y calibraciones`, `### FASE 1: T1, traducción de etiquetas, validaciones, auditoría, pruebas y decisión`, `### FASE 2: T2, regeneración, verificación y commit del motor` y `### FASE R: auditoría y reparación`. Con el rótulo en la línea y «ninguno» cuando no hay: Estado; Commits; Cambios sustantivos; Verificación (las líneas `medir:`, `esperado:` y `obtenido:`); Alcance; Regresión; Subagentes («sin subagentes»); Bugs; Decisiones autónomas (con la alternativa descartada y su reversibilidad); Errores propios (`EP-NN`); Defectos del encargo (`DE-NN`: cita, qué ocurrió, qué debió decir, tipo); Fricciones de entorno (`FE-NN`, viñeta sangrada `  - <qué> → <cómo se sorteó o por qué congeló>`); Intervenciones humanas (viñetas sangradas `  - <hora> <qué>`); Desviaciones; Dudas (contexto, pregunta CERRADA, qué quedó bloqueado). Las líneas con prefijo `- duda: ` e `- intervencion: ` van solo en `## Cierre`.

### 9.4 `## Cierre` (FASE L)

Un punto por línea, con su número y su rótulo literal al comienzo:

1. Resumen:
2. Inventario de commits: (`git log <hash_inicial>..HEAD --oneline`, una línea por commit, rotulada con su fase)
3. Auditoría de FASE R: tabla (o referencia) con el veredicto.
4. Verificación de invariantes: debajo, una sola línea por invariante, `- 🔒N <nombre>: PASA` o `- 🔒N <nombre>: FALLA (<evidencia>)`, y `FALLA (no medido: <causa>)` para el que no se pudo medir.
5. Decisiones del titular registradas: las de §2 (D36-10, D36-11 y D36-6; sin push, PowerShell y pipeline a cargo de Claude Code) y las que tome durante la corrida.
6. Estado de cifras: payload del motor y vista de trayectorias idénticos a los de `<H0>` (🔒1, con las líneas de `slep.sh` y `trayv.sh`); el conjunto D-C1 sin cambio (🔒1, con la línea de `conjunto.sh`); datos versionados intactos (🔒6); pruebas F1 a F4, spot-check, alertas, cobertura vacía, trayectorias y las dos nuevas (🔒7), y la calibración de las dos nuevas con el código de `<H0>`. Sin nombres de establecimientos: se citan etiquetas, RBD y conteos (traspaso v35 §12).
7. Dudas y pendientes consolidados: una línea `- duda: ` por cada duda, con su pregunta cerrada intacta, más los BLOQUEA y los REPARA abiertos; y los pendientes para el traspaso: «segunda parte del #22: cotejar la base nacional 2026 con los archivos de la DEP cargando `10_utils/10_categoria.R`, cuando la Agencia publique la base»; «una etiqueta nueva de la Agencia entra a `ETIQUETAS_CATEGORIA` solo con su equivalencia medida y la decisión del titular»; «las validaciones 6.1 a 6.3 del paso 31 no tienen prueba propia con un caso plantado: su cambio de `warning` a `stop` se revisó en el diff (FASE R paso 2); 6.1 queda como defensa redundante, porque la lista cerrada solo devuelve categorías del universo».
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
- Invariantes: <n>/8 PASA; FALLA: <nombres o ninguno>.
- Cifras críticas: <payload del motor y vista idénticos a los de `<H0>`, conjunto D-C1 sin cambio (evidencia: 🔒1) | alterado: cuál y por qué>; pruebas <verdes | cuál falló>; pruebas nuevas en rojo con el código de `<H0>` <sí | no>.
- Decisiones autónomas de mayor riesgo: hasta 3, irreversibles primero, cada una con la alternativa descartada.
- Desviaciones respecto del encargo: <dónde lo ejecutado difiere de lo escrito | ninguna>.
- Calidad del encargo: <N> defectos (<tipos>); escapo_a: <capa o revisor por defecto> | ninguno.
- Dudas abiertas: <N>; las 3 más bloqueantes con su pregunta cerrada.
- Errores propios: <N> registrados; los que costaron más de un turno.
- Qué debe verificar el revisor por sí mismo: <como mínimo, `git show --stat` de T1 y T2, la lista `ETIQUETAS_CATEGORIA` de `10_utils/10_categoria.R` contra la decisión del 2026-12-17, y el diff de las validaciones 6.1 a 6.3 del paso 31>.
- No publicado / queda al usuario: sin push por contrato (lo publica el titular después de la evaluación).
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración <hh:mm> (ficha; activa <min | no_medible>); compactaciones de contexto <n>.
```

Las tareas de «Estado por tarea» se separan con `;`. Una tarea congelada o no ejecutada se escribe `T2 no ejecutada (depende de T1)`, `T2 no ejecutada (rama de paquetes)` o `T1 congelada (<condición>)`.

---

## 10. Reporte final

- **Primera línea, sin excepción:** la salida literal de `ls -l <LOG>` y de `wc -l < <LOG>` y el hash del commit `docs(log)` (el reporte no se versiona).
- **Segundo bloque:** el bloque J copiado tal cual del log.
- Después: las líneas de `slep.sh`, `trayv.sh` y `conjunto.sh` de T2, la de `pipeline.sh`, la de `aviso.sh`, la de `pruebas.sh`, la de `alertas.sh`, la de `cobertura.sh`, la de `tray.sh`, la de `pruebas22.sh` y la de `calib22.sh`, en una línea cada una; verificaciones con evidencia; pendientes; todo residuo con sus rutas; la carpeta temporal para que el titular la borre, en su forma de Windows (`<TMPW>`; el reporte no se versiona); todo comando que el reporte proponga al titular va en PowerShell, con `Set-Location -LiteralPath 'C:\GitHub\slep_categoria_desempeno'` y, si corre R, con `$env:RENV_ACTIVATE_PROJECT='FALSE'` y `Rscript --no-init-file` (fila «PowerShell» de §2); y «lo que falló o sorprendió; si nada, decirlo explícitamente».
- **Bloque 80/20, antes de la última línea:** la salida estándar, literal, de `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>`, corrida después del commit `docs(log)`. Claude Code no la redacta ni la edita. Si el indexador falta o sale con un código distinto de `0`, esa posición dice `bloque 80/20: no derivado (<causa>)`.
- **Última línea, literal y obligatoria** (la ruta, el hash y `<N>` se copian de la primera línea):

```text
→ Sesión redactora: lee completo `50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
```

---

## 11. Exclusiones de la cadena (con su razón)

- **Push:** lo hace el titular después de leer la evaluación del log; con él, GitHub Pages publica el motor.
- **Segunda parte del #22:** la ingesta de la base nacional 2026 y el cotejo con los archivos de la DEP esperan que la Agencia publique la base.
- **Pruebas con caso plantado para 6.1 a 6.3:** fuera de este encargo; su cambio se revisa en el diff (§9.4 punto 7).
- **Nombres de establecimientos con ñ:** esperan que `slep_ficha_establecimiento` amplíe su diccionario D1 y fije el md5 de sus reglas; van en un encargo propio.
- **Iniciativa de productos SIMCE hermanos y datos canónicos:** va en su propia sesión BIBLIOTECA.
- **Documentación (#25):** contrato v2, suite, `gobernanza_datos.md`, D-S33-10 y los tres textos imprecisos del encargo de trayectorias, fuera de este encargo.
- **Último bloque de la ordenación del repositorio (#16, depende de #17) y deudas del kit:** la llamada a `bash` del inventario de versionado en Windows (#17), las reglas de encargos al kit (#26), PAT-14 al catálogo (#11) y `10_locale.R` desfasado en tres repositorios (#12); van a una sesión BIBLIOTECA.

---

## 12. Mensaje de lanzamiento

El titular lanza Claude Code con herdr en la raíz del repositorio (`C:\GitHub\slep_categoria_desempeno`), con el modelo `claude-opus-5-5`, el esfuerzo `high` y el modo automático de permisos (todo `Rscript` del encargo lleva `--no-init-file`, así que renv no se activa). El mensaje es:

```text
Ejecuta el encargo 50_documentacion/encargos/202612/20261217_etiquetas_categoria/50_encargo.md.
La primera llamada a la shell es la de mktemp.
Memoria automática de Claude Code: apagada.
Lanzado con herdr: modelo claude-opus-5-5, esfuerzo high, modo automático de permisos. Sin push.
```

---

## Anexo de auditoría de redacción
- Nivel: 3 (puntaje 5: C1, C2, C8; según puntaje)
- Rondas: 2 de 3 (ronda 1: un revisor con los papeles de conformidad, técnico y simulación, que corrió la secuencia completa en un clon de `<H0>`; ronda 2: el mismo papel sobre las correcciones, porque la ronda 1 tuvo un BLOQUEA)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, no_reejecutables 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: D36-10 (#22 parte 1, con rigor), D36-11 (6.1 a 6.3 detienen; sin regla para «Sin categoría» sin motivo), D36-6 (R 4.5.2), pipeline a cargo de Claude Code, lanzamiento con herdr en modo automático de permisos, sin push, sin Agencia, commits sin atribución, comandos en PowerShell; instrucciones del traspaso v35 §12
- Ronda 1: BLOQUEA 1, CORREGIR 6, MENOR 10
- Ronda 2: BLOQUEA 0, CORREGIR 0, MENOR 2
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 5
- Límite declarado: lo que no corre en el contenedor Linux de la sesión redactora se mide en la estación: R 4.5.2 de Windows con su biblioteca y el aviso de `fs` (T2 paso 3), la calibración de `tray.sh` antes del pipeline (necesita `40_salidas/trayectorias.html`, ignorado, que el clon no tiene; tiene rama), el texto de las líneas `Error` de `calib22.sh` con el R de la estación (tiene rama), la sonda de entorno, `cygpath` y la forma de Windows del temporal, la cadena Rscript y bash de Git para Windows de medir.R, la conducta del clasificador del modo automático y la validación de la ficha, el índice y el bloque 80/20 de FASE L. La premisa de que «Sin categoría» sin motivo solo está en el archivo de cotejo de la DEP la midió la sesión redactora sobre la copia de la estación; el clon no tiene ese archivo (lo ignora `*.xlsx`)
- Condición de la sesión: completa

Hallazgos y correcciones de la ronda 1. BLOQUEA: SIM-01, `50_0_alcance.txt` no traía `docs/index.html` ni `docs/trayectorias.html`, y 🔒5 fallaba después del commit de T2 (corregido: la pieza las trae, su md5 y la calibración `fuera 18` actualizados). CORREGIR: TEC-01, el `(` sin comillas de FASE R (f) daba error de sintaxis (ahora entre comillas dobles); CF-01, el asunto del commit `docs(log)` de FASE L era el del encargo anterior; CF-02, la línea del grafo de §9.2 y los títulos de §9.3 eran los del encargo anterior; CF-03, el anexo era el del encargo anterior (reescrito); CF-04, la excepción de `tempdir()` y de `unlink()` no nombraba a `test_auditoria_f3.R`; CF-05, §0.3 punto 3 nombraba `<H0>` y los pasos pasan `<hash_inicial>` a `calib22.sh` (aclarado: mismo contenido). MENOR corregidos: CF-06 (`arbol 2` con la rama de T2 paso 6), CF-07 (22 rutas, 4 en el ALCANCE), CF-08 (descripciones de `anclas.sh` y `parse.sh`), CF-09 (anexos en el diff de `84930c0`), CF-10 (nueve insumos de categoría), CF-11 (redacción del punto 1 de la decisión, con los md5 recalculados), CF-12 (6.1 a 6.3 sin prueba propia), CF-13 (piezas que cambian respecto de la base), CF-14 (premisa de `40_salidas/trayectorias.html`) y TEC-02 (bloque de comentario de `10_categoria.R` reajustado a 80 columnas, con los md5 recalculados). Ronda 2: todas las correcciones verificadas en el texto y en una simulación nueva (27 piezas, parche nuevo, `fuera 18` y `fuera 0` tras T2, FASE R (c) y (f) con `medir.R`); MENOR corregidos: CF-15 (la ronda 1 tuvo 10 MENOR, no 11) y CF-16 (la fila de 🔒7 trayectorias no tenía caso que disparara). El revisor reportó además un error propio en su copia (un `Rscript` sin `--no-init-file` que instaló renv en `/tmp`), sin efecto sobre el borrador.

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| condición 2 (comparación de `<H0>` con `84930c0`) | sin caso propio: misma forma que la comparación calibrada en los encargos anteriores | no aplica | si (`0` en el clon, revisor) |
| condición 2 (árbol de las precondiciones) | `arbol_plantado.txt` | si (`arbol 2`) | si (`arbol 0` en el clon) |
| condición 3 (kit) | sin caso: comparación de blobs fijados | no aplica | si (blobs iguales por el puente y en la copia del revisor) |
| condición 4 (anclas, H4) | `anclas.sh` después del parche | si (seis valores distintos) | si (11 valores de `<H0>`, clon) |
| condición 5 (piezas) | `extraer.sh` con una pieza inexistente | si (md5 del archivo vacío) | si (27 md5 iguales a §7, revisor) |
| condición 7 (`git apply --check`) | sin caso propio: código del comando | no aplica | si (`rc 0` en el clon) |
| T1 paso 3 (md5 instalados) | `anclas.sh` antes del parche | si (valores de `<H0>`) | si (columna «después (T1)», clon) |
| T1 paso 4 (`aviso.sh`) | la constante en 2025L y 2024L en copias | si (`avisos 1`; `detencion 1`) | si (`avisos 0 detencion 0` con 2026L) |
| T1 paso 5 (pruebas nuevas) | `calib22.sh` con la traducción y la auditoría de `<H0>` | si (`categoria_vieja_rc 1`, `f3_vieja_rc 1`) | si (`categoria_rc 0`, `f3_rc 0` con el parche) |
| `test_auditoria_f3.R` | discrepancia plantada en una celda nacional (dentro de la prueba) | si (detectada) | si (2 celdas en 0 sin discrepancia) |
| T2 paso 3 (pipeline) | sin caso propio: código y pasos de `run_all()` | no aplica | si (`rc 0`, 5 pasos OK, `anio_en_curso 0`, clon; `avisos 1` es el de la estación) |
| 🔒1 motor | referencia contra sí misma; motor de `053656f` en los dos sentidos | si (`previas distintas`; `agregadas 3057 de slep nuevo 720`) | si (`resto identico`, `sleps 45 -> 45`, `previas identicas`, clon y revisor) |
| 🔒1 vista | vista de `<H0>` con una cifra y el primer año cambiados | si (`resto distinto: anios`, `previas distintas`) | si (`resto identico`, referente 936 igual, clon y revisor) |
| 🔒1 conjunto | sin caso propio: lo calibró `20261216_slep_dc1_cartera` (11 contra 9 SLEP) | no aplica | si (`sleps_2027 9 \| md5 af0f5c2f…`, clon) |
| 🔒2 segunda señal | `senal_plantado.jsx` con altura 8 | si (`senal 5`) | si (`senal 6`) |
| 🔒3 atribución | `atrib_plantado.txt` | si (`atribucion 1`) | si (`atribucion 0`, revisor con identidad neutra) |
| 🔒4 privacidad del staging | `staged_plantado.txt` armado con `printf` | si (`rut 1 atribucion 1`) | si (`rut 0 atribucion 0`, revisor) |
| 🔒5 alcance | `alcance.sh ce65caa c5a1b16` | si (`fuera 18`) | si (`fuera 0` tras T1 y T2 con la pieza corregida, revisor) |
| 🔒6 datos | `git diff` entre `ce65caa` y `c5a1b16` | si (dos líneas) | si (vacío, revisor) |
| 🔒7 trayectorias | sin caso propio: regresión; la calibración antes del pipeline confirma que la prueba corre con los intermedios de `<H0>` | no aplica | si (`45 SLEP, 317 filas` después del pipeline, clon) |
| 🔒7 pruebas del arnés | sin caso propio: arnés existente | no aplica | si (en verde, clon) |
| 🔒8 interfaz | md5 de `senal_plantado.jsx` | si (md5 distinto) | si (tres md5 de `<H0>`) |
| FASE R (f) validaciones que detienen | `git grep` sobre `ac21ec3` | si (`6` y `3`) | si (`9` y vacío después de T1, revisor) |
| privacidad (FASE L paso 6) | expediente plantado con `printf` | si (`rut_codigo=0 raya=1 rutas_codigo=0`) | si (`1 0 1` en los encargos anteriores) |

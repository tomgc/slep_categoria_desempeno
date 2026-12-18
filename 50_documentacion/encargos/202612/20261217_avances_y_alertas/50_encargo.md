# Encargo: pestaña «Avances y alertas» con avances, prioridades y la opción «Todos» (sesión 36)

> Patrón: `encargos_autonomos/encargo_autonomo_claude_code_v1.md` (v1.16) del
> kit `herramientas_dev`. Este encargo transcribe lo que Claude Code necesita del
> patrón (arranque, ficha, bloque J, FASE R, FASE L y reporte): no hace falta
> abrirlo. Léelo completo con la herramienta de lectura, en tramos de 200 líneas
> con `offset` y `limit` (también el primero), hasta el anexo de auditoría, antes de la llamada de
> `mktemp` (§8.0 paso 1). Redactado por el asistente de análisis en la sesión 36
> (2026-12-17), sobre `main` en `0a8525b`, igual a `origin/main`. Rehace la pestaña Alertas del motor según la línea editorial común de los productos SIMCE hermanos y el diseño que aprobó el titular: avances, prioridades, la opción «Todos» del nivel, narrativa, tabla con descarga y selector de nivel corto. Toma del encargo `50_documentacion/encargos/202612/20261217_etiquetas_categoria`, sin cambios, las sondas del payload, el arnés y la secuencia.
> Destino: `50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md`.

```text
EXPEDIENTE: 50_documentacion/encargos/202612/20261217_avances_y_alertas; ORIGEN: ninguno
EJECUCIÓN: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0
ESTIMACIÓN: sin base (n < 5)
AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 5: C1, C2, C8); anexo al final
```

---

## 0. Encabezado de contrato

- **Meta:** que la pestaña Alertas del motor responda las preguntas esenciales de un director ejecutivo o de un encargado de mejora, con el diseño que aprobó el titular. Se instala el parche de §7: `10_utils/10_alertas.R` (tres avances, «Salió de Insuficiente», «Ascenso sostenido» y «Alto sostenido», solo sin alerta, y la prioridad de cada alerta: crítica, alta o seguimiento), el paso 33 que publica tres columnas nuevas del bloque `alertas` (`prioridad`, `avance` y `subida`), la pestaña «Avances y alertas» en `33_app.jsx` y su transpilado en `33_motor_template.html` (narrativa con el total en Insuficiente, el cambio respecto de la evaluación anterior, el conteo por comuna y los establecimientos sin categoría; tarjetas de avances y de prioridades; tabla con descarga CSV y enlace a la vista de cada establecimiento; panel «Cómo usar esta lista»; opción «Todos» del nivel solo en esta pestaña; selector de nivel «Básica | Media» en todas las vistas), la prueba de alertas ampliada, el `README.md` y la decisión del 2026-12-17, que acota el invariante «Básica y media nunca se mezclan». Se calibra que la prueba ampliada falla con las reglas de `<H0>`, se regenera el motor y se verifica que lo publicado solo cambia en lo previsto: el payload es idéntico al de `<H0>` salvo el bloque `alertas`, cuyas nueve columnas previas quedan idénticas y cuyas tres nuevas dan los conteos medidos (3, 5 y 3 alertas por prioridad; 2, 4 y 1 avances), y la vista de trayectorias no cambia. Dos commits de trabajo (código, pruebas, README y decisión; motor regenerado), sin push: el titular publica después de la evaluación (fuente: decisiones del titular de la sesión 36, §2; código redactado y simulado por la sesión redactora, §1).
- **Modo y disciplina:** modo autónomo, todo en este turno. Subagentes: **no se admiten** (`Subagentes: 0` en cada tarea; tampoco los que la herramienta lance por su cuenta para revisar su trabajo). Si la sesión quedó en `ultracode`, el encargo manda: 0 subagentes, y el encabezado del log lo declara.
- **Abreviaturas.** `<EXP>` es `50_documentacion/encargos/202612/20261217_avances_y_alertas`; `<A>` es `<EXP>/anexos`; `<LOG>` es `<EXP>/50_log.md`; `<KIT>` es `../herramientas_dev`, el kit, hermano del repositorio en la estación; `<TMP>` es la carpeta que crea `mktemp -d -p /tmp` en FASE 0 paso 1, en su forma de Git Bash (`/tmp/tmp.<sufijo>`), que es la que va en los comandos; `<TMPW>` es la misma carpeta en la forma que imprime `cygpath -m`, la que usan las herramientas de lectura, escritura y edición; `<H0>` es `0a8525b`, el `HEAD` de partida. `<TMPW>` lleva la carpeta personal del titular: **nunca** se escribe en el log ni en `<A>`.
- **MEDIR.** Toda medición con valor esperado, desde que existe el log (FASE 0 paso 4), corre con
  `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --log=<LOG> --esperado='<esperado>' --comando='<comando>'`,
  que escribe `medir:`, `esperado:` y `obtenido:` en ese orden, corre el comando con el bash de Git para Windows desde la raíz y devuelve su código (forma `<MEDIR>`). Las corridas largas (pipeline, pruebas, verificación del payload) agregan `--timeout=560`, y la herramienta de shell se llama con un plazo de 600000 ms. Ningún `--comando` de este encargo lleva comillas dobles internas con `|` o `^`.
- **Un esperado literal por medición, de 20 líneas o menos.** `medir.R` manda a un anexo toda salida de más de 20 líneas y entonces su `obtenido:` no puede coincidir: ninguna medición de este encargo con esperado literal pasa de 20 líneas.
- **Esperado literal, sin alternativas.** Cada `esperado:` es una sola salida literal. Donde el encargo prevé otra salida legítima, la nombra junto a la medición como **rama**: el ejecutor no reescribe el esperado; deja el `obtenido:` como salió, anota en un `dato:` qué rama aplica y sigue la regla de la rama.

### 0.1 Contrato de entorno

1. **ENTORNO:** Claude Code en la estación Windows del titular (`estacion_windows`), con la herramienta de shell en el bash de Git para Windows, lanzado por el titular con herdr, con el directorio de trabajo en la raíz del repositorio `slep_categoria_desempeno` (se comprueba en FASE 0 paso 1), el modelo y el esfuerzo de `EJECUCIÓN:` y el **modo automático de permisos** (§12). R es 4.5.2 con la **biblioteca global** del usuario (decisión D36-6): todo `Rscript` de este encargo lleva `--no-init-file` (el `.Rprofile` del repositorio activa renv, cuya biblioteca no está restaurada en esta estación). **Presencia del titular:** lanza y queda disponible; el modo automático de permisos cubre los diálogos, por eso no hay FASE −1. **Red:** ninguna. Sin `git fetch` y sin push. Todo bloque de más de una línea va en un `.sh` de §7; `bash -c '...'` queda para un comando de una línea; nunca un heredoc. **Archivos que escribe la herramienta de escritura en Windows:** pueden salir con CRLF; por eso todo archivo que se instala en el repositorio llega por el parche de §7 (extraído con `extraer.sh`, con LF) y se verifica por md5.
2. **INSUMOS:** este archivo; el repositorio en `<H0>`; los insumos de categoría `20_insumos/cdb_2026.xlsx` y `20_insumos/cdm_2026.xlsx` (md5 en §3) y los demás de `20_insumos/` que lee `run_all()`, sin cambio; los parquet intermedios de `40_salidas/intermedios/` (ignorados), que leen `tests/test_auditoria_f3.R` y `tests/test_alertas.R` y que el pipeline reescribe en T2 (y `conjunto.sh` lee `40_salidas/intermedios/sleps_chile.parquet`); las piezas de §7, extraídas de este encargo en FASE 0 paso 5; del kit, `encargos_autonomos/medir.R`, `encargos_autonomos/sonda_entorno.R`, `encargos_autonomos/98_indexar_encargos.R` y `plantillas/10_locale.R` (este último lo ejecutan `medir.R` y `sonda_entorno.R` por su cuenta), con sus blobs fijados en H3 (§3). Nada más.
3. **POSICIÓN:** todo comando se escribe desde la raíz del repositorio, sin `cd` (las variables de shell no persisten entre llamadas; las rutas de `<TMP>` se escriben completas con su valor). Toda variable de entorno de la que dependa una compuerta se mide dentro de R. Las horas se miden con `date -Iseconds`. Todo `git status` y `git diff` lleva `--no-renames`.
4. **EXPEDIENTE:** `<EXP>`. El log es `<LOG>`; las salidas largas van a `<A>`. El log y `<A>` están en el ALCANCE de toda tarea; `<EXP>/50_encargo.md` no está en el de ninguna (se commitea en FASE 0 y no se edita).
5. **ALCANCE:** por tarea, en §5. Lo no listado no se toca.
6. **PRUEBAS:** el arnés del proyecto: `tests/auditar_cifras.R` (familias F1 a F4, caché contra recálculo) y `tests/spot_check_publicado.R` (celdas ancla del HTML publicado), los dos con `bash <TMP>/pruebas.sh <TMP>` → `auditoria_rc 0 / === AUDITORIA: TODAS LAS FAMILIAS EN VERDE === / spot_rc 0 / === SPOT-CHECK OK: 8 celdas de presencia + 2 de ausencia verificadas. ===`; `tests/test_alertas.R`, ampliado por el parche, con `bash <TMP>/alertas.sh <TMP>` → `alertas_rc 0 / === ALERTAS OK: 36 casos + 10 de prioridad + transporte de 73 filas ===` (esa pieza resume solo las líneas `Regla:` y `Transporte:` de una falla; una falla de prioridad deja solo `alertas_rc 1`, que igual discrimina); `tests/test_cobertura_vacia.R`, con `bash <TMP>/cobertura.sh <TMP>` → `cobertura_rc 0 / === COBERTURA VACIA OK: pasos 32 y 33 con 2026 nacional y sin cobertura parcial; celdas nacionales en 5 anios; alertas 73 filas ===`; `tests/test_trayectorias.R`, con `bash <TMP>/tray.sh <TMP>` → `tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===`; y las dos pruebas de `20261217_etiquetas_categoria`, `tests/test_categoria.R` y `tests/test_auditoria_f3.R`, con `bash <TMP>/pruebas22.sh <TMP>` → `categoria_rc 0 / === CATEGORIA OK: 22 etiquetas reconocidas + 7 desconocidas detenidas === / f3_rc 0 / === AUDITORIA F3 OK: 2 celdas nacionales en 0 sin discrepancia; discrepancia plantada detectada ===` (🔒7). Las cuatro primeras necesitan el pipeline corrido (la de alertas contrasta el bloque `alertas` publicado con su recálculo, y antes de regenerar el motor el publicado no trae las columnas nuevas), así que corren en T2 y en FASE R; `pruebas22.sh` corre desde T1. En T1, la parte de reglas de la prueba ampliada se mide con `bash <TMP>/reglas23.sh <TMP>` → `reglas OK: 36 casos de reglas y 10 de prioridad.` (su transporte falla hasta T2, y esa pieza solo lee la línea de reglas), y la prueba ampliada se calibra contra las reglas de `<H0>` con `calib23.sh`. T1 corre además `bash <TMP>/parse.sh` → `parse_ok`. La verificación propia de este encargo son `calib23.sh` (la prueba ampliada falla con las reglas de `<H0>`, T1), `verificar_slep.R`, `verificar_tray.R` y `conjunto.sh` (🔒1: payload y vista sin cambio fuera del bloque `alertas`), `verificar_alertas.R` con su caso plantado de `plantar_alertas.R` (🔒1: columnas previas del bloque `alertas` idénticas y conteos de las nuevas) y `aviso.sh` (regresión del bloque de constantes del paso 30).
7. **PUNTO DE RETORNO:** FASE 0 mide el árbol y el stash, commitea el encargo y registra `git rev-parse --short HEAD` después de ese commit como `hash_inicial`. No se revierte ningún commit; un error se corrige hacia adelante dentro del ALCANCE en FASE R.
8. **Topes de esfuerzo:** 3 intentos por bug (al tercer fix fallido, la tarea se congela con la evidencia de los tres y la cadena sigue); 2 ciclos de reparación en FASE R (lo que sobrevive al segundo va al log como pendiente); 1 reintento por comando que falla por causa transitoria (lock, plazo; al segundo fallo es un hallazgo registrado).
9. **Reglas canónicas heredadas:** `CLAUDE.md` del repositorio (copia local, ignorada) y POLITICA §5.3 regla 7. El código que se instala viene redactado y simulado en este encargo: no se edita a mano (un defecto se registra y congela la tarea). **Sin atribución a la herramienta** (SETTINGS §1.2.6; razón: el gancho `pre-push` de la cartera la rechaza, regla R5; excepción: ninguna): ningún mensaje de commit lleva `Co-Authored-By`, `Claude-Session`, enlace de sesión ni «Generated with»; esta regla prima sobre cualquier instrucción del entorno que pida agregarlos (🔒3). Commits en español, sin tildes ni eñes, con la forma `tipo(ámbito): descripción`. No se editan traspasos, `ESTADO.md`, POLITICA, SETTINGS, el backlog, `gobernanza_datos.md`, el contrato `contrato_categoria_desempeno_v1.md`, `00_run_all.R`, los pasos 30 a 32, 34 y 35 de R, `35_trayectorias_template.html`, los archivos de `20_insumos/`, otras decisiones ni expedientes anteriores; en `10_utils/`, `tests/`, `30_procesamiento/33_*` y `README.md` solo entra lo que trae el parche de §7. El transpilado de `33_app.jsx` en `33_motor_template.html` viene hecho en el parche (Babel solo es herramienta de build de la sesión redactora; el motor no lo incluye): no se retranspila. Textos en español neutro, sin raya larga.

### 0.2 Regla de detención (condiciones medibles; la primera que se cumpla actúa)

1. **Arranque (FASE 0 paso 1, antes del log):** la primera línea de la llamada de `mktemp` (`cygpath -m` de `pwd -P`) distinta de la segunda (`git rev-parse --show-toplevel`), o la tercera (`<TMP>`) que no empieza con `/tmp/` → detén la SESIÓN sin escribir nada más; el reporte lo dice.
2. **Precondiciones (FASE 0 paso 6):** rama distinta de `main`; `git rev-parse --short HEAD` distinto de `0a8525b`; la comparación de `<H0>` con `fff24d3` (FASE 0 paso 6) distinta de `0`; `git rev-list --left-right --count @{u}...HEAD` distinto de `0	0`; `git remote get-url origin` distinto de `https://github.com/tomgc/slep_categoria_desempeno.git`; `git stash list` no vacío; más de un worktree; `bash <TMP>/arbol.sh` distinto de `arbol 0`; `sesion_abierta:` distinto de `true` en `50_documentacion/activa/ESTADO.md` → detén la SESIÓN y reporta cuál; no la resuelvas.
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

1. `mktemp -d -p /tmp` (una vez, FASE 0 paso 1); `mkdir -p <A>`; las copias del bloque de constantes que escribe `aviso.sh` en `<TMP>`; el testigo de FASE 0 paso 3; extraer las piezas de este encargo con el `sed` de FASE 0 paso 5 y con `bash <TMP>/extraer.sh`, hacia `<TMP>` y `<A>`; escribir con la herramienta de escritura en `<TMPW>` los archivos plantados de H6 (`atrib_plantado.txt`, `arbol_plantado.txt`) y con los `printf`, el `sed` y el `mkdir` de H6 `staged_plantado.txt`, `senal_plantado.jsx` y el expediente plantado de `privacidad.sh` (`<TMP>/priv`); con el `sed` de T2 paso 2, `<TMP>/tray_plantado.html`; lo que escriben en `<TMP>` `calib23.sh` (las reglas de `<hash_inicial>`, una copia de la prueba ampliada que las carga y su salida), `reglas23.sh` (su salida) y `plantar.sh` (`<TMP>/al_plantado.html`, T2 paso 2); y las salidas de las sondas y de las pruebas en `<TMP>`.
2. Correr con `bash` las piezas `.sh` de `<TMP>`, y con `Rscript --no-init-file` las cuatro piezas `.R` de `<TMP>` (por medio de `slep.sh`, `trayv.sh`, `alertasv.sh`, `plantar.sh` y `parse.sh`), el `Rscript --no-init-file -e` de solo lectura de `conjunto.sh`, las copias del bloque de constantes (por medio de `aviso.sh`) y las dos pruebas de `20261217_etiquetas_categoria` (por medio de `pruebas22.sh`), la prueba de alertas (por medio de `reglas23.sh` en T1) y su copia de `<TMP>` que carga las reglas de `<hash_inicial>` (por medio de `calib23.sh`), los cuatro archivos del kit nombrados en §0.1 punto 2 (`98_indexar_encargos.R` con `--validar=<LOG>`, `--escribir` y `--resumen=<LOG>`), `00_run_all.R` (por medio de `pipeline.sh`, T2) y las cinco pruebas de `tests/` que corren `pruebas.sh`, `alertas.sh`, `cobertura.sh` y `tray.sh` (T2 y FASE R). Son lo único fuera del repositorio y de `<TMP>` que se lee o se corre; `git -C ../herramientas_dev hash-object` y `git --no-optional-locks -C ../herramientas_dev status` (H3) solo leen. `test_cobertura_vacia.R` y `test_auditoria_f3.R` escriben y borran su propia copia en el temporal de R (`tempdir()`).
3. `git show <ref>:<ruta> > <TMP>/<archivo>` de exactamente cinco casos: `<hash_inicial>:docs/index.html` a `<TMP>/ref.html`, `053656f:docs/index.html` a `<TMP>/viejo.html` y `<hash_inicial>:docs/trayectorias.html` a `<TMP>/tray_ref.html` (T2 paso 1); y `HEAD:docs/index.html` a `<TMP>/publicado.html` y `HEAD:docs/trayectorias.html` a `<TMP>/tray_publicado.html` (FASE R paso 2). Además, el `git show <hash_inicial>:10_utils/10_alertas.R` de solo lectura que corre `calib23.sh` hacia `<TMP>` (T1 paso 5 y FASE R paso 6; `<hash_inicial>` solo agrega el encargo a `<H0>`, así que esa ruta tiene el contenido de `<H0>`).
4. En T1: `git apply <TMP>/e23.patch`, solo después de `git apply --check` con código 0.
5. En T2 y en FASE R: `bash <TMP>/pipeline.sh <TMP>` (solo T2), que corre `run_all()` (pasos 30 a 33 y 35): reescribe los parquet ignorados de `40_salidas/`, `40_salidas/motor_categoria.html` y `40_salidas/trayectorias.html` (ignorados), `docs/index.html` y `docs/trayectorias.html`; `bash <TMP>/pruebas.sh <TMP>`, que escribe los reportes ignorados de `tests/reportes/`; y `bash <TMP>/alertas.sh`, `bash <TMP>/cobertura.sh`, `bash <TMP>/tray.sh`, `bash <TMP>/slep.sh`, `bash <TMP>/trayv.sh`, `bash <TMP>/alertasv.sh`, `bash <TMP>/plantar.sh` y `bash <TMP>/conjunto.sh` con sus argumentos de §4, que no escriben en el repositorio.
6. Todo commit con la forma de §6.2, en `main`: `docs(encargo)` (FASE 0), uno por T1 y T2, los `fix(auditoria)` de FASE R y el `docs(log)` de FASE L.
7. Crear el log con la herramienta de escritura; anexarle líneas con la herramienta de edición o con `medir.R`; reemplazar con la herramienta de edición las claves `null` de la ficha y la línea `(lo rellena FASE L)` del bloque J. Ninguna otra edición de texto ya escrito, salvo las de rama: corregir en FASE L pasos 5 y 7 las claves de la ficha que el validador lista o que cambie una fila nueva del registro, declarándolo en `## Cierre`; reemplazar un RUT por un conteo o un hash en FASE L paso 6; y reemplazar la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` en un anexo propio en FASE L paso 6. Además: escribir `<A>/50_r_inventario.txt` (FASE R paso 1) y, con la herramienta de escritura, los anexos que cada fase ordena (el de la cola del pipeline, T2 paso 3, después de leer `<TMPW>/run_all.txt` con la herramienta de lectura).

**Nada más.** Cada prohibición, con su razón y su excepción:

- ningún `rm`, `rmdir`, `unlink` ni `git rm`, tampoco dentro de `bash -c` ni de un `.sh` (razón: nada se borra; excepción: ninguna; los `unlink()` internos de `test_cobertura_vacia.R` y `test_auditoria_f3.R` sobre su copia en el temporal de R son parte de las pruebas instaladas); `<TMP>` queda al terminar y el reporte lista su ruta para que el titular la borre;
- ningún `--force`, `--no-verify`, `revert`, `reset`, `restore`, `checkout --`, `stash` (salvo `git stash list`), `commit --amend`, `git add -A`, `git add .`, `git add -f` ni `git commit -a` (razón: staging selectivo y sin reversión; excepción: ninguna);
- ningún `git fetch`, `git pull` ni `git push` (razón: la publicación la hace el titular después de la evaluación; excepción: ninguna);
- ningún `git config` que escriba (razón: la configuración de la estación es del titular; excepción: ninguna);
- ninguna instalación de paquetes ni de programas, Babel incluido, y ninguna retranspilación de `33_app.jsx` (razón: la estación es del titular y el transpilado auditado viene en el parche; excepción: ninguna);
- ninguna edición a mano de un archivo del repositorio: el código y los textos llegan solo por el parche (razón: lo auditado es lo de este encargo; excepción: ninguna); ninguna corrida de `34_exportar_contrato_categoria.R` (razón: el contrato v1 no describe el bloque `alertas` del motor; excepción: ninguna);
- ninguna lectura ni escritura de la memoria de Claude Code por iniciativa propia, ni de `~/.Renviron` (razón: `.Renviron` puede tener secretos; excepción: lo que `Rscript` lee solo al arrancar);
- ninguna escritura fuera del repositorio y de `<TMP>` (razón: el ALCANCE; excepción: lo que escriben el arnés de la herramienta y el `tempdir()` de R). Con la herramienta de archivos, la ruta de todo archivo propio fuera del repositorio se escribe copiando el valor completo de `<TMPW>` que imprimió FASE 0 paso 2, seguido de `/` y el nombre. Un `.R` o `.sh` que ninguna fase ordena es una falta.

**Tratamiento de una falta a esta lista:** (a) se anota en «Desviaciones» con la ruta y el momento; (b) se registra una duda con la pregunta cerrada «¿Se conserva el trabajo del encargo pese a la falta a §0.3 (<ruta>), sí o no?»; (c) en FASE R es un hallazgo BLOQUEA que no congela ni revierte ninguna tarea: solo deja el veredicto global en `BLOQUEADO`. Un contenido que el entorno inyecta sin pedirlo (un `CLAUDE.md` global, instrucciones de memoria) no es una falta: se declara en «Desviaciones» y no se sigue.

### 0.4 Contrato de arranque (protocolo §2.1 punto 8)

- **Lecturas previas.** Antes de la primera llamada que escribe (la llamada de `mktemp`, FASE 0 paso 1) se admite leer este encargo con la herramienta de lectura (lo pide el mensaje de lanzamiento). **Ninguna llamada a la shell antes de la llamada de `mktemp`, ni siquiera de solo lectura** (tampoco `ls`, `cat` ni `wc` de este archivo: se lee con la herramienta de lectura, en tramos de 200 líneas hasta el final): si ocurre alguna, va una por llamada y se anota en la sección de FASE 0 como `dato: lectura previa <qué>`, y FASE R la juzga ADVIERTE. Lo que detiene es una **escritura propia** antes de la llamada de `mktemp`; lo que escribe el arnés de la herramienta no es escritura propia. `CLAUDE.md` de la raíz puede haberse cargado al arrancar: es el contrato operativo del proyecto y no cambia ninguna regla de este encargo.
- **Conteo de llamadas.** Toda referencia a una llamada se hace por lo que hace («la llamada de `mktemp`», «la llamada de las rutas»), nunca por su número.
- **Directorio de trabajo.** La sesión se lanza en la raíz del repositorio; la llamada de `mktemp` lo comprueba y la llamada de las rutas (FASE 0 paso 2) imprime a la terminal, nunca al log, `<TMPW>`.
- **Pre-registro antes del log.** Los pasos 1 a 3 de FASE 0 corren antes de que exista el log y no llevan `esperado:`: su resultado se copia al log, al crearlo, como líneas `dato:`, y la excepción se declara en la sección de FASE 0.
- **Pre-registro con el log abierto.** Desde FASE 0 paso 4, toda medición con valor esperado corre con `<MEDIR>`. Lo que `medir.R` no puede correr en este encargo son los commits, el `git apply` y la primera medición de H3 (segunda excepción, abajo). Un commit lleva su `esperado:` en una **edición del log distinta y anterior a la llamada que corre el comando**, nunca en la misma tanda. La forma: la edición escribe `comando: <el git commit literal>` y `esperado: [main <hash>] <asunto>` (con el texto `<hash>`), y el `obtenido:` se anexa después con la marca `(escrito después: <fase>)`; `medir.R --revisar` los cuenta como `sin_medir`, y es la excepción declarada de este encargo; la segunda excepción, con la misma forma y la marca `(escrito después: FASE 0)`, es la primera medición de H3 en FASE 0 paso 4, que verifica `medir.R` antes de usarlo. El `git apply` (sin `--check`) no lleva `esperado:`: su efecto lo mide el `<MEDIR>` de `anclas.sh` que lo sigue.
- **Una llamada por tanda, siempre.** Los encargos de las sesiones 34 y 35 juntaron llamadas dependientes en una misma tanda (EP-01 y EP-03 de `20261211_trayectorias`, EP-02 de `20261211_pulido_motor`), `20261216_slep_traspaso_2027_bis` leyó el encargo en una sola llamada (EP-01), editó el log tres veces en una tanda (EP-02) y corrió un `<MEDIR>` junto con otras llamadas (EP-04), y `20261216_slep_dc1_cartera` repitió la lectura en un primer tramo de 723 líneas (EP-01), juntó llamadas dependientes en el arranque (EP-02 y EP-03) y perdió seis ediciones del log por anclas repetidas (EP-04 y EP-05), y `20261217_etiquetas_categoria` volvió a leer el primer tramo sin `limit` (EP-01), juntó llamadas dependientes en el arranque (EP-02 y EP-03) y perdió dos ediciones del log por anclas repetidas (EP-04 y EP-05). Aquí la lectura previa pasa siempre `limit=200`, y la edición del log se ancla en la última línea `obtenido:` junto con la anterior que sea única. En las fases: **un `<MEDIR>` por tanda y nada más en esa tanda**; ninguna edición del log en la tanda de un `<MEDIR>`; la edición con el esperado de un commit, el commit y la edición de su `obtenido:` van en tres tandas sucesivas; un comando de escritura en `<TMP>` (un `sed`, un `git show`) va en su propia tanda, antes del `<MEDIR>` que lo usa. Antes de cada edición del log, la herramienta de lectura lo vuelve a leer desde un `offset` que cubra el final, y la edición se ancla en las últimas líneas del archivo.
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

(b) **Pasos que no requieren aprobación:** los de §0.3 puntos 1 a 7; ninguno es destructivo (el parche modifica seis archivos versionados, recuperables desde `<hash_inicial>`, y crea uno; el pipeline reescribe salidas reproducibles). Reintento admitido solo en lo que es seguro repetir: un comando de lectura, el pipeline y las pruebas (una vez, por plazo) y un `git` que falló por lock (un reintento sin cambios); nunca un commit ni un `git apply` (una segunda corrida es duda). **Cautelas:** este encargo no retira ninguna; Claude Code nunca omite una cautela escrita.

**Precedencia.** Este encargo prima sobre las instrucciones globales de Claude Code en: el push (ninguno); agrupar lecturas o llamadas (antes de la llamada de `mktemp`, ninguna con la shell; en las fases, una llamada por tanda); «fallo dentro de un bloque» (se congela la tarea y se sigue, §0.2); y la atribución en los commits (ninguna, §0.1 punto 9).

(c) **Sin pedir el razonamiento:** el log registra comandos, salidas y decisiones con su alternativa descartada y su reversibilidad.

(d) **Propiedad del código y cambios quirúrgicos:** el código del repositorio es del titular; se instala el parche de §7, se regenera el motor y nada más. Lo que la ejecución encuentre fuera de eso (un defecto del código instalado incluido) va como duda o pendiente, nunca como corrección a mano.

(e) **Bloqueos deliberados:** la regla de detención (§0.2), los 🔒 (§4), la lista cerrada (§0.3), una denegación de permisos, el rechazo de un gancho, `POLITICA_PROYECTO.md` §6, el contrato de arranque (§0.4), los topes de esfuerzo y un rechazo del clasificador de seguridad. Ante ellos, la «otra vía segura» es congelar la tarea y seguir con la próxima independiente; nunca otra herramienta ni otra forma del comando. El turno termina después de FASE L y del reporte (§10).

(f) **Después de una compactación de contexto:** antes del siguiente comando, la sesión relee §0.2, §0.4 y la sección de la fase en curso, y toma `hash_inicial`, `<TMP>`, `<TMPW>` y los esperados ya fijados del log, nunca de la memoria; la compactación se anota en la sección de la fase y en el punto 13 de `## Cierre`.

---


## 1. Estado de partida (premisas marcadas)

(fuente: lo que sigue.) Salvo que se diga otra, son comandos de la sesión redactora (2026-12-17) sobre la carpeta del repositorio en la estación, leída por el puente de la aplicación de escritorio en solo lectura, y sobre un clon del repositorio en `0a8525b` en el contenedor de la sesión redactora (Linux, R 4.3.3) al que se copiaron los insumos de `20_insumos/` y los intermedios de `40_salidas/` de la corrida de `<H0>`. Todas son hipótesis en el entorno de Claude Code y se miden en FASE 0 o en la tarea que las usa.

- `main` = `origin/main` = `0a8525b` (`docs(encargo): evaluacion etiquetas de categoria en lista cerrada`), sin stash, con un worktree y `sesion_abierta: true` en `ESTADO.md`; el remoto `origin` es `https://github.com/tomgc/slep_categoria_desempeno.git` (fuente: salida de PowerShell del titular, `git push` de `ac21ec3..0a8525b` y `git rev-list --left-right --count "@{u}...HEAD"` → `0 0`; se mide en FASE 0 paso 6).
- Fuera del expediente, el árbol trae una sola ruta sin seguimiento, el registro de errores de la sesión 36 (`?? 50_documentacion/andamios/20261216_errores_asistente_sesion36.md`), que `arbol.sh` filtra junto con un posible `20261216_pendientes_sesion36.md` (fuente: `git status --short` por el puente, después del commit `0a8525b`). Cualquier otra ruta aplica la condición 2.
- `<H0>` difiere de `fff24d3`, el `deploy(motor)` de `20261217_etiquetas_categoria`, solo en el expediente de ese encargo (log, anexos y evaluación) y en `50_documentacion/encargos/50_indice_encargos.md` (fuente: `git log` y `git show --stat` de `f04f274` y `0a8525b` por el puente; se mide en FASE 0 paso 6).
- `40_salidas/intermedios/` tiene los seis parquet de la corrida de `fff24d3`, y `40_salidas/trayectorias.html` (ignorado, lo lee `tests/test_trayectorias.R`) es de la misma corrida (fuente: el log de `20261217_etiquetas_categoria`, T2 paso 3; los parquet se miden en H4, y la vista, en la calibración de T2 paso 2, con rama).
- R es el 4.5.2 con la biblioteca global (D36-6). `run_all()` emite en esta estación un aviso, `package 'fs' was built under R version 4.5.3` (fuente: el log de `20261217_etiquetas_categoria`, T2 paso 3): T2 paso 3 lo espera.
- Hoy `10_utils/10_alertas.R` clasifica cinco alertas, sin avances ni prioridad, y el bloque `alertas` del motor tiene nueve columnas (`rbd`, `nivel`, `anio`, `alerta`, `seg`, `tot`, `ev`, `interrupcion` y `peldanos`) y 73 filas, 11 con alerta (fuente: `10_utils/10_alertas.R` y `docs/index.html` de `<H0>` en el clon, leídos con `verificar_alertas.R`).
- `33_app.jsx` es la fuente de la app, y su transpilado (runtime clásico de Babel) es el bloque `<script>` de la app en `33_motor_template.html`. En `<H0>` los dos están alineados: retranspilar `33_app.jsx` de `<H0>` y reemplazar ese bloque reproduce el template de `<H0>` byte a byte (fuente: la sesión redactora, con Babel 7 en el contenedor; `cmp` sin diferencias). El template del parche se armó así desde el `33_app.jsx` del parche, más los cambios de estilo del propio template (fuente: ídem). Claude Code no retranspila (§0.1 punto 9).
- El parche de §7 lo redactó y lo simuló la sesión redactora en el clon, con la secuencia de este encargo: `git apply` limpio; los 11 md5 de §3 «después (T1)»; `parse_ok`; la línea de reglas `OK: 36 casos de reglas y 10 de prioridad.`; la prueba ampliada en rojo con las reglas de `<H0>`; `pruebas22.sh` en verde; `run_all()` con código 0, 5 pasos OK y 0 avisos (el contenedor no emite el de `fs`); el payload del motor idéntico al de `<H0>` salvo el bloque `alertas` (`verificar_slep.R`), con sus nueve columnas previas idénticas y las tres nuevas con 3, 5 y 3 alertas por prioridad y 2, 4 y 1 avances (`verificar_alertas.R`), la vista idéntica (`verificar_tray.R`) y el conjunto D-C1 sin cambio; y las cinco pruebas del arnés en verde (fuente: la simulación en el contenedor). Que la estación dé lo mismo es hipótesis: se mide en T1 y T2.
- Después de `run_all()`, `git status` de `docs/` trae solo ` M docs/index.html`, y `docs/trayectorias.html` no cambia (fuente: el clon). Por eso el commit de T2 lleva solo `docs/index.html`.
- La sesión redactora revisó la pestaña en el motor regenerado con Chrome sin interfaz (SLEP Costa Central en «Todos», «Básica» y «Media»; una comuna, una región, otro SLEP y dos establecimientos; la descarga CSV; las otras dos vistas con el selector corto), sin errores de consola, y el titular aprobó ese motor (fuente: la sesión redactora; el titular, «excelente propuesta. apruebo»). La capa de orientación de D36-15 se agregó después y se revisó del mismo modo (narrativa en «Todos» y «Media», panel y enlace al establecimiento, sin errores de consola). Claude Code no tiene navegador: la forma se resguarda por los md5 de §3 y 🔒8.
- El año del sistema de la estación es 2026 (hipótesis, se mide en H5 con `date +%Y`).

## 2. Decisiones y trazabilidad

| Id | Decisión | Quién y cuándo | Dónde entra |
|---|---|---|---|
| D36-12 alertas | Mejorar la sección de alertas para que responda las preguntas esenciales de un director ejecutivo o de un encargado de mejora, con la línea editorial común de los productos SIMCE hermanos | titular, sesión 36 («quiero que mejoremos la seccion de alertas»; «buena propuesta, apruebo recomendacion») | meta (§0); parche de §7 |
| D36-13 diseño | La pestaña usa la identidad gráfica del motor; se llama «Avances y alertas»; avances primero en tarjetas y tabla; tres avances; prioridades crítica, alta y seguimiento; Vista, Territorio y Nivel en una franja, con «Todos \| Básica \| Media»; columnas numéricas y prioridad centradas, comuna y encabezados en una línea, Establecimiento más ancho; textos con concordancia de número | titular, sesión 36, sobre el lienzo de diseño y el motor regenerado («el resto aprobado. avanza»; «excelente propuesta. apruebo») | parche de §7 (`33_app.jsx`, template, `10_alertas.R`); decisión nueva, puntos 1 a 3, 5 y 7 |
| D36-14 invariante | Acotar el invariante «Básica y media nunca se mezclan»: «Todos» junta los niveles solo en conteos de establecimientos, nunca en distribuciones, porcentajes ni matrícula, y su total en Insuficiente va siempre con su desglose por nivel, «porque siempre presentaremos los datos indicando el desempeño y el nivel» | titular, sesión 36, 2026-12-17 | decisión nueva, punto 4; `README.md`; notas del motor |
| D36-15 orientación | Capa de orientación de uso, sin cambiar criterios ni cifras: frase de apoyo; sin categoría como grupo visible; cautela de cohortes en el cambio; cautela bajo los avances; panel «Cómo usar esta lista» (cuatro pasos del Modelo de uso de datos de la Agencia, 2021, PME y cautelas de lectura); el nombre abre la vista del establecimiento. La referencia nacional y el componente del índice quedan fuera | titular, sesión 36, 2026-12-18 (sugerencia de `slep_idps` revisada contra `slep_formacion_datos_educativos`: «lo demás excelente, apruebo tus recomendaciones») | parche de §7 (`33_app.jsx` y template); decisión nueva, punto 6 |
| D36-6 R 4.5.2 | Se acepta R 4.5.2, el único R instalado en la estación, con su biblioteca global; las cifras las resguarda el 🔒1 | titular, sesión 36 | §0.1 punto 1; H2 de FASE 0 (`r_version: ~^4\.5`) |
| ⚠️ Cifras 2016-2019 y nombres canónicos sin cambio | Ninguna cifra publicada cambia | traspaso v35 §12 | 🔒1 (payload idéntico fuera del bloque `alertas`; columnas previas de `alertas` idénticas) y 🔒7 |
| ⚠️ Segunda señal | Alturas 7, 13, 19 y 25 px y paleta intactas | traspaso v35 §12 | 🔒2 |
| ⚠️ Vista de trayectorias | Diseño aprobado: un cambio de forma necesita visto bueno | traspaso v35 §12 | 🔒1 (vista idéntica) y 🔒8 (`35_trayectorias_template.html` sin cambio) |
| Pipeline a cargo de Claude Code | Solo el titular corre los pipelines, salvo Claude Code dentro de un encargo aprobado | traspaso v35 §12 | autorización 5 (§0.3) |
| Sin push | El encargo no publica: el titular publica después de la evaluación | titular, sesión 36 | prohibición de `git push` (§0.3); §10 y §11 |
| Commits sin atribución | Ningún commit lleva atribución a la herramienta | traspaso v35 §12; SETTINGS §1.2.6 | §0.1 punto 9; 🔒3 |
| Comandos en PowerShell | Los comandos para el titular van en PowerShell | traspaso v35 §12 | §10 (reporte) |

**Decisiones del redactor (reversibles).**

1. Los avances y la prioridad se calculan en `10_utils/10_alertas.R` y viajan en el bloque `alertas`; el motor solo los muestra. Alternativa descartada: calcularlos en la app, que duplicaría reglas fuera de su fuente única.
2. La subida de un avance va en una columna nueva (`subida`) y no en `peldanos`, para que las nueve columnas previas del bloque `alertas` queden idénticas y 🔒1 pueda exigirlo. Alternativa descartada: reusar `peldanos`, que cambiaría filas publicadas sin alerta.
3. En T1, la prueba ampliada se mide solo por su línea de reglas (`reglas23.sh`), porque su transporte necesita el motor regenerado; la prueba completa corre en T2 y en FASE R. Alternativa descartada: regenerar el motor en T1, que mezclaría código y producto en un commit.
4. El caso plantado de `verificar_alertas.R` lo arma `plantar_alertas.R` desde el motor de `<H0>` (una cifra de `seg` cambiada y columnas nuevas inconsistentes), porque el payload comprimido no se puede plantar con `sed`. Alternativa descartada: calibrar contra el motor de `053656f`, que no tiene bloque `alertas`.
5. Las sondas del payload, el arnés y la secuencia de `20261217_etiquetas_categoria` se reusan sin cambios (los mismos md5 de §7, salvo `arbol.sh`, `alcance.sh`, `anclas.sh`, `parse.sh`, `pipeline.sh` y `50_0_alcance.txt`, que llevan la ruta del expediente, las rutas de este encargo o la línea de avances del paso 33; `verificar_alertas.R`, `alertasv.sh`, `plantar_alertas.R`, `plantar.sh`, `reglas23.sh` y `calib23.sh` son nuevas, `e23.patch` reemplaza al parche de aquel encargo y `calib22.sh` no se usa). Alternativa descartada: sondas nuevas, sin la calibración que ya tienen en la estación.

## 3. Anclas (md5 y blobs)

En `<H0>` (fuente: `git show 0a8525b:<ruta> | md5sum` en el clon, igual al de la estación para los archivos que la sesión redactora leyó por el puente; se miden en H4 con `anclas.sh`, en este orden). Un md5 distinto aplica la condición 4 de §0.2. La columna «después (T1)» es el md5 que deja el parche (fuente: `git apply` del parche de §7 sobre el clon y `anclas.sh`, sesión redactora).

| Archivo | md5 en `<H0>` | md5 después (T1) |
|---|---|---|
| `10_utils/10_alertas.R` | `129dd058465723035704e50daa3827d2` | `74efbd49e6f4de41db2de78bb197db72` |
| `30_procesamiento/33_generar_html.R` | `c48d396360d5cd4410382affe72df5d3` | `64e9e7af98bfbbe4d49ca76c1f9b0c91` |
| `30_procesamiento/33_app.jsx` | `2098b2d0edf57dd9e173284d68a77d66` | `93a8ac36901f31cf6362928d48c062a0` |
| `30_procesamiento/33_motor_template.html` | `e3e9d8ef984b205703510cf8284f28f1` | `fc00daee2e3be6a8ef7d0dbf6d7b1055` |
| `tests/test_alertas.R` | `a7bb21bdb88994b93c0988a8c4b8e882` | `3073e4545370753f81ab009d801b1135` |
| `README.md` | `e0c8959547bca7921bfa7ea1ebe19b84` | `095602dd95989142b62e0363591e98bd` |
| `50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md` | `ausente` | `6d5e4f88eef9e9a9994244dac61dcf21` |
| `20_insumos/cdb_2026.xlsx` | `9adf40d54b5a3766d26927a6652e084e` | sin cambio |
| `20_insumos/cdm_2026.xlsx` | `230254e9183e0a9ceb31deb2f4250b81` | sin cambio |
| `docs/index.html` | `d4e2cae8b95223ccb412685b9a7842bf` | sin cambio (lo reescribe T2) |
| `docs/trayectorias.html` | `ea9f514aaf1e4cdf0f4fee7241ecc4c4` | sin cambio |

Después de T2, el md5 de `docs/index.html` cambia; lo que se verifica es su payload (🔒1).

Blobs de los archivos del kit, iguales a los que midió `20261217_etiquetas_categoria` en esta estación (fuente: su log, FASE 0 H3, del 2026-12-17; se miden en H3):

| Ruta en el kit | Blob |
|---|---|
| `encargos_autonomos/medir.R` | `59c159066a5089c8710d45c25c9e32cc61829b46` |
| `encargos_autonomos/sonda_entorno.R` | `076855cea5d65a8dab3434c60018ac0ed9d79654` |
| `encargos_autonomos/98_indexar_encargos.R` | `dc4ac165c37b72e80615df1b5916c15cb096a398` |
| `plantillas/10_locale.R` | `fef0ed3ca3006d3a46386e68a053693e5743d20e` |

## 4. Invariantes 🔒, cada uno con su comando

1. 🔒 **Lo publicado solo cambia en lo previsto.** Hasta T1, `<MEDIR>` con `--esperado=''` y `--comando='git diff --no-renames --name-only <hash_inicial> HEAD -- docs'` → vacío. Desde T2, cuatro mediciones, contra lo publicado en `<H0>`. **Motor:** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/slep.sh <TMP> docs/index.html <TMP>/ref.html'` → `resto distinto: alertas / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0` (fuera del bloque `alertas`, todo idéntico). **Bloque `alertas`:** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/alertasv.sh <TMP> docs/index.html <TMP>/ref.html'` → `filas 73 -> 73 | previas identicas | nuevas prioridad avance subida / prioridad critica 3 alta 5 seguimiento 3 | avance salio_insuficiente 2 ascenso_sostenido 4 alto_sostenido 1 / alerta y avance juntos 0 | prioridad sin alerta 0 | alerta sin prioridad 0` (las nueve columnas previas idénticas; las tres nuevas con los conteos de Costa Central 2026). **Vista:** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/trayv.sh <TMP> docs/trayectorias.html <TMP>/tray_ref.html'` → `resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266`. **Conjunto (D-C1):** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/conjunto.sh <TMP>'` → `sleps_2027 9 | md5 af0f5c2f0c6c7f2f3552cdde8e851c97`. Calibraciones (T2 paso 2, antes del pipeline, todas; FASE R paso 6, las que nombra): `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/ref.html` → `resto identico / sleps 45 -> 45 | nuevos 0 (traspaso ) | previas identicas | rbd nuevos 0 | agregadas 0 de slep nuevo 0 / territorial previas identicas | agregadas 0 de slep nuevo 0 / sin_vigente previas identicas | agregadas 0 de slep nuevo 0`; `bash <TMP>/slep.sh <TMP> <TMP>/viejo.html <TMP>/ref.html` → `resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 45 -> 36 | nuevos 0 (traspaso ) | previas distintas | rbd nuevos 0 | agregadas 2337 de slep nuevo 0 / territorial previas distintas | agregadas 0 de slep nuevo 0 / sin_vigente previas distintas | agregadas 0 de slep nuevo 0`; `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/viejo.html` → `resto distinto: meta regiones comunas establecimientos rbd alertas / sleps 36 -> 45 | nuevos 9 (traspaso 2027) | previas distintas | rbd nuevos 720 | agregadas 3057 de slep nuevo 720 / territorial previas identicas | agregadas 260 de slep nuevo 252 / sin_vigente previas identicas | agregadas 67 de slep nuevo 65`; `bash <TMP>/alertasv.sh <TMP> <TMP>/ref.html <TMP>/ref.html` → `filas 73 -> 73 | previas identicas | nuevas ninguna / prioridad critica 0 alta 0 seguimiento 0 | avance salio_insuficiente 0 ascenso_sostenido 0 alto_sostenido 0 / alerta y avance juntos 0 | prioridad sin alerta 0 | alerta sin prioridad 11`; y, sobre la copia plantada del motor de `<H0>` que escribe `plantar.sh` (T2 paso 2), `bash <TMP>/alertasv.sh <TMP> <TMP>/al_plantado.html <TMP>/ref.html` → `filas 73 -> 73 | previas distintas | nuevas avance prioridad / prioridad critica 0 alta 0 seguimiento 1 | avance salio_insuficiente 11 ascenso_sostenido 0 alto_sostenido 0 / alerta y avance juntos 11 | prioridad sin alerta 1 | alerta sin prioridad 11` (una cifra de `seg` cambiada dispara `previas distintas`; un avance en cada fila con alerta, una prioridad en una fila sin alerta y las alertas sin prioridad disparan sus tres conteos; en la referencia contra sí misma, `alerta sin prioridad 11` es esperable: el motor de `<H0>` no tiene la columna `prioridad`); `bash <TMP>/trayv.sh <TMP> <TMP>/tray_ref.html <TMP>/tray_ref.html` → `resto identico / sleps 45 -> 45 | previas identicas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266`; y, sobre una copia de la vista de `<H0>` con una cifra de un SLEP y el primer año cambiados (T2 paso 2), `bash <TMP>/trayv.sh <TMP> <TMP>/tray_plantado.html <TMP>/tray_ref.html` → `resto distinto: anios / sleps 45 -> 45 | previas distintas | nuevos 0 (traspaso ) / referente n 936 934 942 940 246 258 266 -> 936 934 942 940 246 258 266` (fuente de todas: el clon, con las referencias de `<H0>` y de `053656f`). `conjunto.sh` no tiene caso plantado propio en este encargo: lo calibró `20261216_slep_dc1_cartera` y aquí es regresión.
2. 🔒 **Segunda señal y paleta intactas.** `<MEDIR>` con `--comando='bash <TMP>/senal.sh'` → `senal 6`. Calibración (FASE 0 paso 11): `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`.
3. 🔒 **Sin atribución a la herramienta.** `<MEDIR>` con `--comando='bash <TMP>/atrib.sh 0a8525b HEAD'` → `atribucion 0`. Calibración (FASE 0 paso 11): `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`.
4. 🔒 **Privacidad de lo que entra.** Antes de cada commit (§6.2: `docs(encargo)`, T1, T2 y los `fix(auditoria)`), `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0`. Calibración: `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`. En FASE R, con el staging vacío, 🔒4 se reporta con las mediciones hechas antes de cada commit (sus líneas del log), sin volver a correr `staged.sh`.
5. 🔒 **Nada fuera del alcance.** `<MEDIR>` con `--comando='bash <TMP>/alcance.sh <hash_inicial> HEAD <A>/50_0_alcance.txt'` → `fuera 0`. Calibración (FASE 0 paso 11): `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 17` (fuente: el clon; esas 22 rutas son del encargo `20261210_categoria_2026_costa_central`, y 5 están en el ALCANCE de este encargo).
6. 🔒 **Datos versionados intactos.** `<MEDIR>` con `--esperado=''` y `--comando='git diff --no-renames --name-status <hash_inicial> HEAD -- 20_insumos 40_salidas'` → vacío. Calibración (FASE 0 paso 11): el mismo comando entre `ce65caa` y `c5a1b16` → `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx` (fuente: el clon).
7. 🔒 **Cifras y pruebas.** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pruebas.sh <TMP>'`, `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/alertas.sh <TMP>'`, `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/cobertura.sh <TMP>'`, `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/tray.sh <TMP>'` y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pruebas22.sh <TMP>'` → los cinco esperados de PRUEBAS (§0.1 punto 6), cada uno en su tanda (fuente: el clon, después del pipeline con el parche). Calibración de la prueba ampliada (T1 paso 5): `bash <TMP>/calib23.sh <TMP> <hash_inicial>` → `sustituciones 1 / alertas_vieja_rc 1 / Regla: caso [cinco Insuficiente], campo avance: esperado NA, obtenido NULL.` (con las reglas de `<H0>`, la prueba falla en el primer caso, porque esas reglas no devuelven `avance`; fuente: el clon). Calibración de la prueba de trayectorias (T2 paso 2, antes del pipeline, con los intermedios de `<H0>`): `bash <TMP>/tray.sh <TMP>` → `tray_rc 0 / === TRAYECTORIAS OK: 45 SLEP, 317 filas, referente 7 filas, enlaces 2 ===` (fuente: el log de `20261217_etiquetas_categoria`, T2 paso 2, en esta estación). Las otras pruebas del arnés no tienen caso plantado propio en este encargo: las calibraron sus encargos de origen, y aquí son regresión.
8. 🔒 **Interfaz: solo el cambio aprobado.** `<MEDIR>` con `--comando='md5sum 30_procesamiento/35_trayectorias_template.html 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html | cut -c1-32'` → hasta antes de T1 (FASE 0), `14ea157628cbfbef15fa776a03338602 / 2098b2d0edf57dd9e173284d68a77d66 / e3e9d8ef984b205703510cf8284f28f1`; desde T1, `14ea157628cbfbef15fa776a03338602 / 93a8ac36901f31cf6362928d48c062a0 / fc00daee2e3be6a8ef7d0dbf6d7b1055` (la vista de trayectorias sin cambio; la app y el template, los del parche que el titular aprobó; fuente: el clon). Calibración (FASE 0 paso 11): `md5sum <TMP>/senal_plantado.jsx | cut -c1-32` → `2fc42e62b0f11644e2c1f6f0dc57f578`, distinto del de `33_app.jsx` (fuente: el log de `20261217_etiquetas_categoria`, H6, sobre el mismo `33_app.jsx` de `<H0>`).

Un 🔒 que no se pudo medir va en el punto 4 de `## Cierre` como `FALLA (no medido: <causa>)`, nunca como PASA.

## 5. Grafo de tareas y alcance

- **Grafo:** T1 (avances, prioridades, pestaña, prueba ampliada, README y decisión); T2 (regeneración, verificación y commit del motor) requiere T1. FASE R y FASE L quedan fuera del grafo y corren siempre. Una tarea cuya dependencia no quedó completada, o quedó congelada, queda **no ejecutada (depende de Tn)**; la rama de paquetes de §0.2 condición 6 deja a T2 **no ejecutada (rama de paquetes)**.
- **T1, FASE 1.** ALCANCE: `10_utils/10_alertas.R`, `30_procesamiento/33_generar_html.R`, `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html`, `tests/test_alertas.R`, `README.md` y `50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md` (nuevo). Subagentes: 0.
- **T2, FASE 2.** ALCANCE: `docs/index.html` (lo reescribe el pipeline) y `docs/trayectorias.html`, que el pipeline reescribe con los mismos bytes (entra al commit solo por la rama de T2 paso 6); lo que el pipeline y las pruebas escriben en `40_salidas/` y `tests/reportes/` está ignorado y no se commitea. Subagentes: 0.
- **FASE L** agrega `50_documentacion/encargos/50_indice_encargos.md` (lo crea o reescribe el indexador).

La unión de los ALCANCE, más el índice, es `<A>/50_0_alcance.txt` (§7), que usa 🔒5.

---

## 6. Formas comunes

### 6.1 Pre-registro

Desde FASE 0 paso 4, toda medición con valor esperado va por `<MEDIR>`, un `<MEDIR>` por tanda. Cada `esperado:` se copia de la sección del encargo que lo fija o se calcula con un comando, nunca de memoria. Un esperado que contiene un tabulador (las salidas de `--name-status` y `rev-list --left-right --count`) se pasa a `medir.R` con comillas ANSI-C de bash, convirtiendo cada tabulador del encargo en `\t`: por ejemplo, el esperado `0<TAB>0` de FASE 0 paso 6 se escribe `--esperado=$'0\t0'`. En este encargo el tabulador aparece como un tabulador real dentro de los acentos graves; un esperado con varias líneas se escribe con sus líneas unidas por ` / `, que es como `medir.R` escribe el `obtenido:`. Las mediciones sin pre-registro (FASE 0 pasos 1 a 3, FASE L paso 7; la primera medición de H3 lleva pre-registro a mano, §0.4) y los valores que solo se registran (`encargo_md5`, `hash_inicial`, `hash_final`, los hashes de T1 y T2, las horas de cada fase) van en líneas `dato:`. Cada sección `### FASE N` abre con `dato: inicio <salida de bash -c 'date -Iseconds'>` y cierra con `dato: fin <ídem>`, medida aparte.

### 6.2 Forma de todo commit

Un solo `git add --` con las rutas explícitas de la tarea, nunca carpetas; luego `<MEDIR>` con `--comando='git diff --cached --name-status --no-renames'` y el esperado de la tarea; luego `<MEDIR>` con `--comando='bash <TMP>/staged.sh'` → `rut 0 atribucion 0` (🔒4); en T1, además, la lectura de nombres de personas de POLITICA §3 B-P sobre lo que pasa a versionarse: el ejecutor lee `git diff --cached --no-renames -U0 -- <ruta>`, una llamada por cada una de las siete rutas de T1 (la mayor, `33_motor_template.html`, unos 45 KB; en total unos 100 KB, medido en el clon), y declara en un `dato:` «sin nombres de personas» o, si los hay, solo `ruta:línea` de cada uno (nunca el nombre), y la tarea se congela (la sesión redactora no encontró ninguno: el código no trae nombres de establecimientos ni de personas; los nombres que muestra la pestaña vienen del payload, no del código). En T2 la lectura no aplica: `docs/` es un HTML generado cuyo contenido cubre 🔒1, y se declara en un `dato:`. Luego la edición del log con `comando:` y `esperado:` (§0.4), y por último, en otra tanda, `git commit -m "<mensaje>" -- <las rutas del git add>` (sin `-a`; con las rutas, nada más que la tarea entra al commit). Nunca `git add -A`, `git add .` ni `git add -f`. Mensajes, sin atribución:

- FASE 0: `docs(encargo): avances y alertas en el motor (sesion 36)`.
- T1: `feat(alertas): avances, prioridades y opcion todos en avances y alertas`.
- T2: `deploy(motor): regenera el motor con la pestana avances y alertas` (la forma del historial para publicar el motor).
- FASE R: `fix(auditoria): R-NN <hallazgo>`.
- FASE L: `docs(log): avances y alertas en el motor (sesion 36)` (sin `<MEDIR>`, FASE L paso 8).

### 6.3 Cierre de fase (cinco pasos fijos, en este orden)

1. **Verificación observable** de la tarea con `esperado:` y `obtenido:`.
2. **Regresión:** T1, `parse.sh`, `aviso.sh`, `reglas23.sh`, `calib23.sh` y `pruebas22.sh`, que son las mediciones de T1 pasos 4 y 5 (no se repiten); T2, 🔒7 (§4), que son las de T2 paso 5. Los 🔒 del paso 4 de este cierre son los que cada tarea nombra en su último paso, medidos una sola vez.
3. **Chequeo de alcance**, antes de los `git add` de la tarea: `<MEDIR>` con `--comando='bash <TMP>/arbol.sh | head -1'` → en T1 `arbol 7` y en T2 `arbol 1`, o `arbol 2` con la rama de T2 paso 6 (fuente: `git status` en el clon con la secuencia de este encargo; la lista completa de `bash <TMP>/arbol.sh` va como `dato:` y debe ser exactamente lo que la tarea toca, contado como `git status --porcelain --no-renames` lo imprime: un archivo nuevo como `??`); y `<MEDIR>` con `--comando='md5sum <EXP>/50_encargo.md'` → la forma exacta que imprimió FASE 0 paso 6.
4. **Commit** con la forma de §6.2; después del commit, 🔒2, 🔒3, 🔒5, 🔒6, 🔒8 y `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`; 🔒1 con su forma de la tarea.
5. **Sección del log** cerrada con los rótulos de §9.3 y `dato: fin`.

---

## 7. Piezas incrustadas (FASE 0 paso 5 las extrae)

Cada pieza va entre una línea `<!-- pieza:<nombre> -->` y una línea `<!-- fin:<nombre> -->`, dentro de una cerca de cinco acentos graves que el extractor quita. Se usan sin editarlas (razón: lo auditado es lo de este encargo, y una pieza extraída sale con fin de línea LF; excepción: ninguna). md5 de cada pieza extraída (fuente: `md5sum` sobre la extracción de esta versión del encargo con `extraer.sh`, en el contenedor de la sesión redactora):

| Pieza | Destino | md5 |
|---|---|---|
| `extraer.sh` | `<TMP>/extraer.sh` | `80ce4a2231080fd94e2535622c1ed727` |
| `arbol.sh` | `<TMP>/arbol.sh` | `7f924d6516aaae454a552e7478e2ac53` |
| `atrib.sh` | `<TMP>/atrib.sh` | `b95575ba1b06327f9384b9ef02907061` |
| `staged.sh` | `<TMP>/staged.sh` | `bc26e5d8fb908f66b551aca95745fb33` |
| `alcance.sh` | `<TMP>/alcance.sh` | `7f0d2c57725b0c673ec7e33fc0e9125b` |
| `privacidad.sh` | `<TMP>/privacidad.sh` | `c1c8e69a4fa624a3cde7c322ab683758` |
| `anclas.sh` | `<TMP>/anclas.sh` | `9f1f85e2b4eb8e8bc8923c6c573d2bd1` |
| `senal.sh` | `<TMP>/senal.sh` | `7dbb5e7600044b6748a4225db9d2fcf2` |
| `entorno.sh` | `<TMP>/entorno.sh` | `3ac884e5ff2b5311b96d9de65317402c` |
| `esfuerzo.sh` | `<TMP>/esfuerzo.sh` | `c504a4b4342626150619a0f0f51272f5` |
| `parse.sh` | `<TMP>/parse.sh` | `9304a52f9f2ba47c3673fa7babed05af` |
| `pipeline.sh` | `<TMP>/pipeline.sh` | `38976b2d9473da491f0cc4b8ea9f344f` |
| `pruebas.sh` | `<TMP>/pruebas.sh` | `c6bf466186c6081813c9f2585b047eb5` |
| `alertas.sh` | `<TMP>/alertas.sh` | `af03d3b348a593fbcc0716b7c5085b60` |
| `cobertura.sh` | `<TMP>/cobertura.sh` | `266a414c61e3c8fe879b6831dbd867b9` |
| `tray.sh` | `<TMP>/tray.sh` | `93aeee11795485fad54df52ea482a49a` |
| `slep.sh` | `<TMP>/slep.sh` | `3cde732a82599c96ecdfda56afa4e0e1` |
| `verificar_slep.R` | `<TMP>/verificar_slep.R` | `a4fa558f5eec2853b568d4f6843aa319` |
| `trayv.sh` | `<TMP>/trayv.sh` | `06ff619cb72a61af4b605d48fb471218` |
| `verificar_tray.R` | `<TMP>/verificar_tray.R` | `187c90c6103f47029f73f4aefe7d7698` |
| `alertasv.sh` | `<TMP>/alertasv.sh` | `61d9cfae708eb9fda6d19b051b725bee` |
| `verificar_alertas.R` | `<TMP>/verificar_alertas.R` | `f39cc23496f9a83c7d99542d305d0ef6` |
| `plantar.sh` | `<TMP>/plantar.sh` | `c5e3f736a3f3a6ba6701a26475f1fa81` |
| `plantar_alertas.R` | `<TMP>/plantar_alertas.R` | `282f6242a0bea3c4d2626c0466404c9f` |
| `aviso.sh` | `<TMP>/aviso.sh` | `b53ed1cab4c44b104849eff3bdc3cce5` |
| `conjunto.sh` | `<TMP>/conjunto.sh` | `87a933fda7968295f246efbede2652ea` |
| `pruebas22.sh` | `<TMP>/pruebas22.sh` | `6ac35c21f03be45179aa46d2d7dd0cce` |
| `reglas23.sh` | `<TMP>/reglas23.sh` | `6bc5c43e16d045bff9a794feb4388e4a` |
| `calib23.sh` | `<TMP>/calib23.sh` | `5f8ce698c155b7ba6671013bd33ac05b` |
| `e23.patch` | `<TMP>/e23.patch` | `097121c4d0668044cb12cc6ba6ba5106` |
| `50_0_alcance.txt` | `<A>/50_0_alcance.txt` | `6fbab9093f056ca4e1e01f29def451d9` |
| `50_0_entorno_esperado.txt` | `<A>/50_0_entorno_esperado.txt` | `98feb61a7ff4ac5610aefa6db31549a1` |

`extraer.sh` es la única que no se extrae con `extraer.sh`: FASE 0 paso 5 la extrae con `sed`. **Desviación declarada del protocolo §2.13.5 punto 2:** las sondas van a `<TMP>` y no a `<A>`, porque son medios de un solo uso con su md5 fijado aquí; el encargo versionado las conserva. Las sondas en R abren con la guarda de locale del proyecto (`10_utils/10_locale.R`), y se corren desde la raíz. Los auxiliares escriben en `<TMP>` sus listas intermedias. Los `grep -c` de los auxiliares salen con código `1` sin coincidencias: los `.sh` no usan `set -e` (salvo `extraer.sh`) y terminan con `exit 0`.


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
d="50_documentacion/encargos/202612/20261217_avances_y_alertas"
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
d="50_documentacion/encargos/202612/20261217_avances_y_alertas"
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
for f in 10_utils/10_alertas.R 30_procesamiento/33_generar_html.R 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html \
         tests/test_alertas.R README.md 50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md \
         20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx docs/index.html docs/trayectorias.html; do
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

Regresión de T1 y FASE R: sintaxis de los tres archivos R que modifica T1 y de las sondas `verificar_slep.R`, `verificar_tray.R`, `verificar_alertas.R` y `plantar_alertas.R`.

<!-- pieza:parse.sh -->
`````bash
#!/bin/bash
# Uso: bash parse.sh. Analiza la sintaxis de los archivos R que toca T1 y de las sondas verificar_slep.R, verificar_tray.R,
# verificar_alertas.R y plantar_alertas.R de <TMP>. Las rutas de las sondas van como argumentos (no dentro de -e) para que
# Git Bash las convierta a la forma de Windows.
d="$(dirname "$0")"
Rscript --no-init-file -e "for (f in c('10_utils/10_alertas.R', '30_procesamiento/33_generar_html.R', 'tests/test_alertas.R', commandArgs(TRUE))) invisible(parse(f)); cat('parse_ok\n')" "$d/verificar_slep.R" "$d/verificar_tray.R" "$d/verificar_alertas.R" "$d/plantar_alertas.R" 2>&1 | tr -d '\r'
exit 0
`````
<!-- fin:parse.sh -->

#### `pipeline.sh`

T2 paso 3: `run_all()` con su código, los pasos OK, los avisos (también el de `ANIO_EN_CURSO`, contado por su texto) y las líneas de SLEP, de cobertura parcial, de alertas, de avances y de la vista.

<!-- pieza:pipeline.sh -->
`````bash
#!/bin/bash
# Uso: bash pipeline.sh <tmp>. Corre run_all() (pasos 30 a 33 y 35) desde la raiz con Rscript --no-init-file,
# guarda la salida en <tmp>/run_all.txt e imprime el codigo, los pasos OK, los avisos, las dos lineas de SLEP del
# paso 30, la de cobertura parcial, la de alertas y la de avances del paso 33 y la del paso 35, con los espacios seguidos reducidos a uno.
# Cuenta ademas el aviso de ANIO_EN_CURSO por su texto, que no depende del idioma de R.
t="$1"
Rscript --no-init-file -e "source('00_run_all.R'); run_all()" > "$t/run_all.txt" 2>&1
echo "rc $?"
echo "ok_pasos $(grep -cE '\[run_all\] \[INFO\] Paso 3[0-5] OK' "$t/run_all.txt")"
echo "avisos $(grep -ciE 'warning|advertencia|aviso' "$t/run_all.txt")"
echo "anio_en_curso $(grep -c 'ANIO_EN_CURSO es' "$t/run_all.txt")"
for p in 'SLEPs - ' 'traspaso prospectivo' 'Cobertura parcial: 2026' 'Alertas: ' 'Avances: ' '35_generar_trayectorias.R: OK'; do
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

#### `alertasv.sh`

🔒1: corre `verificar_alertas.R` desde la raíz con los avisos de locale aparte.

<!-- pieza:alertasv.sh -->
`````bash
#!/bin/bash
# Uso: bash alertasv.sh <tmp> <html_nuevo> <html_referencia>. Corre verificar_alertas.R desde la raiz;
# los avisos de la guarda de locale van a <tmp>/alertasv_err.txt.
Rscript --no-init-file "$1/verificar_alertas.R" "$2" "$3" 2> "$1/alertasv_err.txt" | tr -d '\r'
exit 0
`````
<!-- fin:alertasv.sh -->

#### `verificar_alertas.R`

🔒1: compara el bloque `alertas` del motor nuevo con el de referencia: las columnas de la referencia deben seguir idénticas; cuenta las columnas nuevas, las alertas por prioridad, los avances por tipo y las filas inconsistentes (avance con alerta, prioridad sin alerta y alerta sin prioridad, por separado).

<!-- pieza:verificar_alertas.R -->
`````r
source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("verificar_alertas")
# verificar_alertas.R (pieza del encargo 20261217_avances_y_alertas)
# Uso, desde la raiz del repositorio:
#   Rscript --no-init-file verificar_alertas.R <html_nuevo> <html_referencia>
# Extrae el bloque alertas del JSON embebido de los dos motores y comprueba que
# las columnas de la referencia siguen identicas en el nuevo; cuenta las
# columnas que agrega el nuevo y sus valores.
# Imprime tres lineas:
#   filas <n_ref> -> <n_nuevo> | previas <identicas|distintas> | nuevas <columnas>
#   prioridad critica <a> alta <b> seguimiento <c> | avance salio_insuficiente <d> ascenso_sostenido <e> alto_sostenido <f>
#   alerta y avance juntos <g> | prioridad sin alerta <h> | alerta sin prioridad <i>
a <- commandArgs(TRUE)
stopifnot(length(a) == 2)
leer <- function(ruta) {
  h <- readLines(ruta, warn = FALSE, encoding = "UTF-8")
  l <- grep('Uint8Array.from(atob("', h, fixed = TRUE, value = TRUE)
  stopifnot(length(l) == 1)
  b64 <- sub('.*atob\\("([^"]*)"\\).*', "\\1", l)
  js <- rawToChar(memDecompress(jsonlite::base64_dec(b64), type = "gzip"))
  Encoding(js) <- "UTF-8"
  jsonlite::fromJSON(js, simplifyVector = TRUE)$alertas
}
n <- leer(a[1])
r <- leer(a[2])
viejas <- setdiff(names(r), "rows")
nuevas <- setdiff(names(n), names(r))
iguales <- identical(n$rows, r$rows) &&
  all(vapply(viejas, function(k) identical(n[[k]], r[[k]]), logical(1)))
cat("filas ", r$rows, " -> ", n$rows, " | previas ", if (iguales) "identicas" else "distintas",
    " | nuevas ", if (length(nuevas) == 0) "ninguna" else paste(nuevas, collapse = " "), "\n", sep = "")
cuenta <- function(x, v) sum(!is.na(x) & x == v)
cat("prioridad critica ", cuenta(n$prioridad, "critica"), " alta ", cuenta(n$prioridad, "alta"),
    " seguimiento ", cuenta(n$prioridad, "seguimiento"),
    " | avance salio_insuficiente ", cuenta(n$avance, "salio_insuficiente"),
    " ascenso_sostenido ", cuenta(n$avance, "ascenso_sostenido"),
    " alto_sostenido ", cuenta(n$avance, "alto_sostenido"), "\n", sep = "")
nf <- length(n$alerta)
col <- function(k) if (is.null(n[[k]])) rep(NA, nf) else n[[k]]
cat("alerta y avance juntos ", sum(!is.na(col("alerta")) & !is.na(col("avance"))),
    " | prioridad sin alerta ", sum(is.na(col("alerta")) & !is.na(col("prioridad"))),
    " | alerta sin prioridad ", sum(!is.na(col("alerta")) & is.na(col("prioridad"))), "\n", sep = "")
`````
<!-- fin:verificar_alertas.R -->

#### `plantar.sh`

Calibración de 🔒1 (T2 paso 2): corre `plantar_alertas.R` desde la raíz con los avisos de locale aparte.

<!-- pieza:plantar.sh -->
`````bash
#!/bin/bash
# Uso: bash plantar.sh <tmp> <html_entrada> <html_salida>. Corre plantar_alertas.R desde la raiz;
# los avisos de la guarda de locale van a <tmp>/plantar_err.txt.
Rscript --no-init-file "$1/plantar_alertas.R" "$2" "$3" 2> "$1/plantar_err.txt" | tr -d '\r'
exit 0
`````
<!-- fin:plantar.sh -->

#### `plantar_alertas.R`

Calibración de 🔒1: escribe en `<TMP>` una copia del motor de `<H0>` con el bloque `alertas` alterado (una cifra de `seg` cambiada, un avance en cada fila con alerta, la prioridad vacía en las filas con alerta y una prioridad en la primera fila sin alerta), para que `verificar_alertas.R` dispare.

<!-- pieza:plantar_alertas.R -->
`````r
source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("plantar_alertas")
# plantar_alertas.R (pieza del encargo 20261217_avances_y_alertas)
# Uso, desde la raiz del repositorio:
#   Rscript --no-init-file plantar_alertas.R <html_entrada> <html_salida>
# Copia un motor con su bloque alertas alterado, para calibrar verificar_alertas.R:
# suma 1 a la primera cifra de seg, agrega avance = "salio_insuficiente" en las
# filas con alerta, y prioridad vacia en todas salvo la primera fila sin alerta,
# que recibe "seguimiento". No toca el repositorio.
a <- commandArgs(TRUE)
stopifnot(length(a) == 2)
h <- readLines(a[1], warn = FALSE, encoding = "UTF-8")
i <- grep('Uint8Array.from(atob("', h, fixed = TRUE)
stopifnot(length(i) == 1)
b64 <- sub('.*atob\\("([^"]*)"\\).*', "\\1", h[i])
js <- rawToChar(memDecompress(jsonlite::base64_dec(b64), type = "gzip"))
Encoding(js) <- "UTF-8"
x <- jsonlite::fromJSON(js, simplifyVector = FALSE)
al <- x$alertas
al$seg[[1]] <- al$seg[[1]] + 1L
al$avance <- lapply(al$alerta, function(v) if (is.null(v)) NULL else "salio_insuficiente")
al$prioridad <- lapply(al$alerta, function(v) NULL)
sin_alerta <- which(vapply(al$alerta, is.null, logical(1)))
al$prioridad[[sin_alerta[1]]] <- "seguimiento"
x$alertas <- al
nuevo <- jsonlite::toJSON(x, auto_unbox = TRUE, null = "null", na = "null", digits = NA)
b64n <- gsub("\n", "", jsonlite::base64_enc(memCompress(charToRaw(enc2utf8(as.character(nuevo))), type = "gzip")), fixed = TRUE)
h[i] <- sub(b64, b64n, h[i], fixed = TRUE)
writeLines(h, a[2], useBytes = TRUE)
cat("plantado\n")
`````
<!-- fin:plantar_alertas.R -->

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

🔒7 y T1 paso 5: corre las dos pruebas de `20261217_etiquetas_categoria`, `tests/test_categoria.R` y `tests/test_auditoria_f3.R`, y resume su salida.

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

#### `reglas23.sh`

T1 paso 5: corre la prueba de alertas ampliada e imprime su línea de reglas (antes de regenerar el motor, el transporte falla y no se mira).

<!-- pieza:reglas23.sh -->
`````bash
#!/bin/bash
# Uso: bash reglas23.sh <tmp>. Corre tests/test_alertas.R desde la raiz e imprime su linea de reglas ("OK: <n> casos de reglas
# y <m> de prioridad."). Antes de regenerar el motor, el transporte falla (el publicado no trae las columnas nuevas): solo cuenta la linea de reglas.
t="$1"
Rscript --no-init-file tests/test_alertas.R > "$t/reglas23.txt" 2>&1
echo "reglas $(grep -m1 -oE 'OK: [0-9]+ casos de reglas y [0-9]+ de prioridad\.' "$t/reglas23.txt")"
exit 0
`````
<!-- fin:reglas23.sh -->

#### `calib23.sh`

T1 paso 5 y FASE R paso 6: corre la prueba de alertas ampliada contra las reglas de `<hash_inicial>` (las de `<H0>`), cargadas por argumento en una copia de la prueba: debe fallar.

<!-- pieza:calib23.sh -->
`````bash
#!/bin/bash
# Uso: bash calib23.sh <tmp> <hash>. Corre la prueba de alertas nueva contra las reglas de <hash> (10_utils/10_alertas.R):
# debe fallar. Escribe en <tmp> las reglas de <hash> y una copia de la prueba que las carga; no toca el arbol.
t="$1"; h="$2"
git show "$h:10_utils/10_alertas.R" > "$t/al_vieja.R"
sed 's|source(here::here("10_utils", "10_alertas.R"), local = TRUE)|source(commandArgs(TRUE)[1], local = TRUE)|' tests/test_alertas.R > "$t/test_al_vieja.R"
echo "sustituciones $(grep -c 'source(commandArgs(TRUE)\[1\], local = TRUE)' "$t/test_al_vieja.R")"
Rscript --no-init-file "$t/test_al_vieja.R" "$t/al_vieja.R" > "$t/c23.txt" 2>&1
echo "alertas_vieja_rc $?"
grep -m1 -E 'Regla: |Prioridad: |Transporte: ' "$t/c23.txt" | tr -d '\r' | sed -E 's/^ *//'
exit 0
`````
<!-- fin:calib23.sh -->

#### `e23.patch`

T1: `10_utils/10_alertas.R` (avances y prioridad), el paso 33 (tres columnas nuevas del bloque `alertas`, sus controles y la línea de avances), `33_app.jsx` y su transpilado en `33_motor_template.html` (pestaña «Avances y alertas», selector de nivel corto y notas metodológicas), la prueba de alertas ampliada, el `README.md` y la decisión del 2026-12-17. Las dos rayas largas que agrega son el marcador de dato ausente del motor (el mismo que devuelven `fmtInt` y `fmtPct1`), no prosa.

<!-- pieza:e23.patch -->
`````diff
diff --git a/10_utils/10_alertas.R b/10_utils/10_alertas.R
index 3753d05..d38bb30 100644
--- a/10_utils/10_alertas.R
+++ b/10_utils/10_alertas.R
@@ -9,6 +9,7 @@
 # Insumos : un data frame con rbd, nivel, anio, categoria (categoria_rbd) y,
 #           para alertas_de_cortes(), el catalogo de SLEP x RBD (sleps_chile).
 # Salidas : ninguna en disco; devuelve un data frame por rbd x nivel.
+# Pestana "Avances y alertas" desde la sesion 36 (avances y prioridad).
 #
 # Reglas (decisiones del titular, sesion 34):
 #   - La serie de un establecimiento es la de sus anios evaluables hasta el
@@ -34,6 +35,21 @@
 #       sin_categoria       s/i en el corte tras 2 o mas Insuficiente seguidas
 #       descenso_sostenido  categoria distinta de Insuficiente en el corte,
 #                           con dos bajas seguidas o una de dos peldanos
+#   - Prioridad de la alerta (decision del titular, sesion 36):
+#       critica      seguidas o sin_categoria con 4 o mas seguidas
+#       alta         seguidas o sin_categoria con 2 o 3 seguidas, y recaida
+#       seguimiento  primer_descenso y descenso_sostenido
+#   - Un avance por establecimiento y nivel, solo sin alerta, excluyentes y en
+#     este orden (decision del titular, sesion 36):
+#       salio_insuficiente  Insuficiente en la evaluacion anterior y una
+#                           categoria superior en el corte
+#       ascenso_sostenido   dos subidas seguidas, o una de dos peldanos,
+#                           hasta el corte
+#       alto_sostenido      Alto en el corte y en la evaluacion anterior
+#     Como en el descenso, la evaluacion anterior es la ultima categoria
+#     evaluada antes del corte (las ausencias se saltan). subida es la
+#     subida del corte respecto de esa evaluacion (0 en alto_sostenido; NA sin
+#     avance); peldanos sigue siendo solo de las alertas.
 # =============================================================================
 
 ALERTAS_RANGO <- c("INSUFICIENTE" = 1L, "MEDIO-BAJO" = 2L, "MEDIO" = 3L, "ALTO" = 4L)
@@ -48,7 +64,8 @@ clasificar_serie_alerta <- function(cats) {
   ev <- sum(evaluada)
   tot <- sum(rango == 1L, na.rm = TRUE)
   out <- list(alerta = NA_character_, seg = 0L, tot = as.integer(tot),
-              ev = as.integer(ev), interrupcion = FALSE, peldanos = NA_integer_)
+              ev = as.integer(ev), interrupcion = FALSE, peldanos = NA_integer_,
+              avance = NA_character_, subida = NA_integer_)
 
   # Racha de Insuficiente hacia atras desde la posicion `desde`.
   racha <- function(desde) {
@@ -100,11 +117,35 @@ clasificar_serie_alerta <- function(cats) {
     if (caida >= 2L || dos_seguidas) {
       out$alerta <- "descenso_sostenido"
       out$peldanos <- as.integer(caida)
+      return(out)
+    }
+    # Avances: el corte es una categoria evaluada y no hay alerta.
+    subida <- -caida
+    dos_subidas <- k >= 3L && ev_r[k - 1L] > ev_r[k - 2L] && subida > 0L
+    if (ev_r[k - 1L] == 1L && subida > 0L) {
+      out$avance <- "salio_insuficiente"
+      out$subida <- as.integer(subida)
+    } else if (subida >= 2L || dos_subidas) {
+      out$avance <- "ascenso_sostenido"
+      out$subida <- as.integer(subida)
+    } else if (ev_r[k] == 4L && ev_r[k - 1L] == 4L) {
+      out$avance <- "alto_sostenido"
+      out$subida <- 0L
     }
   }
   out
 }
 
+# Prioridad de una alerta (vectorizada): NA si no hay alerta.
+prioridad_alerta <- function(alerta, seg) {
+  dplyr::case_when(
+    alerta %in% c("seguidas", "sin_categoria") & seg >= 4L ~ "critica",
+    alerta %in% c("seguidas", "sin_categoria", "recaida")  ~ "alta",
+    alerta %in% c("primer_descenso", "descenso_sostenido") ~ "seguimiento",
+    .default = NA_character_
+  )
+}
+
 # Alertas de todos los establecimientos con fila en el anio de corte.
 # df_rbd: rbd, nivel, anio, categoria. anios_nivel: lista con los anios
 # evaluables por nivel (sin el corte). rbds: si no es NULL, limita el universo.
@@ -118,7 +159,9 @@ calcular_alertas <- function(df_rbd, corte, anios_nivel, rbds = NULL) {
   if (nrow(en_corte) == 0L) {
     return(tibble::tibble(rbd = character(), nivel = character(), anio = integer(),
                           alerta = character(), seg = integer(), tot = integer(),
-                          ev = integer(), interrupcion = logical(), peldanos = integer()))
+                          ev = integer(), interrupcion = logical(), peldanos = integer(),
+                          avance = character(), subida = integer(),
+                          prioridad = character()))
   }
   grupos <- split(base[, c("anio", "categoria")], paste(base$rbd, base$nivel, sep = "|"))
   res <- lapply(seq_len(nrow(en_corte)), function(j) {
@@ -132,7 +175,10 @@ calcular_alertas <- function(df_rbd, corte, anios_nivel, rbds = NULL) {
                  alerta = campo("alerta", character(1)), seg = campo("seg", integer(1)),
                  tot = campo("tot", integer(1)), ev = campo("ev", integer(1)),
                  interrupcion = campo("interrupcion", logical(1)),
-                 peldanos = campo("peldanos", integer(1))) |>
+                 peldanos = campo("peldanos", integer(1)),
+                 avance = campo("avance", character(1)),
+                 subida = campo("subida", integer(1))) |>
+    dplyr::mutate(prioridad = prioridad_alerta(alerta, seg)) |>
     dplyr::arrange(nivel, rbd)
 }
 
diff --git a/30_procesamiento/33_app.jsx b/30_procesamiento/33_app.jsx
index 1d4f85f..bf98937 100644
--- a/30_procesamiento/33_app.jsx
+++ b/30_procesamiento/33_app.jsx
@@ -247,6 +247,9 @@ const CatData = (function () {
       ev: AL.ev[i],
       interrupcion: AL.interrupcion[i],
       peldanos: AL.peldanos[i],
+      prioridad: AL.prioridad[i],
+      avance: AL.avance[i],
+      subida: AL.subida[i],
     });
   }
   function getAlerta(rbd, nivel, anio) {
@@ -1836,61 +1839,68 @@ function ComparativaSheet({ nivel, depActiva, onDepChange }) {
 }
 
 // ============================================================
-// Alertas (#20, sesión 34): establecimientos en las situaciones más críticas
+// Avances y alertas (#20, sesión 34; avances, prioridades y «Todos», sesión 36)
 // ============================================================
-// Las tarjetas filtran la tabla; un segundo clic, o «Quitar filtro», vuelve a
-// mostrar todas. Las reglas de cada alerta están en 10_utils/10_alertas.R.
+// Las reglas de cada alerta, su prioridad y cada avance están en
+// 10_utils/10_alertas.R; el motor solo los muestra. Las tarjetas filtran la
+// tabla; un segundo clic, o «Quitar filtro», vuelve a mostrar todas. En «Todos»
+// cada fila es un establecimiento en un nivel; el total de Insuficiente cuenta
+// establecimientos distintos y siempre va con su desglose por nivel (decisión
+// del titular del 2026-12-17, que acota el invariante de básica y media).
+const NIVEL_CORTO = { basica: "Básica", media: "Media" };
 const ALERTA_TIPOS = {
-  seguidas: { etiqueta: "Insuficiente sostenido", clase: "is-seguidas", orden: 1 },
-  sin_categoria: { etiqueta: "Sin categoría tras Insuficiente sostenido", clase: "is-sincat", orden: 2 },
-  recaida: { etiqueta: "Recaída en Insuficiente", clase: "is-recaida", orden: 3 },
-  primer_descenso: { etiqueta: "Primer descenso a Insuficiente", clase: "is-primer", orden: 4 },
-  descenso_sostenido: { etiqueta: "Descenso sostenido", clase: "is-descenso", orden: 5 },
+  seguidas: { etiqueta: "Insuficiente sostenido", orden: 1 },
+  sin_categoria: { etiqueta: "Sin categoría tras Insuficiente sostenido", orden: 2 },
+  recaida: { etiqueta: "Recaída en Insuficiente", orden: 3 },
+  primer_descenso: { etiqueta: "Primer descenso a Insuficiente", orden: 4 },
+  descenso_sostenido: { etiqueta: "Descenso sostenido", orden: 5 },
 };
-function alertaFiltros(anio) {
+const AVANCE_TIPOS = {
+  salio_insuficiente: { etiqueta: "Salió de Insuficiente", plural: "Salieron de Insuficiente", orden: 1 },
+  ascenso_sostenido: { etiqueta: "Ascenso sostenido", plural: "Ascensos sostenidos", orden: 2 },
+  alto_sostenido: { etiqueta: "Alto sostenido", plural: "Altos sostenidos", orden: 3 },
+};
+const PRIORIDADES = {
+  critica: { etiqueta: "Crítica", titulo: "Prioridad crítica", orden: 1 },
+  alta: { etiqueta: "Alta", titulo: "Prioridad alta", orden: 2 },
+  seguimiento: { etiqueta: "Seguimiento", titulo: "Seguimiento", orden: 3 },
+};
+function tarjetasAvance(anio) {
   return [
     {
-      id: "c4",
-      titulo: "Insuficiente en 4 o más evaluaciones seguidas",
-      desc: "Máxima gravedad: Insuficiente en " + anio + " después de tres o más evaluaciones seguidas en Insuficiente",
-      ok: (f) => f.al.alerta === "seguidas" && f.al.seg >= 4,
-      grave: true,
+      id: "salio_insuficiente",
+      desc: "Insuficiente en la evaluación anterior y una categoría superior en " + anio,
+      ok: (f) => f.al.avance === "salio_insuficiente",
     },
     {
-      id: "c3",
-      titulo: "Insuficiente en 3 o más evaluaciones seguidas",
-      desc: "Incluye la anterior",
-      ok: (f) => f.al.alerta === "seguidas" && f.al.seg >= 3,
+      id: "ascenso_sostenido",
+      desc: "Dos subidas seguidas, o una de dos peldaños, hasta " + anio,
+      ok: (f) => f.al.avance === "ascenso_sostenido",
     },
     {
-      id: "c2",
-      titulo: "Insuficiente en 2 o más evaluaciones seguidas",
-      desc: "Incluye las anteriores",
-      ok: (f) => f.al.alerta === "seguidas" && f.al.seg >= 2,
-    },
-    {
-      id: "sc",
-      titulo: "Sin categoría en " + anio + " tras Insuficiente sostenido",
-      desc: "Sin categoría (por ejemplo, por baja matrícula) después de 2 o más evaluaciones seguidas en Insuficiente",
-      ok: (f) => f.al.alerta === "sin_categoria",
+      id: "alto_sostenido",
+      desc: "Alto en " + anio + " y en la evaluación anterior",
+      ok: (f) => f.al.avance === "alto_sostenido",
     },
+  ];
+}
+function tarjetasAlerta(anio) {
+  return [
     {
-      id: "rec",
-      titulo: "Recaída en Insuficiente",
-      desc: "Insuficiente en " + anio + " tras haber salido de esa categoría",
-      ok: (f) => f.al.alerta === "recaida",
+      id: "critica",
+      desc: "4 o más evaluaciones seguidas en Insuficiente, o sin categoría en " + anio + " después de esa racha",
+      ok: (f) => f.al.prioridad === "critica",
+      grave: true,
     },
     {
-      id: "pri",
-      titulo: "Primer descenso a Insuficiente",
-      desc: "Insuficiente en " + anio + " por primera vez en la serie",
-      ok: (f) => f.al.alerta === "primer_descenso",
+      id: "alta",
+      desc: "2 o 3 evaluaciones seguidas en Insuficiente (o sin categoría después), o recaída tras haber salido",
+      ok: (f) => f.al.prioridad === "alta",
     },
     {
-      id: "des",
-      titulo: "Descenso sostenido sin llegar a Insuficiente",
-      desc: "Dos bajas seguidas, o una de dos peldaños, hasta " + anio,
-      ok: (f) => f.al.alerta === "descenso_sostenido",
+      id: "seguimiento",
+      desc: "Primer descenso a Insuficiente, o descenso sostenido sin llegar a Insuficiente",
+      ok: (f) => f.al.prioridad === "seguimiento",
     },
   ];
 }
@@ -1913,10 +1923,87 @@ function alertaDetalle(al, anio) {
       : "segunda baja seguida en " + anio;
   return "";
 }
-// Filas visibles por tramo de la tabla de Alertas: una región o el país pueden
-// sumar cientos (pendiente #24, decisión del titular de la sesión 35).
+function avanceDetalle(al, vigente, anio) {
+  if (al.avance === "salio_insuficiente")
+    return "sube a " + (CatData.CAT_LABELS[vigente] || vigente) + " en " + anio;
+  if (al.avance === "ascenso_sostenido")
+    return al.subida >= 2 ? "sube " + PELDANOS_TXT[al.subida] + " en " + anio : "segunda subida seguida en " + anio;
+  if (al.avance === "alto_sostenido") return "Alto en " + anio + " y en la evaluación anterior";
+  return "";
+}
+// Una fila: etiqueta del tipo, detalle, prioridad y orden de la tabla.
+function filaAvanceAlerta(f, anio) {
+  if (f.al.avance) {
+    const t = AVANCE_TIPOS[f.al.avance];
+    return {
+      prio: "Avance",
+      prioClase: "is-avance",
+      tipo: t.etiqueta,
+      detalle: avanceDetalle(f.al, f.ee.vigente, anio),
+      orden: [0, t.orden, 0],
+    };
+  }
+  const p = PRIORIDADES[f.al.prioridad];
+  return {
+    prio: p.etiqueta,
+    prioClase: "is-" + f.al.prioridad,
+    tipo: ALERTA_TIPOS[f.al.alerta].etiqueta,
+    detalle: alertaDetalle(f.al, anio),
+    orden: [1, p.orden, ALERTA_TIPOS[f.al.alerta].orden],
+  };
+}
+const pl = (n, uno, varios) => (n === 1 ? uno : varios);
+function listaY(partes) {
+  if (partes.length <= 1) return partes;
+  const out = [];
+  partes.forEach((p, i) => {
+    if (i > 0) out.push(i === partes.length - 1 ? " y " : ", ");
+    out.push(p);
+  });
+  return out;
+}
+// CSV de la tabla (todas las filas del filtro, no solo las visibles): separador
+// punto y coma y BOM, para que Excel en español lo abra con tildes.
+function descargarCsv(filas, anio, nomTerr) {
+  const cab = [
+    "rbd", "establecimiento", "comuna", "nivel", "prioridad", "avance_o_alerta", "detalle",
+    "seguidas_en_insuficiente", "total_en_insuficiente", "evaluaciones", "trayectoria",
+  ];
+  const q = (v) => {
+    const s = v == null ? "" : String(v);
+    return /[";\n]/.test(s) ? '"' + s.replace(/"/g, '""') + '"' : s;
+  };
+  const lineas = filas.map((f) => {
+    const tr = f.ee.serie
+      .slice()
+      .sort((a, b) => a.anio - b.anio)
+      .map((p) => p.anio + ": " + (CatData.CATEGORIAS.includes(p.categoria) ? CatData.CAT_LABELS[p.categoria] : "sin categoría"))
+      .join(" | ");
+    return [
+      f.ee.rbd, f.ee.nom, f.ee.nom_com || "", CatData.NIVELES[f.nivel], f.vis.prio, f.vis.tipo, f.vis.detalle,
+      f.al.seg, f.al.tot, f.al.ev, tr,
+    ].map(q).join(";");
+  });
+  const texto = "\uFEFF" + [cab.join(";")].concat(lineas).join("\r\n");
+  const slug = nomTerr
+    .normalize("NFD")
+    .replace(/[\u0300-\u036f]/g, "")
+    .toLowerCase()
+    .replace(/[^a-z0-9]+/g, "_")
+    .replace(/^_|_$/g, "");
+  const url = URL.createObjectURL(new Blob([texto], { type: "text/csv;charset=utf-8" }));
+  const a = document.createElement("a");
+  a.href = url;
+  a.download = "avances_y_alertas_" + slug + "_" + anio + ".csv";
+  document.body.appendChild(a);
+  a.click();
+  document.body.removeChild(a);
+  setTimeout(() => URL.revokeObjectURL(url), 1000);
+}
+// Filas visibles por tramo de la tabla: una región o el país pueden sumar
+// cientos (pendiente #24, decisión del titular de la sesión 35).
 const ALERTAS_PASO = 50;
-function AlertasSheet({ entity, nivel, establecimientos, anio }) {
+function AlertasSheet({ entity, nivel, porNivel, anio, onVerEstablecimiento }) {
   const [filtro, setFiltro] = React.useState(null);
   const [visibles, setVisibles] = React.useState(ALERTAS_PASO);
   React.useEffect(() => {
@@ -1926,22 +2013,22 @@ function AlertasSheet({ entity, nivel, establecimientos, anio }) {
     setVisibles(ALERTAS_PASO);
   }, [entity, nivel, filtro]);
   const nomTerr = (entity.kind === "slep" ? "SLEP " : "") + entity.nom;
+  const titulo = "Avances y alertas en " + nomTerr;
   const sujeto = entity.kind === "establecimiento" ? "este establecimiento" : "este territorio";
-  const nivelLbl = CatData.NIVELES[nivel] || nivel;
   const desde = CatData.ANIO_ALERTAS_DESDE;
   if (desde == null || anio < desde) {
     const parciales = CatData.COBERTURA.filter((c) => c.anio >= (desde || 0));
     return (
       <div className="alertas">
-        <h2 className="terr-narrativa-name">{"Alertas en " + nomTerr}</h2>
+        <h2 className="terr-narrativa-name">{titulo}</h2>
         <p className="alertas-aviso" role="note">
-          {"Las alertas se calculan sobre la Categoría de Desempeño " +
+          {"Los avances y las alertas se calculan sobre la Categoría de Desempeño " +
             desde +
             ". En " +
             sujeto +
             " el año vigente es " +
             anio +
-            ", así que todavía no hay alertas." +
+            ", así que todavía no hay avances ni alertas." +
             (parciales.length > 0
               ? " Por ahora la categoría " +
                 desde +
@@ -1949,156 +2036,379 @@ function AlertasSheet({ entity, nivel, establecimientos, anio }) {
                 fmtSleps(parciales[0].nombres) +
                 " y sus establecimientos."
               : "") +
-            " Las alertas de " +
+            " Los avances y las alertas de " +
             sujeto +
             " aparecerán cuando se incorpore su base."}
         </p>
       </div>
     );
   }
-  const filas0 = establecimientos
-    .map((ee) => ({ ee, al: CatData.getAlerta(ee.rbd, nivel, anio) }))
-    .filter((f) => f.al && f.al.alerta);
+  const niveles = nivel === "todos" ? ["basica", "media"] : [nivel];
+  // Filas: un establecimiento en un nivel, con su avance o su alerta.
+  const filas0 = [];
+  niveles.forEach((niv) => {
+    porNivel[niv].forEach((ee) => {
+      const al = CatData.getAlerta(ee.rbd, niv, anio);
+      if (al && (al.alerta || al.avance)) filas0.push({ ee, al, nivel: niv });
+    });
+  });
+  filas0.forEach((f) => {
+    f.vis = filaAvanceAlerta(f, anio);
+  });
   filas0.sort(
     (a, b) =>
-      ALERTA_TIPOS[a.al.alerta].orden - ALERTA_TIPOS[b.al.alerta].orden ||
+      a.vis.orden[0] - b.vis.orden[0] ||
+      a.vis.orden[1] - b.vis.orden[1] ||
+      a.vis.orden[2] - b.vis.orden[2] ||
       b.al.seg - a.al.seg ||
-      a.ee.nom.localeCompare(b.ee.nom, "es"),
+      a.ee.nom.localeCompare(b.ee.nom, "es") ||
+      a.nivel.localeCompare(b.nivel),
+  );
+
+  // Narrativa. Total: establecimientos distintos; desglose: por nivel.
+  const insufPorNivel = {};
+  const catPorNivel = {};
+  niveles.forEach((niv) => {
+    const cat = porNivel[niv].filter((ee) => CatData.CATEGORIAS.includes(ee.vigente));
+    catPorNivel[niv] = cat;
+    insufPorNivel[niv] = cat.filter((ee) => ee.vigente === "INSUFICIENTE");
+  });
+  const distintos = (listas) => {
+    const m = new Map();
+    listas.forEach((l) => l.forEach((ee) => m.set(ee.rbd, ee)));
+    return Array.from(m.values());
+  };
+  const insuf = distintos(niveles.map((n) => insufPorNivel[n]));
+  const nCat = distintos(niveles.map((n) => catPorNivel[n])).length;
+  const nInsuf = insuf.length;
+  const enDos =
+    niveles.length === 2
+      ? insufPorNivel.basica.filter((ee) => insufPorNivel.media.some((x) => x.rbd === ee.rbd)).length
+      : 0;
+  // Cambio respecto de la evaluación anterior de cada nivel (filas establecimiento y nivel).
+  const cambio = { antes: 0, siguen: 0, salieron: 0, sinCat: 0, sinFila: 0, entraron: 0, rbds: new Set() };
+  const previos = new Set();
+  niveles.forEach((niv) => {
+    const anios = CatData.aniosDe(entity, niv).filter((y) => y < anio);
+    if (anios.length === 0) return;
+    const prev = anios[anios.length - 1];
+    previos.add(prev);
+    porNivel[niv].forEach((ee) => {
+      const p = ee.serie.find((s) => s.anio === prev);
+      const antes = p && p.categoria === "INSUFICIENTE";
+      const ahora = ee.vigente;
+      if (antes || ahora === "INSUFICIENTE") cambio.rbds.add(ee.rbd);
+      if (antes) {
+        cambio.antes++;
+        if (ahora === "INSUFICIENTE") cambio.siguen++;
+        else if (CatData.CATEGORIAS.includes(ahora)) cambio.salieron++;
+        else if (ahora === "s/i") cambio.sinCat++;
+        else cambio.sinFila++;
+      } else if (ahora === "INSUFICIENTE") cambio.entraron++;
+    });
+  });
+  // Sin categoría en el año vigente (baja matrícula o falta de información):
+  // quedan fuera del total y se muestran como grupo (lente de equidad).
+  const conCat = new Set(distintos(niveles.map((n) => porNivel[n].filter((ee) => CatData.CATEGORIAS.includes(ee.vigente)))).map((ee) => ee.rbd));
+  const sinCat = distintos(niveles.map((n) => porNivel[n].filter((ee) => ee.vigente === "s/i"))).filter(
+    (ee) => !conCat.has(ee.rbd),
+  );
+  const motivosSinCat = new Set();
+  niveles.forEach((n) =>
+    porNivel[n].forEach((ee) => {
+      if (ee.vigente !== "s/i" || conCat.has(ee.rbd)) return;
+      const p = ee.serie.find((x) => x.anio === anio);
+      if (p && p.motivo) motivosSinCat.add(CatData.MOTIVOS[p.motivo] || p.motivo);
+    }),
+  );
+  const nivelTxt = niveles.length === 1 ? " en " + CatData.NIVELES[niveles[0]] : "";
+  const cambioDistintos = cambio.rbds.size;
+  let kk = 0;
+  const b = (txt) => (
+    <span key={"b" + kk++} className="dato-destacado">
+      {txt}
+    </span>
   );
-  // Denominadores del resumen: establecimientos con categoría en el año de corte.
-  const categorizados = establecimientos.filter((ee) => CatData.CATEGORIAS.includes(ee.vigente));
-  const nCat = categorizados.length;
-  const nInsuf = categorizados.filter((ee) => ee.vigente === "INSUFICIENTE").length;
-  const nAlguna = categorizados.filter((ee) => {
-    const al = CatData.getAlerta(ee.rbd, nivel, anio);
-    return al && al.tot >= 1;
-  }).length;
-  const filtros = alertaFiltros(anio);
-  const activo = filtros.find((x) => x.id === filtro) || null;
+  const frases = [];
+  if (entity.kind === "establecimiento") {
+    frases.push(
+      nCat === 0
+        ? ["En ", b(anio), ", este establecimiento no tiene categoría" + nivelTxt + "."]
+        : nInsuf === 0
+          ? ["En ", b(anio), ", este establecimiento no está en Insuficiente" + nivelTxt + "."]
+          : [
+              "En ",
+              b(anio),
+              ", este establecimiento está en Insuficiente en " +
+                listaY(niveles.filter((n) => insufPorNivel[n].length > 0).map((n) => CatData.NIVELES[n])).join("") +
+                ".",
+            ],
+    );
+  } else {
+    const donde = " de " + nomTerr + nivelTxt;
+    if (nCat === 0) {
+      frases.push(["En ", b(anio), ", ningún establecimiento" + donde + " tiene categoría."]);
+    } else if (nInsuf === 0) {
+      frases.push(
+        nCat === 1
+          ? ["En ", b(anio), ", el único establecimiento categorizado" + donde + " no está en Insuficiente."]
+          : ["En ", b(anio), ", ninguno de los ", b(fmtInt(nCat)), " establecimientos categorizados" + donde + " está en Insuficiente."],
+      );
+    } else {
+      const desg =
+        niveles.length === 2 && insufPorNivel.basica.length > 0 && insufPorNivel.media.length > 0
+          ? [
+              ": ",
+              b(fmtInt(insufPorNivel.basica.length)),
+              " en Educación Básica y ",
+              b(fmtInt(insufPorNivel.media.length)),
+              " en Educación Media",
+              ...(enDos > 0 ? [" (", b(fmtInt(enDos)), pl(enDos, " está en los dos niveles)", " están en los dos niveles)")] : []),
+            ]
+          : niveles.length === 2
+            ? [pl(nInsuf, ", en ", ", todos en ") + CatData.NIVELES[insufPorNivel.basica.length > 0 ? "basica" : "media"]]
+            : [];
+      frases.push(
+        nCat === 1
+          ? ["En ", b(anio), ", el único establecimiento categorizado" + donde + " está en Insuficiente", ...desg, "."]
+          : [
+              "En ",
+              b(anio),
+              ", ",
+              b(fmtInt(nInsuf)),
+              " de los ",
+              b(fmtInt(nCat)),
+              " establecimientos categorizados" + donde + pl(nInsuf, " está", " están") + " en Insuficiente",
+              ...desg,
+              ".",
+            ],
+      );
+    }
+    if (previos.size > 0 && nCat > 0) {
+      const prevs = Array.from(previos);
+      const enPrev = prevs.length === 1 ? "En " + prevs[0] : "En la evaluación anterior";
+      // En «Todos» el cambio cuenta cada nivel por separado; se dice cuando eso
+      // difiere de contar establecimientos distintos.
+      const porNivelTxt =
+        niveles.length === 2 && cambio.antes + cambio.entraron > cambioDistintos ? " (cada nivel por separado)" : "";
+      const partes = [];
+      if (cambio.siguen > 0) partes.push([b(fmtInt(cambio.siguen)), pl(cambio.siguen, " sigue", " siguen") + " en Insuficiente"]);
+      if (cambio.salieron > 0)
+        partes.push([b(fmtInt(cambio.salieron)), pl(cambio.salieron, " salió", " salieron") + " a una categoría superior"]);
+      if (cambio.sinCat > 0) partes.push([b(fmtInt(cambio.sinCat)), pl(cambio.sinCat, " quedó", " quedaron") + " sin categoría"]);
+      if (cambio.sinFila > 0)
+        partes.push([b(fmtInt(cambio.sinFila)), pl(cambio.sinFila, " ya no tiene", " ya no tienen") + " registro en " + anio]);
+      const entr =
+        cambio.entraron > 0 ? [pl(cambio.entraron, "entró ", "entraron "), b(fmtInt(cambio.entraron))] : null;
+      const salto =
+        prevs.length === 1 && anio - prevs[0] > 1
+          ? " Son otras cohortes, y entre " + prevs[0] + " y " + anio + " no hubo categorización."
+          : " Son otras cohortes.";
+      frases.push(
+        cambio.antes === 0
+          ? [enPrev + " no había establecimientos en Insuficiente" + porNivelTxt, ...(entr ? ["; ", ...entr] : []), "." + salto]
+          : [
+              enPrev + pl(cambio.antes, " era ", " eran "),
+              b(fmtInt(cambio.antes)),
+              porNivelTxt + ": ",
+              ...listaY(partes.map((p, i) => <React.Fragment key={"p" + i}>{p}</React.Fragment>)),
+              ...(entr ? ["; además ", ...entr] : []),
+              "." + salto,
+            ],
+      );
+    }
+    if (nInsuf > 0 && entity.kind !== "comuna") {
+      const porCom = new Map();
+      insuf.forEach((ee) => {
+        const c = ee.nom_com || "sin comuna";
+        porCom.set(c, (porCom.get(c) || 0) + 1);
+      });
+      const coms = Array.from(porCom.entries()).sort((x, y) => y[1] - x[1] || x[0].localeCompare(y[0], "es"));
+      if (coms.length === 1) {
+        frases.push(
+          nInsuf === 1
+            ? ["Está en " + coms[0][0] + "."]
+            : [pl(nInsuf, "", "Los "), b(fmtInt(nInsuf)), " están en " + coms[0][0] + "."],
+        );
+      } else {
+        const MAX_COM = 5;
+        const vis = coms.slice(0, MAX_COM).map((c, i) => <React.Fragment key={"c" + i}>{c[0] + " "}{b(fmtInt(c[1]))}</React.Fragment>);
+        const resto = coms.length - MAX_COM;
+        frases.push([
+          "Por comuna: ",
+          ...(resto > 0 ? vis.flatMap((v, i) => (i === 0 ? [v] : [", ", v])).concat([" y " + fmtInt(resto) + pl(resto, " comuna más", " comunas más")]) : listaY(vis)),
+          ".",
+        ]);
+      }
+    }
+    if (sinCat.length > 0) {
+      const mot = Array.from(motivosSinCat).map((m) => m.toLowerCase());
+      frases.push([
+        "Además, ",
+        b(fmtInt(sinCat.length)),
+        pl(sinCat.length, " establecimiento no tiene", " establecimientos no tienen") +
+          " categoría en " +
+          anio +
+          (niveles.length === 2 ? " en ningún nivel" : "") +
+          (mot.length > 0 ? " (" + listaY(mot).join("") + ")" : "") +
+          pl(
+            sinCat.length,
+            ": queda fuera del total. Revísalo aparte: no tener categoría no significa que esté bien.",
+            ": quedan fuera del total. Revísalos aparte: no tener categoría no significa que estén bien.",
+          ),
+      ]);
+    }
+  }
+  const tAv = tarjetasAvance(anio);
+  const tAl = tarjetasAlerta(anio);
+  const rbdsCon = (ok) => new Set(filas0.filter(ok).map((f) => f.ee.rbd)).size;
+  const nConAvance = rbdsCon((f) => !!f.al.avance);
+  const nConAlerta = rbdsCon((f) => !!f.al.alerta);
+  const activo = tAv.concat(tAl).find((x) => x.id === filtro) || null;
   const filas = activo ? filas0.filter(activo.ok) : filas0;
   const filasVis = filas.slice(0, visibles);
   const quedan = filas.length - filasVis.length;
+  const nEE = (l) => new Set(l.map((f) => f.ee.rbd)).size;
+  const unidad = (l) =>
+    nEE(l) === l.length
+      ? pl(l.length, "establecimiento", "establecimientos")
+      : pl(l.length, "fila", "filas") + " (" + fmtInt(nEE(l)) + pl(nEE(l), " establecimiento)", " establecimientos)");
+  const tarjeta = (x, esAvance) => {
+    const n = filas0.filter(x.ok).length;
+    const on = x.id === filtro;
+    const tit = esAvance ? pl(n, AVANCE_TIPOS[x.id].etiqueta, AVANCE_TIPOS[x.id].plural) : PRIORIDADES[x.id].titulo;
+    return (
+      <button
+        key={x.id}
+        className={"alertas-card" + (esAvance ? " is-avance" : "") + (x.grave ? " is-grave" : "") + (on ? " is-active" : "")}
+        aria-pressed={on}
+        onClick={() => setFiltro(on ? null : x.id)}
+      >
+        <span className="alertas-card-n">{fmtInt(n)}</span>
+        <span className="alertas-card-tit">{tit}</span>
+        <span className="alertas-card-desc">{x.desc}</span>
+      </button>
+    );
+  };
+  const rango = niveles.length === 1 ? " " + fmtRangoAnios(CatData.aniosDe(entity, niveles[0])) : "";
   return (
     <div className="alertas">
-      <h2 className="terr-narrativa-name">{"Alertas en " + nomTerr}</h2>
-      <p className="alertas-intro">
-        {"Establecimientos en las situaciones más críticas según su trayectoria de Categoría de Desempeño en " +
-          nivelLbl +
-          ", al año vigente " +
-          anio +
-          ". Elige una tarjeta para filtrar la tabla."}
-      </p>
-      <div className="alertas-cards" role="group" aria-label="Filtrar la tabla por alerta">
-        {filtros.map((x) => {
-          const n = filas0.filter(x.ok).length;
-          const on = x.id === filtro;
-          return (
-            <button
-              key={x.id}
-              className={"alertas-card" + (x.grave ? " is-grave" : "") + (on ? " is-active" : "")}
-              aria-pressed={on}
-              onClick={() => setFiltro(on ? null : x.id)}
-            >
-              <span className="alertas-card-n">{fmtInt(n)}</span>
-              <span className="alertas-card-tit">{x.titulo}</span>
-              <span className="alertas-card-desc">{x.desc}</span>
-            </button>
-          );
-        })}
+      <div className="terr-narrativa alertas-narrativa">
+        <h2 className="terr-narrativa-name">{titulo}</h2>
+        <p className="terr-narrativa-p">
+          {"Esta lista sirve para orientar el apoyo y reconocer lo que mejoró. La categoría es un punto de partida para la comunidad, no por sí sola una sanción."}
+        </p>
+        {frases.map((f, i) => (
+          <p key={i} className="terr-narrativa-p">
+            {f}
+          </p>
+        ))}
+        {filas0.length > 0 && entity.kind !== "establecimiento" && (
+          <p className="terr-narrativa-p">
+            {nConAvance === 0
+              ? "Ningún establecimiento tiene un avance y "
+              : [b(fmtInt(nConAvance)), pl(nConAvance, " establecimiento tiene un avance y ", " establecimientos tienen un avance y ")]}
+            {nConAlerta === 0
+              ? "ninguno tiene una alerta"
+              : [b(fmtInt(nConAlerta)), pl(nConAlerta, " tiene una alerta", " tienen una alerta")]}
+            {". Elige una tarjeta para filtrar la tabla."}
+          </p>
+        )}
       </div>
-      <div className="alertas-barra">
-        <p className="alertas-resumen">
-          {nCat === 0
-            ? (entity.kind === "establecimiento"
-                ? "Este establecimiento no tiene categoría en "
-                : "Ningún establecimiento de este territorio tiene categoría en ") +
-              anio +
-              " en " +
-              nivelLbl +
-              "."
-            : fmtInt(nInsuf) +
-              " de " +
-              fmtInt(nCat) +
-              " establecimientos categorizados en " +
-              anio +
-              " (" +
-              fmtPct1(nInsuf / nCat) +
-              ") están en Insuficiente, y " +
-              fmtInt(nAlguna) +
-              " de " +
-              fmtInt(nCat) +
-              " (" +
-              fmtPct1(nAlguna / nCat) +
-              ") tuvieron al menos una categoría Insuficiente en su trayectoria."}
+      <div className="alertas-grupo">
+        <h3 className="alertas-grupo-tit is-avance">Avances</h3>
+        <div className="alertas-cards" role="group" aria-label="Filtrar la tabla por avance">
+          {tAv.map((x) => tarjeta(x, true))}
+        </div>
+        <p className="alertas-cautela">
+          {"Un avance que se apoya en una sola evaluación puede ser una variación puntual: conviene confirmarlo en la próxima categorización."}
         </p>
-        <div className="alertas-estado">
-          <span role="status">
-            {filas0.length === 0
-              ? ""
-              : quedan > 0
-                ? "Mostrando " +
-                  fmtInt(filasVis.length) +
-                  " de " +
-                  fmtInt(filas.length) +
-                  (activo ? " en esta alerta (" + fmtInt(filas0.length) + " en alerta)" : " en alerta")
-                : activo
-                ? "Mostrando " + fmtInt(filas.length) + " de " + fmtInt(filas0.length) + " en alerta"
+      </div>
+      <div className="alertas-grupo">
+        <h3 className="alertas-grupo-tit">Alertas</h3>
+        <div className="alertas-cards" role="group" aria-label="Filtrar la tabla por alerta">
+          {tAl.map((x) => tarjeta(x, false))}
+        </div>
+      </div>
+      <div className="alertas-barra">
+        <span className="alertas-estado" role="status">
+          {filas0.length === 0
+            ? ""
+            : quedan > 0 || activo
+              ? "Mostrando " + fmtInt(filasVis.length) + " de " + fmtInt(filas.length) + " " + unidad(filas) +
+                (activo ? " de esta tarjeta" : " con avance o alerta, avances primero")
+              : filas0.length === 1
+                ? "Mostrando el único establecimiento con avance o alerta"
                 : "Mostrando " +
-                  (filas0.length === 1 ? "el único establecimiento" : "los " + fmtInt(filas0.length) + " establecimientos") +
-                  " en alerta"}
-          </span>
+                  (nEE(filas0) === filas0.length ? "los " : "las ") +
+                  fmtInt(filas0.length) +
+                  " " +
+                  unidad(filas0) +
+                  " con avance o alerta, avances primero"}
+        </span>
+        <div className="alertas-acciones">
           {activo && (
             <button className="cmp-clear-btn" onClick={() => setFiltro(null)}>
               Quitar filtro
             </button>
           )}
+          {filas.length > 0 && (
+            <button className="cmp-clear-btn" onClick={() => descargarCsv(filas, anio, nomTerr)}>
+              Descargar lista (CSV)
+            </button>
+          )}
         </div>
       </div>
       {filas.length === 0 ? (
         <p className="alertas-vacia">
           {entity.kind === "establecimiento"
-            ? "Este establecimiento no está en " + (activo ? "esta alerta" : "alerta en " + anio) + " en este nivel."
+            ? "Este establecimiento no tiene " + (activo ? "esta tarjeta" : "un avance ni una alerta en " + anio) + nivelTxt + "."
             : activo
-              ? "Ningún establecimiento de este territorio y nivel está en esta alerta."
-              : "Ningún establecimiento de este territorio y nivel está en alerta en " + anio + "."}
+              ? "Ningún establecimiento de este territorio" + nivelTxt + " está en esta tarjeta."
+              : "Ningún establecimiento de este territorio" + nivelTxt + " tiene un avance o una alerta en " + anio + "."}
         </p>
       ) : (
         <div className="alertas-tabla-wrap">
           <table className="alertas-tabla">
             <caption className="alertas-sr">
-              {"Establecimientos en alerta en " + nomTerr + ", " + nivelLbl + ", año vigente " + anio}
+              {"Establecimientos con avance o alerta en " + nomTerr + (nivelTxt || ", todos los niveles") + ", año vigente " + anio}
             </caption>
             <thead>
               <tr>
-                <th scope="col" className="is-ee">
-                  Establecimiento
-                </th>
-                <th scope="col">Alerta</th>
-                <th scope="col" className="is-traj">
-                  {"Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity, nivel))}
-                </th>
-                <th scope="col" className="is-num">
-                  Seguidas en Insuficiente
-                </th>
-                <th scope="col" className="is-num">
-                  Total en Insuficiente
-                </th>
+                <th scope="col" rowSpan={2} className="is-ee">Establecimiento</th>
+                <th scope="col" rowSpan={2} className="is-com">Comuna</th>
+                <th scope="col" rowSpan={2}>Nivel</th>
+                <th scope="col" rowSpan={2}>Prioridad</th>
+                <th scope="col" rowSpan={2} className="is-tipo">Avance o alerta</th>
+                <th scope="col" rowSpan={2} className="is-traj">{"Trayectoria" + rango}</th>
+                <th scope="colgroup" colSpan={2} className="is-grupo">Evaluaciones en Insuficiente</th>
+              </tr>
+              <tr>
+                <th scope="col" className="is-num">Seguidas</th>
+                <th scope="col" className="is-num">Total</th>
               </tr>
             </thead>
             <tbody>
               {filasVis.map((f) => (
-                <tr key={f.ee.rbd}>
+                <tr key={f.ee.rbd + "|" + f.nivel}>
                   <th scope="row" className="is-ee">
-                    <span className="alertas-nom">{f.ee.nom}</span>
-                    <span className="alertas-sub">
-                      {(f.ee.nom_com ? f.ee.nom_com + ", " : "") + "RBD " + f.ee.rbd}
-                    </span>
+                    {onVerEstablecimiento ? (
+                      <button className="alertas-nom alertas-enlace" onClick={() => onVerEstablecimiento(f.ee, f.nivel)}>
+                        {f.ee.nom}
+                      </button>
+                    ) : (
+                      <span className="alertas-nom">{f.ee.nom}</span>
+                    )}
+                    <span className="alertas-sub">{"RBD " + f.ee.rbd}</span>
                   </th>
+                  <td className="is-com">{f.ee.nom_com || "—"}</td>
+                  <td className="is-niv">{NIVEL_CORTO[f.nivel]}</td>
                   <td>
-                    <span className={"alertas-tag " + ALERTA_TIPOS[f.al.alerta].clase}>
-                      {ALERTA_TIPOS[f.al.alerta].etiqueta}
-                    </span>
-                    <span className="alertas-sub">{alertaDetalle(f.al, anio)}</span>
+                    <span className={"alertas-tag " + f.vis.prioClase}>{f.vis.prio}</span>
+                  </td>
+                  <td className="is-tipo">
+                    <span className="alertas-nom">{f.vis.tipo}</span>
+                    <span className="alertas-sub">{f.vis.detalle}</span>
                   </td>
                   <td className="is-traj">
                     <Trayectoria serie={f.ee.serie} anioVigente={f.ee.anio_vigente} />
@@ -2115,8 +2425,8 @@ function AlertasSheet({ entity, nivel, establecimientos, anio }) {
                         .join("; ")}
                     </span>
                   </td>
-                  <td className="is-num">{f.al.seg + " de " + f.al.ev}</td>
-                  <td className="is-num">{f.al.tot + " de " + f.al.ev}</td>
+                  <td className="is-num">{f.al.seg}</td>
+                  <td className="is-num">{f.al.tot}</td>
                 </tr>
               ))}
             </tbody>
@@ -2130,6 +2440,31 @@ function AlertasSheet({ entity, nivel, establecimientos, anio }) {
           </button>
         </div>
       )}
+      <section className="alertas-uso" aria-labelledby="alertas-uso-tit">
+        <h3 id="alertas-uso-tit" className="alertas-grupo-tit">
+          Cómo usar esta lista
+        </h3>
+        <p>
+          {"Sigue los cuatro pasos del Modelo de uso de datos para el mejoramiento escolar de la Agencia de Calidad de la Educación (2021):"}
+        </p>
+        <ol>
+          <li>
+            {"Definir el problema: elegir un establecimiento o un grupo de la lista y formular la pregunta del equipo, por ejemplo, qué explica una racha en Insuficiente."}
+          </li>
+          <li>
+            {"Seleccionar datos válidos y relevantes: sumar los Estándares de Aprendizaje, los Indicadores de Desarrollo Personal y Social, la asistencia y el informe de la visita de la Agencia."}
+          </li>
+          <li>{"Analizar e interpretar las causas en equipo, junto con el establecimiento."}</li>
+          <li>
+            {"Decidir y planificar acciones con seguimiento. La lista es un insumo del diagnóstico del PME y de la planificación del Servicio, no un veredicto."}
+          </li>
+        </ol>
+        <p>
+          {"Cautelas de lectura: la categoría ya considera el contexto de los estudiantes, así que no es un ranking ni se vuelve a comparar por grupo socioeconómico. Cuatro evaluaciones seguidas en Insuficiente activan consecuencias legales (Ley 20.529), y la prioridad crítica marca ese umbral. El motor cuenta 2019 y " +
+            anio +
+            " como evaluaciones seguidas, aunque entre ellas no hubo categorización."}
+        </p>
+      </section>
       <div className="alertas-notas">
         <p>
           {"Altura y color de la marca: "}
@@ -2149,6 +2484,11 @@ function AlertasSheet({ entity, nivel, establecimientos, anio }) {
             anio +
             " son evaluaciones seguidas."}
         </p>
+        <p>
+          {"Evaluación anterior: la última categoría antes de " +
+            anio +
+            "; los años sin categoría se saltan. En «Todos» solo hay conteos de establecimientos, nunca distribuciones, porcentajes ni matrícula: cada fila de la tabla es un establecimiento en un nivel (así cuentan también las tarjetas y el cambio), y el total en Insuficiente cuenta establecimientos distintos y va siempre con su desglose por nivel."}
+        </p>
       </div>
     </div>
   );
@@ -2310,14 +2650,18 @@ function NotasMetodologicas() {
               </p>
             </div>
             <div className="note">
-              <h4>Alertas</h4>
+              <h4>Avances y alertas</h4>
               <p>
-                La pestaña <b>Alertas</b> reúne a los establecimientos en las situaciones más
-                críticas según su trayectoria: Insuficiente en <b>2 o más evaluaciones seguidas</b>{" "}
-                (con tarjetas para 3 y para 4 o más), sin categoría en el año vigente tras 2 o más
-                evaluaciones seguidas en Insuficiente, recaída en Insuficiente, primer descenso a Insuficiente y descenso
-                sostenido sin llegar a Insuficiente. Cada establecimiento entra en una sola alerta
-                por nivel.
+                La pestaña <b>Avances y alertas</b> muestra primero a los establecimientos que
+                mejoraron y luego a los que están en las situaciones más críticas, según su
+                trayectoria. Los <b>avances</b> son tres: salió de Insuficiente, ascenso sostenido
+                (dos subidas seguidas, o una de dos peldaños) y Alto sostenido. Las <b>alertas</b>{" "}
+                se agrupan por prioridad: <b>crítica</b> (Insuficiente en 4 o más evaluaciones
+                seguidas, o sin categoría en el año vigente después de esa racha), <b>alta</b> (2 o
+                3 seguidas, también sin categoría después, o recaída en Insuficiente) y{" "}
+                <b>seguimiento</b> (primer descenso a Insuficiente, o descenso sostenido sin llegar
+                a Insuficiente). Cada establecimiento tiene a lo más un avance o una alerta por
+                nivel.
               </p>
               <p>
                 Las evaluaciones se cuentan sobre la serie del establecimiento. Como entre 2020 y
@@ -2327,14 +2671,22 @@ function NotasMetodologicas() {
                 Categoría de Desempeño {CatData.ANIO_ALERTAS_DESDE}; en los territorios con un año
                 vigente anterior se muestra un aviso.
               </p>
+              <p>
+                La opción <b>Todos</b> del nivel existe solo en esta pestaña y muestra solo conteos
+                de establecimientos, nunca distribuciones, porcentajes ni matrícula; su total en
+                Insuficiente cuenta establecimientos distintos y va siempre con su desglose por
+                nivel.
+              </p>
             </div>
             <div className="note">
               <h4>Cobertura temporal</h4>
               <p>
                 La serie cubre <b>{fmtRangoAnios(CatData.YEARS)}</b>. La Categoría de Desempeño en
                 enseñanza básica está disponible desde 2016 y en enseñanza media desde 2017. La
-                enseñanza básica y la media <b>nunca se combinan</b> en una misma cifra: el
-                selector de nivel gobierna toda la vista.
+                enseñanza básica y la media <b>nunca se combinan</b> en una distribución ni en un
+                porcentaje: el selector de nivel gobierna toda la vista. La excepción son los
+                conteos de establecimientos de la opción «Todos» de Avances y alertas; su total en
+                Insuficiente va siempre con su desglose por nivel.
               </p>
               {parciales.map((c) => (
                 <p key={c.anio}>
@@ -2373,10 +2725,13 @@ function NotasMetodologicas() {
 // App
 // ============================================================
 function App() {
-  const nivelOpts = Object.entries(CatData.NIVELES).map(([k, v]) => ({
+  // Etiquetas cortas en el selector (sesión 36): la franja de controles cabe en
+  // una línea; el nombre completo del nivel sigue en los textos.
+  const nivelOpts = Object.keys(CatData.NIVELES).map((k) => ({
     value: k,
-    label: v,
+    label: NIVEL_CORTO[k] || CatData.NIVELES[k],
   }));
+  const nivelOptsAlertas = [{ value: "todos", label: "Todos" }].concat(nivelOpts);
   const [entity, setEntity] = React.useState(() => {
     // Semilla: SLEP Costa Central si existe; si no, el primer SLEP.
     const cc = CatData.SLEPS.find((s) => s.nom === "Costa Central") || CatData.SLEPS[0];
@@ -2392,6 +2747,7 @@ function App() {
   const [comunasOff, setComunasOff] = React.useState(() => new Set());
   const [depesOff, setDepesOff] = React.useState(() => new Set());
   const [hoja, setHoja] = React.useState("territorio"); // territorio | comparar | alertas
+  const [nivelAl, setNivelAl] = React.useState("todos"); // nivel propio de Avances y alertas
   const [cmpDep, setCmpDep] = React.useState(null); // null = todas las dependencias
 
   const anioVig = CatData.anioVigenteDe(entity); // año vigente de la entidad (D-S33-9)
@@ -2485,7 +2841,7 @@ function App() {
               },
               {
                 value: "alertas",
-                label: "Alertas",
+                label: "Avances y alertas",
               },
             ]}
             onChange={setHoja}
@@ -2502,16 +2858,29 @@ function App() {
         )}
         <div className="control-group">
           <span className="control-label">Nivel</span>
-          <Segmented value={nivel} options={nivelOpts} onChange={setNivel} />
+          {hoja === "alertas" ? (
+            <Segmented value={nivelAl} options={nivelOptsAlertas} onChange={setNivelAl} />
+          ) : (
+            <Segmented value={nivel} options={nivelOpts} onChange={setNivel} />
+          )}
         </div>
       </section>
       {hoja === "alertas" ? (
         <main className="app-main">
           <AlertasSheet
             entity={entity}
-            nivel={nivel}
-            establecimientos={establecimientos}
+            nivel={nivelAl}
+            porNivel={{
+              basica: CatData.getEstablecimientos(entity, "basica"),
+              media: CatData.getEstablecimientos(entity, "media"),
+            }}
             anio={anioVig}
+            onVerEstablecimiento={(ee, niv) => {
+              setEntity({ kind: "establecimiento", cod: ee.rbd, nom: ee.nom });
+              setNivel(niv);
+              setHoja("territorio");
+              window.scrollTo(0, 0);
+            }}
           />
         </main>
       ) : hoja === "territorio" ? (
diff --git a/30_procesamiento/33_generar_html.R b/30_procesamiento/33_generar_html.R
index 1d36693..b53436b 100644
--- a/30_procesamiento/33_generar_html.R
+++ b/30_procesamiento/33_generar_html.R
@@ -317,10 +317,11 @@ rbd_lst <- list(
   motivo      = df_rbd_ord$motivo_sin_categoria  # solo poblado en filas s/i (NA -> null)
 )
 
-# --- Alertas por establecimiento (#20, sesión 34) ---
+# --- Avances y alertas por establecimiento (#20, sesión 34; avances, sesión 36) ---
 # Una fila por rbd x nivel con fila en el año de corte (categoría o s/i); alerta
-# NA si no está en ninguna. Los cortes, el universo y las reglas están en
-# 10_utils/10_alertas.R (alertas_de_cortes()).
+# NA si no está en ninguna; avance NA si no tiene avance (excluyentes). Los
+# cortes, el universo y las reglas están en 10_utils/10_alertas.R
+# (alertas_de_cortes()).
 df_alertas <- alertas_de_cortes(df_rbd, df_slep)
 cortes <- sort(unique(df_alertas$anio))
 
@@ -335,7 +336,10 @@ alertas_lst <- list(
   tot          = I(as.integer(df_alertas$tot)),
   ev           = I(as.integer(df_alertas$ev)),
   interrupcion = I(df_alertas$interrupcion),
-  peldanos     = I(as.integer(df_alertas$peldanos))
+  peldanos     = I(as.integer(df_alertas$peldanos)),
+  prioridad    = I(df_alertas$prioridad),       # NA -> null: sin alerta
+  avance       = I(df_alertas$avance),          # NA -> null: sin avance
+  subida       = I(as.integer(df_alertas$subida))
 )
 
 # --- Matrícula por establecimiento × año × tipo de enseñanza ---
@@ -410,7 +414,14 @@ stopifnot(
     !anyDuplicated(df_alertas[, c("rbd", "nivel", "anio")]),
   "alertas: seg o tot mayores que ev" =
     all(df_alertas$seg <= df_alertas$ev & df_alertas$tot <= df_alertas$ev),
-  "alertas: filas no calzan con el bloque" = alertas_lst$rows == nrow(df_alertas)
+  "alertas: filas no calzan con el bloque" = alertas_lst$rows == nrow(df_alertas),
+  "alertas: avance fuera del dominio" =
+    all(is.na(df_alertas$avance) | df_alertas$avance %in%
+          c("salio_insuficiente", "ascenso_sostenido", "alto_sostenido")),
+  "alertas: alerta y avance en la misma fila" =
+    !any(!is.na(df_alertas$alerta) & !is.na(df_alertas$avance)),
+  "alertas: prioridad sin alerta o alerta sin prioridad" =
+    identical(is.na(df_alertas$prioridad), is.na(df_alertas$alerta))
 )
 
 
@@ -571,6 +582,8 @@ message(sprintf("  A\u00f1o matr\u00edcula: %d", meta$anio_matricula_vigente))
 message(sprintf("  Alertas:       %d filas, %d en alerta (cortes: %s)",
                 alertas_lst$rows, sum(!is.na(df_alertas$alerta)),
                 if (length(cortes) == 0) "ninguno" else paste(cortes, collapse = ", ")))
+message(sprintf("  Avances:       %d filas con avance",
+                sum(!is.na(df_alertas$avance))))
 message(sprintf("  Peso HTML:     %.0f KB", tamano_kb))
 message("")
 message(sprintf("33_generar_html.R: OK. Producto en %s, copia en docs/index.html",
diff --git a/30_procesamiento/33_motor_template.html b/30_procesamiento/33_motor_template.html
index 5ad022b..9ba8bae 100644
--- a/30_procesamiento/33_motor_template.html
+++ b/30_procesamiento/33_motor_template.html
@@ -927,19 +927,29 @@ code {
   background: var(--cream-200); border: 1px dashed var(--border-2); /* a3-P2 (G2) */
 }
 
-/* #20 (sesión 34): pestaña Alertas. Tarjetas que filtran la tabla; la tarjeta
-   de máxima gravedad va en rojo. Negrita solo en las cifras de las tarjetas,
-   el encabezado de la tabla y el año vigente de la trayectoria. */
-.alertas { margin: 22px 0 0; display: flex; flex-direction: column; gap: 20px; }
-.alertas .terr-narrativa-name { margin: 0; }
-.alertas-intro { margin: -8px 0 0; font-size: var(--fs-body); line-height: 1.55; color: var(--fg-1); max-width: 820px; }
+/* #20 (sesión 34) y sesión 36: pestaña Avances y alertas. Narrativa con datos
+   destacados, tarjetas de avances (borde y cifra azules) y de alertas por
+   prioridad (la crítica en rojo) que filtran la tabla. Negrita solo en las
+   cifras de las tarjetas, los títulos de grupo, el encabezado de la tabla y el
+   año vigente de la trayectoria. */
+.alertas { margin: 22px 0 0; display: flex; flex-direction: column; gap: 22px; }
+.alertas .terr-narrativa { margin: 0; }
+.alertas-grupo { display: flex; flex-direction: column; gap: 10px; }
+.alertas-grupo-tit { margin: 0; font-family: var(--font-display); font-size: var(--fs-h4); font-weight: var(--fw-bold); color: var(--plum); }
+.alertas-grupo-tit.is-avance { color: var(--ocean); }
+.alertas-cautela { margin: 0; font-size: var(--fs-caption); line-height: 1.5; color: var(--fg-2); }
+.alertas-enlace { display: block; padding: 0; border: 0; background: none; font: inherit; color: var(--ocean); text-align: left; cursor: pointer; text-decoration: underline; text-underline-offset: 3px; }
+.alertas-enlace:hover { color: var(--ocean-80); }
+.alertas-uso { background: var(--paper); border: 1px solid var(--border-1); border-radius: 8px; padding: 18px 20px; display: flex; flex-direction: column; gap: 10px; font-size: var(--fs-caption); line-height: 1.55; color: var(--fg-1); }
+.alertas-uso p, .alertas-uso ol { margin: 0; }
+.alertas-uso ol { padding-left: 22px; display: flex; flex-direction: column; gap: 4px; }
 .alertas-aviso {
   margin: 0; font-size: var(--fs-body); line-height: 1.55; color: var(--fg-1);
   padding: 12px 16px; background: var(--cream-50);
   border: 1px solid var(--border-1); border-left: 4px solid var(--coral);
   border-radius: var(--radius-3);
 }
-.alertas-cards { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 14px; }
+.alertas-cards { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 14px; }
 @media (max-width: 980px) { .alertas-cards { grid-template-columns: repeat(2, minmax(0, 1fr)); } }
 @media (max-width: 560px) { .alertas-cards { grid-template-columns: 1fr; } }
 .alertas-card {
@@ -955,16 +965,19 @@ code {
 .alertas-card-tit { font-size: var(--fs-caption); line-height: 1.3; font-weight: var(--fw-regular); }
 .alertas-card-desc { font-size: var(--fs-overline); line-height: 1.4; color: var(--fg-3); }
 .alertas-card.is-grave .alertas-card-desc { color: var(--cream); }
+.alertas-card.is-avance { border-color: var(--ocean); }
+.alertas-card.is-avance .alertas-card-n { color: var(--ocean); }
+.alertas-card-tit { font-weight: var(--fw-medium); }
 .alertas-barra { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 12px; }
-.alertas-resumen { margin: 0; font-size: var(--fs-caption); line-height: 1.5; color: var(--fg-1); max-width: 760px; }
-.alertas-estado { display: flex; align-items: center; gap: 10px; font-size: var(--fs-caption); color: var(--fg-2); }
+.alertas-estado { font-size: var(--fs-caption); color: var(--fg-2); }
+.alertas-acciones { display: flex; align-items: center; gap: 10px; }
 .alertas-vacia { margin: 0; font-size: var(--fs-body); color: var(--fg-3); }
 .alertas-mas { display: flex; justify-content: center; }
 .alertas-tabla-wrap {
   overflow-x: auto; background: var(--paper);
   border: 1px solid var(--border-1); border-radius: var(--radius-3);
 }
-.alertas-tabla { border-collapse: collapse; width: 100%; min-width: 860px; font-family: var(--font-body); }
+.alertas-tabla { border-collapse: collapse; width: 100%; min-width: 1040px; font-family: var(--font-body); }
 .alertas-tabla th, .alertas-tabla td {
   padding: 16px 14px; border-bottom: 1px solid var(--border-1);
   text-align: center; vertical-align: middle;
@@ -973,18 +986,23 @@ code {
 .alertas-tabla tbody tr:last-child th, .alertas-tabla tbody tr:last-child td { border-bottom: none; }
 .alertas-tabla thead th {
   background: var(--cream-200); font-weight: var(--fw-medium); color: var(--fg-1);
+  white-space: nowrap;
 }
-.alertas-tabla .is-ee { text-align: left; width: 28%; }
-.alertas-tabla .is-traj { text-align: left; width: 26%; }
-.alertas-tabla .is-num { width: 10%; }
+.alertas-tabla thead .is-grupo { padding-bottom: 6px; border-bottom: 1px solid var(--border-1); }
+.alertas-tabla thead tr + tr th { padding-top: 6px; }
+.alertas-tabla .is-ee { text-align: left; width: 30%; }
+.alertas-tabla .is-com, .alertas-tabla .is-niv { white-space: nowrap; }
+.alertas-tabla .is-com { text-align: left; }
+.alertas-tabla .is-tipo { text-align: left; width: 20%; }
+.alertas-tabla .is-traj { text-align: left; }
+.alertas-tabla .is-num { font-variant-numeric: tabular-nums; }
 .alertas-nom { display: block; }
 .alertas-sub { display: block; margin-top: 8px; font-size: var(--fs-caption); color: var(--fg-3); }
 .alertas-tag { display: inline-block; padding: 3px 9px; border-radius: var(--radius-full); font-size: var(--fs-overline); white-space: nowrap; }
-.alertas-tag.is-seguidas { background: #F7D4D9; color: #7A0A1B; }
-.alertas-tag.is-sincat { background: var(--paper); color: #7A0A1B; box-shadow: inset 0 0 0 1px var(--cat-insuf); }
-.alertas-tag.is-recaida { background: #FBE3D6; color: #7A2E10; }
-.alertas-tag.is-primer { background: #F4E9CC; color: #2E2230; }
-.alertas-tag.is-descenso { background: #D4E4F1; color: #00314F; }
+.alertas-tag.is-critica { background: var(--cat-insuf-cab); color: #FFFFFF; }
+.alertas-tag.is-alta { background: #F7D4D9; color: #7A0A1B; }
+.alertas-tag.is-seguimiento { background: #F4E9CC; color: #2E2230; }
+.alertas-tag.is-avance { background: var(--paper); color: #00314F; box-shadow: inset 0 0 0 1px var(--ocean); }
 /* La trayectoria de la tabla marca el año vigente solo con negrita (sin anillo ni color). */
 .alertas-tabla .traj { margin-top: 0; padding-top: 0; border-top: none; justify-content: flex-start; gap: 10px; }
 .alertas-tabla .traj-year-lbl { font-size: 13px; font-weight: var(--fw-regular); }
@@ -1228,7 +1246,10 @@ const CatData = function () {
       tot: AL.tot[i],
       ev: AL.ev[i],
       interrupcion: AL.interrupcion[i],
-      peldanos: AL.peldanos[i]
+      peldanos: AL.peldanos[i],
+      prioridad: AL.prioridad[i],
+      avance: AL.avance[i],
+      subida: AL.subida[i]
     });
   }
   function getAlerta(rbd, nivel, anio) {
@@ -2518,74 +2539,103 @@ function ComparativaSheet({
 }
 
 // ============================================================
-// Alertas (#20, sesión 34): establecimientos en las situaciones más críticas
+// Avances y alertas (#20, sesión 34; avances, prioridades y «Todos», sesión 36)
 // ============================================================
-// Las tarjetas filtran la tabla; un segundo clic, o «Quitar filtro», vuelve a
-// mostrar todas. Las reglas de cada alerta están en 10_utils/10_alertas.R.
+// Las reglas de cada alerta, su prioridad y cada avance están en
+// 10_utils/10_alertas.R; el motor solo los muestra. Las tarjetas filtran la
+// tabla; un segundo clic, o «Quitar filtro», vuelve a mostrar todas. En «Todos»
+// cada fila es un establecimiento en un nivel; el total de Insuficiente cuenta
+// establecimientos distintos y siempre va con su desglose por nivel (decisión
+// del titular del 2026-12-17, que acota el invariante de básica y media).
+const NIVEL_CORTO = {
+  basica: "Básica",
+  media: "Media"
+};
 const ALERTA_TIPOS = {
   seguidas: {
     etiqueta: "Insuficiente sostenido",
-    clase: "is-seguidas",
     orden: 1
   },
   sin_categoria: {
     etiqueta: "Sin categoría tras Insuficiente sostenido",
-    clase: "is-sincat",
     orden: 2
   },
   recaida: {
     etiqueta: "Recaída en Insuficiente",
-    clase: "is-recaida",
     orden: 3
   },
   primer_descenso: {
     etiqueta: "Primer descenso a Insuficiente",
-    clase: "is-primer",
     orden: 4
   },
   descenso_sostenido: {
     etiqueta: "Descenso sostenido",
-    clase: "is-descenso",
     orden: 5
   }
 };
-function alertaFiltros(anio) {
+const AVANCE_TIPOS = {
+  salio_insuficiente: {
+    etiqueta: "Salió de Insuficiente",
+    plural: "Salieron de Insuficiente",
+    orden: 1
+  },
+  ascenso_sostenido: {
+    etiqueta: "Ascenso sostenido",
+    plural: "Ascensos sostenidos",
+    orden: 2
+  },
+  alto_sostenido: {
+    etiqueta: "Alto sostenido",
+    plural: "Altos sostenidos",
+    orden: 3
+  }
+};
+const PRIORIDADES = {
+  critica: {
+    etiqueta: "Crítica",
+    titulo: "Prioridad crítica",
+    orden: 1
+  },
+  alta: {
+    etiqueta: "Alta",
+    titulo: "Prioridad alta",
+    orden: 2
+  },
+  seguimiento: {
+    etiqueta: "Seguimiento",
+    titulo: "Seguimiento",
+    orden: 3
+  }
+};
+function tarjetasAvance(anio) {
   return [{
-    id: "c4",
-    titulo: "Insuficiente en 4 o más evaluaciones seguidas",
-    desc: "Máxima gravedad: Insuficiente en " + anio + " después de tres o más evaluaciones seguidas en Insuficiente",
-    ok: f => f.al.alerta === "seguidas" && f.al.seg >= 4,
-    grave: true
+    id: "salio_insuficiente",
+    desc: "Insuficiente en la evaluación anterior y una categoría superior en " + anio,
+    ok: f => f.al.avance === "salio_insuficiente"
   }, {
-    id: "c3",
-    titulo: "Insuficiente en 3 o más evaluaciones seguidas",
-    desc: "Incluye la anterior",
-    ok: f => f.al.alerta === "seguidas" && f.al.seg >= 3
+    id: "ascenso_sostenido",
+    desc: "Dos subidas seguidas, o una de dos peldaños, hasta " + anio,
+    ok: f => f.al.avance === "ascenso_sostenido"
   }, {
-    id: "c2",
-    titulo: "Insuficiente en 2 o más evaluaciones seguidas",
-    desc: "Incluye las anteriores",
-    ok: f => f.al.alerta === "seguidas" && f.al.seg >= 2
-  }, {
-    id: "sc",
-    titulo: "Sin categoría en " + anio + " tras Insuficiente sostenido",
-    desc: "Sin categoría (por ejemplo, por baja matrícula) después de 2 o más evaluaciones seguidas en Insuficiente",
-    ok: f => f.al.alerta === "sin_categoria"
-  }, {
-    id: "rec",
-    titulo: "Recaída en Insuficiente",
-    desc: "Insuficiente en " + anio + " tras haber salido de esa categoría",
-    ok: f => f.al.alerta === "recaida"
+    id: "alto_sostenido",
+    desc: "Alto en " + anio + " y en la evaluación anterior",
+    ok: f => f.al.avance === "alto_sostenido"
+  }];
+}
+function tarjetasAlerta(anio) {
+  return [{
+    id: "critica",
+    desc: "4 o más evaluaciones seguidas en Insuficiente, o sin categoría en " + anio + " después de esa racha",
+    ok: f => f.al.prioridad === "critica",
+    grave: true
   }, {
-    id: "pri",
-    titulo: "Primer descenso a Insuficiente",
-    desc: "Insuficiente en " + anio + " por primera vez en la serie",
-    ok: f => f.al.alerta === "primer_descenso"
+    id: "alta",
+    desc: "2 o 3 evaluaciones seguidas en Insuficiente (o sin categoría después), o recaída tras haber salido",
+    ok: f => f.al.prioridad === "alta"
   }, {
-    id: "des",
-    titulo: "Descenso sostenido sin llegar a Insuficiente",
-    desc: "Dos bajas seguidas, o una de dos peldaños, hasta " + anio,
-    ok: f => f.al.alerta === "descenso_sostenido"
+    id: "seguimiento",
+    desc: "Primer descenso a Insuficiente, o descenso sostenido sin llegar a Insuficiente",
+    ok: f => f.al.prioridad === "seguimiento"
   }];
 }
 const PELDANOS_TXT = {
@@ -2602,14 +2652,77 @@ function alertaDetalle(al, anio) {
   if (al.alerta === "descenso_sostenido") return al.peldanos >= 2 ? "baja " + PELDANOS_TXT[al.peldanos] + " en " + anio : "segunda baja seguida en " + anio;
   return "";
 }
-// Filas visibles por tramo de la tabla de Alertas: una región o el país pueden
-// sumar cientos (pendiente #24, decisión del titular de la sesión 35).
+function avanceDetalle(al, vigente, anio) {
+  if (al.avance === "salio_insuficiente") return "sube a " + (CatData.CAT_LABELS[vigente] || vigente) + " en " + anio;
+  if (al.avance === "ascenso_sostenido") return al.subida >= 2 ? "sube " + PELDANOS_TXT[al.subida] + " en " + anio : "segunda subida seguida en " + anio;
+  if (al.avance === "alto_sostenido") return "Alto en " + anio + " y en la evaluación anterior";
+  return "";
+}
+// Una fila: etiqueta del tipo, detalle, prioridad y orden de la tabla.
+function filaAvanceAlerta(f, anio) {
+  if (f.al.avance) {
+    const t = AVANCE_TIPOS[f.al.avance];
+    return {
+      prio: "Avance",
+      prioClase: "is-avance",
+      tipo: t.etiqueta,
+      detalle: avanceDetalle(f.al, f.ee.vigente, anio),
+      orden: [0, t.orden, 0]
+    };
+  }
+  const p = PRIORIDADES[f.al.prioridad];
+  return {
+    prio: p.etiqueta,
+    prioClase: "is-" + f.al.prioridad,
+    tipo: ALERTA_TIPOS[f.al.alerta].etiqueta,
+    detalle: alertaDetalle(f.al, anio),
+    orden: [1, p.orden, ALERTA_TIPOS[f.al.alerta].orden]
+  };
+}
+const pl = (n, uno, varios) => n === 1 ? uno : varios;
+function listaY(partes) {
+  if (partes.length <= 1) return partes;
+  const out = [];
+  partes.forEach((p, i) => {
+    if (i > 0) out.push(i === partes.length - 1 ? " y " : ", ");
+    out.push(p);
+  });
+  return out;
+}
+// CSV de la tabla (todas las filas del filtro, no solo las visibles): separador
+// punto y coma y BOM, para que Excel en español lo abra con tildes.
+function descargarCsv(filas, anio, nomTerr) {
+  const cab = ["rbd", "establecimiento", "comuna", "nivel", "prioridad", "avance_o_alerta", "detalle", "seguidas_en_insuficiente", "total_en_insuficiente", "evaluaciones", "trayectoria"];
+  const q = v => {
+    const s = v == null ? "" : String(v);
+    return /[";\n]/.test(s) ? '"' + s.replace(/"/g, '""') + '"' : s;
+  };
+  const lineas = filas.map(f => {
+    const tr = f.ee.serie.slice().sort((a, b) => a.anio - b.anio).map(p => p.anio + ": " + (CatData.CATEGORIAS.includes(p.categoria) ? CatData.CAT_LABELS[p.categoria] : "sin categoría")).join(" | ");
+    return [f.ee.rbd, f.ee.nom, f.ee.nom_com || "", CatData.NIVELES[f.nivel], f.vis.prio, f.vis.tipo, f.vis.detalle, f.al.seg, f.al.tot, f.al.ev, tr].map(q).join(";");
+  });
+  const texto = "\uFEFF" + [cab.join(";")].concat(lineas).join("\r\n");
+  const slug = nomTerr.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/[^a-z0-9]+/g, "_").replace(/^_|_$/g, "");
+  const url = URL.createObjectURL(new Blob([texto], {
+    type: "text/csv;charset=utf-8"
+  }));
+  const a = document.createElement("a");
+  a.href = url;
+  a.download = "avances_y_alertas_" + slug + "_" + anio + ".csv";
+  document.body.appendChild(a);
+  a.click();
+  document.body.removeChild(a);
+  setTimeout(() => URL.revokeObjectURL(url), 1000);
+}
+// Filas visibles por tramo de la tabla: una región o el país pueden sumar
+// cientos (pendiente #24, decisión del titular de la sesión 35).
 const ALERTAS_PASO = 50;
 function AlertasSheet({
   entity,
   nivel,
-  establecimientos,
-  anio
+  porNivel,
+  anio,
+  onVerEstablecimiento
 }) {
   const [filtro, setFiltro] = React.useState(null);
   const [visibles, setVisibles] = React.useState(ALERTAS_PASO);
@@ -2620,8 +2733,8 @@ function AlertasSheet({
     setVisibles(ALERTAS_PASO);
   }, [entity, nivel, filtro]);
   const nomTerr = (entity.kind === "slep" ? "SLEP " : "") + entity.nom;
+  const titulo = "Avances y alertas en " + nomTerr;
   const sujeto = entity.kind === "establecimiento" ? "este establecimiento" : "este territorio";
-  const nivelLbl = CatData.NIVELES[nivel] || nivel;
   const desde = CatData.ANIO_ALERTAS_DESDE;
   if (desde == null || anio < desde) {
     const parciales = CatData.COBERTURA.filter(c => c.anio >= (desde || 0));
@@ -2629,101 +2742,281 @@ function AlertasSheet({
       className: "alertas"
     }, /*#__PURE__*/React.createElement("h2", {
       className: "terr-narrativa-name"
-    }, "Alertas en " + nomTerr), /*#__PURE__*/React.createElement("p", {
+    }, titulo), /*#__PURE__*/React.createElement("p", {
       className: "alertas-aviso",
       role: "note"
-    }, "Las alertas se calculan sobre la Categoría de Desempeño " + desde + ". En " + sujeto + " el año vigente es " + anio + ", así que todavía no hay alertas." + (parciales.length > 0 ? " Por ahora la categoría " + desde + " está incorporada solo para " + fmtSleps(parciales[0].nombres) + " y sus establecimientos." : "") + " Las alertas de " + sujeto + " aparecerán cuando se incorpore su base."));
+    }, "Los avances y las alertas se calculan sobre la Categoría de Desempeño " + desde + ". En " + sujeto + " el año vigente es " + anio + ", así que todavía no hay avances ni alertas." + (parciales.length > 0 ? " Por ahora la categoría " + desde + " está incorporada solo para " + fmtSleps(parciales[0].nombres) + " y sus establecimientos." : "") + " Los avances y las alertas de " + sujeto + " aparecerán cuando se incorpore su base."));
   }
-  const filas0 = establecimientos.map(ee => ({
-    ee,
-    al: CatData.getAlerta(ee.rbd, nivel, anio)
-  })).filter(f => f.al && f.al.alerta);
-  filas0.sort((a, b) => ALERTA_TIPOS[a.al.alerta].orden - ALERTA_TIPOS[b.al.alerta].orden || b.al.seg - a.al.seg || a.ee.nom.localeCompare(b.ee.nom, "es"));
-  // Denominadores del resumen: establecimientos con categoría en el año de corte.
-  const categorizados = establecimientos.filter(ee => CatData.CATEGORIAS.includes(ee.vigente));
-  const nCat = categorizados.length;
-  const nInsuf = categorizados.filter(ee => ee.vigente === "INSUFICIENTE").length;
-  const nAlguna = categorizados.filter(ee => {
-    const al = CatData.getAlerta(ee.rbd, nivel, anio);
-    return al && al.tot >= 1;
-  }).length;
-  const filtros = alertaFiltros(anio);
-  const activo = filtros.find(x => x.id === filtro) || null;
+  const niveles = nivel === "todos" ? ["basica", "media"] : [nivel];
+  // Filas: un establecimiento en un nivel, con su avance o su alerta.
+  const filas0 = [];
+  niveles.forEach(niv => {
+    porNivel[niv].forEach(ee => {
+      const al = CatData.getAlerta(ee.rbd, niv, anio);
+      if (al && (al.alerta || al.avance)) filas0.push({
+        ee,
+        al,
+        nivel: niv
+      });
+    });
+  });
+  filas0.forEach(f => {
+    f.vis = filaAvanceAlerta(f, anio);
+  });
+  filas0.sort((a, b) => a.vis.orden[0] - b.vis.orden[0] || a.vis.orden[1] - b.vis.orden[1] || a.vis.orden[2] - b.vis.orden[2] || b.al.seg - a.al.seg || a.ee.nom.localeCompare(b.ee.nom, "es") || a.nivel.localeCompare(b.nivel));
+
+  // Narrativa. Total: establecimientos distintos; desglose: por nivel.
+  const insufPorNivel = {};
+  const catPorNivel = {};
+  niveles.forEach(niv => {
+    const cat = porNivel[niv].filter(ee => CatData.CATEGORIAS.includes(ee.vigente));
+    catPorNivel[niv] = cat;
+    insufPorNivel[niv] = cat.filter(ee => ee.vigente === "INSUFICIENTE");
+  });
+  const distintos = listas => {
+    const m = new Map();
+    listas.forEach(l => l.forEach(ee => m.set(ee.rbd, ee)));
+    return Array.from(m.values());
+  };
+  const insuf = distintos(niveles.map(n => insufPorNivel[n]));
+  const nCat = distintos(niveles.map(n => catPorNivel[n])).length;
+  const nInsuf = insuf.length;
+  const enDos = niveles.length === 2 ? insufPorNivel.basica.filter(ee => insufPorNivel.media.some(x => x.rbd === ee.rbd)).length : 0;
+  // Cambio respecto de la evaluación anterior de cada nivel (filas establecimiento y nivel).
+  const cambio = {
+    antes: 0,
+    siguen: 0,
+    salieron: 0,
+    sinCat: 0,
+    sinFila: 0,
+    entraron: 0,
+    rbds: new Set()
+  };
+  const previos = new Set();
+  niveles.forEach(niv => {
+    const anios = CatData.aniosDe(entity, niv).filter(y => y < anio);
+    if (anios.length === 0) return;
+    const prev = anios[anios.length - 1];
+    previos.add(prev);
+    porNivel[niv].forEach(ee => {
+      const p = ee.serie.find(s => s.anio === prev);
+      const antes = p && p.categoria === "INSUFICIENTE";
+      const ahora = ee.vigente;
+      if (antes || ahora === "INSUFICIENTE") cambio.rbds.add(ee.rbd);
+      if (antes) {
+        cambio.antes++;
+        if (ahora === "INSUFICIENTE") cambio.siguen++;else if (CatData.CATEGORIAS.includes(ahora)) cambio.salieron++;else if (ahora === "s/i") cambio.sinCat++;else cambio.sinFila++;
+      } else if (ahora === "INSUFICIENTE") cambio.entraron++;
+    });
+  });
+  // Sin categoría en el año vigente (baja matrícula o falta de información):
+  // quedan fuera del total y se muestran como grupo (lente de equidad).
+  const conCat = new Set(distintos(niveles.map(n => porNivel[n].filter(ee => CatData.CATEGORIAS.includes(ee.vigente)))).map(ee => ee.rbd));
+  const sinCat = distintos(niveles.map(n => porNivel[n].filter(ee => ee.vigente === "s/i"))).filter(ee => !conCat.has(ee.rbd));
+  const motivosSinCat = new Set();
+  niveles.forEach(n => porNivel[n].forEach(ee => {
+    if (ee.vigente !== "s/i" || conCat.has(ee.rbd)) return;
+    const p = ee.serie.find(x => x.anio === anio);
+    if (p && p.motivo) motivosSinCat.add(CatData.MOTIVOS[p.motivo] || p.motivo);
+  }));
+  const nivelTxt = niveles.length === 1 ? " en " + CatData.NIVELES[niveles[0]] : "";
+  const cambioDistintos = cambio.rbds.size;
+  let kk = 0;
+  const b = txt => /*#__PURE__*/React.createElement("span", {
+    key: "b" + kk++,
+    className: "dato-destacado"
+  }, txt);
+  const frases = [];
+  if (entity.kind === "establecimiento") {
+    frases.push(nCat === 0 ? ["En ", b(anio), ", este establecimiento no tiene categoría" + nivelTxt + "."] : nInsuf === 0 ? ["En ", b(anio), ", este establecimiento no está en Insuficiente" + nivelTxt + "."] : ["En ", b(anio), ", este establecimiento está en Insuficiente en " + listaY(niveles.filter(n => insufPorNivel[n].length > 0).map(n => CatData.NIVELES[n])).join("") + "."]);
+  } else {
+    const donde = " de " + nomTerr + nivelTxt;
+    if (nCat === 0) {
+      frases.push(["En ", b(anio), ", ningún establecimiento" + donde + " tiene categoría."]);
+    } else if (nInsuf === 0) {
+      frases.push(nCat === 1 ? ["En ", b(anio), ", el único establecimiento categorizado" + donde + " no está en Insuficiente."] : ["En ", b(anio), ", ninguno de los ", b(fmtInt(nCat)), " establecimientos categorizados" + donde + " está en Insuficiente."]);
+    } else {
+      const desg = niveles.length === 2 && insufPorNivel.basica.length > 0 && insufPorNivel.media.length > 0 ? [": ", b(fmtInt(insufPorNivel.basica.length)), " en Educación Básica y ", b(fmtInt(insufPorNivel.media.length)), " en Educación Media", ...(enDos > 0 ? [" (", b(fmtInt(enDos)), pl(enDos, " está en los dos niveles)", " están en los dos niveles)")] : [])] : niveles.length === 2 ? [pl(nInsuf, ", en ", ", todos en ") + CatData.NIVELES[insufPorNivel.basica.length > 0 ? "basica" : "media"]] : [];
+      frases.push(nCat === 1 ? ["En ", b(anio), ", el único establecimiento categorizado" + donde + " está en Insuficiente", ...desg, "."] : ["En ", b(anio), ", ", b(fmtInt(nInsuf)), " de los ", b(fmtInt(nCat)), " establecimientos categorizados" + donde + pl(nInsuf, " está", " están") + " en Insuficiente", ...desg, "."]);
+    }
+    if (previos.size > 0 && nCat > 0) {
+      const prevs = Array.from(previos);
+      const enPrev = prevs.length === 1 ? "En " + prevs[0] : "En la evaluación anterior";
+      // En «Todos» el cambio cuenta cada nivel por separado; se dice cuando eso
+      // difiere de contar establecimientos distintos.
+      const porNivelTxt = niveles.length === 2 && cambio.antes + cambio.entraron > cambioDistintos ? " (cada nivel por separado)" : "";
+      const partes = [];
+      if (cambio.siguen > 0) partes.push([b(fmtInt(cambio.siguen)), pl(cambio.siguen, " sigue", " siguen") + " en Insuficiente"]);
+      if (cambio.salieron > 0) partes.push([b(fmtInt(cambio.salieron)), pl(cambio.salieron, " salió", " salieron") + " a una categoría superior"]);
+      if (cambio.sinCat > 0) partes.push([b(fmtInt(cambio.sinCat)), pl(cambio.sinCat, " quedó", " quedaron") + " sin categoría"]);
+      if (cambio.sinFila > 0) partes.push([b(fmtInt(cambio.sinFila)), pl(cambio.sinFila, " ya no tiene", " ya no tienen") + " registro en " + anio]);
+      const entr = cambio.entraron > 0 ? [pl(cambio.entraron, "entró ", "entraron "), b(fmtInt(cambio.entraron))] : null;
+      const salto = prevs.length === 1 && anio - prevs[0] > 1 ? " Son otras cohortes, y entre " + prevs[0] + " y " + anio + " no hubo categorización." : " Son otras cohortes.";
+      frases.push(cambio.antes === 0 ? [enPrev + " no había establecimientos en Insuficiente" + porNivelTxt, ...(entr ? ["; ", ...entr] : []), "." + salto] : [enPrev + pl(cambio.antes, " era ", " eran "), b(fmtInt(cambio.antes)), porNivelTxt + ": ", ...listaY(partes.map((p, i) => /*#__PURE__*/React.createElement(React.Fragment, {
+        key: "p" + i
+      }, p))), ...(entr ? ["; además ", ...entr] : []), "." + salto]);
+    }
+    if (nInsuf > 0 && entity.kind !== "comuna") {
+      const porCom = new Map();
+      insuf.forEach(ee => {
+        const c = ee.nom_com || "sin comuna";
+        porCom.set(c, (porCom.get(c) || 0) + 1);
+      });
+      const coms = Array.from(porCom.entries()).sort((x, y) => y[1] - x[1] || x[0].localeCompare(y[0], "es"));
+      if (coms.length === 1) {
+        frases.push(nInsuf === 1 ? ["Está en " + coms[0][0] + "."] : [pl(nInsuf, "", "Los "), b(fmtInt(nInsuf)), " están en " + coms[0][0] + "."]);
+      } else {
+        const MAX_COM = 5;
+        const vis = coms.slice(0, MAX_COM).map((c, i) => /*#__PURE__*/React.createElement(React.Fragment, {
+          key: "c" + i
+        }, c[0] + " ", b(fmtInt(c[1]))));
+        const resto = coms.length - MAX_COM;
+        frases.push(["Por comuna: ", ...(resto > 0 ? vis.flatMap((v, i) => i === 0 ? [v] : [", ", v]).concat([" y " + fmtInt(resto) + pl(resto, " comuna más", " comunas más")]) : listaY(vis)), "."]);
+      }
+    }
+    if (sinCat.length > 0) {
+      const mot = Array.from(motivosSinCat).map(m => m.toLowerCase());
+      frases.push(["Además, ", b(fmtInt(sinCat.length)), pl(sinCat.length, " establecimiento no tiene", " establecimientos no tienen") + " categoría en " + anio + (niveles.length === 2 ? " en ningún nivel" : "") + (mot.length > 0 ? " (" + listaY(mot).join("") + ")" : "") + pl(sinCat.length, ": queda fuera del total. Revísalo aparte: no tener categoría no significa que esté bien.", ": quedan fuera del total. Revísalos aparte: no tener categoría no significa que estén bien.")]);
+    }
+  }
+  const tAv = tarjetasAvance(anio);
+  const tAl = tarjetasAlerta(anio);
+  const rbdsCon = ok => new Set(filas0.filter(ok).map(f => f.ee.rbd)).size;
+  const nConAvance = rbdsCon(f => !!f.al.avance);
+  const nConAlerta = rbdsCon(f => !!f.al.alerta);
+  const activo = tAv.concat(tAl).find(x => x.id === filtro) || null;
   const filas = activo ? filas0.filter(activo.ok) : filas0;
   const filasVis = filas.slice(0, visibles);
   const quedan = filas.length - filasVis.length;
-  return /*#__PURE__*/React.createElement("div", {
-    className: "alertas"
-  }, /*#__PURE__*/React.createElement("h2", {
-    className: "terr-narrativa-name"
-  }, "Alertas en " + nomTerr), /*#__PURE__*/React.createElement("p", {
-    className: "alertas-intro"
-  }, "Establecimientos en las situaciones más críticas según su trayectoria de Categoría de Desempeño en " + nivelLbl + ", al año vigente " + anio + ". Elige una tarjeta para filtrar la tabla."), /*#__PURE__*/React.createElement("div", {
-    className: "alertas-cards",
-    role: "group",
-    "aria-label": "Filtrar la tabla por alerta"
-  }, filtros.map(x => {
+  const nEE = l => new Set(l.map(f => f.ee.rbd)).size;
+  const unidad = l => nEE(l) === l.length ? pl(l.length, "establecimiento", "establecimientos") : pl(l.length, "fila", "filas") + " (" + fmtInt(nEE(l)) + pl(nEE(l), " establecimiento)", " establecimientos)");
+  const tarjeta = (x, esAvance) => {
     const n = filas0.filter(x.ok).length;
     const on = x.id === filtro;
+    const tit = esAvance ? pl(n, AVANCE_TIPOS[x.id].etiqueta, AVANCE_TIPOS[x.id].plural) : PRIORIDADES[x.id].titulo;
     return /*#__PURE__*/React.createElement("button", {
       key: x.id,
-      className: "alertas-card" + (x.grave ? " is-grave" : "") + (on ? " is-active" : ""),
+      className: "alertas-card" + (esAvance ? " is-avance" : "") + (x.grave ? " is-grave" : "") + (on ? " is-active" : ""),
       "aria-pressed": on,
       onClick: () => setFiltro(on ? null : x.id)
     }, /*#__PURE__*/React.createElement("span", {
       className: "alertas-card-n"
     }, fmtInt(n)), /*#__PURE__*/React.createElement("span", {
       className: "alertas-card-tit"
-    }, x.titulo), /*#__PURE__*/React.createElement("span", {
+    }, tit), /*#__PURE__*/React.createElement("span", {
       className: "alertas-card-desc"
     }, x.desc));
-  })), /*#__PURE__*/React.createElement("div", {
+  };
+  const rango = niveles.length === 1 ? " " + fmtRangoAnios(CatData.aniosDe(entity, niveles[0])) : "";
+  return /*#__PURE__*/React.createElement("div", {
+    className: "alertas"
+  }, /*#__PURE__*/React.createElement("div", {
+    className: "terr-narrativa alertas-narrativa"
+  }, /*#__PURE__*/React.createElement("h2", {
+    className: "terr-narrativa-name"
+  }, titulo), /*#__PURE__*/React.createElement("p", {
+    className: "terr-narrativa-p"
+  }, "Esta lista sirve para orientar el apoyo y reconocer lo que mejoró. La categoría es un punto de partida para la comunidad, no por sí sola una sanción."), frases.map((f, i) => /*#__PURE__*/React.createElement("p", {
+    key: i,
+    className: "terr-narrativa-p"
+  }, f)), filas0.length > 0 && entity.kind !== "establecimiento" && /*#__PURE__*/React.createElement("p", {
+    className: "terr-narrativa-p"
+  }, nConAvance === 0 ? "Ningún establecimiento tiene un avance y " : [b(fmtInt(nConAvance)), pl(nConAvance, " establecimiento tiene un avance y ", " establecimientos tienen un avance y ")], nConAlerta === 0 ? "ninguno tiene una alerta" : [b(fmtInt(nConAlerta)), pl(nConAlerta, " tiene una alerta", " tienen una alerta")], ". Elige una tarjeta para filtrar la tabla.")), /*#__PURE__*/React.createElement("div", {
+    className: "alertas-grupo"
+  }, /*#__PURE__*/React.createElement("h3", {
+    className: "alertas-grupo-tit is-avance"
+  }, "Avances"), /*#__PURE__*/React.createElement("div", {
+    className: "alertas-cards",
+    role: "group",
+    "aria-label": "Filtrar la tabla por avance"
+  }, tAv.map(x => tarjeta(x, true))), /*#__PURE__*/React.createElement("p", {
+    className: "alertas-cautela"
+  }, "Un avance que se apoya en una sola evaluación puede ser una variación puntual: conviene confirmarlo en la próxima categorización.")), /*#__PURE__*/React.createElement("div", {
+    className: "alertas-grupo"
+  }, /*#__PURE__*/React.createElement("h3", {
+    className: "alertas-grupo-tit"
+  }, "Alertas"), /*#__PURE__*/React.createElement("div", {
+    className: "alertas-cards",
+    role: "group",
+    "aria-label": "Filtrar la tabla por alerta"
+  }, tAl.map(x => tarjeta(x, false)))), /*#__PURE__*/React.createElement("div", {
     className: "alertas-barra"
-  }, /*#__PURE__*/React.createElement("p", {
-    className: "alertas-resumen"
-  }, nCat === 0 ? (entity.kind === "establecimiento" ? "Este establecimiento no tiene categoría en " : "Ningún establecimiento de este territorio tiene categoría en ") + anio + " en " + nivelLbl + "." : fmtInt(nInsuf) + " de " + fmtInt(nCat) + " establecimientos categorizados en " + anio + " (" + fmtPct1(nInsuf / nCat) + ") están en Insuficiente, y " + fmtInt(nAlguna) + " de " + fmtInt(nCat) + " (" + fmtPct1(nAlguna / nCat) + ") tuvieron al menos una categoría Insuficiente en su trayectoria."), /*#__PURE__*/React.createElement("div", {
-    className: "alertas-estado"
   }, /*#__PURE__*/React.createElement("span", {
+    className: "alertas-estado",
     role: "status"
-  }, filas0.length === 0 ? "" : quedan > 0 ? "Mostrando " + fmtInt(filasVis.length) + " de " + fmtInt(filas.length) + (activo ? " en esta alerta (" + fmtInt(filas0.length) + " en alerta)" : " en alerta") : activo ? "Mostrando " + fmtInt(filas.length) + " de " + fmtInt(filas0.length) + " en alerta" : "Mostrando " + (filas0.length === 1 ? "el único establecimiento" : "los " + fmtInt(filas0.length) + " establecimientos") + " en alerta"), activo && /*#__PURE__*/React.createElement("button", {
+  }, filas0.length === 0 ? "" : quedan > 0 || activo ? "Mostrando " + fmtInt(filasVis.length) + " de " + fmtInt(filas.length) + " " + unidad(filas) + (activo ? " de esta tarjeta" : " con avance o alerta, avances primero") : filas0.length === 1 ? "Mostrando el único establecimiento con avance o alerta" : "Mostrando " + (nEE(filas0) === filas0.length ? "los " : "las ") + fmtInt(filas0.length) + " " + unidad(filas0) + " con avance o alerta, avances primero"), /*#__PURE__*/React.createElement("div", {
+    className: "alertas-acciones"
+  }, activo && /*#__PURE__*/React.createElement("button", {
     className: "cmp-clear-btn",
     onClick: () => setFiltro(null)
-  }, "Quitar filtro"))), filas.length === 0 ? /*#__PURE__*/React.createElement("p", {
+  }, "Quitar filtro"), filas.length > 0 && /*#__PURE__*/React.createElement("button", {
+    className: "cmp-clear-btn",
+    onClick: () => descargarCsv(filas, anio, nomTerr)
+  }, "Descargar lista (CSV)"))), filas.length === 0 ? /*#__PURE__*/React.createElement("p", {
     className: "alertas-vacia"
-  }, entity.kind === "establecimiento" ? "Este establecimiento no está en " + (activo ? "esta alerta" : "alerta en " + anio) + " en este nivel." : activo ? "Ningún establecimiento de este territorio y nivel está en esta alerta." : "Ningún establecimiento de este territorio y nivel está en alerta en " + anio + ".") : /*#__PURE__*/React.createElement("div", {
+  }, entity.kind === "establecimiento" ? "Este establecimiento no tiene " + (activo ? "esta tarjeta" : "un avance ni una alerta en " + anio) + nivelTxt + "." : activo ? "Ningún establecimiento de este territorio" + nivelTxt + " está en esta tarjeta." : "Ningún establecimiento de este territorio" + nivelTxt + " tiene un avance o una alerta en " + anio + ".") : /*#__PURE__*/React.createElement("div", {
     className: "alertas-tabla-wrap"
   }, /*#__PURE__*/React.createElement("table", {
     className: "alertas-tabla"
   }, /*#__PURE__*/React.createElement("caption", {
     className: "alertas-sr"
-  }, "Establecimientos en alerta en " + nomTerr + ", " + nivelLbl + ", año vigente " + anio), /*#__PURE__*/React.createElement("thead", null, /*#__PURE__*/React.createElement("tr", null, /*#__PURE__*/React.createElement("th", {
+  }, "Establecimientos con avance o alerta en " + nomTerr + (nivelTxt || ", todos los niveles") + ", año vigente " + anio), /*#__PURE__*/React.createElement("thead", null, /*#__PURE__*/React.createElement("tr", null, /*#__PURE__*/React.createElement("th", {
     scope: "col",
+    rowSpan: 2,
     className: "is-ee"
   }, "Establecimiento"), /*#__PURE__*/React.createElement("th", {
-    scope: "col"
-  }, "Alerta"), /*#__PURE__*/React.createElement("th", {
     scope: "col",
+    rowSpan: 2,
+    className: "is-com"
+  }, "Comuna"), /*#__PURE__*/React.createElement("th", {
+    scope: "col",
+    rowSpan: 2
+  }, "Nivel"), /*#__PURE__*/React.createElement("th", {
+    scope: "col",
+    rowSpan: 2
+  }, "Prioridad"), /*#__PURE__*/React.createElement("th", {
+    scope: "col",
+    rowSpan: 2,
+    className: "is-tipo"
+  }, "Avance o alerta"), /*#__PURE__*/React.createElement("th", {
+    scope: "col",
+    rowSpan: 2,
     className: "is-traj"
-  }, "Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity, nivel))), /*#__PURE__*/React.createElement("th", {
+  }, "Trayectoria" + rango), /*#__PURE__*/React.createElement("th", {
+    scope: "colgroup",
+    colSpan: 2,
+    className: "is-grupo"
+  }, "Evaluaciones en Insuficiente")), /*#__PURE__*/React.createElement("tr", null, /*#__PURE__*/React.createElement("th", {
     scope: "col",
     className: "is-num"
-  }, "Seguidas en Insuficiente"), /*#__PURE__*/React.createElement("th", {
+  }, "Seguidas"), /*#__PURE__*/React.createElement("th", {
     scope: "col",
     className: "is-num"
-  }, "Total en Insuficiente"))), /*#__PURE__*/React.createElement("tbody", null, filasVis.map(f => /*#__PURE__*/React.createElement("tr", {
-    key: f.ee.rbd
+  }, "Total"))), /*#__PURE__*/React.createElement("tbody", null, filasVis.map(f => /*#__PURE__*/React.createElement("tr", {
+    key: f.ee.rbd + "|" + f.nivel
   }, /*#__PURE__*/React.createElement("th", {
     scope: "row",
     className: "is-ee"
-  }, /*#__PURE__*/React.createElement("span", {
+  }, onVerEstablecimiento ? /*#__PURE__*/React.createElement("button", {
+    className: "alertas-nom alertas-enlace",
+    onClick: () => onVerEstablecimiento(f.ee, f.nivel)
+  }, f.ee.nom) : /*#__PURE__*/React.createElement("span", {
     className: "alertas-nom"
   }, f.ee.nom), /*#__PURE__*/React.createElement("span", {
     className: "alertas-sub"
-  }, (f.ee.nom_com ? f.ee.nom_com + ", " : "") + "RBD " + f.ee.rbd)), /*#__PURE__*/React.createElement("td", null, /*#__PURE__*/React.createElement("span", {
-    className: "alertas-tag " + ALERTA_TIPOS[f.al.alerta].clase
-  }, ALERTA_TIPOS[f.al.alerta].etiqueta), /*#__PURE__*/React.createElement("span", {
+  }, "RBD " + f.ee.rbd)), /*#__PURE__*/React.createElement("td", {
+    className: "is-com"
+  }, f.ee.nom_com || "—"), /*#__PURE__*/React.createElement("td", {
+    className: "is-niv"
+  }, NIVEL_CORTO[f.nivel]), /*#__PURE__*/React.createElement("td", null, /*#__PURE__*/React.createElement("span", {
+    className: "alertas-tag " + f.vis.prioClase
+  }, f.vis.prio)), /*#__PURE__*/React.createElement("td", {
+    className: "is-tipo"
+  }, /*#__PURE__*/React.createElement("span", {
+    className: "alertas-nom"
+  }, f.vis.tipo), /*#__PURE__*/React.createElement("span", {
     className: "alertas-sub"
-  }, alertaDetalle(f.al, anio))), /*#__PURE__*/React.createElement("td", {
+  }, f.vis.detalle)), /*#__PURE__*/React.createElement("td", {
     className: "is-traj"
   }, /*#__PURE__*/React.createElement(Trayectoria, {
     serie: f.ee.serie,
@@ -2732,14 +3025,20 @@ function AlertasSheet({
     className: "alertas-sr"
   }, f.ee.serie.slice().sort((a, b) => a.anio - b.anio).map(p => p.anio + ": " + (CatData.CATEGORIAS.includes(p.categoria) ? CatData.CAT_LABELS[p.categoria] : "sin categoría")).join("; "))), /*#__PURE__*/React.createElement("td", {
     className: "is-num"
-  }, f.al.seg + " de " + f.al.ev), /*#__PURE__*/React.createElement("td", {
+  }, f.al.seg), /*#__PURE__*/React.createElement("td", {
     className: "is-num"
-  }, f.al.tot + " de " + f.al.ev)))))), quedan > 0 && /*#__PURE__*/React.createElement("div", {
+  }, f.al.tot)))))), quedan > 0 && /*#__PURE__*/React.createElement("div", {
     className: "alertas-mas"
   }, /*#__PURE__*/React.createElement("button", {
     className: "cmp-clear-btn",
     onClick: () => setVisibles(visibles + ALERTAS_PASO)
-  }, "Mostrar " + fmtInt(Math.min(ALERTAS_PASO, quedan)) + " más")), /*#__PURE__*/React.createElement("div", {
+  }, "Mostrar " + fmtInt(Math.min(ALERTAS_PASO, quedan)) + " más")), /*#__PURE__*/React.createElement("section", {
+    className: "alertas-uso",
+    "aria-labelledby": "alertas-uso-tit"
+  }, /*#__PURE__*/React.createElement("h3", {
+    id: "alertas-uso-tit",
+    className: "alertas-grupo-tit"
+  }, "Cómo usar esta lista"), /*#__PURE__*/React.createElement("p", null, "Sigue los cuatro pasos del Modelo de uso de datos para el mejoramiento escolar de la Agencia de Calidad de la Educación (2021):"), /*#__PURE__*/React.createElement("ol", null, /*#__PURE__*/React.createElement("li", null, "Definir el problema: elegir un establecimiento o un grupo de la lista y formular la pregunta del equipo, por ejemplo, qué explica una racha en Insuficiente."), /*#__PURE__*/React.createElement("li", null, "Seleccionar datos válidos y relevantes: sumar los Estándares de Aprendizaje, los Indicadores de Desarrollo Personal y Social, la asistencia y el informe de la visita de la Agencia."), /*#__PURE__*/React.createElement("li", null, "Analizar e interpretar las causas en equipo, junto con el establecimiento."), /*#__PURE__*/React.createElement("li", null, "Decidir y planificar acciones con seguimiento. La lista es un insumo del diagnóstico del PME y de la planificación del Servicio, no un veredicto.")), /*#__PURE__*/React.createElement("p", null, "Cautelas de lectura: la categoría ya considera el contexto de los estudiantes, así que no es un ranking ni se vuelve a comparar por grupo socioeconómico. Cuatro evaluaciones seguidas en Insuficiente activan consecuencias legales (Ley 20.529), y la prioridad crítica marca ese umbral. El motor cuenta 2019 y " + anio + " como evaluaciones seguidas, aunque entre ellas no hubo categorización.")), /*#__PURE__*/React.createElement("div", {
     className: "alertas-notas"
   }, /*#__PURE__*/React.createElement("p", null, "Altura y color de la marca: ", /*#__PURE__*/React.createElement("span", {
     style: {
@@ -2757,7 +3056,7 @@ function AlertasSheet({
     style: {
       color: "var(--cat-alto-cab)"
     }
-  }, "Alto"), ". Una marca gris es un año sin categoría."), /*#__PURE__*/React.createElement("p", null, "Seguidas: evaluaciones consecutivas en Insuficiente que terminan en la última evaluación con categoría (" + anio + ", salvo en la alerta «sin categoría tras Insuficiente sostenido»). Un año sin categoría dentro de la racha (por baja matrícula, por falta de información o sin registro) la marca «con interrupción» y conserva su gravedad. Total: evaluaciones en Insuficiente de la serie. Entre 2020 y 2025 no hubo categorización, así que 2019 y " + anio + " son evaluaciones seguidas.")));
+  }, "Alto"), ". Una marca gris es un año sin categoría."), /*#__PURE__*/React.createElement("p", null, "Seguidas: evaluaciones consecutivas en Insuficiente que terminan en la última evaluación con categoría (" + anio + ", salvo en la alerta «sin categoría tras Insuficiente sostenido»). Un año sin categoría dentro de la racha (por baja matrícula, por falta de información o sin registro) la marca «con interrupción» y conserva su gravedad. Total: evaluaciones en Insuficiente de la serie. Entre 2020 y 2025 no hubo categorización, así que 2019 y " + anio + " son evaluaciones seguidas."), /*#__PURE__*/React.createElement("p", null, "Evaluación anterior: la última categoría antes de " + anio + "; los años sin categoría se saltan. En «Todos» solo hay conteos de establecimientos, nunca distribuciones, porcentajes ni matrícula: cada fila de la tabla es un establecimiento en un nivel (así cuentan también las tarjetas y el cambio), y el total en Insuficiente cuenta establecimientos distintos y va siempre con su desglose por nivel.")));
 }
 
 // ============================================================
@@ -2824,9 +3123,9 @@ function NotasMetodologicas() {
     className: "note"
   }, /*#__PURE__*/React.createElement("h4", null, "Categoría vigente"), /*#__PURE__*/React.createElement("p", null, "La categoría que se muestra para cada establecimiento es la del", /*#__PURE__*/React.createElement("b", null, " año vigente del territorio consultado"), " (", textoVigencia, "). La trayectoria histórica a la derecha de cada fila muestra la categoría año a año."), /*#__PURE__*/React.createElement("p", null, "Los establecimientos ", /*#__PURE__*/React.createElement("b", null, "sin categoría en el año vigente"), " (por ejemplo, los que no rindieron las evaluaciones requeridas ese año) se reportan aparte y", " ", /*#__PURE__*/React.createElement("b", null, "no entran en el denominador"), " de la distribución. Por eso cada territorio informa, junto a su total categorizado, el número de establecimientos sin categoría vigente.")), /*#__PURE__*/React.createElement("div", {
     className: "note"
-  }, /*#__PURE__*/React.createElement("h4", null, "Alertas"), /*#__PURE__*/React.createElement("p", null, "La pestaña ", /*#__PURE__*/React.createElement("b", null, "Alertas"), " reúne a los establecimientos en las situaciones más críticas según su trayectoria: Insuficiente en ", /*#__PURE__*/React.createElement("b", null, "2 o más evaluaciones seguidas"), " ", "(con tarjetas para 3 y para 4 o más), sin categoría en el año vigente tras 2 o más evaluaciones seguidas en Insuficiente, recaída en Insuficiente, primer descenso a Insuficiente y descenso sostenido sin llegar a Insuficiente. Cada establecimiento entra en una sola alerta por nivel."), /*#__PURE__*/React.createElement("p", null, "Las evaluaciones se cuentan sobre la serie del establecimiento. Como entre 2020 y 2025 no hubo categorización, ", /*#__PURE__*/React.createElement("b", null, "2019 y 2026 son evaluaciones seguidas"), ". Un año sin categoría dentro de una racha de Insuficiente no la corta: la marca", " ", /*#__PURE__*/React.createElement("b", null, "con interrupción"), " y conserva su gravedad. Las alertas se calculan desde la Categoría de Desempeño ", CatData.ANIO_ALERTAS_DESDE, "; en los territorios con un año vigente anterior se muestra un aviso.")), /*#__PURE__*/React.createElement("div", {
+  }, /*#__PURE__*/React.createElement("h4", null, "Avances y alertas"), /*#__PURE__*/React.createElement("p", null, "La pestaña ", /*#__PURE__*/React.createElement("b", null, "Avances y alertas"), " muestra primero a los establecimientos que mejoraron y luego a los que están en las situaciones más críticas, según su trayectoria. Los ", /*#__PURE__*/React.createElement("b", null, "avances"), " son tres: salió de Insuficiente, ascenso sostenido (dos subidas seguidas, o una de dos peldaños) y Alto sostenido. Las ", /*#__PURE__*/React.createElement("b", null, "alertas"), " ", "se agrupan por prioridad: ", /*#__PURE__*/React.createElement("b", null, "crítica"), " (Insuficiente en 4 o más evaluaciones seguidas, o sin categoría en el año vigente después de esa racha), ", /*#__PURE__*/React.createElement("b", null, "alta"), " (2 o 3 seguidas, también sin categoría después, o recaída en Insuficiente) y", " ", /*#__PURE__*/React.createElement("b", null, "seguimiento"), " (primer descenso a Insuficiente, o descenso sostenido sin llegar a Insuficiente). Cada establecimiento tiene a lo más un avance o una alerta por nivel."), /*#__PURE__*/React.createElement("p", null, "Las evaluaciones se cuentan sobre la serie del establecimiento. Como entre 2020 y 2025 no hubo categorización, ", /*#__PURE__*/React.createElement("b", null, "2019 y 2026 son evaluaciones seguidas"), ". Un año sin categoría dentro de una racha de Insuficiente no la corta: la marca", " ", /*#__PURE__*/React.createElement("b", null, "con interrupción"), " y conserva su gravedad. Las alertas se calculan desde la Categoría de Desempeño ", CatData.ANIO_ALERTAS_DESDE, "; en los territorios con un año vigente anterior se muestra un aviso."), /*#__PURE__*/React.createElement("p", null, "La opción ", /*#__PURE__*/React.createElement("b", null, "Todos"), " del nivel existe solo en esta pestaña y muestra solo conteos de establecimientos, nunca distribuciones, porcentajes ni matrícula; su total en Insuficiente cuenta establecimientos distintos y va siempre con su desglose por nivel.")), /*#__PURE__*/React.createElement("div", {
     className: "note"
-  }, /*#__PURE__*/React.createElement("h4", null, "Cobertura temporal"), /*#__PURE__*/React.createElement("p", null, "La serie cubre ", /*#__PURE__*/React.createElement("b", null, fmtRangoAnios(CatData.YEARS)), ". La Categoría de Desempeño en enseñanza básica está disponible desde 2016 y en enseñanza media desde 2017. La enseñanza básica y la media ", /*#__PURE__*/React.createElement("b", null, "nunca se combinan"), " en una misma cifra: el selector de nivel gobierna toda la vista."), parciales.map(c => /*#__PURE__*/React.createElement("p", {
+  }, /*#__PURE__*/React.createElement("h4", null, "Cobertura temporal"), /*#__PURE__*/React.createElement("p", null, "La serie cubre ", /*#__PURE__*/React.createElement("b", null, fmtRangoAnios(CatData.YEARS)), ". La Categoría de Desempeño en enseñanza básica está disponible desde 2016 y en enseñanza media desde 2017. La enseñanza básica y la media ", /*#__PURE__*/React.createElement("b", null, "nunca se combinan"), " en una distribución ni en un porcentaje: el selector de nivel gobierna toda la vista. La excepción son los conteos de establecimientos de la opción «Todos» de Avances y alertas; su total en Insuficiente va siempre con su desglose por nivel."), parciales.map(c => /*#__PURE__*/React.createElement("p", {
     key: c.anio
   }, "El año ", /*#__PURE__*/React.createElement("b", null, c.anio), " tiene ", /*#__PURE__*/React.createElement("b", null, "cobertura parcial"), ": en esta versión incluye solo ", fmtSleps(c.nombres), ", con la categoría recopilada desde la ficha de cada establecimiento en el portal de la Agencia. El resto del país se incorporará cuando se disponga de la base nacional.")), /*#__PURE__*/React.createElement("p", null, "El ", /*#__PURE__*/React.createElement("b", null, "Simce 2019"), " se aplicó sin condiciones óptimas (estallido social) y se mantuvo la última categoría sin consecuencias. En ", /*#__PURE__*/React.createElement("b", null, "2020"), " se repitió la categoría de 2019 (misma base de cálculo) y ", /*#__PURE__*/React.createElement("b", null, "entre 2021 y 2025 no hubo una nueva categorización"), "; el ", /*#__PURE__*/React.createElement("b", null, "Simce 2022"), ", aunque se aplicó, no se usó para ordenar. La ", /*#__PURE__*/React.createElement("b", null, "Categoría de Desempeño 2026"), " se calculó con resultados hasta 2025."))), /*#__PURE__*/React.createElement("div", {
     className: "notes-sources"
@@ -2837,10 +3136,16 @@ function NotasMetodologicas() {
 // App
 // ============================================================
 function App() {
-  const nivelOpts = Object.entries(CatData.NIVELES).map(([k, v]) => ({
+  // Etiquetas cortas en el selector (sesión 36): la franja de controles cabe en
+  // una línea; el nombre completo del nivel sigue en los textos.
+  const nivelOpts = Object.keys(CatData.NIVELES).map(k => ({
     value: k,
-    label: v
+    label: NIVEL_CORTO[k] || CatData.NIVELES[k]
   }));
+  const nivelOptsAlertas = [{
+    value: "todos",
+    label: "Todos"
+  }].concat(nivelOpts);
   const [entity, setEntity] = React.useState(() => {
     // Semilla: SLEP Costa Central si existe; si no, el primer SLEP.
     const cc = CatData.SLEPS.find(s => s.nom === "Costa Central") || CatData.SLEPS[0];
@@ -2856,6 +3161,7 @@ function App() {
   const [comunasOff, setComunasOff] = React.useState(() => new Set());
   const [depesOff, setDepesOff] = React.useState(() => new Set());
   const [hoja, setHoja] = React.useState("territorio"); // territorio | comparar | alertas
+  const [nivelAl, setNivelAl] = React.useState("todos"); // nivel propio de Avances y alertas
   const [cmpDep, setCmpDep] = React.useState(null); // null = todas las dependencias
 
   const anioVig = CatData.anioVigenteDe(entity); // año vigente de la entidad (D-S33-9)
@@ -2938,7 +3244,7 @@ function App() {
       label: "Comparar territorios"
     }, {
       value: "alertas",
-      label: "Alertas"
+      label: "Avances y alertas"
     }],
     onChange: setHoja
   })), hoja !== "comparar" && /*#__PURE__*/React.createElement("div", {
@@ -2955,7 +3261,11 @@ function App() {
     className: "control-group"
   }, /*#__PURE__*/React.createElement("span", {
     className: "control-label"
-  }, "Nivel"), /*#__PURE__*/React.createElement(Segmented, {
+  }, "Nivel"), hoja === "alertas" ? /*#__PURE__*/React.createElement(Segmented, {
+    value: nivelAl,
+    options: nivelOptsAlertas,
+    onChange: setNivelAl
+  }) : /*#__PURE__*/React.createElement(Segmented, {
     value: nivel,
     options: nivelOpts,
     onChange: setNivel
@@ -2963,9 +3273,22 @@ function App() {
     className: "app-main"
   }, /*#__PURE__*/React.createElement(AlertasSheet, {
     entity: entity,
-    nivel: nivel,
-    establecimientos: establecimientos,
-    anio: anioVig
+    nivel: nivelAl,
+    porNivel: {
+      basica: CatData.getEstablecimientos(entity, "basica"),
+      media: CatData.getEstablecimientos(entity, "media")
+    },
+    anio: anioVig,
+    onVerEstablecimiento: (ee, niv) => {
+      setEntity({
+        kind: "establecimiento",
+        cod: ee.rbd,
+        nom: ee.nom
+      });
+      setNivel(niv);
+      setHoja("territorio");
+      window.scrollTo(0, 0);
+    }
   })) : hoja === "territorio" ? /*#__PURE__*/React.createElement("main", {
     className: "app-main"
   }, /*#__PURE__*/React.createElement("div", {
diff --git a/50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md b/50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md
new file mode 100644
index 0000000..9cebee2
--- /dev/null
+++ b/50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md
@@ -0,0 +1,93 @@
+# Decisión: pestaña «Avances y alertas» y cifra de todos los niveles
+
+**Fecha:** 2026-12-17
+**Sesión:** 36
+**Tipo:** decisión de producto y de método (amplía `20261210_decision_alertas_motor.md`)
+**Estado:** vigente
+
+## Contexto
+
+La pestaña Alertas del motor (#20, sesión 34) mostraba siete tarjetas por tipo
+de alerta y un nivel a la vez. No respondía las preguntas esenciales de un
+director ejecutivo o de un encargado de mejora: cuántos establecimientos están
+en Insuficiente en total, si estamos mejor o peor que en la evaluación
+anterior, cuáles son los casos más urgentes y quién mejoró. La línea editorial
+común de los tres productos SIMCE hermanos (documento del Project
+`claude/linea_editorial_alertas.md`) y el lienzo de diseño aprobado por el
+titular fijan la nueva forma.
+
+La cifra total de todos los niveles choca con el invariante del proyecto
+«Básica y media nunca se mezclan en una cifra agregada» (`README.md`).
+
+## Decisión
+
+1. **Nombre.** La pestaña se llama «Avances y alertas»: lo positivo son
+   avances y lo negativo, alertas. Los avances van primero en las tarjetas y en
+   la tabla; las alertas, después y por prioridad.
+2. **Avances** (reglas en `10_utils/10_alertas.R`): solo sin alerta,
+   excluyentes y en este orden. «Salió de Insuficiente»: Insuficiente en la
+   evaluación anterior y una categoría superior en el corte. «Ascenso
+   sostenido»: dos subidas seguidas, o una de dos peldaños, hasta el corte.
+   «Alto sostenido»: Alto en el corte y en la evaluación anterior. La
+   evaluación anterior es la última categoría evaluada antes del corte (las
+   ausencias se saltan, como en el descenso sostenido).
+3. **Prioridad de las alertas** (en `10_utils/10_alertas.R`): crítica
+   (Insuficiente sostenido o sin categoría tras Insuficiente sostenido, con 4 o
+   más seguidas), alta (las mismas con 2 o 3 seguidas, y la recaída) y
+   seguimiento (primer descenso y descenso sostenido). Las cinco alertas y sus
+   reglas no cambian.
+4. **Invariante acotado.** La opción «Todos» del nivel, que existe solo en esta
+   pestaña, junta básica y media únicamente en conteos de establecimientos,
+   nunca en distribuciones, porcentajes ni matrícula. Su total en Insuficiente
+   cuenta establecimientos distintos y va siempre con su desglose por nivel; el
+   cambio respecto de la evaluación anterior, las tarjetas y la tabla cuentan
+   cada nivel por separado (una fila por establecimiento y nivel), y la
+   narrativa lo dice cuando difiere de contar establecimientos distintos. Razón
+   del titular: los datos siempre se presentan indicando el desempeño y el
+   nivel del que se habla.
+5. **Narrativa y tabla.** La pestaña abre con el total en Insuficiente y su
+   desglose, el cambio respecto de la evaluación anterior (siguen, salieron,
+   quedaron sin categoría, ya no tienen registro y entraron) y el conteo por
+   comuna. La tabla tiene una fila por establecimiento y nivel, con comuna,
+   nivel, prioridad, el avance o la alerta con su detalle, la trayectoria y las
+   evaluaciones en Insuficiente (seguidas y total), y se descarga en CSV.
+6. **Orientación de uso** (aprobada el 2026-12-18, tras revisar el material de
+   formación en uso de datos del Área y la sugerencia de `slep_idps`): una
+   frase de apertura con lenguaje de apoyo (la categoría es un punto de
+   partida, no por sí sola una sanción); los establecimientos sin categoría en
+   el año vigente (en «Todos», sin categoría en ningún nivel) se cuentan como
+   grupo visible, con su motivo; el cambio frente a la evaluación anterior
+   lleva su año y la cautela de que son otras cohortes; una línea de cautela
+   bajo los avances (una sola evaluación puede ser una variación puntual); el
+   panel «Cómo usar esta lista», con los cuatro pasos del Modelo de uso de
+   datos para el mejoramiento escolar de la Agencia (2021), la lista como
+   insumo del diagnóstico del PME y tres cautelas de lectura (la categoría ya
+   considera el contexto; cuatro evaluaciones seguidas en Insuficiente tienen
+   consecuencias legales, que la prioridad crítica marca; 2019 y el año vigente
+   se cuentan como seguidas); y el nombre de cada establecimiento abre su vista
+   «Por territorio». La referencia nacional queda para cuando se incorpore la
+   base de la región o del país, y el componente del índice de resultados, para
+   la iniciativa de productos hermanos.
+7. **Selector de nivel.** Las opciones del selector son «Básica» y «Media» en
+   todas las vistas (más «Todos» en esta pestaña), para que Vista, Territorio y
+   Nivel quepan en una franja; los textos siguen nombrando el nivel completo.
+
+Con los insumos de hoy, el bloque `alertas` del motor agrega tres columnas
+(`prioridad`, `avance` y `subida`) y las nueve anteriores quedan idénticas; el
+resto del payload y la vista de trayectorias no cambian. En Costa Central
+2026 hay 7 avances (2, 4 y 1) y 11 alertas (3 críticas, 5 altas y 3 de
+seguimiento).
+
+## Pruebas
+
+- `tests/test_alertas.R`: 36 casos de reglas (12 nuevos de avances y la
+  mejora, que ahora es un ascenso sostenido), 10 de prioridad y el transporte
+  del bloque `alertas` con sus tres columnas nuevas.
+
+## Alternativas descartadas
+
+- Mantener el invariante sin excepción: la pregunta «cuántos establecimientos
+  están en Insuficiente» quedaría sin cifra.
+- Llamar «alertas positivas» a los avances: es contradictorio.
+- Avances solo como texto, sin regla en R: el motor no calcula clasificaciones
+  (`10_utils/10_alertas.R` es la fuente única).
diff --git a/README.md b/README.md
index 62fbe64..3b5744e 100644
--- a/README.md
+++ b/README.md
@@ -28,7 +28,10 @@ Decisiones metodológicas que gobiernan el diseño:
   por matrícula ni promedio de porcentajes.
 - **Sin segmentación por GSE:** la Categoría de Desempeño ya integra el contexto
   socioeconómico en su construcción.
-- **Básica y media nunca se mezclan** en una cifra agregada.
+- **Básica y media nunca se mezclan** en una cifra agregada. Excepción
+  (decisión del 2026-12-17): la opción «Todos» de la pestaña Avances y alertas
+  muestra conteos de establecimientos, nunca distribuciones, porcentajes ni
+  matrícula, y su total en Insuficiente va siempre con su desglose por nivel.
 
 ## Cómo correr el pipeline
 
@@ -71,13 +74,14 @@ source(here::here("tests", "test_cobertura_vacia.R"))
 source(here::here("tests", "test_trayectorias.R"))
 ```
 
-`test_alertas.R` prueba las reglas de la pestaña Alertas con casos fijos y
-contrasta el bloque de alertas del HTML publicado con su recálculo desde el
-parquet intermedio `categoria_rbd`. `test_cobertura_vacia.R` corre los pasos 32
-y 33 en una copia temporal con 2026 como año vigente nacional y
-`COBERTURA_PARCIAL` vacía, la configuración que tendrá el motor cuando llegue
-la base nacional 2026. `test_trayectorias.R` contrasta las cifras de la vista
-de trayectorias publicada con su recálculo desde los parquet intermedios.
+`test_alertas.R` prueba las reglas de la pestaña Avances y alertas (alertas,
+prioridades y avances) con casos fijos y contrasta el bloque de alertas del HTML
+publicado con su recálculo desde el parquet intermedio `categoria_rbd`.
+`test_cobertura_vacia.R` corre los pasos 32 y 33 en una copia temporal con 2026
+como año vigente nacional y `COBERTURA_PARCIAL` vacía, la configuración que
+tendrá el motor cuando llegue la base nacional 2026. `test_trayectorias.R`
+contrasta las cifras de la vista de trayectorias publicada con su recálculo desde
+los parquet intermedios.
 
 Conviene que los corras tras cada regeneración del motor (`run_all()` o
 `regenerar_motor()`) y antes de `git push`. Estos scripts **no** son parte de
diff --git a/tests/test_alertas.R b/tests/test_alertas.R
index edb737f..7f70b0d 100644
--- a/tests/test_alertas.R
+++ b/tests/test_alertas.R
@@ -1,10 +1,12 @@
 # tests/test_alertas.R
 # ----------------------------------------------------------------------------
-# Prueba de las alertas del motor (#20, sesion 34), en dos partes:
+# Prueba de las alertas y los avances del motor (#20, sesion 34; avances y
+# prioridad, sesion 36), en dos partes:
 #   1. Reglas: casos fijos de clasificar_serie_alerta() (10_utils/10_alertas.R)
 #      con su resultado escrito a mano, uno por regla y por borde (racha con
 #      interrupcion, ausencias al inicio, media con cuatro anios, sin fila en
-#      el corte).
+#      el corte), los avances con su orden y la prioridad de cada alerta
+#      (prioridad_alerta()).
 #   2. Transporte: el bloque alertas del JSON publicado (docs/index.html) es
 #      identico a alertas_de_cortes() sobre el parquet intermedio
 #      categoria_rbd (40_salidas/intermedios/), y sus anios son los cortes
@@ -25,11 +27,13 @@ source(here::here("10_utils", "10_alertas.R"), local = TRUE)
 # --- 1. Reglas ----------------------------------------------------------------
 I <- "INSUFICIENTE"; MB <- "MEDIO-BAJO"; M <- "MEDIO"; A <- "ALTO"; SI <- "s/i"
 
-caso <- function(nombre, cats, alerta, seg, tot, ev, interrupcion = FALSE, peldanos = NA_integer_) {
+caso <- function(nombre, cats, alerta, seg, tot, ev, interrupcion = FALSE, peldanos = NA_integer_,
+                 avance = NA_character_, subida = NA_integer_) {
   list(nombre = nombre, cats = cats,
        esperado = list(alerta = alerta, seg = as.integer(seg), tot = as.integer(tot),
                        ev = as.integer(ev), interrupcion = interrupcion,
-                       peldanos = as.integer(peldanos)))
+                       peldanos = as.integer(peldanos), avance = avance,
+                       subida = as.integer(subida)))
 }
 
 CASOS <- list(
@@ -55,8 +59,30 @@ CASOS <- list(
   caso("dos bajas con ausencias entre medio", c(A, SI, M, NA, MB), "descenso_sostenido", 0, 0, 3, FALSE, 1),
   caso("una baja de un peldano",             c(M, M, M, M, MB),    NA_character_, 0, 0, 5),
   caso("baja tras empate",                   c(M, SI, M, SI, MB),  NA_character_, 0, 0, 3),
-  caso("mejora",                             c(I, I, MB, M, A),    NA_character_, 0, 2, 5),
-  caso("sin fila en el corte",               c(I, I, I, I, NA),    NA_character_, 0, 4, 4)
+  caso("mejora",                             c(I, I, MB, M, A),    NA_character_, 0, 2, 5,
+       avance = "ascenso_sostenido", subida = 1),
+  caso("sin fila en el corte",               c(I, I, I, I, NA),    NA_character_, 0, 4, 4),
+  # Avances (sesion 36): solo sin alerta, excluyentes y en orden.
+  caso("sale de Insuficiente por dos",       c(I, I, I, I, M),     NA_character_, 0, 4, 5,
+       avance = "salio_insuficiente", subida = 2),
+  caso("sale de Insuficiente, media",        c(I, I, I, MB),       NA_character_, 0, 3, 4,
+       avance = "salio_insuficiente", subida = 1),
+  caso("sale de Insuficiente tras s/i",      c(M, I, SI, NA, MB),  NA_character_, 0, 1, 3,
+       avance = "salio_insuficiente", subida = 1),
+  caso("dos subidas seguidas",               c(I, I, I, MB, M),    NA_character_, 0, 3, 5,
+       avance = "ascenso_sostenido", subida = 1),
+  caso("subida de dos peldanos",             c(MB, MB, MB, MB, A), NA_character_, 0, 0, 5,
+       avance = "ascenso_sostenido", subida = 2),
+  caso("dos subidas con ausencias",          c(MB, SI, M, NA, A),  NA_character_, 0, 0, 3,
+       avance = "ascenso_sostenido", subida = 1),
+  caso("Alto dos veces",                     c(M, M, M, A, A),     NA_character_, 0, 0, 5,
+       avance = "alto_sostenido", subida = 0),
+  caso("Alto dos veces con s/i entre medio", c(M, A, SI, NA, A),   NA_character_, 0, 0, 3,
+       avance = "alto_sostenido", subida = 0),
+  caso("una subida de un peldano",           c(MB, M, MB, MB, M),  NA_character_, 0, 0, 5),
+  caso("Alto en su unica evaluacion",        c(NA, NA, NA, NA, A), NA_character_, 0, 0, 1),
+  caso("Alto tras Medio",                    c(A, A, A, M, A),     NA_character_, 0, 0, 5),
+  caso("s/i en el corte tras subir",         c(I, MB, M, A, SI),   NA_character_, 0, 1, 4)
 )
 
 for (k in CASOS) {
@@ -68,7 +94,22 @@ for (k in CASOS) {
     }
   }
 }
-message(sprintf("OK: %d casos de reglas.", length(CASOS)))
+# Prioridad de cada alerta (sesion 36).
+PRIORIDAD <- list(
+  list("seguidas", 5L, "critica"), list("seguidas", 4L, "critica"),
+  list("seguidas", 3L, "alta"), list("seguidas", 2L, "alta"),
+  list("sin_categoria", 4L, "critica"), list("sin_categoria", 2L, "alta"),
+  list("recaida", 1L, "alta"), list("primer_descenso", 1L, "seguimiento"),
+  list("descenso_sostenido", 0L, "seguimiento"), list(NA_character_, 0L, NA_character_)
+)
+for (k in PRIORIDAD) {
+  obt <- prioridad_alerta(k[[1]], k[[2]])
+  if (!identical(obt, k[[3]])) {
+    stop(sprintf("Prioridad: alerta %s con %d seguidas: esperado %s, obtenido %s.",
+                 format(k[[1]]), k[[2]], format(k[[3]]), format(obt)))
+  }
+}
+message(sprintf("OK: %d casos de reglas y %d de prioridad.", length(CASOS), length(PRIORIDAD)))
 
 # --- 2. Transporte: parquet intermedio -> JSON publicado ------------------------
 dir_int <- here::here("40_salidas", "intermedios")
@@ -91,7 +132,9 @@ publicado <- tibble::tibble(
   rbd = col("rbd", as.character), nivel = col("nivel", as.character),
   anio = col("anio", as.integer), alerta = col("alerta", as.character),
   seg = col("seg", as.integer), tot = col("tot", as.integer), ev = col("ev", as.integer),
-  interrupcion = col("interrupcion", as.logical), peldanos = col("peldanos", as.integer)
+  interrupcion = col("interrupcion", as.logical), peldanos = col("peldanos", as.integer),
+  avance = col("avance", as.character), subida = col("subida", as.integer),
+  prioridad = col("prioridad", as.character)
 )
 
 parciales <- as.integer(names(COBERTURA_PARCIAL))
@@ -107,9 +150,9 @@ if (!isTRUE(all.equal(ordenar(publicado), ordenar(recalculo), check.attributes =
   stop(sprintf("Transporte: el bloque alertas publicado (%d filas) difiere del recalculo (%d filas).",
                nrow(publicado), nrow(recalculo)))
 }
-message(sprintf("OK: transporte de %d filas (%d en alerta).",
-                nrow(publicado), sum(!is.na(publicado$alerta))))
+message(sprintf("OK: transporte de %d filas (%d en alerta, %d con avance).",
+                nrow(publicado), sum(!is.na(publicado$alerta)), sum(!is.na(publicado$avance))))
 
-cat(sprintf("=== ALERTAS OK: %d casos + transporte de %d filas ===\n",
-            length(CASOS), nrow(publicado)))
+cat(sprintf("=== ALERTAS OK: %d casos + %d de prioridad + transporte de %d filas ===\n",
+            length(CASOS), length(PRIORIDAD), nrow(publicado)))
 })
`````
<!-- fin:e23.patch -->

#### `50_0_alcance.txt`

Unión de los ALCANCE de §5 más el índice, con su línea centinela (🔒5).

<!-- pieza:50_0_alcance.txt -->
`````text
## centinela_alcance
10_utils/10_alertas.R
30_procesamiento/33_generar_html.R
30_procesamiento/33_app.jsx
30_procesamiento/33_motor_template.html
tests/test_alertas.R
README.md
50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md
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
5. **Piezas.** Primero, como comando de una línea (escritura, sin pre-registro), `sed -n '/^<!-- pieza:extraer.sh -->$/,/^<!-- fin:extraer.sh -->$/p' <EXP>/50_encargo.md | sed '1,2d' | sed '$d' | sed '$d' > <TMP>/extraer.sh`; luego `<MEDIR>` con `--comando='md5sum <TMP>/extraer.sh | cut -c1-32'` → el md5 de `extraer.sh` de §7. Luego, en tandas separadas, `<MEDIR>` con `--comando='for p in arbol.sh atrib.sh staged.sh alcance.sh privacidad.sh anclas.sh senal.sh entorno.sh esfuerzo.sh parse.sh aviso.sh; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 11 md5 de §7 de esas piezas, en ese orden, unidos por ` / `; `<MEDIR>` con `--comando='for p in pipeline.sh pruebas.sh alertas.sh cobertura.sh tray.sh slep.sh verificar_slep.R trayv.sh verificar_tray.R conjunto.sh; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 10 md5 de §7 de esas piezas, en ese orden; `<MEDIR>` con `--comando='for p in alertasv.sh verificar_alertas.R plantar.sh plantar_alertas.R pruebas22.sh reglas23.sh calib23.sh e23.patch; do bash <TMP>/extraer.sh <EXP>/50_encargo.md $p <TMP>/$p; done'` → los 8 md5 de §7 de esas piezas, en ese orden. Luego `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_alcance.txt <A>/50_0_alcance.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='for f in <TMP>/*.sh; do bash -n $f || echo falla $f; done; echo sintaxis_ok'` → `sintaxis_ok`. Calibración del extractor: `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md no_existe <TMP>/vacio.txt'` → `d41d8cd98f00b204e9800998ecf8427e`.
6. **Precondiciones, un `<MEDIR>` por tanda:**
   - `git rev-parse --abbrev-ref HEAD` → `main`;
   - `git rev-parse --short HEAD` → `0a8525b`;
   - `git diff --no-renames --name-only fff24d3 HEAD | grep -v 20261217_etiquetas_categoria/ | grep -vx 50_documentacion/encargos/50_indice_encargos.md | wc -l` → `0` (entre el `deploy(motor)` de `20261217_etiquetas_categoria` y `<H0>` solo cambiaron el índice de encargos y el expediente de ese encargo);
   - `git rev-list --left-right --count @{u}...HEAD` → `0	0` (sin `fetch`: la referencia local de `origin/main` es la del push del titular, que publicó `0a8525b`);
   - `git remote get-url origin` → `https://github.com/tomgc/slep_categoria_desempeno.git`;
   - `bash <TMP>/arbol.sh` → `arbol 0` (la compuerta es solo `arbol 0`; la salida completa de `git status --porcelain --no-renames --untracked-files=all` se anota además como `dato:` y trae las tres líneas del expediente, `?? <EXP>/50_encargo.md`, `?? <EXP>/50_log.md` y `?? <EXP>/anexos/50_0_alcance.txt`, más los registros de la sesión 36 de §1, de 1 a 2);
   - `git stash list | wc -l` → `0`;
   - `git worktree list | wc -l` → `1`;
   - `grep -m1 ^sesion_abierta: 50_documentacion/activa/ESTADO.md` → `sesion_abierta: true`.
   Además, como `dato:`: los archivos de memoria de Claude Code cargados al iniciar, según lo que la propia sesión ve en su contexto (no hay comando que lo mida): ninguno fuera del `CLAUDE.md` del repositorio, y la línea «Memoria automática de Claude Code: apagada.» presente en el mensaje de lanzamiento (si falta esa línea, condición 12; un archivo o una instrucción de memoria que inyecta el entorno es `dato:` y va a «Desviaciones», §0.3).
   Después: `md5sum <EXP>/50_encargo.md` (`dato:`; la forma exacta de su salida se anota para §6.3 paso 3, y sus primeros 32 caracteres, entre comillas, son `encargo_md5` en la ficha); el anexo de auditoría de este encargo → `auditoria_redaccion` en la ficha; commit `docs(encargo)` solo de `<EXP>/50_encargo.md` (§6.2, esperado del `diff --cached`: `A	50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md`); `git rev-parse --short HEAD` → `hash_inicial` en la ficha y en esta sección (`dato:`). Luego `<MEDIR>` con `--comando='bash <TMP>/arbol.sh'` → `arbol 0`.
7. **H2 (entorno).** Primero `<MEDIR>` con `--comando='bash <TMP>/extraer.sh <EXP>/50_encargo.md 50_0_entorno_esperado.txt <A>/50_0_entorno_esperado.txt'` → su md5 de §7. Luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL,LC_CTYPE --esperado=<A>/50_0_entorno_esperado.txt | tail -1'` → `comparadas: 6 | difieren: 0` (sistema Windows, `Rscript` en el PATH, R 4.5, locale UTF-8, `bash` y `git` presentes; rama: `r_version` distinta de 4.5 vuelve a aplicar la condición 12). Luego `<MEDIR>` con `--comando='bash <TMP>/esfuerzo.sh'` → `ausente` (`CLAUDE_CODE_EFFORT_LEVEL` manda sobre el esfuerzo del lanzamiento; la sonda solo dice si está definida, no su valor). Las claves completas, con `claude:`, la versión de R y `var.LC_CTYPE`, quedan como `dato:` con una segunda corrida sin `tail`, como comando simple; la clave `claude` no se compara porque desde R en Windows puede salir `no_medible` sin que falte Claude Code. Ramas: `esfuerzo.sh` con `high` es `dato:` y la sesión sigue (es el esfuerzo de `EJECUCIÓN:`); con otro valor aplica la condición 12; `locale_ctype` distinta de `Spanish_Chile.utf8` es `dato:`.
8. **H3 (kit), segunda medición.** `<MEDIR>` con `--comando='git --no-optional-locks -C ../herramientas_dev status --porcelain -- encargos_autonomos/medir.R encargos_autonomos/sonda_entorno.R encargos_autonomos/98_indexar_encargos.R plantillas/10_locale.R | wc -l'` → `0`. La primera medición de H3 va en el paso 4, antes de usar `medir.R`.
9. **H4 (anclas).** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 11 valores de la columna «md5 en `<H0>`» de §3, en ese orden, unidos por ` / `; y `<MEDIR>` con `--comando='ls 40_salidas/intermedios'` → `categoria_rbd.parquet / categoria_sin_vigente.parquet / categoria_territorial.parquet / comunas_chile.parquet / establecimientos_chile.parquet / sleps_chile.parquet`. Otra salida aplica la condición 4.
10. **H5 (entorno de ejecución).** `<MEDIR>` con `--comando='bash <TMP>/entorno.sh <TMP>'` → `paquetes TRUE`. Rama (condición 6): `paquetes FALSE` → T2 queda no ejecutada (rama de paquetes). Luego `<MEDIR>` con `--comando='date +%Y'` → `2026` (el año que fija `ANIO_EN_CURSO` del paso 30; rama: otro año es `dato:`, los esperados de `aviso.sh` en H6 y en T1 paso 4 y de `anio_en_curso` en T2 paso 3 cambian y esas mediciones quedan como duda, sin congelar).
11. **H6 (calibraciones)**, sobre el árbol sin cambios. Primero, con la herramienta de escritura en `<TMPW>`: `atrib_plantado.txt` con las dos líneas `Co-Authored-By: x` y `texto`; `arbol_plantado.txt` con las cuatro líneas `?? 50_documentacion/andamios/20261216_pendientes_sesion36.md`, `?? x.txt`, ` M .gitignore` y `?? 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_log.md`. Luego, dos comandos de una línea, cada uno en su tanda (el RUT y el correo se arman en tiempo de ejecución para que el encargo versionado no los contenga): `bash -c 'printf "texto %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/staged_plantado.txt; printf "Co-Authored-By: Claude <noreply@%s.com>\n" anthropic >> <TMP>/staged_plantado.txt'`; `bash -c 'sed "s/TRAJ_ALTURA_BASE = 7;/TRAJ_ALTURA_BASE = 8;/" 30_procesamiento/33_app.jsx > <TMP>/senal_plantado.jsx'`. Luego, un `<MEDIR>` por tanda:
    - `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; y la base `bash <TMP>/atrib.sh 0a8525b HEAD` → `atribucion 0` (incluye el commit `docs(encargo)`);
    - `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`;
    - `bash <TMP>/arbol.sh archivo <TMP>/arbol_plantado.txt` → `arbol 2 / ?? x.txt / M .gitignore`;
    - `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 17`; y la base `bash <TMP>/alcance.sh 0a8525b HEAD <A>/50_0_alcance.txt` → `fuera 0` (el diff trae `<EXP>/50_encargo.md`, que el filtro del expediente descarta);
    - 🔒6: `git diff --no-renames --name-status ce65caa c5a1b16 -- 20_insumos 40_salidas` → `A	20_insumos/cdb_2026.xlsx / A	20_insumos/cdm_2026.xlsx`;
    - 🔒2: `bash <TMP>/senal.sh <TMP>/senal_plantado.jsx 30_procesamiento/33_generar_html.R` → `senal 5`; y la base `bash <TMP>/senal.sh` → `senal 6`;
    - 🔒8: `md5sum <TMP>/senal_plantado.jsx | cut -c1-32` → `2fc42e62b0f11644e2c1f6f0dc57f578`; y la base, el comando de 🔒8 de §4 → sus tres md5 de antes de T1;
    - el aviso en `<H0>`, que ya tiene el bloque de constantes desde `6e99ae6`: `bash <TMP>/aviso.sh <TMP>` → `2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1` (los casos 2025L y 2024L son su control positivo; el parche no toca el paso 30; fuente: el log de `20261217_etiquetas_categoria`, H6);
    - `bash <TMP>/privacidad.sh <TMP>/priv` sobre un expediente plantado: antes, en su tanda, como comando de una línea, `bash -c 'mkdir -p <TMP>/priv/anexos; printf "rut %s.%s.%s-%s\n" 12 345 678 5 > <TMP>/priv/50_log.md; printf "\342\200\224\n" >> <TMP>/priv/50_log.md; printf "ruta %s:/U%s/x\n" C sers > <TMP>/priv/anexos/plantado.txt'`; esperado `rut_codigo=0 raya=1 rutas_codigo=0`.
12. **Cierre de FASE 0.** La sección se cierra con cada premisa de §1 medida o marcada «se mide en Tn», la rama de H5 que aplicó (ninguna o de paquetes), el modo automático de permisos como viñeta sangrada bajo «Intervenciones humanas:» y `dato: fin`.


### 8.1 T1 (FASE 1): avances, prioridades, pestaña, prueba ampliada, README y decisión

1. **Parche, comprobación.** `<MEDIR>` con `--comando='git apply --check <TMP>/e23.patch; echo "rc $?"'` → `rc 0`. Otra salida aplica la condición 7: T1 se congela y T2 queda no ejecutada (depende de T1).
2. **Parche, aplicación (autorización 4):** `git apply <TMP>/e23.patch` (comando, sin pre-registro; §0.4).
3. **md5 de lo instalado.** `<MEDIR>` con `--comando='bash <TMP>/anclas.sh'` → los 11 valores de §3: para los siete archivos de T1, los de la columna «después (T1)»; para los demás, los de `<H0>`; en el orden de §3, unidos por ` / `. Un valor distinto congela T1 (residual), y T2 queda no ejecutada.
4. **Sintaxis y regresión del paso 30.** `<MEDIR>` con `--comando='bash <TMP>/parse.sh'` → `parse_ok`; y `<MEDIR>` con `--comando='bash <TMP>/aviso.sh <TMP>'` → `2026L avisos 0 detencion 0 / 2025L avisos 1 detencion 0 / 2024L avisos 0 detencion 1` (el paso 30 no cambia). Rama: con `date +%Y` distinto de `2026` en H5, la salida de `aviso.sh` es `dato:` y duda, sin congelar. Otra salida congela T1.
5. **Reglas, calibración y regresión de #22.** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/reglas23.sh <TMP>'` → `reglas OK: 36 casos de reglas y 10 de prioridad.` (la parte de reglas de la prueba ampliada; su transporte falla hasta T2, porque el motor publicado aún no trae las columnas nuevas, y esa línea no se mira aquí); luego, en otra tanda, `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/calib23.sh <TMP> <hash_inicial>'` → la calibración de §4 🔒7 (la prueba ampliada falla con las reglas de `<H0>`); luego, en otra tanda, `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pruebas22.sh <TMP>'` → el esperado de PRUEBAS para las dos pruebas de `20261217_etiquetas_categoria` (§0.1 punto 6). Rama de la calibración: si `sustituciones 1` y `alertas_vieja_rc 1` salen como se esperan y solo difiere el texto de la línea `Regla:` (por ejemplo, por cómo imprime `NULL` el R de la estación), la salida es `dato:` y la tarea sigue (FASE R lo juzga ADVIERTE); `sustituciones 0` o un código `0` congelan T1 (la calibración no discrimina). Otra salida de `reglas23.sh` o de `pruebas22.sh` congela T1.
6. **Commit T1** (§6.3 paso 3 y luego §6.2): `git add -- 10_utils/10_alertas.R 30_procesamiento/33_generar_html.R 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html tests/test_alertas.R README.md 50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md`; esperado de `git diff --cached --name-status --no-renames`: `M	10_utils/10_alertas.R / M	30_procesamiento/33_app.jsx / M	30_procesamiento/33_generar_html.R / M	30_procesamiento/33_motor_template.html / A	50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md / M	README.md / M	tests/test_alertas.R` (el separador entre la letra y la ruta es un tabulador; git las ordena por ruta; fuente: el clon). El hash del commit es `hash_t1` (`dato:`).
7. **Cierre de T1:** 🔒1 (vacío), 🔒2, 🔒3, 🔒5, 🔒6 (vacío) y 🔒8 (los md5 desde T1); §6.3 paso 4.

### 8.2 T2 (FASE 2): regeneración, verificación y commit del motor

Requiere T1 completada y la rama de paquetes sin aplicar; si no, queda no ejecutada y abre su sección con ese estado.

1. **Referencias.** Cada uno en su tanda (comandos, autorización 3): `git show <hash_inicial>:docs/index.html > <TMP>/ref.html`, `git show 053656f:docs/index.html > <TMP>/viejo.html` y `git show <hash_inicial>:docs/trayectorias.html > <TMP>/tray_ref.html`. Luego `<MEDIR>` con `--comando='md5sum <TMP>/ref.html <TMP>/viejo.html <TMP>/tray_ref.html | cut -c1-32'` → `d4e2cae8b95223ccb412685b9a7842bf / a89e47e09499022a2d2ac121b63796fd / ea9f514aaf1e4cdf0f4fee7241ecc4c4` (el motor y la vista de `<H0>` y el motor anterior a 2026; fuente: `git show` en el clon).
2. **Calibraciones, antes del pipeline.** Un `<MEDIR>` por tanda, con `--timeout=560`, con los esperados de §4 🔒1: `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/ref.html`; `bash <TMP>/slep.sh <TMP> <TMP>/viejo.html <TMP>/ref.html`; `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/viejo.html`; `bash <TMP>/alertasv.sh <TMP> <TMP>/ref.html <TMP>/ref.html`; y `bash <TMP>/trayv.sh <TMP> <TMP>/tray_ref.html <TMP>/tray_ref.html`. Luego, cada uno como comando de una línea en su tanda (autorización 1): `bash <TMP>/plantar.sh <TMP> <TMP>/ref.html <TMP>/al_plantado.html` (imprime `plantado`) y `bash -c 'sed "s/\"n\":\[42,45,46,46,8,8,8\]/\"n\":[43,45,46,46,8,8,8]/; s/\"anios\":\[2016,/\"anios\":[2015,/" <TMP>/tray_ref.html > <TMP>/tray_plantado.html'` (cambia dos bytes: el primer conteo de un SLEP y el primer año). Luego `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/alertasv.sh <TMP> <TMP>/al_plantado.html <TMP>/ref.html'` → la calibración del bloque `alertas` plantado (§4); `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/trayv.sh <TMP> <TMP>/tray_plantado.html <TMP>/tray_ref.html'` → la calibración de la vista plantada (§4); y `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/tray.sh <TMP>'` → la calibración de la prueba de trayectorias (§4, 🔒7). Una salida distinta en una de las siete de 🔒1 congela T2 (la sonda no discrimina), sin correr el pipeline. Rama de la de trayectorias: otra salida (los intermedios de la estación pueden no ser los de `<H0>`) es `dato:` y la tarea sigue; FASE R la juzga ADVIERTE.
3. **Pipeline (autorización 5).** `<MEDIR>` con `--timeout=560` y `--comando='bash <TMP>/pipeline.sh <TMP>'` → `rc 0 / ok_pasos 5 / avisos 1 / anio_en_curso 0 / OK: 45 SLEPs - 216 comunas - 3057 establecimientos. / Incluye 19 SLEP(s) con traspaso prospectivo 2026 a 2027 (RBDs municipales). / Cobertura parcial: 2026 en Costa Central / Alertas: 73 filas, 11 en alerta (cortes: 2026) / Avances: 7 filas con avance / 35_generar_trayectorias.R: OK. SLEP 45 (filas 317), referente 7 filas, anios 2016 2017 2018 2019 2026, region inicial 5 (8 SLEP)` (fuente: el clon, `run_all()` con el parche, salvo `avisos 1`, el aviso de `fs` que emite la estación). Después, siempre y una sola vez, `grep -iE -A1 "warning|advertencia|aviso" <TMP>/run_all.txt` (comando simple, en su tanda) va como `dato:`: el aviso esperado es `package 'fs' was built under R version 4.5.3`. Ramas: si solo difiere `avisos`, o el aviso es otro, ese `dato:` basta y la tarea sigue (FASE R lo juzga ADVIERTE; un aviso «package ... was built under R version» es `dato:` con el nombre del paquete); un `anio_en_curso` distinto de 0 es `dato:` y duda y la tarea sigue; un `rc` distinto de 0 o un paso sin OK congela T2, con las últimas 20 líneas de `<TMP>/run_all.txt` en `<A>/50_t2_run_all_cola.txt` (antes, `wc -l < <TMP>/run_all.txt` como comando simple, para leer con la herramienta de lectura desde ese `offset` en `<TMPW>/run_all.txt`; se escriben con la de escritura, con las rutas personales reemplazadas por `<HOME>`). Si el paso 33 se detuvo en un control del bloque `alertas` («avance fuera del dominio», «alerta y avance en la misma fila» o «prioridad sin alerta o alerta sin prioridad»), esa línea va además como `dato:` y como duda. Si T2 se congela después de este paso, va además un `dato:` y una línea `residuo:` por cada ruta que imprima `git status --porcelain --no-renames -- docs`, más `40_salidas/` (ignorada), regenerada con el código de T1.
4. **Payload, bloque `alertas` y conjunto (🔒1).** Las cuatro mediciones de 🔒1 desde T2 (§4), motor, bloque `alertas`, vista y conjunto, cada una en su tanda. Otra salida es 🔒1 en FALLA: T2 se congela sin commit (condición 8) y `docs/index.html` queda como `residuo:`.
5. **Pruebas (🔒7).** Las cinco mediciones de 🔒7 (§4), cada una en su tanda. Otra salida congela T2 sin commit, con `docs/index.html` como `residuo:`, y con la tabla de familias de `<TMP>/auditoria.txt`, el mensaje de `<TMP>/spot.txt`, la última línea de `<TMP>/alertas.txt`, las últimas 5 de `<TMP>/cobertura.txt`, las de `<TMP>/tray.txt` o las de `<TMP>/p22_categoria.txt` y `<TMP>/p22_f3.txt` resumidos en un `dato:`.
6. **Árbol de la tarea.** `<MEDIR>` con `--comando='git status --porcelain --no-renames --untracked-files=all -- docs 40_salidas tests'` → ` M docs/index.html`, con su espacio inicial (las salidas de `40_salidas/` y `tests/reportes/` están ignoradas; `docs/trayectorias.html` se reescribe con los mismos bytes). Rama: si también aparece ` M docs/trayectorias.html`, es `dato:`, la tarea sigue, el commit lleva las dos rutas (esperado del `diff --cached`: `M	docs/index.html / M	docs/trayectorias.html`) y FASE R lo juzga ADVIERTE (🔒1 ya midió que su contenido no cambió).
7. **Commit T2** (§6.3 paso 3 y luego §6.2): `git add -- docs/index.html`; esperado de `git diff --cached --name-status --no-renames`: `M	docs/index.html`. El hash del commit es `hash_t2` (`dato:`).
8. **Cierre de T2:** 🔒1 con sus cuatro mediciones (forma de T2), 🔒2, 🔒3, 🔒5, 🔒6 (vacío) y 🔒8 (los md5 desde T1); §6.3 paso 4.

### 8.3 FASE R: auditoría propia y reparación (penúltima, obligatoria)

Corre siempre, después de la última tarea (congeladas incluidas) y antes de FASE L; ninguna tarea del grafo la tiene por descendiente. Regla de oro: **la reparación cambia el trabajo, nunca el criterio, la tolerancia, el valor esperado ni la meta.** Abre `### FASE R: auditoría y reparación` con `dato: inicio`. Pasos, en orden:

1. **Inventario de afirmaciones auditables.** Se deriva del log, no de la memoria: cada `Verificación:` y cada cifra de las secciones por fase, cada 🔒 con su comando y el alcance global. Se numera (`R-01`, `R-02`, ...) y se escribe en `<A>/50_r_inventario.txt` y en el log **antes** de auditar nada: lo que no está en el inventario no se auditó. `R-01` es el autoinforme sobre §0.3: «ningún archivo fuera del repositorio ni de `<TMP>` leído o escrito por iniciativa propia, salvo la autorización 2, y ningún `.R` ni `.sh` que una fase no ordene», re-derivado repasando la lista de llamadas. `R-02` es el arranque: «antes de la llamada de `mktemp` solo hubo la lectura de FASE 0 paso 0, sin la shell». `R-03` es la disciplina de tandas: «ninguna tanda con dos `<MEDIR>`, con un `<MEDIR>` y una edición del log, ni con dos llamadas dependientes», re-derivada repasando la lista de llamadas.
2. **Re-derivación independiente:** cada afirmación se re-deriva con un comando distinto del que la produjo, con su `esperado:` previo: (a) `git show HEAD:docs/index.html > <TMP>/publicado.html` (comando en su tanda, autorización 3) y, con `--timeout=560`, `bash <TMP>/slep.sh <TMP> <TMP>/publicado.html <TMP>/ref.html` → el esperado del motor de 🔒1 desde T2 (el blob commiteado, no el disco) y, en otra tanda, con `--timeout=560`, `bash <TMP>/alertasv.sh <TMP> <TMP>/publicado.html <TMP>/ref.html` → el esperado del bloque `alertas` de 🔒1 desde T2; (b) `git cat-file -t HEAD:50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md` → `blob`; (c) `git show HEAD:10_utils/10_alertas.R | md5sum | cut -c1-32` → `74efbd49e6f4de41db2de78bb197db72` y, en otra tanda, `git show HEAD:30_procesamiento/33_motor_template.html | md5sum | cut -c1-32` → `fc00daee2e3be6a8ef7d0dbf6d7b1055`; (d) `git log --format=%s <hash_inicial>..HEAD` → los asuntos en orden inverso, unidos por ` / `: los `fix(auditoria)` que existan, el de T2 y el de T1; (e) `git show HEAD:docs/trayectorias.html > <TMP>/tray_publicado.html` (comando en su tanda, autorización 3) y, con `--timeout=560`, `bash <TMP>/trayv.sh <TMP> <TMP>/tray_publicado.html <TMP>/tray_ref.html` → el esperado de la vista de 🔒1 desde T2; (f) `git grep -c -F "Avances y alertas" HEAD -- 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html` → `HEAD:30_procesamiento/33_app.jsx:7 / HEAD:30_procesamiento/33_motor_template.html:7` (la fuente y su transpilado traen la pestaña; el template suma el comentario de estilos) y, en otra tanda, `<MEDIR>` con `--esperado=''` y `--comando='git grep -c -F "Avances y alertas" <hash_inicial> -- 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html'` → vacío (en `<H0>` no existía; fuente: el clon). **Filas de texto:** la afirmación «el texto instalado es el auditado» se re-deriva por md5, pero «el texto instalado no contradice el resto del archivo ni sus reglas» se juzga releyendo el diff de cada archivo de T1 contra su blob de partida, archivo por archivo (`git diff --no-renames <hash_inicial> HEAD -- <ruta>`, una llamada por archivo), una sola vez: la identidad de md5 no la reemplaza. Las demás filas del inventario se re-derivan con los comandos de los pasos 3 a 5 de esta fase. Si T2 no se commiteó, (a) y (e) se omiten y se declaran; si T1 no se commiteó, sus re-derivaciones dan el estado de `<H0>` y se declaran. Panel adversarial: no aplica (subagentes 0, por contrato).
3. **Invariantes 🔒:** el comando de 🔒1 a 🔒3, 🔒5, 🔒6 y 🔒8 (§4), PASA o FALLA con salida literal; 🔒4 con las mediciones previas a cada commit (§4); 🔒7 corre una sola vez, en el paso 5.
4. **Alcance global:** 🔒5; `bash <TMP>/arbol.sh` → `arbol 0`, o, si una tarea se congeló, `arbol <n>` con exactamente las rutas declaradas como `residuo:` (rama); cualquier otra ruta no commiteada, salvo el log, `<A>`, `.claude/settings.local.json` y los registros de la sesión 36, es hallazgo y no se limpia; y `md5sum <EXP>/50_encargo.md` igual a la forma completa que imprimió FASE 0 paso 6 (sus primeros 32 caracteres son `encargo_md5`), o BLOQUEA.
5. **Regresión completa:** `bash <TMP>/parse.sh` → `parse_ok`; y 🔒7 con sus cinco mediciones (§4), con `esperado:` y `obtenido:` (si T2 no corrió, las cuatro del arnés se declaran no aplicables y `pruebas22.sh` corre igual, junto con `reglas23.sh`).
6. **Control positivo de la propia auditoría**, sobre copias en `<TMP>`, nunca sobre el árbol: (a) `bash <TMP>/atrib.sh plantado <TMP>/atrib_plantado.txt` → `atribucion 1`; (b) `bash <TMP>/staged.sh plantado <TMP>/staged_plantado.txt` → `rut 1 atribucion 1`; (c) `bash <TMP>/alcance.sh ce65caa c5a1b16 <A>/50_0_alcance.txt | head -1` → `fuera 17`; (d) con `--timeout=560`, `bash <TMP>/slep.sh <TMP> <TMP>/viejo.html <TMP>/ref.html` → la segunda calibración de 🔒1 (§4); (e) con `--timeout=560`, `bash <TMP>/slep.sh <TMP> <TMP>/ref.html <TMP>/viejo.html` → la tercera; (f) con `--timeout=560`, `bash <TMP>/alertasv.sh <TMP> <TMP>/al_plantado.html <TMP>/ref.html` → la del bloque `alertas` plantado; (g) con `--timeout=560`, `bash <TMP>/trayv.sh <TMP> <TMP>/tray_plantado.html <TMP>/tray_ref.html` → la de la vista plantada; (h) con `--timeout=560`, `bash <TMP>/calib23.sh <TMP> <hash_inicial>` → la calibración de la prueba ampliada (§4 🔒7). Rama: si T2 no llegó a sus pasos 1 y 2, los archivos de `<TMP>` que esos pasos crean no existen y (d) a (g) se declaran no aplicables (ADVIERTE), como el paso 5. Una auditoría que solo confirmó no auditó.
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
5. **Validación de la ficha:** primero `<MEDIR>` con `--comando='test -f ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R; echo "rc $?"'` → `rc 0`; luego `<MEDIR>` con `--comando='Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --validar=<LOG>; echo "rc $?"'` → `valida 50_documentacion/encargos/202612/20261217_avances_y_alertas / rc 0`. Código 1: se corrigen las claves desde el detalle y se valida otra vez (un reintento); si persiste, se declara en `## Cierre`. Script ausente o código 2: `ficha: no validada (<causa>)` en `## Cierre`.
6. **Privacidad del expediente:** `<MEDIR>` con `--comando='bash <TMP>/privacidad.sh 50_documentacion/encargos/202612/20261217_avances_y_alertas'` → `rut_codigo=1 raya=0 rutas_codigo=1`; y una lectura del log y de los anexos confirma que no traen filas de datos ni nombres de personas. Un RUT se reemplaza por un conteo o un hash antes del commit, y la sustitución se declara en `## Cierre`. Con `raya` distinta de 0, el log no se edita: se declara en `## Cierre` (ADVIERTE). Si un anexo propio da coincidencia de ruta, se reemplazan en él la raíz y la carpeta personal por `<RAIZ>` y `<HOME>` con la herramienta de edición, se declara y se mide otra vez; si la coincidencia está en el log o persiste, se declara en `## Cierre`.
7. **Verificación del archivo** (exenta de pre-registro: sus valores esperados los fija esta regla, y una línea `esperado:` propia alteraría el conteo que mide; van como líneas `dato:`): `wc -c < <LOG>` y `wc -l < <LOG>` (sin `ls -l`, que trae la cuenta del titular; su salida va solo al reporte, §10); `head -1 <LOG>` = `---`; el archivo termina en salto de línea (`[ "$(tail -c 1 <LOG> | wc -l)" -eq 1 ] && echo fin_ok`, para que `wc -l` cuente bien); `grep -c '^### FASE' <LOG>` = 4 (FASE 0, 1, 2 y R; una tarea no ejecutada aporta igual su sección con `Estado: no ejecutada`); paridad: `grep -c '^esperado:'` más `grep -c '^- faltante: esperado de'` = `grep -c '^obtenido:'`; `grep -c '^## J' <LOG>` = 1 con el bloque relleno; y `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/medir.R --revisar=<LOG>`, cuya línea va como `dato:`. Si un conteo difiere, lo faltante se anexa dentro de `## Cierre` como `- faltante: <FASE N o línea>` con su estado real (nunca como sección `###` después del cierre); el chequeo de secciones se da por cumplido cuando lo contado más esas líneas iguala lo esperado. Un `obtenido:` faltante se repone, en la línea siguiente a su `- faltante:`, como `obtenido: no_medible (faltante: <qué>)`; un `esperado:` faltante se declara con `- faltante: esperado de <qué>`. Las mediciones de este paso van en líneas `dato:`, nunca con `esperado:` ni `obtenido:`; las que se escriben en `## Cierre` después de medir llevan `(escrito después: FASE L)`, declarado. No se ajusta el conteo de otro modo. Cada `esperado:` hecho fuera de `medir.R` que este encargo no declaró como excepción (§0.4) es una fila de origen `ejecucion` del registro.
8. **Índice y commit, siempre:** `git add --` del log y de cada archivo de `<A>`; `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --escribir` **después** del `git add` del log; `git add -- 50_documentacion/encargos/50_indice_encargos.md` si `git status --porcelain --no-renames -- 50_documentacion/encargos/50_indice_encargos.md` no está vacío. Luego `git diff --cached --no-renames --name-only` (comando simple) igual a esa lista y `git commit -m "docs(log): avances y alertas en el motor (sesion 36)" -- <esa lista>`. Sin `esperado:`.
9. **Estado de cierre declarado:** hash del `docs(log)` (`git log -1 --format=%h`), en el reporte, nunca en el log. Luego `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>` para el bloque 80/20 del reporte (§10).

---

## 9. Plantillas del log (protocolo §4, v1.16)

### 9.1 Ficha (YAML al inicio del archivo)

```yaml
---
expediente: 50_documentacion/encargos/202612/20261217_avances_y_alertas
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

Título `# Log: pestaña «Avances y alertas» con avances, prioridades y la opción «Todos» (sesión 36)`; meta en una línea: «La pestaña Avances y alertas del motor queda instalada con el diseño aprobado; lo publicado solo cambia en el bloque `alertas`, con sus columnas previas idénticas»; fecha (la hora del paso 1); repo y rama (`main`); `EXPEDIENTE:` y `ORIGEN:` (ninguno); ENTORNO (estación Windows, bash de Git para Windows, R con la versión medida en H2 y biblioteca global, raíz del repositorio, lanzamiento con herdr en modo automático de permisos); `EJECUCIÓN:` y `ESTIMACIÓN:` copiadas de este encargo y la orquestación real de la sesión (`subagentes usados: 0, por contrato`); `AUDITORÍA DE REDACCIÓN:` copiada de este encargo; «FASE −1: no aplica (modo automático de permisos)»; la línea `- **Grafo:** T1 (avances, prioridades, pestaña, prueba ampliada, README y decisión); T2 (regeneración, verificación y commit del motor) requiere T1; FASE R y FASE L fuera del grafo`; «sin subagentes»; topes (3, 2, 1); «`<TMP>` y `<TMPW>`: medidos en FASE 0» (sin su valor).

### 9.3 Rótulos de cada sección `### FASE N`

Los títulos son literales: `### FASE 0: arranque, log, punto de retorno y calibraciones`, `### FASE 1: T1, avances, prioridades, pestaña, prueba ampliada, README y decisión`, `### FASE 2: T2, regeneración, verificación y commit del motor` y `### FASE R: auditoría y reparación`. Con el rótulo en la línea y «ninguno» cuando no hay: Estado; Commits; Cambios sustantivos; Verificación (las líneas `medir:`, `esperado:` y `obtenido:`); Alcance; Regresión; Subagentes («sin subagentes»); Bugs; Decisiones autónomas (con la alternativa descartada y su reversibilidad); Errores propios (`EP-NN`); Defectos del encargo (`DE-NN`: cita, qué ocurrió, qué debió decir, tipo); Fricciones de entorno (`FE-NN`, viñeta sangrada `  - <qué> → <cómo se sorteó o por qué congeló>`); Intervenciones humanas (viñetas sangradas `  - <hora> <qué>`); Desviaciones; Dudas (contexto, pregunta CERRADA, qué quedó bloqueado). Las líneas con prefijo `- duda: ` e `- intervencion: ` van solo en `## Cierre`.

### 9.4 `## Cierre` (FASE L)

Un punto por línea, con su número y su rótulo literal al comienzo:

1. Resumen:
2. Inventario de commits: (`git log <hash_inicial>..HEAD --oneline`, una línea por commit, rotulada con su fase)
3. Auditoría de FASE R: tabla (o referencia) con el veredicto.
4. Verificación de invariantes: debajo, una sola línea por invariante, `- 🔒N <nombre>: PASA` o `- 🔒N <nombre>: FALLA (<evidencia>)`, y `FALLA (no medido: <causa>)` para el que no se pudo medir.
5. Decisiones del titular registradas: las de §2 (D36-12, D36-13, D36-14, D36-15 y D36-6; sin push, PowerShell y pipeline a cargo de Claude Code) y las que tome durante la corrida.
6. Estado de cifras: payload del motor idéntico al de `<H0>` salvo el bloque `alertas`, con sus columnas previas idénticas y los conteos de las nuevas (🔒1, con las líneas de `slep.sh` y `alertasv.sh`); vista de trayectorias idéntica (🔒1, `trayv.sh`); el conjunto D-C1 sin cambio (🔒1, `conjunto.sh`); datos versionados intactos (🔒6); pruebas F1 a F4, spot-check, alertas ampliada, cobertura vacía, trayectorias y las dos de #22 (🔒7), y la calibración de la prueba ampliada con las reglas de `<H0>`. Sin nombres de establecimientos: se citan etiquetas, RBD y conteos (traspaso v35 §12).
7. Dudas y pendientes consolidados: una línea `- duda: ` por cada duda, con su pregunta cerrada intacta, más los BLOQUEA y los REPARA abiertos; y los pendientes para el traspaso: «la forma de la pestaña (narrativa, tarjetas, tabla, CSV y selector) no tiene prueba automática: la revisó la sesión redactora en un navegador y la aprobó el titular; Claude Code la resguarda por md5 (🔒8)»; «`slep_simce_adecuado` y `slep_idps` adoptan la misma línea editorial en sus sesiones (documento del Project `claude/linea_editorial_alertas.md`), y cada uno revisa su propio invariante de niveles»; «el contrato v1 no describe el bloque `alertas` (#25)».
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
- Cifras críticas: <payload idéntico al de `<H0>` salvo el bloque `alertas`, con sus columnas previas idénticas, 3/5/3 alertas por prioridad y 2/4/1 avances; vista idéntica; conjunto D-C1 sin cambio (evidencia: 🔒1) | alterado: cuál y por qué>; pruebas <verdes | cuál falló>; prueba ampliada en rojo con las reglas de `<H0>` <sí | no>.
- Decisiones autónomas de mayor riesgo: hasta 3, irreversibles primero, cada una con la alternativa descartada.
- Desviaciones respecto del encargo: <dónde lo ejecutado difiere de lo escrito | ninguna>.
- Calidad del encargo: <N> defectos (<tipos>); escapo_a: <capa o revisor por defecto> | ninguno.
- Dudas abiertas: <N>; las 3 más bloqueantes con su pregunta cerrada.
- Errores propios: <N> registrados; los que costaron más de un turno.
- Qué debe verificar el revisor por sí mismo: <como mínimo, `git show --stat` de T1 y T2, las reglas de avances y de prioridad de `10_utils/10_alertas.R` contra la decisión del 2026-12-17, y que el template commiteado sea el del parche (md5 de §3)>.
- No publicado / queda al usuario: sin push por contrato (lo publica el titular después de la evaluación).
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración <hh:mm> (ficha; activa <min | no_medible>); compactaciones de contexto <n>.
```

Las tareas de «Estado por tarea» se separan con `;`. Una tarea congelada o no ejecutada se escribe `T2 no ejecutada (depende de T1)`, `T2 no ejecutada (rama de paquetes)` o `T1 congelada (<condición>)`.

---


## 10. Reporte final

- **Primera línea, sin excepción:** la salida literal de `ls -l <LOG>` y de `wc -l < <LOG>` y el hash del commit `docs(log)` (el reporte no se versiona).
- **Segundo bloque:** el bloque J copiado tal cual del log.
- Después: las líneas de `slep.sh`, `alertasv.sh`, `trayv.sh` y `conjunto.sh` de T2, la de `pipeline.sh`, la de `aviso.sh`, la de `reglas23.sh`, la de `calib23.sh`, la de `pruebas.sh`, la de `alertas.sh`, la de `cobertura.sh`, la de `tray.sh` y la de `pruebas22.sh`, en una línea cada una; verificaciones con evidencia; pendientes; todo residuo con sus rutas; la carpeta temporal para que el titular la borre, en su forma de Windows (`<TMPW>`; el reporte no se versiona); todo comando que el reporte proponga al titular va en PowerShell, con `Set-Location -LiteralPath 'C:\GitHub\slep_categoria_desempeno'` y, si corre R, con `$env:RENV_ACTIVATE_PROJECT='FALSE'` y `Rscript --no-init-file` (fila «PowerShell» de §2); y «lo que falló o sorprendió; si nada, decirlo explícitamente».
- **Bloque 80/20, antes de la última línea:** la salida estándar, literal, de `Rscript --no-init-file ../herramientas_dev/encargos_autonomos/98_indexar_encargos.R --repo=. --resumen=<LOG>`, corrida después del commit `docs(log)`. Claude Code no la redacta ni la edita. Si el indexador falta o sale con un código distinto de `0`, esa posición dice `bloque 80/20: no derivado (<causa>)`.
- **Última línea, literal y obligatoria** (la ruta, el hash y `<N>` se copian de la primera línea):

```text
→ Sesión redactora: lee completo `50_documentacion/encargos/202612/20261217_avances_y_alertas/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261217_avances_y_alertas/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
```

---

## 11. Exclusiones de la cadena (con su razón)

- **Push:** lo hace el titular después de leer la evaluación del log; con él, GitHub Pages publica el motor.
- **Productos hermanos:** `slep_simce_adecuado` y `slep_idps` adoptan la línea editorial en sus propias sesiones («nuevo pendiente:» ya entregado).
- **Segunda parte del #22:** la ingesta de la base nacional 2026 espera que la Agencia publique la base; cuando llegue, la pestaña muestra avances y alertas de todo el país sin cambiar su código.
- **Nombres de establecimientos con ñ:** esperan que `slep_ficha_establecimiento` fije el md5 de sus reglas; van en un encargo propio.
- **Documentación (#25):** contrato v2 (con el bloque `alertas`), suite y `gobernanza_datos.md`, fuera de este encargo.
- **Deudas del kit y de la ordenación (#16, #17, #26, #11, #12):** van a una sesión BIBLIOTECA.

---

## 12. Mensaje de lanzamiento

El titular lanza Claude Code con herdr en la raíz del repositorio, con el modelo `claude-opus-5-5`, el esfuerzo `high` y el modo automático de permisos (todo `Rscript` del encargo lleva `--no-init-file`, así que renv no se activa). El mensaje es:

```text
Ejecuta el encargo 50_documentacion/encargos/202612/20261217_avances_y_alertas/50_encargo.md.
La primera llamada a la shell es la de mktemp.
Memoria automática de Claude Code: apagada.
Lanzado con herdr: modelo claude-opus-5-5, esfuerzo high, modo automático de permisos. Sin push.
```

---

## Anexo de auditoría de redacción
- Nivel: 3 (puntaje 5: C1, C2, C8; según puntaje)
- Rondas: 3 de 3 (ronda 1: un revisor con los papeles de conformidad, técnico y simulación, que corrió la secuencia completa con `medir.R` en un clon de `<H0>`; el primer lanzamiento de esa ronda terminó por un error de la API sin informe y se relanzó; ronda 2: el mismo papel sobre las correcciones y sobre la capa de orientación de D36-15, aprobada entre la ronda 1 y la 2, con revisión de la pestaña en Chrome sin interfaz; ronda 3: el mismo papel sobre las correcciones de la ronda 2)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, no_reejecutables 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: D36-12 (alertas con la línea editorial común), D36-13 (diseño aprobado), D36-14 (invariante de niveles acotado), D36-15 (orientación de uso), D36-6 (R 4.5.2), pipeline a cargo de Claude Code, lanzamiento con herdr en modo automático de permisos, sin push, commits sin atribución, comandos en PowerShell, sin raya larga; instrucciones del traspaso v35 §12
- Ronda 1: BLOQUEA 0, CORREGIR 3, MENOR 6
- Ronda 2: BLOQUEA 0, CORREGIR 5, MENOR 5
- Ronda 3: BLOQUEA 0, CORREGIR 0, MENOR 2
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 5
- Límite declarado: lo que no corre en el contenedor Linux de la sesión redactora se mide en la estación: R 4.5.2 de Windows con su biblioteca y el aviso de `fs` (T2 paso 3, con rama), el texto de la línea `Regla:` de `calib23.sh` con el R de la estación (tiene rama), la conversión de rutas de Git Bash en los argumentos de `parse.sh`, `calib23.sh`, `plantar.sh` y `alertasv.sh`, los fines de línea CRLF que `writeLines` deja en `al_plantado.html` (los tolera `readLines`), la sonda de entorno, `cygpath`, la cadena Rscript y bash de Git para Windows de `medir.R`, el clasificador del modo automático y la validación de la ficha, el índice y el bloque 80/20 de FASE L. La forma de la pestaña no tiene prueba automática: la revisaron la sesión redactora y el revisor en Chrome sin interfaz, y en la estación la resguardan los md5 de §3 y 🔒8
- Condición de la sesión: completa

Hallazgos y correcciones. Ronda 1, CORREGIR: CF-01, el texto del invariante decía «la única cifra conjunta», y «Todos» junta también el cambio, las tarjetas y los conteos por comuna (la decisión, el README y las notas del motor ahora dicen «solo conteos de establecimientos, nunca distribuciones, porcentajes ni matrícula»); TEC-01, «y 2 una alerta» sin verbo concordado; TEC-02, concordancias latentes («todos en» con 1, «(1 establecimientos)», «los N filas»). MENOR corregidos: CF-02 (una «y» en §0.3 punto 2), CF-03 (descripción de `pruebas22.sh`), TEC-03 (`verificar_alertas.R` cuenta por separado prioridad sin alerta y alerta sin prioridad), TEC-04 (nota en §0.1 punto 6 sobre lo que resume `alertas.sh`), TEC-05 (README) y TEC-06 («el único … avances primero»). Ronda 2, CORREGIR: TEC-07, el nombre abría el establecimiento en el nivel global y no en el de la fila; TEC-08, en «Todos» el grupo sin categoría contaba un establecimiento con categoría en el otro nivel; CF-06, el panel afirmaba sin fuente que el PME es obligatorio solo en Medio-Bajo e Insuficiente (quitado); CF-04, §9.4 no listaba D36-15; CF-05, la fila D36-13 de §2 apuntaba al punto 6 de la decisión. MENOR corregidos: TEC-09 (frase de los sin categoría), CF-07 («no por sí sola una sanción», coherente con la cautela legal del panel), TEC-10 (el caso plantado dispara los tres conteos de la tercera línea), TEC-11 (README) y CF-08 (las tarjetas también cuentan cada nivel). Ronda 3: todas las correcciones verificadas en el texto, en una simulación con `medir.R` (89 de 89 esperados iguales, salvo `avisos 0` previsto) y en Chrome; MENOR-1 (`motivosSinCat` recorría también los establecimientos excluidos del grupo) y MENOR-2 (líneas largas en el README, la decisión y un comentario del paso 33) los corrigió la sesión redactora después de la ronda 3, y verificó con `medir.R` sobre un clon nuevo los esperados que cambian (apply, 11 anclas, `parse_ok`, reglas, calibración, árbol, `diff --cached`, 🔒8, las dos calibraciones del bloque `alertas`, las cuatro de 🔒1, las cinco de 🔒7, árbol de T2 y FASE R (c) y (f): 26 de 26 iguales). Los revisores reportaron errores propios en sus copias (selectores de Playwright mal armados, una función auxiliar que partía comandos en `|`, un esperado transcrito de otra columna), sin efecto sobre el borrador.

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| condición 2 (comparación de `<H0>` con `fff24d3`) | sin caso propio: misma forma que la comparación calibrada en los encargos anteriores | no aplica | si (`0` en el clon, revisores) |
| condición 2 (árbol de las precondiciones) | `arbol_plantado.txt` | si (`arbol 2`) | si (`arbol 0` en el clon) |
| condición 3 (kit) | sin caso: comparación de blobs fijados | no aplica | si (blobs iguales a los de §3, revisor) |
| condición 4 (anclas, H4) | `anclas.sh` después del parche | si (siete valores distintos) | si (11 valores de `<H0>`, clon) |
| condición 5 (piezas) | `extraer.sh` con una pieza inexistente | si (md5 del archivo vacío) | si (32 md5 iguales a §7, tres revisores) |
| condición 7 (`git apply --check`) | sin caso propio: código del comando | no aplica | si (`rc 0` en el clon) |
| T1 paso 3 (md5 instalados) | `anclas.sh` antes del parche | si (valores de `<H0>`) | si (columna «después (T1)», clon) |
| T1 paso 4 (`aviso.sh`) | la constante en 2025L y 2024L en copias | si (`avisos 1`; `detencion 1`) | si (`avisos 0 detencion 0` con 2026L) |
| T1 paso 5 (prueba ampliada) | `calib23.sh` con las reglas de `<H0>` | si (`alertas_vieja_rc 1`, línea `Regla:` del primer caso) | si (`reglas OK: 36 … y 10 …` con el parche; `alertas_rc 0` tras T2) |
| T2 paso 3 (pipeline) | sin caso propio: código y pasos de `run_all()` | no aplica | si (`rc 0`, 5 pasos OK, `anio_en_curso 0`, `Avances: 7 filas con avance`, clon; `avisos 1` es el de la estación) |
| 🔒1 motor | referencia contra sí misma; motor de `053656f` en los dos sentidos | si (`previas distintas`; `agregadas 3057 de slep nuevo 720`) | si (`resto distinto: alertas` y todo lo demás idéntico tras T2, clon y revisores) |
| 🔒1 bloque `alertas` | copia del motor de `<H0>` con una cifra de `seg` cambiada, avances en filas con alerta y prioridades desalineadas (`plantar_alertas.R`) | si (`previas distintas`; 11, 1 y 11 en los tres conteos) | si (`previas identicas`, 3/5/3 y 2/4/1, ceros tras T2; el ida y vuelta del JSON sin cambio da `previas identicas`) |
| 🔒1 vista | vista de `<H0>` con una cifra y el primer año cambiados | si (`resto distinto: anios`, `previas distintas`) | si (`resto identico`, referente 936 igual) |
| 🔒1 conjunto | sin caso propio: lo calibró `20261216_slep_dc1_cartera` | no aplica | si (`sleps_2027 9 \| md5 af0f5c2f…`, clon) |
| 🔒2 segunda señal | `senal_plantado.jsx` con altura 8 | si (`senal 5`) | si (`senal 6` antes y después del parche) |
| 🔒3 atribución | `atrib_plantado.txt` | si (`atribucion 1`) | si (`atribucion 0`, identidad neutra) |
| 🔒4 privacidad del staging | `staged_plantado.txt` armado con `printf` | si (`rut 1 atribucion 1`) | si (`rut 0 atribucion 0`) |
| 🔒5 alcance | `alcance.sh ce65caa c5a1b16` | si (`fuera 17`) | si (`fuera 0` tras T1 y T2) |
| 🔒6 datos | `git diff` entre `ce65caa` y `c5a1b16` | si (dos líneas) | si (vacío) |
| 🔒7 pruebas | sin caso propio salvo la prueba ampliada (fila de T1 paso 5) y la calibración de `tray.sh` antes del pipeline | no aplica | si (las cinco en verde tras T2, clon y revisores) |
| 🔒8 interfaz | md5 de `senal_plantado.jsx` | si (md5 distinto) | si (tres md5 de `<H0>` antes de T1; los del parche desde T1) |
| FASE R (f) pestaña instalada | `git grep` sobre `<hash_inicial>` | si (vacío en `<H0>`) | si (`:7 / :7` en `HEAD`) |
| privacidad (FASE L paso 6) | expediente plantado con `printf` | si (`rut_codigo=0 raya=1 rutas_codigo=0`) | si (`1 0 1` en los encargos anteriores) |

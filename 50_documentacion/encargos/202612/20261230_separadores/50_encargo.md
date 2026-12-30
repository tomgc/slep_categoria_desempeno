# Encargo autónomo dirigido por meta: separadores y palabras completas en el motor

> Los puntos medios, las rayas largas y las abreviaturas que quedaban en la cabecera,
> la tarjeta de cada establecimiento y «Comparar territorios» pasan a comas, paréntesis,
> dos puntos y palabras completas. Ningún dato cambia. Todo el código y los textos vienen
> escritos y probados.

## 0. Contrato

- **Meta:** que ningún texto visible del motor publicado use puntos medios ni rayas largas como separador, con la forma de la maqueta que aprobó el titular, sin cambiar ningún dato, con su prueba y su decisión versionadas.
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261230_separadores`; ORIGEN: ninguno
- **MARCO:** `../herramientas_dev/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- **ENTORNO:** la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz del repositorio `slep_categoria_desempeno`; el kit es su carpeta hermana. R 4.5 con la biblioteca global (decisión D36-6): todo `Rscript` va con `--no-init-file`. Red solo para `git fetch`, `git push`. Nadie está mirando
- **EJECUCIÓN:** celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** 13 min (rango 11.5 a 18.5; celda C-INS con el modelo anterior de la celda, n = 35 encargos)
- **AUDITORÍA DE REDACCIÓN:** nivel 2 (puntaje 3: C4 y C8); anexo al final
- **PUSH:** autorizado, con el mensaje de lanzamiento: `git push origin main`, si las PRUEBAS dan `fallan 0`, los candados 🔒 1 a 🔒 4 pasan y la FASE R queda en APROBADO o en APROBADO CON ADVERTENCIAS
- **Grafo:** T1 → T2 → T3
- **PEDIDOS:** #31

En lo que sigue, `<EXP>` es el expediente, `<A>` es `<EXP>/anexos`, `<K>` es
`../herramientas_dev/encargos_autonomos` y `$T` es una carpeta del temporal.
Se crea en FASE 0: `mkdir -p "${TMPDIR:-/tmp}/separadores"`, y todo comando que
la use abre con `T="${TMPDIR:-/tmp}/separadores";`, porque las variables no
pasan de una llamada a otra.

**INSUMOS.** En `<A>`: `50_codigo.patch`, `50_md5_codigo.txt`, `50_md5_documentos.txt`, `50_correr.sh`, `50_verificar_datos.R` y `50_0_entorno_esperado.txt`. Los cinco archivos de T3 ya están escritos en su ruta definitiva, sin commit.

**ALCANCE.** Por tarea, en la sección 5. En todas, `<A>/` y el log.

**PRUEBAS.** `T="${TMPDIR:-/tmp}/separadores"; bash <A>/50_correr.sh pruebas "$T"`,
con `medir.R --timeout=900` y en segundo plano, esperado
`pruebas 12 | fallan 0 | sin navegador 0`. Corren a la vez. Una prueba que falla
se nombra en una línea propia; su salida completa queda en `$T`. Si falla por la
carga de correr juntas (un tiempo agotado, un archivo ocupado), se repite sola y
vale ese resultado. Con `sin navegador 1` se repite sola `test_resumenes.R`, que
también termina así si el navegador no alcanza a responder. Si sigue igual, no es
una falla: se anota como duda y se sigue, también con el push, porque el 🔒 1
comprueba que la página es la misma que pasó esa prueba en la sesión redactora.

**Condiciones de detención.** Solo esta congela algo:

1. `50_verificar_datos.R` da `no previsto` mayor que 0 en T2 → T2 no se commitea, T3 no corre y no se publica. Razón: cambió un dato ya publicado sin que el titular lo aprobara, y el push lo haría público. `docs/` queda sin commitear y se anota como residuo.

Cualquier estado, conteo o resultado no enumerado aquí se resuelve con la escala de
decisión del marco, se anota y se sigue.

**Autorizaciones,** que el titular da al lanzar este encargo: aplicar
`<A>/50_codigo.patch` con `git apply --index`; regenerar `40_salidas/` y `docs/`
con el pipeline; y `git push origin main` con las condiciones de la línea PUSH.
Nada más de esta clase. En particular, no: borrar, forzar un push, instalar
paquetes ni tocar otro repositorio.

## 1. Estado de partida

- El repositorio está en `f566d6f`, igual a `origin/main`. Lo que no está versionado es este expediente y los cinco archivos de T3: dos modificados y tres nuevos, uno de ellos una imagen (hipótesis, se mide en H1 y H2).
- «Avances y alertas» y los resúmenes ya no traen puntos medios ni rayas largas; las otras dos vistas y la cabecera, sí (fuente: `tests/test_resumenes.R` con la regla nueva sobre el motor publicado, sesión redactora).
- El bloque transpilado de la plantilla sale de `33_app.jsx` con el transpilador 8.1.5, el mismo de los encargos anteriores (fuente: transpilación en la sesión redactora). Aquí no se vuelve a transpilar: lo cubre el md5 de los dos archivos.
- El cambio se aplicó sobre una copia de lo publicado, en Linux con R 4.3: pipeline, doce pruebas y comparación de datos dieron los valores que este encargo espera (fuente: corrida completa de la sesión redactora). En Windows con R 4.5 se mide en T2 (hipótesis, se mide en T2).

## 2. Decisiones que rigen

| decisión | dónde se aplica |
|---|---|
| Maqueta de separadores aprobada (titular, 2026-12-30, #31) | T1; `test_resumenes.R`, parte 4; T3 la versiona con su decisión |
| Las cifras de 2026 y de años anteriores no cambian | 🔒 1 y 🔒 2: los diez bloques de datos son idénticos |
| Textos de producto: sin « · », sin rayas largas, sin «peor situación», sin mayúsculas sostenidas, porcentajes sin espacio, palabras completas | los textos que instala T1 |
| Ninguna referencia a las herramientas con que se produjo, tampoco en los metadatos de una imagen (`20261230_decision_sin_referencias_a_herramientas.md`) | T3: la maqueta va sin metadatos; se mide en la FASE R |
| Lo lento corre a la vez (titular, 2026-12-30) | PRUEBAS |
| R 4.5 con la biblioteca global, sin renv (D36-6) | ENTORNO |

## 3. Invariantes (🔒)

Se miden en la FASE R. En esta tabla, `\|` es la barra vertical y `<H>` es el
`hash_inicial`, el último commit de FASE 0.

| 🔒 | por qué | comando y valor |
|---|---|---|
| 1. Solo cambia lo aprobado, y la página es la probada | Son datos públicos | el comando de T2, punto 2, con su valor. Control: el mismo comando con el motor de `05f2f69` como primero (`git show 05f2f69:docs/index.html`) termina en código `1`, con `no previsto 1` |
| 2. La vista de trayectorias no cambia | Es parte de los conteos | `md5sum docs/trayectorias.html \| cut -c1-32`, `18adb5dd0169de827d267be92f25bf69`. Control: con `docs/index.html` da otro valor |
| 3. Los insumos y el resto del pipeline no se tocan | Están certificados | `git diff --name-only <H>..HEAD -- 00_run_all.R 10_utils 20_insumos 30_procesamiento \| wc -l \| tr -d ' '`, `2`, los de `<A>/50_md5_codigo.txt`. Control: sin rutas después de `--` da más |
| 4. Ningún RUT en el log ni en los anexos | Ley de datos personales | `cat <EXP>/50_log.md <A>/* \| grep -acE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]'`, `0`. Control: sobre `printf '%s%s\n' 12.345.678 -5` da `1` |

## 4. FASE 0

Los pasos del marco, sección 5. En el paso 3 se commitean el encargo y sus
anexos; los cinco archivos de T3 quedan para esa tarea. En el paso 4, con `medir.R`:

- **H1:** `git branch --show-current; git rev-list --count origin/main..HEAD; git rev-list --count HEAD..origin/main`, esperado `main / 1 / 0`: el único commit de más es el de este encargo.
- **H2:** `git status --porcelain --untracked-files=all | grep -v 20261230_separadores/ | cut -c4- | sort | xargs md5sum | cut -c1-32 | sort | md5sum | cut -c1-32; sed 's/ .*//' <A>/50_md5_documentos.txt | sort | md5sum | cut -c1-32`, esperado `584c3cba7769d1d04288b0b756c6bcac / 584c3cba7769d1d04288b0b756c6bcac`: lo que no está versionado es justo los cinco archivos de T3, con el contenido esperado. Con otro valor, `git status --porcelain` y `md5sum -c <A>/50_md5_documentos.txt` dicen cuál; un archivo ajeno es residuo, y un documento distinto se commitea igual en T3, como duda.
- **H3:** `git diff --stat f566d6f HEAD -- . ':!50_documentacion/encargos' | wc -l | tr -d ' '`, esperado `0`. Con otro valor, otra sesión publicó algo: si `git apply --check <A>/50_codigo.patch` pasa, se sigue.
- **H4:** `Rscript --no-init-file <K>/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=<A>/50_0_entorno_esperado.txt | tail -1`, esperado `comparadas: 7 | difieren: 0`. La versión mínima de la consola para este modelo es la 2.1.354.

## 5. Tareas

### T1: el código y sus pruebas

ALCANCE: las rutas de `<A>/50_md5_codigo.txt`. Subagentes: 0.

1. Lo publicado hoy, para comparar después: `T="${TMPDIR:-/tmp}/separadores"; git show HEAD:docs/index.html > "$T/motor_antes.html"; grep -c 'Uint8Array.from(atob' "$T/motor_antes.html"`, esperado `1`.
2. `git apply --index <A>/50_codigo.patch; echo $?`, esperado `0`, y `md5sum -c --quiet <A>/50_md5_codigo.txt; echo $?`, esperado `0`. La suite no cambia.
3. `git diff --cached --name-only | wc -l | tr -d ' '`, esperado `3`. Commit, sin rutas después de `--` porque el índice ya es exactamente la tarea: `feat(motor): sin puntos medios ni rayas largas y con palabras completas`. Se anota `--anotar=regresion --texto='las PRUEBAS corren en T2, sobre el motor regenerado'`.

### T2: el motor

ALCANCE: `docs/index.html`, `docs/trayectorias.html` y `40_salidas/` (ignorada). Subagentes: 0.

1. `T="${TMPDIR:-/tmp}/separadores"; bash <A>/50_correr.sh pipeline "$T"`, con `--timeout=900` y en segundo plano, esperado `Ejecutados: 30, 31, 32, 33, 35 / SLEP 45 (filas 405), referente 9 filas / codigo 0`.
2. `T="${TMPDIR:-/tmp}/separadores"; Rscript --no-init-file <A>/50_verificar_datos.R "$T/motor_antes.html" docs/index.html 2>/dev/null`, esperado `bloques iguales 10 de 10 | no previsto 0 | pagina antes 75982dc9f53daceca80bd8469809bd34 | pagina a040da7c492a56c49e96d78e8d7b7870`. Con `no previsto` mayor que 0: condición 1. Con otra `pagina` y `no previsto 0`, el motor no es el que se probó: se busca la causa y no se publica.
3. Las PRUEBAS. `$T/pruebas_detalle.txt` se copia a `<A>/50_pruebas.txt`: son doce líneas de resultados, sin datos personales, y entra con el commit del log. Con `fallan` mayor que 0 se busca la causa: si es del entorno, T2 se commitea; si es del motor, no. En los dos casos se sigue con T3 y no se publica. Se anota `--anotar=regresion` con el resultado.
4. `git status --porcelain -- docs | tr -d ' '`, esperado `Mdocs/index.html`. Commit: `feat(deploy): motor con los separadores nuevos`.

### T3: la decisión y el registro

ALCANCE: las rutas de `<A>/50_md5_documentos.txt`. Subagentes: 0.

1. `md5sum -c --quiet <A>/50_md5_documentos.txt; echo $?`, esperado `0`.
2. `git add -- $(cut -c35- <A>/50_md5_documentos.txt); git diff --cached --name-only | wc -l | tr -d ' '`, esperado `5`. Commit, también sin rutas: `docs(proyecto): decision y maqueta de separadores, y evaluacion del encargo anterior`.

## 6. Lo que la FASE R mira además

- El caso plantado, con `medir.R`: `T="${TMPDIR:-/tmp}/separadores"; Rscript --no-init-file tests/test_resumenes.R "$T/motor_antes.html" > "$T/plantado.txt" 2>&1; echo $?; grep -c 'textos fijos (punto medio)' "$T/plantado.txt"`, esperado `1 / 1`. Con `3` en la primera línea no respondió el navegador: se repite una vez.
- La imagen, con `medir.R`: `grep -a -c c2pa 50_documentacion/andamios/20261230_maqueta_separadores.png; grep -a -c IHDR 50_documentacion/andamios/20261230_maqueta_separadores.png`, esperado `0 / 1`.
- Las PRUEBAS, otra vez, solo si algo cambió después de T2: T3 no toca código.
- `git diff --name-only <H>..HEAD` está en los ALCANCE.
- La lectura de los diffs: que cada texto cambiado diga lo mismo que antes, que no quede una coma o un paréntesis sin cerrar cuando falta un dato, y que la decisión describa lo instalado.

## 7. Fuera de este encargo

| qué | por qué |
|---|---|
| Los separadores antiguos de `slep_idps` y `slep_simce_adecuado` | los lleva la sesión de cada producto |
| Los expedientes, los traspasos y la historia de git (#37) | los lleva la sesión del kit |
| Calbuco y Requínoa | sin resolución publicada de su apelación |
| #6, #9, #11, #12, #16, #17, #26, #30, #32 y #33 | son del kit, de otra máquina o de otros repositorios |
| `ESTADO.md`, el backlog y el traspaso | los escribe el cierre de la sesión |

## Anexo de auditoría de redacción

- Nivel: 2 (puntaje 3: C4 y C8)
- Rondas: 1 de 3 (un revisor independiente, que cumplió los tres papeles: conformidad, técnico y simulación)
- Capa 1: `resumen | premisas 0 | cifras 0 | bloques 0 | bash 0 | secretos 0 | modelo 0 | no_reejecutables 0`; `--simular` código 0; `--anexo` código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: las de la sección 2
- Ronda 1: BLOQUEA 0, CORREGIR 3, MENOR 5
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 3
- Límite declarado: nada corrió en Windows ni con R 4.5; se mide en T2. El encargo completo, de la FASE 0 a la FASE L y el push a un remoto local, se corrió en Linux con R 4.3 después de corregir. Las correcciones de la ronda no las vio otro revisor: las cubren las pruebas, los defectos plantados y esa corrida. El esfuerzo es `high` por ser el piso de la celda
- Condición de la sesión: completa

Control positivo, corrido sobre la versión que se entrega:

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| 🔒 1, `50_verificar_datos.R` | el motor publicado en `05f2f69`, con otras alertas | `no previsto 1`, código `1` | `no previsto 0` |
| `test_resumenes.R`, parte 4 | el motor publicado antes; un punto medio o una raya en la celda y en la cabecera de la comparación, en el selector, en un título emergente y en la tarjeta desplegada | falla en los seis | los textos de las tres vistas |

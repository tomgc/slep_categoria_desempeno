# Encargo autónomo dirigido por meta: criterios de avances y alertas, y nombres de establecimientos

> Todo establecimiento en Insuficiente queda en prioridad crítica, aparecen
> «Siempre en Medio-Bajo» y «Alcanzó su mejor categoría», y los nombres del país
> dejan de ir en mayúsculas. Ninguna categoría, conteo ni porcentaje cambia. Todo
> el código y los textos vienen escritos y probados.

## 0. Contrato

- **Meta:** que el motor publicado ordene los avances y las alertas con los criterios que aprobó el titular y muestre bien escritos los nombres de los establecimientos, sin cambiar ninguna categoría ni conteo, con sus pruebas y sus decisiones versionadas.
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261230_criterios_y_nombres`; ORIGEN: ninguno
- **MARCO:** `../herramientas_dev/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- **ENTORNO:** la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz del repositorio `slep_categoria_desempeno`; el kit es su carpeta hermana. R 4.5 con la biblioteca global (decisión D36-6): todo `Rscript` va con `--no-init-file`. Red solo para `git fetch`, `git push` y, si falta, instalar el paquete `yaml`. Nadie está mirando
- **EJECUCIÓN:** celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** 13 min (rango 11.5 a 18.5; celda C-INS con claude-opus-5-5, modelo anterior de la celda, n = 35 encargos)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 5: C1, C4 y C8); anexo al final
- **PUSH:** autorizado, con el mensaje de lanzamiento: `git push origin main`, si las PRUEBAS dan `fallan 0`, los candados 🔒 1 a 🔒 4 pasan y la FASE R queda en APROBADO o en APROBADO CON ADVERTENCIAS
- **Grafo:** T1 → T2 → T3
- **PEDIDOS:** #38, #39

En lo que sigue, `<EXP>` es el expediente, `<A>` es `<EXP>/anexos`, `<K>` es
`../herramientas_dev/encargos_autonomos` y `$T` es una carpeta del temporal.
Se crea en FASE 0: `mkdir -p "${TMPDIR:-/tmp}/criterios"`, y todo comando que
la use abre con `T="${TMPDIR:-/tmp}/criterios";`, porque las variables no
pasan de una llamada a otra.

**INSUMOS.** En `<A>`: `50_codigo.patch`, `50_md5_codigo.txt`, `50_md5_documentos.txt`, `50_correr.sh`, `50_verificar_datos.R` y `50_0_entorno_esperado.txt`. Los ocho documentos de T3 ya están escritos en su ruta definitiva, sin commit.

**ALCANCE.** Por tarea, en la sección 5. En todas, `<A>/` y el log.

**PRUEBAS.** `T="${TMPDIR:-/tmp}/criterios"; bash <A>/50_correr.sh pruebas "$T"`,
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
con el pipeline; instalar el paquete `yaml` desde CRAN si H5 dice que falta; y
`git push origin main` con las condiciones de la línea PUSH. Nada más de esta
clase. En particular, no: borrar, forzar un push, instalar otro paquete ni tocar
otro repositorio.

## 1. Estado de partida

- El repositorio está en `776d557`, igual a `origin/main`. Ese commit, de la sesión de la ficha, cambia solo el paso 34 y el contrato de exportación, que este encargo no toca; el motor publicado es el mismo que en `48bb06e`. Lo que no está versionado es este expediente y los ocho documentos de T3: seis modificados y dos nuevos (hipótesis, se mide en H1 y H2).
- En el motor publicado, 341 filas de establecimiento y nivel están en Insuficiente en 2026, y de ellas 170 figuran en «Seguimiento» (fuente: `tests/test_alertas.R` y `50_verificar_datos.R` sobre los dos motores, sesión redactora).
- La función de nombres y sus listas son copias idénticas de las del kit, `compartido/datos/10_nombres_canonico.R` y `10_reglas_nombres.yml` (fuente: `md5sum` por la carpeta conectada, sesión redactora). Si el kit las cambió después, se anota y se sigue con las de aquí (FASE R).
- El bloque transpilado de la plantilla sale de `33_app.jsx` con el transpilador 8.1.5, el mismo del encargo anterior (fuente: transpilación en la sesión redactora). Aquí no se vuelve a transpilar: lo cubre el md5 de los dos archivos.
- El cambio se aplicó sobre una copia de lo publicado, en Linux con R 4.3: pipeline, doce pruebas y comparación de datos dieron los valores que este encargo espera (fuente: corrida completa de la sesión redactora). En Windows con R 4.5 se mide en T2 (hipótesis, se mide en T2).

## 2. Decisiones que rigen

| decisión | dónde se aplica |
|---|---|
| Nadie en Insuficiente fuera de la prioridad crítica (titular, 2026-12-30) | T1; `test_alertas.R`, parte 3, sobre lo publicado; T3 la versiona |
| «Siempre en Medio-Bajo» y «Alcanzó su mejor categoría», con 3 evaluaciones anteriores o más (titular, 2026-12-30) | T1; `test_alertas.R` (casos) y `test_resumenes.R`, parte 7 (lo que se ve) |
| Los nombres salen de la función de `slep_ficha_establecimiento`, hoy pieza común (titular, 2026-12-30) | T1; `test_nombres.R`; T3 la versiona |
| En Costa Central, el nombre parte del que usa el equipo (`20261210_decision_nombres_canonicos.md`, punto 2) | T1; `test_nombres.R`, partes 1 y 4 |
| Las cifras de 2026 y de años anteriores no cambian | 🔒 1 y 🔒 2: cambian solo nombres y filas de avances y alertas, que es lo aprobado |
| «Medio-Bajo provisorio» no se usa como evaluación (`20261230_decision_medio_bajo_provisorio.md`) | sigue igual, también en las dos reglas nuevas: `test_provisorios.R` |
| `renv.lock` declara los paquetes del pipeline (`README.md`) | T1 agrega `yaml` |
| Textos de producto: sin « · » nuevo, sin «peor situación», sin mayúsculas sostenidas, porcentajes sin espacio | los textos que instala T1 |
| Lo lento corre a la vez (titular, 2026-12-30) | PRUEBAS |
| R 4.5 con la biblioteca global, sin renv (D36-6) | ENTORNO |

## 3. Invariantes (🔒)

Se miden en la FASE R. En esta tabla, `\|` es la barra vertical y `<H>` es el
`hash_inicial`, el último commit de FASE 0.

| 🔒 | por qué | comando y valor |
|---|---|---|
| 1. Solo cambia lo aprobado, y la página es la probada | Son datos públicos | el comando de T2, punto 2, con su valor. Control: con los dos motores en orden inverso termina en código `1`, con `no previsto 4` |
| 2. La vista de trayectorias no cambia | Es parte de los conteos | `md5sum docs/trayectorias.html \| cut -c1-32`, `18adb5dd0169de827d267be92f25bf69`. Control: con `docs/index.html` da otro valor |
| 3. Los insumos y el resto del pipeline no se tocan | Están certificados | `git diff --name-only <H>..HEAD -- 00_run_all.R 10_utils 20_insumos 30_procesamiento \| wc -l \| tr -d ' '`, `8`, los de `<A>/50_md5_codigo.txt`. Control: sin rutas después de `--` da más |
| 4. Ningún RUT en el log ni en los anexos | Ley de datos personales | `cat <EXP>/50_log.md <A>/* \| grep -acE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]'`, `0`. Control: sobre `printf '%s%s\n' 12.345.678 -5` da `1` |

## 4. FASE 0

Los pasos del marco, sección 5. En el paso 3 se commitean el encargo y sus
anexos; los ocho documentos quedan para T3. En el paso 4, con `medir.R`:

- **H1:** `git branch --show-current; git rev-list --count origin/main..HEAD; git rev-list --count HEAD..origin/main`, esperado `main / 1 / 0`: el único commit de más es el de este encargo.
- **H2:** `git status --porcelain --untracked-files=all | grep -v 20261230_criterios_y_nombres/ | cut -c4- | sort | xargs md5sum | cut -c1-32 | sort | md5sum | cut -c1-32; sed 's/ .*//' <A>/50_md5_documentos.txt | sort | md5sum | cut -c1-32`, esperado `68d9ec2152f2f510a7e37cc9888a223d / 68d9ec2152f2f510a7e37cc9888a223d`: lo que no está versionado es justo los ocho documentos, con el contenido esperado. Con otro valor, `git status --porcelain` y `md5sum -c <A>/50_md5_documentos.txt` dicen cuál; un archivo ajeno es residuo, y un documento distinto se commitea igual en T3, como duda.
- **H3:** `git diff --stat 776d557 HEAD -- . ':!50_documentacion/encargos' | wc -l | tr -d ' '`, esperado `0`. Con otro valor, otra sesión publicó algo: si `git apply --check <A>/50_codigo.patch` pasa, se sigue.
- **H4:** `Rscript --no-init-file <K>/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=<A>/50_0_entorno_esperado.txt | tail -1`, esperado `comparadas: 7 | difieren: 0`. La versión mínima de la consola para este modelo es la 2.1.354.
- **H5:** `Rscript --no-init-file -e 'cat(requireNamespace("yaml", quietly = TRUE))'`, esperado `TRUE`. Con `FALSE` se instala con `Rscript --no-init-file -e 'install.packages("yaml", repos = "https://cloud.r-project.org")'`, se anota y se vuelve a medir.

## 5. Tareas

### T1: el código y sus pruebas

ALCANCE: las rutas de `<A>/50_md5_codigo.txt`. Subagentes: 0.

1. Lo publicado hoy, para comparar después: `T="${TMPDIR:-/tmp}/criterios"; git show HEAD:docs/index.html > "$T/motor_antes.html"; grep -c 'Uint8Array.from(atob' "$T/motor_antes.html"`, esperado `1`.
2. `git apply --index <A>/50_codigo.patch; echo $?`, esperado `0`, y `md5sum -c --quiet <A>/50_md5_codigo.txt; echo $?`, esperado `0`. La suite viene ya generada: no se corre `documentar.R`.
3. `git diff --cached --name-only | wc -l | tr -d ' '`, esperado `17`. Commit, sin rutas después de `--` porque el índice ya es exactamente la tarea: `feat(motor): insuficiente siempre en prioridad critica, reglas nuevas y nombres bien escritos`. Se anota `--anotar=regresion --texto='las PRUEBAS corren en T2, sobre el motor regenerado'`.

### T2: el motor

ALCANCE: `docs/index.html`, `docs/trayectorias.html` y `40_salidas/` (ignorada). Subagentes: 0.

1. `T="${TMPDIR:-/tmp}/criterios"; bash <A>/50_correr.sh pipeline "$T"`, con `--timeout=900` y en segundo plano, esperado `Ejecutados: 30, 31, 32, 33, 35 / SLEP 45 (filas 405), referente 9 filas / codigo 0`.
2. `T="${TMPDIR:-/tmp}/criterios"; Rscript --no-init-file <A>/50_verificar_datos.R "$T/motor_antes.html" docs/index.html 2>/dev/null`, esperado `bloques iguales 6 de 6 | nombres que cambian 10874 de 10945 (Costa Central 2) | alerta 300 | avance 850 | prioridad 586 | no previsto 0 | pagina 3034b7bc59856176f72dfd5af5401aca`. Con `no previsto` mayor que 0: condición 1. Con otra `pagina` y `no previsto 0`, el motor no es el que se probó: se busca la causa y no se publica.
3. Las PRUEBAS. `$T/pruebas_detalle.txt` se copia a `<A>/50_pruebas.txt`: son doce líneas de resultados, sin datos personales, y entra con el commit del log. Con `fallan` mayor que 0 se busca la causa: si es del entorno, T2 se commitea; si es del motor, no. En los dos casos se sigue con T3 y no se publica. Se anota `--anotar=regresion` con el resultado.
4. `git status --porcelain -- docs | tr -d ' '`, esperado `Mdocs/index.html`. Commit: `feat(deploy): motor con los criterios nuevos y los nombres bien escritos`.

### T3: las decisiones y los registros

ALCANCE: las rutas de `<A>/50_md5_documentos.txt`. Subagentes: 0.

1. `md5sum -c --quiet <A>/50_md5_documentos.txt; echo $?`, esperado `0`.
2. `git add -- $(cut -c35- <A>/50_md5_documentos.txt); git diff --cached --name-only | wc -l | tr -d ' '`, esperado `8`. Commit, también sin rutas: `docs(proyecto): decisiones de criterios de alertas y de nombres de establecimientos`.

## 6. Lo que la FASE R mira además

- El caso plantado, con `medir.R`: `T="${TMPDIR:-/tmp}/criterios"; Rscript --no-init-file tests/test_nombres.R "$T/motor_antes.html" > "$T/plantado.txt" 2>&1; echo $?; grep -c 'RBD 2749' "$T/plantado.txt"`, esperado `1 / 1`.
- Las copias del kit, con `medir.R`: `for f in 10_nombres_canonico.R 10_reglas_nombres.yml; do cmp -s 10_utils/$f ../herramientas_dev/compartido/datos/$f && echo igual || echo distinto; done`, esperado `igual / igual`. Con `distinto`, el kit las cambió después: se anota como duda y se publica igual, porque el 🔒 1 cubre lo que se probó.
- Las PRUEBAS, otra vez, solo si algo cambió después de T2: T3 no toca código.
- `git diff --name-only <H>..HEAD` está en los ALCANCE.
- La lectura de los diffs: que las tarjetas, la nota metodológica y las decisiones digan las mismas reglas que `10_utils/10_alertas.R`, y que cada cifra de las decisiones salga de los dos motores.

## 7. Fuera de este encargo

| qué | por qué |
|---|---|
| #40, Medio-Bajo con algún Insuficiente antes | lo decide el titular |
| Los nombres que la función no resuelve | se corrigen en el kit, para todos los proyectos |
| Los mismos criterios en `slep_idps` y `slep_simce_adecuado` | cada producto define los suyos (línea editorial común, punto 6) |
| #31, los « · » antiguos de otras vistas | es una decisión para todo el sitio |
| Los expedientes, los traspasos y la historia de git (#37) | los lleva la sesión del kit |
| Calbuco y Requínoa | sin resolución publicada de su apelación |
| #6, #9, #11, #12, #16, #17, #26, #30, #32 y #33 | son del kit, de otra máquina o de otros repositorios |
| `ESTADO.md`, el backlog y el traspaso | los escribe el cierre de la sesión |

## Anexo de auditoría de redacción

- Nivel: 3 (puntaje 5: C1, C4 y C8)
- Rondas: 1 de 3 (un revisor independiente, que cumplió los tres papeles: conformidad, técnico y simulación)
- Capa 1: `resumen | premisas 0 | cifras 0 | bloques 0 | bash 0 | secretos 0 | modelo 0 | no_reejecutables 0`; `--simular` código 0; `--anexo` código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: las de la sección 2
- Ronda 1: BLOQUEA 0, CORREGIR 3, MENOR 4
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 6
- Límite declarado: nada corrió en Windows ni con R 4.5; se mide en T2. El encargo completo, de la FASE 0 a la FASE L y el push a un remoto local, se corrió en Linux con R 4.3 después de corregir. Las correcciones de la ronda no las vio otro revisor: las cubren las pruebas, los defectos plantados y esa corrida. De los siete hallazgos, uno no era del encargo (M-03: la decisión que echaba de menos sí está en el repositorio, y faltaba en la copia del revisor). El esfuerzo es `high` por ser el piso de la celda
- Condición de la sesión: completa

Control positivo, corrido sobre la versión que se entrega:

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| 🔒 1, `50_verificar_datos.R` | los motores en orden inverso | `no previsto 4`, código `1` | `no previsto 0` |
| `test_nombres.R` | el motor publicado antes | falla en el RBD 2749 | 10.945 nombres |
| `test_alertas.R` | primer descenso en seguimiento; un mínimo de 2 evaluaciones; «mejor categoría» no estricta | falla en los tres | 49 casos y 12 prioridades |
| `test_resumenes.R`, parte 7 | un rótulo, el detalle, el texto de una tarjeta, el orden, las columnas del CSV y el umbral de la nota, cada uno cambiado | falla en los seis | las filas de Costa Central y de la Región Metropolitana |

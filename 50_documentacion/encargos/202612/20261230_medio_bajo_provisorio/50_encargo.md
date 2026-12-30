# Encargo autónomo dirigido por meta: «Medio-Bajo provisorio» no cuenta como evaluación

> El motor señala a los establecimientos con «Medio-Bajo provisorio» y deja de
> usar esa etiqueta para calcular avances y alertas. Los conteos y porcentajes no
> cambian. Todo el código y los textos vienen escritos y probados.

## 0. Contrato

- **Meta:** que el motor publicado diga qué establecimientos tienen una categoría provisoria y que ningún avance ni alerta se apoye en ella, sin cambiar ninguna distribución, con su prueba y su decisión versionadas.
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261230_medio_bajo_provisorio`; ORIGEN: ninguno
- **MARCO:** `../herramientas_dev/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- **ENTORNO:** la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz del repositorio `slep_categoria_desempeno`; el kit es su carpeta hermana. R 4.5 con la biblioteca global (decisión D36-6): todo `Rscript` va con `--no-init-file`. Red solo para `git fetch` y `git push`. Nadie está mirando
- **EJECUCIÓN:** celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** 13 min (rango 11.5 a 18.5; celda C-INS con claude-opus-5-5, modelo anterior de la celda, n = 35 encargos)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 5: C1, C4 y C8); anexo al final
- **PUSH:** autorizado, con el mensaje de lanzamiento: `git push origin main`, si las PRUEBAS dan `fallan 0`, los candados 🔒 1 a 🔒 4 pasan y la FASE R queda en APROBADO o en APROBADO CON ADVERTENCIAS
- **Grafo:** T1 → T2 → T3
- **PEDIDOS:** #36

En lo que sigue, `<EXP>` es el expediente, `<A>` es `<EXP>/anexos`, `<K>` es
`../herramientas_dev/encargos_autonomos` y `$T` es una carpeta del temporal.
Se crea en FASE 0: `mkdir -p "${TMPDIR:-/tmp}/provisorio"`, y todo comando que
la use abre con `T="${TMPDIR:-/tmp}/provisorio";`, porque las variables no
pasan de una llamada a otra.

**INSUMOS.** En `<A>`: `50_codigo.patch`, `50_md5_codigo.txt`, `50_md5_documentos.txt`, `50_correr.sh`, `50_verificar_datos.R` y `50_0_entorno_esperado.txt`. Los nueve documentos de T3 ya están escritos en su ruta definitiva, sin commit.

**ALCANCE.** Por tarea, en la sección 5. En todas, `<A>/` y el log.

**PRUEBAS.** `T="${TMPDIR:-/tmp}/provisorio"; bash <A>/50_correr.sh pruebas "$T"`,
con `medir.R --timeout=900` y en segundo plano, esperado
`pruebas 11 | fallan 0 | sin navegador 0`. Corren a la vez. Una prueba que falla
se nombra en una línea propia; su salida completa queda en `$T`. Si falla por la
carga de correr juntas (un tiempo agotado, un archivo ocupado), se repite sola y
vale ese resultado. Con `sin navegador 1` se repite sola `test_resumenes.R`, que también termina así si el
navegador no alcanza a responder. Si sigue igual, no es una falla: se anota como duda y se
sigue, también con el push, porque el 🔒 1 comprueba que la página es la misma
que pasó esa prueba en la sesión redactora.

**Condiciones de detención.** Solo esta congela algo:

1. `50_verificar_datos.R` da `no previsto` mayor que 0 en T2 → T2 no se commitea, T3 no corre y no se publica. Razón: cambió una cifra ya publicada sin que el titular lo aprobara, y el push la haría pública. `docs/` queda sin commitear y se anota como residuo.

Cualquier estado, conteo o resultado no enumerado aquí se resuelve con la escala de
decisión del marco, se anota y se sigue.

**Autorizaciones,** que el titular da al lanzar este encargo: aplicar
`<A>/50_codigo.patch` con `git apply --index`; regenerar `40_salidas/` y `docs/`
con el pipeline; y `git push origin main` con las condiciones de la línea PUSH.
Nada más de esta clase. En particular, no: borrar, forzar un push, instalar
paquetes ni tocar otro repositorio.

## 1. Estado de partida

- El repositorio está en `632de6b`, igual a `origin/main`. Lo que no está versionado es este expediente y los nueve documentos de T3: siete modificados y dos nuevos (hipótesis, se mide en H1 y H2).
- Las nueve bases traen 272 filas con la etiqueta de establecimiento nuevo, 21 en 2026, y el motor publicado las usa como una evaluación más: 11 avances de 2026 se apoyan en ella (fuente: `10_utils/10_alertas.R` corrido con y sin esas filas, sesión redactora).
- El bloque transpilado de la plantilla sale de `33_app.jsx` con el transpilador 8.1.5, el mismo del encargo anterior (fuente: transpilación en la sesión redactora). Aquí no se vuelve a transpilar: lo cubre el md5 de los dos archivos.
- El cambio se aplicó sobre una copia de lo publicado, en Linux con R 4.3: pipeline, once pruebas y comparación de datos dieron los valores que este encargo espera (fuente: corrida completa de la sesión redactora). En Windows con R 4.5 se mide en T2 (hipótesis, se mide en T2).

## 2. Decisiones que rigen

| decisión | dónde se aplica |
|---|---|
| Mantener los conteos, señalar la etiqueta provisoria y no usarla como evaluación (titular, 2026-12-30) | T1; `test_provisorios.R` (datos y reglas) y `test_resumenes.R`, parte 6 (lo que se ve); T3 la versiona |
| Las cifras de 2026 y de años anteriores no cambian | 🔒 1 y 🔒 2: cambian solo filas de avances y alertas de esos establecimientos, que es lo aprobado |
| «Medio-Bajo (nuevo)» colapsa en Medio-Bajo (decisión 4 del proyecto) | sigue igual: la columna nueva es una marca, no otra categoría |
| Una etiqueta desconocida detiene el paso 31 (`20261217_decision_etiquetas_categoria.md`) | sin cambio |
| La metodología de la Agencia es canónica | T3 pone al día la MT-07 |
| Textos de producto: sin « · » nuevo, sin «peor situación», sin mayúsculas sostenidas, porcentajes sin espacio | los textos que instala T1 |
| El motor no nombra a un establecimiento como «nuevo» si solo abrió un nivel | T1: el texto dice en qué nivel es nuevo |
| Lo lento corre a la vez (titular, 2026-12-30) | PRUEBAS |
| R 4.5 con la biblioteca global, sin renv (D36-6) | ENTORNO |

## 3. Invariantes (🔒)

Se miden en la FASE R. En esta tabla, `\|` es la barra vertical y `<H>` es el
`hash_inicial`, el último commit de FASE 0.

| 🔒 | por qué | comando y valor |
|---|---|---|
| 1. Solo cambia lo aprobado, y la página es la probada | Son cifras públicas | el comando de T2, punto 2, con su valor. Control: con los dos motores en orden inverso termina en código `1`, con `no previsto 191` |
| 2. La vista de trayectorias no cambia | Es parte de los conteos | `md5sum docs/trayectorias.html \| cut -c1-32`, `18adb5dd0169de827d267be92f25bf69`. Control: con `docs/index.html` da otro valor |
| 3. Los insumos y el resto del pipeline no se tocan | Están certificados | `git diff --name-only <H>..HEAD -- 00_run_all.R 10_utils 20_insumos 30_procesamiento \| wc -l \| tr -d ' '`, `7`, los de `<A>/50_md5_codigo.txt`. Control: sin rutas después de `--` da más |
| 4. Ningún RUT en el log ni en los anexos | Ley de datos personales | `cat <EXP>/50_log.md <A>/* \| grep -acE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]'`, `0`. Control: sobre `printf '%s%s\n' 12.345.678 -5` da `1` |

## 4. FASE 0

Los pasos del marco, sección 5. En el paso 3 se commitean el encargo y sus
anexos; los nueve documentos quedan para T3. En el paso 4, con `medir.R`:

- **H1:** `git branch --show-current; git rev-list --count origin/main..HEAD; git rev-list --count HEAD..origin/main`, esperado `main / 1 / 0`: el único commit de más es el de este encargo.
- **H2:** `git status --porcelain --untracked-files=all | grep -v 20261230_medio_bajo_provisorio/ | cut -c4- | sort | xargs md5sum | cut -c1-32 | sort | md5sum | cut -c1-32; sed 's/ .*//' <A>/50_md5_documentos.txt | sort | md5sum | cut -c1-32`, esperado `4a45d91c0890c1b2f4e7dd480bbd7ec5 / 4a45d91c0890c1b2f4e7dd480bbd7ec5`: lo que no está versionado es justo los nueve documentos, con el contenido esperado. Con otro valor, `git status --porcelain` y `md5sum -c <A>/50_md5_documentos.txt` dicen cuál; un archivo ajeno es residuo, y un documento distinto se commitea igual en T3, como duda.
- **H3:** `git diff --stat 632de6b HEAD -- . ':!50_documentacion/encargos' | wc -l | tr -d ' '`, esperado `0`. Con otro valor, otra sesión publicó algo: si `git apply --check <A>/50_codigo.patch` pasa, se sigue.
- **H4:** `Rscript --no-init-file <K>/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=<A>/50_0_entorno_esperado.txt | tail -1`, esperado `comparadas: 7 | difieren: 0`. La versión mínima de la consola para este modelo es la 2.1.354.

## 5. Tareas

### T1: el código y su prueba

ALCANCE: las rutas de `<A>/50_md5_codigo.txt`. Subagentes: 0.

1. Lo publicado hoy, para comparar después: `T="${TMPDIR:-/tmp}/provisorio"; git show HEAD:docs/index.html > "$T/motor_antes.html"; grep -c 'Uint8Array.from(atob' "$T/motor_antes.html"`, esperado `1`.
2. `git apply --index <A>/50_codigo.patch; echo $?`, esperado `0`, y `md5sum -c --quiet <A>/50_md5_codigo.txt; echo $?`, esperado `0`. La suite viene ya generada: no se corre `documentar.R`.
3. `git diff --cached --name-only | wc -l | tr -d ' '`, esperado `12`. Commit, sin rutas después de `--` porque el índice ya es exactamente la tarea: `feat(motor): medio-bajo provisorio senalado y fuera de avances y alertas`. Se anota `--anotar=regresion --texto='las PRUEBAS corren en T2, sobre el motor regenerado'`.

### T2: el motor

ALCANCE: `docs/index.html`, `docs/trayectorias.html` y `40_salidas/` (ignorada). Subagentes: 0.

1. `T="${TMPDIR:-/tmp}/provisorio"; bash <A>/50_correr.sh pipeline "$T"`, con `--timeout=900` y en segundo plano, esperado `Ejecutados: 30, 31, 32, 33, 35 / SLEP 45 (filas 405), referente 9 filas / codigo 0`.
2. `T="${TMPDIR:-/tmp}/provisorio"; Rscript --no-init-file <A>/50_verificar_datos.R "$T/motor_antes.html" docs/index.html 2>/dev/null`, esperado `bloques iguales 8 de 10 | provisorios 272 | filas de alertas distintas 191 (avance 11, alerta 0, peldanos 1) | no previsto 0 | pagina 4da31ab492d237703e323a95828c1b1e`. Con `no previsto` mayor que 0: condición 1. Con otra `pagina` y `no previsto 0`, el motor no es el que se probó: se busca la causa y no se publica.
3. Las PRUEBAS. `$T/pruebas_detalle.txt` se copia a `<A>/50_pruebas.txt`: son once líneas de resultados, sin datos, y entra con el commit del log. Con `fallan` mayor que 0 se busca la causa: si es del entorno, T2 se commitea; si es del motor, no. En los dos casos se sigue con T3 y no se publica. Se anota `--anotar=regresion` con el resultado.
4. `git status --porcelain -- docs | tr -d ' '`, esperado `Mdocs/index.html`. Commit: `feat(deploy): motor con el medio-bajo provisorio senalado`.

### T3: la decisión y los registros

ALCANCE: las rutas de `<A>/50_md5_documentos.txt`. Subagentes: 0.

1. `md5sum -c --quiet <A>/50_md5_documentos.txt; echo $?`, esperado `0`.
2. `git add -- $(cut -c35- <A>/50_md5_documentos.txt); git diff --cached --name-only | wc -l | tr -d ' '`, esperado `9`. Commit, también sin rutas: `docs(proyecto): decision del medio-bajo provisorio y evaluacion del encargo anterior`.

## 6. Lo que la FASE R mira además

- El caso plantado, con `medir.R`: `T="${TMPDIR:-/tmp}/provisorio"; Rscript --no-init-file tests/test_provisorios.R "$T/motor_antes.html" > "$T/plantado.txt" 2>&1; echo $?; grep -c 'Transporte: 0 publicados' "$T/plantado.txt"`, esperado `1 / 1`.
- Las PRUEBAS, otra vez, solo si algo cambió después de T2: T3 no toca código.
- `git diff --name-only <H>..HEAD` está en los ALCANCE.
- La lectura de los diffs: que ningún texto visible del motor llame resultado a la etiqueta provisoria ni «nuevo» a un establecimiento sin decir en qué nivel. En las notas metodológicas, «establecimiento nuevo» es el término de la ley y está bien.

## 7. Fuera de este encargo

| qué | por qué |
|---|---|
| #37, los metadatos de las dos maquetas | lo decide el titular; la recomendación es dejarlas |
| La misma marca en `slep_idps` y `slep_simce_adecuado` | no calculan avances ni alertas con la categoría |
| Una columna nueva en el contrato que se exporta | ningún producto la pide; el contrato dice que `"MEDIO-BAJO"` la incluye y que para las alertas hace falta el intermedio |
| #31, los « · » antiguos de otras vistas | es una decisión para todo el sitio |
| Calbuco y Requínoa | sin resolución publicada de su apelación |
| #6, #9, #11, #12, #16, #17, #26, #30, #32 y #33 | son del kit, de otra máquina o de otros repositorios |
| `ESTADO.md`, el backlog y el traspaso | los escribe el cierre de la sesión |

## Anexo de auditoría de redacción

- Nivel: 3 (puntaje 5: C1, C4 y C8)
- Rondas: 1 de 3 (un revisor independiente, que cumplió los tres papeles: conformidad, técnico y simulación)
- Capa 1: `resumen | premisas 0 | cifras 0 | bloques 0 | bash 0 | secretos 0 | modelo 0 | no_reejecutables 0`; `--simular` código 0; `--anexo` código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: las de la sección 2
- Ronda 1: BLOQUEA 0, CORREGIR 9, MENOR 8
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 5
- Límite declarado: nada corrió en Windows ni con R 4.5, tampoco las once pruebas a la vez; se mide en T2. El encargo completo, de la FASE 0 a la FASE L y el push a un remoto local, se corrió en Linux con R 4.3 después de corregir. Las correcciones de la ronda no las vio otro revisor: las cubren las pruebas, los defectos plantados y esa corrida. El esfuerzo es `high` por ser el piso de la celda
- Condición de la sesión: completa

Control positivo, corrido sobre la versión que se entrega:

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| 🔒 1, `50_verificar_datos.R` | los motores en orden inverso; un avance menos en un establecimiento sin la etiqueta | `no previsto 191` y `no previsto 1`, código `1` | `no previsto 0` |
| `test_provisorios.R`, reglas | las reglas sin la excepción | falla en el primer caso | 6 casos |
| `test_provisorios.R`, transporte | el motor publicado antes | `0 publicados y 272 en las bases` | 272 filas |
| `test_provisorios.R`, datos | las alertas de antes con la marca nueva | falla | 10.460 filas |
| `test_resumenes.R`, la marca | la tarjeta sin su texto; el motor sin ninguna marca | falla en los dos | 262 marcas |

Un defecto no se detecta porque hoy no tiene efecto: si el resumen comparara 2026 con una etiqueta provisoria de 2019, ningún texto cambiaría, porque ningún establecimiento está en ese caso.

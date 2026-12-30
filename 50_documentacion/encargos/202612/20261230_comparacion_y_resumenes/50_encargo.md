# Encargo autónomo dirigido por meta: comparación con todas las dependencias y resúmenes del motor

> «Avances y alertas» compara a cada territorio con su región y el país, con un
> filtro a la vista para quitar dependencias; «Por territorio» usa el mismo panel
> de resumen; y la metodología oficial de la categoría queda en el repositorio.
> Todo el código y los textos vienen escritos y probados.

## 0. Contrato

- **Meta:** que el motor publicado traiga la comparación con todas las dependencias, el filtro, los dos resúmenes y la presentación que aprobó el titular, sin cambiar ninguna cifra publicada, con su prueba y con la metodología y la evidencia de la categoría versionadas.
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261230_comparacion_y_resumenes`; ORIGEN: ninguno
- **MARCO:** `../herramientas_dev/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- **ENTORNO:** la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz del repositorio `slep_categoria_desempeno`; el kit es su carpeta hermana. R 4.5 con la biblioteca global (decisión D36-6): todo `Rscript` va con `--no-init-file`. Red solo para `git fetch` y `git push`. Nadie está mirando
- **EJECUCIÓN:** celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** 13 min (rango 11.5 a 18.5; celda C-INS con claude-opus-5-5, modelo anterior de la celda, n = 35 encargos)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 5: C1, C4 y C8); anexo al final
- **PUSH:** autorizado, con el mensaje de lanzamiento: `git push origin main`, si las PRUEBAS dan `fallan 0`, los candados 🔒 1 a 🔒 4 pasan y la FASE R queda en APROBADO o en APROBADO CON ADVERTENCIAS
- **Grafo:** T1 → T2 → T3
- **PEDIDOS:** #28

En lo que sigue, `<EXP>` es el expediente, `<A>` es `<EXP>/anexos`, `<K>` es
`../herramientas_dev/encargos_autonomos` y `$T` es una carpeta del temporal.
Se crea en FASE 0: `mkdir -p "${TMPDIR:-/tmp}/comparacion"`, y todo comando que
la use abre con `T="${TMPDIR:-/tmp}/comparacion";`, porque las variables no
pasan de una llamada a otra.

**INSUMOS.** En `<A>`: `50_codigo.patch`, `50_md5_codigo.txt`, `50_md5_documentos.txt`, `50_correr.sh`, `50_verificar_datos.R` y `50_0_entorno_esperado.txt`. Los nueve documentos de T3 ya están escritos en su ruta definitiva, sin commit.

**ALCANCE.** Por tarea, en la sección 5. En todas, `<A>/` y el log.

**PRUEBAS.** `T="${TMPDIR:-/tmp}/comparacion"; bash <A>/50_correr.sh pruebas "$T"`,
con `medir.R --timeout=900` y en segundo plano, esperado
`pruebas 10 | fallan 0 | sin navegador 0`. Una prueba que falla se nombra en una
línea propia; su salida completa queda en `$T`. `sin navegador 1` no es una
falla: dice que `test_resumenes.R` no encontró un Chrome o un Edge que
respondiera. Se anota como duda y se sigue, también con el push, porque el
🔒 1 comprueba que la página es la misma que pasó esa prueba en la sesión
redactora.

**Condiciones de detención.** Solo esta congela algo:

1. `50_verificar_datos.R` da `distintos` mayor que 0 en T2 → T2 no se commitea, T3 no corre y no se publica. Razón: cambió una cifra ya publicada sin que el titular lo aprobara, y el push la haría pública. `docs/` queda sin commitear y se anota como residuo.

Cualquier estado, conteo o resultado no enumerado aquí se resuelve con la escala de
decisión del marco, se anota y se sigue.

**Autorizaciones,** que el titular da al lanzar este encargo: aplicar
`<A>/50_codigo.patch` con `git apply --index`; regenerar `40_salidas/` y `docs/`
con el pipeline; y `git push origin main` con las condiciones de la línea PUSH.
Nada más de esta clase. En particular, no: borrar, forzar un push, instalar
paquetes ni tocar otro repositorio.

## 1. Estado de partida

- El repositorio está en `204f062`, igual a `origin/main`. Lo que no está versionado es este expediente y los nueve documentos de T3: cuatro modificados y cinco nuevos (hipótesis, se mide en H1 y H2).
- El sitio publicado no compara con la región ni con el país, y su resumen de «Por territorio» destaca cada cifra en una casilla (fuente: `git show HEAD:30_procesamiento/33_app.jsx`, sesión redactora).
- El bloque transpilado de la plantilla sale de `33_app.jsx` con la versión del transpilador que reproduce el publicado, salvo un comentario viejo: 8.1.5 (fuente: transpilación de los dos archivos en la sesión redactora). Aquí no se vuelve a transpilar: lo cubre el md5 de los dos archivos.
- El cambio se aplicó sobre una copia cuyo árbol de git es el mismo de `204f062` (`9670843acb7f3d600a0453f137e034199d7b731b`), en Linux con R 4.3: pipeline, diez pruebas y comparación de datos dieron los valores que este encargo espera (fuente: corrida completa de la sesión redactora). En Windows con R 4.5 y su navegador se mide en T2 (hipótesis, se mide en T2).

## 2. Decisiones que rigen

| decisión | dónde se aplica |
|---|---|
| Se compara con todos los establecimientos por defecto, y un clic quita una dependencia (titular, 2026-12-30) | T1; `test_resumenes.R`, partes 1, 2 y 5 |
| Maqueta aprobada completa: filtro, espacios, leyenda, tabla y resumen de «Por territorio» (titular, 2026-12-30) | T1. Después de la maqueta cambiaron solo textos: las notas metodológicas de la fila siguiente y, en una comuna o una región con filtro, la frase «sin contar los …» antes de la cifra propia |
| La metodología de la Agencia es canónica (titular, 2026-12-30) | T3 la versiona; T1 corrige las notas metodológicas que no cumplían MT-04 y MT-13 y explica ahí la comparación |
| La evidencia sobre la categoría se suma a la documentación (titular, 2026-12-30) | T3 |
| Las cifras de 2026 y de años anteriores no cambian | 🔒 1 y 🔒 2 |
| «Medio-Bajo provisorio» se cuenta hoy como Medio-Bajo, y la metodología pide mirarlo | no se toca: queda como #36 para el titular, escrito en los documentos de T3 |
| Textos de producto: sin « · » nuevo, sin «peor situación», sin mayúsculas sostenidas, porcentajes sin espacio | `test_resumenes.R`, parte 4: todas, en los textos generados; las de expresión vetada y porcentajes, también en los textos fijos |
| No se segmenta por GSE (`20260611_decision_sin_gse.md`) | el filtro es solo por dependencia |
| Básica y media nunca se juntan en un porcentaje | la comparación va por nivel, en frases separadas, también en «Todos» |
| Los tres productos se publicaron juntos con D-C4; esa condición ya se cumplió | este cambio es solo de este producto |
| R 4.5 con la biblioteca global, sin renv (D36-6) | ENTORNO |

## 3. Invariantes (🔒)

Se miden en la FASE R. En esta tabla, `\|` es la barra vertical y `<H>` es el
`hash_inicial`, el último commit de FASE 0.

| 🔒 | por qué | comando y valor |
|---|---|---|
| 1. Los datos publicados no cambian, y la página es la probada | Son cifras públicas | el comando de T2, punto 2: `bloques 10 \| distintos 0 \| filas 51704 \| pagina b930eeaf4fc7f2827175a4e6a6a29691`. Control: con `"$T/motor_antes.html"` en los dos lados, la página es `52ce4bd1d0cd557a2f26ba45744c5ce9`, distinta |
| 2. La vista de trayectorias no cambia | No es parte del cambio | `md5sum docs/trayectorias.html \| cut -c1-32`, `18adb5dd0169de827d267be92f25bf69`. Control: con `docs/index.html` da otro valor |
| 3. Del código de producción cambian solo dos archivos | El resto está certificado | `git diff --name-only <H>..HEAD -- 00_run_all.R 10_utils 20_insumos 30_procesamiento`, `30_procesamiento/33_app.jsx / 30_procesamiento/33_motor_template.html`. Control: sin rutas después de `--` da más archivos |
| 4. Ningún RUT en el log ni en los anexos | Ley de datos personales | `cat <EXP>/50_log.md <A>/* \| grep -acE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]'`, `0`. Control: sobre `printf '%s%s\n' 12.345.678 -5` da `1` |

## 4. FASE 0

Los pasos del marco, sección 5. En el paso 3 se commitean el encargo y sus
anexos; los nueve documentos quedan para T3. En el paso 4, con `medir.R`:

- **H1:** `git branch --show-current; git rev-list --count origin/main..HEAD; git rev-list --count HEAD..origin/main`, esperado `main / 1 / 0`: el único commit de más es el de este encargo.
- **H2:** `git status --porcelain --untracked-files=all | grep -v 20261230_comparacion_y_resumenes | cut -c4- | sort | xargs md5sum | cut -c1-32 | sort | md5sum | cut -c1-32; sed 's/ .*//' <A>/50_md5_documentos.txt | sort | md5sum | cut -c1-32`, esperado `be58c3fe93da5c2c6f1f8ef4506333ff / be58c3fe93da5c2c6f1f8ef4506333ff`: lo que no está versionado es justo los nueve documentos, con el contenido esperado. Con otro valor, `git status --porcelain` y `md5sum -c <A>/50_md5_documentos.txt` dicen cuál; un archivo ajeno es residuo, y un documento distinto se commitea igual en T3, como duda.
- **H3:** `git diff --stat 204f062 HEAD -- . ':!50_documentacion/encargos' | wc -l | tr -d ' '`, esperado `0`. Con otro valor, otra sesión publicó algo: si `git apply --check <A>/50_codigo.patch` pasa, se sigue.
- **H4:** `Rscript --no-init-file <K>/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=<A>/50_0_entorno_esperado.txt | tail -1`, esperado `comparadas: 7 | difieren: 0`. La versión mínima de la consola para este modelo es la 2.1.354.

## 5. Tareas

### T1: el código y su prueba

ALCANCE: las rutas de `<A>/50_md5_codigo.txt`. Subagentes: 0.

1. Lo publicado hoy, para comparar después: `T="${TMPDIR:-/tmp}/comparacion"; git show HEAD:docs/index.html > "$T/motor_antes.html"; grep -c 'Uint8Array.from(atob' "$T/motor_antes.html"`, esperado `1`.
2. `git apply --index <A>/50_codigo.patch; echo $?`, esperado `0`, y `md5sum -c --quiet <A>/50_md5_codigo.txt; echo $?`, esperado `0`. La suite viene ya generada: no se corre `documentar.R`.
3. `git diff --cached --name-only | wc -l | tr -d ' '`, esperado `7`. Commit, sin rutas después de `--` porque el índice ya es exactamente la tarea: `feat(motor): comparacion con todas las dependencias, filtro y resumenes`. Las PRUEBAS de este código corren en T2, sobre el motor regenerado: hasta entonces `docs/` es el anterior. Se anota así: `--anotar=regresion --texto='las PRUEBAS corren en T2, sobre el motor regenerado'`.

### T2: el motor

ALCANCE: `docs/index.html`, `docs/trayectorias.html` y `40_salidas/` (ignorada). Subagentes: 0.

1. `T="${TMPDIR:-/tmp}/comparacion"; bash <A>/50_correr.sh pipeline "$T"`, con `--timeout=900` y en segundo plano, esperado `Ejecutados: 30, 31, 32, 33, 35 / SLEP 45 (filas 405), referente 9 filas / codigo 0`.
2. `T="${TMPDIR:-/tmp}/comparacion"; Rscript --no-init-file <A>/50_verificar_datos.R "$T/motor_antes.html" docs/index.html 2>/dev/null`, esperado `bloques 10 | distintos 0 | filas 51704 | pagina b930eeaf4fc7f2827175a4e6a6a29691`. Con `distintos` mayor que 0: condición 1. Con otra `pagina` y `distintos 0`, el motor no es el que se probó: se busca la causa, y sin navegador que lo revise no se publica.
3. Las PRUEBAS. `$T/pruebas_detalle.txt` se copia a `<A>/50_pruebas.txt`: son diez líneas de resultados, sin datos, y entra con el commit del log. Con `fallan` mayor que 0 se busca la causa: si es del entorno, T2 se commitea; si es del motor, no. En los dos casos se sigue con T3 y no se publica.
4. `git status --porcelain -- docs | tr -d ' '`, esperado `Mdocs/index.html`: la vista de trayectorias sale igual. Commit: `feat(deploy): motor con la comparacion por dependencia y los resumenes nuevos`.

### T3: la metodología, la evidencia y los registros

ALCANCE: las rutas de `<A>/50_md5_documentos.txt`. Subagentes: 0.

1. `md5sum -c --quiet <A>/50_md5_documentos.txt; echo $?`, esperado `0`.
2. `git add -- $(cut -c35- <A>/50_md5_documentos.txt); git diff --cached --name-only | wc -l | tr -d ' '`, esperado `9`. Commit, también sin rutas: `docs(proyecto): metodologia canonica, corpus de evidencia y decisiones del 30 de diciembre`.
3. Se anota, con `--anotar=duda`: `«Medio-Bajo provisorio» sigue contado como Medio-Bajo (#36); no se tocó ninguna cifra; ¿se deja así y se dice en las notas metodológicas, o se cuenta aparte?`.

## 6. Lo que la FASE R mira además

- El caso plantado, con `medir.R --timeout=900`: `T="${TMPDIR:-/tmp}/comparacion"; sed 's/out.insuf += c\[0\];/out.insuf += c[0] + 1;/' docs/index.html > "$T/plantado.html"; Rscript --no-init-file tests/test_resumenes.R "$T/plantado.html" > "$T/plantado.txt" 2>&1; echo $?; grep -c 'Referencia pais' "$T/plantado.txt"`, esperado `1 / 1`. Sin navegador da `3 / 0`, y entonces el caso plantado es el control del 🔒 1.
- Las PRUEBAS, otra vez, solo si algo cambió después de T2: T3 no toca código.
- `git diff --name-only <H>..HEAD` está en los ALCANCE.
- La lectura de los diffs: que ningún texto del motor diga que la categoría elimina el contexto ni que cuatro evaluaciones en Insuficiente cierran un establecimiento.

## 7. Fuera de este encargo

| qué | por qué |
|---|---|
| #36, «Medio-Bajo provisorio» | cambiaría cifras publicadas: lo decide el titular |
| El filtro en `slep_idps` y `slep_simce_adecuado` | son otros repositorios; lo propone su sesión, si conviene |
| #31, los « · » antiguos de otras vistas | es una decisión para todo el sitio |
| Las cuatro referencias del corpus sin leer | su acceso falló; están nombradas ahí mismo |
| Calbuco y Requínoa | sin resolución publicada de su apelación |
| #6, #9, #11, #12, #16, #17, #26, #30, #32 y #33 | son del kit, de otra máquina o de otros repositorios |
| `ESTADO.md`, el backlog y el traspaso | los escribe el cierre de la sesión |

## Anexo de auditoría de redacción

- Nivel: 3 (puntaje 5: C1, C4 y C8)
- Rondas: 1 de 3 (un revisor independiente, que cumplió los tres papeles: conformidad, técnico y simulación)
- Capa 1: `resumen | premisas 0 | cifras 0 | bloques 0 | bash 0 | secretos 0 | modelo 0 | no_reejecutables 0`; `--simular` código 0; `--anexo` código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: las de la sección 2
- Ronda 1: BLOQUEA 0, CORREGIR 9, MENOR 6
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 7
- Límite declarado: nada corrió en Windows, con R 4.5 ni con Edge; se mide en FASE 0 y en T2. El encargo completo, de la FASE 0 a la FASE L y el push a un remoto local, se corrió en Linux con R 4.3 después de corregir. Las correcciones de la ronda no las vio otro revisor: las cubren la prueba, que escribe por su cuenta el texto completo, los defectos plantados y esa corrida. La página de modelos del fabricante no se consultó: rige la tabla del kit, consultada el 2026-12-22
- Condición de la sesión: completa

Control positivo, corrido sobre la versión que se entrega:

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| 🔒 1, `50_verificar_datos.R` | un motor con otros datos | `distintos 6`, código `1` | `distintos 0` |
| `test_resumenes.R`, referencia | un establecimiento de más en una región; el país sin aplicar el filtro | falla en los dos | 1.054 referencias |
| `test_resumenes.R`, comparación | región y país cambiados; cifra de más en la segunda frase de «Todos»; nivel equivocado; «sin contar» ausente, o cambiado, en una comuna; frase breve sin antecedente | falla en los seis | 8.526 comparaciones |
| `test_resumenes.R`, «Por territorio» | matrícula incompleta; etiqueta equivocada; un « · » | falla en los tres | 812 resúmenes |
| `test_resumenes.R`, textos fijos | «elimina el contexto» en las notas | falla | 8.806 textos |
| `test_resumenes.R`, uso | la última dependencia se apaga; la lista de una comuna no se filtra; el aviso de filtro invertido | falla en los tres | 11 comprobaciones |
| `test_resumenes.R`, sin navegador | ningún navegador en el equipo | código `3` | código `0` |

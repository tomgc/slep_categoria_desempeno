# Encargo autónomo dirigido por meta: base nacional 2026 y comunas que postergaron su traspaso

> La Categoría 2026 pasa a leerse de la base nacional de la Agencia en todo el
> país, cinco comunas que no traspasan en 2027 salen de los SLEP donde el motor las
> muestra, y la documentación queda al día con lo publicado. Todo el código y los
> textos vienen escritos y probados en dos parches.

## 0. Contrato

- **Meta:** que el motor y la vista de trayectorias muestren la Categoría 2026 de todo el país, leída de la base nacional, y que ningún SLEP reúna establecimientos de una comuna que postergó su traspaso, con las pruebas y la documentación al día.
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261229_base_nacional_y_postergaciones`; ORIGEN: ninguno
- **MARCO:** `../herramientas_dev/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- **ENTORNO:** la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz del repositorio `slep_categoria_desempeno`; el kit es su carpeta hermana. R 4.5 con la biblioteca global (decisión D36-6): todo `Rscript` va con `--no-init-file`. Red solo para `git fetch`. Nadie está mirando
- **EJECUCIÓN:** celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** 13 min (rango 11.5 a 18.5; celda C-INS con claude-opus-5-5, modelo anterior de la celda, n = 35 encargos)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 5: C1, C2 y C8); anexo al final
- **PUSH:** no: el titular aprobó que `slep_idps` y `slep_simce_adecuado` usen el mismo archivo de postergaciones antes de publicar, y publica él después de mirar el motor
- **Grafo:** T1 → T2 → T3
- **PEDIDOS:** #22, #34, #35, #25 y la preparación de #29

En lo que sigue, `<EXP>` es el expediente, `<A>` es `<EXP>/anexos`, `<K>` es
`../herramientas_dev/encargos_autonomos` y `$T` es una carpeta del temporal.
Se crea en FASE 0: `mkdir -p "${TMPDIR:-/tmp}/base_nacional"`, y todo
comando que la use abre con `T="${TMPDIR:-/tmp}/base_nacional";`, porque las
variables no pasan de una llamada a otra.

**INSUMOS.** Los dos parches y sus listas de md5, en `<A>`; las dos bases
nacionales, en `20_insumos/20261229_cdb_2026_nacional.xlsx` y
`20_insumos/20261229_cdm_2026_nacional.xlsx` (git las ignora: llegan con T1 a su
nombre definitivo); y el resto de `20_insumos/`, sin cambio.

**ALCANCE.** Por tarea, en la sección 5. En todas, `<A>/` y el log.

**PRUEBAS.** `T="${TMPDIR:-/tmp}/base_nacional"; bash <A>/50_correr.sh pruebas "$T"`,
con `medir.R --timeout=900` y en segundo plano, esperado `pruebas 9 | fallan 0`. Una
prueba que falla se nombra en una línea propia; su salida completa queda en `$T`.

**Condiciones de detención.** Solo estas congelan algo:

1. El md5 de una de las dos bases nacionales no es el de H4 → se congelan T1, T2 y T3. Razón: el encargo reemplazaría un dato público versionado por un archivo que nadie cotejó.
2. `50_verificar_publicado.R` termina en `NO PREVISTO` (T2) → T2 no se commitea, y T3 no corre. Razón: una cifra ya publicada cambió sin que el titular lo aprobara, y el commit dejaría a un `git push` de publicarla. T1 queda commiteada; `docs/` queda sin commitear y se anota como residuo.

Cualquier estado, conteo o resultado no enumerado aquí se resuelve con la escala de
decisión del marco, se anota y se sigue.

**Autorizaciones,** que el titular da al lanzar este encargo: aplicar los dos
parches con `git apply --index`, que mueven dos archivos de fichas a `_archivo/` y
retiran dos nombres antiguos (una prueba y el contrato v1); reemplazar con `mv -f`
`20_insumos/cdb_2026.xlsx` y `20_insumos/cdm_2026.xlsx`, cuya versión actual queda
en git; y regenerar `40_salidas/` y `docs/` con el pipeline. Nada más de esta clase.
En particular, no: publicar, borrar, instalar paquetes ni tocar otro repositorio.

## 1. Estado de partida

- El repositorio está en `83f116c`, igual a `origin/main`, y lo único sin versionar es este expediente y los dos registros de la sesión en `50_documentacion/andamios/` (`20261229_errores_asistente_sesion37.md` y `20261229_pendientes_sesion37.md`), que se commitean en T3 (hipótesis, se mide en H1 y H2).
- El motor publicado trae 2026 solo en los ocho SLEP de la Región de Valparaíso: 409 filas de 10.460 (fuente: comparación del JSON de `docs/index.html` con las dos bases, en R, sesión redactora).
- Las bases nacionales coinciden con las tres fuentes que había, sin diferencias: las planillas de Costa Central (73 filas), los archivos de la DEP (174) y las fichas del portal de la Región de Valparaíso (1.080) (fuente: cruce por RBD y nivel, sesión redactora).
- La base antepone «CATEGORÍA DE DESEMPEÑO » a cada etiqueta, y con el código de hoy el paso 31 se detendría (fuente: `tests/test_categoria.R` corrido con la versión de partida de `10_utils/10_categoria.R`, que falla en la primera etiqueta con encabezado, sesión redactora).
- El motor asigna a cuatro SLEP los 65 establecimientos de Mejillones, Sierra Gorda, Rengo, Ñuñoa y Peñaflor, con «Traspaso 2027» (fuente: JSON de `docs/index.html`, sesión redactora).
- Los dos parches se aplicaron sobre un clon en `83f116c` y el pipeline, las nueve pruebas y la comparación con lo publicado dieron los valores que este encargo espera, en Linux con R 4.3 (fuente: corrida completa de la sesión redactora). En Windows con R 4.5 se mide en T2 (hipótesis, se mide en T2).

## 2. Decisiones que rigen

| decisión | dónde se aplica |
|---|---|
| El 2026 se lee de la base nacional, después de cotejarla con la DEP y las fichas (traspaso v36 §12; ruta aprobada el 2026-12-29) | T1; 🔒 2 |
| Las cinco comunas salen de sus SLEP, aunque cambien las cifras 2016-2019 de esos cuatro SLEP y del referente municipal (opción A, 2026-12-29) | T1 y T2; 🔒 1 |
| La planilla de Servicios Locales no se corrige: la corrección va en un archivo aparte, que avisa cuando sobra | T1; 🔒 3 |
| `slep_idps` y `slep_simce_adecuado` usan el mismo archivo antes de publicar | `PUSH: no` |
| Las cifras 2016-2019 no cambian fuera de lo anterior (traspaso v36 §12) | 🔒 1 |
| El diseño del motor y de la vista está aprobado: un cambio de forma necesita visto bueno | 🔒 4: en las notas metodológicas entra una frase y sale otra que ya no se cumple |
| D-S34-5 (sesión 34): los archivos de la DEP serían la fuente canónica 2026 de Costa Central | la reemplaza la ruta aprobada el 2026-12-29: la base trae lo mismo, 174 de 174 filas; queda escrito en la decisión que instala T1 |
| #25: contrato v2 «con el bloque `alertas`», y D-S33-10 | T3: el contrato dice que las alertas no se exportan y dónde están sus reglas; D-S33-10 queda sin efecto. Las dos van como duda al titular |
| Nombres canónicos de Costa Central, comunas y regiones (traspaso v36 §12) | 🔒 1: compara esos bloques completos |
| Textos de producto: sin « · » nuevo, sin «peor situación», sin mayúsculas sostenidas | los textos que instalan T1 y T3 |
| Una etiqueta nueva no se publica sin decisión | el encabezado se quita y el resto sigue en lista cerrada |
| Conjunto D-C1: nueve SLEP con traspaso 2027 | T1: siguen siendo nueve, con 43 comunas |
| R 4.5 con la biblioteca global, sin renv (D36-6) | ENTORNO |

## 3. Invariantes (🔒)

Se miden en la FASE R. En esta tabla, `\|` es la barra vertical y `<H>` es el
`hash_inicial`, el último commit de FASE 0.

| 🔒 | por qué | comando y valor |
|---|---|---|
| 1. Lo ya publicado no cambia fuera de lo aprobado | Son cifras públicas | el comando de T2, punto 2, sobre `HEAD`: termina en `no previsto 0`. Control: con el motor nuevo en los dos lados, y las vistas igual que en T2, da `NO PREVISTO` y código `1` |
| 2. 2026 es, fila por fila, la base de la Agencia | Es la meta | `Rscript --no-init-file tests/test_base_nacional_2026.R 2>/dev/null \| grep -c 'OK: 10460 filas'`, `1`. Control: con el motor anterior como argumento, `"$T/motor_antes.html"`, da `0` |
| 3. La planilla de la DEP no se toca | No es nuestra | `git diff --name-only <H>..HEAD -- 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx \| wc -l \| tr -d ' '`, `0`. Control: con `20_insumos/cdb_2026.xlsx` en su lugar da `1` |
| 4. El diseño no cambia | Lo aprobó el titular | `git diff --numstat <H>..HEAD -- 30_procesamiento/33_app.jsx 30_procesamiento/33_motor_template.html 30_procesamiento/35_trayectorias_template.html \| cut -f1,2 \| tr '\t' '-' \| tr '\n' ' '`, `4-4 2-2 1-1 `. Control: sin la ruta del `.jsx` da `2-2 1-1 ` |
| 5. Ningún RUT en el log ni en los anexos | Ley de datos personales | `cat <EXP>/50_log.md <A>/* \| grep -acE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]'`, `0`. Control: sobre `printf '%s%s\n' 12.345.678 -5` da `1` |

## 4. FASE 0

Los pasos del marco, sección 5. En el paso 3 se commitean el encargo y sus anexos;
los dos registros de la sesión quedan para T3. En el paso 4, con `medir.R`:

- **H1:** `git branch --show-current; git rev-list --count origin/main..HEAD; git rev-list --count HEAD..origin/main`, esperado `main / 1 / 0`: el único commit de más es el de este encargo.
- **H2:** `git status --porcelain --untracked-files=all | grep -v 20261229_base_nacional_y_postergaciones`, esperado `?? 50_documentacion/andamios/20261229_errores_asistente_sesion37.md / ?? 50_documentacion/andamios/20261229_pendientes_sesion37.md`.
- **H3:** `git diff --stat 83f116c HEAD -- . ':!50_documentacion/encargos' | wc -l | tr -d ' '`, esperado `0`. Con otro valor, otra sesión publicó algo: si `git apply --check <A>/50_codigo.patch` y `git apply --check <A>/50_documentos.patch` pasan, se sigue.
- **H4:** `md5sum 20_insumos/20261229_cdb_2026_nacional.xlsx 20_insumos/20261229_cdm_2026_nacional.xlsx | cut -c1-32`, esperado `1fbf555f483d9f40a489875330731456 / 1a85d959f1075c972769b11797a09edb`. Con otro valor: condición 1.
- **H5:** `Rscript --no-init-file <K>/sonda_entorno.R --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=<A>/50_0_entorno_esperado.txt | tail -1`, esperado `comparadas: 7 | difieren: 0`. La versión mínima de la consola para este modelo es la 2.1.354.
- **H6:** `Rscript --no-init-file -e 'p <- c("arrow","dplyr","fs","here","janitor","jsonlite","purrr","readr","readxl","rprojroot","stringi","stringr","tibble","tidyr"); cat(sum(!vapply(p, requireNamespace, NA, quietly = TRUE)))' 2>/dev/null`, esperado `0`. Con otro valor, T2 no puede correr: se anota qué paquete falta y T1 se completa igual, sin sus pruebas de R.

## 5. Tareas

### T1: el código, los datos y las decisiones

ALCANCE: las rutas de `<A>/50_md5_codigo.txt`; los nombres antiguos que el parche
retira (`tests/test_cobertura_vacia.R` y las dos fichas de `20_insumos/`); y
`20_insumos/20261229_cdb_2026_nacional.xlsx` y `20_insumos/20261229_cdm_2026_nacional.xlsx`.
Subagentes: 0.

1. Lo publicado hoy, para comparar después: `T="${TMPDIR:-/tmp}/base_nacional"; git show HEAD:docs/index.html > "$T/motor_antes.html"; git show HEAD:docs/trayectorias.html > "$T/vista_antes.html"; ls "$T"/*_antes.html | wc -l | tr -d ' '`, esperado `2`.
2. `git apply --index <A>/50_codigo.patch; echo $?`, esperado `0`.
3. `mv -f 20_insumos/20261229_cdb_2026_nacional.xlsx 20_insumos/cdb_2026.xlsx && mv -f 20_insumos/20261229_cdm_2026_nacional.xlsx 20_insumos/cdm_2026.xlsx && git add -- 20_insumos/cdb_2026.xlsx 20_insumos/cdm_2026.xlsx; echo $?`, esperado `0`.
4. `md5sum -c --quiet <A>/50_md5_codigo.txt; echo $?`, esperado `0`.
5. Las dos pruebas que no necesitan el pipeline: `for p in test_categoria test_postergaciones; do Rscript --no-init-file tests/$p.R 2>/dev/null | grep '^==='; done`, esperado `=== CATEGORIA OK: 29 etiquetas reconocidas + 9 desconocidas detenidas === / === POSTERGACIONES OK: 5 comunas fuera de los SLEP con 65 establecimientos; 43 comunas con traspaso 2027; en 2027 entran 12 SLEP; 285 establecimientos de julio conservados ===`.
6. `git diff --cached --name-only | wc -l | tr -d ' '`, esperado `31`, y `git status --porcelain | grep -c '^.[MD]'`, esperado `0`. Commit: `feat(datos): base nacional 2026 y comunas que postergaron su traspaso`. Aquí el commit va sin rutas después de `--`, porque el índice ya es exactamente la tarea y tiene archivos movidos.

### T2: el motor y la vista

ALCANCE: `docs/index.html`, `docs/trayectorias.html` y `40_salidas/` (ignorada). Subagentes: 0.

1. `T="${TMPDIR:-/tmp}/base_nacional"; bash <A>/50_correr.sh pipeline "$T"`, con `--timeout=900` y en segundo plano, esperado `Ejecutados: 30, 31, 32, 33, 35 / SLEP 45 (filas 405), referente 9 filas / codigo 0`.
2. `T="${TMPDIR:-/tmp}/base_nacional"; Rscript --no-init-file <A>/50_verificar_publicado.R "$T/motor_antes.html" docs/index.html "$T/vista_antes.html" docs/trayectorias.html 2>/dev/null`, esperado `filas 2026 nuevas 10051 | SLEP con otras cifras 2016-2019 4 | establecimientos fuera de un SLEP 65 | alertas 409 a 10460 | celdas recontadas 14180 | referente 2019 basica 940 a 984, media 266 a 281 | no previsto 0`. Con `NO PREVISTO`: condición 2.
3. Las PRUEBAS. `$T/pruebas_detalle.txt` se copia a `<A>/50_pruebas.txt`: son nueve líneas de resultados, sin datos.
4. `md5sum docs/trayectorias.html | cut -c1-32`, esperado `18adb5dd0169de827d267be92f25bf69`. La vista no lleva fecha y debería salir idéntica a la de la sesión redactora; si no, y el punto 2 pasó, es una duda y se sigue.
5. Commit: `feat(deploy): motor y vista con la Categoria 2026 nacional`.

### T3: la documentación

ALCANCE: las rutas de `<A>/50_md5_documentos.txt`; `50_documentacion/activa/contrato_categoria_desempeno_v1.md`, que pasa a la versión 2 con otro nombre; `50_documentacion/andamios/20261229_errores_asistente_sesion37.md` y `50_documentacion/andamios/20261229_pendientes_sesion37.md`; y `40_salidas/categoria_rbd_contrato.parquet` (ignorado). Subagentes: 0.

1. `git apply --index <A>/50_documentos.patch; echo $?`, esperado `0`, y `md5sum -c --quiet <A>/50_md5_documentos.txt; echo $?`, esperado `0`. La suite viene ya generada: no se corre `documentar.R`.
2. `Rscript --no-init-file 30_procesamiento/34_exportar_contrato_categoria.R 2>&1 | grep -oE '[0-9]+ filas, 5 columnas'`, esperado `51704 filas, 5 columnas`.
3. Que nada vigente cite un nombre retirado: `git grep -lE 'contrato_categoria_desempeno_v1|test_cobertura_vacia' -- README.md 00_run_all.R 10_utils 30_procesamiento 50_documentacion/suite '50_documentacion/activa/*.md' ':!50_documentacion/activa/backlog_acumulativo.md' ':!50_documentacion/activa/50_ordenacion_repositorio.md' ':!50_documentacion/activa/decisiones' | wc -l | tr -d ' '`, esperado `0`. Lo excluido son registros fechados, que conservan el nombre de su momento. `tests/test_cobertura_parcial.R` nombra a la prueba que reemplaza, y está bien.
4. `git add -- 50_documentacion/andamios/20261229_errores_asistente_sesion37.md 50_documentacion/andamios/20261229_pendientes_sesion37.md`, y commit, también sin rutas: `docs(proyecto): contrato v2, suite y textos al dia con 2026 nacional`. La regresión de esta tarea es el punto 2: el único código que cambia es el paso 34; las PRUEBAS se repiten en la FASE R.
5. Se anotan, con `--anotar=pendiente`, `publicar, con slep_idps y slep_simce_adecuado al día y el motor mirado: git push origin main`; y con `--anotar=duda`, `el contrato v2 no exporta las alertas y D-S33-10 queda sin efecto; se revierte agregando un segundo parquet al paso 34; ¿basta con que el contrato diga dónde están las reglas?`.

## 6. Lo que la FASE R mira además

- El caso plantado: el control del 🔒 1 y el del 🔒 2.
- Las PRUEBAS, otra vez, sobre el último commit.
- `git diff --name-only <H>..HEAD` está en los ALCANCE.
- La lectura de los diffs: que ningún texto diga que 2026 tiene cobertura parcial, salvo los que explican el mecanismo o cuentan la historia.

## 7. Fuera de este encargo

| qué | por qué |
|---|---|
| Publicar | lo decide el titular, con los dos productos hermanos al día y el motor mirado. Queda como pendiente con su comando: `git push origin main` |
| El mismo archivo en `slep_idps` y `slep_simce_adecuado` | son otros repositorios, con su propia sesión |
| #29, cambiar `ANIO_EN_CURSO` a 2027 | en enero, y falta decidir si se muestran doce SLEP con un calendario provisorio. El código ya lo soporta: lo prueba el caso 4 de `tests/test_postergaciones.R` |
| #28, la referencia regional del resumen | necesita una maqueta aprobada; su parte de cobertura queda resuelta aquí |
| Calbuco y Requínoa | podían apelar hasta el 2026-12-29. Si se acoge una apelación, se agrega su fila al archivo de postergaciones |
| #30 y #31 | uno depende de otro repositorio y el otro, de una decisión para todo el sitio |
| #6, #9, #11, #12, #16, #17, #26, #32 y #33 | son del kit, de otra máquina o de otros repositorios |
| `ESTADO.md`, el backlog y el traspaso | los escribe el cierre de la sesión |

## Anexo de auditoría de redacción

- Nivel: 3 (puntaje 5: C1, C2 y C8)
- Rondas: 1 de 3 (un revisor independiente, que cumplió los tres papeles: conformidad, técnico y simulación)
- Capa 1: `resumen | premisas 0 | cifras 0 | bloques 0 | bash 0 | secretos 0 | modelo 0 | no_reejecutables 0`; `--simular` código 0; `--anexo` código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: las siete de la sesión 37 y las de la sección 12 del traspaso v36
- Ronda 1: BLOQUEA 0, CORREGIR 7, MENOR 8
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 6
- Límite declarado: nada corrió en Windows ni con R 4.5; se mide en FASE 0 y en T2. El encargo completo, de la FASE 0 a la FASE L, se corrió en Linux con R 4.3 después de corregir, y solo H5 dio distinto, por el sistema y la versión de R. Las correcciones de la ronda no las vio otro revisor: las cubren las pruebas, los defectos plantados y esa corrida
- Condición de la sesión: completa

Control positivo, corrido sobre la versión que se entrega:

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| 🔒 1, `50_verificar_publicado.R` | el motor nuevo en los dos lados | `NO PREVISTO`, código `1` | `no previsto 0` |
| 🔒 1, el reconteo | una región con un establecimiento de más en 2026 | `distribucion distinta del reconteo` | `celdas recontadas 14180` |
| 🔒 2, `test_base_nacional_2026.R` | el motor publicado antes | `10051 de menos` | `10460 filas publicadas iguales` |
| `spot_check_publicado.R`, transporte | la misma región alterada | `FALLA celdas distintas: distribucion 1` | `14180 celdas` |
| `test_postergaciones.R` | el paso 30 de partida; una comuna de menos en el archivo; sin la regla de julio | falla en los casos 1, 1 y 5 | `POSTERGACIONES OK` |
| `test_categoria.R` | la traducción de partida | falla en la primera etiqueta con encabezado | `29 etiquetas reconocidas` |
| `test_cobertura_parcial.R` | el paso 32 sin su filtro | falla | `COBERTURA PARCIAL OK` |
| `test_auditoria_f3.R` | la auditoría sin la corrección de F3 | `FALLA (1 discrepancias)` | `AUDITORIA F3 OK` |

# Traspaso de cierre: slep_categoria_desempeno v36

## 1. Identificación

- **Proyecto:** slep_categoria_desempeno
- **Versión:** v36
- **Fecha:** 2026-12-29
- **Sesión:** 36, CONTINUATION, en la estación Windows (`estacion_windows`), del 2026-12-16 al 2026-12-18; cierre pedido por el titular el 2026-12-21 y reemitido el 2026-12-29 (el primer `/cierre` se detuvo por la versión de SETTINGS del paquete y por la mención de la herramienta, regla del kit del 2026-12-28). Foco: SLEP con traspaso 2027 con la regla de cartera D-C1, etiquetas de categoría en lista cerrada (#22, parte 1), la pestaña «Avances y alertas» con el diseño común de los productos SIMCE hermanos y la Categoría 2026 en los ocho SLEP de la Región de Valparaíso.
- **Entorno:** chat con las carpetas `C:\GitHub` (repositorios) conectada por el puente (mediciones, redacción y evaluación de encargos, depósito de archivos) + contenedor Linux del chat (R 4.3.3, Chrome sin interfaz) para simular encargos y probar textos y vistas + navegador integrado de la aplicación (recopilación de fichas del portal de la Agencia, perfil público) + el ejecutor de encargos, lanzado con herdr en modo automático de permisos (siete encargos). El contexto del chat se compactó al menos una vez.
- **Normativos usados:** `POLITICA_PROYECTO.md` con encabezado `> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y` (kit; la copia de `activa/` trae `> **Versión 6.8 — vigente.** Documento maestro único de arquitectura y` y la sincroniza `/cierre`); `SETTINGS_Y_PROMPTS_OPERACIONALES.md` con encabezado `> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo` (kit, fuente: `sed -n 3p` por el puente, 2026-12-29; la copia de `activa/` trae la Versión 53). Los siete encargos corrieron con el protocolo v1.16; el kit trae hoy la v1.21 (fuente: primera línea de `encargo_autonomo_claude_code_v1.md`, 2026-12-29) y SETTINGS 57 todavía cita la v1.18.
- **Archivos principales modificados:** `10_utils/10_configuracion.R`, `10_utils/10_categoria.R` (nuevo), `10_utils/10_alertas.R`, `30_procesamiento/30_construir_auxiliares.R`, `31_leer_normalizar.R`, `33_generar_html.R`, `33_app.jsx`, `33_motor_template.html`, `docs/index.html`, `docs/trayectorias.html`, `tests/auditar_cifras.R`, `tests/spot_check_publicado.R`, `tests/test_alertas.R`, `tests/test_categoria.R` (nuevo), `tests/test_auditoria_f3.R` (nuevo), `README.md`, `.gitignore`, `50_documentacion/activa/50_datos_versionados_autorizados.md`, `20_insumos/20261210_portal_cd_2026_slep_region_valparaiso.tsv` y `20_insumos/20261218_portal_cd_2026_resto_region_valparaiso.tsv` (versionados), cinco decisiones nuevas en `50_documentacion/activa/decisiones/` (`20261216_decision_slep_traspaso_2027.md`, `20261217_decision_etiquetas_categoria.md`, `20261217_decision_avances_y_alertas.md`, `20261218_decision_ajustes_avances_y_alertas.md`, `20261218_decision_cobertura_2026_region_valparaiso.md`), siete expedientes en `50_documentacion/encargos/202612/` y tres documentos de diseño depositados en `50_documentacion/andamios/` en este cierre.

## 2. Resumen ejecutivo

La sesión corrió siete encargos autónomos (protocolo v1.16); seis cumplieron su meta y uno se detuvo en FASE 0 por la versión de R de la estación, y se reemitió. Los SLEP con traspaso 2027 entraron al motor, primero con un criterio que no seguía la regla de cartera D-C1 (11 SLEP, publicado) y luego corregidos a la regla (9 SLEP, `agno_mes_traspaso_educ`, md5 del conjunto `af0f5c2f…`). La normalización de etiquetas de la Agencia pasó a una lista cerrada que detiene ante una etiqueta desconocida, con F3 de la auditoría corregida (#22, parte 1). La pestaña de alertas se rediseñó como «Avances y alertas» con la línea editorial común de los tres productos SIMCE hermanos, y luego se le aplicaron los ajustes comunes (resumen en párrafos con marcador sobre la frase, trayectoria con años alineados, bloque fijo, panel desplegable, alineamiento vertical medido). La sesión recopiló del portal público de la Agencia las fichas del resto de la Región de Valparaíso, y un encargo llevó la Categoría 2026 a los ocho SLEP de la región como cobertura parcial por SLEP (D36-20). Todo quedó publicado: `origin/main` en `549be94` (fuente: `git status -sb` por el puente, 2026-12-29). El 2026-12-27 el kit reescribió el historial para quitar la mención de la herramienta como autora: los hashes de este traspaso son los nuevos, con su equivalencia en `50_documentacion/decisiones/50_equivalencia_firma.txt`. La base nacional 2026 de Básica y de Media ya llegó al titular (fuente: aviso del titular en el chat, 2026-12-29) y es el primer punto de la sesión 37. Quedan la referencia regional (opción 2 de D36-20) y `ANIO_EN_CURSO` para enero de 2027. Se registraron 15 errores del asistente.

## 3. Estado al cierre

**Funciona:** el motor publicado trae 45 SLEP (9 con traspaso 2027), 2026 vigente en los ocho SLEP de la Región de Valparaíso y sus establecimientos, la pestaña «Avances y alertas» con avances, prioridades, la opción «Todos» y los ajustes comunes, y la vista de trayectorias con 2026 en esos ocho SLEP (fuente: logs de los siete expedientes, leídos completos en la sesión, y comparación bloque por bloque del payload publicado con la simulación de la sesión, 2026-12-18). Pruebas en verde: auditoría F1 a F4, spot-check (9 + 2 celdas), alertas (409 filas), cobertura vacía, trayectorias (45 SLEP, 331 filas) y las dos de #22 (fuente: log de `20261218_cobertura_2026_region_valparaiso`, FASE R). `main` en `549be94` (previo al commit de cierre), al día con `origin/main` (fuente: `git log --oneline -5` y `git status -sb` por el puente, 2026-12-29).

**No funciona / pendiente:** el 2026 de los siete SLEP nuevos viene de las fichas del portal y no tiene otra fuente con qué contrastarlo hasta ingerir la base nacional, que ya llegó al titular y aún no está en el repositorio (#22). La I10 sigue con el bloque 6 pendiente (#16); no bloquea el cierre (D-52). `ANIO_EN_CURSO <- 2026L` (`30_construir_auxiliares.R`) hará que el paso 30 avise desde enero de 2027 (#29).

**Delta respecto a v35:** se cierra #23 (la recopilación del portal de los SLEP de la región se usó en el motor). #22 avanza (parte 1 cerrada). Se abren #28 a #33. Hay 36 commits entre `079f2e1` y `549be94` (fuente: `git log --oneline 079f2e1..HEAD | wc -l` por el puente, 2026-12-29).

## 4. Registro detallado de cambios

### 4.1 SLEP con traspaso 2027 en el motor (encargos `20261216_slep_traspaso_2027` y `_bis`)

- **Archivos:** `30_procesamiento/30_construir_auxiliares.R` (`ANIO_EN_CURSO <- 2026L` y ventana prospectiva de traspaso), `50_documentacion/activa/decisiones/20261216_decision_slep_traspaso_2027.md`, `docs/index.html`, `docs/trayectorias.html`.
- **Categoría:** Datos y normalización.
- **Qué y por qué:** el titular pidió incluir los SLEP que se traspasan en 2027; la ventana se ancla en el año en curso y no en el del directorio. El primer encargo se detuvo en FASE 0 porque esperaba R 4.6 y la estación tiene R 4.5.2 (D36-6: se acepta R 4.5.2 con su biblioteca global); la reemisión publicó 11 SLEP nuevos con `agno_traspaso_educ`, sin leer la compuerta D-C1 del Project (error registrado).
- **Verificación:** filas previas idénticas a lo publicado; referente municipal con las cifras que aceptó el titular (D36-5) (fuente: `20261216_slep_traspaso_2027_bis/50_log.md` y `50_evaluacion.md`).
- **Commits:** `c209fea` (T1), `300a4f0` (deploy); evaluaciones `be747f1` y `510ecf3`.

### 4.2 Regla de cartera D-C1 (encargo `20261216_slep_dc1_cartera`)

- **Archivos:** `30_procesamiento/30_construir_auxiliares.R` (año de traspaso desde `agno_mes_traspaso_educ`, se detiene si no es numérico), la decisión del 2026-12-16 revisada, `docs/`.
- **Categoría:** Datos y normalización.
- **Qué y por qué:** corrige 4.1 con la regla de cartera D-C1 (documento del Project `claude/decision_cartera_slep_traspaso.md`): 9 SLEP con traspaso 2027, el mismo conjunto en los tres productos.
- **Verificación:** 36 → 45 SLEP, 720 RBD agregados, filas previas idénticas; conjunto de nueve códigos con md5 `af0f5c2f0c6c7f2f3552cdde8e851c97` (fuente: `20261216_slep_dc1_cartera/50_log.md`, 618 líneas, y `50_evaluacion.md`).
- **Commits:** `528876d` (T1), `83f547a` (deploy), `705fde7` (log), `251a2b5` (evaluación).

### 4.3 Etiquetas de categoría en lista cerrada (#22, parte 1; encargo `20261217_etiquetas_categoria`)

- **Archivos:** `10_utils/10_categoria.R` (nuevo: lista cerrada de diez etiquetas con sus equivalencias medidas), `30_procesamiento/31_leer_normalizar.R` (validaciones 6.1 a 6.3 en `stop`), `tests/auditar_cifras.R` (F3 con categorías en 0), `tests/test_categoria.R` y `tests/test_auditoria_f3.R` (nuevos), la decisión del 2026-12-17.
- **Categoría:** Validación / integridad.
- **Qué y por qué:** una etiqueta nueva de la Agencia nunca se publica sin decisión; equivalencias medidas en las fichas del portal de los SLEP de la región: «SIN CATEGORÍA POR TAMAÑO» = baja matrícula (212 de 212), «POR DATOS FALTANTES» = falta de información (5 de 5), «MEDIO-BAJO PROVISORIO (NUEVO)» = «MEDIO-BAJO (NUEVO)» (4 de 4).
- **Verificación:** payload y vista idénticos; las pruebas nuevas fallan con el código anterior (fuente: `20261217_etiquetas_categoria/50_log.md`, 596 líneas, y `50_evaluacion.md`).
- **Commits:** `c7a0c60` (T1), `2b1ed52` (deploy), `9cc3d62` (log), `b9b1cf3` (evaluación).

### 4.4 Iniciativa de productos hermanos y línea editorial de las alertas (documentos de diseño)

- **Archivos:** `50_documentacion/andamios/20261217_iniciativa_alineamiento_y_datos_canonicos.md`, `20261217_linea_editorial_alertas.md` y `20261218_diseno_avances_y_alertas.md`, copias depositadas en este cierre de los documentos del Project que escribió la sesión.
- **Categoría:** Documentación de proyecto.
- **Qué y por qué:** decisiones del titular I-1 a I-6 (productos separados con lo común en el kit; frentes A, código común, y B, datos canónicos; avance paso a paso; formato original más parquet; sin comprimidos) y la línea editorial y el diseño común de «Avances y alertas» para los tres productos. Se depositan porque el Project no es fuente (POLITICA §0.7).
- **Verificación:** copia literal del texto del Project, leído en el cierre.

### 4.5 Pestaña «Avances y alertas» (encargo `20261217_avances_y_alertas`)

- **Archivos:** `10_utils/10_alertas.R` (reglas de avances y prioridad), `30_procesamiento/33_generar_html.R`, `33_app.jsx`, `33_motor_template.html`, `tests/test_alertas.R` (36 casos de reglas y 10 de prioridad), `README.md`, la decisión del 2026-12-17, `docs/index.html`.
- **Categoría:** Diseño UI — Motor base y diseño.
- **Qué y por qué:** rediseño aprobado por el titular sobre lienzos (propuesta 2): avances primero, alertas por prioridad crítica, alta y seguimiento, opción «Todos» que junta niveles solo en el conteo de establecimientos.
- **Verificación:** solo cambia el bloque `alertas` (73 filas; prioridad 3/5/3; avances 2/4/1) (fuente: `20261217_avances_y_alertas/50_log.md`, 682 líneas, y `50_evaluacion.md`).
- **Commits:** `49930a0` (T1), `14ec5f7` (deploy), `fa9dde5` (log), `88e9787` (evaluación).

### 4.6 Ajustes comunes y trayectoria alineada (encargo `20261218_ajustes_avances_y_alertas`)

- **Archivos:** `30_procesamiento/33_app.jsx` (`resumenAlertas`, `Trayectoria` con `anios` y `nivel`, leyenda, recuadro emergente, bloque fijo, panel desplegable), `33_motor_template.html` (estilos y relleno medido), la decisión del 2026-12-18, `docs/index.html`.
- **Categoría:** Diseño UI — Motor base y diseño.
- **Qué y por qué:** el titular vio los años desalineados en la trayectoria (error registrado), pidió los ajustes del diseño común (§4 bis), el marcador sobre la frase completa y el alineamiento vertical con la misma tinta arriba y abajo (D36-16 a D36-19).
- **Verificación:** payload y vista idénticos; textos del resumen probados con 28.338 combinaciones de territorio y nivel en Chrome sin interfaz; relleno medido en el navegador de la estación (fuente: `20261218_ajustes_avances_y_alertas/50_log.md`, 660 líneas, y `50_evaluacion.md`).
- **Commits:** `5de0ee5` (T1), `cdb386f` (deploy), `e73113f` (log), `a213ee2` (evaluación).

### 4.7 Recopilación de las fichas del resto de la Región de Valparaíso

- **Archivos:** `20_insumos/20261218_portal_cd_2026_resto_region_valparaiso.tsv` (521 RBD).
- **Categoría:** Datos y normalización.
- **Qué y por qué:** pedido del titular: la Categoría de los RBD de la región que faltaban, desde el portal público de la Agencia (perfil «Otros», sin credenciales), en seis lotes secuenciales del navegador integrado, con segunda lectura de los 8 RBD cuyo historial repetía el del anterior (todas iguales).
- **Verificación:** 510 fichas, 11 sin ficha, 0 errores; cada ficha nombra su RBD; las 3.826 categorías 2016-2019 de los dos archivos de fichas coinciden con las bases de la Agencia (fuente: conteos en el contenedor y cotejo en R, sesión 36).

### 4.8 Categoría 2026 en los ocho SLEP de la región (encargo `20261218_cobertura_2026_region_valparaiso`)

- **Archivos:** `10_utils/10_configuracion.R` (`COBERTURA_PARCIAL` de 2026 con 501, 502, 503, 504, 505, 506, 508 y 509), `30_procesamiento/31_leer_normalizar.R` (bloque 4bis: lectura de las fichas del portal), `tests/spot_check_publicado.R`, `.gitignore`, `50_documentacion/activa/50_datos_versionados_autorizados.md`, los dos archivos de fichas (versionados), la decisión del 2026-12-18, `docs/`.
- **Categoría:** Pipeline R.
- **Qué y por qué:** D36-20 (opción 1): la cobertura sigue por SLEP; Costa Central sigue leyendo sus xlsx; los otros siete SLEP leen 2026 de las fichas.
- **Verificación:** filas publicadas antes, idénticas; 336 filas por RBD agregadas, iguales a sus fichas; vista con 14 puntos de 2026 (fuente: `20261218_cobertura_2026_region_valparaiso/50_log.md`, 626 líneas, y `50_evaluacion.md`).
- **Commits:** `12977fd` (T1), `49138a3` (deploy), `8d7c5c5` (log), `5b71483` (evaluación).

## 5. Backlog acumulativo

Entradas nuevas de la sesión 36 en `50_documentacion/activa/backlog_acumulativo.md`, con numeración provisional 120 a 127 (la fija el ejecutor).

## 6. Bugs de la sesión

- **SLEP 2027 publicados con otra regla (11 en vez de 9).** Síntoma: el motor mostró Chacabuco y Los Viñedos como traspaso 2027. Causa: `30_construir_auxiliares.R` usaba `agno_traspaso_educ`, y la regla de cartera D-C1 fija `agno_mes_traspaso_educ`. Solución: encargo `20261216_slep_dc1_cartera` (`528876d`). Patrón: un campo del directorio con dos variantes se elige por la regla de cartera escrita, no por el nombre. Estado: resuelto.
- **Años desalineados en la columna Trayectoria de «Avances y alertas».** Síntoma: filas de Educación Media o con años faltantes corridas a la izquierda. Causa: el componente `Trayectoria` dibujaba solo los años de cada serie. Solución: prop `anios` con huecos vacíos (`5de0ee5`). Patrón: un componente reutilizado en una tabla se prueba con series de distinto largo. Estado: resuelto.
- **Regla CSS duplicada `.alertas-card-tit` (A-06).** Cosmética; retirada en `5de0ee5`. Estado: resuelto.

## 7. Aprendizajes y restricciones

1. **La regla escrita no basta para un error mecánico que se repite.** El ejecutor leyó el primer tramo del encargo sin `limit=200` en cinco corridas seguidas, aunque el encargo lo pedía de forma explícita; la línea de `mktemp` en el lanzamiento sí corrigió su error. Regla: un error mecánico que reincide se ataca desde el mensaje de lanzamiento o con un control de `medir.R` (#26).
2. **Un encargo armado desde el anterior hereda sus esperados.** La revisión encontró un `fuera 18` copiado que la lista nueva no daba. Regla: todo esperado se recalcula en la simulación del encargo nuevo; la simulación completa por un revisor independiente lo detecta.
3. **Una recopilación por navegador necesita control de arrastre.** Lotes secuenciales (nunca paralelos), encabezado de cada ficha con su RBD y segunda lectura de los historiales repetidos.
4. **Antes de un acto externo, leer los documentos del Project que tocan el tema.** La publicación de 4.1 saltó la compuerta D-C1 escrita en el Project.
5. **Un texto con cifras se prueba con todos los territorios y niveles antes de entregarlo** (28.338 combinaciones en 4.6; los errores de concordancia aparecen fuera de Costa Central).

## 8. Decisiones de diseño

- **D36-5 y D-C1 (SLEP 2027):** 9 SLEP con `agno_mes_traspaso_educ`, el mismo conjunto en los tres productos; referente municipal de la vista con la regla aceptada por el titular. Detalle en `20261216_decision_slep_traspaso_2027.md`.
- **D36-6:** R 4.5.2 con biblioteca global en la estación; las cifras las resguarda el invariante 🔒1 de cada encargo.
- **Lista cerrada de etiquetas (#22, parte 1):** `20261217_decision_etiquetas_categoria.md`.
- **«Avances y alertas» e invariante de niveles (D36-14):** `20261217_decision_avances_y_alertas.md`. Alternativas descartadas: siete tarjetas por tipo; una página con otra estética.
- **Ajustes comunes (D36-16 a D36-19):** `20261218_decision_ajustes_avances_y_alertas.md`.
- **D36-20 (cobertura 2026 por SLEP):** `20261218_decision_cobertura_2026_region_valparaiso.md`. Alternativa postergada: cobertura por región con referencia regional (opción 2), que necesita maqueta aprobada.
- **Iniciativa de productos hermanos (I-1 a I-6):** en `50_documentacion/andamios/20261217_iniciativa_alineamiento_y_datos_canonicos.md`, a la espera de su decisión de diseño escrita (paso 0).

## 9. Constantes y parámetros

| Constante | Valor anterior | Valor nuevo | Archivo | Motivo |
|---|---|---|---|---|
| `ANIO_EN_CURSO` | (no existía) | `2026L` | `30_procesamiento/30_construir_auxiliares.R` | ventana de los SLEP con traspaso futuro (4.1) |
| `COBERTURA_PARCIAL` | `"2026" = c("503")` | `"2026" = c("501", "502", "503", "504", "505", "506", "508", "509")` | `10_utils/10_configuracion.R` | D36-20 (4.8) |
| `ETIQUETAS_CATEGORIA` | (no existía) | lista cerrada de diez claves | `10_utils/10_categoria.R` | #22, parte 1 (4.3) |

Vigentes sin cambio en `10_utils/10_configuracion.R`: `ANIO_VIGENTE_NACIONAL <- 2019L`, `ANIO_ALERTAS_DESDE <- 2026L`.

## 10. Arquitectura de archivos

Escáner regenerado en este cierre. Cambios de estructura: `10_utils/10_categoria.R`, `tests/test_categoria.R` y `tests/test_auditoria_f3.R` (nuevos); los dos archivos de fichas versionados en `20_insumos/` con su fila en `50_datos_versionados_autorizados.md` y su reapertura en el `.gitignore`; cinco decisiones y siete expedientes nuevos; tres documentos de diseño en `andamios/`.

## 11. Pendientes y ruta sugerida

### Inventario

| # | Descripción | Tipo | Impacto | Dependencias | Complejidad | Precauciones y enfoque | Criterio de éxito sugerido |
|---|---|---|---|---|---|---|---|
| 22 | Base nacional 2026 (parte 2): ingesta nacional, archivos de la DEP como fuente canónica de Costa Central, particulares subvencionados, y retiro de las fichas del portal cotejándolas antes con la base | funcionalidad y datos | alto | las dos bases ya llegaron al titular (2026-12-29); se piden al abrir | alta | sonda de estructura en FASE 0; cotejo de la DEP y de las fichas contra la base antes de reemplazar; `ANIO_VIGENTE_NACIONAL` a 2026 y `COBERTURA_PARCIAL` vacía; la parte 1 (lista cerrada, F3) ya está | payload contra base nacional y DEP, 0 diferencias por RBD × nivel; fichas retiradas o archivadas |
| 28 | Cobertura por región y referencia regional del resumen de «Avances y alertas» (opción 2 de D36-20) | funcionalidad | medio | maqueta aprobada por el titular | media | maqueta primero (forma y textos); cambia la regla 6.6 del paso 31 y los textos de cobertura del motor; los 466 RBD con ficha fuera de SLEP ya están versionados | región y comunas de Valparaíso con 2026; referencia regional en el resumen con sus textos probados en todos los territorios |
| 29 | `ANIO_EN_CURSO` en enero de 2027 | deuda técnica | medio | fecha (enero de 2027) | baja | el paso 30 avisa con un año de desfase y se detiene con dos; actualizar a `2027L` y revisar qué SLEP pasan a vigentes | `run_all()` sin el aviso de `ANIO_EN_CURSO` y el conjunto D-C1 coherente con el año |
| 30 | Nombres de establecimientos con ñ | datos | bajo | `slep_ficha_establecimiento` fija el md5 de sus reglas (diccionario D1) | baja | planilla de eñes en `C:\GitHub\_fuera_de_repo\`; encargo propio | nombres con ñ iguales a los de la ficha |
| 31 | Separador « · » en otras vistas del motor | mejora visual | bajo | decisión del titular para todo el sitio | baja | proponer el reemplazo con una maqueta | sin « · » en el sitio, o la excepción decidida |
| 32 | `slep_simce_adecuado` y `slep_idps` adoptan el diseño común de «Avances y alertas» | funcionalidad, fuera de este repo | medio | sesiones de esos repositorios | media | `50_documentacion/andamios/20261218_diseno_avances_y_alertas.md` | los tres productos con la misma estructura y lenguaje |
| 33 | Iniciativa de productos hermanos y datos canónicos: paso 0 (decisión de diseño escrita de los frentes A y B) | gobernanza, BIBLIOTECA | medio | sesión del kit | media | `50_documentacion/andamios/20261217_iniciativa_alineamiento_y_datos_canonicos.md` | decisión de diseño aprobada por el titular |
| 25 | Documentación: contrato v2 con el bloque `alertas`, suite, `gobernanza_datos.md`, D-S33-10, los tres textos imprecisos del encargo de trayectorias y el comentario de `10_utils/10_categoria.R` que atribuye el primer archivo de fichas a la «sesion 33» (es de la 34) | documentación | medio | después de #22 | media | precisar el alcance de cada uno al abrir | cada documento al día |
| 16 | Bloque 6 de la ordenación (D-S33-8) | deuda técnica | medio | #17 | media | medir en FASE 0 que el inventario corre | I10 `PASA - exigible: si` |
| 17 | `bash` de `95_inventariar_versionado.R` y de la I10 en Windows | deuda del kit, BIBLIOTECA | medio | kit | baja | no pivotar desde este repo | el inventario corre en `estacion_windows` |
| 26 | Reglas de encargos al kit: primer tramo de lectura sin `limit=200` (cinco corridas seguidas), anclas repetidas al editar el log, tandas agrupadas, pre-registro manual de commits (DP-01) y 🔒1 repetido sobre el mismo contenido (DP-02 de `20261218_cobertura_2026_region_valparaiso`), relectura de diffs ya leídos | deuda del kit, BIBLIOTECA | medio | kit | media | control mecánico (lanzamiento o `medir.R`), no más texto | el protocolo o `medir.R` rechazan el caso |
| 6 | Re-clonar el Mac (historial reescrito en v27) | deuda heredada, manual | bajo | acceso al Mac | baja | respaldar su `CLAUDE.md` local | Mac sin hashes previos a v27 |
| 9 | Hermanos: medir `--fg-3` y `--border-2` | observación externa | fuera de este repo | sesiones de esos repos | baja | sin cambio | medido allá |
| 11 | PAT-14 al catálogo | gobernanza, BIBLIOTECA | medio | kit | baja | sin cambio | entrada PAT-14 vigente |
| 12 | `10_locale.R` desfasado en tres repos | deuda del kit, BIBLIOTECA | medio | kit | baja | re-medir md5 antes de actuar | md5 igual a la plantilla |

Cerrado en la sesión: #23 (la recopilación de los SLEP de la región se usó en 4.8).

### Evaluación de deuda técnica

Zonas frágiles: el 2026 de las fichas del portal (una sola fuente, hasta la base nacional); el bloque transpilado del template (M-DERIVA); la vista de trayectorias como segunda página de `docs/` que solo regenera `run_all()`; `ANIO_EN_CURSO` fijo, que exige una acción en enero.

### Auditoría de cierre (POLITICA 5.6, preguntas de cierre)

- 2. ¿El pipeline corre de cero sin intervención manual? → Sí: los encargos corrieron los pasos 30 a 33 y 35 con `rc 0` (fuente: logs de los expedientes).
- 6. ¿Outputs reproducibles e idempotentes? → Sí: el payload publicado es igual, bloque por bloque, al regenerado en el contenedor con el mismo código e insumos.
- 8. ¿Nombres sin tildes, ñ ni espacios? → Sí en todos los archivos nuevos.
- 10. ¿Versionado conforme? → No: bloque 6 pendiente (#16).

### Compuerta de dudas

| supuesto | predicado | medicion | destino |
|---|---|---|---|
| El 2026 de las fichas del portal de los siete SLEP nuevos es igual al de la base nacional | 0 diferencias por RBD × nivel entre las fichas y la base nacional 2026 | cruce en la FASE 0 del encargo de #22 | **registrada** (#22) |
| Los archivos de la DEP coinciden con la base nacional 2026 (heredada) | 0 diferencias por RBD × nivel entre los dos archivos DEP y la base nacional | cruce en la FASE 0 del encargo de #22 | **registrada** (#22) |
| El aviso de cobertura con ocho SLEP y la pestaña de un SLEP nuevo se leen bien en el navegador del titular (se revisaron en Chrome sin interfaz del contenedor) | aviso legible en dos o tres líneas; resumen de Marga Marga sin cortes | revisión del titular en el sitio publicado | **registrada** |
| La vista de trayectorias se lee igual en Safari de iPhone que en Chrome (heredada) | filtros sin tercera fila en 390 px; animación sin saltos | revisión del titular en el iPhone | **registrada** |
| La segunda señal se lee en Safari de iPhone y en escritorio igual que en Chrome (heredada) | leyenda con 5 alturas; anillo del vigente | revisión del titular en el sitio publicado | **registrada** |
| Los 70 avisos de codificación de `suitedoc` no afectan a otros proyectos (heredada) | `generar_suite()` con `options(warn = 1)` da 0 avisos | corrida en `herramientas_dev` | **registrada** (alcance del kit) |

Resuelta en la sesión: «Sin categoría por tamaño» equivale a baja matrícula (212 de 212 en las fichas de los SLEP de la región, medido para #22, parte 1).

### Ruta sugerida

1. #22 con las bases nacionales 2026 de Básica y de Media, que el titular adjunta al abrir: sonda de estructura, cotejo con la DEP (Costa Central) y con las fichas del portal (los otros siete SLEP de la región), y luego su encargo. Criterio: 0 diferencias por RBD × nivel, o cada diferencia explicada al titular antes de reemplazar.
2. #29 en los primeros días de enero de 2027 (puede ir en el mismo encargo de #22). Criterio: `run_all()` sin el aviso.
3. #28 después de #22: la referencia regional se calcula sobre la base nacional. Criterio: maqueta aprobada y textos probados en todos los territorios.
4. #25 después de #22; #16, #17, #26, #33, #11 y #12 en una sesión BIBLIOTECA.

## 12. Instrucciones específicas para la próxima sesión

- ✅ PRIMER PUNTO AL ABRIR: pedir al titular las bases nacionales de Categoría de Desempeño 2026 de Básica y de Media; él las adjunta a la sesión (pesan poco).
- ⚠️ NO nombrar un establecimiento que no salga de la salida de un script sobre `caracterizacion_establecimientos.xlsx` o el directorio, tampoco al margen de una respuesta.
- ⚠️ NO dar un comando de terminal para abrir el ejecutor de encargos: el titular lo lanza con herdr; basta el bloque de lanzamiento, con la línea «La primera llamada a la shell es la de mktemp».
- ⚠️ NO dar por bueno un entregable visual con una vista previa sustituta: se mide en el visor real.
- ⚠️ NO reemplazar 2026 de Costa Central por la base nacional sin cotejarla antes con la DEP.
- ⚠️ NO usar mayúsculas sostenidas en textos de interfaz, salvo siglas, ni « · » como separador nuevo.
- ⚠️ NO usar la expresión «peor situación» en textos de producto.
- ⚠️ NO publicar ni recomendar un push sin leer antes los documentos del Project que tocan el tema (compuerta D-C1).
- ✅ ANTES de redactar un encargo, simularlo completo y recalcular todo esperado heredado del encargo anterior.
- ✅ Comandos para el titular en PowerShell, cada uno en su bloque copiable, con `Set-Location -LiteralPath` y ruta completa; para R, `RENV_ACTIVATE_PROJECT=FALSE` y `Rscript --no-init-file`.
- ✅ Cuando el ejecutor reporte un encargo, leer el log completo del encargo antes de responder y escribir la evaluación.
- ✅ Al cerrar, el cierre es siempre el de proyecto.
- 🔒 Cifras 2016-2019 sin cambio; nombres canónicos de Costa Central, de las comunas y de las regiones.
- 🔒 Segunda señal: alturas 7, 13, 19 y 25 px; colores sin cambio.
- 🔒 Vista de trayectorias y pestaña «Avances y alertas»: diseño aprobado por el titular; un cambio de forma necesita su visto bueno.
- 🔒 Conjunto D-C1: 9 SLEP con traspaso 2027, md5 `af0f5c2f0c6c7f2f3552cdde8e851c97`.

## 13. Fragmentos de código de referencia

Lectura de una ficha del portal (bloque 4bis de `31_leer_normalizar.R`): la forma de la línea y el control de arrastre.

```r
m <- regmatches(texto, regexec("^(.*)\\|\\| B:(.*) \\|\\| M:(.*) \\|\\| X:(.*)$", texto))
hdr_ok <- vapply(seq_along(rbd), function(i) grepl(paste0("RBD ", rbd[i], " "), hdr[i], fixed = TRUE), logical(1))
```

Los patrones estables viven en `33_app.jsx`, `10_utils/10_categoria.R`, `10_utils/10_alertas.R` y en las decisiones de `50_documentacion/activa/decisiones/`.

## 14. Síntesis para la apertura

- **Dónde quedó:** el motor publicado trae 2026 vigente en los ocho SLEP de la Región de Valparaíso (Costa Central desde sus xlsx; los otros siete desde las fichas del portal), 45 SLEP con el conjunto D-C1 y la pestaña «Avances y alertas» con el diseño común. `origin/main` estaba en `549be94` antes del commit de cierre, sin nada por publicar. Las bases nacionales 2026 de Básica y de Media ya llegaron al titular y no están en el repositorio.
- **Foco propuesto:** #22, la ingesta de las bases nacionales 2026 de Básica y de Media, con el cotejo de la DEP para Costa Central y de las fichas del portal para los otros siete SLEP de la región antes de reemplazar nada. Criterio de éxito: 0 diferencias por RBD × nivel en los dos cotejos (o cada diferencia explicada al titular) y el 2026 del motor leído de la base nacional.
- **Acciones al abrir:** 1) pedir al titular las dos bases nacionales (Básica y Media), que adjunta a la sesión; es el primer punto; 2) leer el traspaso v36 y ejecutar el 0bis; 3) medir la estructura de las dos bases y los dos cotejos, y proponer el encargo de #22; 4) si ya es enero de 2027, sumar #29 al mismo encargo.
- **Contingencias:** si las bases no traen la categoría 2026 por RBD y nivel con las etiquetas de la lista cerrada, entonces medir la diferencia y decidir con el titular antes de redactar; si un cotejo da diferencias, entonces se muestran al titular y nada se reemplaza sin su decisión; #28 espera a #22.
- **Insumos de la próxima sesión:**
  1. *Normativos* (no se adjuntan; carpeta conectada): `POLITICA_PROYECTO.md` y `SETTINGS_Y_PROMPTS_OPERACIONALES.md`, con la línea de encabezado de su copia en `50_documentacion/activa/` tras la sincronización de este cierre.
  2. *Opcionales:* `CLAUDE.md`, si el foco termina en un encargo.
  3. *Específicos:* las dos bases nacionales de Categoría de Desempeño 2026 (Básica y Media), que el titular adjunta al abrir; `traspaso_cierre_v36.md` (del disco con la carpeta conectada); `50_documentacion/activa/decisiones/20261218_decision_cobertura_2026_region_valparaiso.md`, `10_utils/10_categoria.R` y `30_procesamiento/31_leer_normalizar.R`, críticos para #22.
- **Nota final obligatoria:** si algún archivo listado cambió entre sesiones, adjuntar la versión más actualizada al abrir y avisarlo debajo del mensaje de apertura.

## 15. Errores del asistente

Las 15 filas son de la sesión 36. Es una copia del registro `50_documentacion/andamios/20261216_errores_asistente_sesion36.md`, hecho en el momento de cada error.

| momento | disparador | que_paso | regla_violada | causa_raiz | salvaguarda_presente | patron | gatillo_observable | intentos_previos | costo |
|---|---|---|---|---|---|---|---|---|---|
| Diagnóstico de los SLEP con traspaso 2027, sesión 36 (2026-12-16) | titular («año siguiente al actual es 2027, estamos en diciembre de 2026!») | se explicó la exclusión de los SLEP 2027 con el ancla del script («año siguiente del directorio oficial, que hoy es 2026») y se propuso una constante fija `ANIO_TRASPASO_HASTA <- 2027L`, sin señalar que el defecto es el ancla: la rama prospectiva se mide desde el año del directorio (2025) y no desde el año en curso (2026) | premisa de hecho de un encargo contrastada con la fecha de la sesión (marcador de fuente, tipo 4) | se adoptó el marco del código leído (`ANIO_DATOS_VIGENTE + 1`) sin contrastarlo con la fecha actual de la sesión | userPreferences (marcador de fuente); POLITICA §0.6 | PAT-01, cifra o premisa sin respaldo | premisa temporal tomada de una constante del código sin cotejarla con la fecha de la sesión | 0 | 1 ruta propuesta con el ancla equivocada; corregida en el turno siguiente |
| Redacción del encargo de los SLEP 2027, sesión 36 (2026-12-16) | revisor de conformidad de la auditoría de redacción (CF-01) | se propuso al titular y se redactó el criterio «las cifras de comunas, regiones, el país y los 36 SLEP actuales quedan idénticas» verificando solo el payload del motor; la vista de trayectorias recalcula el referente municipal (municipales fuera del catálogo de SLEP) y con los SLEP 2027 baja de 1.356 a 876 establecimientos en Básica 2016, cifras 2016-2019 incluidas | 🔒 del traspaso v35 «cifras 2016-2019 sin cambio»; marcador de fuente (premisa de encargo sin medir) | se verificó el producto que el cambio buscaba (motor) y no el otro consumidor de `sleps_chile.parquet` (paso 35), que el traspaso nombraba como zona frágil | traspaso v35 §11 (evaluación de deuda: la vista como segunda página de `docs/`) | PAT-01, cifra o premisa sin respaldo | criterio de «sin cambio» medido sobre una sola de las salidas que leen el insumo modificado | 0 | 1 decisión del titular pendiente antes de entregar el encargo; detectado antes del envío |
| Plan de normalización de nombres de establecimiento, sesión 36 (2026-12-16) | asistente lo señaló espontáneamente (al rehacer la medición para la planilla de eñes) | se informó al titular «43 palabras escritas con ñ y sin ella, 216 apariciones sin ñ» y que las reglas de la ficha «no recuperan la ñ»; la medición partía las palabras en las letras con tilde (MARTÍNEZ quedaba como MART y NEZ), y el diccionario D1 de la ficha sí recupera la ñ de sus palabras (Núñez, Niño, Señora); la medición corregida da 39 palabras y 212 apariciones | marcador de fuente: la cifra debe describir lo que midió el conteo citado | el separador de palabras `[^A-ZÑ]+` no admitía letras con tilde, y se afirmó la conducta de D1 sin probarla con una palabra con ñ | userPreferences (marcador de fuente); POLITICA §0.6 | PAT-01, cifra o premisa sin respaldo | conteo de palabras sobre texto con tildes sin una prueba del separador | 0 | 2 cifras y una afirmación corregidas en el turno siguiente |
| Comandos para publicar la evaluación del encargo `_bis`, sesión 36 (2026-12-16) | titular (salida de PowerShell con `error: pathspec ... did not match any file(s) known to git`) | se entregó un bloque de PowerShell cuya primera línea era `git commit -- <ruta>` sobre un archivo sin seguimiento, que falla, y se agregó una nota pidiendo ignorarla en vez de quitarla del bloque | entregar al titular comandos listos para ejecutar, sin pasos que se sabe que fallan | se redactó el bloque y se detectó el error después, sin rehacerlo | userPreferences (comandos en PowerShell, sin collage) | PAT-02, entregable con un paso inválido conocido | comando de commit con pathspec sobre un archivo `??` en `git status` | 0 | 1 comando fallido en la terminal del titular; sin efecto en el repositorio |
| Planilla de eñes para el diccionario D1, sesión 36 (2026-12-16) | sesión de slep_ficha_establecimiento (riesgo «Barros Arana» señalado al preparar su sonda) | se propuso «Araña» para D1 y se informó que los 117 cambios medidos eran «solo de tildes o ñ» como garantía de corrección; las 7 apariciones de ARANA en el directorio son «Barros Arana» (apellido sin ñ), así que la regla las habría escrito mal; la única ARAÑA es «La Araña» | marcador de fuente: la medición citada solo probaba que la diferencia era de tildes o ñ, no que la forma resultante fuera la correcta | la verificación miró el tipo de cambio y no los contextos de cada palabra donde la forma sin ñ también existe | userPreferences (marcador de fuente); pedido del titular de rigor con datos sensibles | PAT-01, cifra o premisa sin respaldo | palabra que existe con y sin ñ en nombres propios, sin revisar sus contextos | 0 | 1 palabra retirada antes del encargo de la ficha; sin efecto en datos publicados |
| Publicación de la categoría, sesión 36 (2026-12-16) | asistente, al cruzar los tres productos por pedido del titular | se recomendó y entregó el `git push` de `c209fea` y `300a4f0` (11 SLEP 2027 con `agno_traspaso_educ`, md5 `0ebf62fc…`) sin leer los documentos nuevos del Project; `claude/decision_cartera_slep_traspaso.md` (D-C1) fija `agno_mes_traspaso_educ` (9 SLEP, md5 `af0f5c2f…`) y una compuerta: ninguno de los tres publica hasta que los tres den el mismo conjunto; el sitio quedó publicado con Chacabuco y Los Viñedos como traspaso 2027 | leer los documentos del Project antes de un acto externo; compuerta D-C1 | el resumen de la compactación anotaba documentos nuevos del Project «que deberían revisarse» y no se leyeron antes de recomendar el push | userPreferences (marcador de fuente, premisa de hecho); compuerta escrita en el Project | PAT-01, cifra o premisa sin respaldo | recomendar un push con documentos del Project sin leer en la sesión | 0 | sitio publicado con 2 SLEP de más; requiere reversión y encargo |
| Decisión sobre los chequeos 6.1 a 6.3, sesión 36 (2026-12-17) | asistente, al medir las filas antes de redactar el encargo | se afirmó al titular que «las 9 filas de la DEP 2026 con Sin categoría y sin motivo van a detener el 6.3» y se recomendó resolverlas con una regla; esas 9 filas están en `20261210_dep_cd_basica_2019_2026.xlsx` (columna CATEGORIA_2026), un archivo de cotejo que el pipeline no lee; los insumos del pipeline (`cdb_2026.xlsx`, `cdm_2026.xlsx`) traen el motivo en todas sus filas sin categoría (8 y 1, «SIN CATEGORIA: BAJA MATRICULA») | marcador de fuente: la afirmación debe describir lo que mide la fuente citada | se trasladó una observación del archivo de cotejo a los insumos del pipeline sin comprobar cuáles lee | userPreferences (marcador de fuente); POLITICA §0.6 | PAT-01, cifra o premisa sin respaldo | atribuir a un insumo del pipeline una cifra medida en otro archivo | 0 | una recomendación con una parte innecesaria; corregida antes de redactar el encargo |
| Propuesta de diseño de la pestaña de alertas, sesión 36 (2026-12-17) | titular («2 salió de insuficiente está mal dicho») | las tarjetas del lienzo mostraban títulos fijos en singular junto a cifras mayores que 1 («2 Salió de Insuficiente», «4 Ascenso sostenido») y la narrativa usaba verbos fijos en plural para cifras que en Educación Media valen 1 («1 siguen», «1 salieron», «entraron 1», «1 establecimientos tienen») | concordancia de número en textos de interfaz generados con cifras variables | se redactaron los textos para el caso «Todos los niveles» sin revisarlos con las cifras de cada nivel | pedido del titular de revisar cada redacción | PAT-02, entregable con un defecto detectable antes de entregar | texto fijo junto a una cifra variable sin probar los valores 0, 1 y más de 1 | 0 | 7 textos corregidos en el lienzo; sin efecto en el repositorio |
| Línea editorial de las alertas y propuesta de la pestaña, sesión 36 (2026-12-17) | asistente, al leer las notas metodológicas de `33_app.jsx` para redactar el encargo | se propuso y se dejó aprobar la cifra total y la vista «Todos los niveles» (principio 1 de `claude/linea_editorial_alertas.md` y lienzo) sin advertir que choca con el invariante del proyecto «Básica y media nunca se mezclan en una cifra agregada» (`README.md` línea 31, nota «Cobertura temporal» del motor, contrato v1 y tres decisiones de matrícula) | premisa de hecho del encargo: revisar los invariantes del proyecto antes de proponer una cifra nueva | la propuesta partió del pedido del titular y de las cifras medidas, sin cotejarla con los invariantes del `README.md` | userPreferences (premisa de hecho de un encargo); `README.md` del proyecto | PAT-01, cifra o premisa sin respaldo | propuesta de una cifra agregada nueva sin leer los invariantes del proyecto | 0 | decisión del titular pendiente antes de redactar el encargo; sin efecto en el repositorio |
| Borrador del encargo `20261217_avances_y_alertas`, sesión 36 (2026-12-18) | revisor de la auditoría de redacción, ronda 1 (TEC-01, TEC-02 y CF-01) | el código de la pestaña, entregado al titular como vista previa, escribía «N establecimientos tienen un avance y 2 una alerta» (verbo sin concordar, visible en la media de Costa Central) y tenía concordancias latentes («1 … está en Insuficiente, todos en …», «(1 establecimientos)», «los N filas»); además, la decisión, el README y la nota del motor decían que «Todos» tenía una «única cifra conjunta», y el código junta también el cambio, las tarjetas y los conteos por comuna | concordancia de número para 0, 1 y más de 1 en todo texto con cifra (registro del 2026-12-17); textos normativos que describen lo que el código hace | la revisión de concordancia se hizo solo sobre los textos que el titular señaló, sin probar cada texto con cifras de otros territorios y niveles; la redacción del invariante se escribió desde la decisión y no desde el código | pedido del titular de revisar cada redacción; userPreferences (premisa de hecho) | PAT-02, entregable con un defecto detectable antes de entregar | texto fijo junto a una cifra variable, y texto normativo sin cotejarlo con el código | 0 | 9 textos corregidos en el parche antes de la ronda 2; sin efecto en el repositorio |
| Parche `e23.patch` del encargo `20261217_avances_y_alertas`, sesión 36 (2026-12-18) | el ejecutor del encargo, FASE R (A-06) | el CSS del template declara dos veces `.alertas-card-tit` (líneas 965 y 970 de `33_motor_template.html`: peso regular y luego medium, que prevalece); el resultado visible es el aprobado, pero la primera regla sobra | entregable sin texto redundante ni contradictorio | se agregó la segunda regla al ajustar el peso de los títulos de las tarjetas sin retirar la primera | revisión del parche por tres rondas de revisores (no lo detectaron) | PAT-02, entregable con un defecto detectable antes de entregar | regla CSS editada en dos lugares del mismo bloque | 0 | cosmético; se retira en el próximo encargo que toque el template |
| Pestaña «Avances y alertas» publicada en `14ec5f7`, sesión 36 (2026-12-18) | titular («los años tienen que aparecer alineados») | en la columna Trayectoria de la tabla, cada fila dibuja solo los años de su serie alineados a la izquierda: una fila de Media (desde 2017) o un establecimiento sin registro en un año queda corrida respecto de las filas con 2016, y los años no forman columnas | entregable visual revisado con filas de series distintas (niveles y años faltantes) antes de entregarlo | se reutilizó el componente `Trayectoria` de la vista territorial (una ficha por establecimiento, donde no hay filas que alinear) sin probarlo en una tabla con series de distinto largo, y la vista previa se revisó con filas de series completas | «No dar por bueno un entregable visual con una vista previa sustituta» | PAT-02, entregable con un defecto detectable antes de entregar | componente reutilizado en una tabla sin probar filas de distinto largo | 0 | encargo con commit y evaluación; requiere una corrección antes del push |
| Borrador del encargo `20261218_ajustes_avances_y_alertas`, sesión 36 (2026-12-18) | revisor de la auditoría de redacción, ronda 1 (TEC-01, BLOQUEA) | al armar §7 desde el encargo anterior, la lista de piezas del script de armado omitió `aviso.sh`; el encargo la citaba en FASE 0 pasos 5 y 11 y en T1 paso 4, y FASE 0 habría detenido la sesión por un md5 sin esperado | toda pieza que el encargo cita está en §7 con su md5 | la lista de piezas se reescribió a mano al quitar las seis piezas retiradas, sin cotejarla con las piezas que nombran las fases | auditoría de redacción por revisor (la detectó) | PAT-02, entregable con un defecto detectable antes de entregar | lista reescrita a mano sin cotejo con sus referencias | 0 | corregido antes de entregar; sin efecto en el repositorio |
| Borrador del encargo `20261218_ajustes_avances_y_alertas` y decisión del 2026-12-18, sesión 36 | revisor de la auditoría de redacción, ronda 3 (CF-05 y CF-06, CORREGIR) | la premisa de §1 y el punto 9 de la decisión atribuían al relleno «de `<H0>`» o «anterior» las medidas de tinta (26/21, 10/11 y 22/18 px), que eran del parche anterior a la regla de alineamiento; en `<H0>` el resumen y la leyenda no existen y el panel tenía otro relleno | marcador de fuente: la premisa describe el estado que midió la fuente citada | se escribió la premisa desde la memoria de la medición, sin cotejar contra qué versión del template se había hecho | userPreferences (marcador de fuente, premisa de hecho) | PAT-01, cifra o premisa sin respaldo | premisa sobre un estado intermedio rotulada como estado de partida | 0 | corregido antes de entregar; sin efecto en el repositorio |
| Borrador del encargo `20261218_cobertura_2026_region_valparaiso`, sesión 36 (2026-12-18) | revisor de la auditoría de redacción, ronda 1 (R1-01 a R1-04, CORREGIR) | al adaptar el encargo anterior quedaron cuatro defectos: FASE R paso 6 (c) conservó el `fuera 18` de la lista de alcance anterior (la nueva da 15, como §4 y H6); el encabezado del anexo quedó dos veces (el indexador lo habría leído vacío); §2 no tenía filas para el lanzamiento con herdr, la raya larga, los nombres de establecimientos ni 🔒4 a 🔒6; y nada medía que en `20_insumos/` hubiera solo los dos archivos de fichas que el paso 31 lee por patrón | todo esperado copiado de un encargo anterior se recalcula para el nuevo; tabla de trazabilidad completa (protocolo §2.13.2) | el encargo se armó por reemplazos sobre el anterior y el cotejo de esperados recorrió §4 y FASE 0, no FASE R; la premisa «solo dos archivos» se dio por sabida | auditoría de redacción por revisor (los detectó) | PAT-02, entregable con un defecto detectable antes de entregar | esperado heredado de una lista que el encargo cambió | 0 | corregido antes de entregar; sin efecto en el repositorio |

**Fricciones:**

- friccion: el titular tuvo que pedir que el destacado del resumen cubriera la frase y no solo la cifra → el marcador cubre la frase completa del dato clave.
- friccion: el titular pidió aprovechar el tiempo mientras corría un encargo → la recopilación del portal corrió en paralelo, en el navegador integrado.

## 16. Fuera del repositorio

| qué | dónde quedó | por qué no hace falta, o cómo se vuelve a obtener |
|---|---|---|
| Planilla de eñes para el diccionario D1 (`20261216_enes_nombres_establecimientos.xlsx`) | `C:\GitHub\_fuera_de_repo\` | es insumo de `slep_ficha_establecimiento`, que la usa y la deposita en su repositorio (#30); se vuelve a obtener contando en el directorio oficial las palabras que se escriben con y sin ñ |
| Lista de comprimidos por descomprimir (`20261217_comprimidos_por_descomprimir.xlsx`) | `C:\GitHub\_fuera_de_repo\` | es insumo de las sesiones de trayectorias, ficha y central de datos (iniciativa, I-6); se vuelve a obtener listando nombres y tamaños de los comprimidos de `Proyectos`, sin leer su contenido |
| Temporal de esa medición (`_borrar_tmp_comprimidos.tsv`) | `C:\GitHub\_fuera_de_repo\` | no hace falta: es un temporal; el titular lo borra |
| Archivos de trabajo del contenedor del chat (lotes de la recopilación, clones de simulación, vistas previas) | contenedor de la sesión | no hacen falta: la recopilación quedó versionada en `20_insumos/` y las simulaciones y vistas se reproducen desde el repositorio |
| Lienzos de diseño aprobados (artefactos de claude.ai citados en los documentos de diseño) | claude.ai | no hacen falta: el diseño aprobado está en las decisiones, en el código y en los documentos depositados en `andamios/` |

La sesión escribió en la base de conocimiento del Project `claude/iniciativa_alineamiento_y_datos_canonicos.md`, `claude/linea_editorial_alertas.md` y `claude/diseno_avances_y_alertas.md` (copias depositadas en `50_documentacion/andamios/` en este cierre); en la memoria del Project quedaron preferencias del titular dichas en la sesión (formato de los comandos en PowerShell, lanzamiento de encargos).

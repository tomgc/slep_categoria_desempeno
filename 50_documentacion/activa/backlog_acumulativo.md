# Backlog acumulativo consolidado — slep_categoria_desempeno

> **Propósito.** Consolidación in extenso del detalle cronológico completo,
> cerrando la deuda documental DT-backlog-documental que se arrastraba por
> referencia ("copiar íntegro 1-54/1-58/1-62") desde el v11. Cada entrada queda
> reproducida como entrada autónoma, no referenciada. A partir del v14 este es el
> documento vivo del backlog: crece por delta cada sesión (los traspasos solo
> agregan las entradas nuevas y este archivo las absorbe). El nombre no lleva rango
> fijo para no renombrarlo en cada consolidación. Granularidad:
> los cambios 1-11 (sesión 1) nunca tuvieron numeración individual en su traspaso
> de origen (el v01 los redactó como lista 1-11 en su sección 4); aquí se preservan
> con esa misma granularidad. Los cambios 12-66 provienen del registro detallado
> (sección 4) de su traspaso de origen, comprimidos a entrada autocontenida sin
> perder lo esencial.
>
> Este documento materializa la sección 5 del traspaso conforme a la política
> 2.2.5. No reescribe ni renumera ninguna entrada previa: la numeración correlativa
> global es permanente.

## Objetivo del proyecto

slep_categoria_desempeno es un motor interactivo (R + HTML autocontenido) que
compara la distribución de establecimientos por Categoría de Desempeño (Alto /
Medio / Medio-Bajo / Insuficiente) de la Agencia de Calidad, entre comunas, SLEPs,
regiones y el nivel nacional, separando básica y media. Pipeline en R (xlsx →
parquet → JSON embebido → HTML), publicado en GitHub Pages. Para el equipo de
Monitoreo del SLEP Costa Central, desde 2026. Datos públicos.

(Nota v03: la opción "nacional" del selector se eliminó en la sesión 3 por volumen
de EE; se agregó selección de establecimiento individual. El objetivo permanente no
cambia.)

(Nota v04: el proyecto quedó publicado en GitHub Pages en
`https://tomgc.github.io/slep_categoria_desempeno/`. El objetivo permanente no
cambia.)

(Nota v05: se agregó una segunda hoja de comparación entre territorios. El objetivo
permanente no cambia.)

(Nota v06: el modo EE se rediseñó con trayectoria detallada al click y lista de
establecimientos sin categoría vigente; se consolidó la orquestación en un único
punto de entrada. El objetivo permanente no cambia.)

(Nota v07: el modo territorio muestra ahora los establecimientos sin medición 2019
como bucket visible aparte; la hoja comparativa gana un botón de limpieza. El
objetivo permanente no cambia.)

(Nota v08: el panel de notas metodológicas se alineó con la caracterización oficial
de la Agencia (definiciones por grado, ponderación 67/33). El objetivo permanente no
cambia.)

(Nota v09: la ficha del establecimiento incorpora matrícula por tipo de enseñanza
(cifra del nivel vigente en la fila + desglose completo por año en el panel
expandido), a partir de un insumo agregado nuevo. La matrícula es dato de contexto
del EE, no entra en ninguna agregación de categoría. El objetivo permanente no
cambia.)

(Nota v10: la ficha enriquece la presentación de matrícula (tarjetas de modo
territorio con estudiantes y %, comparador con N EE y tooltip, evolución de
matrícula 2016-2019 en el panel expandido), se reformatea el panel a dos líneas, se
aclara el texto de matrícula en la fila colapsada, y se estandariza toda la
tipografía del motor por tokens. La matrícula sigue siendo contexto aditivo, sin
entrar en agregaciones de categoría. El objetivo permanente no cambia.)

(Nota v11: la cobertura del insumo de matrícula se amplió de 2016-2019 a 2016-2025;
sesión de infraestructura de datos y Git, sin cambios de UI. El objetivo permanente
no cambia.)

(Nota v12: se expone matrícula 2025 como tamaño vigente (convivencia con categoría
2019); se agrega el grano de grado como nuevo insumo y desglose en ficha. El
objetivo permanente no cambia.)

(Nota v13: se cierra el rediseño de cabecera territorial y layout (D21) adoptando
una referencia UI aprobada por ingeniería inversa; se silencia el warning de
readLines, se agrega el atajo `regenerar_motor()` y el check 6.5 de partición
territorial. El objetivo permanente no cambia.)

(Nota v14: sesión de cierre documental y certificación, sin tocar el pipeline ni el
motor: se consolidó el backlog in extenso y se agregó una capa de auditoría
independiente de las cifras publicadas (protocolo 4.5, en `tests/`). El objetivo
permanente no cambia.)

## Nota metodológica del conteo

Un "cambio" es una solicitud distinguible del titular, no las acciones técnicas que
la implementan. No cuentan los errores del asistente corregidos de inmediato; sí
cuentan los bugfixes reportados por el titular. Clasificación por intención
primaria. Fuentes: registro de cada sesión.

## Clasificación temática

| Categoría | N | % | Descripción |
|---|---|---|---|
| Diseño UI — Motor base y diseño | 25 | 18 | Diseño de visualización (v01, c.11); motor HTML paso 33 base + iteraciones UI 1-4 (v03, c.17-21); publicación Pages en el generador (v04, c.26); tarjetas de modo territorio con estudiantes + % (v10, c.49); estandarización tipográfica por tokens (v10, c.54); convivencia año de matrícula (v12, c.59); desglose por grado en motor (v12, c.61); bloque narrativo territorial parcial (v12, c.62); D21 template regenerado desde referencia UI (v13, c.63) |
| Scaffold e inicialización | 12 | 9 | Estructura, scaffold, utils, escáner, gitignore, rproj/readme, protocolo, decisiones, git (v01, c.1-9 salvo orquestación); auditoría seguridad, gobernanza, LICENSE, CI, README migración (v04, c.22-25,27) |
| Diseño UI — Hoja comparativa | 9 | 6 | Comparativa, multi-selección, límites, lotes visuales (v05, c.28,30-35); botón limpiar (v07, c.41); N EE + tooltip de estudiantes/% (v10, c.50) |
| Documentación de proyecto | 18 | 13 | Decisiones (v01, c.8); 5 archivos de decisión (v06, c.37); reconciliación de taxonomía (v07, c.42); decisión taxonomía-meta (v08, c.44); materialización del backlog v10 (v11, c.56); backlog consolidado in extenso 1-66 (v14, c.67); consolidación 67-69 + renombre del backlog sin rango (v15, c.70); nota de verificación de cifras en README, D23 (v15, c.72); suite de documentación con suitedoc, 4 HTML + documentar.R (v15, c.73); consolidación del backlog 81-82 sobre 82 (v18, c.84); actualización de la suite (stack runtime + terminología institucional) (v19, c.86) |
| Diseño UI — Modo establecimiento | 13 | 9 | Trayectoria EE detallada + lista sin-vigente (v06, c.38); bucket sin-medición (v07, c.39-40); cifra de matrícula vigente y panel expandido enriquecido (v09, c.47-48); evolución de matrícula, panel a dos líneas, aclaración de texto (v10, c.51-53); eliminación del detalle por grado en la ficha (v16, c.74); rediseño D2 de la trayectoria a filas a todo el ancho (v16, c.75); encabezado de columnas por año (v16, c.77); eliminación del sufijo redundante "estudiantes" (v16, c.78) |
| Datos y normalización | 15 | 11 | Inspección de datos (v01, c.10); esquema xlsx, normalización categoría (v02, c.12-13); insumo de matrícula por tipo de enseñanza (v09, c.45); ampliación cobertura 2016-2025 (v11, c.57); parquet de grado (v12, c.60) |
| Pipeline R | 10 | 7 | Agregación territorial (v02, c.14); generador del producto (v03, c.16); integración de matrícula al generador (v09, c.46); regeneración con insumo 2016-2025 (v11, c.58); desacople de matrícula por grado del JSON embebido (v17, c.81); internalización de React/ReactDOM inline, alcance A (v18, c.83) |
| Orquestación | 4 | 3 | Stub 00_build.R (v01, c.2); 00_run_all.R (v02, c.15); consolidación paso 33 + archivado de stub (v06, c.36); alias regenerar_motor (v13, c.65) |
| Validación / integridad | 6 | 4 | Check 6.5 de partición territorial (v13, c.66); auditoría de cifras publicadas por doble cálculo, protocolo 4.5 (v14, c.68); spot-check parametrizado a múltiples celdas ancla, DT-spot-check-cobertura (v15, c.71); certificación de ausencia simétrica en el spot-check, DT-spot-check-ausencia (v16, c.80) |
| Documentación (en producto) | 2 | 1 | Panel de notas metodológicas (v05, c.29); alineación con fuente oficial (v08, c.43) |
| Migración y publicación / DevOps | 12 | 9 | Recuperación de la sesión 10 en Git (v11, c.55); higiene de Git, ignore de reporte regenerable + snapshot del escáner (v14, c.69); commit de snapshots del escáner con poda de retención 2 (v16, c.76); commit de snapshots del escáner con poda de retención 2 (v17, c.82); commit de snapshots del escáner con poda de retención 2 (v18, c.85); eliminación de Babel del motor vía C3, motor sin dependencias de red (v21, c.87); reconstrucción y versionado de la fuente JSX del motor 33_app.jsx, recuperación de editabilidad post-C3 (v23, c.88); portabilidad cross-OS del repositorio, .gitattributes con EOL LF (v24, c.89) |
| Calidad de código / pipeline | 4 | 3 | Warning de readLines silenciado de raíz (v13, c.64); retiro de código muerto de matrícula por grado en el motor (v16, c.79) |
| Gobernanza de datos | 4 | 3 | Auditoría y saneamiento de incidente PII en `directorio_oficial_ee.csv` (MRUN, RUT_SOSTENEDOR): depuración, repunte de pipeline, reescritura de historial con git-filter-repo, reclasificación de `gobernanza_datos.md` (v27, c.90) |
| Accesibilidad y usabilidad | 6 | 4 | operación con teclado, foco, contraste figura-fondo y legibilidad del motor, medidos contra WCAG 2.1 AA (ej.: modales operables con teclado y contraste completo de la sesión 30, c.92 y c.93) |

(Nota de conteo: el detalle cronológico es la fuente de verdad y tiene 140 entradas
(1-140). La tabla temática suma 140, cuadrando con el cronológico, con asignación por
intención primaria verificada entrada por entrada. La categoría líder, "Diseño UI —
Motor base y diseño", queda en 18% (25/140), bajo el umbral de subdivisión del 25%.
El v27 suma una entrada: categoría nueva "Gobernanza de datos" (0→1, incidente PII
c.90). El c.90 es temáticamente distinto de "Migración y publicación / DevOps"
(donde vive el precedente técnico de git-filter-repo en slep_idps): aquí la
intención primaria es cumplimiento y exposición de datos personales, no
infraestructura de repositorio. Categoría nueva bajo el umbral de absorción (2%)
desde su creación; se mantiene por ser la primera entrada de un tipo de trabajo
real y distinguible, sujeta a revisión de absorción si no crece en sesiones
futuras. El v26 no sumó entradas: actualización de la suite de documentación,
mantenimiento de artefacto existente (precedente v19/v23/v24). Sin más
recategorizaciones.
El v24 suma una entrada: "Migración y publicación / DevOps" (7→8, portabilidad cross-OS
del repositorio, .gitattributes con EOL LF c.89). Sin categorías nuevas.
El v23 suma una entrada: "Migración y publicación / DevOps" (6→7, reconstrucción de la
fuente JSX del motor 33_app.jsx c.88). Las sesiones 22 y 20 no generaron cambios de
proyecto (solo administrativos). Sin categorías nuevas.
El v21 suma una entrada: "Migración y publicación / DevOps" (5→6, eliminación de Babel
del motor vía C3 c.87). La sesión 20 no generó cambios de proyecto (solo administrativos
y planificación de C3). Sin categorías nuevas.
El v19 suma una entrada: "Documentación de proyecto" (10→11, actualización de la suite
de documentación c.86). Sin categorías nuevas.
El v18 suma tres entradas: una a "Pipeline R" (5→6, internalización de React/ReactDOM
inline c.83), una a "Documentación de proyecto" (9→10, consolidación del backlog 81-82
c.84) y una a "Migración y publicación / DevOps" (4→5, snapshots del escáner c.85). La
entrada 83 se imputa a "Pipeline R" por intención primaria (cambio del paso 33 en lo que
inyecta al producto), consistente con c.81. Sin categorías nuevas.
El v17 suma dos entradas: una a "Pipeline R" (4→5, desacople de matrícula por grado del
JSON embebido c.81) y una a "Migración y publicación / DevOps" (3→4, snapshots del
escáner c.82). La entrada 81 se imputa a "Pipeline R" por intención primaria (cambio del
generador del producto y su serialización JSON), distinta de c.79 ("Calidad de código /
pipeline", retiro de código muerto en el motor cliente). Sin categorías nuevas.
El v16 suma siete entradas: cuatro a "Diseño UI — Modo establecimiento" (8→12, es la
ficha del EE: eliminación del grado c.74, rediseño D2 c.75, encabezado de columnas
c.77, eliminación del sufijo redundante c.78), una a "Migración y publicación / DevOps"
(2→3, snapshots del escáner c.76), una a "Calidad de código / pipeline" (1→2, retiro de
código muerto del grado c.79) y una a "Validación / integridad" (3→4, ausencia simétrica
en el spot-check c.80). Sin categorías nuevas: las entradas de UI de la ficha se imputan
a "Modo establecimiento" (no a una categoría "Interfaz" nueva) y el retiro de código
muerto a "Calidad de código / pipeline", reusando la taxonomía existente para no
introducir categorías bajo el umbral de absorción del 2%. Se mantienen los criterios de
v14: "Scaffold inicial" (v10) y la inicialización de v04 unificadas bajo "Scaffold e
inicialización" (12); las entradas de naturaleza de orquestación del scaffold (c.2, stub)
imputadas a "Orquestación" por intención primaria. No se reescribe ni renumera ninguna
entrada del detalle cronológico.)

## Resumen estadístico por sesión

| Sesión | Traspasos | N cambios | Modelo | Foco |
|---|---|---|---|---|
| 1 | v01 | 11 | (v01) | Scaffold y diseño |
| 2 | v02 | 4 | Opus 4.8 | Pipeline R 30-32 + orquestador |
| 3 | v03 | 6 | Opus 4.8 | Motor HTML (paso 33) + iteraciones UI |
| 4 | v04 | 6 | Opus 4.8 | Migración a GitHub + Pages |
| 5 | v05 | 8 | Opus 4.8 | Hoja comparativa + notas + pulido visual |
| 6 | v06 | 3 | Opus 4.8 | Orquestación + decisiones + trayectoria EE |
| 7 | v07 | 4 | Opus 4.8 | Comentario tope + bucket sin-medición + botón limpiar + taxonomía |
| 8 | v08 | 2 | Opus 4.8 | Alineación panel con fuente oficial + decisión taxonomía-meta |
| 9 | v09 | 4 | Opus 4.8 | Matrícula por tipo de enseñanza en la ficha |
| 10 | v10 | 6 | Opus 4.8 | Matrícula en tarjetas/comparador/ficha + panel a dos líneas + tipografía por tokens |
| 11 | v11 | 4 | Opus 4.8 | Recuperación Git + materialización backlog + cobertura 2016-2025 |
| 12 | v12 | 4 | Opus 4.8 | Convivencia matrícula 2025 + grano de grado + narrativa territorial (parcial) |
| 13 | v13 | 4 | Opus 4.8 | D21 resuelto (referencia UI) + warning + alias + check 6.5 |
| 14 | v14 | 3 | Opus 4.8 | Backlog consolidado in extenso + auditoría de cifras (4.5) + higiene Git |
| 15 | v15 | 4 | Opus 4.8 | Cierre P1-P3 (backlog 67-73 + spot-check multi-celda + nota README) + suite de documentación (suitedoc) |
| 16 | v16 | 7 | Opus 4.8 | Rediseño D2 de la ficha de establecimiento (sin grado, encabezado de columnas, sin redundancia) + retiro de código muerto + ausencia simétrica en spot-check |
| 17 | v17 | 2 | Opus 4.8 | Desacople de matrícula por grado del JSON embebido (2.80→1.72 MB) + snapshots del escáner |
| 18 | v18 | 3 | Opus 4.8 | Internalización de React/ReactDOM inline (alcance A; Babel queda en CDN, 1.72→1.82 MB) + consolidación backlog 81-82 + snapshots del escáner |
| 19 | v19 | 1 | Opus 4.8 | Actualización de la suite de documentación (stack runtime real + terminología institucional) para revisión externa |
| 20 | v20 | 0 | Opus 4.8 | Planificación de C3 (plan de 4 fases versionado) + administrativos (consolidación backlog 86, snapshot, versionado traspaso v19); sin cambios de proyecto |
| 21 | v21 | 1 | Opus 4.8 | Eliminación de Babel del motor vía C3 (JSX transpilado a React.createElement, runtime clásico; motor 100% autocontenido, cero dependencias de red) |
| 22 | v22 | 0 | Opus 4.8 | Administrativos de apertura heredados (snapshots del escáner versionados, entrada 87 consolidada) + saneamiento A22 de la tabla temática (% stale desde v18) + versionado traspaso v21; sin cambios de proyecto |
| 23 | v23 | 1 | Opus 4.8 | Reconstrucción y versionado de la fuente JSX del motor (33_app.jsx) por transformación inversa verificada (A34) + suite de documentación post-C3 + reubicación de documentar.R + administrativos |
| 24 | v24 | 1 | Opus 4.8 | Portabilidad cross-OS y suite final |
| 25 | v25 | 0 | Opus 4.8 | Administrativos de apertura (entrada 89 consolidada, versionado del traspaso v24); sin cambios de proyecto |
| 26 | v26 | 0 | Opus 4.8 | Suite de documentación en modo standalone offline; sin entradas (mantenimiento de artefacto existente, precedente v19/v23/v24) |
| 27 | v27 | 1 | no registrado | Incidente de gobernanza PII en `directorio_oficial_ee.csv` (auditoría, saneamiento y reescritura de historial) |
| 28 | v28 | 0 | Sonnet 5 | Pendientes administrativos heredados de v27 (versionado, backlog, verificación 4b/depe4); sin cambios de proyecto |
| 29 | v29 | 0 | Sonnet 5 | Migración tipográfica del motor, registrada tarde como c.91 en la sesión 30, + versionado de deuda de git; fila completada en la sesión 30 |
| 30 | v30 | 7 | no registrado | Alineamiento de usabilidad con slep_idps (adaptado), contraste AA completo con paleta v2, trayectoria cronológica y despliegue |
| 31 | v31 | 6 | Opus 5.5 | Seis defectos visibles del motor corregidos y publicados, suite al día con renv limpio, y CSS muerto retirado |
| 32 | v32 | 5 | Opus 5.5 | Repositorio ordenado con PR, datos versionados autorizados, guarda de locale UTF-8 y segunda señal en la trayectoria |
| 33 | v33 | 3 | Opus 5.5 | Directorio de SLEP actualizado, decisión de granularidad en Markdown, ordenación del repositorio hasta el bloque 5 y recolección de la Categoría 2026 de Costa Central |
| 34 | v34 | 5 | Opus 5.5 | Categoría 2026 de Costa Central publicada con año vigente por territorio, pestaña Alertas, presentación de resultados 2026 de la Región de Valparaíso y nombres canónicos en el motor |
| 35 | v35 | 3 | Opus 5.5 | Pulido del motor, ruta de cobertura vacía probada y vista de trayectorias de los Servicios Locales |
| 36 | v36 | 8 | Opus 5.5 | SLEP 2027 con la regla D-C1, etiquetas en lista cerrada, pestaña Avances y alertas con el diseño común y Categoría 2026 en los ocho SLEP de la región |
| 37 | v37 | 13 | Opus 5.6 | Categoría 2026 de todo el país, metodología oficial, criterios de avances y alertas afinados y categorías en franjas con peldaños |
| **Total** | | **140** | | |

## Detalle cronológico

### Sesión 1 (cambios 1-11) — Scaffold y diseño

1. **Scaffold de estructura canónica** (política §1.1, §8.2 Rama A). Carpetas por
   decenas con `.gitkeep` en vacías. Verificado: árbol calza con la política.
2. **`00_build.R` stub** adaptado: orquestador con pasos comentados (se descomentan
   al construirse), producto final nombrado `motor_categoria.html`.
3. **`10_utils/10_utils.R` propio**: NO se copió el del proyecto madre (era
   específico de `agregar_ponderado()`/GSE, inaplicable aquí). Solo bootstrapping
   (`instalar_si_falta`, `log_msg`). La lógica de conteo categórico no es ponderada;
   migrar la del madre habría arrastrado código muerto.
4. **`00_escanear_proyecto.R`**: copiado del madre, adaptada solo la identidad
   (header, referencia a la sección 7 de la política, fecha). Motor de poda
   (retención 2), árbol y escritura atómica idénticos.
5. **`.gitignore` Rama A**: estándar sin bloque de datos (datos públicos
   versionados); ignora `motor_categoria.html` y parquets intermedios (regenerables).
6. **`.Rproj`, `README.md`, `CLAUDE.md`** creados. `CLAUDE.md` documenta las tres
   rupturas con el madre y el modelo de visualización.
7. **Protocolo copiado** a `50_documentacion/activa/` (POLÍTICA + SETTINGS).
8. **Dos decisiones** en `decisiones/`: `20260611_decision_sin_gse.md`,
   `20260611_decision_nombres_establecimientos.md`.
9. **Git local + remoto**: dos commits (`scaffold inicial` → `primer escaneo`),
   remoto configurado, push a `main` verificado por el usuario.
10. **Inspección de datos**: 7 xlsx + directorio. Resolución del esquema y de la
    llave del dato.
11. **Diseño de visualización cerrado**: dos grillas apiladas (Opción B), validado
    con boceto.

### Sesión 2 (cambios 12-15) — Pipeline R 30-32 + orquestador

12. **`30_construir_auxiliares.R` (nuevo)** — pipeline/auxiliares. Adaptación del
    molde madre: construye `comunas_chile`, `sleps_chile` y
    `establecimientos_chile` desde el directorio oficial y el listado SLEP.
    Verificado: Costa Central reporta sus 4 comunas exactas; RBD llave única en
    establecimientos; 10 SLEP prospectivos 2026 incluidos. Se eliminaron los bloques
    SIMCE/IVE del madre (no aplican); se agregó `cod_reg_rbd` (P3 agrega por región)
    y `COD_DEPE` a la validación de columnas.
13. **`31_leer_normalizar.R` (nuevo)** — pipeline/dato nuclear. Lee los 7 xlsx por
    header (`clean_names` resuelve esquemas A/B), normaliza categoría a 5 valores,
    cruza con directorio, emite `categoria_rbd.parquet` (llave rbd x nivel x año).
    Verificado: 5 categorías limpias; llave única; 0 NAs críticos;
    `motivo_sin_categoria` coherente; 41.244 filas = suma de los 7 archivos. No se
    arrastraron las anomalías del madre (territorio sale del directorio por RBD, no
    de las columnas del cdb).
14. **`32_agregar_territorial.R` (nuevo)** — pipeline/agregación. Conteo de EE por
    entidad (comuna/slep/region/nacional) x nivel x año x categoría, formato largo;
    emite `categoria_territorial.parquet` y `categoria_sin_vigente.parquet`. 4
    validaciones en verde (4 categorías por celda; pct suma 1; n_ee <= categorizados;
    nacional cuadra dif = 0). Función `contar_territorial()` genérica reutilizada en
    los 4 niveles.
15. **`00_run_all.R` (nuevo) + archivo de `00_build.R`** — orquestación. Orquestador
    canónico (protocolo 4.1): `PASOS` con id/etiqueta/ruta, `run_all(from/to/only/
    skip)`, validación de rutas, raíz vía `rprojroot`, duración por paso, resumen. El
    stub `00_build.R` se archivó. Verificado: `run_all()` corre 1-3 de cero en 0,8 s.

### Sesión 3 (cambios 16-21) — Motor HTML (paso 33) + iteraciones UI

16. **`33_generar_html.R` (nuevo)** — generador del producto final. Lee los 6
    parquets, construye `meta` (años, `anio_vigente`=2019, categorías en orden
    semántico, colores, labels, motivos, depe_labels), catálogos y tres bloques
    columnares (territorial 10.780, sin_vigente 1.985, rbd 41.244). Serializa con
    jsonlite (auto_unbox, columnar), comprime gzip+base64, reemplaza los 3
    placeholders, escribe `motor_categoria.html` en UTF-8. Clave: strings no-ASCII
    con `\uXXXX` (bug locale C); `sub(..., fixed=TRUE)` en los 3 placeholders.
17. **`33_motor_template.html` (nuevo, base)** — template React/D3 reescrito sobre el
    shell del madre. Capa `CatData` (conteo sin ponderación ni GSE): índices
    territorial, sin_vigente y por-EE; `getDistribucion`, `getSinVigente`,
    `getEstablecimientos`. Vista de 4 columnas en orden Insuficiente → Alto, filas de
    EE con trayectoria, sección sin categoría vigente. Se portó contenedor, no
    contenido (el componente visual del madre es SIMCE de líneas/GSE). Verificado:
    JSX compila con Babel; lógica de `CatData` probada en Node contra parquets reales
    (Costa Central básica 2019 = 56; nacional media = 2837).
18. **Iteración UI tanda 1** — paleta inicial corregida; chips de trayectoria con año
    completo; comuna agregada a la ficha; más espacio entre EE.
19. **Iteración UI tanda 2 (paleta azul institucional)** — Alto = `#0062A0` (azul
    institucional); Medio = `#2A8FD9` (azul claro). Resuelve el choque rojo/coral.
20. **Iteración UI tanda 3 (trayectoria rediseñada + filtro comuna + fix pct)** —
    trayectoria rediseñada (año como rótulo arriba, marca cuadrada abajo); orden
    reciente → antiguo; año vigente con anillo; filtro de comuna multi-select. El
    header de columna pasa a usar el pct autoritativo del territorial (resuelve el
    "0,0%").
21. **Iteración UI tanda 4 (selector EE + filtro dependencia + leyenda)** — eliminada
    la categoría "nacional" del selector; agregada "establecimiento" (búsqueda por
    nombre/RBD). Eliminados los atajos "Todas/Ninguna". Filtro de dependencia.
    Leyenda de trayectoria agrandada. Header de distribución calculado desde los EE
    visibles (refleja filtros); `distribucionDesdeEE` nuevo en `CatData`.

### Sesión 4 (cambios 22-27) — Migración a GitHub + Pages

22. **Auditoría de seguridad pre-migración** — script
    `diagnostico_migracion_github.R` adaptado a Rama A (reporta info sensible, no
    expulsa datos públicos): RUT, tokens, rutas absolutas con usuario, OneDrive,
    correos, naming fuera de norma. Corrió sobre 63 archivos; 24 hallazgos MEDIA, 0
    críticos/altos, revisados con el titular y clasificados como benignos. El reporte
    se archivó como evidencia en `decisiones/20260612_auditoria_migracion_github.md`.
23. **`gobernanza_datos.md` (Rama A ligera)** — nota que documenta qué datos maneja
    el proyecto, por qué son públicos, la base heredada (la prohibición de
    identificar EE aplica a bases por estudiante, no a agregados públicos por RBD), el
    marco normativo de referencia y el procedimiento de reclasificación a Rama B.
    Versión ligera por prudencia (repo público que nombra establecimientos).
24. **`LICENSE` (MIT con cláusula de datos)** — licencia MIT a nombre de Tomás
    Ignacio González Cifuentes — SLEP Costa Central, con nota explícita de que cubre
    el código y NO los datos. Se eligió MIT sobre Apache para alinear con el LICENSE
    ya decidido y mantener una sola licencia en los proyectos gemelos. El header del
    generador se alineó a MIT (antes declaraba Apache 2.0 por remanente de plantilla).
25. **Workflow de CI de seguridad** — `.github/workflows/validacion_seguridad.yml`.
    Tres jobs en push y PR a main: detectar tokens (ghp_/github_pat_/AKIA), detectar
    RUT, verificar que no haya .parquet/.rds/.feather fuera de `20_insumos/` o
    `40_salidas/`. Matiz del protocolo 4.3 para GitHub Free (sin branch protection en
    repos públicos sin plan): el workflow sustituye con validación automática.
26. **Publicación en Pages (modelo B, `docs/` + copia automática)** —
    `33_generar_html.R` copia el HTML a `docs/index.html`; Pages sirve desde `main` /
    `/docs`. El producto canónico sigue en `40_salidas/` (fuente de verdad); `docs/`
    es copia derivada. Modelo B sobre A por simplicidad (archivo único standalone,
    sin build). Sitio respondió HTTP 200 tras el push.
27. **README de migración** — README reescrito conforme a la política sección 10 (qué
    hace, cómo correr el pipeline, estructura, datos, publicación Pages, licencia).

### Sesión 5 (cambios 28-35) — Hoja comparativa + notas + pulido visual

28. **Hoja comparativa "Comparar territorios"** — segunda hoja conmutable por pestaña
    (`Segmented` "Vista"). Tabla con filas = 4 categorías (orden semántico) y
    columnas = entidades elegidas (tipo mixto comuna/SLEP/región); cada celda n y %;
    filas "Total categorizados" y "Sin categoría vigente" al pie. Componentes
    `ComparativaSheet`, `CmpDepFilter`, `distEntidadComparativa`. El % se calcula desde
    los EE visibles (respeta el 🔒 de no recalcular el territorial en cliente sin
    filtro; excepción legítima cuando sí lo hay).
29. **Panel de notas metodológicas** — componente `NotasMetodologicas` colapsable al
    pie de ambas hojas, con 6 notas (categoría y sus 4 niveles; SLEP y dependencia;
    conteo sin ponderación; sin GSE por diseño; categoría vigente y denominador;
    cobertura temporal) más línea de fuente. Reusa estilos `.notes-*` del scaffold.
    Salvedad: las definiciones de las 4 categorías se redactaron con criterio general,
    no copiadas de la glosa oficial (pendiente P-glosa-oficial, resuelto en c.43).
30. **Multi-selección con checkboxes en el selector de la comparativa** —
    `EntityModal` gana prop `multiple` (con `yaElegidas` y `limite`): en modo múltiple
    muestra checkboxes, acumula selección entre pestañas, respeta el tope, marca en
    gris las ya presentes, confirma con "Agregar (N)". CSS nuevo `.check-box`,
    `.check-row.is-checked`, etc.
31. **Límite de territorios a 7** — `LIMITE` y default del modal de 4 a 7; los tres
    textos de límite parametrizados para leer la constante (sin números mágicos).
32. **Límite de territorios a 10** — `LIMITE` y default de 7 a 10 (segunda solicitud);
    `overflow-x: auto` evita ruptura de layout con 10 columnas.
33. **Lote visual 1 de la tabla comparativa (seis ajustes)** — (a) separación de
    columnas; (b) hover cruz que resalta fila y columna; (c) heatmap en fila
    Insuficiente; (d) territorios centrados, columna Categoría a la derecha; (e)
    eliminación GLOBAL de ALLCAPS (6 `text-transform: uppercase` removidos de todo el
    sitio); (f) agrandado de textos pequeños y separación de los años de trayectoria.
34. **Formato "% (n)", menos negrita, tabla como tarjeta** — en las 4 filas de
    categoría, orden invertido a porcentaje primero (negro, peso medio) y n entre
    paréntesis (gris oscuro, sin negrita). Reducción de negrita general. La tabla pasa
    a tarjeta con fondo papel propio, borde y sombra, separada del crema del sitio.
35. **Heatmap por categoría, renombre de encabezado, hover gris** — (a) heatmap
    extendido a las 4 filas, cada una con el color de su categoría (`hexToRgba` sobre
    `CAT_COLORS`, intensidad normalizada al máximo de la fila); (b) encabezado
    "Categoría" → "Categoría de desempeño"; (c) hover cruz de azul a gris translúcido
    vía `box-shadow inset`. Cambio de significado declarado: la intensidad ya no
    expresa gravedad sino concentración de cada categoría en el territorio.

### Sesión 6 (cambios 36-38) — Orquestación + decisiones + trayectoria EE

36. **Orquestación del paso 33** — IDs de `PASOS` en `00_run_all.R` de `1-4` a
    `30/31/32/33` (coinciden con el prefijo del script); comentarios stale limpiados;
    `00_build.R` archivado. El síntoma `run_all(only = 33)` provenía del desacople
    id/prefijo, no de un paso ausente. Verificado: `run_all()` ejecuta 30,31,32,33.
37. **Documentación de 5 decisiones pendientes** — cinco archivos en `decisiones/`
    replicando el molde de `sin_gse`: `cobertura_temporal`, `paleta_categorias`
    (origen v03); `visibilidad_repo`, `modelo_pages`, `licencia` (origen v04). Cada
    uno con Contexto, Decisión, Justificación, Alternativas, Implicancia. La rationale
    de `visibilidad_repo` y `modelo_pages` se reconstruyó desde el contexto disponible.
38. **Rediseño del modo EE: trayectoria detallada + lista sin-vigente** — R: `rbd_lst`
    gana `motivo` (NA→null) para exponer el motivo por año. Template: índice
    `RBD_MOTIVO`; componente único `EeRow` (fila clickeable que despliega trayectoria
    en texto: "2019: Medio · 2018: Sin categoría · Baja matrícula · …"); `CatColumn`
    consume `EeRow` (elimina la fila inline duplicada); `SinVigente` conserva el
    conteo oficial del parquet y lista los EE con su trayectoria. Se extrajo `EeRow`
    para que columnas y lista sin-vigente compartan la misma fila (evita bug por
    lógica duplicada).

### Sesión 7 (cambios 39-42) — Comentario tope + bucket sin-medición + botón limpiar + taxonomía

39. **Corrección del comentario stale "tope de 4"** — `33_motor_template.html` L1655
    y L2015: `// respeta el tope de 4` → `// respeta el tope de 10`. El comentario
    aparecía en DOS ubicaciones, no solo la registrada por v06 (auditoría de caso
    general). Cero cambio de lógica.
40. **Bucket de establecimientos sin medición 2019** — solo template. `App`: nuevo
    `sinMedicionEE = eeVisibles.filter(ee => ee.vigente === null)`, pasado a
    `SinVigente`, que renderiza un segundo bloque-lista "Sin categoría de desempeño en
    {ANIO_VIGENTE}", reusando `EeRow`. No suma al conteo oficial del parquet. Hallazgo:
    el dato `null` YA viajaba al cliente (L1555); no requirió columna nueva en R.
    Extiende la regla de tres buckets distintos: categoría real, "s/i", `null`.
41. **Botón "Limpiar" en la hoja comparativa** — botón tras "+ Agregar", visible solo
    con `entidades.length > 0`, que ejecuta `setEntidades([])`. CSS nuevo
    `.cmp-clear-btn` (secundario, contorno, para no competir con el primario azul).
    Reusa el estado existente; sin lógica nueva.
42. **Reconciliación de la taxonomía del backlog** — "Diseño UI / motor" (15, ~39%)
    se subdivide por subsistema en "Motor base y diseño", "Hoja comparativa" y "Modo
    establecimiento"; se absorbe el descuadre heredado de v05 (sumaba 34 declarando
    35). La reclasificación vive solo en la tabla temática; no se reescriben entradas
    del cronológico.

### Sesión 8 (cambios 43-44) — Alineación panel con fuente oficial + decisión taxonomía-meta

43. **Alineación del panel metodológico con la caracterización oficial** — solo
    template, componente `NotasMetodologicas`. 4 definiciones reescritas: de un fraseo
    que aplanaba Insuficiente y Medio-Bajo al fraseo oficial por grado (Insuficiente
    "muy por debajo", Medio-Bajo "por debajo", Medio "similares", Alto "sobresalen").
    Párrafo de ponderación agregado (67% Estándares de Aprendizaje + 33% resto). Nota
    "Conteo" afinada (el no-ponderar como elección deliberada). Nota "Cobertura
    temporal" precisada (2019 sin consecuencias / 2020-2021 sin categorización / 2022
    no usado). Scope creep evitado: no se agregaron base legal ni IDPS detallados.
44. **Decisión P-taxonomía-meta: no se crea "Meta / backlog"** — una categoría con 1
    entrada (~2%) viola el umbral de absorción de la política. Crear la categoría
    sería sobre-ingeniería de taxonomía. Reevaluar si las entradas meta llegan a 2-3.

### Sesión 9 (cambios 45-48) — Matrícula por tipo de enseñanza en la ficha

45. **Insumo agregado de matrícula por tipo de enseñanza** — se generó
    `matricula_rbd_ense.parquet` (grano rbd x año x cod_ense2, 2016-2019) en el
    proyecto hermano `slep_analisis_matricula` y se depositó en `20_insumos/`.
    Esquema: `rbd` (chr), `anio` (int), `cod_ense2` (chr), `matricula` (int, COUNT(*)),
    `matricula_total_ee` (int, suma de todos los cod_ense2 del EE ese año). 5
    validaciones en verde; matrícula = COUNT(*) (estándar MINEDUC), sin filtro por
    `estado_estab`; `normalize_names=true` + `all_varchar=true` en DuckDB resuelve la
    inconsistencia mayúsculas/minúsculas entre años y mantiene llaves como texto.
46. **Integración de matrícula en el generador (bloque JSON propio)** —
    `33_generar_html.R` carga el parquet con guard de existencia; diccionarios
    `ENSE2_LABELS` (8 tipos) y `ENSE2_A_NIVEL` (mapa cod_ense2 → nivel); bloque
    columnar `matricula_lst` agregado al JSON; validaciones `stopifnot` (filas calzan,
    cod_ense2 en dominio, total constante por rbd x año). La matrícula viaja como
    bloque separado (grano cod_ense2 distinto al de categoría) y el cliente la cruza,
    manteniendo cada cifra rastreable a un único nivel.
47. **Cifra de matrícula vigente en la fila colapsada de la ficha** — índice `MAT_IX`
    y helpers `matriculaNivel` (media = suma de cod_ense2 5 y 7), `matriculaTotalEE`,
    `matriculaDesglose`. El objeto `ee` gana `nivel`, `mat_nivel_vig`,
    `mat_total_vig`. En `ee-row-meta`: "Matrícula 2019: N" con total del EE entre
    paréntesis solo si difiere del nivel (evita repetir en EE de nivel único, 76,7%).
48. **Panel expandido enriquecido con desglose por tipo de enseñanza** — rediseño del
    panel del click. Por año descendente: encabezado (categoría del nivel + "N
    matriculados en Educación Básica/Media"); bloque "Matrícula por tipo de
    enseñanza" (cada cod_ense2 con su matrícula; básica/media resaltadas, resto como
    contexto tenue); cierre "Total establecimiento". Tensión resuelta: media HC (5) y
    TP (7) son dos cod_ense2 pero una sola categoría de media (se suman 5+7).

### Sesión 10 (cambios 49-54) — Matrícula en tarjetas/comparador/ficha + tipografía por tokens

49. **Estudiantes por categoría + % en las tarjetas de modo territorio** —
    `distribucionDesdeEE` devuelve `matTotalNivel`; `CatColumn` suma `mat_nivel_vig` y
    calcula `matPct = matNivel/matTotal`, con denominador de categorizados para que
    coincida con el universo del % de EE y los 4 % sumen 100 (D15).
50. **"N EE" + tooltip de estudiantes y % en cada celda del comparador** —
    `distEntidadComparativa` acumula `cats[c].mat` y `matTotalNivel`; celda
    "XX,X% · n EE"; `<td>` con `title` "M estudiantes en N establecimientos · XX,X% de
    la matrícula de [nivel]"; tooltip nativo sin estado.
51. **Evolución de matrícula del nivel 2016-2019 en el panel expandido** — helper
    `matriculaSerieNivel(rbd, nivel)`; bloque "Evolución de la matrícula en [nivel]"
    con cifra por año + variación primer→último año con dato; se oculta con <2 años
    con dato; diseño textual, no SVG (D16).
52. **Reformateo del panel expandido** — encabezado del año en dos líneas (categoría
    arriba, matrícula del nivel debajo como bloque indentado `.ee-detail-matnivel`);
    desglose por tipo de enseñanza con dos puntos y "estudiantes" solo en la primera
    fila; "Total establecimiento:" con dos puntos.
53. **Aclaración del texto de matrícula en la fila colapsada** — "Matrícula 2019: 58
    (68)" → "Matrícula 2019: 58 en Educación Básica · 68 en total", con el total
    condicionado a `mat_total_vig !== mat_nivel_vig`.
54. **Estandarización tipográfica por tokens** — 19 tamaños literales 9-30px → 8
    tokens `--fs-*` (piso 11px en minúsculas, 10px solo en overlines mayúscula); 6
    pesos 400-900 → 4 tokens `--fw-*`; 3 familias → 2 (`--font-display`/`--font-body`
    unificadas en `--font-sans` como alias, `--font-mono` intacta); cero literales
    salvo un `0.92em` relativo intencional (D17, A15).

### Sesión 11 (cambios 55-58) — Recuperación Git + materialización backlog + cobertura 2016-2025

55. **Recuperación de la sesión 10 en Git (5 commits + push)** — la sesión 10 cerró
    con falla de herramienta dejando todo en el working tree. Se recuperó en commits
    temáticos: motor + `docs/index.html` (c.49-54, feat); alcance de grado + decisión
    de procedencia (docs); traspaso v10 (docs); snapshots del escáner (chore). Push a
    main (edbf86c→9822fe0). Pages servía una versión previa a los cambios 49-54.
56. **Materialización del backlog acumulativo del v10** — el §5 del traspaso v10
    estaba en placeholder. Se materializó: backlog de v09 íntegro (1-48) + las 6
    entradas 49-54, con tabla temática y estadístico recalculados sobre 54. Commit
    `e16d19a` + push. El backlog es la única fuente de verdad del conteo histórico.
57. **Ampliación de la cobertura del insumo de matrícula a 2016-2025** —
    `slep_analisis_matricula/03_…R`: `ANIOS_OBJETIVO <- 2016:2019` → `2016:2025`. El
    resto del pipeline ya era agnóstico al año. Parquet regenerado:
    85.594→211.391 filas; 2025 con 10.949 RBD / 10.945 funcionando / 3.541.840
    matrículas, sin duplicados. P-matrícula-actual estaba marcado "bloqueado por dato
    2025" cuando el dato YA estaba (CSV en disco); el bloqueo real era el parquet
    desactualizado + la constante hardcodeada (A16).
58. **Regeneración del motor con el insumo 2016-2025** — `run_all()` corrió los 4
    pasos; el motor levantó 211.391 filas, años 2016-2025. JSON 8.0→11.0 MB; HTML
    1313→1713 KB. Los 6 invariantes del paso 32 intactos. El motor carga los 10 años
    pero `ANIO_VIGENTE` sigue en 2019; el dato 2025 NO se expone aún (esperado).

### Sesión 12 (cambios 59-62) — Convivencia matrícula 2025 + grano de grado + narrativa territorial (parcial)

59. **Convivencia de año de matrícula (D19): `anio_matricula_vigente`** —
    `33_generar_html.R` + template. Se agregó a `meta` el campo
    `anio_matricula_vigente = max(años de matrícula)` (=2025), separado de
    `anio_vigente` (=2019). En el template, `ANIO_MAT_VIGENTE` (fallback
    `|| anio_vigente`) gobierna SOLO la tarjeta de tamaño de la fila de EE.
    Trayectoria, detalle por año y serie de evolución siguen con `ANIO_VIGENTE`.
    Hallazgo: el v11 afirmaba `ANIO_VIGENTE` hardcodeado; falso, era `max(años_disp)`
    derivado (refuerza A16/B.1).
60. **Script 04: parquet de matrícula a grano de grado** —
    `slep_analisis_matricula/04_…R` (creado): réplica fiel del 03 (DuckDB perezoso,
    `all_varchar`, control COUNT(*) vs DISTINCT mrun, llaves character) con `cod_grado`
    en el GROUP BY. Salida `matricula_rbd_grado.parquet` (rbd x año x cod_ense2 x
    cod_grado, 2016-2025), 913.499 filas, sin `matricula_total_ee`. Validación 5.3:
    reconstruye el agregado por ense2 desde el grano de grado y verifica que cuadre.
    El alcance afirmaba `cod_grado` confirmado por el script 02; el 03 no lo lee, hubo
    que perfilar el CSV (A16).
61. **Desglose por grado en el motor** — `33_generar_html.R`: carga de
    `matricula_rbd_grado.parquet` filtrada a ense2 2/5/7, `GRADO_LABELS` en meta,
    bloque columnar `matricula_grado_lst`, validación de dominio y de consistencia
    (suma de grados == matrícula por ense2). Template: índice `MATG_IX`, helper
    `matriculaPorGrado`, componente `EnseItem` (cada tipo de enseñanza es un
    sub-componente con estado de colapso; toggle si tiene grado, colapsado por
    defecto). CSS para la sub-lista anidada.
62. **(PARCIAL/INESTABLE) Bloque narrativo y rediseño de cabecera territorial** —
    función `narrativaTerritorial(entity, nivel, dist, porCat)` que arma un párrafo de
    resumen por composición para la vista por territorio, reemplazando el subtítulo
    "N establecimientos categorizados…". Frases: cuántos EE categorizados;
    distribución por categoría (omite las de 0); matrícula por desempeño (contraste
    Medio+Alto vs solo Insuficiente, anclado a matrícula 2025); cierre de transición.
    El CONTENIDO fue aprobado; el LAYOUT NO convergió tras ~8 iteraciones y quedó en
    estado no confiable (causa: iterar parámetros CSS sin criterio observable, A18).
    Resuelto en c.63.

### Sesión 13 (cambios 63-66) — D21 resuelto (referencia UI) + warning + alias + check 6.5

63. **D21 resuelto: template regenerado desde la referencia UI aprobada** — se tomó el
    archivo de referencia UI aprobado por el titular (con DATA inyectado, 2.8 MB) y se
    reconstruyó el template por ingeniería inversa, restaurando vía regex los 3
    placeholders (`__D3_INLINE__`, `__PAKO_INLINE__`, `__JSON_DATA__`). El cuerpo (CSS
    + JSX) quedó idéntico a la referencia. Cambios de layout: `.app-header`,
    `.brand-eyebrow-row` nuevo, `.terr-narrativa` a ancho de grilla con line-height
    2.0, `.sin-vigente-ul` en grilla 3/2/1 col, separación de filtros 44px, `.ee-row`
    apilada con separador punteado, leyenda a la derecha. Copy: "Agencia de Calidad" →
    "Sistema de Aseguramiento de la Calidad de la Educación". La referencia ES el
    criterio observable: no se itera, se reproduce (A19).
64. **Warning de `readLines` silenciado de raíz** — `33_generar_html.R` L491-493: las
    3 lecturas pasan a `readLines(..., encoding = "UTF-8", warn = FALSE)`. El warning
    "incomplete final line" se dispara cuando un insumo no termina en newline.
    `warn = FALSE` corrige el caso general (cualquier insumo sin newline final), no
    solo el template de hoy. Alternativa descartada: reescribir el template con
    newline final (resolvería el síntoma, no el caso general).
65. **Alias de conveniencia `regenerar_motor()` en el orquestador** — nueva función
    `regenerar_motor()` que llama a `run_all(only = 33L)`, con su roxygen y ejemplo. El
    default de `run_all()` NO se tocó. Cambiar el default a `only = 33` habría violado
    la política del orquestador (reproducibilidad, 5.6 #2). Tensión conveniencia (DX)
    vs reproducibilidad resuelta a favor de la política, dando el atajo por vía
    paralela (D22).
66. **Check 6.5 de partición territorial en el paso 32** — `32_agregar_territorial.R`,
    tras el 6.4: toma `n_categorizados` distinto por celda comunal, lo suma por nivel
    x año, y lo compara contra el total nacional (`control_nac`). Alerta SOLO si la
    suma comunal EXCEDE el nacional (`exceso > 0`); la suma menor es válida (las
    comunas son partición parcial). `distinct` antes de `sum` para no multiplicar por
    las 4 categorías; reúso de `df_comuna` y `control_nac` ya en memoria.

### Sesión 14 (cambios 67-69) — Backlog consolidado in extenso + auditoría de cifras (4.5) + higiene Git

67. **Backlog consolidado 1-66 in extenso (DT-backlog-documental)** —
    `50_documentacion/activa/backlog_consolidado_1-66.md` (nuevo). Se materializó el
    detalle cronológico completo 1-66 como entradas autónomas, reconstruidas desde el
    registro detallado (sección 4) de cada traspaso de origen (1-11 del v01 como lista
    sin numeración individual, conservada así; 12-66 individuales). Incluye objetivo
    del proyecto, nota metodológica, tabla temática (12 categorías) y estadístico por
    sesión. El detalle se arrastraba por referencia ("copiar íntegro 1-54/1-58/1-62")
    desde el v11; el backlog es la única fuente de verdad del conteo (política 2.2.5) y
    en estado referenciado no cumplía esa función. Verificación: numeración continua
    1-66 sin huecos ni duplicados; tabla temática suma 66 entrada por entrada. Hallazgo
    corregido a la raíz: la tabla heredada sumaba mal (un borrador dio 61); se recontó
    por intención primaria desde el cronológico, no desde la tabla heredada (A22).
    Commit `998cfd3`.
68. **Auditoría de cifras publicadas (protocolo 4.5, patrón de 3 scripts)** — `tests/`
    (3 archivos nuevos). `auditar_cifras_helpers.R`: camino B independiente que
    recalcula la distribución territorial y el sin-vigente desde el crudo
    (`categoria_rbd.parquet`) SIN reusar `contar_territorial()` del paso 32 (usa
    `summarise` + `tidyr::complete` en vez de `crossing` + `left_join`), con
    tolerancias nombradas (`AUD_TOL_CONTEO=0L`, `AUD_TOL_PCT=1e-9`).
    `auditar_cifras.R`: orquestador de 4 familias en `tryCatch` (F1 distribución, F2
    sin vigente, F3 cierre por-EE, F4 invariante de referencia), reporte sellado +
    alias. `spot_check_publicado.R`: cierra el tramo parquet→JSON→HTML descomprimiendo
    el `atob(...)` embebido en `docs/index.html` contra el crudo. Verificación: 4
    familias OK (0 discrepancias), spot-check OK (Costa Central/básica/2019/MEDIO: 26
    de 56). La auditoría vive en `tests/`, no en el pipeline (D23); el camino B debe ser
    código distinto al de producción para que el doble cálculo tenga valor (A21).
    Commit `729dbf0`.
69. **Higiene de Git: ignorar reporte regenerable + snapshot del escáner** — (a)
    `.gitignore` +1 regla `tests/reportes/` (salida regenerable, como
    `motor_categoria.html`); (b) commit del snapshot del escáner generado en la sesión
    (poda de retención 2 aplicada). Mantener fuera de Git lo regenerable (defensa
    contra ruido en el historial); versionar el snapshot del escáner es la convención
    del proyecto. Verificación: `git status --short` vacío al cierre. Commits `2a5d0c0`
    (escáner) y `b6e0634` (ignore).

### Sesión 15 (cambios 70-73) — Cierre P1-P3 (backlog + spot-check + nota README) + suite de documentación

70. **Consolidación del backlog 67-69 + renombre sin rango (DT-backlog-renombre)** —
    se agregaron las entradas 67-69 al backlog in extenso y se renombró
    `backlog_consolidado_1-66.md` → `backlog_consolidado.md` (sin rango en el nombre,
    para crecer por delta sin renombrar cada sesión). Tabla temática y estadístico
    recalculados sobre 69. El nombre con rango obligaba a renombrar en cada
    consolidación; el documento vivo estable lo evita. Verificación: numeración
    continua 1-69 sin huecos, tabla temática suma 69. Commits `d2d8ecc` (consolidación
    67-69) y `28f500c` (eliminación del archivo con rango).
71. **Spot-check parametrizado a múltiples celdas ancla (DT-spot-check-cobertura)** —
    `tests/spot_check_publicado.R`: `SPOT_CELDAS` pasa de una celda única a una lista
    de 6 celdas ancla (ambos niveles, extremos del rango temporal, varias categorías),
    cada una evaluada de extremo a extremo (crudo vs JSON embebido en
    `docs/index.html`) sobre una sola descompresión. Cierra el tramo JSON→HTML en
    varios puntos, complementando la auditoría F1-F4 a nivel parquet. Corrección: la
    celda media/2016/INSUFICIENTE no existe en el territorial publicado (media no tiene
    2016) y hacía fallar el script; se reemplazó por media/2019/INSUFICIENTE.
    Verificación: 6/6 celdas OK. Commit `56b308b`.
72. **Nota de verificación de cifras en el README (D23)** — `README.md`: nueva sección
    "Verificación de cifras antes de publicar", entre "Cómo correr el pipeline" y
    "Estructura". Documenta el doble cálculo (`auditar_cifras.R` +
    `spot_check_publicado.R`), recomienda correrlo tras cada regeneración del motor y
    antes de `git push`, y aclara que NO es parte de `run_all()` por diseño. Mitiga el
    riesgo de que la auditoría no se corra antes de publicar sin contradecir D23 (cierra
    la nota menor DT-auditoria-no-integrada del v14). Commit `8432417`.
73. **Suite de documentación generada con suitedoc (4 HTML + documentar.R)** —
    `documentar.R` (raíz, nuevo) construye la `cfg` del proyecto desde cero (sin partir
    de `cfg_ejemplo()`, para garantizar cero residuos del proyecto hermano) y llama a
    `suitedoc::generar_suite(verificar = TRUE)`, generando 4 HTML en
    `50_documentacion/suite/` + el tema (CSS, fonts, assets). Documentación autónoma:
    arquitectura técnica, manual del proyecto, arquitectura general y guía general, con
    contenido anclado en las decisiones y los scripts reales del pipeline. Las
    decisiones del `cfg` van sin numeración (id vacío) para no referenciar números
    inexistentes en `decisiones/`. Verificación: genera sin abortar (verificar=TRUE),
    cero residuos, tildes UTF-8 correctas y `<meta charset>` presente. Commit `51b5159`.

### Sesión 16 (cambios 74-80) — Rediseño D2 de la ficha + retiro de código muerto + ausencia en spot-check

74. **Eliminación del detalle por grado en la ficha de establecimiento** —
    `30_procesamiento/33_motor_template.html`: el componente `EnseItem` se simplificó a
    una fila simple (etiqueta de enseñanza + matrícula), retirando el estado `abierto`
    (`useState`), la invocación `CatData.matriculaPorGrado`, la variable `tieneGrado`, el
    botón `ee-ense-toggle` y el `<ul ee-grado-list>` con sus filas de grado; el call site
    queda sin las props `rbd`/`anio`. CSS de grado eliminado. Decisión del titular: el
    detalle por grado (1°-8°) es un nivel de detalle que no corresponde a una vista de
    categorías de desempeño (las categorías no son por curso). Verificación: JSX
    transpila con Babel sin error; placeholders=3; sin `ee-grado`/`ee-ense-toggle` en el
    template. Commit `0e74548`.
75. **Rediseño D2 de la trayectoria por año a filas a todo el ancho** —
    `33_motor_template.html`: el `<li>` por año de `EeRow` apila como hijos directos de
    `.ee-detail-row` la cabecera (año + marca + categoría, sin dos puntos), el subtítulo
    "N matriculados en {NIVEL}", la lista de enseñanza a todo el ancho y la fila "Total
    establecimiento" destacada (condición independiente). CSS: se quitó el `margin-left:
    100px` del subtítulo y se eliminaron `.ee-detail-ense` y `.ee-detail-ense-title` (el
    wrapper y el mini-título "Matrícula por tipo de enseñanza" ya no se renderizan). La
    organización en columna estrecha desaprovechaba el ancho; el modelo de filas escala a
    establecimientos con 5+ tipos de enseñanza (donde un layout de columnas por enseñanza
    no cabe). Verificación: JSX válido; placeholders=3; sin clases residuales; revisión
    visual del titular aprobada (D25). Commit `1535110`.
76. **Commit de snapshots del escáner (poda de retención 2)** —
    `50_documentacion/estructura/`: se versionaron los snapshots generados durante la
    sesión; la poda de retención=2 (política 7.4) eliminó el snapshot `133903` y conservó
    `143652` + aliases (Git lo registró como rename). Se versiona aparte del rediseño de
    UI (un cambio conceptual por commit). Commit `599b3df`.
77. **Encabezado de columnas por año en la ficha** — `33_motor_template.html`: se agregó
    un encabezado sutil, uno por bloque-año, entre el subtítulo y la lista de enseñanza:
    "Nivel" (izquierda) y "N° de estudiantes" (derecha), bajo la condición
    `desglose.length > 0`, con CSS nuevo `.ee-detail-ense-head` (flex `space-between`,
    atenuado, borde inferior fino). Las filas de enseñanza quedaban sin rotular tras D2;
    el encabezado da contexto a las dos columnas, por año porque cada año es un bloque
    independiente. Token de tamaño `var(--fs-xs)` (no `--fs-overline`, reservado a
    mayúsculas); sin `text-transform: uppercase`. Verificación: JSX válido;
    placeholders=3; spot-check 6/6 OK; header presente en `docs/index.html`. Commit
    `b4b5596`.
78. **Eliminación del sufijo redundante "estudiantes" en la ficha** —
    `33_motor_template.html`: la cifra de `EnseItem` dejó de llevar el sufijo condicional
    del primer ítem (`{di === 0 ? " estudiantes" : ""}`); como `di` quedó sin uso, se
    eliminó en cascada de la firma (`{ d, di }` → `{ d }`), del `map` y del call site.
    Tras agregar el encabezado "N° de estudiantes" (c.77), la primera fila repetía la
    palabra ("36 estudiantes"); el rótulo ya da el contexto. Verificación: JSX válido;
    `di` ya no aparece en el archivo; placeholders=3. Commit `1ed0524`.
79. **Retiro de código muerto de matrícula por grado en el motor** —
    `33_motor_template.html`: se retiraron del motor el índice `MATG` y `MATG_IX` (con el
    `for` que lo poblaba), la función `matriculaPorGrado` completa, la entrada
    `matriculaPorGrado` del objeto `CatData` y `GRADO_LABELS` (cuya única referencia viva
    estaba dentro de `matriculaPorGrado`). SOLO el motor: NO se tocó el pipeline ni el
    JSON; `DATA.matricula_grado` sigue embebido y el motor solo deja de consumirlo (el
    desacople del JSON es un cambio de pipeline aparte, queda como pendiente). Al eliminar
    la expansión por grado (c.74) ese código quedó sin uso. Verificación: grep de control
    vacío (`matriculaPorGrado|MATG|MATG_IX|ee-grado`); JSX válido; placeholders=3;
    spot-check 6/6 OK. Commit `2d6e570`.
80. **Certificación de ausencia simétrica en el spot-check (DT-spot-check-ausencia)** —
    `tests/spot_check_publicado.R`: nueva lista `SPOT_AUSENCIAS` (combinaciones
    tipo/nom/nivel/anio que la fuente no publica, sin `categoria`), dos funciones nuevas
    (`spot_esperado_ausencia_slep` cuenta filas en crudo sin filtrar categoría;
    `spot_publicado_ausencia_slep` cuenta filas en el territorial publicado sin filtrar
    categoría y SIN `stop()` ante 0) y un Paso 1-bis que recorre `SPOT_AUSENCIAS` (PASS si
    crudo==0 && pub==0; FALLA acumulada en el mismo vector `fallas`), con el veredicto
    agregado ajustado a presencia + ausencia. El spot-check solo verificaba presencia y
    reventaba ante una celda ausente (A24); el modo de ausencia cierra la verificación por
    ambos lados y certifica como correcta la ausencia legítima (media/2016). Verificación:
    ejecución real, 6 presencia OK + 1 ausencia OK, veredicto final OK; el script ya no
    aborta ante media/2016. Commit `87c9a7c`.

### Sesión 17 (cambios 81-82) — Saneamiento de pendientes de pipeline y administrativos

81. **Desacople de `matricula_grado` y `grado_labels` del JSON embebido** —
    `30_procesamiento/33_generar_html.R`: se retiró todo lo que solo servía al desglose
    por grado: la constante `GRADO_LABELS`, la carga de `matricula_rbd_grado.parquet`
    (ruta + `stop` + `read_parquet` + filtro 2/5/7 + `message`), `meta$grado_labels`, el
    bloque columnar `df_mat_grado_ord` + `matricula_grado_lst`, su validación de
    integridad (`stopifnot` del bloque grado + el cruce `chk_grado` de suma de grados vs
    ense2), la clave `matricula_grado` de `json_root` y el `message` "Matric.grado" del
    resumen. El motor había dejado de consumir el desglose en el v16 (c.79, retiro de
    código muerto), pero el generador lo seguía embebiendo: ~1 MB de dato inerte en el
    HTML. Este desacople (cambio de pipeline) cierra el ciclo que c.79 dejó abierto. El
    parquet permanece en `20_insumos/` como insumo externo de `slep_analisis_matricula`,
    read-only; desacoplar significa dejar de leerlo y embeberlo, no borrarlo (A28,
    inmutabilidad de la fuente 5.2.1). Verificación: grep de control sobre el template
    vacío (`grado_labels|matricula_grado|GRADO_LABELS|matriculaPorGrado|MATG`);
    `regenerar_motor()` OK; JSON sin comprimir 11.0 MB → motor 1.72 MB (era 2.80);
    auditoría F1-F4 OK; spot-check 6/6 + 1 ausencia OK. Commits `22e317f` (generador) +
    `1108c60` (motor regenerado).
82. **Commit de snapshots del escáner (poda de retención 2)** —
    `50_documentacion/estructura/`: se versionaron los snapshots generados durante la
    sesión; la poda de retención=2 (política 7.4) conservó los 2 timestamps más recientes
    + aliases y eliminó los anteriores (Git lo registró como rename). El escáner se corrió
    al abrir y al cerrar; se versiona aparte del cambio de pipeline (un cambio conceptual
    por commit). Commit `e0ee56e`.

### Sesión 18 (cambios 83-85) — Internalización de dependencias (alcance A) y administrativos

83. **Internalización de React y ReactDOM inline (alcance A; Babel queda en CDN)** —
    `30_procesamiento/33_motor_template.html` + `33_generar_html.R` + `10_utils/`: en el
    template, los dos `<script src>` de React y ReactDOM (unpkg, con SRI) se reemplazaron
    por los placeholders `__REACT_INLINE__` y `__REACTDOM_INLINE__`; el bloque de Babel
    quedó intacto (CDN + SRI). En el generador: rutas `react_path`/`reactdom_path` a
    `10_utils/`, validación de existencia con instrucción curl en el `stop`, lectura del
    código, los dos placeholders agregados al `for` de validación (ahora 5) y a la
    inyección (5 `sub()`), y `react_code`/`reactdom_code` liberados en el `rm()`. Dos `.js`
    nuevos bajados de unpkg a `10_utils/` (React 18.3.1, ReactDOM 18.3.1, versionados). El
    motor cargaba React, ReactDOM y Babel desde unpkg en runtime (única violación viva de
    5.5): internalizar React/ReactDOM elimina dos de las tres dependencias de red con costo
    de peso marginal. Babel se dejó en CDN porque su build standalone (~3 MB) inflaría el
    motor deshaciendo la ganancia del v17 (decisión de alcance A, D28; la eliminación de
    Babel vía C3 queda diferida, D29). El SRI no se conserva en los inline (A30: protege la
    descarga por red, que ya no ocurre). Verificación: template con 5 placeholders
    presentes (grep); único `unpkg` en `<script src>` es Babel; `regenerar_motor()` OK
    (React 10 KB, ReactDOM 129 KB; motor 1.72→1.82 MB); auditoría F1-F4 OK, 0
    discrepancias; spot-check 6/6 + 1 ausencia OK; F4 sin drift. Cifras idénticas. Commits
    `d935805` (template + generador + 2 .js) y `98b127c` (motor regenerado).
84. **Consolidación del backlog 81-82 sobre 82** — `backlog_consolidado.md`: se agregaron
    las entradas 81 (desacople `matricula_grado`, "Pipeline R") y 82 (snapshots escáner,
    "Migración y publicación / DevOps") al detalle cronológico (nueva subsección "Sesión
    17"); la fila de la sesión 17 (v17, N=2) a la tabla por sesión; las filas "Pipeline R"
    (4→5) y "Migración y publicación / DevOps" (3→4) en la tabla temática; la nota de
    conteo recalculada sobre 82; y un bloque "Delta v17 (80→82)". El v17 dejó la
    consolidación 81-82 como pendiente administrativo explícito de la sesión 18; el backlog
    es la fuente de verdad del conteo (política 2.2.5). Verificación: suma de la tabla
    temática = 82; suma de la tabla por sesión = 82; última entrada del cronológico = 82
    (A22: verificado contra el cronológico, no contra la tabla heredada). Commit `7a94b2d`.
85. **Commit de snapshots del escáner (poda de retención 2)** —
    `50_documentacion/estructura/`: el escáner se corrió al abrir (`082134`) y al cerrar
    (`094448`); la poda de retención=2 conservó los 2 timestamps más recientes + aliases.
    El commit `bdb9e3c` versionó el snapshot de apertura; el de cierre (`094448`) quedó
    pendiente al cierre del chat y se commiteó al abrir la sesión 19 (orden natural: el
    chat se cierra tras el último escáner). El escáner se versiona aparte del cambio de
    código (un cambio conceptual por commit). Commit `bdb9e3c` (apertura) + el commit de
    cierre del snapshot en la s19.

### Sesión 19 (cambio 86) — Actualización de la suite de documentación para revisión externa

86. **Actualización de la suite de documentación (stack runtime real + terminología
    institucional)** — `documentar.R` + los 4 HTML de `50_documentacion/suite/` +
    `README.md`: se reflejó el stack de runtime real del motor (React 18.3.1, ReactDOM
    18.3.1, D3 v7 y pako inline en `10_utils/`, con Babel 7.29.0 como única dependencia de
    red por CDN) en los dos documentos técnicos (etapa 5 del diagrama de arquitectura
    técnica, `prosa$doc_pipeline` del manual y `pie_extra$arq_tec` con nota de que la
    eliminación de Babel vía C3 está planificada); los generales no llevan stack. En
    paralelo se reemplazó "colegio"/"colegios" por "establecimiento educacional"/
    "establecimientos educacionales" como sustantivo genérico en toda la cfg (40
    sustituciones), respetando las excepciones (voz coloquial del lector en FAQ, "Localiza
    tu colegio" como nombre propio de la Agencia, notación técnica "EE"/"n_EE"). README
    actualizado a la línea de runtime real. El titular envía el proyecto a revisión externa
    y la documentación debía reflejar lo que está funcionando en Pages tras el v18 (el
    README mencionaba solo d3/pako). Se actualizó el `documentar.R` vivo con un delta
    acotado, preservando la prosa de comunidad ya afinada (D30), en vez de regenerar la cfg
    desde cero. La terminología institucional quedó como regla 4.6.3.6 del protocolo
    (trabajo de BIBLIOTECA, no contabilizado aquí); tras revisar los HTML se detectó que el
    reemplazo estricto recargaba la prosa de comunidad y se afinó el criterio de "primera
    mención completa por párrafo, luego abreviado" (A33, D31), sin regenerar la suite ya
    publicada (D32: el ajuste de fluidez se aplicará en la próxima generación, para no
    derrochar tokens). Verificación: la consola contrastó el stack contra el filesystem (4
    .js en `10_utils/`, versiones correctas; 5 placeholders en el template; único `<script
    src>` es Babel) sin discrepancias; `generar_suite(verificar = TRUE)` no abortó; 0
    ocurrencias de "colegio" genérico en los 4 HTML; stack presente en arquitectura técnica
    y en el manual, ausente en los generales; cobertura 2016-2019 intacta. Cero cambios de
    pipeline, cálculo o motor. Commit `b36b960` (documentar.R + 4 HTML + README).

### Sesión 21 (cambio 87) — Eliminación de Babel del motor (C3)

87. **Eliminación de Babel del motor vía C3 (motor 100% autocontenido)** —
    `30_procesamiento/33_motor_template.html` + `30_procesamiento/33_generar_html.R` +
    `docs/index.html`: se eliminó la única dependencia de red del motor (Babel 7.29.0 por
    CDN). El cuerpo JSX del motor (~1417 líneas) se transpiló a `React.createElement` plano
    con runtime clásico, usando Babel una sola vez como herramienta de migración desechable
    (no en build ni en runtime); se retiró del template el bloque `<script src>` de
    `@babel/standalone` (con su integrity/crossorigin) y se cambió el `<script
    type="text/babel" data-presets="env,react">` por un `<script>` normal. El generador solo
    cambió un comentario de cabecera (la validación y las 5 inyecciones de placeholders se
    conservan intactas). El motor quedó con cuatro dependencias inline (React 18.3.1,
    ReactDOM 18.3.1, D3 v7, pako) y CERO recursos de red. El titular verificó offline
    (DevTools Network: 0/2 requests, 2328 kB todos inline; render idéntico; Console sin
    errores). Auditoría F1-F4 en verde (0 discrepancias) y spot-check 6/6 presencia + 1
    ausencia certificada (media/2016): el refactor no movió ninguna cifra. Un incidente de
    transpilación se atajó antes de integrar: la primera corrida de Babel salió con runtime
    automático (`_jsxDEV`), que el motor inline no puede resolver; se rehízo con `.babelrc`
    forzando `runtime: "classic"` (regla A34). Babel en CDN era la única deuda técnica viva
    del proyecto; con C3 el motor es HTML 100% autocontenido por primera vez desde la
    migración a Pages. Commits `5f53259` (template sin Babel + JSX transpilado), `3303b31`
    (comentario del generador), `d065dc1` (motor regenerado).

### Sesión 23 (cambio 88) — Reconstrucción de la fuente JSX del motor + suite post-C3 + administrativos

88. **Reconstrucción y versionado de la fuente JSX del motor (`33_app.jsx`)** —
    `30_procesamiento/33_app.jsx` (nuevo) +
    `50_documentacion/activa/decisiones/20260619_reconstruccion_app_jsx.md`: C3 (s21)
    transpiló el JSX a `React.createElement` y eliminó Babel, pero no versionó la fuente
    editable; el motor quedó sin fuente (deuda A34). En s23 se reconstruyó esa fuente por
    transformación inversa: se extrajo el cuerpo de la app del template (1462 líneas, 195
    nodos `React.createElement`), se revirtió a JSX con el plugin Babel
    `babel-plugin-transform-react-createelement-to-jsx`, se formateó con Prettier y se
    limpiaron las anotaciones `/*#__PURE__*/`. La fidelidad se verificó por AST (no por
    texto): se retranspiló `33_app.jsx` con `runtime: "classic"` y se comparó contra el
    `createElement` original normalizando fusión de text-nodes adyacentes, escapes Unicode
    (`\xB7` == `·`) y literales numéricos (`0.10` == `0.1`) → equivalencia total. El motor
    en producción NO cambia: `33_app.jsx` es fuente para ediciones futuras de UI, no se
    inyecta. La transpilación JSX → `createElement` queda como paso de build manual externo
    al producto (invariante C3 preservada). Commit `4fc78be`. (En la misma sesión, sin
    contar como cambios: actualización de la suite de documentación post-C3 en sus 3 puntos
    de stack, commit `4cb489e`; reubicación de `documentar.R` a `50_documentacion/suite/`
    por política 4.6.3.5, commit `e8f2222`; y administrativos de apertura — snapshots,
    traspaso v22, fila s22.)

### Sesión 24 (cambio 89) — Portabilidad cross-OS del repositorio + suite final

89. **Portabilidad cross-OS del repositorio (`.gitattributes`, EOL LF)** —
    `.gitattributes` (nuevo) +
    `50_documentacion/activa/decisiones/20260619_decision_portabilidad_cross_os.md`: se
    auditó el código con `git grep` sobre los patrones sensibles de portabilidad (`setwd`,
    separadores de ruta literales, rutas absolutas, `system`/`system2`/`shell`, `file.path`,
    `readLines`/`writeLines`, lectores `read_*`, `fromJSON`/`toJSON`, `encoding`/
    `fileEncoding`/`useBytes`/`enc2`/`iconv`) y se confirmó que el código ya era agnóstico al
    sistema operativo, sin requerir cambios. El único hueco era estructural: la ausencia de
    `.gitattributes` dejaba el manejo de fin de línea (EOL) a merced del `core.autocrlf` de
    cada máquina, con riesgo de materializar CRLF en un clon Windows y ensuciar el motor
    ensamblado, la verificación por AST del JSX y los snapshots escritos con `useBytes`. Se
    creó `.gitattributes` con `* text=auto eol=lf` más declaración explícita por extensión
    (texto/binario) y se renormalizó el repositorio. Decisión documentada en
    `50_documentacion/activa/decisiones/20260619_decision_portabilidad_cross_os.md`. Commits
    `a3f4ae7` (.gitattributes + decisión), `975bdb3` (decisión incorporada al cfg de la
    suite) y `db9daec` (suite regenerada al estado final post-portabilidad).

### Sesión 27 (cambio 90) — Incidente de gobernanza PII en `directorio_oficial_ee.csv`

90. **Auditoría y saneamiento de incidente PII (MRUN, RUT_SOSTENEDOR)** —
    `directorio_oficial_ee.csv` (purgado del historial),
    `20_insumos/auxiliares/31_depurar_directorio_oficial.R` (nuevo),
    `directorio_oficial_ee_publico.csv` (nuevo), `30_construir_auxiliares.R`,
    `.gitignore`, `gobernanza_datos.md`: auditoría de solo lectura confirmó
    `MRUN` y `RUT_SOSTENEDOR` pobladas en 16.768/16.768 filas del crudo,
    trackeado sin regla `.gitignore` y publicado en `origin/main` desde el
    commit `4751373` (2026-06-11, 20 días de exposición pública). Saneamiento:
    depuración del CSV al patrón ya validado en `slep_idps`
    (`31_depurar_directorio_oficial.R`, mismas columnas sensibles), repunte del
    pipeline sobre `directorio_oficial_ee_publico.csv` (única referencia
    funcional al crudo; `31_leer_normalizar.R` y `32_agregar_territorial.R`
    consumen parquets, no el CSV), mismo conteo de establecimientos (10.945)
    antes y después. Reescritura completa del historial con
    `git-filter-repo --path <crudo> --invert-paths --force` sobre 117 commits
    (116 resultantes, el commit de `rm --cached` quedó vacío y fue podado),
    backup local pre-reescritura eliminado tras confirmación, push
    `--force-with-lease` anclado al SHA remoto verificado. Verificación
    independiente: `git log --all --full-history` vacío para el crudo (local y
    remoto), blob original no alcanzable vía `rev-list --objects`. Se
    reclasificó `gobernanza_datos.md`, derogando la clasificación previa "Rama
    A, 100% público, ninguna base contiene RUT" (causa raíz del incidente: el
    documento no distinguía crudo de depurado). Decisión de gate del titular:
    exposición residual de 20 días como riesgo aceptado, sin gestión de GC del
    lado servidor con soporte de GitHub. Commits finales `fdfd5d6` (remoto tras
    force-with-lease). Aprendizaje nuevo: reglas de detención cuantitativas en
    encargos de `filter-repo` deben expresarse en el criterio de éxito real
    (log vacío para la ruta purgada), no en conteo de commits reescritos, que
    varía según la profundidad del archivo en el historial.

### Sesión 30 (cambios 91-97) — Alineamiento de usabilidad con slep_idps (adaptado), contraste AA completo con paleta v2, trayectoria cronológica y despliegue

91. **Registro tardío (sesión 29): migración de la escala tipográfica del motor a nomenclatura estándar `slep_*`**:
    `30_procesamiento/33_motor_template.html`, `docs/index.html`: la escala de 8 variables
    del patrón anterior pasó a la nomenclatura común de la familia `slep_*`
    (`--fs-display` a `--fs-overline`), con piso de 12 px (antes 10 px) y 130 usos
    remapeados por rol contra el JSX, más `.entity-name` a `--fs-body-lg`. Commits de la
    sesión 29: `91ff8ed` (fuente) y `77f72ff` (motor regenerado). Se registra en la sesión
    30 porque el cierre v29 no la incluyó (pendiente #3 del traspaso v29). Nota: esa
    edición tocó el bloque transpilado sin la fuente JSX; el desfase se corrigió en la
    c.92 (a2 T0).
92. **Alineamiento de usabilidad con los patrones de `slep_idps`, adaptado a la lógica propia**:
    `50_documentacion/andamios/20260925_plan_alineamiento_motores.md`,
    `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html`,
    `50_documentacion/activa/decisiones/20260925_decision_contraste_texto_categorias.md`:
    plan de 18 fichas (2 adoptar, 8 adaptar, 2 inspirarse, 6 diferir) sobre la matriz de
    20 patrones medida en `slep_idps`, con medición propia de cada hueco (encargo a1).
    Implementación (encargo a2): sincronización de `33_app.jsx` con el template
    (`--fs-base` → `--fs-body`); modales operables con teclado (filas, ciclo de foco,
    Escape y ✕ equivalentes a Cancelar, respaldo de foco, aviso de cupo); ancho de filas
    y nombres largos en la narrativa; plurales y "Está en nivel…"; anillo de foco;
    resoluciones del titular: rótulo "Sin categoría en {año vigente} (incluye sin
    medición)" en el comparador y frase 1 de la narrativa con un establecimiento como
    sujeto. Cerradas sin cambio: nombres en mayúsculas del dato y exclusión de la entidad
    nacional (c.21). Payload y cifras sin cambio. Commits `9d4e120`…`51447ce` (a1) y
    `cc0bced`…`2238930` (a2).
93. **Contraste figura-fondo completo del motor (WCAG 2.1 AA)**:
    `50_documentacion/andamios/20260925_auditoria_contraste_motor.md`,
    `30_procesamiento/33_motor_template.html`, `30_procesamiento/33_generar_html.R`
    (bloque `CAT_COLORS`),
    `50_documentacion/activa/decisiones/20260925_decision_paleta_categorias_v2.md`:
    auditoría en 19 estados (13.725 mediciones de texto y 3.009 de gráficos y controles)
    que halló 19 pares de texto y 8 familias gráficas bajo el umbral; corrección con gris
    de texto #5E5E5E, borde de controles #8A7F68, tinta clara del encabezado #A9B7BB,
    Insuficiente #D0112D y Medio-Bajo #E05D2F, % máximo del comparador con tinta y marco,
    segmentado activo en azul. Resultado: 0 fallas en controles activos. El payload cambia
    solo en `meta.cat_colors`. Encargo a3, commits `cb2e6a9`…`118cf25`.
94. **Cabeceras de columna oscuras con texto blanco uniforme**:
    `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html`: variante
    pedida por el titular sobre la propuesta de contraste: cada cabecera con un tono oscuro
    de su categoría (#B30F27, #C1481D, #2074B2, #004976) y texto blanco en las cuatro
    (6,97 / 4,99 / 5,00 / 9,48:1), en lugar de tinta oscura en tres; marcas, leyenda y
    mapa de calor conservan los colores de categoría. Se retiró `CAT_CABECERA_TINTA`.
    Encargo a3 T3, commit `2c48837`.
95. **Trayectoria en orden cronológico, de izquierda a derecha**:
    `30_procesamiento/33_app.jsx`: las marcas de trayectoria pasan de 2019 → 2016 a
    2016 → 2019, con el anillo del año vigente a la derecha, coherente con el título
    "Trayectoria 2016–2019". Deja sin efecto, solo para la trayectoria, el "orden reciente →
    antiguo" de la c.20. Encargo a4, commit `787ed9c`.
96. **Detalle por año del establecimiento con el vigente primero**:
    `30_procesamiento/33_app.jsx`: el detalle "Trayectoria y matrícula por año", que el
    a4 había invertido junto con la trayectoria, vuelve a 2019 → 2016 porque en una lista
    vertical larga el vigente al final obliga a hacer scroll; "Evolución de la matrícula"
    sigue ascendente. Encargo a5 T1, commit `22826e9`; desplegado junto con c.92 a c.95 en
    `56f6629`.
97. **Parquet del contrato de categoría fuera del control de versiones**:
    `.gitignore`: se agrega `40_salidas/*.parquet`, que cubre
    `40_salidas/categoria_rbd_contrato.parquet` (salida de
    `34_exportar_contrato_categoria.R`, contrato v1) y deja el árbol limpio. Commit
    `f532d94`.

### Sesión 31 (cambios 98-103) — Seis defectos visibles del motor corregidos y publicados, suite al día con renv limpio, y CSS muerto retirado

98. **Frase 3 de la narrativa sin vacío ni autorreferencia, y espacio en la nota de cobertura**:
    `30_procesamiento/33_app.jsx`: con un establecimiento como sujeto, la frase 3 pasa a
    "Considerando la matrícula 2025, el establecimiento tiene N estudiantes en el nivel.",
    en lugar de hablar de sí mismo como "uno de desempeño…"; cuando la matrícula del nivel
    no está en Medio/Alto ni en Insuficiente (solo Medio-Bajo), la frase se omite en vez
    de quedar vacía ("Considerando la matrícula 2025, ."); la nota de cobertura temporal
    recupera el espacio en "el Simce 2022". Resuelve tres defectos del pendiente #1 del
    traspaso v30. Encargo a6 T1, commit `3bc0c57`; desplegado en `1d9b9d9`.
99. **Botón de territorio y pestañas del modal en pantallas angostas**:
    `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html`: el botón de
    territorio de la barra fija muestra un nombre largo en una línea con puntos
    suspensivos (nombre completo en `title`, `gap` de 4 px), en vez de ocupar 9 líneas a
    320 px; las pestañas del modal de territorio pasan a una segunda fila cuando no caben
    (margen de 8 px), en vez de cortar "Establecimiento" a 390 px y menos. Resuelve dos
    defectos del pendiente #1 del traspaso v30. Encargos a7 T2 (commit `2c779fb`,
    desplegado en `1d9b9d9`) y a8 T1 (commit `59946c8`, desplegado en `69c32b4`).
100. **Foco en "+ Agregar" tras "Limpiar" en el comparador**:
    `30_procesamiento/33_app.jsx`: al vaciar el comparador, el foco deja de caer en el
    cuerpo de la página y pasa a "+ Agregar", reutilizando el efecto de foco de a1-F04.
    Resuelve el sexto defecto del pendiente #1 del traspaso v30. Encargo a6 T3, commit
    `eabf8ad`; desplegado en `1d9b9d9`.
101. **Suite de documentación fuera del análisis de dependencias de renv**:
    `.renvignore`: se excluye `50_documentacion/suite/`, cuyo `documentar.R` usa
    `suitedoc` desde la biblioteca del sistema; `renv::status()` pasa de "out-of-sync" a
    "No issues found" y desaparece el aviso al abrir R. El motor sigue construyendo con
    renv. Cierra la duda de renv del traspaso v30. Encargo a9 T1, commit `a730fdb`.
102. **Suite de documentación con la paleta v2 y el orden temporal**:
    `50_documentacion/suite/documentar.R`,
    `50_documentacion/suite/documentacion_proyecto_slep_categoria_desempeno_standalone.html`:
    dos decisiones nuevas en la sección de decisiones metodológicas ("Paleta de
    categorías con contraste WCAG 2.1 AA" y "Orden temporal según la forma de la vista");
    suite regenerada sin renv con `suitedoc` 0.3.0, offline y con los otros tres
    documentos idénticos. Resuelve el pendiente #2 del traspaso v30, con el criterio
    corregido. Encargo a9 T2, commit `961538b`.
103. **CSS muerto del motor retirado**:
    `30_procesamiento/33_motor_template.html`: se borran 196 reglas de 157 clases que no
    usa el motor (heredadas de `slep_simce_adecuado`: supergrid, tablas, tooltips,
    mapa de calor, popup, entidades), un `@media` que quedó vacío y el selector `.select`
    de dos listas; render idéntico en 30 estados y motor 23.385 bytes más liviano.
    Resuelve el pendiente #3 del traspaso v30 (y el #2 de v29). Encargo a10, commits
    `596d1fb` y `812aab1`.

### Sesión 32 (cambios 104-108) — Repositorio ordenado con PR, datos versionados autorizados, guarda de locale UTF-8 y segunda señal en la trayectoria

104. **Repositorio ordenado según la política v5.5, publicado por PR**:
    `_archivo/20260925/`, `50_documentacion/activa/50_resena_slep_categoria_desempeno.md`,
    `00_escanear_proyecto.R`, `50_documentacion/activa/50_ordenacion_repositorio.md`: tres
    obsoletos versionados pasan a `_archivo/20260925/` con `git mv`, la reseña gana el
    prefijo `50_`, el escáner deja de barrer dependencias de terceros y de versionar la
    ruta absoluta, y el marcador apaga el gatillo 4bis. Rama `ordenacion/20260925`, PR #3
    integrado por el titular. Resuelve el pendiente #4 del traspaso v31. Encargos a11 y
    a11b, commits `509a056`, `e12a089`, `24bb5f3`, `86892ad` y merge `568b418`.
105. **Autorización ruta por ruta de los 14 archivos de datos públicos versionados**:
    `50_documentacion/activa/50_datos_versionados_autorizados.md`: lista de 14 rutas exactas,
    sin comodines, con la justificación de `gobernanza_datos.md`; el hook `pre-push` (R1) y
    el invariante I8 del cierre pasan sin relajar las reglas de credenciales ni de RUT, que
    siguen corriendo en cada push. Destraba la publicación de ramas nuevas. Encargo a11b,
    commit `bdf18aa`.
106. **Comentarios huérfanos del CSS retirados**:
    `30_procesamiento/33_motor_template.html`: se borran los 11 comentarios del `<style>`
    que quedaron sin regla tras el retiro de CSS muerto de la sesión 31 (26 líneas); CSS y
    render idénticos y motor 513 bytes más liviano. Parte del pendiente #4 del traspaso
    v31. Encargo a12, commits `c0aa5aa` y `bbabda6`.
107. **Guarda de locale UTF-8 en el arranque del pipeline**:
    `10_utils/10_locale.R`, `10_utils/10_configuracion.R`, `00_run_all.R`,
    `30_procesamiento/30_*` a `34_*`: arranque común que carga la guarda de la plantilla del
    kit y declara `ruta_insumos()`, cargado por el orquestador y por cada script; una
    corrida con R en locale C se corrige sola y deja el motor byte a byte igual, en vez de
    escapar las tildes del JSON embebido sin aviso. Resuelve el pendiente #5 del traspaso
    v31. Encargo a13, commits `2d6ea89` y `22f9e1d`.
108. **Segunda señal en la trayectoria: la altura de la marca codifica la categoría**:
    `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html`: cada marca
    anual mide 7, 13, 19 o 25 px según la categoría (Insuficiente a Alto; 7 para «sin
    categoría»), con bases alineadas y la leyenda igual, de modo que la categoría no se
    comunica solo por color (WCAG 2.1, criterio 1.4.1). Colores y cifras sin cambio.
    Resuelve el pendiente #7 del traspaso v31. Encargo a14, commits `730a7b6` y `cc10295`.

### Sesión 33 (cambios 109-111) — Directorio de SLEP actualizado, decisión de granularidad en Markdown, ordenación del repositorio hasta el bloque 5 y recolección de la Categoría 2026 de Costa Central

109. **Directorio de SLEP por comuna actualizado (#14)**:
    `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`,
    `30_procesamiento/30_construir_auxiliares.R`, `50_documentacion/activa/50_datos_versionados_autorizados.md`,
    `50_documentacion/suite/documentar.R`: el registro de SLEP entregado por el titular reemplaza a
    `202602_Listado_SLEP_2026_vf.xlsx`; el paso 30 lee la hoja `Sheet 1` por nombre de columna y
    reproduce sus parquet byte a byte. Autorizado con 0 coincidencias de RUT en 8746 celdas.
    Resuelve #14 en este repo; los otros siete repos los actualizó el titular. Commit `5c03e19`.
110. **Decisión de granularidad de matrícula en Markdown**:
    `50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.md`: el `.docx`
    pasa a `.md` legible en git (D-S33-2); el `.docx` queda en `_archivo/20261209/` (D-S33-7).
    Commit `2898ef6`.
111. **Ordenación del repositorio, bloques 0 a 5 (SETTINGS §4.7)**:
    `.gitignore`, `50_documentacion/activa/50_excepciones_estructura.md`, `_archivo/20260925/`,
    `_archivo/20261209/`, `50_documentacion/activa/50_ordenacion_repositorio.md`: censo de 4
    desvíos a 0 con 3 excepciones declaradas, `_archivo/` versionado y los tres obsoletos que el
    a11 dejó fuera de git repuestos desde la historia. El bloque 6 no corrió: el inventario del
    kit toma en Windows el `bash.exe` de WSL. Encargo `20261209_ordenacion_repositorio`, commits
    `3068d04` y `2cc303f`; log `59ee6a4`; evaluación `5161fa5`.

### Sesión 34 (cambios 112-116) — Categoría 2026 de Costa Central publicada con año vigente por territorio, pestaña Alertas, presentación de resultados 2026 de la Región de Valparaíso y nombres canónicos en el motor

112. **Año vigente por territorio y Categoría 2026 de Costa Central publicada (#15, D-S33-9)**:
    `10_utils/10_configuracion.R`, `30_procesamiento/31_leer_normalizar.R`,
    `30_procesamiento/32_agregar_territorial.R`, `30_procesamiento/33_generar_html.R`,
    `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html`, `tests/`,
    `50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md`,
    `docs/index.html`: el motor admite un año vigente por territorio; 2026 vigente en Costa
    Central, 2019 en el resto del país con aviso de cobertura parcial; resto del payload
    idéntico. Encargo `20261210_categoria_2026_costa_central`, commits `14ba0cc` y `3b4c4ae`;
    log `9edd5aa`; evaluación `c5a1b16`.
113. **Insumos 2026 de Costa Central versionados y autorizados**:
    `.gitignore`, `20_insumos/cdb_2026.xlsx`, `20_insumos/cdm_2026.xlsx`,
    `50_documentacion/activa/50_datos_versionados_autorizados.md`: reapertura `!` y filas
    autorizadas de los dos insumos recopilados del portal. Commit `dc460a7`.
114. **Pestaña Alertas en el motor (#20)**:
    `10_utils/10_alertas.R`, `10_utils/10_configuracion.R`, `30_procesamiento/33_app.jsx`,
    `30_procesamiento/33_generar_html.R`, `30_procesamiento/33_motor_template.html`, `README.md`,
    `tests/test_alertas.R`, `50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md`,
    `docs/index.html`: siete alertas sobre la serie con su hueco 2020-2025, tarjetas que filtran
    la tabla y aviso en los territorios con vigente 2019; 73 filas y 11 en alerta en Costa
    Central. Encargo `20261210_alertas_motor`, commits `71e2d7e` y `061046e`; log `b2afc69`;
    evaluación `d0a0121`.
115. **Presentación de resultados 2026 de la Región de Valparaíso (#19)**:
    `50_documentacion/presentaciones/50_presentacion_categoria_desempeno_2026_region_valparaiso.html`,
    `50_documentacion/activa/50_excepciones_estructura.md`: HTML autocontenido con seis vistas
    (Servicios Locales de la región y comunas de Costa Central contra particulares
    subvencionados), con cifras y nombres verificados contra las fuentes. Commit `791bce4`.
116. **Nombres canónicos de comunas y establecimientos de Costa Central en el motor (#21)**:
    `30_procesamiento/30_construir_auxiliares.R`, `30_procesamiento/33_app.jsx`,
    `30_procesamiento/33_motor_template.html`,
    `50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md`,
    `docs/index.html`: 345 comunas con `nom_comuna_formato` y 73 establecimientos con el nombre
    de `caracterizacion_establecimientos.xlsx`; búsqueda sin tildes. Encargo
    `20261210_nombres_canonicos`, commits `09c3c06` y `a229dd2`; log `f0a6c24`; evaluación
    `39b3fa8`.

### Sesión 35 (cambios 117-119) — Pulido del motor, ruta de cobertura vacía probada y vista de trayectorias de los Servicios Locales

117. **Pulido del motor (#24)**:
    `30_procesamiento/30_construir_auxiliares.R`, `30_procesamiento/32_agregar_territorial.R`,
    `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html`, `README.md`,
    `50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md`,
    `50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md`, `docs/index.html`:
    regiones con su nombre canónico del directorio de SLEP, trayectoria y detalle por nivel
    (Educación Media sin 2016), tabla de Alertas con tope de 50 filas y «Mostrar 50 más», y las
    tres precisiones de las Alertas confirmadas por el titular. Encargo `20261211_pulido_motor`,
    commits `4e223f1` y `837ac75`; log `11acc2b`; evaluación `c38448e`.
118. **Paso 32 con cobertura parcial vacía y su prueba**:
    `30_procesamiento/32_agregar_territorial.R`, `tests/test_cobertura_vacia.R`: el paso 32 corre
    con `COBERTURA_PARCIAL` vacía y 2026 nacional, la ruta de la base nacional; la prueba nueva
    falló con el código de partida por la causa que corrige. Encargo `20261211_pulido_motor`,
    commit `4e223f1`.
119. **Vista de trayectorias de los Servicios Locales (paso 35)**:
    `30_procesamiento/35_generar_trayectorias.R`, `30_procesamiento/35_trayectorias_template.html`,
    `00_run_all.R`, `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html`,
    `tests/test_trayectorias.R`, `README.md`,
    `50_documentacion/activa/decisiones/20261211_decision_trayectorias.md`, `docs/index.html`,
    `docs/trayectorias.html`: balanza de categorías por Servicio Local con itinerario móvil por los
    años, grupos por región y cohorte, enlazada desde el encabezado del motor; payload del motor
    idéntico. Encargo `20261211_trayectorias`, commits `510c106` y `ee681fe`; log `36a27da`;
    evaluación `6371e41`.

### Sesión 36 (cambios 120-127) — SLEP 2027 con la regla D-C1, etiquetas en lista cerrada, pestaña Avances y alertas con el diseño común y Categoría 2026 en los ocho SLEP de la región

120. **SLEP con traspaso 2027 en el motor**:
    `30_procesamiento/30_construir_auxiliares.R`,
    `50_documentacion/activa/decisiones/20261216_decision_slep_traspaso_2027.md`, `docs/index.html`,
    `docs/trayectorias.html`: `ANIO_EN_CURSO <- 2026L` y ventana prospectiva de traspaso; el motor
    pasa de 36 a 47 SLEP con `agno_traspaso_educ` (corregido en la entrada siguiente). Encargos
    `20261216_slep_traspaso_2027` (detenido en FASE 0 por la versión de R) y
    `20261216_slep_traspaso_2027_bis`, commits `c209fea` y `300a4f0`; evaluaciones `be747f1` y
    `510ecf3`.
121. **Regla de cartera D-C1 para los SLEP con traspaso 2027**:
    `30_procesamiento/30_construir_auxiliares.R`,
    `50_documentacion/activa/decisiones/20261216_decision_slep_traspaso_2027.md`, `docs/`: año de
    traspaso desde `agno_mes_traspaso_educ`; 45 SLEP, 9 con traspaso 2027, conjunto con md5
    `af0f5c2f…`; corrige la entrada anterior. Encargo `20261216_slep_dc1_cartera`, commits `528876d` y
    `83f547a`; log `705fde7`; evaluación `251a2b5`.
122. **Etiquetas de categoría en lista cerrada (#22, parte 1)**:
    `10_utils/10_categoria.R`, `30_procesamiento/31_leer_normalizar.R`, `tests/auditar_cifras.R`,
    `tests/test_categoria.R`, `tests/test_auditoria_f3.R`,
    `50_documentacion/activa/decisiones/20261217_decision_etiquetas_categoria.md`: lista cerrada de
    diez etiquetas con sus equivalencias medidas, validaciones que detienen y F3 corregida con
    categorías en 0. Encargo `20261217_etiquetas_categoria`, commits `c7a0c60` y `2b1ed52`; log
    `9cc3d62`; evaluación `b9b1cf3`.
123. **Iniciativa de productos hermanos y línea editorial de las alertas**:
    `50_documentacion/andamios/20261217_iniciativa_alineamiento_y_datos_canonicos.md`,
    `50_documentacion/andamios/20261217_linea_editorial_alertas.md`,
    `50_documentacion/andamios/20261218_diseno_avances_y_alertas.md`: decisiones I-1 a I-6 del titular
    (código común en el kit y datos canónicos) y el diseño común de «Avances y alertas» para los tres
    productos SIMCE; depositados desde el Project en el cierre v36.
124. **Pestaña «Avances y alertas»**:
    `10_utils/10_alertas.R`, `30_procesamiento/33_generar_html.R`, `30_procesamiento/33_app.jsx`,
    `30_procesamiento/33_motor_template.html`, `tests/test_alertas.R`, `README.md`,
    `50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md`, `docs/index.html`:
    avances primero, alertas por prioridad crítica, alta y seguimiento, y la opción «Todos». Encargo
    `20261217_avances_y_alertas`, commits `49930a0` y `14ec5f7`; log `fa9dde5`; evaluación `88e9787`.
125. **Ajustes comunes de «Avances y alertas» y trayectoria alineada**:
    `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html`,
    `50_documentacion/activa/decisiones/20261218_decision_ajustes_avances_y_alertas.md`,
    `docs/index.html`: resumen en párrafos con marcador sobre la frase, años alineados con huecos,
    leyenda y recuadro emergente, bloque fijo, panel desplegable y relleno con la misma tinta arriba y
    abajo. Encargo `20261218_ajustes_avances_y_alertas`, commits `5de0ee5` y `cdb386f`; log `e73113f`;
    evaluación `a213ee2`.
126. **Recopilación de las fichas del resto de la Región de Valparaíso**:
    `20_insumos/20261218_portal_cd_2026_resto_region_valparaiso.tsv`: 521 RBD desde el portal
    público de la Agencia, con segunda lectura de los historiales repetidos; versionado en la entrada
    siguiente. Resuelve #23 junto con ella.
127. **Categoría 2026 en los ocho SLEP de la Región de Valparaíso**:
    `10_utils/10_configuracion.R`, `30_procesamiento/31_leer_normalizar.R`,
    `tests/spot_check_publicado.R`, `.gitignore`,
    `50_documentacion/activa/50_datos_versionados_autorizados.md`, los dos archivos de fichas de
    `20_insumos/`, `50_documentacion/activa/decisiones/20261218_decision_cobertura_2026_region_valparaiso.md`,
    `docs/`: cobertura parcial de 2026 en los ocho SLEP (D36-20), lectura de las fichas del portal en
    el paso 31; 336 filas agregadas, iguales a sus fichas. Encargo
    `20261218_cobertura_2026_region_valparaiso`, commits `12977fd` y `49138a3`; log `8d7c5c5`;
    evaluación `5b71483`.

### Sesión 37 (cambios 128-140) — Categoría 2026 de todo el país, metodología oficial, criterios de avances y alertas afinados y categorías en franjas con peldaños

128. **Base nacional 2026 de Básica y de Media (#22)**:
    `20_insumos/cdb_2026.xlsx`, `20_insumos/cdm_2026.xlsx`, `10_utils/10_configuracion.R`,
    `30_procesamiento/31_leer_normalizar.R`, `tests/test_base_nacional_2026.R`,
    `50_documentacion/activa/decisiones/20261229_decision_base_nacional_2026.md`, `docs/`: 2026 vigente en
    todo el país desde las bases de la Agencia, con 0 diferencias frente a los archivos de la DEP y a las
    fichas del portal, que se archivan. Resuelve #22. Encargo `20261229_base_nacional_y_postergaciones`,
    commits `4fe87ad` y `cdc93e1`; log `da313c3`; evaluación `eac3783`.
129. **Comunas que postergaron su traspaso y año en curso 2027 (#34, #35 y #29)**:
    `20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv`,
    `30_procesamiento/30_construir_auxiliares.R`, `tests/test_postergaciones.R`,
    `50_documentacion/activa/decisiones/20261229_decision_postergaciones_traspaso.md`,
    `50_documentacion/activa/decisiones/20261230_decision_anio_en_curso_2027.md`: cinco comunas y sus 65
    establecimientos salen de cuatro SLEP; el catálogo es el mismo en los tres productos SIMCE, que se
    publicaron juntos. Commits `4fe87ad`, `d0ea765`, `f987a9c` y `204f062`.
130. **Contrato v2, suite y textos al día con 2026 nacional (#25)**:
    `50_documentacion/activa/50_contrato_categoria_desempeno_v2.md`, `50_documentacion/suite/`,
    `README.md`, `30_procesamiento/34_exportar_contrato_categoria.R`: el contrato describe el bloque de
    alertas y, desde la v2.1, la columna `provisorio`. Commits `b3476d3` y `776d557`.
131. **Metodología canónica de la Categoría de Desempeño y corpus de evidencia**:
    `50_documentacion/activa/50_metodologia_categoria_desempeno.md`,
    `50_documentacion/activa/50_corpus_evidencia_categoria_desempeno.md`: cómo se construye la categoría,
    qué permite decir y las reglas de texto MT-01 a MT-15, con sus fuentes. Commit `acc2de1`.
132. **Comparación con todas las dependencias, filtro y resúmenes (#28)**:
    `30_procesamiento/33_app.jsx`, `30_procesamiento/33_generar_html.R`,
    `30_procesamiento/33_motor_template.html`, `tests/test_resumenes.R`,
    `50_documentacion/activa/decisiones/20261230_decision_comparacion_todas_dependencias.md`,
    `50_documentacion/activa/decisiones/20261230_decision_resumenes_y_presentacion.md`: porcentaje en
    Insuficiente del territorio, su región y el país, filtro por dependencia a la vista, resumen en «Por
    territorio» y texto legal corregido. Encargo `20261230_comparacion_y_resumenes`, commits `399a2de` y
    `381df72`; log `632de6b`.
133. **Medio-Bajo provisorio señalado y fuera de avances y alertas (#36)**:
    `10_utils/10_alertas.R`, `10_utils/10_categoria.R`, `30_procesamiento/33_app.jsx`,
    `tests/test_provisorios.R`,
    `50_documentacion/activa/decisiones/20261230_decision_medio_bajo_provisorio.md`: se sigue contando en
    Medio-Bajo y no se usa como evaluación. Encargo `20261230_medio_bajo_provisorio`, commits `dec830b` y
    `0fc2179`; log `c42f106`.
134. **Ninguna referencia a las herramientas de producción (#37)**:
    `50_documentacion/activa/decisiones/20261230_decision_sin_referencias_a_herramientas.md`, imágenes y
    documentos vigentes: instrucción del titular para archivos y metadatos; lo que queda en expedientes e
    historia lo lleva el kit. Commit `48bb06e`.
135. **Criterios de avances y alertas afinados (#38 y #40)**:
    `10_utils/10_alertas.R`, `30_procesamiento/33_app.jsx`, `tests/test_alertas.R`,
    `50_documentacion/activa/decisiones/20261230_decision_criterios_avances_y_alertas.md`: Insuficiente
    siempre en prioridad crítica, «Alcanzó su mejor categoría» como avance y «Nunca ha superado
    Medio-Bajo» en seguimiento. Encargos `20261230_criterios_y_nombres` y
    `20261230_nunca_supero_medio_bajo`, commits `cdd88ed`, `bc6ea46`, `75ad814` y `c933ff1`; logs `6c97bff`
    y `f566d6f`.
136. **Nombres de establecimientos con la función común del kit (#39 y #30)**:
    `10_utils/10_nombres_canonico.R`, `10_utils/10_reglas_nombres.yml`,
    `30_procesamiento/30_construir_auxiliares.R`, `tests/test_nombres.R`,
    `50_documentacion/activa/decisiones/20261230_decision_nombres_establecimientos.md`: los nombres se
    escriben como en la ficha de establecimiento, sin mayúsculas sostenidas. Encargo
    `20261230_criterios_y_nombres`, commits `cdd88ed` y `bc6ea46`.
137. **Sin puntos medios ni rayas largas en el motor (#31)**:
    `30_procesamiento/33_app.jsx`, `30_procesamiento/33_motor_template.html`, `tests/test_resumenes.R`,
    `50_documentacion/activa/decisiones/20261230_decision_separadores_y_palabras_completas.md`: comas,
    paréntesis o dos puntos, y palabras completas. Encargo `20261230_separadores`, commits `5fa5562` y
    `1d93243`; log `f34b9dd`.
138. **Categorías en franjas con peldaños y colores nuevos (#42)**:
    `30_procesamiento/33_app.jsx`, `30_procesamiento/33_generar_html.R`,
    `30_procesamiento/33_motor_template.html`, `30_procesamiento/35_trayectorias_template.html`,
    `tests/test_resumenes.R`,
    `50_documentacion/activa/decisiones/20261230_decision_franjas_en_peldanos.md`: pedido del titular por
    comentarios negativos sobre tamaños y colores; cada año es una franja en el peldaño de su categoría, y
    la leyenda va de mejor a peor a la izquierda de la descarga. Reemplaza la segunda señal por altura.
    Encargo `20261230_franjas_en_peldanos`, commits `26a5d7d` y `397aa94`; log `8fda1ee`.
139. **La franja de 2026 en su columna también en Safari (#43)**:
    `30_procesamiento/33_motor_template.html`, `tests/test_resumenes.R`, `docs/index.html`: corrección del
    defecto que dejó la entrada anterior en iPhone, iPad y Mac, medida en las 16 regiones. Commits
    `3ab5120` y `beafd53`; documentos del repaso en `d57ef8b`.
140. **Tablero común de los tres productos SIMCE**:
    `50_documentacion/andamios/20261230_coordinacion_productos_simce.md`: a pedido del titular, las
    sesiones se coordinan en un documento común del Project y no con mensajes que él traslada; las
    decisiones siguen viviendo en los repositorios. Commit `204f062`.

## Delta del backlog

**Consolidación v13 → documento in extenso (v14, cierre de DT-backlog-documental).**
Materializó el detalle cronológico completo 1-66 como entradas autónomas. Antes, las
entradas 1-48 se arrastraban como resumen de una línea por sesión y 49-66 vivían
dispersas en sus traspasos de origen; ahora quedan reproducidas en un solo lugar.
Refinamiento de taxonomía: se unificaron "Scaffold inicial" (v10) y la inicialización
de v04 bajo "Scaffold e inicialización", y se incorporaron las tres categorías nuevas
de v13. Cero reclasificaciones de entradas individuales; cero renumeraciones.

**Delta v14 (66 → 69).** Tres entradas nuevas de la sesión 14: 67 (backlog
consolidado, "Documentación de proyecto"), 68 (auditoría de cifras, "Validación /
integridad"), 69 (higiene de Git, "Migración y publicación / DevOps"). Sin categorías
nuevas: "Documentación de proyecto" 5→6, "Validación / integridad" 1→2, "Migración y
publicación / DevOps" 1→2. La categoría líder baja a 19% (13/69), bajo el umbral de
subdivisión. El documento pasó a nombre sin rango (`backlog_consolidado.md`,
DT-backlog-renombre) para crecer por delta sin renombrarse. Tabla temática reverificada:
suma 69, cuadra con el cronológico.

**Delta v15 (69 → 73).** Cuatro entradas nuevas de la sesión 15: 70 (consolidación
67-69 + renombre del backlog, "Documentación de proyecto"), 71 (spot-check multi-celda,
"Validación / integridad"), 72 (nota de verificación en README, "Documentación de
proyecto"), 73 (suite de documentación con suitedoc, "Documentación de proyecto"). Sin
categorías nuevas: "Documentación de proyecto" 6→9, "Validación / integridad" 2→3. La
categoría líder baja a 18% (13/73), bajo el umbral de subdivisión. Tabla temática
reverificada: suma 73, cuadra con el cronológico.

**Delta v16 (73 → 80).** Siete entradas nuevas de la sesión 16: 74 (eliminación del
detalle por grado, "Diseño UI — Modo establecimiento"), 75 (rediseño D2, "Diseño UI —
Modo establecimiento"), 76 (snapshots del escáner, "Migración y publicación / DevOps"),
77 (encabezado de columnas, "Diseño UI — Modo establecimiento"), 78 (eliminación del
sufijo redundante, "Diseño UI — Modo establecimiento"), 79 (retiro de código muerto del
grado, "Calidad de código / pipeline"), 80 (ausencia simétrica en el spot-check,
"Validación / integridad"). Sin categorías nuevas: "Diseño UI — Modo establecimiento"
8→12, "Validación / integridad" 3→4, "Migración y publicación / DevOps" 2→3, "Calidad de
código / pipeline" 1→2. Las cuatro entradas de UI de la ficha se imputan a "Modo
establecimiento" (no a una categoría "Interfaz" nueva) y el retiro de código muerto a
"Calidad de código / pipeline", reusando la taxonomía existente para no introducir
categorías bajo el umbral de absorción del 2%. La categoría líder baja a 16% (13/80),
bajo el umbral de subdivisión; "Modo establecimiento" sube a 15% (12/80), también bajo el
umbral. Tabla temática reverificada: suma 80, cuadra con el cronológico.

**Delta v17 (80 → 82).** Dos entradas nuevas de la sesión 17: 81 (desacople de
`matricula_grado`/`grado_labels` del JSON embebido, "Pipeline R"), 82 (commit de
snapshots del escáner con poda de retención 2, "Migración y publicación / DevOps"). Sin
categorías nuevas: "Pipeline R" 4→5, "Migración y publicación / DevOps" 3→4. La entrada
81 se imputa a "Pipeline R" (no a "Calidad de código / pipeline" donde quedó c.79, el
retiro de código muerto en el motor): aquí la intención primaria es el cambio del
generador del producto y su serialización JSON, no la limpieza de código del cliente. La
categoría líder baja a 16% (13/82), bajo el umbral de subdivisión. Tabla temática
reverificada: suma 82, cuadra con el cronológico.

**Delta v18 (82 → 85).** Tres entradas nuevas de la sesión 18: 83 (internalización de
React/ReactDOM inline, alcance A, "Pipeline R"), 84 (consolidación del backlog 81-82,
"Documentación de proyecto"), 85 (snapshots del escáner, "Migración y publicación /
DevOps"). Sin categorías nuevas: "Pipeline R" 5→6, "Documentación de proyecto" 9→10,
"Migración y publicación / DevOps" 4→5. La entrada 83 se imputa a "Pipeline R" por
intención primaria (cambio del paso 33 en lo que inyecta al producto), consistente con la
imputación de c.81; el c.84 es el acto de consolidación propio de la s18 (no confundir con
las entradas 81-82, que son contenido de la s17 que el c.84 absorbió). La categoría líder
baja a 15% (13/85), bajo el umbral de subdivisión. Tabla temática reverificada: suma 85,
cuadra con el cronológico.

**Delta v19 (85 → 86).** Una entrada nueva de la sesión 19: 86 (actualización de la suite
de documentación —stack runtime real + terminología institucional— para revisión externa,
"Documentación de proyecto"). Sin categorías nuevas: "Documentación de proyecto" 10→11. El
c.86 es un único cambio de proyecto distinguible del titular; la regla 4.6.3.6 de
terminología es trabajo de protocolo (BIBLIOTECA) y no se contabiliza, y los
administrativos de la sesión (commit del traspaso v18, consolidación 83-85, commits de
snapshots, push) son acciones de implementación, no cambios. El único porcentaje que se
mueve por el recálculo sobre 86 es "Diseño UI — Hoja comparativa" (11%→10%, sin cambio de
N). La categoría líder baja a 15% (13/86), bajo el umbral de subdivisión. Tabla temática
reverificada: suma 86, cuadra con el cronológico.

**Delta v21 (86 → 87).** Una entrada nueva de la sesión 21: 87 (eliminación de Babel del
motor vía C3, "Migración y publicación / DevOps"). Sin categorías nuevas: "Migración y
publicación / DevOps" 5→6. La sesión 20 (planificación de C3 + administrativos) no generó
cambios de proyecto, por lo que no aporta entradas; se registra con N=0 en la tabla por
sesión por completitud del registro de sesiones. El c.87 es una solicitud distinguible del
titular (eliminar la única dependencia de red del motor), implementada en múltiples fases
técnicas que cuentan como UN cambio. El único porcentaje que se mueve por el recálculo
sobre 87 es "Migración y publicación / DevOps" (6%→7%, por el cambio de N de 5 a 6). La
categoría líder baja a 15% (13/87), bajo el umbral de subdivisión. Tabla temática
reverificada: suma 87, cuadra con el cronológico.

**Delta v22 (sin cambios; total se mantiene en 87).** La sesión 22 no generó cambios de
proyecto contabilizables: todos sus commits fueron administrativos (versionado de
snapshots del escáner, consolidación de la entrada 87 al archivo, versionado del traspaso
v21 untracked patrón A32) o corrección de un error preexistente de presentación (6 celdas
de % de la tabla temática que arrastraban el denominador 82 desde el v18, saneadas a
round(N/86) en commit aparte; patrón A22, sin tocar ningún N). Ninguno cuenta como cambio
según la nota metodológica. Se registra la sesión con N=0 en la tabla por sesión por
completitud del registro de sesiones (paralelo a la s20). El cronológico no recibe
entradas nuevas; la tabla temática y la nota de conteo permanecen sobre 87. Las tres
vistas siguen cuadrando en 87.

**Delta v23 (87 → 88).** Una entrada nueva de la sesión 23: 88 (reconstrucción y
versionado de la fuente JSX del motor `33_app.jsx`, categoría "Migración y publicación /
DevOps", 6→7). La actualización de la suite de documentación post-C3 (commit `4cb489e`) no
cuenta como cambio nuevo: es mantenimiento de un artefacto de documentación ya existente,
clasificado bajo la misma intención que su creación. La reubicación de `documentar.R` a
`50_documentacion/suite/` (commit `e8f2222`) es higiene estructural sin solicitud
distinguible de producto. Los administrativos de apertura (snapshots del escáner, versionado
del traspaso v22, consolidación de la fila s22) tampoco cuentan. El cronológico cierra en 88,
la tabla temática suma 88 y la tabla por sesión suma 88 (fila s23 N=1). Aprendizaje nuevo de
la sesión: A37 (reconstrucción de fuente perdida por transpilación se verifica por
equivalencia de AST, no de texto: las diferencias de formato, codificación Unicode y grafía
numérica son inocuas y deben normalizarse antes de declarar fidelidad). Las tres vistas
cuadran en 88.

**Delta v24 (88 → 89).** Una entrada nueva de la sesión 24: 89 (portabilidad cross-OS del
repositorio —auditoría de portabilidad con `git grep` + creación de `.gitattributes` con
EOL LF y renormalización—, "Migración y publicación / DevOps", 7→8). Sin categorías nuevas;
sin reclasificaciones. La regeneración de la suite de documentación para reflejar la decisión
de portabilidad (commits `975bdb3`, `db9daec`) es mantenimiento de un artefacto existente y no
cuenta como cambio nuevo (nota metodológica). Por el recálculo de porcentajes sobre 89 se
mueven seis celdas de entero (sin cambio de N salvo DevOps): "Scaffold e inicialización"
14→13, "Documentación de proyecto" 13→12, "Diseño UI — Modo establecimiento" 14→13,
"Orquestación" 5→4, "Validación / integridad" 5→4, y "Migración y publicación / DevOps" 8→9
(por N 7→8). La categoría líder se mantiene en 15% (13/89), bajo el umbral de subdivisión.
Tabla temática reverificada: suma 89, cuadra con el cronológico.

**Delta v26 (sin cambios; total se mantiene en 89).** La sesión 26 no generó cambios de
proyecto contabilizables: la actualización de la suite de documentación (auditoría de
terminología "entidad"→"territorio", verificación de standalone real, verificación de
iconos y fuentes inline) es mantenimiento de un artefacto de documentación ya existente,
consistente con el precedente v19/v23/v24 (nota metodológica). Se registra la sesión con
N=0 en la tabla por sesión por completitud del registro de sesiones. El cronológico no
recibe entradas nuevas; la tabla temática y la nota de conteo permanecen sobre 89.

**Delta v27 (89 → 90).** Una entrada nueva de la sesión 27: 90 (auditoría y saneamiento de
incidente de gobernanza PII en `directorio_oficial_ee.csv` —MRUN, RUT_SOSTENEDOR—: depuración
del insumo, repunte del pipeline, reescritura completa del historial con `git-filter-repo`,
reclasificación de `gobernanza_datos.md`). **Categoría nueva: "Gobernanza de datos"** (0→1).
Se crea categoría nueva en lugar de absorber en "Migración y publicación / DevOps" (que ya
tiene el precedente técnico de `git-filter-repo` vía `slep_idps`, c.89 de ese proyecto)
porque la intención primaria del c.90 es cumplimiento y exposición de datos personales, no
infraestructura de repositorio; ambos comparten herramienta pero no propósito. La categoría
nace bajo el umbral de absorción del 2% (1/90); se mantiene explícitamente por tratarse del
primer caso real y distinguible de este tipo de trabajo en el proyecto, sujeta a revisión de
absorción si no crece en sesiones futuras. Por el recálculo de porcentajes sobre 90 se mueven
las celdas de entero de las categorías existentes según los denominadores 13/90=14%,
12/90=13%, 9/90=10%, 11/90=12%, 6/90=7%, 4/90=4%, 2/90=2%, 8/90=9% (ver tabla temática
actualizada). La categoría líder baja a 14% (13/90), bajo el umbral de subdivisión. Tabla
temática reverificada: suma 90, cuadra con el cronológico.

**Delta v30 (90 → 97).** Entradas nuevas de la sesión 30: 91 a 97. Foco: Alineamiento de
usabilidad con slep_idps (adaptado), contraste AA completo con paleta v2, trayectoria
cronológica y despliegue. Reparto: 91 → Diseño UI — Motor base y diseño; 92 →
Accesibilidad y usabilidad; 93 → Accesibilidad y usabilidad; 94 → Diseño UI — Motor base y
diseño; 95 → Diseño UI — Motor base y diseño; 96 → Diseño UI — Modo establecimiento; 97 →
Migración y publicación / DevOps. **Categoría nueva: "Accesibilidad y usabilidad"** (0→2):
operación con teclado, foco, contraste figura-fondo y legibilidad del motor, medidos
contra WCAG 2.1 AA (ej.: modales operables con teclado y contraste completo de la sesión
30, c.92 y c.93). Reclasificaciones: ninguna. N por categoría: "Diseño UI — Motor base y
diseño" 13→16, "Accesibilidad y usabilidad" 0→2, "Diseño UI — Modo establecimiento" 12→13,
"Migración y publicación / DevOps" 8→9. La categoría líder queda en 16% (16/97), bajo el
umbral de subdivisión. La sesión abre una categoría nueva de trabajo real (accesibilidad y
usabilidad medidas contra norma) y vuelve a cargar "Motor base y diseño", que sigue bajo
el umbral de subdivisión. La c.91 es un registro tardío de la sesión 29, no trabajo nuevo.
Tabla temática reverificada: suma 97, cuadra con el cronológico.

**Delta v31 (97 → 103).** Entradas nuevas de la sesión 31: 98 a 103. Foco: Seis defectos
visibles del motor corregidos y publicados, suite al día con renv limpio, y CSS muerto
retirado. Reparto: 98 → Diseño UI — Motor base y diseño; 99 → Accesibilidad y usabilidad;
100 → Accesibilidad y usabilidad; 101 → Migración y publicación / DevOps; 102 →
Documentación de proyecto; 103 → Calidad de código / pipeline. Categorías nuevas: ninguna.
Reclasificaciones: ninguna. N por categoría: "Diseño UI — Motor base y diseño" 16→17,
"Accesibilidad y usabilidad" 2→4, "Migración y publicación / DevOps" 9→10, "Documentación
de proyecto" 11→12, "Calidad de código / pipeline" 2→3. La categoría líder queda en 17%
(17/103), bajo el umbral de subdivisión. Sesión de cierre de deuda visible: la categoría
"Accesibilidad y usabilidad", nacida en la sesión 30, suma dos entradas más (ancho en
pantallas angostas y foco); "Calidad de código / pipeline" crece con el retiro del CSS
muerto heredado. Tabla temática reverificada: suma 103, cuadra con el cronológico.

**Delta v32 (103 → 108).** Entradas nuevas de la sesión 32: 104 a 108. Foco: Repositorio
ordenado con PR, datos versionados autorizados, guarda de locale UTF-8 y segunda señal en
la trayectoria. Reparto: 104 → Migración y publicación / DevOps; 105 → Gobernanza de
datos; 106 → Calidad de código / pipeline; 107 → Validación / integridad; 108 →
Accesibilidad y usabilidad. Categorías nuevas: ninguna. Reclasificaciones: ninguna. N por
categoría: "Migración y publicación / DevOps" 10→11, "Gobernanza de datos" 1→2, "Calidad
de código / pipeline" 3→4, "Validación / integridad" 4→5, "Accesibilidad y usabilidad"
4→5. La categoría líder queda en 16% (17/108), bajo el umbral de subdivisión. Sesión de
deuda heredada y de norma: ordenación, gobernanza y entorno reproducible; "Gobernanza de
datos" recibe su segunda entrada y deja de estar en revisión de absorción; "Accesibilidad
y usabilidad" sigue creciendo con el criterio 1.4.1. Tabla temática reverificada: suma
108, cuadra con el cronológico.

**Delta v33 (108 → 111).** Entradas nuevas de la sesión 33: 109 a 111. Foco: Directorio
de SLEP actualizado, decisión de granularidad en Markdown, ordenación del repositorio
hasta el bloque 5 y recolección de la Categoría 2026 de Costa Central. Reparto: 109 →
Datos y normalización; 110 → Documentación de proyecto; 111 → Migración y publicación /
DevOps. Categorías nuevas: ninguna. Reclasificaciones: ninguna. N por categoría: "Datos y
normalización" 6→7, "Documentación de proyecto" 12→13, "Migración y publicación / DevOps"
11→12. La categoría líder queda en 15% (17/111), bajo el umbral de subdivisión. Sesión de
mantenimiento: insumo actualizado, documento legible en git y estructura conforme; el
producto no cambió y la publicación de 2026 queda para un encargo propio. Tabla temática
reverificada: suma 111, cuadra con el cronológico.

**Delta v34 (111 → 116).** Entradas nuevas de la sesión 34: 112 a 116. Foco: Categoría
2026 de Costa Central publicada con año vigente por territorio, pestaña Alertas,
presentación de resultados 2026 de la Región de Valparaíso y nombres canónicos en el
motor. Reparto: 112 → Pipeline R; 113 → Gobernanza de datos; 114 → Diseño UI — Motor
base y diseño; 115 → Documentación de proyecto; 116 → Datos y normalización. Categorías
nuevas: ninguna. Reclasificaciones: ninguna. N por categoría: "Pipeline R" 6→7,
"Gobernanza de datos" 2→3, "Diseño UI — Motor base y diseño" 17→18, "Documentación de
proyecto" 13→14, "Datos y normalización" 7→8. La categoría líder queda en 16% (18/116),
bajo el umbral de subdivisión. Sesión de producto: tres encargos publicados en el motor y
un entregable para presentar; "Pipeline R" y "Gobernanza de datos" vuelven a crecer con la
vigencia por territorio y los primeros insumos 2026 autorizados. Tabla temática
reverificada: suma 116, cuadra con el cronológico.

**Delta v35 (116 → 119).** Entradas nuevas de la sesión 35: 117 a 119. Foco: Pulido del
motor, ruta de cobertura vacía probada y vista de trayectorias de los Servicios Locales.
Reparto: 117 → Diseño UI — Motor base y diseño; 118 → Pipeline R; 119 → Diseño UI — Motor
base y diseño. Categorías nuevas: ninguna. Reclasificaciones: ninguna. N por categoría:
"Diseño UI — Motor base y diseño" 18→20, "Pipeline R" 7→8. La categoría líder queda en 17%
(20/119), bajo el umbral de subdivisión. Sesión de producto con dos encargos publicados;
"Diseño UI — Motor base y diseño" crece con el pulido y la vista nueva, y "Pipeline R" con
la ruta de la base nacional ya probada. Tabla temática reverificada: suma 119, cuadra con
el cronológico.

**Delta v36 (119 → 127).** Entradas nuevas de la sesión 36: 120 a 127. Foco: SLEP 2027 con
la regla D-C1, etiquetas en lista cerrada, pestaña Avances y alertas con el diseño común y
Categoría 2026 en los ocho SLEP de la región. Reparto: 120 → Datos y normalización; 121 →
Datos y normalización; 122 → Validación / integridad; 123 → Documentación de proyecto; 124
→ Diseño UI — Motor base y diseño; 125 → Diseño UI — Motor base y diseño; 126 → Datos y
normalización; 127 → Pipeline R. Categorías nuevas: ninguna. Reclasificaciones: ninguna. N
por categoría: "Datos y normalización" 8→11, "Validación / integridad" 5→6, "Documentación
de proyecto" 14→15, "Diseño UI — Motor base y diseño" 20→22, "Pipeline R" 8→9. La
categoría líder queda en 17% (22/127), bajo el umbral de subdivisión. Sesión de producto
con siete encargos; "Datos y normalización" y "Diseño UI — Motor base y diseño" crecen con
los SLEP 2027, la recopilación del portal y la pestaña rediseñada. Tabla temática
reverificada: suma 127, cuadra con el cronológico.

**Delta v37 (127 → 140).** Entradas nuevas de la sesión 37: 128 a 140. Foco: Categoría
2026 de todo el país, metodología oficial, criterios de avances y alertas afinados y
categorías en franjas con peldaños. Reparto: 128 → Datos y normalización; 129 → Datos y
normalización; 130 → Documentación de proyecto; 131 → Documentación de proyecto; 132 →
Diseño UI — Motor base y diseño; 133 → Datos y normalización; 134 → Gobernanza de datos;
135 → Pipeline R; 136 → Datos y normalización; 137 → Diseño UI — Motor base y diseño; 138
→ Accesibilidad y usabilidad; 139 → Diseño UI — Motor base y diseño; 140 → Documentación
de proyecto. Categorías nuevas: ninguna. Reclasificaciones: ninguna. N por categoría:
"Datos y normalización" 11→15, "Documentación de proyecto" 15→18, "Diseño UI — Motor base
y diseño" 22→25, "Gobernanza de datos" 3→4, "Pipeline R" 9→10, "Accesibilidad y
usabilidad" 5→6. La categoría líder queda en 18% (25/140), bajo el umbral de subdivisión.
Sesión de producto con siete encargos. «Datos y normalización» es la que más crece, por
la base nacional, las postergaciones, el Medio-Bajo provisorio y los nombres;
«Documentación de proyecto» suma la metodología canónica. Tabla temática reverificada:
suma 140, cuadra con el cronológico.

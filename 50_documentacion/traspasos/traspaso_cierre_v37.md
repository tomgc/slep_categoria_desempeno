# Traspaso de cierre: slep_categoria_desempeno v37

## 1. Identificación

- **Proyecto:** slep_categoria_desempeno
- **Versión:** v37
- **Fecha:** 2026-12-31
- **Sesión:** 37, CONTINUATION, en la estación Windows, del 2026-12-29 al 2026-12-31. Foco: llevar la Categoría 2026 a todo el país con las bases nacionales, alinear el motor con la metodología oficial y con los otros productos SIMCE, y cambiar la forma en que se muestran las categorías.
- **Entorno:** chat con las carpetas de los repositorios y del kit conectadas por el puente (mediciones, redacción, evaluación y depósito de archivos) + contenedor Linux del chat (R 4.3.3, Chrome sin interfaz y, desde el 2026-12-31, el motor de Safari, WebKit 26.6) para simular encargos y probar pantallas + el ejecutor de encargos, lanzado con herdr en modo automático de permisos (siete encargos y varios mensajes cortos). El contexto del chat se compactó más de una vez.
- **Normativos usados:** `POLITICA_PROYECTO.md` con encabezado `> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y`; `SETTINGS_Y_PROMPTS_OPERACIONALES.md` con encabezado `> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo` (kit, leídos el 2026-12-31; las copias de `activa/` son iguales, fuente: `md5sum`). Los siete encargos corrieron con el protocolo v1.21.
- **Archivos principales modificados:** `10_utils/10_configuracion.R`, `10_utils/10_categoria.R`, `10_utils/10_alertas.R`, `10_utils/10_nombres_canonico.R` y `10_utils/10_reglas_nombres.yml` (nuevos, copia del kit), `30_procesamiento/30_construir_auxiliares.R`, `31_leer_normalizar.R`, `33_app.jsx`, `33_generar_html.R`, `33_motor_template.html`, `34_exportar_contrato_categoria.R`, `35_generar_trayectorias.R`, `35_trayectorias_template.html`, `20_insumos/cdb_2026.xlsx` y `cdm_2026.xlsx` (bases nacionales), `20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv` (nuevo), `docs/index.html`, `docs/trayectorias.html`, `README.md`, cinco pruebas nuevas en `tests/`, once decisiones nuevas en `50_documentacion/activa/decisiones/`, y en `activa/` la metodología canónica, el corpus de evidencia y el contrato v2.

## 2. Resumen ejecutivo

La sesión corrió siete encargos autónomos y todos cumplieron su meta. Las bases nacionales 2026 reemplazaron a las planillas de Costa Central y a las fichas del portal, después de dos cotejos sin diferencias, y 2026 es hoy el año vigente en todo el país (#22). Cinco comunas que postergaron su traspaso salieron de cuatro SLEP con un archivo común a los tres productos SIMCE (#34), y los tres sitios se publicaron con el mismo catálogo. La lectura de la metodología de la Agencia dejó un documento canónico con quince reglas de texto y corrigió varias cosas: la comparación con la región y el país cuenta todas las dependencias, el Medio-Bajo provisorio ya no se lee como evaluación, y una frase legal vencida salió del motor (#28, #36). Los criterios de avances y alertas se afinaron: todo establecimiento en Insuficiente está en prioridad crítica, y quien nunca ha superado Medio-Bajo está en seguimiento (#38, #40). Los nombres de los establecimientos salen de la función común del kit (#39). Por comentarios negativos de los usuarios, las categorías se muestran ahora como franjas en peldaños, con colores que se distinguen mejor (#42), y un defecto de esa forma en Safari se corrigió el mismo día (#43). Todo quedó publicado en `d57ef8b` (previo al commit de cierre), y la página servida es igual a `docs/index.html` (fuente: descarga del sitio y `md5sum`, 2026-12-31).

## 3. Estado al cierre

**Funciona:** el motor y la vista de trayectorias, con 2026 en todo el país, 45 SLEP y 2.992 establecimientos en el catálogo. Las doce pruebas pasan en la estación Windows sobre el código publicado (fuente: reporte de la consola del 2026-12-31). Con el motor de Safari, las trayectorias de «Avances y alertas» (los dos niveles) y de «Por territorio» (Básica) de las 16 regiones quedan en su columna, 8.918 medidas en cada uno de tres anchos de pantalla (fuente: medición en el contenedor, 2026-12-31). El censo de estructura da 0 desvíos (fuente: `95_censar_estructura.R` sobre `d57ef8b`). `main` en `d57ef8b` (previo al commit de cierre), igual a `origin/main`.

**No funciona o está pendiente:** el motor muestra la Categoría 2026 con el directorio y la matrícula de 2025, así que 358 establecimientos que ya son de Servicios Locales aparecen como municipales en el filtro de dependencia (#41). En un teléfono, el selector de año de la vista de trayectorias se sale de la pantalla (#44). En «Comparar territorios», los filtros quedan pegados al recuadro vacío (#45). El kit cambió la función de nombres después de que este proyecto la copiara (#46). La I10 sigue con el bloque 6 pendiente (#16); no bloquea el cierre (D-52).

**Delta respecto a v36:** se cierran #22, #25, #28, #29, #30, #31 y #32, y #12 en este repositorio. Se abren y se cierran #34 a #40, #42 y #43. Quedan abiertos los nuevos #41, #44, #45 y #46. Hay 47 commits entre `83f116c` y `d57ef8b` (fuente: `git log --oneline 83f116c..HEAD | wc -l`, 2026-12-31).

## 4. Registro detallado de cambios

### 4.1 Base nacional 2026 (#22; encargo `20261229_base_nacional_y_postergaciones`)

- **Archivos:** `20_insumos/cdb_2026.xlsx`, `20_insumos/cdm_2026.xlsx`, `10_utils/10_configuracion.R`, `10_utils/10_categoria.R`, `30_procesamiento/31_leer_normalizar.R`, `tests/test_base_nacional_2026.R` (nuevo), `tests/test_cobertura_parcial.R` (antes `test_cobertura_vacia.R`), `docs/`, `20261229_decision_base_nacional_2026.md`.
- **Categoría:** Datos y normalización.
- **Qué y por qué:** las bases de la Agencia son la única fuente de 2026. Las fichas del portal pasan a `_archivo/20261229/20_insumos/` como contraste. Los archivos de la DEP no entran al pipeline, lo que reemplaza D-S34-5.
- **Verificación:** 0 diferencias en los cotejos con la DEP (174 filas) y con las fichas (1.080 filas); 10.460 filas publicadas iguales a las bases (fuente: `test_base_nacional_2026.R` y `50_evaluacion.md`).
- **Commits:** `4fe87ad`, `cdc93e1`, `b3476d3`, `da313c3`; evaluación `eac3783`.

### 4.2 Postergaciones de traspaso y año en curso (#34, #35 y #29)

- **Archivos:** `20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv`, `30_procesamiento/30_construir_auxiliares.R` (`MES_CORTE_DIRECTORIO`, `ANIO_EN_CURSO`), `tests/test_postergaciones.R` (nuevo), `20261229_decision_postergaciones_traspaso.md`, `20261230_decision_anio_en_curso_2027.md`.
- **Categoría:** Datos y normalización.
- **Qué y por qué:** Mejillones, Sierra Gorda, Rengo, Ñuñoa y Peñaflor siguen municipales, y la planilla de la Dirección de Educación Pública todavía las trae en 2027. La planilla no se corrige: el archivo aparte dice la comuna, el año, la norma y la fuente, y el paso 30 avisa cuando deja de hacer falta. `ANIO_EN_CURSO` pasa a 2027 y el catálogo llega hasta ese año.
- **Verificación:** 65 establecimientos fuera de los SLEP y dentro del referente; los tres productos dan `2992 07719a36f9949145de8631d4b5ddd2dd`; cinco casos simulados, con el directorio 2027 incluido (fuente: `test_postergaciones.R`).
- **Commits:** en el mismo encargo, `d0ea765` (año corregido 2035-1), `f987a9c` (año en curso) y `204f062` (publicación conjunta).

### 4.3 Metodología canónica y corpus de evidencia

- **Archivos:** `activa/50_metodologia_categoria_desempeno.md` (reglas de texto MT-01 a MT-15), `activa/50_corpus_evidencia_categoria_desempeno.md`.
- **Categoría:** Documentación de proyecto.
- **Qué y por qué:** el titular pidió revisar la metodología antes de aprobar la referencia regional. El documento reemplaza a la investigación previa, que hoy se llama `andamios/20260701_investigacion_previa_categoria.md`.
- **Verificación:** textos del motor contrastados con las reglas (sección 11 del documento).
- **Commits:** `acc2de1`.

### 4.4 Comparación con la región y el país, y resúmenes (#28; encargo `20261230_comparacion_y_resumenes`)

- **Archivos:** `30_procesamiento/33_app.jsx`, `33_generar_html.R`, `33_motor_template.html`, `tests/test_resumenes.R` (nuevo), `20261230_decision_comparacion_todas_dependencias.md`, `20261230_decision_resumenes_y_presentacion.md`.
- **Categoría:** Diseño UI, motor base y diseño.
- **Qué y por qué:** la categoría ya descuenta el contexto, así que la comparación cuenta por defecto todas las dependencias, con un filtro a la vista. «Por territorio» lleva un resumen como el de «Avances y alertas». El texto que daba por vigente la consecuencia legal de cuatro Insuficiente seguidos se corrigió con la Resolución Exenta 2089.
- **Verificación:** cada cifra de los dos resúmenes contrastada con un conteo aparte en R (fuente: `test_resumenes.R`).
- **Commits:** `399a2de`, `381df72`, `632de6b`.

### 4.5 Medio-Bajo provisorio (#36; encargo `20261230_medio_bajo_provisorio`)

- **Archivos:** `10_utils/10_alertas.R`, `10_utils/10_categoria.R`, `30_procesamiento/33_app.jsx`, `34_exportar_contrato_categoria.R` (columna `provisorio`, contrato v2.1), `tests/test_provisorios.R` (nuevo), `20261230_decision_medio_bajo_provisorio.md`.
- **Categoría:** Datos y normalización.
- **Qué y por qué:** los establecimientos nuevos llegan con esa etiqueta sin tener mediciones. Se sigue contando en Medio-Bajo, se señala en cada establecimiento y ningún avance ni alerta se apoya en ella.
- **Verificación:** 272 filas iguales a las bases, 21 de 2026 (fuente: `test_provisorios.R`).
- **Commits:** `dec830b`, `0fc2179`, `f5dba52`, `c42f106`, `776d557`.

### 4.6 Ninguna referencia a las herramientas de producción (#37)

- **Archivos:** imágenes y documentos de `activa/`, `andamios/` y presentaciones; `20261230_decision_sin_referencias_a_herramientas.md`.
- **Categoría:** Gobernanza de datos.
- **Qué y por qué:** instrucción del titular. Se limpiaron los metadatos de las imágenes y los textos vigentes. Los expedientes, los traspasos archivados y la historia de git los lleva el kit (PK-82).
- **Verificación:** 0 imágenes con metadatos de procedencia (fuente: búsqueda sobre los PNG versionados, 2026-12-31).
- **Commits:** `48bb06e`.

### 4.7 Criterios de avances y alertas (#38 y #40; encargos `20261230_criterios_y_nombres` y `20261230_nunca_supero_medio_bajo`)

- **Archivos:** `10_utils/10_alertas.R`, `30_procesamiento/33_app.jsx`, `tests/test_alertas.R`, `20261230_decision_criterios_avances_y_alertas.md`.
- **Categoría:** Pipeline R.
- **Qué y por qué:** el titular vio que un establecimiento que cayó a Insuficiente tenía la misma prioridad que otro que bajó de Alto a Medio-Bajo. Insuficiente es siempre prioridad crítica; «Alcanzó su mejor categoría» es un avance nuevo; «Nunca ha superado Medio-Bajo» es una alerta de seguimiento, porque ese grupo cae más a Insuficiente.
- **Verificación:** 53 casos de reglas y 12 de prioridad; 341 establecimientos y niveles en Insuficiente, todos en prioridad crítica (fuente: `test_alertas.R`).
- **Commits:** `cdd88ed`, `bc6ea46`, `180060b`, `6c97bff`, `75ad814`, `c933ff1`, `7834212`, `f566d6f`.

### 4.8 Nombres de establecimientos (#39)

- **Archivos:** `10_utils/10_nombres_canonico.R`, `10_utils/10_reglas_nombres.yml`, `30_procesamiento/30_construir_auxiliares.R`, `tests/test_nombres.R` (nuevo), `20261230_decision_nombres_establecimientos.md`.
- **Categoría:** Datos y normalización.
- **Qué y por qué:** el titular pidió los nombres como en la ficha de establecimiento. Se usa la función común del kit, que nació de ella, con los 73 nombres que fijó el equipo.
- **Verificación:** 10.945 nombres publicados iguales a los de la función (fuente: `test_nombres.R`).
- **Commits:** en el encargo `20261230_criterios_y_nombres`.

### 4.9 Separadores y palabras completas (#31; encargo `20261230_separadores`)

- **Archivos:** `30_procesamiento/33_app.jsx`, `33_motor_template.html`, `tests/test_resumenes.R`, `20261230_decision_separadores_y_palabras_completas.md`.
- **Categoría:** Diseño UI, motor base y diseño.
- **Qué y por qué:** los puntos medios y las rayas largas que quedaban pasan a comas, paréntesis o dos puntos.
- **Verificación:** 0 en el código y en los datos, con una prueba que lo vigila.
- **Commits:** `5fa5562`, `1d93243`, `1b58c4a`, `f34b9dd`.

### 4.10 Franjas en peldaños y colores nuevos (#42; encargo `20261230_franjas_en_peldanos`)

- **Archivos:** `30_procesamiento/33_app.jsx` (`Trayectoria`, `CategoriasLeyenda`), `33_generar_html.R` (`CAT_COLORS`), los dos templates, `tests/test_resumenes.R` (parte 8), `20261230_decision_franjas_en_peldanos.md`.
- **Categoría:** Accesibilidad y usabilidad.
- **Qué y por qué:** los usuarios criticaron los tamaños y los colores, y la medición les dio la razón: Insuficiente era la marca más chica, y su rojo se confundía con el naranjo de Medio-Bajo. Cada año es ahora una franja en el peldaño de su categoría. Reemplaza la segunda señal por altura y la paleta de septiembre.
- **Verificación:** 6.854 franjas comparadas con las bases y medidas en pantalla; ningún dato cambió (fuente: `test_resumenes.R` y `50_evaluacion.md`).
- **Commits:** `26a5d7d`, `397aa94`, `3d641ba`, `8fda1ee`.

### 4.11 La franja de 2026 en Safari (#43)

- **Archivos:** `30_procesamiento/33_motor_template.html` (`.traj-year`, `.alertas-tabla .traj-caja`), `tests/test_resumenes.R`.
- **Categoría:** Diseño UI, motor base y diseño.
- **Qué y por qué:** en la tabla de «Avances y alertas», Safari calculaba la celda con las franjas encogidas y 2026 quedaba fuera de su columna.
- **Verificación:** la prueba nueva rechaza el defecto; página publicada medida con el motor de Safari en las 16 regiones.
- **Commits:** `3ab5120`, `beafd53`, `d57ef8b` (con los documentos del repaso).

### 4.12 Coordinación con los otros productos SIMCE

- **Archivos:** `andamios/20261230_coordinacion_productos_simce.md`; notas en `andamios/20261218_diseno_avances_y_alertas.md` y `andamios/20261217_linea_editorial_alertas.md`.
- **Categoría:** Documentación de proyecto.
- **Qué y por qué:** el titular no quiere llevar mensajes entre chats. Las tres sesiones leen y escriben un tablero común en el Project, y cada decisión queda en los repositorios.
- **Verificación:** los tres productos publicados con el mismo catálogo (fuente: tablero, D-C4).

## 5. Backlog acumulativo

Entradas nuevas de la sesión 37 en `50_documentacion/activa/backlog_acumulativo.md`, con numeración provisional 128 a 140 (la fija el ejecutor).

## 6. Bugs de la sesión

- **Cinco comunas postergadas mostradas con traspaso 2027.** Síntoma: 65 establecimientos municipales dentro de cuatro SLEP. Causa: la planilla oficial no recogía la postergación. Solución: archivo común de postergaciones y paso 30 (`4fe87ad`). Patrón: un insumo oficial puede ir atrás de la norma; se corrige en un archivo aparte, con su fuente y su aviso de vencimiento. Estado: resuelto.
- **La prueba dejaba un CSV en Descargas en cada corrida.** Causa: apretaba el botón de descarga en un navegador real. Solución: lee el contenido sin descargarlo (`3dcc576`). Patrón: una prueba de interfaz no usa acciones que escriben fuera de su carpeta temporal. Estado: resuelto.
- **La franja de 2026 fuera de su columna en Safari.** Ver 4.11. Patrón: un ancho máximo en porcentaje dentro de una celda no se calcula igual en todos los navegadores; en la tabla, el ancho de la franja es fijo. Estado: resuelto.

## 7. Aprendizajes y restricciones

1. **Un cambio de presentación se mira con los dos motores de navegador.** Chrome y Edge comparten motor; Safari no. La prueba del proyecto usa solo los primeros (4.11).
2. **Se mira también en anchos intermedios.** En unos 1.000 píxeles la tarjeta cortaba la franja del año vigente (4.10).
3. **Una prueba de presentación mide posiciones en pantalla,** no el orden del código.
4. **Una recomendación metodológica parte de la fuente del indicador.** La primera propuesta de #28 comparaba solo con públicos y repetía un ajuste que la categoría ya hace.
5. **Al reemplazar una regla se busca también en las instrucciones locales,** que git ignora (#16).
6. **Una imagen se limpia al copiarla al repositorio,** venga de donde venga: la entrega le vuelve a poner metadatos.
7. **Antes de pedir un cambio a otro producto se lee el tablero,** y no solo su repositorio.

## 8. Decisiones de diseño

Cada una tiene su archivo en `50_documentacion/activa/decisiones/`:

- `20261229_decision_base_nacional_2026.md`: una sola fuente para 2026; reemplaza D-S34-5 y la cobertura parcial.
- `20261229_decision_postergaciones_traspaso.md`: archivo aparte, la planilla no se toca.
- `20261230_decision_anio_en_curso_2027.md`: catálogo hasta el año en curso.
- `20261230_decision_comparacion_todas_dependencias.md`: descartada la comparación solo con públicos.
- `20261230_decision_resumenes_y_presentacion.md`: resumen en las dos pestañas.
- `20261230_decision_medio_bajo_provisorio.md`: se cuenta, se señala y no se usa como evaluación.
- `20261230_decision_sin_referencias_a_herramientas.md`: regla para todo archivo y metadato.
- `20261230_decision_criterios_avances_y_alertas.md`: Insuficiente siempre en prioridad crítica.
- `20261230_decision_nombres_establecimientos.md`: función común del kit.
- `20261230_decision_separadores_y_palabras_completas.md`: sin puntos medios ni rayas largas.
- `20261230_decision_franjas_en_peldanos.md`: descartadas los puntos con línea, las franjas en una fila, la escala de un solo color y la leyenda en un panel lateral.

## 9. Constantes y parámetros

| Constante | Valor anterior | Valor nuevo | Archivo | Motivo |
|---|---|---|---|---|
| `ANIO_VIGENTE_NACIONAL` | `2019L` | `2026L` | `10_utils/10_configuracion.R` | base nacional (4.1) |
| `COBERTURA_PARCIAL` | ocho SLEP con 2026 | `list()` | `10_utils/10_configuracion.R` | base nacional (4.1) |
| `ANIO_EN_CURSO` | `2026L` | `2027L` | `30_procesamiento/30_construir_auxiliares.R` | decisión común a los tres productos (4.2) |
| `MES_CORTE_DIRECTORIO` | (no existía) | `4L` | `30_procesamiento/30_construir_auxiliares.R` | traspasos de julio con el directorio 2027 (4.2) |
| `CAT_COLORS` | paleta de septiembre | `#8E1B3F`, `#CC6B2C`, `#4A90C8`, `#0B3F6E`, de Insuficiente a Alto | `30_procesamiento/33_generar_html.R` | colores que se distinguen mejor (4.10) |

Sin cambio: `ANIO_ALERTAS_DESDE <- 2026L` y `ANIO_DATOS_VIGENTE <- 2025L` (#41).

## 10. Arquitectura de archivos

Escáner regenerado en este cierre. Cambios de estructura: las dos piezas de nombres en `10_utils/`; el archivo de postergaciones en `20_insumos/auxiliares/`; las fichas del portal en `_archivo/20261229/20_insumos/`; cinco pruebas nuevas; once decisiones, la metodología, el corpus y el contrato v2 en `activa/`; siete expedientes de encargos; las maquetas aprobadas en `andamios/`; una fila nueva en `50_excepciones_estructura.md` para la tabla que dejó el kit en `50_documentacion/decisiones/`.

## 11. Pendientes y ruta sugerida

### Inventario

| # | Descripción | Tipo | Impacto | Dependencias | Complejidad | Precauciones y enfoque | Criterio de éxito sugerido |
|---|---|---|---|---|---|---|---|
| 41 | El motor muestra la Categoría 2026 con el directorio y la matrícula de 2025: 358 establecimientos (409 filas) de Servicios Locales que recibieron sus comunas en enero de 2026 aparecen como municipales | deuda técnica, datos | medio: cambia el filtro de dependencia, no la comparación por defecto | el directorio y la matrícula 2026 están en `_canonico`, en la raíz de datos; esa carpeta hay que conectarla o medirla desde la consola | media | medir el efecto antes de proponer; cambiar los dos juntos; los tres productos comparten el catálogo, así que se anota en el tablero antes de decidir | medición de lo que cambia presentada al titular; con su decisión, 0 establecimientos de un Servicio Local vigente en 2026 mostrados como municipales, y el catálogo igual en los tres |
| 44 | En un teléfono, el selector de año de la vista de trayectorias se sale de la pantalla | bug, visual | medio | ninguna | baja | la página mide 489 píxeles en una pantalla de 390, y la principal, 398; probar en los dos motores de navegador | ninguna de las dos páginas se desplaza hacia el lado a 390 píxeles |
| 45 | En «Comparar territorios», los filtros de dependencia quedan pegados al recuadro vacío | mejora visual | bajo | ninguna | baja | junto con #44 | la misma separación que las otras secciones |
| 46 | Traer la versión nueva de la función común de nombres (PK-81 del kit) | datos | bajo | ninguna | baja | copiar las dos piezas desde `compartido/datos/` del kit; cambian 153 nombres y ninguna cifra; junto con #44 | copias iguales a las del kit y las doce pruebas en verde |
| 33 | Iniciativa de productos hermanos y datos canónicos: decisión de diseño escrita | gobernanza, BIBLIOTECA | medio | sesión del kit (PK-21) | media | `andamios/20261217_iniciativa_alineamiento_y_datos_canonicos.md` | decisión aprobada por el titular |
| 16 | Bloque 6 de la ordenación (D-S33-8) | deuda técnica | medio | ninguna conocida: el inventario corrió en el contenedor (22 desvíos propios: 16 de reglas contradictorias y 6 por revisar) | media | incluye versionar `CLAUDE.md`, que `.gitignore` ignora en su línea 132 aunque la política pide versionarlo; el repositorio es público, así que se revisa su contenido antes | I10 `PASA - exigible: si` |
| 17 | `bash` del inventario y de la I10 en Windows | deuda del kit, BIBLIOTECA | medio | kit | baja | no pivotar desde este repositorio | el inventario corre en la estación Windows |
| 26 | Reglas de encargos al kit, de la sesión 36 | deuda del kit, BIBLIOTECA | bajo | kit | media | comprobar primero cuáles resolvió ya el protocolo v1.21 | cada una resuelta o descartada en el kit |
| 6 | Volver a clonar el repositorio en la máquina con macOS (historia reescrita) | manual del titular | bajo | acceso a esa máquina | baja | respaldar antes su `CLAUDE.md` local | la copia de esa máquina en `origin/main` |
| 9 | Productos hermanos: medir `--fg-3` y `--border-2` | observación externa | fuera de este repositorio | sesiones de esos repositorios | baja | sin cambio | medido allá |
| 11 | PAT-14 al catálogo | gobernanza, BIBLIOTECA | bajo | kit | baja | sin cambio | entrada vigente o descartada |
| 47 | Ruta vieja en el bloque generado del `README.md`: cita `gobernanza/portabilidad_os/protocolo_portabilidad_cross_os.md`, que el kit movió a `gobernanza/protocolo_portabilidad_cross_os.md` | deuda del kit | bajo | kit | baja | el bloque no se edita a mano | el bloque regenerado cita la ruta vigente |

Cerrados en la sesión: #12 (en este repositorio), #22, #25, #28 a #32, #34 a #40, #42 y #43. El detalle de cada uno está en `andamios/20261229_pendientes_sesion37.md`.

### Evaluación de deuda técnica

Zonas frágiles: el bloque transpilado del template, que se rehace al cambiar `33_app.jsx`; la prueba de presentación, que no usa el motor de Safari; el directorio y la matrícula un año atrás de la categoría (#41); y las copias de piezas comunes, que quedan atrás cuando el kit cambia (#46). Oportunidad: leer el directorio y los nombres desde el espacio común de bases.

### Auditoría de cierre (POLITICA 5.6, preguntas de cierre)

- 2. ¿El pipeline corre de cero sin intervención manual? → Sí: pasos 30, 31, 32, 33 y 35 con código 0 en Windows (fuente: reporte de la consola del 2026-12-31).
- 6. ¿Salidas reproducibles e idempotentes? → Sí: los diez bloques de datos regenerados son iguales a los publicados (fuente: el mismo reporte).
- 8. ¿Nombres sin tildes, ñ ni espacios? → Sí; el último que no cumplía se renombró en `d57ef8b`.
- 10. ¿Versionado conforme? → No: bloque 6 pendiente (#16).

### Compuerta de dudas

| supuesto | predicado | medicion | destino |
|---|---|---|---|
| Usar el directorio y la matrícula de 2025 con la categoría 2026 solo afecta el filtro de dependencia | con el directorio 2026, el catálogo de cada SLEP y la comparación por defecto no cambian | correr los pasos 30 a 33 en una copia con las bases 2026 de `_canonico` y comparar los bloques de datos | **registrada** (#41) |
| Calbuco (38 establecimientos) y Requínoa (10) traspasan en 2027, porque no hay resolución de su apelación | no existe una resolución que acoja la apelación de alguna de las dos | búsqueda en la prensa y en la Biblioteca del Congreso al abrir | **registrada** (tablero común) |
| Lo medido con el motor de Safari en Linux es lo que muestra un iPhone o un Mac reales | en un equipo real, la franja de 2026 queda en su columna y su texto debajo de ella | mirar «Avances y alertas» en un iPhone cuando haya uno a mano | **registrada** (sin pedirlo al titular) |
| Los 70 avisos de codificación de `suitedoc` no afectan a otros proyectos (heredada) | `generar_suite()` con `options(warn = 1)` da 0 avisos | corrida en `herramientas_dev` | **registrada** (alcance del kit) |

Resueltas en la sesión: los cuatro cotejos de 2026 (0 diferencias); el efecto del directorio 2027 en los traspasos de julio (cinco casos simulados); el arreglo de Safari fuera de Costa Central (16 regiones), y si los otros dos productos tienen el mismo defecto (no lo tienen).

### Ruta sugerida

1. #41: medir en una copia lo que cambia con el directorio y la matrícula de 2026, y llevar la decisión al titular. Criterio: la medición por SLEP, dependencia y nivel, con el catálogo de los tres productos sin cambio.
2. #44, #45 y #46 en un solo encargo corto, que puede correr mientras se decide #41. Criterio: ninguna página se desplaza hacia el lado a 390 píxeles en los dos motores de navegador, copias iguales a las del kit y las doce pruebas en verde.
3. #16, para cerrar la ordenación del repositorio. Criterio: I10 exigible y en verde.
4. Conviene diferir a sesiones del kit: #11, #17, #26, #33 y #47.

## 12. Instrucciones específicas para la próxima sesión

- ✅ PRIMER PUNTO AL ABRIR: leer el tablero común de los productos SIMCE y completar lo que haya cambiado.
- ⚠️ NO corregir la planilla de la Dirección de Educación Pública: las diferencias van en el archivo de postergaciones.
- ⚠️ NO cambiar cifras de ningún año sin mostrar antes la diferencia al titular.
- ⚠️ NO dejar referencias a las herramientas con que se produjo algo, tampoco en los metadatos de una imagen.
- ⚠️ NO sugerir consultas ni pedidos a la Agencia de Calidad.
- ⚠️ NO nombrar un establecimiento que no salga de la salida de un script.
- ⚠️ NO dar un comando de terminal para abrir el ejecutor de encargos: el titular lo lanza con herdr.
- ⚠️ NO usar en los textos del producto «peor situación», mayúsculas sostenidas, puntos medios ni rayas largas; los porcentajes van sin espacio («24,5%»).
- ⚠️ NO dar por buena una pantalla sin medirla en los dos motores de navegador y en anchos de teléfono, intermedios y de escritorio.
- ✅ ANTES de redactar un texto sobre la categoría, leer `activa/50_metodologia_categoria_desempeno.md` (MT-01 a MT-15).
- ✅ ANTES de redactar un encargo, simularlo completo y recalcular todo esperado heredado.
- ✅ Cuando el ejecutor reporte un encargo, leer su log completo antes de responder y escribir la evaluación.
- ✅ Una cosa por turno: qué se envía y dónde, sin contraórdenes.
- 🔒 Cifras de 2016 a 2019 y de 2026 iguales a las bases de la Agencia.
- 🔒 Catálogo de los tres productos: `2992 07719a36f9949145de8631d4b5ddd2dd`.
- 🔒 Todo establecimiento en Insuficiente está en prioridad crítica.
- 🔒 Franjas en peldaños, sus cuatro colores y el lugar de la leyenda: un cambio de forma necesita el visto bueno del titular.
- 🔒 Básica y Media nunca se juntan en un porcentaje ni en una distribución.

## 13. Fragmentos de código de referencia

La franja de cada año, con ancho propio y sin tope en la tabla, que es lo que hace que se vea igual en Safari y en Chrome (`30_procesamiento/33_motor_template.html`):

```css
.traj-year { width: 34px; flex: 0 1 auto; min-width: 0; }
.traj-year.is-vigente { width: 44px; }
.alertas-tabla .traj-caja { max-width: none; }
.alertas-tabla .traj-year { flex-shrink: 0; }
```

Los patrones estables viven en `33_app.jsx`, `10_utils/10_alertas.R`, `10_utils/10_categoria.R` y en las decisiones de `50_documentacion/activa/decisiones/`.

## 14. Síntesis para la apertura

- **Dónde quedó:** el motor publicado trae la Categoría 2026 de todo el país desde las bases de la Agencia, con criterios de avances y alertas afinados, nombres bien escritos y una forma nueva de mostrar las categorías, que se ve bien también en Safari. Los tres productos SIMCE están publicados con el mismo catálogo. `origin/main` estaba en `d57ef8b` antes del commit de cierre, sin nada por publicar.
- **Foco propuesto:** #41, el directorio y la matrícula de 2026. Criterio de éxito: medido en una copia, por SLEP, dependencia y nivel, qué cambia en el motor, con el catálogo de los tres productos igual, y la decisión presentada al titular.
- **Acciones al abrir:** 1) leer el tablero común de los productos SIMCE; 2) buscar si se resolvió la apelación de Calbuco y Requínoa; 3) medir #41; 4) preparar en un solo encargo #44, #45 y #46.
- **Contingencias:** si la raíz de datos no está conectada, entonces la medición de #41 va en un mensaje para la consola; si el catálogo cambia con el directorio 2026, entonces se detiene y se anota en el tablero antes de decidir; si se acogió la apelación de una de las dos comunas, entonces se suma al archivo común de postergaciones, con aviso en el tablero.
- **Insumos de la próxima sesión:**
  1. *Normativos* (no se adjuntan): `POLITICA_PROYECTO.md`, con encabezado `> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y`, y `SETTINGS_Y_PROMPTS_OPERACIONALES.md`, con encabezado `> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo`.
  2. *Opcionales:* `CLAUDE.md`, si habrá encargo.
  3. *Específicos:* `traspaso_cierre_v37.md`, `andamios/20261229_pendientes_sesion37.md`, `30_procesamiento/30_construir_auxiliares.R` y, para #44, `30_procesamiento/35_trayectorias_template.html`. Todos se leen del disco con la carpeta conectada. Conviene conectar también la raíz de datos, para #41.
- **Nota final obligatoria:** si algún archivo listado cambió entre sesiones, adjuntar la versión más actualizada al abrir y avisarlo debajo del mensaje de apertura.

## 15. Errores del asistente

Copia del registro `50_documentacion/andamios/20261229_errores_asistente_sesion37.md`, hecho en el momento de cada error; en el cierre solo se le pusieron las etiquetas del vocabulario controlado.

| momento | disparador | que_paso | regla_violada | causa_raiz | salvaguarda_presente | patron | gatillo_observable | intentos_previos | costo |
|---|---|---|---|---|---|---|---|---|---|
| Acuse de apertura y registro de pendientes, sesión 37 (2026-12-29) | asistente, al contar la dependencia de cada comuna para escribir la regla | se afirmó al titular, y se escribió en el archivo de pendientes, que con el directorio 2027 los tres SLEP con traspaso en julio «desaparecerían del motor»; el directorio 2025 ya trae como Servicio Local a los 150 establecimientos que traspasaron en julio de 2025, así que solo ocurriría si el de 2027 los trae todavía como municipales | marcador de fuente: una premisa sobre un insumo futuro es una hipótesis y se rotula como tal | se tomó la condición del mensaje del titular («los de julio todavía son municipales al 30 de abril») sin contrastarla con el caso ya ocurrido en el mismo directorio | userPreferences (marcador de fuente); SETTINGS §1.2.6 | PAT-01, cifra o premisa sin respaldo | afirmar-sin-leer: afirmación sobre un archivo que todavía no existe, con un precedente medible en el repositorio | 0 | una frase corregida en el archivo de pendientes; la regla del encargo cubre los dos casos |
| Borrador del encargo `20261229_base_nacional_y_postergaciones`, sesión 37 (2026-12-29) | revisor independiente, ronda 1 (CF-01 y CF-02) | la decisión que instala el encargo dejaba a los archivos de la DEP fuera del pipeline, y el contrato v2 sin el bloque de alertas, sin nombrar que D-S34-5 y el pendiente #25 decían lo contrario | una decisión que reemplaza a otra la cita y se informa al titular | se leyó el traspaso v36, que repite el pendiente, y no la decisión de origen en el v34 | protocolo de encargos §2.13.2 (tabla de decisiones) | PAT-01, cifra o premisa sin respaldo | afirmar-sin-leer: decisión nueva sobre una fuente de datos sin buscar las anteriores sobre la misma fuente | 0 | corregido antes de entregar; sin efecto en el repositorio |
| Borrador del encargo `20261229_base_nacional_y_postergaciones`, sesión 37 (2026-12-29) | revisor independiente, ronda 1 (CF-03, CF-04, TX-01, TX-02 y TEC-01) | tres textos quedaban falsos o viejos después del parche, el pendiente de publicar no se anotaba en ninguna tarea, y el verificador de lo publicado aceptaba una cifra 2026 alterada en una región | todo texto y verificación se prueba contra el resultado final, con un caso plantado por cada zona que declara cubrir | se buscaron los textos viejos por año y no por la condición que cambiaba, y el caso plantado del verificador cubría las cifras de antes y no las nuevas | revisión propia de los diffs | PAT-02, entregable con un defecto detectable antes de entregar | encargos-premisas: verificador con una zona «prevista» amplia sin un caso plantado dentro de ella | 0 | corregido antes de entregar; sin efecto en el repositorio |
| Mensaje común para `slep_idps` y `slep_simce_adecuado`, sesión 37 (2026-12-29) | asistente, al leer el encargo de `slep_idps` mientras corría (2026-12-30) | se propuso y se pidió que `slep_idps` copiara el archivo de postergaciones de este proyecto, cuando su sesión ya tenía escrito un encargo con su propio archivo (`correccion_traspaso_slep.csv`), con los mismos datos y otras columnas | antes de pedir un cambio en otro producto se comprueba qué tiene en marcha su sesión | se midió el repositorio de `slep_idps`, donde todavía no había nada, y no se consideró que su registro de errores ya nombraba «la preparación del encargo de traspasos» | nota `errores_idps_s37.md` del Project, leída el mismo día | PAT-01, cifra o premisa sin respaldo | afirmar-sin-leer: instrucción a una sesión hermana apoyada solo en el estado de su repositorio | 0 | un encargo de `slep_idps` que instaló su archivo y un cambio posterior de esa sesión para adoptar el común; sin efecto en las cifras (los dos catálogos dan `2992 07719a36f9949145de8631d4b5ddd2dd`) |
| Edición de los pendientes por el puente, sesión 37 (2026-12-30) | asistente, al ver la salida del comando | se escribió un script en `/tmp/e.py`, que ya existía y era de otra sesión: la escritura falló y corrió el script ajeno en este repositorio | un temporal lleva un nombre propio y su escritura se comprueba antes de usarlo | se supuso que la carpeta temporal del puente era de esta sesión, y los comandos no se encadenaron con `&&` | ninguna | PAT-03, temporal con nombre genérico en una carpeta compartida entre sesiones | comando-entorno: archivo temporal con nombre fijo en `/tmp` del puente | 0 | ninguno: el script ajeno se detuvo en su primera comprobación, antes de escribir (medido con `git status`) |
| Recomendación de la referencia regional (#28), sesión 37 (2026-12-30) | titular («busca la metodología de categorías de desempeño») | se recomendó comparar a los SLEP solo con establecimientos públicos, para comparar «iguales con iguales», sin leer la metodología ni la decisión `20260611_decision_sin_gse.md`: la categoría ya está ajustada por contexto y ese filtro lo repite | una recomendación metodológica se apoya en la fuente del dato y en las decisiones vigentes del proyecto | se razonó desde la función del SLEP y no desde lo que mide la categoría | decisión vigente en `activa/decisiones/` y nota metodológica del propio motor | PAT-01, cifra o premisa sin respaldo | afirmar-sin-leer: propuesta de un grupo de comparación sin citar la metodología del indicador | 0 | dos turnos; la maqueta se corrige antes del encargo |
| Texto de «Cómo usar esta lista» publicado con 2026 nacional, sesión 37 (2026-12-30) | asistente, al leer la página de la Agencia | se publicó para todo el país un texto sobre consecuencias legales que la Resolución Exenta 2089 (2026-12-09) dejó sin efecto para el historial 2016-2019 | al cambiar el año vigente se revisa la norma que citan los textos | se revisaron los textos por año y no por la norma que citan | ninguna | PAT-01, cifra o premisa sin respaldo | afirmar-sin-leer: texto normativo que se publica con un dato nuevo sin releer la norma | 0 | texto publicado por corregir en el próximo encargo |
| Confirmación del filtro de dependencias, sesión 37 (2026-12-30) | asistente, al contar los datos para la maqueta | se confirmó al titular un filtro con «las cuatro dependencias»; el motor tiene cinco: falta la Corporación de Administración Delegada, con 70 establecimientos categorizados en media y 1 en básica en 2026 | marcador de fuente: un conteo se mide antes de comunicarlo | se tomó la lista de la planilla 2026, que trae cuatro valores, y no la del motor | userPreferences (marcador de fuente) | PAT-01, cifra o premisa sin respaldo | cifras-datos: número de categorías de un campo dicho sin leer sus valores | 0 | corregido en la misma respuesta; la maqueta y la decisión traen las cinco |
| Regla MT-07 de la metodología canónica, sesión 37 (2026-12-30) | asistente, al leer `tests/test_base_nacional_2026.R` para escribir una prueba | se escribió como regla vigente que «Medio-Bajo provisorio» no se suma a Medio-Bajo, y se entregó una tabla de incumplimientos que no lo nombraba; el motor los suma desde el inicio (272 categorizaciones) | una regla que «obliga al motor» se contrasta con el código y las cifras antes de darla por cumplida | se revisaron los textos del motor, pero no cómo traduce las etiquetas | ninguna | PAT-01, cifra o premisa sin respaldo | afirmar-sin-leer: regla normativa escrita sin medir si el producto la cumple | 0 | corregido en el documento antes de su primer commit; queda como decisión del titular (#36) |
| Maqueta del filtro de dependencias y primer borrador de su encargo, sesión 37 (2026-12-30) | revisor independiente, ronda 1 (TX-01 a TX-03, PR-01, DOC-01 a DOC-03) | en una comuna o una región, el texto daba la cifra propia ya filtrada sin decirlo; con todas sus dependencias quitadas decía que ningún establecimiento tenía categoría; la segunda frase de «Todos» quedaba sin antecedente en 15 territorios; la prueba nueva pasaba con seis de siete defectos plantados; y tres documentos seguían contradiciendo la metodología | un texto que cambia con un filtro se lee en cada tipo de territorio, y una prueba se calibra con un defecto por cada cosa que dice comprobar | los textos se revisaron buscando huecos y no leyendo su sentido, y los casos plantados se eligieron entre los que la prueba ya cubría | revisión propia de los textos en 32.054 párrafos, solo por patrones | PAT-02, entregable con un defecto detectable antes de entregar | encargos-premisas: texto condicional revisado por patrones y no contra un texto esperado | 0 | corregido antes de entregar; la prueba ahora escribe el texto completo por su cuenta y detecta los quince defectos plantados |
| Pendiente #36, sesión 37 (2026-12-30) | asistente, en el repaso mientras corría el encargo | se recomendó dejar igual los «Medio-Bajo provisorio» porque «el efecto es mínimo», con la medición del país y sin medir los territorios pequeños ni las alertas; y se los llamó «establecimientos nuevos», cuando 16 de los 17 de media en 2026 ya impartían básica | una recomendación sobre un dato se mide en todas las vistas donde se usa, y una etiqueta se explica después de mirar a quién se aplica | se midió solo el porcentaje en Insuficiente del país y se leyó la etiqueta al pie de la letra | ninguna | PAT-01, cifra o premisa sin respaldo | cifras-datos: recomendación que llama «mínimo» a un efecto medido en una sola vista | 0 | la recomendación cambió antes de decidir, y el texto se corrigió al ver la maqueta; sin efecto en lo publicado |
| Primer borrador del encargo `20261230_medio_bajo_provisorio`, sesión 37 (2026-12-30) | revisor independiente, ronda 1 (R3-01 a R3-05) | el motor diría «todavía sin resultado» de un establecimiento que tuvo resultados en ese nivel en 2016 y 2017, y lo diría en presente sobre años pasados; la prueba nueva no miraba si la marca se veía; y el contrato de exportación mandaba a usar unas reglas que ya no funcionan con ese parquet | un texto que explica una etiqueta se contrasta con todos los establecimientos que la tienen | se miró un solo caso en pantalla, el de Costa Central, y se generalizó | ninguna | PAT-01, cifra o premisa sin respaldo | encargos-premisas: texto general escrito a partir de un solo caso | 0 | corregido antes de entregar; sin efecto en el repositorio |
| Recomendación sobre los metadatos de las maquetas (#37), sesión 37 (2026-12-30) | titular («nada puede hacer referencia a la IA ni en sus metadatos ni como coautora ni absolutamente en ningún sitio») | se recomendó dejar dos imágenes con metadatos que nombran la herramienta, cuando el titular ya había ordenado en diciembre sacarla de toda la cuenta | una orden vigente del titular se aplica a los casos que no nombra, y no se vuelve a preguntar | se leyó la regla por lo que revisan los ganchos, que es texto, y no por lo que pide | regla de atribución del kit | PAT-07, decisión leída no propagada | restriccion-no-propagada: caso nuevo de una regla vigente presentado como decisión abierta | 1 | dos imágenes publicadas en el repositorio, limpias el mismo día; siguen en la historia de git |
| Propuesta de criterios (#38) y primer borrador del encargo `20261230_criterios_y_nombres`, sesión 37 (2026-12-30) | revisor independiente, ronda 1 (C-01 y C-02) | se presentó al titular, como evidencia de «siempre en Medio-Bajo», una comparación con los que siempre estuvieron en Medio, que tienen el Insuficiente un peldaño más lejos; comparado con quienes partían de la misma categoría, la diferencia es menor (8,6% frente a 4,7% en básica) y aparece un grupo con más riesgo que la regla no cubre. Además, la prueba nueva no miraba los textos, el orden ni el CSV | una comparación de riesgo parte de la misma categoría de origen, y una prueba se calibra con un defecto por cada cosa que se ve | se eligió el contraste más visible sin preguntar qué otra cosa distinguía a los dos grupos | ninguna | PAT-01, cifra o premisa sin respaldo | cifras-datos: comparación entre grupos que difieren en algo más que lo que se quiere mostrar | 0 | la regla aprobada se sostiene; la evidencia y la nota se corrigieron antes de entregar, y el grupo sin cubrir queda como #40 |
| Prueba de la tabla y del CSV en el encargo `20261230_criterios_y_nombres`, sesión 37 (2026-12-30) | asistente, en el repaso mientras corría el encargo | la prueba aprieta el botón de descarga y deja un CSV en la carpeta Descargas de la máquina donde corre; el encabezado del archivo dice que no tiene salidas | una prueba no deja nada fuera de su temporal | se miró si la prueba pasaba y no qué dejaba en el disco | ninguna | PAT-02, entregable con un defecto detectable antes de entregar | comando-entorno: prueba en un navegador que aprieta un botón de descarga | 0 | uno o dos CSV por corrida en Descargas, con datos públicos; corregido en el commit siguiente |
| Regla nueva MT-15 en el encargo `20261230_criterios_y_nombres`, sesión 37 (2026-12-30) | quien ejecuta el encargo, en su FASE R (R-01) | se agregó la regla MT-15 y el `README.md` y las instrucciones locales del proyecto siguieron diciendo «MT-01 a MT-14» | al ampliar una lista numerada se buscan todas las citas a su último número | se buscó la cita en el motor y en la suite, y no en la raíz del repositorio | ninguna | PAT-07, decisión leída no propagada | restriccion-no-propagada: número final de una lista citado en otro archivo | 0 | una línea del README que corrigió quien ejecutó y otra de las instrucciones locales, corregida después |
| Primer borrador del encargo `20261230_nunca_supero_medio_bajo`, sesión 37 (2026-12-30) | revisor independiente, ronda 1 (C1) | la tarjeta «Seguimiento» decía «o nunca ha superado Medio-Bajo», que leído solo también describe a 151 filas que salieron de Insuficiente y a 197 en prioridad crítica | un texto que describe un criterio se lee contra todas las filas que quedan fuera de él | se cambió el nombre de la regla sin ver que el anterior decía de paso que el establecimiento está hoy en Medio-Bajo | ninguna | PAT-02, entregable con un defecto detectable antes de entregar | encargos-premisas: renombrar un criterio y reutilizar su descripción | 0 | corregido antes de entregar; sin efecto en lo publicado |
| Primer borrador del encargo `20261230_separadores`, sesión 37 (2026-12-30) | revisor independiente, ronda 1 (1 a 3) | la raya de los datos ausentes pasó a «Sin dato» y quedaba dentro de una frase («Sin dato de la matrícula de Educación Básica»); seguía «Estab.» en la comparación; y la prueba decía revisar las tres vistas, pero leía la comparación vacía y ningún título emergente | al reemplazar un signo por una palabra se leen todas las frases donde aparece, y una prueba se calibra en cada lugar que dice cubrir | se buscaron los signos en el código y no los textos que arman | ninguna | PAT-02, entregable con un defecto detectable antes de entregar | encargos-premisas: reemplazo global en una función de formato que usan varias frases | 0 | corregido antes de entregar; la prueba detecta los cinco casos que se le escapaban |
| Pantallas de #42 mostradas al titular, sesión 37 (2026-12-30) | el titular, al mirar la captura | la leyenda y la descarga no quedaban en la misma línea que el texto de su izquierda (unos 4 píxeles de diferencia) | los elementos de una misma fila se miden antes de mostrarlos: la línea de base de cada texto tiene que coincidir | se alinearon las cajas por su borde inferior, y las cajas tienen altos distintos | ninguna | PAT-02, entregable con un defecto detectable antes de entregar | otro: dar por buena una alineación mirando la captura, sin medirla | 0 | corregido antes de instalar; `tests/test_resumenes.R` mide la línea de los tres |
| Primer borrador del encargo `20261230_franjas_en_peldanos`, sesión 37 (2026-12-30) | revisor independiente, ronda 1 (1, 2, 4 y 5) | dos imágenes habían recuperado los metadatos que se les agregan al entregarlas; en pantallas de unos 1.000 píxeles la tarjeta cortaba la franja del año vigente (la sesión lo encontró a la vez que el revisor); la prueba leía el orden del código y no lo que se ve; y dos decisiones anteriores seguían vigentes con la leyenda en otro lugar | una imagen se limpia al copiarla al repositorio, sin importar de dónde venga; un cambio de forma se mira en anchos intermedios; una prueba de presentación mide posiciones; y una decisión nueva busca las anteriores que nombran lo mismo | se dio por bueno lo que se había comprobado antes en otra copia y en una sola pantalla | ninguna | PAT-02, entregable con un defecto detectable antes de entregar | otro: cambio de presentación probado en un solo ancho | 0 | corregido antes de entregar; la prueba detecta 19 defectos plantados |
| Encargo `20261230_franjas_en_peldanos`, sesión 37 (2026-12-31) | quien ejecutó el encargo, FASE R (R-10) | las instrucciones locales del proyecto seguían pidiendo alturas de 7, 13, 19 y 25 px por categoría, la forma que el encargo retiraba | al reemplazar una regla se busca también en las instrucciones locales, que git ignora y una búsqueda por el repositorio no muestra | se buscaron las decisiones anteriores y no las instrucciones | ninguna | PAT-02, entregable con un defecto detectable antes de entregar | restriccion-no-propagada: búsqueda limitada a los archivos versionados | 0 | corregido el 2026-12-31; sin efecto en lo publicado |
| Prueba de las franjas de #42 y encargo `20261230_franjas_en_peldanos`, sesión 37 (2026-12-31) | asistente, en el repaso, al abrir la página con el motor de Safari | se publicó con la franja de 2026 fuera de su columna en la tabla de «Avances y alertas», en iPhone, iPad y Mac con Safari; toda la prueba se había hecho con Chrome | un cambio de presentación se mira también con el motor de Safari antes de entregarlo | la prueba del proyecto solo usa Chrome o Edge, y se dio por equivalente | `tests/test_resumenes.R`, que no comparaba la franja con su columna | PAT-02, entregable con un defecto detectable antes de entregar | otro: cambio de presentación probado en un solo motor de navegador | 0 | defecto publicado desde el 2026-12-31, sin efecto en las cifras; corregido y publicado el mismo día en `beafd53` (#43) |

**Fricciones:**

- friccion: el titular recibió órdenes que se corregían en el turno siguiente → una sola instrucción por turno, con qué se envía y dónde.
- friccion: se le pidió llevar mensajes de un chat a otro → tablero común que leen y escriben las tres sesiones.
- friccion: el titular tuvo que señalar la leyenda desalineada en la captura → la línea de los textos se mide en la prueba.

## 16. Fuera del repositorio

| qué | dónde quedó | por qué no hace falta, o cómo se vuelve a obtener |
|---|---|---|
| Copias de simulación, capturas y guiones de medición, incluidos los que usan el motor de Safari | contenedor de la sesión | no hacen falta: lo que midieron está en las evaluaciones, los pendientes y este traspaso, y se rehace desde el repositorio |
| Tablero común de los productos SIMCE | base de conocimiento del Project | es un medio de coordinación entre sesiones; sus reglas están en `andamios/20261230_coordinacion_productos_simce.md` y cada decisión, en los repositorios |
| Dos líneas corregidas en las instrucciones locales (`CLAUDE.md`, que git ignora): la forma de la trayectoria y el alcance de las reglas de texto | la máquina con Windows | las reglas están en `20261230_decision_franjas_en_peldanos.md` y en la metodología; versionar ese archivo es parte de #16 |
| Archivos de la Dirección de Educación Pública con la categoría 2026 de Costa Central, usados en el cotejo | la máquina con Windows | no hacen falta: coinciden con las bases nacionales, que están versionadas |

La sesión escribió en la base de conocimiento del Project el tablero, la lista de lo que faltaba depositar y notas en los documentos de diseño y de línea editorial de «Avances y alertas» (las mismas notas están en `andamios/`). En la memoria del Project quedaron preferencias del titular dichas en la sesión: el tablero en lugar de mensajes y la regla sobre las herramientas.

# Pendientes nuevos de la sesión 37 (insumo de la §11 del traspaso v37)

Registrados el 2026-12-29, al abrir la sesión, y actualizados el mismo día con la decisión del titular: #22, #34, #35 y #25 van en el encargo `20261229_base_nacional_y_postergaciones`, y #29 queda preparado. Todas las cifras se midieron ese día sobre los insumos del repositorio y los intermedios del 2026-12-18; el dato publicado se leyó del payload de `docs/index.html`.

| # | Descripción | Tipo | Estado en la sesión 37 | Criterio de éxito sugerido |
|---|---|---|---|---|
| 34 | **Cinco comunas postergadas que el motor muestra con traspaso 2027.** Mejillones, Sierra Gorda, Rengo, Ñuñoa y Peñaflor siguen municipales en 2027, y el motor asigna sus 65 establecimientos a cuatro SLEP con la etiqueta «Traspaso 2027». | Corrección de datos | Instalado con `20261229_base_nacional_y_postergaciones` y publicado en `204f062` | Los 65 establecimientos fuera del catálogo de SLEP y dentro del referente municipal; 9 SLEP con traspaso 2027 y 43 comunas; categoría de cada establecimiento sin cambio; el paso 30 avisa si la planilla ya trae la corrección |
| 35 | **SLEP con traspaso en julio cuando llegue el directorio 2027.** El paso 30 exige `COD_DEPE` 6 a toda comuna con año hasta el del directorio. Si el directorio 2027 (30 de abril) trae todavía como municipales a los de julio (del Litoral, Los Cerezos y Los Copihues, 285 establecimientos), desaparecerían del motor. Corrección a lo escrito al abrir: no es seguro que los traiga así, porque en el directorio 2025 los de julio de 2025 (Costa Central y Elqui, 150 establecimientos) ya figuran con `COD_DEPE` 6. | Corrección preventiva | Instalado con el mismo encargo y publicado en `204f062`: una comuna con traspaso posterior al mes de corte, en el año del directorio, entra con la dependencia que el directorio le dé | Los tres SLEP siguen en el motor en los dos casos (`tests/test_postergaciones.R`, caso 5) |
| 29 | **`ANIO_EN_CURSO` en enero de 2027.** Resuelto el 2026-12-30 por decisión del titular, común a los tres productos: la constante pasa a 2027 y la ventana llega hasta el año en curso. Los 12 SLEP con año 2028 en la planilla no se muestran hasta que la constante pase a 2028. | Decisión del titular | Resuelto: `50_documentacion/activa/decisiones/20261230_decision_anio_en_curso_2027.md` | El catálogo no cambia (`2992 07719a36f9949145de8631d4b5ddd2dd`) y `tests/test_postergaciones.R` en verde |

## #34: qué está bien y qué no

- El proyecto no usa `agno_traspaso_educ`: toma el año de `agno_mes_traspaso_educ` (regla de cartera D-C1). Con esa columna, Los Viñedos y Chacabuco ya están en `2028-1` y no aparecen en el motor; Zapallar, El Carmen y Santo Domingo están en `2035-1` y tampoco.
- Los traspasos de enero y de julio se muestran como «Traspaso 2027», sin mes: es correcto. No hay mapa ni nota con una fecha equivocada.
- Lo incorrecto son las cinco comunas, que la planilla trae como `2027-1`:

| Comuna | Código | SLEP | Año en la planilla | Año correcto | Establecimientos en el motor |
|---|---|---|---|---|---|
| Mejillones | 2102 | Antofagasta (201) | 2027-1 | 2035-1 | 5 |
| Sierra Gorda | 2103 | Antofagasta (201) | 2027-1 | 2035-1 | 2 |
| Rengo | 6115 | Valle Cachapoal (602) | 2027-1 | 2035-1 | 27 |
| Ñuñoa | 13120 | La Quebrada (1308) | 2027-1 | 2035-1 | 18 |
| Peñaflor | 13605 | Talagante (1316) | 2027-1 | 2035-1 | 13 |

El valor `2035-1` es el plazo máximo de la ley, no una fecha prevista: la postergación se evalúa cada año y la comuna puede traspasar desde 2028. El titular lo eligió el 2026-12-29 en lugar de 2028, que era el valor de la primera versión del archivo, para usar el mismo en los tres productos. Norma: Ley 21.040, artículo décimo transitorio (leído completo en su texto vigente), modificado por las leyes 21.819 y 21.859, y resolución del Mineduc informada el 21 de diciembre. Fuentes: <https://www.bcn.cl/leychile/navegar?idNorma=1111237&idParte=9853090> y <https://www.latercera.com/nacional/noticia/mineduc-ya-tiene-su-veredicto-cinco-municipios-cumplen-los-requisitos-para-aplazar-su-ingreso-a-los-slep/>.

**Las cifras históricas sí cambian.** El motor agrupa a cada SLEP con sus establecimientos actuales en toda la serie. Sacar las cinco comunas no cambia la categoría de ningún establecimiento, pero sí las distribuciones 2016-2019 de cuatro SLEP y el referente municipal de la vista de trayectorias. Establecimientos con categoría en 2019:

| Territorio | Básica hoy | Básica corregido | Media hoy | Media corregido |
|---|---|---|---|---|
| Antofagasta | 44 | 39 | 16 | 15 |
| La Quebrada | 44 | 34 | 24 | 17 |
| Talagante | 33 | 24 | 10 | 8 |
| Valle Cachapoal | 58 | 38 | 11 | 6 |
| Referente municipal | 940 | 984 | 266 | 281 |

**Falta confirmar:** Calbuco (38 establecimientos) y Requínoa (10), con postergación rechazada y plazo de apelación hasta el 2026-12-29. Se mantienen con traspaso 2027 mientras no haya otra resolución; se revisan antes de redactar el encargo.

**Forma de la corrección:** un archivo aparte del proyecto con la comuna, el año de la planilla, el año correcto, la norma y la fuente. La planilla no se toca. El paso 30 compara el año de la planilla con el del archivo y se detiene cuando ya no coinciden, para retirar la fila. La regla D-C1 es común a `slep_simce_adecuado` y `slep_idps`: los tres usan el mismo archivo y publican el mismo conjunto de comunas. El md5 del conjunto de SLEP no detecta esta diferencia, porque los nueve SLEP siguen siendo los mismos: se compara la lista de SLEP, comuna y RBD, con el comando y el valor esperado de `20261229_decision_postergaciones_traspaso.md`.

**Decisión del titular (2026-12-29):** #34 entra en el encargo de #22, aunque cambie las cifras 2016-2019 de esos cuatro SLEP y del referente. `slep_idps` y `slep_simce_adecuado` usan el mismo archivo antes de publicar.

## #22: resultado de los dos cotejos con las bases nacionales 2026

Bases recibidas del titular el 2026-12-29: `CDB2026.xlsx` (md5 `1fbf555f483d9f40a489875330731456`, 7.453 establecimientos) y `CDM2026.xlsx` (md5 `1a85d959f1075c972769b11797a09edb`, 3.007). Un establecimiento por fila, sin repetidos ni vacíos, 0 coincidencias del patrón de RUT. Las condiciones de uso que las acompañan son el mismo archivo que ya está en `20_insumos/auxiliares/condiciones_uso_bd.doc`.

| Cotejo por RBD y nivel | Básica | Media | Diferencias | Ausentes de la base |
|---|---|---|---|---|
| `cdb_2026.xlsx` y `cdm_2026.xlsx` (Costa Central) | 60 | 13 | 0 | 0 |
| Archivos de la DEP (Costa Central, con particulares subvencionados) | 120 | 54 | 0 | 0 |
| Fichas del portal, siete SLEP de la región | 261 | 75 | 0 | 0 |
| Fichas del portal, resto de la región | 441 | 303 | 0 | 0 |

- En los archivos de la DEP, nueve filas de básica dicen «Sin categoría» sin motivo; en la base son sin categoría, con motivo. Un RBD de básica figura «No está en base 2026» y, en efecto, no está.
- **Etiquetas:** la base antepone «CATEGORÍA DE DESEMPEÑO » a cada etiqueta. Sin ese prefijo son siete, todas en la lista cerrada de `10_utils/10_categoria.R`, y coinciden una a una con las del portal (1.080 de 1.080). Con el prefijo, el paso 31 se detiene: hay que quitarlo de forma explícita antes de comparar.
- **Directorio:** 42 filas de básica y 2 de media son de establecimientos que no están en el directorio oficial 2025 en funcionamiento y con matrícula; las 44 son sin categoría.
- **Nombre de archivo:** el paso 31 lee `cdb_2026.xlsx` y `cdm_2026.xlsx`; las bases nacionales toman esos nombres y reemplazan a los de Costa Central.

## Condición para publicar y estado (2026-12-30)

Los tres productos se publican cuando los tres dan la misma lista de SLEP, comuna y RBD (`2992 07719a36f9949145de8631d4b5ddd2dd`; titular, 2026-12-30). El archivo de postergaciones es el mismo en los tres mientras no exista en el repositorio común de bases.

| Producto | Lista | Archivo común | Medido |
|---|---|---|---|
| `slep_categoria_desempeno` | la esperada | sí | 2026-12-30, consola, `d0ea765` |
| `slep_idps` | la esperada | sí | 2026-12-30, `sleps_chile.parquet` de `016905f`; el archivo común entró en `dcde7c1` |
| `slep_simce_adecuado` | la anterior (3.057 establecimientos) | no | 2026-12-30, después de su encargo `20261229_directorio_canonico` (`3263107`), que no toca las postergaciones |

Esta tabla es la foto de ese momento: después los tres dieron la lista esperada y se publicaron. Desde el 2026-12-30 el estado se lleva en el tablero común (`20261230_coordinacion_productos_simce.md`).

**Pendiente nuevo, del kit:** un solo archivo de correcciones de traspaso en el repositorio común de bases, para los tres productos. Criterio de éxito: los tres lo leen de ahí, retiran su copia y dan la misma lista.

## #28: propuesta de la referencia regional (maqueta del 2026-12-30, sin aprobar)

Maqueta: `20261230_maqueta_referencia_regional.png`. Un párrafo nuevo en el resumen de «Avances y alertas», después del primero, con el porcentaje de establecimientos categorizados en Insuficiente del territorio, de su región y del país, en cada nivel por separado. Reglas propuestas:

- Se compara con establecimientos del mismo tipo: un SLEP, con los públicos (municipales y de Servicio Local); una comuna o una región, con todos.
- Una región se compara solo con el país.
- Con menos de 10 establecimientos categorizados en el nivel se da el conteo del territorio y no su porcentaje.
- «Todos» no junta los niveles en un porcentaje.

| Insuficiente en 2026 | Básica | Media |
|---|---|---|
| SLEP Costa Central | 8 de 52 (15,4%) | 2 de 12 (16,7%) |
| Región de Valparaíso, públicos | 27 de 262 (10,3%) | 12 de 102 (11,8%) |
| País, públicos | 127 de 2.246 (5,7%) | 79 de 854 (9,3%) |
| Región de Valparaíso, todos | 45 de 633 (7,1%) | 17 de 384 (4,4%) |
| País, todos | 218 de 5.068 (4,3%) | 123 de 2.940 (4,2%) |

Fuente: conteo sobre los datos de `docs/index.html` (`cdc93e1`), 2026-12-30. El párrafo se armó para todos los SLEP, comunas y regiones con los tres filtros de nivel (1.218 textos). Falta la redacción cuando la región o el país tienen 0%.

## #28: revisión de la metodología de la Agencia (2026-12-30, pedida por el titular)

Cambia la recomendación de la maqueta. Un SLEP se compara con todos los establecimientos y no solo con los públicos.

**Cómo se construye la categoría** (Informe Técnico de la Agencia, secciones 3.5, 4.2 y 4.3, páginas 37 a 53; Decreto 17 de 2014, que el Decreto 127 de 2023 mantiene):

1. Índice de resultados: 67% estándares de aprendizaje y 33% repartido entre puntaje Simce, su progreso y los indicadores de desarrollo personal y social.
2. Ajuste por contexto: una regresión estima cuánto del resultado de cada estudiante se explica por sus características (vulnerabilidad, escolaridad de la madre, ruralidad, entrada de estudiantes con buen o mal desempeño, ascendencia indígena, necesidades educativas permanentes y delitos de violencia intrafamiliar) y lo descuenta. La dependencia no entra en el ajuste.
3. Cortes fijos desde la primera categorización: Insuficiente hasta el percentil 12, Medio-Bajo hasta el 35, Medio hasta el 85 y Alto sobre el 85.
4. Filtros excepcionales con resultados sin ajustar (menos del 5% de los establecimientos).

**Comprobación con los datos** (categoría 2026 cruzada con el GSE 2025 de `slep_idps`, solo para esta revisión; el motor sigue sin segmentar por GSE, `20260611_decision_sin_gse.md`):

| % en Insuficiente, por GSE | Básica, todos | Básica, públicos | Básica, subvencionados | Media, todos | Media, públicos | Media, subvencionados |
|---|---|---|---|---|---|---|
| Bajo | 10,5% | 10,8% | 9,7% | 7,5% | 8,2% | 6,1% |
| Medio bajo | 5,8% | 5,3% | 6,9% | 6,0% | 11,4% | 2,4% |
| Medio | 2,8% | 3,0% | 2,8% | 3,4% | 9,2% | 2,2% |
| Medio alto | 0,8% | 0,0% | 0,9% | 1,7% | 0,0% | 0,9% |
| Alto | 0,2% | No aplica | 0,0% | 0,0% | No aplica | 0,0% |

- El ajuste reduce la relación con el contexto, pero no la elimina.
- En básica, dentro de un mismo GSE, públicos y subvencionados tienen porcentajes parecidos. Filtrar por públicos es otra forma de filtrar por contexto, que la categoría ya considera.

**Texto publicado que hay que corregir.** «Cómo usar esta lista» dice que cuatro evaluaciones seguidas en Insuficiente activan consecuencias legales, que la prioridad crítica marca ese umbral y que 2019 y 2026 se cuentan como seguidas. La Resolución Exenta 2089 de la Agencia (2026-12-09) declara interrumpido el historial 2016-2019 para los artículos 30 y 31 de la Ley 20.529: para esa consecuencia, 2026 es la primera. El historial sí se sigue usando para priorizar apoyos, así que el criterio de prioridad crítica se mantiene y cambia su explicación.

Fuentes, leídas el 2026-12-30:

- <https://archivos.agenciaeducacion.cl/Informe_Tecnico_CD.pdf>
- <https://www.agenciaeducacion.cl/categoria_desempeno/> (enlaza las preguntas frecuentes, el Decreto 127 y la Resolución Exenta 2089)

## #28: qué queda decidido y qué falta (2026-12-30)

- Decidido: comparar con todas las dependencias por defecto, con un filtro a la vista (`activa/decisiones/20261230_decision_comparacion_todas_dependencias.md`). Reemplaza las reglas de la maqueta anterior.
- La metodología quedó en `activa/50_metodologia_categoria_desempeno.md` y la investigación en `activa/50_corpus_evidencia_categoria_desempeno.md`.
- Maqueta aprobada por el titular el 2026-12-30 (`20261230_maqueta_filtro_dependencias.png`). Se instala con un encargo con el filtro, el párrafo de comparación, el texto legal corregido (MT-11 y MT-12), las pruebas y la publicación.
- Textos revisados contra MT-01 a MT-14: dos arreglos más en las notas metodológicas, uno en la suite y uno en la reseña (tabla de la sección 11 de la metodología). La MT-07 se resolvió con #36.

### Ajustes pedidos por el titular sobre la maqueta (2026-12-30)

- Más aire entre las secciones de «Avances y alertas», y leyenda ordenada: pasa a ser la franja superior de la tabla, en una sola línea de lectura.
- «Seguidas» y «Total» con el ancho mínimo, para dar espacio al nombre del establecimiento.
- «Por territorio» con el mismo panel de resumen que «Avances y alertas»: se destacan los datos con sus palabras y no solo la cifra. Aprobada (`activa/decisiones/20261230_decision_resumenes_y_presentacion.md`).
- La maqueta ya es el código real (JSX y plantilla), probado en una copia; el encargo instala ese mismo código.

## #36: «Medio-Bajo provisorio» se cuenta como Medio-Bajo (2026-12-30, decide el titular)

Al contrastar el motor con la metodología apareció una diferencia que no es de texto. Los establecimientos nuevos llegan con la etiqueta «Medio-Bajo provisorio»: la ley los considera así mientras no tengan mediciones. El motor los suma a Medio-Bajo desde el inicio: 272 de 39.260 categorizaciones, 21 de ellas en 2026. Conteo por año en la sección 11 de la metodología.

Resuelto el 2026-12-30: el titular aprobó mantener los conteos, señalarlo en cada establecimiento y no usarlo como evaluación (`activa/decisiones/20261230_decision_medio_bajo_provisorio.md`). La recomendación inicial, dejarlo igual, se cambió al medir las alertas.

## #28: instalado y publicado (2026-12-30)

Encargo `20261230_comparacion_y_resumenes`, publicado en `632de6b`. La página servida por el sitio es igual a `docs/index.html`.

## #36: instalado y publicado (2026-12-30)

Encargo `20261230_medio_bajo_provisorio`, publicado en `c42f106`. La página servida por el sitio es igual a `docs/index.html`.

## #37: ninguna referencia a las herramientas con que se produjo (2026-12-30, titular)

Decisión: `activa/decisiones/20261230_decision_sin_referencias_a_herramientas.md`. Limpias las dos maquetas, la presentación de la Región de Valparaíso, `activa/` y `andamios/`. Falta, y no se resuelve solo desde este repositorio: los expedientes de encargos (58 archivos), los traspasos archivados (35), las copias de los normativos del kit y la historia de git.

## #38: criterios de los avances y de las alertas (2026-12-30, pedido y aprobado por el titular)

El RBD 2749 (siempre en Medio-Bajo y ahora Insuficiente) salía con la misma prioridad que el RBD 2801 (de Alto a Medio-Bajo). Decisión: `activa/decisiones/20261230_decision_criterios_avances_y_alertas.md`. Todo establecimiento en Insuficiente queda en prioridad crítica, y se suman «Siempre en Medio-Bajo» y «Alcanzó su mejor categoría». Se instala con el encargo `20261230_criterios_y_nombres`.

## #39: nombres de establecimientos bien escritos (2026-12-30, pedido por el titular)

Con la función de `slep_ficha_establecimiento`, que hoy es pieza común del kit. Decisión: `activa/decisiones/20261230_decision_nombres_establecimientos.md`. Mismo encargo que #38. Queda para el kit: los nombres que la función no resuelve, con dos ejemplos en la decisión.

## #40: Medio-Bajo con algún Insuficiente antes (2026-12-30, decide el titular)

Quienes venían de Medio-Bajo y habían estado antes en Insuficiente pasaron a Insuficiente en 2026 más que quienes siempre estuvieron en Medio-Bajo (11,9% y 8,6% en básica; 11,2% y 7,8% en media). Los que siguen en Medio-Bajo, 254 filas en el país, no tienen alerta. Falta decidir si van también en seguimiento. Lo encontró la revisión del encargo `20261230_criterios_y_nombres`.

**Precisión del mismo día.** Dentro de ese grupo, el riesgo no es parejo: cayó el 12,6% en básica (42 de 334) y el 11,3% en media (20 de 177) de quienes nunca habían superado Medio-Bajo, y ninguno de los 19 que sí lo habían superado. La propuesta queda en un solo criterio, «Nunca ha superado Medio-Bajo», que reemplaza a «Siempre en Medio-Bajo»: Medio-Bajo en el año vigente, ninguna evaluación anterior sobre Medio-Bajo, 3 anteriores o más y sin ser un avance. Suma 249 filas en el país (137 de básica y 112 de media) y 3 en Costa Central (RBD 1691 en básica; 1674 y 1685 en media).

## #38 y #39: instalados y publicados (2026-12-30)

Encargo `20261230_criterios_y_nombres`, publicado en `6c97bff`.

## #40: aprobado por el titular (2026-12-30)

«Nunca ha superado Medio-Bajo» reemplaza a «Siempre en Medio-Bajo». La regla, la medición y lo que cambia están en `activa/decisiones/20261230_decision_criterios_avances_y_alertas.md`. Se instala con el encargo `20261230_nunca_supero_medio_bajo`.

## #40: instalado y publicado (2026-12-30)

Encargo `20261230_nunca_supero_medio_bajo`, publicado en `f566d6f`. La página servida por el sitio es igual a `docs/index.html`.

## #31: aprobado por el titular (2026-12-30)

Los puntos medios y las rayas largas que quedaban en la cabecera, la tarjeta de cada establecimiento y «Comparar territorios» pasan a comas, paréntesis o dos puntos. Decisión: `activa/decisiones/20261230_decision_separadores_y_palabras_completas.md`; maqueta: `20261230_maqueta_separadores.png`. Se instala con el encargo `20261230_separadores`.

## #31: instalado y publicado (2026-12-30)

Encargo `20261230_separadores`, publicado en `f34b9dd`. La página servida por el sitio es igual a `docs/index.html`.

## #41: el motor muestra la Categoría 2026 con el directorio y la matrícula de 2025 (2026-12-30, abierto)

- **Efecto medido:** 358 establecimientos con categoría en 2026 (409 filas de establecimiento y nivel) pertenecen a Servicios Locales que recibieron sus comunas en enero de 2026, y el motor los muestra y los filtra como «Municipal», porque así estaban el 30 de abril de 2025 (fuente: `categoria_rbd.parquet` y `sleps_chile.parquet`). Cambia el filtro por dependencia y la comparación cuando se quita una; no cambia la comparación por defecto ni el catálogo de cada Servicio Local.
- **Qué hay disponible:** el directorio y la matrícula de 2026 están en `_canonico` (fuente: `bases_disponibles.md` del kit).
- **Propuesta, sin medir ni aprobar:** leer el directorio desde `_canonico` y pasar a 2026 el directorio y la matrícula juntos.
- **Qué falta:** medir el efecto con el directorio 2026, que está en la raíz de datos, y decidirlo con el titular, porque los tres productos comparten el catálogo de Servicios Locales.

## #42: nueva forma de mostrar las categorías (2026-12-30, pedido por el titular)

El titular recibió comentarios negativos sobre los tamaños y los colores de las marcas de cada año.

- **Medido:** con visión normal, el rojo de Insuficiente (`#D0112D`) y el naranjo de Medio-Bajo (`#E05D2F`) quedan a una distancia de 11,4, bajo el mínimo de 15 para distinguirlos bien. La altura de la marca (`20260926_decision_segunda_senal_trayectoria.md`) hace que Insuficiente sea la más chica.
- **Opciones presentadas** (`20261230_opciones_trayectoria.png`): A, peldaños (puntos iguales en cuatro alturas, unidos por una línea); B, franjas iguales; C, escala de cuatro niveles en un solo color. Recomendada: A.
- **Colores propuestos para A y B:** Insuficiente `#8E1B3F`, Medio-Bajo `#CC6B2C`, Medio `#4A90C8`, Alto `#0B3F6E`. La distancia menor entre vecinos sube a 22,6 con visión normal, y los cuatro pasan 3:1 sobre crema.
- **Alcance si se aprueba:** tarjetas, tabla de «Avances y alertas», leyendas, cabeceras de «Por territorio», mapa de calor de la comparación y la página de trayectorias. Reemplaza las decisiones de paleta y de segunda señal.
- **Mezcla pedida por el titular** (`20261230_franjas_en_peldanos.png`): franjas del mismo tamaño, cada una en el peldaño de su categoría, con los cuatro peldaños en claro detrás y un espacio antes de 2026 por los años sin evaluaciones. Recomendada en lugar de A.
- **Ajustes pedidos por el titular:** franjas más angostas, con énfasis en la última; una separación mínima entre años, pero que respire; y la leyenda de mejor a peor categoría, a la derecha de la pantalla. Maquetas: `20261230_franjas_por_territorio.png` y `20261230_franjas_avances_y_alertas.png` (2026 un poco más ancho que los años anteriores, 44 y 34 píxeles, porque el titular pidió menos diferencia que en la primera versión, con su categoría escrita debajo; leyenda en un panel que acompaña al bajar; cabeceras con los colores nuevos, con Medio-Bajo `#B0561C` y Medio `#2F74AC` para que el texto blanco pase 4,5:1).
- **Aprobado por el titular (2026-12-30):** la forma de las franjas. La leyenda en panel lateral se descartó porque quita ancho: va arriba a la derecha, en una línea, a la izquierda de «Descargar lista (CSV)».
- **Maquetas del código real:** las dos anteriores se reemplazaron y se suman `20261230_franjas_comparar_territorios.png` y `20261230_franjas_trayectorias.png`. La prioridad crítica usa el mismo color vino de Insuficiente. Las columnas de «Por territorio» siguen de Insuficiente a Alto: se propuso invertirlas dos veces y el titular no lo pidió.
- **Aprobado por el titular (2026-12-30),** las cuatro pantallas, con un ajuste: el texto, la leyenda y la descarga quedan en la misma línea. Para que quepan en una sola, el texto se acortó («Mostrando las 35 filas (34 establecimientos), avances primero»).
- **Decisión:** `activa/decisiones/20261230_decision_franjas_en_peldanos.md`. Se instaló con el encargo `20261230_franjas_en_peldanos`.

## #42: instalado y publicado (2026-12-31)

Encargo `20261230_franjas_en_peldanos`, publicado en `8fda1ee`. Las dos páginas servidas por el sitio son iguales a las de `docs/`. Las instrucciones locales del proyecto ya describen la forma nueva.

## #43: en Safari, el año 2026 se sale de su columna (2026-12-31, resuelto y publicado)

- **Qué pasa:** en iPhone, iPad y Mac con Safari, en la tabla de «Avances y alertas», la franja de 2026 sobrepasa su columna y la categoría escrita debajo queda unos 22 píxeles a la izquierda. Ocurre en las 35 filas de Costa Central. Las categorías y los colores son los correctos, y «Por territorio» y la vista de trayectorias se ven bien. En Chrome y Edge no ocurre (medido con el motor de Safari, WebKit 26.6, en tres tamaños de pantalla).
- **Causa:** la celda calcula su ancho con las franjas encogidas y después las franjas no se encogen.
- **Arreglo:** `20261231_arreglo_safari_franjas.patch`, sobre `8fda1ee`. Cambia los estilos de la franja en `30_procesamiento/33_motor_template.html` y suma a `tests/test_resumenes.R` una comprobación de que la última franja cabe en su columna y su texto queda alineado.
- **Probado en una copia:** 35 de 35 filas alineadas en Safari y en Chrome, en las tres pantallas; las doce pruebas del proyecto en verde; los diez bloques de datos de la página iguales; y la prueba nueva rechaza el defecto.
- **Autorizado por el titular (2026-12-31):** instalarlo y publicarlo, junto con lo ordenado en el repaso.
- **Publicado (2026-12-31):** `3ab5120` (código y prueba), `beafd53` (página) y `d57ef8b` (documentos del repaso). La página servida por el sitio es igual a `docs/index.html` (`fcabbf460ba790a72547cc42d61c6548`), y con el motor de Safari las 35 filas quedan alineadas en las tres pantallas.
- **Medido en las 16 regiones (2026-12-31):** con el motor de Safari, todas las trayectorias de «Avances y alertas» (los dos niveles) y de «Por territorio» (Básica) quedan en su columna y alineadas: 8.918 medidas en cada pantalla, de 390, 1.000 y 1.440 píxeles.
- **Productos hermanos:** ninguno tiene este defecto. Las tablas de «Avances y alertas» publicadas por `slep_idps` y `slep_simce_adecuado` miden lo mismo con el motor de Safari que con Chrome, a 390 y 1.440 píxeles.

## #44: en un teléfono, el selector de año de trayectorias se sale de la pantalla (2026-12-31, abierto)

La página de trayectorias mide 489 píxeles de ancho en una pantalla de 390, y hay que desplazarla hacia el lado para llegar a 2026: el botón termina en el píxel 486, igual con el motor de Safari y con Chrome. En la página principal son 8 píxeles. Es anterior a #42: ya ocurría en las versiones previas. Criterio de éxito: ninguna de las dos páginas se desplaza hacia el lado a 390 píxeles.

## #45: en «Comparar territorios», los filtros quedan pegados al recuadro vacío (2026-12-31, abierto)

Mientras no hay territorios elegidos, los botones de dependencia tocan el borde del recuadro que invita a agregarlos: 0 píxeles de separación. Es anterior a #42. Criterio de éxito: la misma separación que tiene el resto de las secciones. Se puede resolver junto con #44.

## #46: traer la versión nueva de la función común de nombres (2026-12-31, abierto)

El kit la cambió el mismo día (PK-81, aprobado por el titular): separa el punto pegado a la palabra siguiente («Liceo Nuestra Sra.de La Paz» pasa a «Liceo Nuestra Sra. de la Paz»). Con la versión nueva cambian 153 de 10.945 nombres, 83 de ellos de establecimientos con categoría y 6 de las cuatro comunas de Costa Central, sin que cambie ninguna cifra; `tests/test_nombres.R` pasa (medido en una copia). Hay que copiar `10_utils/10_nombres_canonico.R` y `10_utils/10_reglas_nombres.yml` desde `compartido/datos/` del kit y regenerar el motor. Criterio de éxito: las dos copias iguales a las del kit y las doce pruebas en verde.

## Repaso del 2026-12-31: pendientes heredados que se cierran y los que se precisan

| # | Estado | Medición |
|---|---|---|
| 12 | Cerrado en este repositorio | `10_utils/10_locale.R` es igual a la plantilla del kit |
| 30 | Cerrado: los nombres salen de la función común, que incluye las reglas de la ficha (#39) | la copia del repositorio era igual a la del kit al medirla; el kit la cambió después, el mismo día (#46) |
| 32 | Cerrado: los dos productos hermanos adoptaron «Avances y alertas» y están publicados | tablero común, pregunta 5 y D-C4 |
| 16 | Se precisa: `CLAUDE.md` está ignorado por git (`.gitignore`, línea 132), aunque D-S33-5 y la POLITICA piden versionarlo. Por eso el encargo de #42 no lo encontró | `git check-ignore -v CLAUDE.md` |

- La duda heredada del v36 sobre la segunda señal en Safari queda sin objeto: esa forma ya no existe. La reemplaza #43.
- **Censo de estructura:** un solo desvío, `50_documentacion/decisiones/50_equivalencia_firma.txt`, que dejó la limpieza de la historia hecha por el kit. Queda en la tabla de excepciones.
- **Nombre en regla:** la investigación previa pasó a llamarse `20260701_investigacion_previa_categoria.md`. Los escaneos de `estructura/` y tres traspasos archivados conservan el nombre anterior.
- **Para el kit:** el bloque generado del `README.md` cita `gobernanza/portabilidad_os/protocolo_portabilidad_cross_os.md`, que hoy está en `gobernanza/protocolo_portabilidad_cross_os.md`.

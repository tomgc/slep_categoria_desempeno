# Pendientes nuevos de la sesión 37 (insumo de la §11 del traspaso v37)

Registrados el 2026-12-29, al abrir la sesión, y actualizados el mismo día con la decisión del titular: #22, #34, #35 y #25 van en el encargo `20261229_base_nacional_y_postergaciones`, y #29 queda preparado. Todas las cifras se midieron ese día sobre los insumos del repositorio y los intermedios del 2026-12-18; el dato publicado se leyó del payload de `docs/index.html`.

| # | Descripción | Tipo | Estado en la sesión 37 | Criterio de éxito sugerido |
|---|---|---|---|---|
| 34 | **Cinco comunas postergadas que el motor muestra con traspaso 2027.** Mejillones, Sierra Gorda, Rengo, Ñuñoa y Peñaflor siguen municipales en 2027, y el motor asigna sus 65 establecimientos a cuatro SLEP con la etiqueta «Traspaso 2027». | Corrección de datos | Aprobado por el titular; en el encargo | Los 65 establecimientos fuera del catálogo de SLEP y dentro del referente municipal; 9 SLEP con traspaso 2027 y 43 comunas; categoría de cada establecimiento sin cambio; el paso 30 avisa si la planilla ya trae la corrección |
| 35 | **SLEP con traspaso en julio cuando llegue el directorio 2027.** El paso 30 exige `COD_DEPE` 6 a toda comuna con año hasta el del directorio. Si el directorio 2027 (30 de abril) trae todavía como municipales a los de julio (del Litoral, Los Cerezos y Los Copihues, 285 establecimientos), desaparecerían del motor. Corrección a lo escrito al abrir: no es seguro que los traiga así, porque en el directorio 2025 los de julio de 2025 (Costa Central y Elqui, 150 establecimientos) ya figuran con `COD_DEPE` 6. | Corrección preventiva | En el encargo: una comuna con traspaso posterior al mes de corte, en el año del directorio, entra con la dependencia que el directorio le dé | Los tres SLEP siguen en el motor en los dos casos (`tests/test_postergaciones.R`, caso 5) |
| 29 | **`ANIO_EN_CURSO` en enero de 2027.** Con `2027L` entran los 12 SLEP con año 2028 en la planilla, y ese calendario puede reprogramarse hasta 2030. Las cinco comunas de #34 no vuelven a entrar ni dejan a un SLEP con dos años: el archivo de postergaciones las deja fuera mientras su fila exista. | Una línea, con una decisión de producto | Preparado y probado en el encargo; falta decidir si esos 12 SLEP se muestran con un calendario provisorio | `run_all()` sin el aviso y `tests/test_postergaciones.R` en verde |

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

# Decisión: la comparación parte con todas las dependencias, y quien lee puede quitarlas

**Fecha:** 2026-12-30. **Sesión:** 37. **Tipo:** metodológica y de diseño. **Estado:** vigente; aprobada por el titular, con su maqueta. Se instaló con el encargo `20261230_comparacion_y_resumenes` y está publicada en `632de6b`.

## Contexto

El pendiente #28 suma al resumen de «Avances y alertas» la comparación con la región y el país. Se había recomendado comparar a los Servicios Locales solo con establecimientos públicos. La revisión de la metodología mostró que no hace falta: la categoría se calcula igual para todas las dependencias y ya considera el contexto (`../50_metodologia_categoria_desempeno.md`, sección 6).

## Decisión del titular

1. Por defecto se compara con **todos los establecimientos**.
2. Un filtro **siempre a la vista** permite quitar una o más dependencias. Un clic la quita y otro la devuelve.
3. La metodología de la Agencia es **canónica** para el proyecto: `50_metodologia_categoria_desempeno.md`.

## Cómo opera el filtro

- Opciones, con los nombres que ya usa el motor: Servicio Local (SLEP), Municipal, Particular Subvencionado, Particular Pagado y Corporación de Administración Delegada. Son cinco y no cuatro: en 2026 hay 70 establecimientos de administración delegada con categoría en media y 1 en básica.
- Al ver un **Servicio Local**, el filtro cambia solo la comparación: sus propios establecimientos se muestran siempre.
- Al ver una **comuna o una región**, cambia la comparación y también la lista, las tarjetas y las cifras propias, para comparar lo mismo con lo mismo.
- Una frase bajo el filtro dice qué quedó fuera, y el texto lo repite («sin contar los particulares pagados») antes de la primera cifra que cambia: en un Servicio Local, la de la región y el país; en una comuna o una región, también la propia.
- No se puede dejar en cero: la última dependencia encendida no se apaga. «Incluir todas» vuelve al inicio.
- Al cambiar de territorio, el filtro vuelve a todas.
- En la vista de un establecimiento no hay filtro ni párrafo de comparación.
- Con la opción «Todos» del nivel, la comparación da un porcentaje para básica y otro para media, en frases separadas. Se mantiene lo que fijó `20261217_decision_avances_y_alertas.md`: los dos niveles nunca se juntan en un porcentaje.

## Cifras de control

Porcentaje en Insuficiente en 2026. SLEP Costa Central: 8 de 52 en básica (15,4%) y 2 de 12 en media (16,7%).

| dependencias quitadas | básica, región | básica, país | media, región | media, país |
|---|---|---|---|---|
| ninguna | 45 de 633 (7,1%) | 218 de 5.068 (4,3%) | 17 de 384 (4,4%) | 123 de 2.940 (4,2%) |
| particular pagado | 45 de 572 (7,9%) | 217 de 4.618 (4,7%) | 17 de 328 (5,2%) | 120 de 2.515 (4,8%) |
| subvencionado | 27 de 323 (8,4%) | 128 de 2.697 (4,7%) | 12 de 164 (7,3%) | 82 de 1.349 (6,1%) |
| subvencionado y pagado | 27 de 262 (10,3%) | 127 de 2.247 (5,7%) | 12 de 108 (11,1%) | 79 de 924 (8,5%) |
| Servicio Local y municipal | 18 de 371 (4,9%) | 91 de 2.822 (3,2%) | 5 de 282 (1,8%) | 44 de 2.086 (2,1%) |

Fuente: `40_salidas/intermedios/categoria_rbd.parquet`, contado en R el 2026-12-30. `tests/test_resumenes.R` comprueba en cada corrida las cifras de todas las regiones y del país con las 31 combinaciones posibles, y el texto completo de la cifra principal y de la comparación en todos los territorios, en básica, en media y en «Todos», con siete combinaciones.

La dependencia es la del directorio de establecimientos vigente (`cod_depe2`), la misma que usan los filtros de las otras dos vistas.

## Alternativas descartadas

- **Comparar a los Servicios Locales solo con públicos:** repite un ajuste que la categoría ya hace y esconde a la mitad del sistema.
- **Filtro por GSE:** sigue vigente `20260611_decision_sin_gse.md`.

## Qué cambia en otros productos

La regla de comparar con todos por defecto vale para los tres productos hermanos: `slep_idps` y `slep_simce_adecuado` ya lo hacen. El filtro por dependencia es de este producto; los otros pueden adoptarlo si su sesión lo propone.

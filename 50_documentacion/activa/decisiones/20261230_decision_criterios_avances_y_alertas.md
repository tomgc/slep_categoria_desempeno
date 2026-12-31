# Decisión: criterios de los avances y de las alertas

**Fecha:** 2026-12-30. **Sesión:** 37. **Tipo:** metodológica y de producto. **Estado:** vigente; aprobada por el titular (pendiente #38). Se instaló con el encargo `20261230_criterios_y_nombres` (publicada en `6c97bff`). El mismo día, el titular cambió «siempre en Medio-Bajo» por «nunca ha superado Medio-Bajo» (pendiente #40); se instaló con el encargo `20261230_nunca_supero_medio_bajo` (publicada en `f566d6f`). Reemplaza el punto 2 (avances) y el punto 3 (prioridad) de `20261217_decision_avances_y_alertas.md`.

## Contexto

El titular comparó dos filas con la misma prioridad, «Seguimiento»:

| establecimiento | 2016 | 2017 | 2018 | 2019 | 2026 |
|---|---|---|---|---|---|
| RBD 2749, básica | Medio-Bajo | Medio-Bajo | Medio-Bajo | Medio-Bajo | Insuficiente |
| RBD 2801, básica | Medio | Medio | Alto | Alto | Medio-Bajo |

La prioridad miraba cuántas evaluaciones seguidas llevaba en Insuficiente. Por eso una llegada a Insuficiente quedaba igual que una baja que no llega ahí.

## Decisión

1. **Todo establecimiento en Insuficiente en el año vigente está en prioridad crítica.** Es regla del titular: «nadie en insuficiente puede estar en una categoría distinta a prioridad crítica».
2. **Alertas, por prioridad:**
   - **Crítica:** Insuficiente en el año vigente (sostenido, recaída o primer descenso), o sin categoría después de 4 o más evaluaciones seguidas en Insuficiente.
   - **Alta:** sin categoría después de 2 o 3 evaluaciones seguidas en Insuficiente.
   - **Seguimiento:** descenso sostenido sin llegar a Insuficiente (dos bajas seguidas, o una de dos peldaños), o **nunca ha superado Medio-Bajo**, que es nueva: Medio-Bajo en el año vigente y en la evaluación anterior, sin Medio ni Alto en ninguna evaluación de la serie, con 3 anteriores o más. Quien viene de Insuficiente y llegó a Medio-Bajo es un avance, y no entra aquí.
3. **Avances, en este orden:** salió de Insuficiente; **alcanzó su mejor categoría**, que es nuevo: más alta que en todas sus evaluaciones anteriores, con 3 anteriores o más; ascenso sostenido (dos subidas seguidas, o una de dos peldaños); Alto sostenido.
4. **La gravedad dentro de la crítica no se pierde.** El tipo de alerta, «Seguidas» y «Total» siguen en la tabla, y la lista se ordena por ellos. Como un cambio de una categoría puede ser una variación puntual (MT-09), las alertas llevan la misma cautela que los avances.
5. «Medio-Bajo provisorio» se sigue saltando (`20261230_decision_medio_bajo_provisorio.md`). El umbral de 3 evaluaciones anteriores es el que alcanza la media, que tiene una menos que la básica.

## Por qué «nunca ha superado Medio-Bajo» es una alerta

Paso a Insuficiente en 2026 de quienes venían de Medio-Bajo, según su historia de 2016 a 2019, con 3 evaluaciones o más y sin contar las provisorias:

| historia | básica | media |
|---|---|---|
| **nunca había superado Medio-Bajo** | **10,6% (71 de 671)** | **9,1% (43 de 470)** |
| siempre en Medio-Bajo | 8,6% (29 de 337) | 7,8% (23 de 293) |
| con algún Insuficiente antes | 12,6% (42 de 334) | 11,3% (20 de 177) |
| **había llegado a Medio o a Alto** | **4,5% (20 de 443)** | **3,3% (4 de 122)** |

La segunda y la tercera fila son las partes de la primera. Los dos grupos parten de la misma categoría, así que la diferencia no se debe a que unos tengan más lejos el Insuficiente. El RBD 2749 es uno de los 71. Con esta regla habría estado en la lista antes de la caída. Es una asociación, no una causa, y la mayoría no cayó: por eso va en seguimiento.

**Por qué cambió el mismo día.** La primera versión era «siempre en Medio-Bajo» y dejaba sin alerta a quienes además habían pasado por Insuficiente, que son los que más cayeron. Lo encontró la revisión del encargo que la instaló.

## Qué cambia en lo publicado

Filas de establecimiento y nivel, en 2026:

| grupo | país antes | país ahora | Costa Central antes | Costa Central ahora |
|---|---|---|---|---|
| crítica | 73 | 359 | 3 | 11 |
| alta | 146 | 30 | 5 | 0 |
| seguimiento | 201 | 580 | 3 | 11 |
| **alertas** | **420** | **969** | **11** | **22** |
| salió de Insuficiente | 327 | 327 | 2 | 2 |
| alcanzó su mejor categoría | No aplica | 850 | No aplica | 9 |
| ascenso sostenido | 189 | 11 | 4 | 1 |
| Alto sostenido | 528 | 528 | 1 | 1 |
| **avances** | **1.044** | **1.716** | **7** | **13** |

Ninguna categoría, conteo ni porcentaje cambia: solo qué filas aparecen en la lista y con qué prioridad. La primera versión, publicada en `6c97bff`, daba 331 en seguimiento en el país y 8 en Costa Central; el cambio suma 249 filas (137 de básica y 112 de media) y 3 en Costa Central. Fuente: comparación del motor publicado en `48bb06e` con el nuevo, en R, 2026-12-30.

## Alternativas descartadas

- **Crítica desde 4 evaluaciones en Insuficiente, y el resto de Insuficiente en alta:** fue la primera propuesta. El titular prefirió la regla del punto 1, que se explica en una frase.
- **Cambiar solo la prioridad, sin las dos reglas nuevas:** seguirían sin aparecer los que nunca han superado Medio-Bajo y los que llegaron por primera vez a Medio o a Alto.
- **Sumar a todos los que tuvieron un Insuficiente antes:** agrega 5 filas que sí habían superado Medio-Bajo. De los 19 establecimientos con esa historia, ninguno cayó en 2026.
- **Avisar toda baja de un peldaño:** cerca de un punto de corte la clasificación es poco estable (metodología, sección 8).

## Dónde vive

`10_utils/10_alertas.R` (reglas), `30_procesamiento/33_app.jsx` (tarjetas, textos y nota metodológica) y `tests/test_alertas.R`, que además comprueba el punto 1 sobre lo publicado, sin usar las reglas, y que lo dicho sobre Medio-Bajo se cumpla en los dos niveles. `tests/test_resumenes.R` revisa las tarjetas, la tabla y el CSV en pantalla.

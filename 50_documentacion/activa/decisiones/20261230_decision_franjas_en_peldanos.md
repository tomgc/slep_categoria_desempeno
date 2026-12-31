# Decisión: franjas en peldaños y colores de las categorías

**Fecha:** 2026-12-30. **Sesión:** 37. **Tipo:** presentación y accesibilidad. **Estado:** vigente; pantallas aprobadas por el titular (pendiente #42). Se instaló con el encargo `20261230_franjas_en_peldanos` y está publicada en `8fda1ee`; el ajuste para Safari (pendiente #43), en `beafd53`.

## Contexto

El titular recibió comentarios negativos sobre los tamaños y los colores con que el motor mostraba la categoría de cada año. Al medirlo, los comentarios tenían fundamento en los dos puntos:

- **Tamaño:** la altura de la marca indicaba la categoría, así que Insuficiente, la que más importa ver, era la más chica, y el tamaño parecía una cantidad.
- **Color:** el rojo de Insuficiente (`#D0112D`) y el naranjo de Medio-Bajo (`#E05D2F`) quedaban a una distancia de 11,4 con visión normal, bajo el mínimo de 15 para distinguirlos bien.

## Decisión

1. **Franjas en peldaños.** Cada año muestra los cuatro peldaños, de Alto (arriba) a Insuficiente (abajo), y el color llena el de su categoría. Los no alcanzados quedan en un tono claro.
2. **Todos los años miden lo mismo,** con una separación mínima entre ellos. El vigente es un poco más ancho (44 y 34 píxeles), con el año en negrita y su categoría escrita debajo. Si entre el vigente y el anterior hubo años sin categorización, se separan un poco más. En una tarjeta angosta se achican todos por igual.
3. **Un año sin categoría** es un recuadro vacío de borde punteado, que no se confunde con ningún peldaño.
4. **Cuatro colores nuevos:**

   | categoría | marca | cabecera, con texto blanco |
   |---|---|---|
   | Alto | `#0B3F6E` | `#0B3F6E` |
   | Medio | `#4A90C8` | `#2F74AC` |
   | Medio-Bajo | `#CC6B2C` | `#B0561C` |
   | Insuficiente | `#8E1B3F` | `#8E1B3F` |

   La distancia menor entre categorías vecinas sube a 22,6 con visión normal y a 19,8 con daltonismo. Las marcas llegan a 3:1 sobre blanco y el texto de las cabeceras a 4,5:1. No hay verde.
5. **La leyenda va de la mejor a la peor categoría,** arriba a la derecha: en «Por territorio», frente al título de la trayectoria; en «Avances y alertas», a la izquierda de «Descargar lista (CSV)». El texto, la leyenda y la descarga quedan en la misma línea; si la pantalla es angosta, bajan sin perder la derecha.
6. **La prioridad crítica usa el color de Insuficiente,** para no tener dos rojos distintos.
7. **Los mismos cuatro colores** van en el mapa de calor de «Comparar territorios», con un tope de intensidad un poco menor para que las cifras se lean, y en la página de trayectorias.

Ninguna cifra cambia. Esta decisión reemplaza los colores de `20260925_decision_paleta_categorias_v2.md`, toda la `20260926_decision_segunda_senal_trayectoria.md` y el lugar de la leyenda en `20261218_decision_ajustes_avances_y_alertas.md` (puntos 5, 6 y 9) y en `20261230_decision_resumenes_y_presentacion.md` (punto 6).

En la página de trayectorias la leyenda sigue de Insuficiente a Alto, porque así van las barras de izquierda a derecha. Las columnas de «Por territorio» también siguen de Insuficiente a Alto.

## Dónde vive

- `30_procesamiento/33_generar_html.R` (`CAT_COLORS`), que viaja al motor en `meta.cat_colors`.
- `30_procesamiento/33_app.jsx` (`Trayectoria`, `CategoriasLeyenda`) y `30_procesamiento/33_motor_template.html`.
- `30_procesamiento/35_trayectorias_template.html`, con los mismos cuatro.
- `tests/test_resumenes.R`, parte 8: compara cada franja con las bases y mide lo que se ve: la posición de los peldaños, el orden de la leyenda, la línea de los textos, los anchos, los contrastes y que la última franja quepa en su columna. Usa Chrome o Edge: un cambio de presentación se mira también con el motor de Safari antes de publicarlo.

Pantallas: `andamios/20261230_franjas_*.png`. Opciones comparadas: `andamios/20261230_opciones_trayectoria.png`.

## Alternativas descartadas

- **Puntos unidos por una línea (A):** muestra bien la subida y la bajada, pero cada año pesa poco a la vista.
- **Franjas iguales en una sola fila (B):** obliga a recordar los colores.
- **Escala de cuatro niveles en un solo color (C):** vuelve a hablar de tamaño.
- **Leyenda en un panel a la derecha:** quita ancho a las columnas y a la tabla.

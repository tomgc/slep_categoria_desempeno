# Decisión: separadores y palabras completas en todo el motor

**Fecha:** 2026-12-30. **Sesión:** 37. **Tipo:** presentación. **Estado:** vigente; maqueta aprobada por el titular (pendiente #31). Se instaló con el encargo `20261230_separadores` y está publicada en `f34b9dd`.

## Contexto

«Avances y alertas» y los resúmenes ya cumplían las reglas de escritura del equipo. En la cabecera, la tarjeta de cada establecimiento y «Comparar territorios» quedaban puntos medios como separador, rayas largas y abreviaturas.

## Decisión

1. **Sin puntos medios ni rayas largas** en ningún texto visible. Los reemplazan comas, paréntesis o dos puntos, según el caso.
2. **Palabras completas:** «EE», «Estab.», «s/i», «N°» y «click» salen de los textos del motor (el nombre de un establecimiento puede llevar «N°»). Un dato ausente dice «Sin dato».
3. **En la comparación de territorios,** cada celda lleva el porcentaje y, entre paréntesis, el número de establecimientos. La frase de arriba lo explica.
4. **En la tarjeta de un establecimiento,** la matrícula va en su propia línea.
5. **Excepción:** «Media HC» y «Media TP», en el detalle de la matrícula, siguen igual. Son las etiquetas con que viajan los datos, y este cambio no toca ninguno.

Ninguna cifra cambia. El guion corto de los años («2016–2019») se mantiene: marca un tramo y no separa ideas.

## Dónde vive

`30_procesamiento/33_app.jsx` y `30_procesamiento/33_motor_template.html`. `tests/test_resumenes.R` falla si un punto medio o una raya larga vuelve a los textos de las tres vistas, a sus títulos emergentes, al selector de territorios, a una comparación de tres territorios o a una tarjeta desplegada.

## Alternativa descartada

Dejar los textos como estaban: el sitio seguiría con dos formas de escribir lo mismo.

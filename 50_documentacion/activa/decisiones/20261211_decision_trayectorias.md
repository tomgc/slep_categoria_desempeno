# Decisión: vista de trayectorias de los Servicios Locales

**Fecha:** 2026-12-11
**Sesión:** 35
**Tipo:** decisión de producto y técnica
**Estado:** vigente

## Contexto

El proyecto `slep_simce_adecuado` tiene un visualizador tipo gapminder que
muestra el recorrido de los Servicios Locales y los municipios por los años.
El titular pidió una vista equivalente con la Categoría de Desempeño, que
mantuviera la idea de un itinerario móvil por los años, y la preparó con la
sesión 35 mientras llega la base nacional 2026. Revisó tres propuestas y
eligió la balanza de categorías (opción A), con ajustes sucesivos sobre un
prototipo.

## Decisión

1. **Forma.** Una barra por Servicio Local: Insuficiente y Medio-Bajo a la
   izquierda del eje, Medio y Alto a la derecha. Etiquetas flotantes con el
   porcentaje entero de cada segmento (método del mayor resto, suman 100; sin
   etiqueta en 0%). A la derecha, «% en Medio o Alto» en azul y «% en
   Insuficiente» en rojo, del mismo tamaño, cada uno con su variación en
   puntos porcentuales desde el año categorizado anterior («Sin año anterior»
   en el primero). Etiquetas, cifras, variación y orden usan un solo redondeo,
   el de los conteos de cada año, para que la vista no se contradiga. Bajo la
   barra, puntos con el borde del lado azul en los años anteriores y uno que
   acompaña al año seleccionado.
2. **Movimiento.** Barras, etiquetas, cifras y punto se interpolan juntos
   cuadro a cuadro (1,4 s al elegir un año; en la reproducción, un tramo por
   año de 2,3 s, sin pausa entre tramos).
3. **Controles.** Grupo (la región del Servicio Local propio y una cohorte por
   año de traspaso), nivel, año (con el tramo «Sin categorización» entre 2019
   y 2026), orden («A-Z» o «Medio o Alto») y un botón redondo de reproducir y
   pausa a la izquierda de «Año». Los filtros quedan en dos filas. Cada nivel
   ofrece solo sus años con categoría: Educación Media empieza en 2017. Con
   movimiento reducido en el sistema, la vista cambia sin animación.
4. **Cifras.** Conteo de establecimientos categorizados, sin ponderar por
   matrícula; los sin categoría quedan fuera del denominador, como en el
   motor. Referente municipal: los establecimientos con dependencia municipal
   en el directorio vigente que no están en el catálogo de SLEP.
5. **Cobertura parcial.** Como en el paso 32, los años de `COBERTURA_PARCIAL`
   quedan solo para los SLEP declarados y el referente no los tiene, aunque
   `categoria_rbd` traiga más; para los demás y para el referente, la vista dice
   «Sin datos de 2026 hasta la base nacional». Con la lista vacía no hay aviso:
   la ingesta de la base nacional (#22) completa la vista sin tocar el paso 35.
6. **Publicación.** El paso 35 escribe `40_salidas/trayectorias.html` y
   `docs/trayectorias.html`, que difieren solo en el enlace de vuelta al motor;
   el encabezado del motor enlaza a `trayectorias.html`.
   `tests/test_trayectorias.R` contrasta la vista publicada con un recálculo
   propio desde los parquet intermedios y con `categoria_territorial.parquet`
   del paso 32.

## Alternativas consideradas

- **Gapminder de dos ejes** (% en Medio o Alto frente a % en Insuficiente,
  con burbuja por tamaño). Descartada por el titular: la zona imposible del
  gráfico quedaba como un triángulo gris.
- **Franjas apiladas al 100% y plano de pendientes** (opciones B y C).
  Descartadas por el titular a favor de la balanza.
- **Completar 2026 de los otros SLEP de la región con la ficha del portal.**
  Usado solo en el prototipo; la vista instalada lee únicamente el pipeline,
  para no publicar cifras sin cotejar con la base nacional.

## Implicancia

La vista no lee datos propios: toma los parquet que ya produce el pipeline.
Hasta la base nacional, 2026 aparece solo para Costa Central.

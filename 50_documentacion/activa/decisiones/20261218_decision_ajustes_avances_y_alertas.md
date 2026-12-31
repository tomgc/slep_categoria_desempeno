# Decisión: ajustes comunes de la pestaña «Avances y alertas»

**Fecha:** 2026-12-18
**Sesión:** 36
**Tipo:** decisión de producto (amplía `20261217_decision_avances_y_alertas.md`)
**Estado:** vigente, salvo el lugar de la leyenda (puntos 5, 6 y 9), que reemplaza 20261230_decision_franjas_en_peldanos.md

## Contexto

El 2026-12-18 el titular aprobó en `slep_idps` un conjunto de ajustes de la
sección «Avances y alertas» que rigen para los tres productos SIMCE hermanos
(documento del Project `diseno_avances_y_alertas.md`, sección «4 bis»).
Al revisar la pestaña regenerada en `40522e2`, además, el titular detectó que
los años de la columna Trayectoria no quedaban alineados entre filas: cada fila
dibujaba solo los años de su serie, pegados a la izquierda, y las filas de
Educación Media (desde 2017) quedaban corridas respecto de las de Educación
Básica (desde 2016).

## Decisión

1. **Trayectoria alineada.** En la tabla, cada fila dibuja todos los años de las
   filas de la pestaña, en el mismo orden; un año sin registro del
   establecimiento deja su hueco vacío. La vista «Por territorio» no cambia.
2. **Resumen en párrafos.** Reemplaza la narrativa: un bloque claro a todo el
   ancho con párrafos breves de una idea cada uno, en este orden: la cifra
   principal con su denominador y su desglose por nivel; el cambio frente a la
   evaluación anterior de cada nivel; los casos sin evaluación anterior, si los
   hay; dónde están y cuáles quedan fuera del total, con su motivo; y los
   avances y las alertas, con la invitación a filtrar. Sin referencia nacional
   mientras no exista la base del país 2026. Los textos se arman en una función
   pura (`resumenAlertas` en `30_procesamiento/33_app.jsx`).
3. **Lenguaje completo.** Sin «salieron» o «entraron» sueltos; se explica qué es
   Insuficiente («la más baja de las cuatro categorías de desempeño»); se
   definen las siglas (PME, IDPS, RBD); «en cada categorización se evalúa a
   estudiantes distintos». Se retira la frase «no tener categoría no significa
   que esté bien».
4. **Destacado.** Marcador amarillo claro (#FFF3C4) sobre la frase completa del
   dato clave («7 establecimientos tienen un avance»), no sobre la cifra sola;
   como máximo dos marcas por párrafo.
5. **Leyenda y detalle de cada marca.** La columna Trayectoria lleva su leyenda
   sobre la tabla, y cada marca es un botón con un recuadro emergente (cursor,
   toque o teclado) con la categoría, el año, el nivel y el motivo cuando no hay
   categoría.
6. **Bloque fijo.** Al hacer scroll, la línea de estado con la descarga, la
   leyenda y los encabezados de la tabla quedan bajo la barra de controles, con
   alturas medidas y no fijas. En pantallas de menos de 1.180 px la tabla se
   desplaza hacia el lado y los encabezados no quedan fijos.
7. **Panel de uso desplegable.** «Cómo usar esta lista» va cerrado por defecto,
   con título, una línea de resumen y «Ver más».
8. **Estilo.** Se retira la regla duplicada de `.alertas-card-tit` en el
   template (advertencia A-06 del encargo `20261217_avances_y_alertas`); el
   título de las tarjetas conserva el peso que se ve hoy.
9. **Alineamiento vertical.** En el resumen, la leyenda y el panel de uso, el
   espacio visible entre la tinta del texto y el borde superior es igual al
   espacio hasta el borde inferior (decisión del titular del 2026-12-18). Se
   midió en el Chrome de la estación con Windows (Segoe UI), sobre la tinta y
   no sobre la caja de la línea: con el mismo relleno arriba y abajo (18, 10 y
   16 px) quedaban 26 y 21 px en el resumen, 10 y 11 px en la leyenda y 22 y
   18 px en el panel; el relleno inferior pasa a 23, 9 y 20 px, y los tres
   quedan parejos (con otra fuente del sistema, de 1 a 3 px de diferencia).

Lo publicado no cambia: el payload del motor queda idéntico; cambian solo la
aplicación y sus estilos.

## Verificación

- La sesión redactora probó los textos del resumen con 28.338 combinaciones (16
  regiones, 45 SLEP, 345 comunas y 9.040 establecimientos, cada uno en «Todos»,
  «Básica» y «Media», con su año vigente), sin fallas de concordancia de
  número, de puntuación ni de punto de miles, con un máximo de dos marcas por
  párrafo; la prueba detectó los cinco errores plantados. La prueba corre en un
  navegador y no forma parte del arnés del repositorio.
- La vista «Por territorio» renderizada es idéntica a la de `40522e2`.

## Referencias

- `20261217_decision_avances_y_alertas.md` (decisión que se amplía).
- Documento del Project `diseno_avances_y_alertas.md`, sección «4 bis».

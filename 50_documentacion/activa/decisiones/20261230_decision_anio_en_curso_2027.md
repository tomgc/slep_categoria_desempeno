# Decisión: el catálogo de SLEP llega hasta el año en curso

**Fecha:** 2026-12-30
**Sesión:** 37 (pendiente #29)
**Tipo:** decisión de datos, común a `slep_categoria_desempeno`, `slep_idps` y `slep_simce_adecuado`
**Estado:** vigente; reemplaza la ventana de los puntos 2 y 3 de `20261216_decision_slep_traspaso_2027.md`

## Contexto

El motor muestra a los Servicios Locales que ya administran sus establecimientos y
a los que están por recibirlos. Hasta ahora la ventana llegaba al año siguiente al
año en curso. En enero, al actualizar `ANIO_EN_CURSO` a 2027, habrían entrado los
doce SLEP que la planilla de la Dirección de Educación Pública pone en 2028.

Ese calendario todavía puede cambiar. La Ley 21.859 (artículo único, número 2)
permite postergar un traspaso hasta en un año, por decreto fundado, hasta cuatro
meses antes de su fecha. El número 1 permite además modificar por única vez el
calendario de los Servicios Locales que no hayan entrado en funcionamiento, con
tope el 31 de diciembre de 2030.

## Decisión

1. `ANIO_EN_CURSO` pasa a 2027.
2. La rama prospectiva llega hasta el año en curso: `anio_traspaso <= ANIO_EN_CURSO`,
   y ya no `ANIO_EN_CURSO + 1`.
3. Los dos cambios van juntos. Con la regla nueva y la constante en 2026
   desaparecerían los nueve SLEP con traspaso 2027.
4. Los doce SLEP de 2028 entran cuando la constante pase a 2028.

## Implicancia

- **El catálogo no cambia:** 45 SLEP, 211 comunas y 2.992 establecimientos. La
  comparación entre productos de `20261229_decision_postergaciones_traspaso.md`
  sigue dando `2992 07719a36f9949145de8631d4b5ddd2dd`. El motor y la vista no se
  regeneran.
- El 30 y el 31 de diciembre de 2026 el paso 30 avisa que el año del sistema es
  otro. Es lo previsto.
- `tests/test_postergaciones.R` comprueba que hoy no entra ningún SLEP de 2028, y
  que con la constante en 2028 entran los doce, sin las cinco comunas que
  postergaron y sin un SLEP con dos años.

## Alternativas descartadas

- **Mostrar los doce SLEP desde enero de 2027:** los presenta con una fecha que un
  decreto todavía puede mover.
- **Dejar la constante en 2026:** el paso avisaría todo el año, y el nombre de la
  constante dejaría de ser cierto.

## Fuente

Ley 21.859, texto vigente, leído el 2026-12-30:
<https://www.bcn.cl/leychile/navegar?idNorma=1231832>

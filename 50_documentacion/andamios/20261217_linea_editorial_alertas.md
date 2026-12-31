> Copia depositada en el cierre v36 (2026-12-21) desde la base de conocimiento del Project (`linea_editorial_alertas.md`, última edición 2026-12-18). Desde este cierre, esta copia es la fuente para continuar (POLITICA §0.7); la del Project es una conveniencia.

# Línea editorial de las alertas (productos SIMCE hermanos)

Aprobada por el titular el 2026-12-17 en la sesión 36 de `slep_categoria_desempeno`. Aplica a `slep_categoria_desempeno`, `slep_simce_adecuado` y `slep_idps`. Es candidata a componente común de la iniciativa de productos hermanos (`iniciativa_alineamiento_y_datos_canonicos.md`).

## Principios
1. La primera cifra es el total del territorio en todos los niveles (establecimientos distintos), con su denominador explícito y el desglose por nivel. Ejemplo de Categoría 2026 en Costa Central: «10 establecimientos en Insuficiente (8 en Básica, 2 en Media)».
2. Luego viene el cambio respecto de la evaluación anterior: cuántos había, cuántos salieron y cuántos entraron.
3. La prioridad se expresa en tres grupos (crítica, alta y seguimiento), no en una lista de tipos de alerta.
4. Junto a lo malo, también se muestra lo que mejoró (por ejemplo, «Salieron de Insuficiente»).
5. Termina en una lista accionable: vista «Todos los niveles», con una fila por establecimiento y sus niveles en alerta, conteo por comuna cuando el territorio tiene más de una, y descarga de la lista.
6. Cada producto define sus propios criterios de alerta, pero los presenta con la misma estructura y el mismo lenguaje.
7. Ningún texto de un producto dice «peor situación» (decisión del titular, 2026-12-18, sesión 37 de `slep_simce_adecuado`). La cifra principal describe el criterio («N establecimientos con …») en lenguaje de apoyo. En este documento, «peor situación» queda solo como nombre interno del concepto.

**Nota del 2026-12-30:** los criterios de avances y de prioridad de Categoría cambiaron; rigen los de `activa/decisiones/20261230_decision_criterios_avances_y_alertas.md`. Lo que sigue describe la versión del 2026-12-17.

## Diseño aprobado en Categoría de Desempeño (2026-12-17)
Lienzo de referencia: el lienzo aprobado por el titular (propuesta 2, aprobada por el titular).
- La pestaña se llama «Avances y alertas». Lo positivo se llama «avances» y lo negativo «alertas», para que no se hable de «alertas positivas».
- Los avances van primero en las tarjetas y en la tabla, y las alertas después, ordenadas por prioridad. Así es mejor comunicacionalmente, aunque la acción se enfoca en las alertas.
- La pestaña usa la identidad gráfica del motor (cabecera, barra de controles, narrativa con datos destacados, tarjetas y tabla existentes). Un cambio de diseño se aplica a todo el sitio, no solo a una página.
- Invariante acotado (decisión del titular, 2026-12-17): la única cifra que junta básica y media es el conteo de establecimientos distintos en Insuficiente de «Todos», siempre con su desglose por nivel. Las distribuciones y los porcentajes siguen siendo de un solo nivel, porque los datos siempre se presentan indicando el desempeño y el nivel. Cada producto hermano que adopte «Todos» debe revisar su propio invariante.
- Vista, Territorio y Nivel van en una sola franja horizontal. Nivel tiene tres opciones: «Todos | Básica | Media» (etiquetas cortas en todas las vistas).
- Tabla:
  - Columnas: Establecimiento (la más ancha), Comuna, Nivel, Prioridad, Avance o alerta, Trayectoria, y «Evaluaciones en Insuficiente», que agrupa «Seguidas» y «Total».
  - Los encabezados y la comuna van en una sola línea.
  - Las cifras y la prioridad van centradas.
- Los textos con cifras concuerdan en número para 0, 1 y más de 1 («1 salió», «2 salieron»), en cada nivel.
- Avances propuestos, medidos en Costa Central 2026 (Todos: 2, 4 y 1):
  - Salió de Insuficiente: Insuficiente en la evaluación anterior y una categoría superior en el corte.
  - Ascenso sostenido: dos subidas seguidas, o una de dos peldaños.
  - Alto sostenido: Alto en el corte y en la evaluación anterior.

## Preguntas que la sección responde
¿Cuántos establecimientos están en la peor situación? ¿Estamos mejor o peor que en la evaluación anterior? ¿Cuáles son los casos más urgentes? ¿Son nuevos o persistentes? ¿Quién mejoró? ¿Dónde están? ¿A quién llamo mañana?

## Estado por producto (2026-12-17)
- `slep_categoria_desempeno`: tiene pestaña Alertas por nivel (siete tarjetas por tipo, reglas en `10_utils/10_alertas.R`). Primer paso aprobado: la cifra total de todos los niveles y la vista «Todos los niveles».
- `slep_simce_adecuado`: sin sección de alertas.
- `slep_idps`: resumen de alertas en la ficha de cada establecimiento (significancia frente a su referencia), sin vista de territorio.

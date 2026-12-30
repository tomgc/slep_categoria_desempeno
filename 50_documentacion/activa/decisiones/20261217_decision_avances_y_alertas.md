# Decisión: pestaña «Avances y alertas» y cifra de todos los niveles

**Fecha:** 2026-12-17
**Sesión:** 36
**Tipo:** decisión de producto y de método (amplía `20261210_decision_alertas_motor.md`)
**Estado:** vigente, salvo los criterios de los puntos 2 y 3, que reemplaza `20261230_decision_criterios_avances_y_alertas.md`

## Contexto

La pestaña Alertas del motor (#20, sesión 34) mostraba siete tarjetas por tipo
de alerta y un nivel a la vez. No respondía las preguntas esenciales de un
director ejecutivo o de un encargado de mejora: cuántos establecimientos están
en Insuficiente en total, si estamos mejor o peor que en la evaluación
anterior, cuáles son los casos más urgentes y quién mejoró. La línea editorial
común de los tres productos SIMCE hermanos (documento del Project
`linea_editorial_alertas.md`) y el lienzo de diseño aprobado por el
titular fijan la nueva forma.

La cifra total de todos los niveles choca con el invariante del proyecto
«Básica y media nunca se mezclan en una cifra agregada» (`README.md`).

## Decisión

1. **Nombre.** La pestaña se llama «Avances y alertas»: lo positivo son
   avances y lo negativo, alertas. Los avances van primero en las tarjetas y en
   la tabla; las alertas, después y por prioridad.
2. **Avances** (reglas en `10_utils/10_alertas.R`): solo sin alerta,
   excluyentes y en este orden. «Salió de Insuficiente»: Insuficiente en la
   evaluación anterior y una categoría superior en el corte. «Ascenso
   sostenido»: dos subidas seguidas, o una de dos peldaños, hasta el corte.
   «Alto sostenido»: Alto en el corte y en la evaluación anterior. La
   evaluación anterior es la última categoría evaluada antes del corte (las
   ausencias se saltan, como en el descenso sostenido). **Nota del 2026-12-30:**
   «Medio-Bajo provisorio» también se salta (`20261230_decision_medio_bajo_provisorio.md`).
3. **Prioridad de las alertas** (en `10_utils/10_alertas.R`): crítica
   (Insuficiente sostenido o sin categoría tras Insuficiente sostenido, con 4 o
   más seguidas), alta (las mismas con 2 o 3 seguidas, y la recaída) y
   seguimiento (primer descenso y descenso sostenido). Las cinco alertas y sus
   reglas no cambian.
4. **Invariante acotado.** La opción «Todos» del nivel, que existe solo en esta
   pestaña, junta básica y media únicamente en conteos de establecimientos,
   nunca en distribuciones, porcentajes ni matrícula. Su total en Insuficiente
   cuenta establecimientos distintos y va siempre con su desglose por nivel; el
   cambio respecto de la evaluación anterior, las tarjetas y la tabla cuentan
   cada nivel por separado (una fila por establecimiento y nivel), y la
   narrativa lo dice cuando difiere de contar establecimientos distintos. Razón
   del titular: los datos siempre se presentan indicando el desempeño y el
   nivel del que se habla.
5. **Narrativa y tabla.** La pestaña abre con el total en Insuficiente y su
   desglose, el cambio respecto de la evaluación anterior (siguen, salieron,
   quedaron sin categoría, ya no tienen registro y entraron) y el conteo por
   comuna. La tabla tiene una fila por establecimiento y nivel, con comuna,
   nivel, prioridad, el avance o la alerta con su detalle, la trayectoria y las
   evaluaciones en Insuficiente (seguidas y total), y se descarga en CSV.
6. **Orientación de uso** (aprobada el 2026-12-18, tras revisar el material de
   formación en uso de datos del Área y la sugerencia de `slep_idps`): una
   frase de apertura con lenguaje de apoyo (la categoría es un punto de
   partida, no por sí sola una sanción); los establecimientos sin categoría en
   el año vigente (en «Todos», sin categoría en ningún nivel) se cuentan como
   grupo visible, con su motivo; el cambio frente a la evaluación anterior
   lleva su año y la cautela de que son otras cohortes; una línea de cautela
   bajo los avances (una sola evaluación puede ser una variación puntual); el
   panel «Cómo usar esta lista», con los cuatro pasos del Modelo de uso de
   datos para el mejoramiento escolar de la Agencia (2021), la lista como
   insumo del diagnóstico del PME y tres cautelas de lectura (la categoría ya
   considera el contexto; cuatro evaluaciones seguidas en Insuficiente tienen
   consecuencias legales, que la prioridad crítica marca; 2019 y el año vigente
   se cuentan como seguidas. **Nota del 2026-12-30:** la segunda cautela se
   reemplazó, porque la Resolución Exenta 2089 de la Agencia interrumpió esa
   cuenta; el texto vigente está en `../50_metodologia_categoria_desempeno.md`,
   sección 11); y el nombre de cada establecimiento abre su vista
   «Por territorio». La referencia nacional queda para cuando se incorpore la
   base de la región o del país, y el componente del índice de resultados, para
   la iniciativa de productos hermanos.
7. **Selector de nivel.** Las opciones del selector son «Básica» y «Media» en
   todas las vistas (más «Todos» en esta pestaña), para que Vista, Territorio y
   Nivel quepan en una franja; los textos siguen nombrando el nivel completo.

Con los insumos de hoy, el bloque `alertas` del motor agrega tres columnas
(`prioridad`, `avance` y `subida`) y las nueve anteriores quedan idénticas; el
resto del payload y la vista de trayectorias no cambian. En Costa Central
2026 hay 7 avances (2, 4 y 1) y 11 alertas (3 críticas, 5 altas y 3 de
seguimiento).

## Pruebas

- `tests/test_alertas.R`: 36 casos de reglas (12 nuevos de avances y la
  mejora, que ahora es un ascenso sostenido), 10 de prioridad y el transporte
  del bloque `alertas` con sus tres columnas nuevas.

## Alternativas descartadas

- Mantener el invariante sin excepción: la pregunta «cuántos establecimientos
  están en Insuficiente» quedaría sin cifra.
- Llamar «alertas positivas» a los avances: es contradictorio.
- Avances solo como texto, sin regla en R: el motor no calcula clasificaciones
  (`10_utils/10_alertas.R` es la fuente única).

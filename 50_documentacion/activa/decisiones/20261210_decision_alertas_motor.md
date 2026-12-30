# Decisión: pestaña Alertas del motor y sus reglas

**Fecha:** 2026-12-10
**Sesión:** 34 (pendiente #20; mockup aprobado por el titular)
**Tipo:** decisión metodológica y de producto
**Estado:** vigente; desde el 2026-12-30 hay una alerta más y otra prioridad (`20261230_decision_criterios_avances_y_alertas.md`)

## Contexto

El titular pidió una vista que sintetice los establecimientos en las
situaciones más críticas según su trayectoria de Categoría de Desempeño,
partiendo por el SLEP Costa Central y extensible a todos los territorios. La
serie tiene un hueco: en 2020 se repitió la categoría de 2019 y entre 2021 y
2025 no hubo categorización, así que 2019 y 2026 son evaluaciones seguidas.

## Decisión

1. La pestaña **Alertas** va a la derecha de «Comparar territorios» y usa el
   selector de territorio y el de nivel. Siete tarjetas filtran la tabla; un
   segundo clic, o «Quitar filtro», muestra todas.
2. Una alerta por establecimiento y nivel, excluyentes, calculadas en el año
   vigente del territorio:
   - **Insuficiente sostenido:** Insuficiente en el corte con 2 o más
     evaluaciones seguidas en Insuficiente. Las tarjetas de 4, 3 y 2 o más
     están anidadas; la de 4 o más es la máxima gravedad.
   - **Sin categoría tras Insuficiente sostenido:** sin categoría en el corte
     después de 2 o más evaluaciones seguidas en Insuficiente.
   - **Recaída en Insuficiente:** Insuficiente en el corte, sin racha, con
     otra Insuficiente antes en la serie.
   - **Primer descenso a Insuficiente:** Insuficiente en el corte por primera
     vez en la serie.
   - **Descenso sostenido sin llegar a Insuficiente:** dos bajas seguidas, o
     una baja de dos peldaños, hasta el corte.
3. Dentro de una racha de Insuficiente, toda ausencia (sin categoría por baja
   matrícula, sin categoría por falta de información o año sin fila)
   interrumpe sin cortar: la racha se marca «con interrupción» y conserva su
   gravedad. Tres precisiones del redactor, confirmadas por el titular el
   2026-12-11 (sesión 35):
   - una ausencia posterior a la racha y anterior al corte no la marca (no
     queda dentro de la racha);
   - el descenso sostenido compara las categorías evaluadas en orden y salta
     las ausencias entre ellas;
   - nota del 2026-12-30: «Medio-Bajo provisorio» se trata como una ausencia
     (`20261230_decision_medio_bajo_provisorio.md`);
   - el primer descenso incluye al establecimiento cuya única evaluación es
     Insuficiente, que la tabla describe como «Insuficiente en su primera
     evaluación».
4. Las alertas se calculan solo desde `ANIO_ALERTAS_DESDE` (2026, en
   `10_utils/10_configuracion.R`). Un territorio cuyo año vigente es anterior
   muestra un aviso, sin alertas.
5. Las reglas, los años de corte y el universo viven en R, en
   `10_utils/10_alertas.R`; `33_generar_html.R` publica el bloque `alertas`
   del JSON y el motor solo lo muestra. `tests/test_alertas.R` prueba las
   reglas con casos fijos y el transporte del bloque contra su recálculo desde
   el parquet intermedio `categoria_rbd`.

## Alternativas consideradas

- **Alertas con 2019 como año vigente en el resto del país.** Descartada por
  el titular: describiría la situación de hace siete años.
- **Solo la baja matrícula interrumpe la racha.** Descartada por el titular:
  ninguna ausencia es evidencia de mejora.
- **Calcular las alertas en el motor (JavaScript).** Descartada: las reglas
  quedarían fuera de las pruebas en R y un análisis como el de #19 tendría
  que reescribirlas.

## Implicancia

Cuando llegue la base nacional de 2026, las alertas se encienden en todos los
territorios sin cambiar el código de las alertas: el corte 2026 pasa a ser el
vigente nacional y su universo, el país entero. Los dos límites que esta
decisión dejaba abiertos se resolvieron en la sesión 35
(`20261211_decision_pulido_motor.md`): el paso 32 tolera una
`COBERTURA_PARCIAL` vacía, con la prueba `tests/test_cobertura_vacia.R`, y la
tabla muestra 50 filas con un botón «Mostrar 50 más» (en el último tramo,
las que quedan). Con varios años parciales, la serie de un corte parcial
usaría solo los años nacionales anteriores.

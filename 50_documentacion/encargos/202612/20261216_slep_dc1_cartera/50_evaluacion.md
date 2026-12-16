# Evaluación: SLEP con traspaso 2027 con la regla de cartera D-C1

(fuente: `50_documentacion/encargos/202612/20261216_slep_dc1_cartera/50_log.md` leído completo, 618 líneas, en el commit `docs(log)` `b7e425a`)

Sesión redactora del 2026-12-16 (sesión 36). Meta cumplida. T1 (`56164f4`) instaló el parche: el paso 30 toma el año de traspaso de `agno_mes_traspaso_educ` y se detiene si alguno no es numérico, y la decisión del 2026-12-16 quedó revisada. T2 (`84930c0`) regeneró el motor y la vista con R 4.5.2. Frente a lo publicado antes de los SLEP 2027 (`cdec05a`), el motor pasa de 36 a 45 SLEP, con 9 nuevos y 720 RBD agregados, y las filas previas quedan idénticas. La vista conserva los 36 SLEP previos y su referente municipal baja a 936 en Educación Básica 2016, con la regla que aceptó el titular (D36-5). El conjunto de los nueve códigos tiene el md5 `af0f5c2f…` (fuente: log, 🔒1 en T2 y en FASE R sobre los blobs). Ocho invariantes en PASA, las cinco pruebas en verde, las ocho calibraciones con sus esperados y FASE R APROBADO CON ADVERTENCIAS (4 ADVIERTE). Duración: 13 minutos (fuente: ficha del log).

Tres observaciones:

- **A-04 queda resuelta.** Los nueve nombres y las 48 comunas de la decisión revisada coinciden con el `sleps_chile.parquet` que regeneró T2: Antofagasta, del Litoral, del Reloncaví, Hanga Roa, La Quebrada, Los Cerezos, Los Copihues, Talagante y Valle Cachapoal (fuente: lectura del parquet de la estación en el contenedor de la sesión redactora, después del encargo).
- **Compuerta D-C1 cumplida.** Los tres productos dan 45 SLEP, 9 con traspaso 2027, 48 comunas 2027 y el md5 `af0f5c2f0c6c7f2f3552cdde8e851c97` (fuente: los `sleps_chile.parquet` de `slep_categoria_desempeno`, `slep_idps` y `slep_simce_adecuado` de la estación, leídos en el contenedor de la sesión redactora después del encargo). Pueden publicarse juntos.
- **Disciplina de tandas.** EP-01 a EP-03 repiten las desviaciones del encargo `20261216_slep_traspaso_2027_bis`: leer el encargo sin `limit` y juntar llamadas dependientes en el arranque. EP-04 y EP-05 son ediciones del log rechazadas por anclas repetidas, con 6 llamadas extra y sin efecto. La regla propuesta en EP-01 (pasar siempre `limit=200` en la lectura previa) y la de EP-05 (anclar en la última línea `obtenido:` junto con la anterior que sea única) van a #26.

Pasos siguientes: el titular commitea esta evaluación y publica este producto junto con `slep_idps` y `slep_simce_adecuado`; después revisa en los sitios los nueve SLEP con traspaso 2027, sin Chacabuco ni Los Viñedos.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| EP-01 | confirma | ejecucion | lectura_agrupada | no_aplica | otro | revision_regla | se repite de `20261216_slep_traspaso_2027_bis` (EP-01); va a #26 |
| EP-02 | confirma | ejecucion | medicion_en_tanda | no_aplica | otro | ninguna | sin costo |
| EP-03 | confirma | ejecucion | medicion_en_tanda | no_aplica | otro | ninguna | sin costo; el md5 coincidió |
| EP-04 | confirma | ejecucion | edicion_del_log | no_aplica | otro | ninguna | una llamada extra |
| EP-05 | confirma | ejecucion | edicion_del_log | no_aplica | otro | revision_regla | cinco llamadas extra; se repite de `20261216_slep_traspaso_2027_bis` (EP-05); va a #26 |

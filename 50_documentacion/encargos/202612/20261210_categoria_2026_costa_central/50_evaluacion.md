# Evaluación: categoria_2026_costa_central

(fuente: `50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_log.md` leído completo, 639 líneas, igual al reporte)

Sesión redactora del 2026-12-10 (sesión 34). La meta se cumplió en 16 minutos: T1, T2 y T3 completadas (14ba0cc, dc460a7, 3b4c4ae), FASE R en APROBADO CON ADVERTENCIAS con un solo ADVIERTE (R-21) y los siete invariantes en PASA. El registro de errores trae seis filas, todas de origen `ejecucion` (EP-01 a EP-06). No hay filas de `encargo`, `protocolo` ni `entorno`, y ninguna cambia de tipo. Por eso la tabla de abajo no tiene filas. Cinco observaciones:

- **Las hipótesis de Windows quedaron medidas en la estación.** La simulación del redactor corrió en Linux y en el encargo quedaron como hipótesis. En la estación el payload salió idéntico en el resto del país con R 4.6.2 (`resto identico / agregadas 8 2 73 / vigente 2019 / parcial 2026 503 Costa Central`, sobre el disco y sobre el blob commiteado). M-DERIVA dio `distintas 0` con Babel 8.1.5 sobre Node 26, la calibración disparó (`distintas 146`) y la sonda dio `comparadas: 7 | difieren: 0`. Ninguna medición tomada en Linux quedó dada por buena sin volver a medirse en Windows.
- **R-21 se confirma como ADVIERTE.** Las faltas de forma no tocaron la meta ni los invariantes. Repararlas exigiría editar evidencia del log. La fila de la tabla de FASE R dice «EP-01 a EP-05» porque EP-06 ocurrió después de escribirla. El registro del Cierre sí la trae, así que no falta ninguna fila.
- **La medición en la tanda de otra se repite.** EP-03, EP-04 y EP-06 son del mismo tipo que las filas de E4a-1, E4a-2 y E4b del kit. La prevención tiene que ser mecánica (un gancho que rechace dos `medir.R`, o una edición del log, en la misma tanda) y corresponde a una sesión BIBLIOTECA. Sin fila: el tipo y el origen son los correctos.
- **EP-05 fue un riesgo real que no se materializó.** Un reemplazo con texto provisional (`PLACEHOLDER_NO_USAR`) falló por ancla inexistente. Si hubiera encontrado el ancla, habría borrado líneas del log. La relectura antes de editar, que el propio ejecutor valora en el sondeo, es la regla que lo contuvo.
- **El punto 13 del Cierre lista las intervenciones fuera de orden.** Las aprobaciones (10:58:18, hora de cierre de FASE 0) van antes que el cambio a modo automático (10:55:10). Es solo de forma y no hace falta corregirlo.

Pasos siguientes: el titular commitea esta evaluación y publica (`git push`). Después revisa visualmente el sitio en Costa Central, en Viña del Mar y en la comparación, en escritorio y en iPhone. Quedan para el traspaso el contrato v2 de `categoria_rbd_contrato.parquet`, la suite de documentación y `gobernanza_datos.md` (siguen en 2016-2019) y el destino de D-S33-10.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|

# Evaluación: alertas_motor

(fuente: `50_documentacion/encargos/202612/20261210_alertas_motor/50_log.md` leído completo, 572 líneas, igual al reporte)

Sesión redactora del 2026-12-10 (sesión 34). La meta se cumplió en 10 minutos: T1 y T2 completadas (71e2d7e, 061046e), los siete invariantes en PASA y las 100 mediciones con su esperado. El resto del payload quedó idéntico, el bloque `alertas` trae 73 filas y 11 en alerta, y las tres pruebas están en verde, todo medido en la estación (fuente: log, FASE 2 y FASE R). El registro de errores trae cuatro filas: dos de origen `ejecucion` (EP-01 y EP-02) y dos de origen `protocolo` (DP-01 y DP-02); ninguna de `encargo` ni de `entorno`. La tabla lleva una fila por cada fila `protocolo`; las dos de `ejecucion` quedan confirmadas sin fila. Cuatro observaciones:

- **La duda del log se responde que sí: el trabajo se conserva.** EP-01 fue una línea `dato:` insertada en medio de un bloque `medir:` y quitada en la llamada siguiente. El bloque quedó como lo escribe `medir.R`, la paridad de `esperado:` y `obtenido:` cuadra (100 y 100) y el `docs(log)` es posterior a las dos ediciones. Es una falta a la autorización 8, bien registrada, pero no altera evidencia ni cifras. Por eso el veredicto de FASE R se lee como APROBADO CON ADVERTENCIAS en esta evaluación (R-18 pasa de BLOQUEA a ADVIERTE); el log no se edita.
- **El patrón de edición del log se repite.** EP-01 es del mismo tipo que EP-05 del encargo `20261210_categoria_2026_costa_central` (un reemplazo con ancla equivocada). La regla que propone el ejecutor, anclar toda edición del log en sus últimas líneas, es mecanizable: corresponde a una sesión BIBLIOTECA. Sin fila: el tipo y el origen son los correctos.
- **Las dos filas de protocolo se confirman** y van a la sesión BIBLIOTECA con las del encargo de ordenación de la sesión 33 (DP-01 es la misma regla de pre-registro de commits).
- **Lo que el encargo no midió** sigue como pendiente del titular: la revisión visual de la pestaña (tarjetas, filtro, tabla y aviso), en escritorio y en iPhone. Quedan también las tres precisiones de las reglas por confirmar, el paso 32 con la cobertura parcial vacía, la tabla sin tope de filas y la trayectoria de media con 2016.

Pasos siguientes: el titular commitea esta evaluación y publica (`git push`); después revisa la pestaña publicada.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| DP-01 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | el pre-registro a mano del commit (esperado con `<hash>` y obtenido en ediciones separadas) costó una edición por commit sin evitar un riesgo; es la misma fila DP-01 de la ordenación de la sesión 33 |
| DP-02 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | la lectura B-P de un parche que la sesión redactora ya revisó costó siete llamadas extra sin hallazgo; podría hacerla la sesión redactora sobre el parche y declararla en el anexo |

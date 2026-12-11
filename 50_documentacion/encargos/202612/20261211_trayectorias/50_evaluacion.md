# Evaluación: vista de trayectorias

(fuente: `50_documentacion/encargos/202612/20261211_trayectorias/50_log.md` leído completo, 602 líneas en el commit `docs(log)` `36a27da`, igual al reporte)

Sesión redactora del 2026-12-11 (sesión 35). La meta se cumplió en 13 minutos: T1 y T2 completadas (`510c106` y `ee681fe`), los siete invariantes en PASA y las 112 mediciones con su esperado, 108 por `medir.R` y 4 excepciones declaradas (fuente: log, FASE L). El payload del motor quedó idéntico al de partida (10 bloques, en disco y en el blob commiteado), el paso 35 publicó 36 SLEP con 254 filas y el referente con 7, las cuatro pruebas quedaron en verde y las calibraciones dispararon, entre ellas la de la salida plantada (`Cifras distintas en el SLEP 1303.`); el md5 de la vista commiteada es el del contenedor (fuente: log, FASE 2 y FASE R). Todo medido en la estación.

El registro de errores trae cinco filas: tres de origen `ejecucion` (EP-01 a EP-03) y dos de origen `protocolo` (DP-01 y DP-02). La tabla lleva una fila por cada una de `protocolo`, una por un defecto del encargo que el log no registró como fila (DE-01) y una por un error de ejecución sin fila (EP-04). Cuatro observaciones:

- **Por primera vez en cuatro encargos no hubo shell antes de `mktemp`** (fuente: log, FASE 0, dato de lecturas previas). La diferencia con los tres anteriores es la línea nueva del mensaje de lanzamiento, «La primera llamada a la shell es la de mktemp». Se mantiene en los próximos lanzamientos; el gancho de #26 sigue pendiente, porque un caso no prueba la regla.
- **Las imprecisiones de texto de A-3 son un defecto del encargo**, no solo un ADVIERTE: `texto_instalado_impreciso` (protocolo §4.2 punto 8). El parche instaló una línea sin cortar en el punto 1 de la decisión, dejó «(modelo de archivo único)» en el `README.md` aunque el sitio ahora sirve dos páginas y no tocó el comentario `run_all(from = 32)` de `00_run_all.R`, que no nombra la vista. Lo debió ver el revisor técnico, que leyó el `README.md` del parche. Se corrigen en #25, sin efecto en cifras.
- **La ficha no validó al primer intento** (`fase_r.advierte` 4 frente a las 3 filas ADVIERTE de la tabla, porque R-25 agrupa A-3 y A-4). Claude Code la corrigió por la rama permitida y lo declaró, pero no lo registró como error: es `ficha_invalida` (EP-04).
- **DP-01 y DP-02 se confirman.** El pre-registro manual de los commits costó seis llamadas sin evitar ningún desvío; va a la revisión del protocolo en #26 (que `medir.R` registre la primera línea del commit). La lectura de nombres en dos llamadas se mantiene: es una compuerta de gobernanza, y el tamaño del staging lo fijó este encargo (la plantilla de la vista).

Pasos siguientes: el titular commitea esta evaluación y publica (`git push`); después revisa el sitio publicado en escritorio y en iPhone: el enlace del encabezado del motor y la vista (grupo inicial de la región, cohortes, niveles, reproducción, orden, aviso de 2026 y enlace de vuelta).

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| DE-01 | corrige | encargo | texto_instalado_impreciso | tecnico | otro | ninguna | tres textos del parche quedaron imprecisos frente al resultado (línea sin cortar en la decisión, «modelo de archivo único» en el README, comentario de `from = 32`); FASE R los vio como A-3 sin registrarlos como defecto; se corrigen en #25 |
| EP-04 | corrige | ejecucion | ficha_invalida | no_aplica | otro | ninguna | la ficha declaró `fase_r.advierte: 4` contra 3 filas ADVIERTE; se corrigió por la rama permitida, pero no se registró como error |
| DP-01 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | tres commits con pre-registro manual en tres tandas cada uno, sin desvío; va a #26 |
| DP-02 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | ninguna | la lectura de nombres es compuerta de gobernanza; el tamaño del staging lo puso la plantilla de este encargo |

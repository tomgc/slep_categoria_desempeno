# Evaluación: base nacional 2026 y comunas que postergaron su traspaso

(fuente: `50_documentacion/encargos/202612/20261229_base_nacional_y_postergaciones/50_log.md` leído completo, 298 líneas, en el commit `docs(log)` `da313c3`)

Sesión redactora del 2026-12-29 (sesión 37). Meta cumplida, con las tres tareas completadas. T1 (`4fe87ad`) instaló el código, las dos bases nacionales, el archivo de postergaciones y las dos decisiones. T2 (`cdc93e1`) regeneró el motor y la vista. T3 (`b3476d3`) puso al día el contrato v2, la suite y los textos. Las 31 mediciones del log se hicieron con `medir.R`; dos salidas difieren de su esperado solo por un espacio final y se repitieron con el valor correcto. Los cinco invariantes dan PASA y las nueve pruebas pasan sobre el último commit. La FASE R quedó APROBADO CON ADVERTENCIAS: 0 BLOQUEA, 0 REPARA y 1 ADVIERTE. Duración: 5 minutos, sin intervenciones (fuente: ficha del log).

Verificado por la sesión redactora después del encargo:

- **Motor:** el `docs/index.html` commiteado es igual, bloque por bloque, al que la sesión redactora simuló y revisó en capturas: 10 de 10 bloques de datos y el HTML que los rodea. El md5 del archivo cambia porque cambia la compresión de los datos entre sistemas (fuente: decodificación de los dos archivos en el entorno de la sesión).
- **Vista de trayectorias:** md5 `18adb5dd0169de827d267be92f25bf69`, el de la simulación (fuente: `git show HEAD:docs/trayectorias.html | md5sum`).
- **Corrida en Windows:** era lo que faltaba comprobar al entregar el encargo, y da los mismos resultados que en Linux (fuente: los dos puntos anteriores y el anexo `50_pruebas.txt`).
- **Estado del repositorio:** 0 commits por traer y 5 por publicar, con el árbol limpio antes de esta evaluación (fuente: `git rev-list --left-right --count origin/main...HEAD` y `git status --short`).

Observaciones:

- **R-09 (ADVIERTE), aceptada.** El bloque transpilado se comparó con `33_app.jsx` por sus textos y no retranspilando, porque el encargo solo autoriza la red para `git fetch`. El cambio son dos frases, y el motor coincide con el simulado.
- **Duda de T3, el contrato v2 sin las alertas.** Se mantiene como está mientras el titular no diga otra cosa: ningún producto las lee hoy y el contrato señala dónde están las reglas. Se revierte agregando un parquet al paso 34.

Hallazgo posterior al encargo, resuelto el mismo día:

- **El año corregido de las cinco comunas no es el mismo en los productos hermanos.** El archivo de postergaciones anota 2028, el primer año posible. La sesión 37 de `slep_idps` leyó la Ley 21.040 (artículo décimo transitorio) y propone `2035-1`, el plazo máximo, que es como la planilla anota a Zapallar, El Carmen y Santo Domingo. Su simulación muestra que con 2028 el paso equivalente de `slep_idps` se detendría en enero, al pasar el año en curso a 2027 (fuente: conversación de esa sesión, leída el 2026-12-29). En este proyecto la diferencia no cambia ninguna cifra, porque la comuna sale del SLEP mientras su fila exista, sin mirar el año corregido (fuente: `30_procesamiento/30_construir_auxiliares.R`, bloque de postergaciones). Los tres productos tienen que usar el mismo archivo: el titular decidió `2035-1` el 2026-12-29, y el cambio va en un commit aparte de este encargo. El artículo de la ley se leyó después completo y confirma el plazo.
- **Lugar del archivo.** El traspaso v38 de `slep_simce_adecuado` (D38-5) lo deja para el repositorio común de bases. Mientras no esté ahí, cada producto lleva una copia idéntica, igual que con la planilla.

Pendientes:

- Llevar el archivo, idéntico, a `slep_idps` y `slep_simce_adecuado`. Ninguno de los dos lo tiene al 2026-12-29 (fuente: `ls` de `20_insumos/auxiliares/` en los dos repositorios).
- Mirar el motor en pantalla (titular) y publicar los tres productos juntos.
- Calbuco y Requínoa: agregar su fila si hay una resolución que acoja la apelación.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| EP-01 | confirma | ejecucion | esperado_mal_transcrito | no_aplica | otro | checklist | el esperado termina en un espacio, fácil de perder al copiar; en los próximos encargos la medición no debe terminar en espacio |
| EP-02 | confirma | ejecucion | comando_fuera_de_forma | no_aplica | otro | ninguna | una llamada extra, sin efecto en las mediciones |

# Evaluación: Categoría 2026 en los ocho SLEP de la Región de Valparaíso

(fuente: `50_documentacion/encargos/202612/20261218_cobertura_2026_region_valparaiso/50_log.md` leído completo, 626 líneas, en el commit `docs(log)` `f755961`)

Sesión redactora del 2026-12-18 (sesión 36). Meta cumplida. T1 (`482d495`) instaló el parche: `COBERTURA_PARCIAL` de 2026 con los ocho SLEP de la región, el bloque 4bis del paso 31 (lectura de las fichas del portal), dos celdas del spot-check, la reapertura en el `.gitignore`, dos filas de autorizados y la decisión D36-20. Además versionó los dos archivos de fichas sin cambio. T2 (`b2fab60`) regeneró el motor y la vista. En el payload, las filas de `<H0>` siguen idénticas en todos los bloques, incluidas las 73 alertas de Costa Central, y solo se agregan filas de 2026 en los siete SLEP nuevos: 336 por RBD, 56 territoriales, 8 sin vigente y 336 alertas. Las 336 filas por RBD coinciden con su ficha. La vista suma 14 puntos de 2026 en esos siete SLEP, sin otro cambio (fuente: log, 🔒1 en T2 y en FASE R sobre el blob commiteado). Los ocho invariantes dan PASA y las cinco pruebas del arnés dan verde. FASE R quedó APROBADO CON ADVERTENCIAS, con 6 ADVIERTE y ningún REPARA. Duración: 13 minutos (fuente: ficha del log).

Verificado por la sesión redactora después del encargo:

- **Alcance de los commits:** T1 toca las ocho rutas previstas (977 inserciones, 7 eliminaciones) y T2 solo `docs/index.html` y `docs/trayectorias.html` (fuente: `git show --stat 482d495 b2fab60` en la estación).
- **Código y fichas:** los seis archivos de código y documentación y los dos archivos de fichas en `HEAD` tienen los md5 de §3 (fuente: `git show HEAD:<ruta> | md5sum` en la estación).
- **Motor y vista:** el `docs/index.html` commiteado es igual, bloque por bloque, a la simulación de la sesión redactora y a la vista previa que recibió el titular: 10 de 10 bloques del payload y el HTML fuera del payload. El objeto `DATA` de `docs/trayectorias.html` también es igual al de la simulación (fuente: decodificación de los dos archivos en el entorno de la sesión).
- **Atribución:** `c0d6c65..HEAD` no trae atribución a la herramienta (fuente: `git log` filtrado, 0 coincidencias).
- **Commits por publicar:** hay 4 sobre `origin/main` antes de esta evaluación (fuente: `git rev-list --left-right --count "@{u}...HEAD"`, `0 4`).

Observaciones:

- **Disciplina de lectura y tandas.** Los errores EP-01 a EP-08 son de forma:
  - EP-01: primer tramo de lectura sin `limit=200`. Es la quinta corrida seguida con este error, aunque el encargo lo pedía en forma explícita para el primer tramo.
  - EP-02: una búsqueda con Glob para ubicar el encargo.
  - EP-03, EP-04, EP-06 y EP-08: tandas agrupadas.
  - EP-05 y EP-07: anclas repetidas al editar el log.

  Ninguno cambió una medición. La regla escrita no basta para EP-01, así que va a #26 para resolverlo en el arranque, por ejemplo con el mensaje de lanzamiento.
- **Relectura parcial en FASE R (R-10).** Dos diffs se releyeron en forma parcial, porque su contenido completo ya se había leído en T1 sobre el mismo blob. La coherencia quedó verificada con `git grep` y con las líneas del paso 31. Se acepta: es la misma familia que el DP-01 de los encargos anteriores.
- **Protocolo.** DP-01 propone que la edición del `obtenido:` de un commit vaya junto con la medición siguiente. DP-02 observa que 🔒1 corrió cuatro veces sobre el mismo contenido (unos 2 minutos). Las dos van a #26.
- **Comentario de `10_utils/10_categoria.R`.** Atribuye el primer archivo de fichas a la «sesion 33», y es de la sesión 34. Lo señaló el revisor de la auditoría de redacción, fuera del alcance de este encargo, y se corrige en el próximo que toque ese archivo.

Pendientes:

- El 2026 de las fichas no tiene otra fuente con qué contrastarlo. Cuando llegue la base nacional 2026, se coteja con ella y las fichas se retiran.
- La cobertura por región y la referencia regional (opción 2 de D36-20) esperan una maqueta aprobada.
- Siguen abiertos el contrato v1 sin el bloque `alertas` (#25) y el separador « · » de las otras vistas.

Pasos siguientes: el titular commitea esta evaluación y publica (`git push`), con lo que salen los cinco commits; luego borra la carpeta temporal del encargo.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| EP-01 | confirma | ejecucion | lectura_agrupada | no_aplica | otro | revision_regla | primer tramo sin `limit`, quinta corrida seguida pese a la regla explícita; va a #26 |
| EP-02 | confirma | ejecucion | otro | no_aplica | otro | ninguna | búsqueda innecesaria; sin costo |
| EP-03 | confirma | ejecucion | otro | no_aplica | otro | ninguna | sin costo |
| EP-04 | confirma | ejecucion | medicion_en_tanda | no_aplica | otro | ninguna | sin costo |
| EP-05 | confirma | ejecucion | edicion_del_log | no_aplica | otro | revision_regla | ancla repetida; se repite en los encargos anteriores; va a #26 |
| EP-06 | confirma | ejecucion | otro | no_aplica | otro | ninguna | sin costo |
| EP-07 | confirma | ejecucion | edicion_del_log | no_aplica | otro | ninguna | dos llamadas extra |
| EP-08 | confirma | ejecucion | otro | no_aplica | otro | ninguna | sin costo |
| DP-01 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | tres llamadas extra; va a #26 |
| DP-02 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | 🔒1 repetido sobre el mismo contenido; va a #26 |

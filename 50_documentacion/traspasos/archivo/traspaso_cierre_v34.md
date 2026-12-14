# Traspaso de cierre: slep_categoria_desempeno v34

## 1. Identificación

- **Proyecto:** slep_categoria_desempeno
- **Versión:** v34
- **Fecha:** 2026-12-11
- **Sesión:** 34, CONTINUATION, en la estación Windows (`estacion_windows`), del 2026-12-10 al 2026-12-11. Foco: publicar la Categoría 2026 de Costa Central (#15), la pestaña Alertas (#20), la presentación de resultados 2026 de la Región de Valparaíso (#19) y los nombres canónicos en el motor (#21).
- **Entorno:** chat con la carpeta `C:\GitHub` conectada (mediciones, decisiones, redacción y evaluación de encargos, recolección en el navegador integrado, presentación como artifact) + Claude Code lanzado con herdr (tres encargos). Modelo configurado en el chat: `claude-opus-5-5`. El contexto del chat se compactó dos veces.
- **Normativos usados:** `POLITICA_PROYECTO.md` con encabezado `> **Versión 6.8 — vigente.** Documento maestro único de arquitectura y`; `SETTINGS_Y_PROMPTS_OPERACIONALES.md` con encabezado `> **Versión 53.** Emitida con la POLITICA 6.8 por el encargo` (kit y `activa/` idénticos, medido con `cmp` en la sesión 34). Protocolo de encargos v1.16.
- **Archivos principales modificados:** `10_utils/10_configuracion.R`, `10_utils/10_alertas.R` (nuevo), `30_procesamiento/30_construir_auxiliares.R`, `31_leer_normalizar.R`, `32_agregar_territorial.R`, `33_generar_html.R`, `33_app.jsx`, `33_motor_template.html`, `docs/index.html`, `tests/` (`auditar_cifras.R`, `auditar_cifras_helpers.R`, `spot_check_publicado.R`, `test_alertas.R` nuevo), `README.md`, `.gitignore`, `20_insumos/cdb_2026.xlsx` y `20_insumos/cdm_2026.xlsx` (versionados), `50_documentacion/activa/50_datos_versionados_autorizados.md`, `50_documentacion/activa/50_excepciones_estructura.md`, tres decisiones nuevas en `50_documentacion/activa/decisiones/` (`20261210_decision_vigencia_por_territorio.md`, `20261210_decision_alertas_motor.md`, `20261210_decision_nombres_canonicos.md`), `50_documentacion/presentaciones/50_presentacion_categoria_desempeno_2026_region_valparaiso.html` (nuevo) y tres expedientes en `50_documentacion/encargos/202612/`. Fuera de git (ignorados): `20_insumos/20261210_dep_cd_basica_2019_2026.xlsx`, `20_insumos/20261210_dep_cd_media_2019_2026.xlsx` y `20_insumos/20261210_portal_cd_2026_slep_region_valparaiso.tsv`.

## 2. Resumen ejecutivo

Tres encargos a Claude Code (protocolo v1.16), los tres con la meta cumplida, FASE R en APROBADO CON ADVERTENCIAS y siete invariantes en PASA. El motor publica 2026 como año vigente en Costa Central y 2019 en el resto del país, con aviso de cobertura parcial, y el payload del resto del país quedó idéntico (#15). Además tiene la pestaña Alertas con siete reglas sobre la serie con su hueco 2020-2025 (#20) y los nombres canónicos de las 345 comunas y de los 73 establecimientos de Costa Central (#21). El titular revisó el sitio publicado en escritorio y en iPhone y lo aprobó. La presentación de resultados 2026 de la Región de Valparaíso se construyó como HTML autocontenido y quedó versionada (#19). La DEP entregó las bases 2019 y 2026 de Costa Central, con el SLEP y los particulares subvencionados: las 72 categorías 2026 del SLEP coinciden con lo recopilado y las 173 de 2019 con las bases oficiales. Su ingesta como fuente canónica se hace con la base nacional, que la Agencia libera la semana del 2026-12-14 (#22). Se registraron 5 errores del asistente.

## 3. Estado al cierre

**Funciona:** el motor publicado trae 2026 vigente en Costa Central, la pestaña Alertas y los nombres canónicos. Las pruebas están en verde y el resto del payload quedó idéntico en cada encargo (fuente: logs de los tres expedientes, FASE 2 y FASE R, leídos completos en la sesión 34). El buscador funciona con y sin tildes, y el sitio se ve bien en escritorio y en iPhone (fuente: revisión del titular en el sitio publicado, 2026-12-11). `main` en `39b3fa8` (previo al commit de cierre), `0 0` contra `origin/main` (fuente: `git rev-parse --short HEAD` y `git rev-list --left-right --count @{u}...HEAD`, sesión 34).

**No funciona / pendiente:** la I10 sigue con el bloque 6 pendiente (#16); no bloquea el cierre (D-52). Los demás SLEP siguen en 2019 hasta la base nacional (#22).

**Delta respecto a v33:** se cierran #15 (primera parte), #18 (la carpeta ya no está vacía: es el expediente del encargo de #15), #19, #20 y #21. Se abren #22 a #26. Hay 18 commits entre `079885d` y `39b3fa8` (fuente: `git log --oneline 079885d..HEAD | wc -l`, sesión 34).

## 4. Registro detallado de cambios

### 4.1 Año vigente por territorio y Categoría 2026 de Costa Central publicada (#15, D-S33-9)

- **Archivos:** `10_utils/10_configuracion.R` (`ANIO_VIGENTE_NACIONAL`, `COBERTURA_PARCIAL`), `30_procesamiento/31_leer_normalizar.R`, `32_agregar_territorial.R`, `33_generar_html.R`, `33_app.jsx`, `33_motor_template.html`, `tests/auditar_cifras.R`, `tests/auditar_cifras_helpers.R`, `tests/spot_check_publicado.R`, `50_documentacion/activa/decisiones/20261210_decision_vigencia_por_territorio.md`; `.gitignore`, `20_insumos/cdb_2026.xlsx`, `20_insumos/cdm_2026.xlsx` y `50_documentacion/activa/50_datos_versionados_autorizados.md`; `docs/index.html`.
- **Categoría:** Pipeline R; Gobernanza de datos.
- **Verificación:** el resto del país quedó idéntico, con vigente 2019 y 2026 parcial en Costa Central; M-DERIVA en `distintas 0` con la calibración disparando; la sonda de entorno en `comparadas: 7 | difieren: 0` (fuente: `50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/50_log.md`, 639 líneas, y `50_evaluacion.md`).
- **Commits:** `053656f` (encargo), `14ba0cc` (T1), `dc460a7` (T2), `3b4c4ae` (deploy), `9edd5aa` (log), `c5a1b16` (evaluación).

### 4.2 Pestaña Alertas en el motor (#20)

- **Archivos:** `10_utils/10_alertas.R` (nuevo), `10_utils/10_configuracion.R` (`ANIO_ALERTAS_DESDE`), `30_procesamiento/33_app.jsx`, `33_generar_html.R`, `33_motor_template.html`, `README.md`, `tests/test_alertas.R` (nuevo), `50_documentacion/activa/decisiones/20261210_decision_alertas_motor.md`, `docs/index.html`.
- **Categoría:** Diseño UI — Motor base y diseño.
- **Qué y por qué:** mockup aprobado por el titular en Claude Design. Hay siete alertas (Insuficiente en 4, 3 y 2 o más evaluaciones seguidas; sin categoría tras 2 o más en Insuficiente; recaída; primer descenso a Insuficiente; descenso sostenido), con tarjetas que filtran la tabla. Los territorios con vigente 2019 muestran un aviso sin alertas.
- **Verificación:** el bloque `alertas` trae 73 filas, 11 de ellas en alerta; las tres pruebas en verde, con el resto del payload idéntico (fuente: log del expediente `20261210_alertas_motor`, 572 líneas, y `50_evaluacion.md`).
- **Commits:** `f84c54f` (encargo), `71e2d7e` (T1), `061046e` (deploy), `b2afc69` (log), `d0a0121` (evaluación).

### 4.3 Presentación de resultados 2026, Región de Valparaíso (#19)

- **Archivos:** `50_documentacion/presentaciones/50_presentacion_categoria_desempeno_2026_region_valparaiso.html` (nuevo, autocontenido con fuentes gobCL y logo embebidos) y la fila `50_documentacion/presentaciones/` en `50_documentacion/activa/50_excepciones_estructura.md`.
- **Categoría:** Documentación de proyecto.
- **Qué y por qué:** el titular la presenta. Tiene seis vistas, entre ellas la de los Servicios Locales de la región y las de comunas de Costa Central contra los particulares subvencionados. Va versionada en `50_documentacion/` porque `40_salidas/` está ignorado. La fuente de los otros cinco SLEP es la recopilación del portal (`20261210_portal_cd_2026_slep_region_valparaiso.tsv`, 271 RBD).
- **Verificación:** 15 de 15 controles de cifras y listas contra las fuentes, y nombres de Costa Central contra `caracterizacion_establecimientos.xlsx` (fuente: `verificar_final.R` y cotejo de nombres, sesión 34). En la sesión 34 se confirmó además que el par `['Escuela Paul Harris',1698]` está en el archivo versionado (fuente: `grep`).
- **Commit:** `791bce4`.

### 4.4 Nombres canónicos en el motor (#21)

- **Archivos:** `30_procesamiento/30_construir_auxiliares.R` (bloque 1b), `30_procesamiento/33_app.jsx` (sin `fmtNombrePropio`; búsqueda sin tildes con `paraBuscar`), `33_motor_template.html`, `50_documentacion/activa/decisiones/20261210_decision_nombres_canonicos.md`, `docs/index.html`.
- **Categoría:** Datos y normalización.
- **Qué y por qué:** las comunas toman `nom_comuna_formato` de `20261126_directorio_slep_total_comuna.xlsx` y los 73 establecimientos de Costa Central toman el nombre de `caracterizacion_establecimientos.xlsx`; el resto del país sigue con el directorio oficial. El alcance lo aprobó el titular (alcance A); la ingesta de la DEP va con la base nacional.
- **Verificación:** 7 de 7 invariantes y 101 mediciones con su esperado; cotejo de nombres del payload contra los auxiliares con 0 diferencias; revisión visual del titular aprobada (fuente: log del expediente `20261210_nombres_canonicos`, 560 líneas, y `50_evaluacion.md`).
- **Commits:** `3f80c32` (encargo), `09c3c06` (T1), `a229dd2` (deploy), `f0a6c24` (log), `39b3fa8` (evaluación).

### 4.5 Cotejo de los archivos de la DEP (#22, sin versionar)

- **Archivos (ignorados):** `20_insumos/20261210_dep_cd_basica_2019_2026.xlsx` (121 filas) y `20_insumos/20261210_dep_cd_media_2019_2026.xlsx` (54 filas), md5 `8df58b9e…` y `241ff3df…`.
- **Verificación:** las 72 categorías 2026 del SLEP coinciden con `cdb_2026` y `cdm_2026`. Nuestra fuente trae una fila de más, Colegio Maitencillo (RBD 1875) en media, sin categoría. Las 173 categorías 2019 coinciden con las bases oficiales, y las columnas internas de la DEP son consistentes en 175 de 175 filas (fuente: `comparar.R` y `sintesis.R`, sesión 34). La lista de los 15 establecimientos de Costa Central que suben de categoría y la del único que mantiene Alto (RBD 1700) coinciden en tres fuentes: la DEP, las bases oficiales y el motor publicado (fuente: `verificar_mejoran.R`, `verificar_motor.R` y `alto_alto.R`, sesión 34).

## 5. Backlog acumulativo

Entradas 112 a 116 en `50_documentacion/activa/backlog_acumulativo.md` (numeración provisional; la fija el ejecutor).

## 6. Bugs de la sesión

Ningún bug de código del proyecto. Los errores de ejecución de Claude Code (mediciones en la misma tanda, ediciones del log) son del protocolo y van al kit (#26).

## 7. Aprendizajes y restricciones

1. **Un entregable visual se verifica en el medio donde se ve.** El deck de Claude Design se dio por bueno con una vista previa local y en el visor real se desarmó; se rehízo como HTML autocontenido.
2. **Todo nombre de establecimiento sale de `caracterizacion_establecimientos.xlsx`, incluso uno mencionado al margen.** Dos veces en la sesión se dio un nombre sin leerlo del auxiliar (la presentación y la respuesta sobre Alto); la segunda fue en un dato sensible. Un nombre que no aparece en la salida citada es una cifra sin respaldo.
3. **La recopilación ficha por ficha del portal es fiel a la Agencia para Costa Central.** 72 de 72 categorías 2026 coinciden con la DEP. Para los otros cinco SLEP no hay todavía con qué contrastar.
4. **Un entregable para presentar no viaja desde `40_salidas/`.** Esa carpeta está ignorada, así que los entregables que se versionan van a `50_documentacion/presentaciones/`, con el prefijo `50_` y su fila de excepción.
5. **Los pendientes se nombran por su contenido.** Un número suelto («#15», «#19») no le dice nada al titular; se cita el número junto al tema.

## 8. Decisiones de diseño

- **D-S34-1 (vigencia por territorio):** `ANIO_VIGENTE_NACIONAL <- 2019L` y `COBERTURA_PARCIAL` con 2026 para Costa Central. Cuando llegue la base nacional, basta con mover 2026 a `ANIO_VIGENTE_NACIONAL` y vaciar `COBERTURA_PARCIAL` (detalle en `20261210_decision_vigencia_por_territorio.md`).
- **D-S34-2 (alertas):** siete reglas. Dentro de una racha de Insuficiente, toda ausencia interrumpe sin cortar: la racha se marca «con interrupción» y conserva su gravedad. Las alertas se encienden desde `ANIO_ALERTAS_DESDE` (detalle en `20261210_decision_alertas_motor.md`).
- **D-S34-3 (nombres canónicos, alcance A):** comunas y establecimientos de Costa Central desde los auxiliares; los demás SLEP y los nombres de región quedan fuera de alcance (detalle en `20261210_decision_nombres_canonicos.md`).
- **D-S34-4 (presentaciones):** las presentaciones versionadas van en `50_documentacion/presentaciones/`.
- **D-S34-5 (DEP):** los archivos de la DEP serán la fuente canónica 2026 de Costa Central, con los particulares subvencionados. Se ingieren junto con la base nacional, no antes. Alternativa descartada: ingerirlos en el encargo de nombres canónicos.

## 9. Constantes y parámetros

Vigentes en `10_utils/10_configuracion.R`: `ANIO_VIGENTE_NACIONAL <- 2019L`, `COBERTURA_PARCIAL <- list(...)` (2026 en Costa Central), `ANIO_ALERTAS_DESDE <- 2026L`. En `30_procesamiento/31_leer_normalizar.R`: `ANIOS_BASICA <- c(2016:2019, 2026L)`, `ANIOS_MEDIA <- c(2017:2019, 2026L)` (fuente: `grep` en la estación, sesión 34).

## 10. Arquitectura de archivos

Escáner regenerado en este cierre. Cambios de estructura: `50_documentacion/presentaciones/` (nueva, con su fila de excepción), `10_utils/10_alertas.R`, `tests/test_alertas.R`, `20_insumos/cdb_2026.xlsx` y `cdm_2026.xlsx` versionados con su reapertura `!` en el `.gitignore`, y tres expedientes en `50_documentacion/encargos/202612/`.

## 11. Pendientes y ruta sugerida

### Inventario

| # | Descripción | Tipo | Impacto | Dependencias | Complejidad | Precauciones y enfoque | Criterio de éxito sugerido |
|---|---|---|---|---|---|---|---|
| 22 | Base nacional 2026 y archivos de la DEP como fuente canónica, con los particulares subvencionados. Incluye extender 2026 a todos los SLEP (segunda parte de #15), los demás SLEP con nombre del directorio y el paso 32 con `COBERTURA_PARCIAL` vacía | funcionalidad y datos | alto | la Agencia libera la base nacional la semana del 2026-12-14 | alta | encargo a Claude Code: mover 2026 a `ANIO_VIGENTE_NACIONAL` y vaciar `COBERTURA_PARCIAL`; filas autorizadas de los archivos nuevos con su medición de R3 y la línea `!`; cotejar DEP y base nacional antes de reemplazar | payload contra base nacional y DEP, 0 diferencias por RBD × nivel; particulares subvencionados de Costa Central con 2019 y 2026; aviso de cobertura parcial retirado |
| 24 | Pulido del motor: confirmar las 3 precisiones de las reglas de Alertas, trayectoria de media que muestra 2016, tabla de Alertas sin paginación, nombres de región sin tildes | corrección | medio | decisión del titular sobre las 3 precisiones | media | un encargo; empezar por la decisión del titular; `nombre_region` del directorio para las regiones | las 3 precisiones escritas en la decisión de alertas; media sin 2016; tabla con tope de filas; regiones con tilde |
| 23 | Recopilación 2026 del portal de los otros cinco SLEP de la región, conservada (`20_insumos/20261210_portal_cd_2026_slep_region_valparaiso.tsv`, 271 RBD; 2016-2019 validado con 0 diferencias en 1058 comparaciones) | insumo | bajo | base nacional | baja | sin acción hasta la base nacional | se usa o se reemplaza al llegar la base |
| 25 | Documentación: contrato v2, suite de documentación, `gobernanza_datos.md` con 2016-2019, D-S33-10 | documentación | medio | ninguna | media | precisar el alcance de cada uno al abrir | cada documento al día con el motor publicado |
| 16 | Bloque 6 de la ordenación (D-S33-8) | deuda técnica | medio | #17 o el bash de Git en el `PATH` de R | media | medir en FASE 0 que el inventario corre | I10 `PASA - exigible: si` |
| 17 | Arreglar en el kit la llamada a `bash` de `95_inventariar_versionado.R` y de la I10 en Windows | deuda del kit, BIBLIOTECA | medio | kit | baja | no pivotar desde este repo | el inventario corre en `estacion_windows` sin tocar el `PATH` |
| 26 | Reglas de encargos al kit: pre-registro de commits (DP-01, visto en tres encargos), mediciones y ediciones del log en la misma tanda (EP de los tres encargos), lectura B-P de un parche ya revisado (DP-02) | deuda del kit, BIBLIOTECA | medio | kit | media | prevención mecánica (gancho o control de `medir.R`), no más texto | el protocolo o `medir.R` rechazan el caso |
| 6 | Re-clonar el Mac (historial reescrito en v27) | deuda heredada, manual | bajo | acceso al Mac | baja | antes del pull: respaldar su `CLAUDE.md` local | Mac sin hashes previos a v27 |
| 9 | Hermanos: medir `--fg-3` y `--border-2` | observación externa | fuera de este repo | sesiones de esos repos | baja | sin cambio | medido allá |
| 11 | PAT-14 al catálogo | gobernanza, BIBLIOTECA | medio | kit | baja | sin cambio | entrada PAT-14 vigente |
| 12 | `10_locale.R` desfasado en tres repos | deuda del kit, BIBLIOTECA | medio | kit | baja | re-medir md5 antes de actuar | md5 igual a la plantilla |

### Evaluación de deuda técnica

Zonas frágiles: el bloque transpilado del template (M-DERIVA), dos fuentes de nombres (canónica en Costa Central, directorio en el resto) y el paso 32 con `COBERTURA_PARCIAL` vacía, que no se ha corrido nunca y es la ruta de #22.

### Auditoría de cierre (POLITICA 5.6, preguntas de cierre)

- 2. ¿El pipeline corre de cero sin intervención manual? → Sí: los encargos corrieron los pasos 30 a 33 con `rc 0` (fuente: logs de los expedientes).
- 6. ¿Outputs reproducibles e idempotentes? → Sí: el resto del payload quedó idéntico en cada encargo.
- 8. ¿Nombres sin tildes, ñ ni espacios? → Sí en todos los archivos nuevos.
- 10. ¿Versionado conforme? → No: bloque 6 pendiente (#16).

### Compuerta de dudas

| supuesto | predicado | medicion | destino |
|---|---|---|---|
| La segunda señal se lee en Safari de iPhone y en escritorio igual que en Chrome (heredada del v32) | leyenda con 5 alturas; Insuficiente abajo, Alto arriba; anillo del vigente | revisión del titular de la trayectoria en el sitio publicado | **registrada** |
| Los archivos de la DEP coinciden con la base nacional 2026 | 0 diferencias por RBD × nivel entre los dos archivos DEP y la base nacional | cruce en la FASE 0 del encargo de #22 | **registrada** (#22) |
| La recopilación del portal de los otros cinco SLEP coincide con la base nacional 2026 | 0 diferencias por RBD × nivel entre el `.tsv` y la base nacional | cruce al llegar la base | **registrada** (#23) |
| Los 70 avisos de codificación de `suitedoc` no afectan a otros proyectos (heredada) | `generar_suite()` con `options(warn = 1)` da 0 avisos | corrida en `herramientas_dev` | **registrada** (alcance del kit) |

Resueltas en la sesión: la cat_2026 transcrita a mano de Costa Central coincide con la Agencia (72/72 contra la DEP); el buscador sin tildes y la pestaña Alertas en escritorio y iPhone (revisión del titular); el nombre del RBD 1698 en la presentación (`Escuela Paul Harris`, medido con `grep`).

### Ruta sugerida

1. #22 apenas la Agencia publique la base nacional (prioridad del titular).
2. Mientras tanto, #24: primero la decisión del titular sobre las 3 precisiones de las Alertas y después un encargo.
3. #25 y #16.
4. #17, #26, #11 y #12 en una sesión BIBLIOTECA.

## 12. Instrucciones específicas para la próxima sesión

- ⚠️ NO nombrar un establecimiento que no salga de la salida de un script sobre `caracterizacion_establecimientos.xlsx` o el directorio, tampoco al margen de una respuesta.
- ⚠️ NO dar un comando de terminal para abrir `claude`: el titular lo lanza con herdr; basta el bloque `→ Claude Code:`.
- ⚠️ NO dar por bueno un entregable visual con una vista previa sustituta: se mide en el visor real.
- ⚠️ NO reemplazar 2026 de Costa Central por la base nacional sin cotejarla antes con la DEP.
- ✅ ANTES de redactar el encargo de #22, leer `10_configuracion.R`, `31_leer_normalizar.R`, `32_agregar_territorial.R` y las tres decisiones de 2026-12-10.
- ✅ Citar los pendientes por su contenido, no solo por su número.
- 🔒 Cifras 2016-2019 sin cambio; nombres canónicos de Costa Central y de las comunas.
- 🔒 Segunda señal: alturas 7, 13, 19 y 25 px; colores sin cambio.

## 13. Fragmentos de código de referencia

La búsqueda sin tildes del motor (`33_app.jsx`): `paraBuscar = s => (s || '').normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase()`. Los guiones de verificación de la sesión (cotejo DEP y listas de cambio de categoría) no son entregables y no se versionan.

## 14. Reapertura

**Mensaje de apertura pre-armado:**

> Sesión 35, CONTINUATION: slep_categoria_desempeno. Lee los normativos en el orden de «Dónde vive cada normativo» (gobernanza/ del kit si está conectado; si no, 50_documentacion/activa/), nunca de la knowledge base. La carpeta del repo está conectada: lee completo 50_documentacion/traspasos/traspaso_cierre_v34.md y ejecuta el 0bis sobre el disco con GIT_OPTIONAL_LOCKS=0 en todo git de lectura. Todo lo que no midas en esta sesión es hipótesis. Estado: motor publicado con 2026 vigente en Costa Central, pestaña Alertas y nombres canónicos; archivos de la DEP en 20_insumos/ sin versionar, a la espera de la base nacional. Foco propuesto: si la Agencia ya publicó la base nacional 2026, #22 (ingesta con la DEP como fuente canónica de Costa Central y los particulares subvencionados); si no, #24 (pulido del motor), empezando por mi decisión sobre las 3 precisiones de las Alertas. Espero el acuse en pantalla con el 0bis medido y la ruta de la Fase C con recomendación explícita.

**Documentos para la próxima sesión:**

1. *Normativos* (no se adjuntan; carpeta conectada): `POLITICA_PROYECTO.md` (`> **Versión 6.8 — vigente.** Documento maestro único de arquitectura y`), `SETTINGS_Y_PROMPTS_OPERACIONALES.md` (`> **Versión 53.** Emitida con la POLITICA 6.8 por el encargo`).
2. *Opcionales:* la base nacional 2026 de la Agencia, si ya está publicada, en `20_insumos/`.
3. *Específicos:* ninguno que adjuntar; el traspaso v34 y los archivos de la DEP se leen desde la carpeta conectada.

**Nota final obligatoria:** si algún archivo listado cambió entre sesiones, adjuntar la versión más actualizada al abrir y avisarlo en el mensaje de apertura.

## 15. Errores del asistente

Las cinco filas son de la sesión 34. Es una copia del registro `50_documentacion/andamios/20261210_errores_asistente_sesion34.md`, hecho en el momento de cada error.

| momento | disparador | que_paso | regla_violada | causa_raiz | salvaguarda_presente | patron | gatillo_observable | intentos_previos | costo |
|---|---|---|---|---|---|---|---|---|---|
| Pregunta al titular sobre la fase 2 de #15 (scraping nacional), sesión 34 | asistente lo señaló espontáneamente (al medir el directorio en el contenedor) | se afirmó que un scraper nacional tendría que automatizar «unos 10 mil inicios de sesión», sin conteo programático; el universo medido después es otro (10945 establecimientos en el directorio y, en 2019, 7914 con categoría de básica y 2936 de media, por RBD y nivel) | preferencias del titular, marcador de fuente (toda cifra comunicada exige un conteo programático del mismo turno) | la cifra se estimó de memoria para dimensionar el argumento, en una pregunta cerrada que no admitía el marcador | userPreferences | PAT-01, cifra o premisa sin respaldo | cifras-datos: una cifra en el texto de una pregunta de opciones | 0 | ninguno en decisiones (el titular decidió por otra razón); 1 cifra sin respaldo comunicada |
| Propuesta de 4 diapositivas del deck #19 (Claude Design), sesión 34 | titular (captura: «se ve destruido») | la diapositiva se publicó validada solo con una vista previa local en Arial y CSS plano; en el visor real la lista a tres columnas (column-count) se desarmó en una sola columna, se desbordó y quedó encima de la fuente; además el contenido iba comprimido sin aire | verificación del entregable en el medio donde se ve (el visor del deck, no una aproximación local) | se dio por buena una medición de un sustituto del visor; se priorizó que cupiera todo sobre que respirara | ninguna para este medio | PAT-02, verificación en un sustituto del medio real | publicar tras medir solo en una vista previa local | 0 | 1 propuesta descartada; se rehace como HTML autocontenido |
| Presentación #19 (HTML y deck), nombres de establecimientos de Costa Central, sesión 34 | titular («corrige el uso de los nombres canónicos») | los nombres se tomaron del directorio oficial (nom_rbd) y se pasaron a tipo oración a mano, en vez de leerlos del auxiliar canónico `20_insumos/auxiliares/caracterizacion_establecimientos.xlsx`; 4 de 35 quedaron distintos (Chorrilos, Vilchez, «Dr.», «Con Con») | fuente canónica del proyecto para nombres de establecimientos del SLEP | no se revisó qué auxiliar fija los nombres antes de rotular un entregable | ninguna para nombres | PAT-01, cifra o premisa sin respaldo | rotular establecimientos sin citar el auxiliar del que salen | 0 | 4 nombres incorrectos en una propuesta mostrada al titular |
| Entrega del encargo de nombres canónicos, sesión 34 (2026-12-11) | titular («por qué me das ese comando para lanzarlo en powershell, uso herdr») | se entregó el lanzamiento como un comando de PowerShell que abre `claude` con modelo, esfuerzo y modo de permisos, copiado de la guía de encargos, sin comprobar cómo lanza hoy el titular sus sesiones de Claude Code (herdr) | preferencias del titular: verificar el estado real antes de dar un comando | se copió la forma de la guía §6 sin leer el flujo vigente del titular | ninguna para el lanzador | PAT-01, cifra o premisa sin respaldo | un comando de lanzamiento que no cita de dónde sale la forma de lanzar | 0 | 1 comando inútil entregado; ninguno en el repositorio |
| Respuesta «quiénes mantuvieron Alto», sesión 34 (2026-12-11) | asistente lo señaló espontáneamente (al releer antes de responder sobre el estado del contexto) | se nombró al RBD 1698 como «Escuela Básica Bernardo O'Higgins»; su nombre canónico es «Escuela Paul Harris». El script imprimió solo RBD y categorías de ese establecimiento, y el nombre se completó de memoria | fuente canónica del proyecto para nombres de establecimientos (`caracterizacion_establecimientos.xlsx`) y marcador de fuente | el nombre de un establecimiento mencionado al margen no salió del cálculo que se citó como fuente | ninguna para nombres en frases de contexto | PAT-01, cifra o premisa sin respaldo | un nombre de establecimiento en prosa que no aparece en la salida citada | 0 | 1 nombre incorrecto mostrado al titular en una respuesta sensible; corregido en el turno siguiente |

**Fricciones:**

- friccion: el titular tuvo que repetir dos veces el texto y el tamaño del subtítulo de la presentación → se aplica el texto literal que pide, sin reinterpretarlo.
- friccion: el titular tuvo que pedir que se quitara una fila («Resto de Servicios Locales») que no había pedido → no se agrega contenido no solicitado a un entregable.
- friccion: el titular no entendió las referencias a «#15» y «#19» → los pendientes se nombran por su contenido.
- friccion: el titular tuvo que decir que lanza Claude Code con herdr → solo el bloque `→ Claude Code:`.

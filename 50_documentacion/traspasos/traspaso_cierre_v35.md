# Traspaso de cierre: slep_categoria_desempeno v35

## 1. Identificación

- **Proyecto:** slep_categoria_desempeno
- **Versión:** v35
- **Fecha:** 2026-12-11
- **Sesión:** 35, CONTINUATION, en la estación Windows (`estacion_windows`), el 2026-12-11. Foco: pulido del motor (#24), diagnóstico de la ingesta de la base nacional 2026 (#22) y vista de trayectorias de los Servicios Locales con la Categoría de Desempeño (paso 35, pendiente nuevo de la sesión).
- **Entorno:** chat con la carpeta `C:\GitHub` conectada (mediciones, decisiones, prototipos, redacción y evaluación de encargos) + contenedor Linux del chat (R 4.3.3, Node 22, Babel 8.1.5, Chrome sin interfaz) para simular encargos y probar la vista + Claude Code lanzado con herdr (dos encargos). Modelo del chat: `claude-opus-5-5`. El contexto del chat se compactó una vez.
- **Normativos usados:** `POLITICA_PROYECTO.md` con encabezado `> **Versión 6.8 — vigente.** Documento maestro único de arquitectura y`; `SETTINGS_Y_PROMPTS_OPERACIONALES.md` con encabezado `> **Versión 53.** Emitida con la POLITICA 6.8 por el encargo` (kit y `activa/` idénticos, medido con `cmp` en la sesión 35). Protocolo de encargos v1.16.
- **Archivos principales modificados:** `00_run_all.R`, `30_procesamiento/30_construir_auxiliares.R`, `32_agregar_territorial.R`, `33_app.jsx`, `33_motor_template.html`, `35_generar_trayectorias.R` (nuevo), `35_trayectorias_template.html` (nuevo), `docs/index.html`, `docs/trayectorias.html` (nuevo), `tests/test_cobertura_vacia.R` (nuevo), `tests/test_trayectorias.R` (nuevo), `README.md`, dos decisiones nuevas (`20261211_decision_pulido_motor.md`, `20261211_decision_trayectorias.md`), la decisión `20261210_decision_alertas_motor.md` (precisiones confirmadas) y dos expedientes en `50_documentacion/encargos/202612/`.

## 2. Resumen ejecutivo

Dos encargos a Claude Code (protocolo v1.16), los dos con la meta cumplida, FASE R en APROBADO CON ADVERTENCIAS y siete invariantes en PASA. El primero pulió el motor (#24): regiones con su nombre canónico, trayectoria por nivel (Educación Media sin 2016), tabla de Alertas con tope de 50 filas y botón «Mostrar 50 más», y el paso 32 probado con `COBERTURA_PARCIAL` vacía, que es la ruta de la base nacional. El segundo instaló la vista de trayectorias de los Servicios Locales como paso 35 del pipeline, enlazada desde el encabezado del motor, con el payload del motor idéntico. La vista se diseñó en la sesión sobre prototipos que el titular revisó y aprobó (balanza de categorías con itinerario móvil por los años). La base nacional 2026 no llegó: se diagnosticó su ingesta y quedaron tres ajustes listos para el encargo de #22. El titular publicó los dos encargos con su evaluación; `origin/main` quedó en `6371e41`. Se registraron 2 errores del asistente.

## 3. Estado al cierre

**Funciona:** el motor publicado trae regiones con tilde, trayectoria por nivel, tope de 50 filas en Alertas y el enlace «Ver las trayectorias de los Servicios Locales»; la vista de trayectorias abre en la Región de Valparaíso, con cohortes, niveles, reproducción, orden y aviso de 2026 (fuente: logs de los dos expedientes, FASE 2 y FASE R, leídos completos en la sesión 35). Pruebas en verde: auditoría F1 a F4, spot-check, alertas, cobertura vacía y trayectorias (fuente: log de `20261211_trayectorias`, FASE R). El titular revisó el sitio publicado («listo», sesión 35). `main` en `6371e41` (previo al commit de cierre), `0 0` contra `origin/main` (fuente: `git rev-parse --short HEAD` y `git rev-list --left-right --count @{u}...HEAD`, sesión 35).

**No funciona / pendiente:** la I10 sigue con el bloque 6 pendiente (#16); no bloquea el cierre (D-52). Los demás SLEP siguen en 2019 hasta la base nacional (#22); la vista muestra 2026 solo para Costa Central hasta entonces.

**Delta respecto a v34:** se cierra #24. Se abre #27 (vista de trayectorias, instalada y cerrada en la sesión). #22 suma el diagnóstico de la sesión; #25 y #26 suman hallazgos de las evaluaciones. Hay 10 commits entre `829881e` y `6371e41` (fuente: `git log --oneline 829881e..HEAD | wc -l`, sesión 35).

## 4. Registro detallado de cambios

### 4.1 Pulido del motor (#24)

- **Archivos:** `30_procesamiento/30_construir_auxiliares.R` (regiones desde `nombre_region` y `num_region` de `20261126_directorio_slep_total_comuna.xlsx`), `32_agregar_territorial.R` (nombres de región desde `comunas_chile` y `cod_slep` de `COBERTURA_PARCIAL` con `unlist`), `33_app.jsx` (años por nivel en la trayectoria y en el detalle; `ALERTAS_PASO = 50` con «Mostrar N más»), `33_motor_template.html`, `tests/test_cobertura_vacia.R` (nuevo), `README.md`, `50_documentacion/activa/decisiones/20261211_decision_pulido_motor.md` (nueva) y `20261210_decision_alertas_motor.md` (las tres precisiones confirmadas por el titular), `docs/index.html`.
- **Categoría:** Diseño UI — Motor base y diseño (las regiones y la tabla) y Pipeline R (cobertura vacía).
- **Qué y por qué:** el titular decidió mantener las tres precisiones de las Alertas, tomar el nombre de región del directorio y paginar la tabla de 50 en 50. La prueba de cobertura vacía corre los pasos 32 y 33 con 2026 nacional y sin cobertura parcial, para que #22 no estrene esa ruta.
- **Verificación:** 7 de 7 invariantes, 110 mediciones con su esperado; del payload solo cambian los nombres de región (16 regiones y 345 comunas); la prueba nueva falló con el paso 32 de partida por la causa que corrige (fuente: `50_documentacion/encargos/202612/20261211_pulido_motor/50_log.md`, 584 líneas, y `50_evaluacion.md`).
- **Commits:** `7acb5a9` (encargo), `4e223f1` (T1), `837ac75` (deploy), `11acc2b` (log), `c38448e` (evaluación).

### 4.2 Vista de trayectorias de los Servicios Locales (paso 35, #27)

- **Archivos:** `30_procesamiento/35_generar_trayectorias.R` (nuevo), `35_trayectorias_template.html` (nuevo), `00_run_all.R` (paso 35), `33_app.jsx` y `33_motor_template.html` (enlace en el encabezado), `tests/test_trayectorias.R` (nuevo), `README.md`, `50_documentacion/activa/decisiones/20261211_decision_trayectorias.md` (nueva), `docs/index.html`, `docs/trayectorias.html` (nuevo).
- **Categoría:** Diseño UI — Motor base y diseño.
- **Qué y por qué:** pedido del titular: replicar el visualizador tipo gapminder de `slep_simce_adecuado` con la Categoría de Desempeño. Revisó tres propuestas y eligió la balanza de categorías (Insuficiente y Medio-Bajo a la izquierda del eje, Medio y Alto a la derecha), con etiquetas de porcentaje entero que suman 100, variación en pp bajo cada cifra, puntos del itinerario, orden A-Z o por Medio o Alto, botón redondo de reproducir y filtros en dos filas. La vista lee solo los parquet del pipeline (sin el 2026 del portal) y aplica la cobertura parcial como el paso 32; con la base nacional se completa sola. La revisión técnica del encargo agregó un solo redondeo y años por nivel, que el titular aprobó con el lanzamiento.
- **Verificación:** 7 de 7 invariantes, 112 mediciones con su esperado; payload del motor idéntico (10 bloques); prueba nueva en verde (36 SLEP, 254 filas, referente 7 filas) y calibrada con una salida plantada (fuente: `50_documentacion/encargos/202612/20261211_trayectorias/50_log.md`, 602 líneas, y `50_evaluacion.md`).
- **Commits:** `d207751` (encargo), `510c106` (T1), `ee681fe` (deploy), `36a27da` (log), `6371e41` (evaluación).

### 4.3 Diagnóstico de la ingesta de la base nacional (#22, sin cambios en el repositorio)

- **Qué se midió:** en un clon del contenedor, el pipeline con `ANIO_VIGENTE_NACIONAL <- 2026L` y `COBERTURA_PARCIAL` vacía corre con código 0 y el aviso del motor desaparece (fuente: corrida en el contenedor, sesión 35). Tres ajustes quedan para el encargo de #22: (a) `spot_check_publicado.R` fallará en la ausencia «Marga Marga básica 2026» cuando lleguen los datos nacionales; (b) la familia F3 de `auditar_cifras.R` falla cuando una categoría tiene 0 en un nivel y año (la grilla A trae 0 y la C no trae la fila); (c) el portal usa la etiqueta «SIN CATEGORÍA POR TAMAÑO», con tilde y otra redacción, y la normalización del paso 31 (`str_starts("SIN CATEGORIA")`) solo avisa: hay que normalizar con tolerancia y detener ante una etiqueta desconocida.
- **Supuesto de trabajo:** «Sin categoría por tamaño» equivale a baja matrícula (pregunta al titular sin respuesta explícita; registrada en la compuerta de dudas).

## 5. Backlog acumulativo

Entradas 117 a 119 en `50_documentacion/activa/backlog_acumulativo.md` (numeración provisional; la fija el ejecutor).

## 6. Bugs de la sesión

Ningún bug de código publicado. Los encargos corrigieron dos defectos latentes: el paso 32 con `COBERTURA_PARCIAL` vacía (la prueba nueva lo hizo fallar con el código de partida, `causa 1`) y, en la vista antes de instalarla, dos redondeos distintos que se contradecían y años comunes a los dos niveles (revisión técnica del encargo). El defecto de F3 de `auditar_cifras.R` con categorías en 0 queda para #22.

## 7. Aprendizajes y restricciones

1. **Una línea en el mensaje de lanzamiento cambió la conducta donde el texto en negrita del encargo no lo hizo.** Tres encargos seguidos corrieron la shell antes de `mktemp`; con «La primera llamada a la shell es la de mktemp» en el lanzamiento, el cuarto no lo hizo. Se mantiene en los lanzamientos hasta el gancho de #26.
2. **Un prototipo aprobado no es la especificación final.** La revisión técnica encontró en la vista aprobada dos contradicciones que el titular no podía ver (redondeo y años por nivel); se le informan como cambios sujetos a su visto bueno antes de instalar.
3. **Las etiquetas de interfaz no van en mayúsculas sostenidas**, salvo siglas (pedido del titular en la sesión 35).
4. **Las animaciones se dibujan cuadro a cuadro desde un solo valor.** Barras, etiquetas, cifras y punto movidos por mecanismos distintos (transición CSS y números aparte) se ven cortados; un motor que redibuja todo en cada cuadro desde el mismo valor intermedio se ve fluido.

## 8. Decisiones de diseño

- **D-S35-1 (precisiones de Alertas):** se mantienen las tres precisiones; quedan escritas en `20261210_decision_alertas_motor.md`.
- **D-S35-2 (regiones):** el nombre de región sale de `nombre_region` del directorio de SLEP (detalle en `20261211_decision_pulido_motor.md`).
- **D-S35-3 (tabla de Alertas):** 50 filas y «Mostrar 50 más».
- **D-S35-4 (vista de trayectorias):** balanza de categorías con itinerario móvil, grupo inicial de la región del SLEP propio (`COD_SLEP_PROPIO <- "503"`) y cohortes, paso 35 al final de `run_all()`, dos copias que difieren solo en el enlace de vuelta, cobertura parcial como el paso 32 (detalle en `20261211_decision_trayectorias.md`). Alternativas descartadas: gapminder de dos ejes (triángulo gris), franjas apiladas y plano de pendientes; 2026 del portal en la vista instalada.

## 9. Constantes y parámetros

| Constante | Valor anterior | Valor nuevo | Archivo | Motivo |
|---|---|---|---|---|
| `ALERTAS_PASO` | (sin tope) | `50` | `30_procesamiento/33_app.jsx` | tabla de Alertas paginada (#24) |
| `COD_SLEP_PROPIO` | (no existía) | `"503"` | `30_procesamiento/35_generar_trayectorias.R` | grupo inicial de la vista |
| `PASO` (reproducción) | (no existía) | `2300` ms; clic 1400 ms | `30_procesamiento/35_trayectorias_template.html` | ritmo del itinerario aprobado por el titular |

Vigentes sin cambio en `10_utils/10_configuracion.R`: `ANIO_VIGENTE_NACIONAL <- 2019L`, `COBERTURA_PARCIAL` (2026 en Costa Central), `ANIO_ALERTAS_DESDE <- 2026L`.

## 10. Arquitectura de archivos

Escáner regenerado en este cierre. Cambios de estructura: `30_procesamiento/35_generar_trayectorias.R` y `35_trayectorias_template.html` (paso nuevo del pipeline), `tests/test_cobertura_vacia.R`, `tests/test_trayectorias.R`, `docs/trayectorias.html` (`docs/` está exceptuada del censo como raíz de GitHub Pages), dos decisiones y dos expedientes nuevos.

## 11. Pendientes y ruta sugerida

### Inventario

| # | Descripción | Tipo | Impacto | Dependencias | Complejidad | Precauciones y enfoque | Criterio de éxito sugerido |
|---|---|---|---|---|---|---|---|
| 22 | Base nacional 2026 y archivos de la DEP como fuente canónica, con los particulares subvencionados; 2026 para todos los SLEP. Suma el diagnóstico de la sesión 35: actualizar el `spot_check` (quitar la ausencia de Marga Marga básica 2026, anclas 2026), corregir F3 de `auditar_cifras.R` con categorías en 0, normalizar etiquetas con tolerancia («SIN CATEGORÍA POR TAMAÑO») y detener ante una desconocida | funcionalidad y datos | alto | la Agencia libera la base nacional la semana del 2026-12-14 | alta | encargo: medir primero la estructura de los archivos con una sonda (encabezados, filas, RBD duplicados, etiquetas no reconocidas) y cotejar con la DEP antes de reemplazar; mover 2026 a `ANIO_VIGENTE_NACIONAL` y vaciar `COBERTURA_PARCIAL` | payload contra base nacional y DEP, 0 diferencias por RBD × nivel; aviso de cobertura retirado; la vista de trayectorias con los seis SLEP de la región en 2026 |
| 25 | Documentación: contrato v2, suite de documentación, `gobernanza_datos.md` con 2016-2019, D-S33-10; y tres textos instalados imprecisos del encargo de trayectorias (línea sin cortar en el punto 1 de la decisión, «(modelo de archivo único)» y la mención a Babel por CDN en `README.md`, comentario `run_all(from = 32)` de `00_run_all.R`) | documentación | medio | después de #22 | media | precisar el alcance de cada uno al abrir | cada documento al día con el motor y la vista publicados |
| 16 | Bloque 6 de la ordenación (D-S33-8) | deuda técnica | medio | #17 o el bash de Git en el `PATH` de R | media | medir en FASE 0 que el inventario corre | I10 `PASA - exigible: si` |
| 17 | Arreglar en el kit la llamada a `bash` de `95_inventariar_versionado.R` y de la I10 en Windows | deuda del kit, BIBLIOTECA | medio | kit | baja | no pivotar desde este repo | el inventario corre en `estacion_windows` sin tocar el `PATH` |
| 26 | Reglas de encargos al kit: gancho contra la shell antes de `mktemp` (tres encargos; el cuarto, con la línea del lanzamiento, no la corrió); pre-registro manual de commits (DP-01, otra vez en `20261211_trayectorias`); relectura de diffs de FASE R sobre blobs ya leídos (DP-01 de `20261211_pulido_motor`); mediciones y ediciones del log en la misma tanda | deuda del kit, BIBLIOTECA | medio | kit | media | prevención mecánica (gancho o control de `medir.R`), no más texto | el protocolo o `medir.R` rechazan el caso |
| 23 | Recopilación 2026 del portal de los otros cinco SLEP de la región, conservada (`20_insumos/20261210_portal_cd_2026_slep_region_valparaiso.tsv`) | insumo | bajo | base nacional | baja | sin acción hasta la base nacional; la vista instalada no la usa | se usa o se reemplaza al llegar la base |
| 6 | Re-clonar el Mac (historial reescrito en v27) | deuda heredada, manual | bajo | acceso al Mac | baja | antes del pull: respaldar su `CLAUDE.md` local | Mac sin hashes previos a v27 |
| 9 | Hermanos: medir `--fg-3` y `--border-2` | observación externa | fuera de este repo | sesiones de esos repos | baja | sin cambio | medido allá |
| 11 | PAT-14 al catálogo | gobernanza, BIBLIOTECA | medio | kit | baja | sin cambio | entrada PAT-14 vigente |
| 12 | `10_locale.R` desfasado en tres repos | deuda del kit, BIBLIOTECA | medio | kit | baja | re-medir md5 antes de actuar | md5 igual a la plantilla |

### Evaluación de deuda técnica

Zonas frágiles: el bloque transpilado del template (M-DERIVA), la normalización de etiquetas del paso 31 frente a una redacción nueva de la Agencia, F3 de la auditoría con categorías en 0, y la vista de trayectorias como segunda página de `docs/` que `regenerar_motor()` no regenera (solo `run_all()`).

### Auditoría de cierre (POLITICA 5.6, preguntas de cierre)

- 2. ¿El pipeline corre de cero sin intervención manual? → Sí: los encargos corrieron los pasos 30 a 33 y 35 con `rc 0` (fuente: logs de los expedientes).
- 6. ¿Outputs reproducibles e idempotentes? → Sí: el payload del motor quedó idéntico en el encargo de la vista y el md5 de la vista se repitió entre el contenedor y la estación.
- 8. ¿Nombres sin tildes, ñ ni espacios? → Sí en todos los archivos nuevos.
- 10. ¿Versionado conforme? → No: bloque 6 pendiente (#16).

### Compuerta de dudas

| supuesto | predicado | medicion | destino |
|---|---|---|---|
| «Sin categoría por tamaño» de la base nacional equivale a «sin categoría por baja matrícula» | la Agencia usa esa etiqueta para los establecimientos con matrícula bajo el umbral | lectura de la documentación de la base nacional al llegar, en la FASE 0 del encargo de #22 | **registrada** (#22) |
| Los archivos de la DEP coinciden con la base nacional 2026 | 0 diferencias por RBD × nivel entre los dos archivos DEP y la base nacional | cruce en la FASE 0 del encargo de #22 | **registrada** (#22) |
| La vista de trayectorias se lee igual en Safari de iPhone que en Chrome (filtros en dos filas, botón redondo, animación) | filtros sin tercera fila en un ancho de 390 px; animación sin saltos | revisión del titular en el iPhone | **registrada** |
| La segunda señal se lee en Safari de iPhone y en escritorio igual que en Chrome (heredada del v32) | leyenda con 5 alturas; Insuficiente abajo, Alto arriba; anillo del vigente | revisión del titular de la trayectoria en el sitio publicado | **registrada** |
| Los 70 avisos de codificación de `suitedoc` no afectan a otros proyectos (heredada) | `generar_suite()` con `options(warn = 1)` da 0 avisos | corrida en `herramientas_dev` | **registrada** (alcance del kit) |

Resueltas en la sesión: el paso 32 con `COBERTURA_PARCIAL` vacía (prueba nueva en verde); la vista con la base nacional simulada, con la lista declarada y vacía (254 y 324 filas, contenedor); el payload del motor con el enlace nuevo (idéntico, 10 bloques).

### Ruta sugerida

1. #22 apenas la Agencia publique la base nacional (prioridad del titular), con la sonda de estructura en su FASE 0.
2. #25 después de #22.
3. #16.
4. #17, #26, #11 y #12 en una sesión BIBLIOTECA.

## 12. Instrucciones específicas para la próxima sesión

- ⚠️ NO nombrar un establecimiento que no salga de la salida de un script sobre `caracterizacion_establecimientos.xlsx` o el directorio, tampoco al margen de una respuesta.
- ⚠️ NO dar un comando de terminal para abrir `claude`: el titular lo lanza con herdr; basta el bloque `→ Claude Code:`, con la línea «La primera llamada a la shell es la de mktemp».
- ⚠️ NO dar por bueno un entregable visual con una vista previa sustituta: se mide en el visor real.
- ⚠️ NO reemplazar 2026 de Costa Central por la base nacional sin cotejarla antes con la DEP.
- ⚠️ NO usar mayúsculas sostenidas en textos de interfaz, salvo siglas.
- ✅ ANTES de redactar el encargo de #22, leer `10_configuracion.R`, `31_leer_normalizar.R`, `32_agregar_territorial.R`, `35_generar_trayectorias.R`, las decisiones de 2026-12-10 y de 2026-12-11, y medir la estructura de los archivos nacionales con una sonda.
- ✅ Citar los pendientes por su contenido, no solo por su número.
- ✅ Al cerrar, el cierre es siempre el de proyecto: no preguntar el tipo.
- 🔒 Cifras 2016-2019 sin cambio; nombres canónicos de Costa Central, de las comunas y de las regiones.
- 🔒 Segunda señal: alturas 7, 13, 19 y 25 px; colores sin cambio.
- 🔒 Vista de trayectorias: diseño aprobado por el titular (decisión `20261211_decision_trayectorias.md`); un cambio de forma necesita su visto bueno.

## 13. Fragmentos de código de referencia

Porcentajes enteros que suman 100 (método del mayor resto), el redondeo único de la vista (`35_trayectorias_template.html`):

```js
function redondear(c, n) {
  var base = {}, resto = [], suma = 0;
  K.forEach(function(k) { var v = 100 * c[k] / n; base[k] = Math.floor(v); suma += base[k]; resto.push([k, v - base[k]]); });
  resto.sort(function(a, b) { return b[1] - a[1]; });
  for (var i = 0; i < 100 - suma; i++) base[resto[i][0]]++;
  return base;
}
```

Los patrones estables del motor viven en `33_app.jsx` y en las decisiones de `50_documentacion/activa/decisiones/`.

## 14. Reapertura

**Mensaje de apertura pre-armado:**

> Sesión 36, CONTINUATION: slep_categoria_desempeno. Lee los normativos en el orden de «Dónde vive cada normativo» (gobernanza/ del kit si está conectado; si no, 50_documentacion/activa/), nunca de la knowledge base. La carpeta del repo está conectada: lee completo 50_documentacion/traspasos/traspaso_cierre_v35.md y ejecuta el 0bis sobre el disco con GIT_OPTIONAL_LOCKS=0 en todo git de lectura. Todo lo que no midas en esta sesión es hipótesis. Estado: motor publicado con 2026 vigente en Costa Central, pestaña Alertas, nombres canónicos, regiones con tilde y enlace a la vista de trayectorias de los Servicios Locales (paso 35); archivos de la DEP en 20_insumos/ sin versionar, a la espera de la base nacional. Foco propuesto: #22, la ingesta de la base nacional 2026 con la DEP como fuente canónica de Costa Central y los particulares subvencionados, empezando por una sonda de la estructura de los archivos. Espero el acuse en pantalla con el 0bis medido, el estado de la base nacional (si ya hay archivo en 20_insumos/ o no) y la ruta de la Fase C con recomendación explícita.

**Documentos para la próxima sesión:**

1. *Normativos* (no se adjuntan; carpeta conectada): `POLITICA_PROYECTO.md` (`> **Versión 6.8 — vigente.** Documento maestro único de arquitectura y`), `SETTINGS_Y_PROMPTS_OPERACIONALES.md` (`> **Versión 53.** Emitida con la POLITICA 6.8 por el encargo`).
2. *Opcionales:* la base nacional 2026 de la Agencia, si ya está publicada, en `20_insumos/`.
3. *Específicos:* ninguno que adjuntar; el traspaso v35, los archivos de la DEP y los expedientes se leen desde la carpeta conectada.

**Nota final obligatoria:** si algún archivo listado cambió entre sesiones, adjuntar la versión más actualizada al abrir y avisarlo en el mensaje de apertura.

## 15. Errores del asistente

Las dos filas son de la sesión 35. Es una copia del registro `50_documentacion/andamios/20261211_errores_asistente_sesion35.md`, hecho en el momento de cada error.

| momento | disparador | que_paso | regla_violada | causa_raiz | salvaguarda_presente | patron | gatillo_observable | intentos_previos | costo |
|---|---|---|---|---|---|---|---|---|---|
| Prototipo de trayectorias, opción A, referente municipal, sesión 35 (2026-12-11) | asistente lo señaló espontáneamente (al verificar el punto de miles) | se informó al titular «398 establecimientos en Básica 2019» para el referente municipal; la captura de la que salió la cifra era de Media 2019 (el guion había hecho clic en Media antes de 2019); Básica 2019 son 1.370 | marcador de fuente: la cifra debe describir lo que midió el conteo citado | se leyó la cifra de una captura sin revisar qué nivel tenía seleccionado el guion de verificación | userPreferences (marcador de fuente) | PAT-01, cifra o premisa sin respaldo | cifras-datos: una cifra comunicada desde una captura sin citar el estado de los controles | 0 | 1 cifra mal rotulada mostrada al titular; corregida en el turno siguiente |
| Prototipo de trayectorias, etiquetas de los controles, sesión 35 (2026-12-11) | titular («no puede haber ALLCAPS esta prohibido») | las etiquetas de los controles (GRUPO, NIVEL, AÑO, ORDEN) se escribieron en mayúsculas sostenidas en las dos variantes del prototipo | regla de estilo del titular: mayúsculas sostenidas solo para siglas | se copió el patrón de etiqueta de sección de la página de opciones sin contrastarlo con las reglas de estilo del equipo | ninguna escrita en los archivos leídos esta sesión | PAT-07, restricción leída no propagada al diseño | otro: texto de interfaz en mayúsculas que no es sigla | 0 | 2 prototipos con etiquetas a corregir |

**Fricciones:**

- friccion: el titular pidió varias veces más fluidez en la animación de la vista → se pasó a un motor que redibuja barras, etiquetas, cifras y punto cuadro a cuadro desde un mismo valor.
- friccion: el botón de reproducir quedó desalineado y suelto → botón redondo con ícono, centrado entre «Nivel» y «Año».
- friccion: el titular tuvo que decir que el cierre es siempre de proyecto → no se pregunta el tipo de cierre.

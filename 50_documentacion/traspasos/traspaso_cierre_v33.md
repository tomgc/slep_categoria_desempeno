# Traspaso de cierre: slep_categoria_desempeno v33

## 1. Identificación

- **Proyecto:** slep_categoria_desempeno
- **Versión:** v33
- **Fecha:** 2026-12-10
- **Sesión:** 33, CONTINUATION, en la estación Windows (`estacion_windows`). Foco: cerrar la compuerta de dudas heredada, reemplazar el directorio de SLEP (#14), ordenar el repositorio según SETTINGS §4.7 y recopilar la Categoría de Desempeño 2026 de Costa Central (#15).
- **Entorno:** chat con la carpeta `C:\GitHub` conectada (0bis, mediciones, decisiones, redacción de encargos y recolección en el navegador integrado) + Claude Code (encargo de ordenación). Modelo configurado en el chat: `claude-opus-5-5`.
- **Normativos usados:** `POLITICA_PROYECTO.md` con encabezado `> **Versión 6.8 — vigente.** Documento maestro único de arquitectura y`; `SETTINGS_Y_PROMPTS_OPERACIONALES.md` con encabezado `> **Versión 53.** Emitida con la POLITICA 6.8 por el encargo` (kit y `activa/` idénticos, medido con `cmp` en la sesión 33).
- **Archivos principales modificados:** `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` (nuevo; reemplaza `202602_Listado_SLEP_2026_vf.xlsx`), `30_procesamiento/30_construir_auxiliares.R`, `50_documentacion/suite/documentar.R`, `50_documentacion/activa/50_datos_versionados_autorizados.md`, `50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.md` (nuevo, desde el `.docx`), `.gitignore`, `50_documentacion/activa/50_excepciones_estructura.md` (nuevo), `50_documentacion/activa/50_ordenacion_repositorio.md`, `_archivo/20260925/` y `_archivo/20261209/`, el expediente `50_documentacion/encargos/202612/20261209_ordenacion_repositorio/` (encargo, log, evaluación y anexos). Fuera de git (ignorados): `CLAUDE.md` local, `20_insumos/cdb_2026.xlsx` y `20_insumos/cdm_2026.xlsx`.

## 2. Resumen ejecutivo

La sesión abrió con el 0bis en 5/5 y la compuerta de dudas heredada: la guarda de locale quedó en silencio tras declarar `LC_CTYPE` en `~/.Renviron` y `suitedoc` 0.6.0 quedó instalado desde el kit; la revisión visual de la segunda señal sigue sin hacerse. #14 se cerró en este repo (`5c03e19`, parquet del paso 30 idénticos) y el titular aplicó los mensajes en los otros siete repos. La decisión de granularidad pasó de `.docx` a `.md` (`2898ef6`). El encargo de ordenación (protocolo v1.16, nivel 3) aplicó los bloques 0 a 5 (censo de 4 desvíos a 0, con 3 excepciones declaradas; `3068d04` y `2cc303f`) y repuso en git los tres obsoletos que el a11 de la sesión 32 había dejado fuera; el bloque 6 no corrió porque el inventario del kit, llamado desde R en Windows, toma el `bash.exe` de WSL. Para #15 se recopiló a mano, ficha por ficha y con el perfil Docente, el historial 2016-2026 de los establecimientos SLEP de Costa Central; las categorías 2017 y 2019 coinciden con las bases oficiales del repo en todas las filas comunes. Los insumos `cdb_2026.xlsx` y `cdm_2026.xlsx` quedaron en `20_insumos/` sin versionar: publicarlos como año nuevo exige primero que el motor admita un año vigente con cobertura parcial (decisión del titular: opción 2). Se registraron 12 errores del asistente.

## 3. Estado al cierre

**Funciona:** el motor publicado no cambió en esta sesión (ningún commit toca `docs/` ni `30_procesamiento/33_*`, fuente: `git log --name-only f5b901f..5161fa5`, sesión 33). El paso 30 reproduce sus parquet byte a byte con el directorio nuevo (fuente: clon de `05a470e`, sesión 33). Censo de estructura en `con_desvio: 0 | desvios: 0 (estructurales: 0, menores: 0)` con `exceptuados: 3` (fuente: log del encargo de ordenación, FASE 4). `main` en `5161fa5` (previo al commit de cierre), 5 commits adelante de `origin/main` que publica este cierre (fuente: `git rev-parse --short HEAD` y `git rev-list --left-right --count @{u}...HEAD`, sesión 33).

**No funciona / pendiente:** la I10 da `FALLA - exigible: no (bloque 6 pendiente) | no medido: inventario con codigo 5` (fuente: log de ordenación, FASE 4); no bloquea el cierre (D-52). El bloque 6 queda para un encargo nuevo (§11, #16).

**Delta respecto a v32:** cerrados #10 (la Agencia publicó la Categoría 2026, calculada con resultados hasta 2025), #13 (`CLAUDE.md` local actualizado) y #14. Se abren #15 (en curso), #16, #17 y #18. 12 commits propios entre `f5b901f` y `5161fa5` (fuente: `git log --oneline f5b901f..HEAD | wc -l`, sesión 33).

## 4. Registro detallado de cambios

### 4.1 Directorio de SLEP por comuna actualizado (#14)

- **Archivos:** `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` (nuevo), `202602_Listado_SLEP_2026_vf.xlsx` (retirado), `30_procesamiento/30_construir_auxiliares.R`, `50_documentacion/activa/50_datos_versionados_autorizados.md`, `50_documentacion/suite/documentar.R`.
- **Categoría:** Datos y normalización.
- **Qué y por qué:** el titular entregó la versión actualizada del registro de SLEP; el script lee la hoja `Sheet 1` con columnas en minúscula por nombre (`.data$cod_slep`, `.data$nombre_slep_formato`, `.data$agno_traspaso_educ`, `.data$cod_com_rbd`).
- **Verificación:** parquet del paso 30 idénticos en un clon de `05a470e`; 0 coincidencias de RUT en 8746 celdas con control positivo (fila nueva del registro de datos autorizados).
- **Commit:** `5c03e19` (del titular).

### 4.2 Decisión de granularidad en Markdown (D-S33-2)

- **Archivos:** `50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.md` (nuevo).
- **Categoría:** Documentación de proyecto.
- **Qué y por qué:** el `.docx` no es legible en git; el contenido pasa a `.md` (rayas y puntos medios reemplazados). El `.docx` quedó en `_archivo/20261209/` (D-S33-7).
- **Commit:** `2898ef6` (del titular).

### 4.3 Ordenación del repositorio, bloques 0 a 5 (SETTINGS §4.7)

- **Archivos:** `.gitignore` (bloque 5, sin la línea `_archivo/`), `50_documentacion/activa/50_excepciones_estructura.md` (nuevo: `docs/`, `react-dom` y el contrato), `_archivo/20260925/` (3 obsoletos repuestos desde `8d0bddb~1`), `_archivo/20261209/` (`.docx` de la decisión y `traspasos/.gitkeep`, con `git mv`), `50_documentacion/activa/50_ordenacion_repositorio.md` (marcador sin bloque 6), snapshots del escáner.
- **Categoría:** Migración y publicación / DevOps.
- **Verificación:** censo 4 → 0 desvíos; seis invariantes en PASA; FASE R aprobada con 6 advertencias, todas de la rama sin bloque 6 (fuente: log, 602 líneas, y `50_evaluacion.md`).
- **Commits:** `be6d2c2` (encargo), `3068d04` (T2), `2cc303f` (T4), `59ee6a4` (log), `5161fa5` (evaluación).

### 4.4 Recolección de la Categoría de Desempeño 2026 de Costa Central (#15, sin versionar)

- **Archivos (ignorados por `.gitignore:31`, `*.xlsx`):** `20_insumos/cdb_2026.xlsx` (60 RBD) y `20_insumos/cdm_2026.xlsx` (13 RBD), con el esquema de las bases oficiales (`RBD`, `Nombre Establecimiento`, `Región`, `Comuna`, `Dependencia`, `Categoría Desempeño 2026`) y sus etiquetas (`SIN CATEGORIA: BAJA MATRICULA`, `MEDIO-BAJO (NUEVO)`); fuera de los insumos: 4 escuelas especiales y 2 establecimientos de adultos (fuera de la Categoría) (fuente: conteo en python, sesión 33).
- **Qué y por qué:** no hay base oficial descargable; la ficha de cada RBD se leyó en el navegador integrado eligiendo el perfil Docente. Un scraper automatizado no se construyó: el perfil Docente entra por un formulario de inicio de sesión del Perfilador que el sitio completa por JavaScript.
- **Verificación:** cat_2017 y cat_2019 de la recolección coinciden con `cdb_2017`, `cdm_2017`, `cdb_2019` y `cdm_2019` en todas las filas comunes (fuente: cruce en pandas, sesión 33). Sin RUT ni columnas RUN o MRUN (control positivo dispara).
- **Pendiente:** versionar (reapertura en `.gitignore` y fila en `50_datos_versionados_autorizados.md`) y adaptar el motor en el encargo de #15.

## 5. Backlog acumulativo

Entradas 109 a 111 en `50_documentacion/activa/backlog_acumulativo.md` (numeración provisional; la fija el ejecutor).

## 6. Bugs de la sesión

Ningún bug de código del proyecto. La falla del inventario del kit en Windows es del instrumental (§7, regla 1; #18).

## 7. Aprendizajes y restricciones

1. **Una pieza que depende del sistema operativo se mide en la estación, no en una simulación de otro sistema.** Contexto: `95_inventariar_versionado.R` corrió en el contenedor Linux y en la estación Windows tomó el `bash.exe` de WSL; el bloque 6 se congeló. Principio: medir antes de afirmar.
2. **Agregar un año al motor no es dejar un archivo en `20_insumos/`.** `33_generar_html.R` toma como vigente `max(anios_disp)` para todo el país: un año con cobertura parcial deja a los demás territorios sin categoría vigente. Contexto: los insumos 2026 cubren solo los SLEP de Costa Central.
3. **El universo de la Categoría excluye educación especial y de adultos.** No tienen ficha en el portal: se descartan por código de enseñanza (2xx especial; adultos en 160-199 y 360-399), no se registran como «sin dato».
4. **`_archivo/` ignorado borra al hacer `git mv`.** El a11 de la sesión 32 movió tres archivos a una ruta ignorada y el commit los registró como borrados; antes de mover, `git check-ignore` del destino.

## 8. Decisiones de diseño

- **D-S33-1 a D-S33-7** (detalle en `50_documentacion/andamios/20261209_pendientes_sesion33.md`): binarios de `auxiliares/` dejan de versionarse; decisión de granularidad a `.md` con el `.docx` en `_archivo/20261209/` (excepción `versionar`); `docs/` como excepción de estructura; fuente de #15 en el perfil Docente; `CLAUDE.md` se versiona; `31_depurar_directorio_oficial.R` va a `30_procesamiento/`. D-S33-1, D-S33-5 y D-S33-6 esperan el bloque 6.
- **D-S33-8 (bloque 6):** se corre en un encargo nuevo de este repo con el bash de Git antepuesto al `PATH` del proceso R, declarado y medido en FASE 0; el arreglo del kit va a una sesión BIBLIOTECA. Alternativa descartada: esperar el arreglo del kit.
- **D-S33-9 (publicación de 2026):** el motor admitirá un año vigente por territorio; 2026 vigente solo donde hay datos (SLEP Costa Central), el resto en 2019, con aviso de cobertura parcial en el sitio. Alternativas descartadas: esperar la base nacional; recolectar todas las dependencias de las cuatro comunas (no evita romper el resto del país).
- **D-S33-10:** nombre de columna `trayectoria_2019_2026` (guion bajo, no guion).

## 9. Constantes y parámetros

Sin cambios en código; vigentes en `30_procesamiento/31_leer_normalizar.R` (`ANIOS_BASICA <- 2016:2019`, `ANIOS_MEDIA <- 2017:2019`) y `30_procesamiento/33_generar_html.R` (`anio_vigente = max(anios_disp)`). Ambas cambian en el encargo de #15.

## 10. Arquitectura de archivos

Escáner regenerado por el encargo de ordenación (sello `20261210_083615`) y otra vez en este cierre. Cambios de estructura: `_archivo/` versionado (5 rutas), `50_excepciones_estructura.md` con tres excepciones, censo en cero.

## 11. Pendientes y ruta sugerida

### Inventario

| # | Descripción | Tipo | Impacto | Dependencias | Complejidad | Precauciones y enfoque | Criterio de éxito sugerido |
|---|---|---|---|---|---|---|---|
| 15 | Publicar la Categoría 2026 de Costa Central en el sitio como año nuevo (D-S33-9) y, después, extender a todos los SLEP del directorio | funcionalidad | alto | insumos `cdb_2026.xlsx` y `cdm_2026.xlsx` en `20_insumos/` (ignorados) | alta | encargo a Claude Code: año vigente por territorio en `33_generar_html.R` y `33_app.jsx`; textos «2016–2019» y «2020 y 2021 no hubo categorización»; reapertura en `.gitignore` y fila autorizada de los dos xlsx; `ANIOS_*` en `31_leer_normalizar.R`; M-DERIVA y pruebas del dato; los demás SLEP esperan base oficial o recolección | Costa Central muestra 2026 vigente con trayectoria 2016-2026; el resto del país sin cambio en cifras; aviso de cobertura parcial visible |
| 16 | Bloque 6 de la ordenación (D-S33-8), con las citas de `31_depurar_directorio_oficial.R` corregidas en un cambio aparte | deuda técnica | medio | bash de Git en el `PATH` de R | media | medir en FASE 0 que el inventario corre; `git mv` del script; `git rm --cached` de los 5 binarios; `git add CLAUDE.md` | I10 `PASA - exigible: si` |
| 17 | Arreglar en el kit la llamada a `bash` de `95_inventariar_versionado.R` y de la I10 en Windows | deuda del kit, BIBLIOTECA | medio | kit | baja | no pivotar desde esta sesión | inventario corre en `estacion_windows` sin tocar el `PATH` |
| 18 | Borrar la carpeta vacía `50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/` antes del `/cierre` | administrativa manual | bajo | ninguna | baja | `Remove-Item -Recurse -LiteralPath 'C:\GitHub\slep_categoria_desempeno\50_documentacion\encargos\202612\20261210_categoria_2026_costa_central'` | la carpeta no existe |
| 6 | Re-clonar el Mac (historial reescrito en v27) | deuda heredada, manual | bajo | acceso al Mac | baja | antes del pull: respaldar su `CLAUDE.md` local, copiar los 5 binarios si se quieren y confirmar si existe `directorio_oficial_ee.csv` (B-P) | Mac sin hashes previos a v27 |
| 9 | Hermanos: medir `--fg-3` y `--border-2` | observación externa | fuera de este repo | sesiones de esos repos | baja | sin cambio | medido allá |
| 11 | PAT-14 al catálogo | gobernanza, BIBLIOTECA | medio | kit | baja | sin cambio | entrada PAT-14 vigente |
| 12 | `10_locale.R` desfasado en tres repos | deuda del kit, BIBLIOTECA | medio | kit | baja | re-medir md5 antes de actuar | md5 igual a la plantilla |

### Evaluación de deuda técnica

Zona frágil nueva: el supuesto de un año vigente único en todo el país (`33_generar_html.R:178`), que impide publicar un año con cobertura parcial. Sigue la del bloque transpilado del template (M-DERIVA).

### Auditoría de cierre (POLITICA 5.6, preguntas de cierre)

- 2. ¿El pipeline corre de cero sin intervención manual? → Sí para el paso 30 (clon de `05a470e`); el pipeline completo no se corrió en esta sesión.
- 6. ¿Outputs reproducibles e idempotentes? → Sí: parquet del paso 30 idénticos.
- 8. ¿Nombres sin tildes, ñ ni espacios? → Sí en todos los archivos nuevos.
- 10. ¿Versionado conforme? → No: bloque 6 pendiente (#16).

### Compuerta de dudas

| supuesto | predicado | medicion | destino |
|---|---|---|---|
| La segunda señal se lee en Safari de iPhone y en escritorio igual que en Chrome (heredada del v32) | leyenda con 5 alturas; Insuficiente abajo, Alto arriba; anillo del vigente | revisión del titular en el sitio publicado | **registrada** |
| La cat_2026 transcrita a mano coincide con la base oficial | 0 diferencias por RBD × nivel entre `cdb_2026`/`cdm_2026` y la base de la Agencia | cruce cuando la Agencia publique la base | **registrada** |
| Los 70 avisos de codificación de `suitedoc` no afectan a otros proyectos (heredada) | `generar_suite()` con `options(warn = 1)` da 0 avisos | corrida en `herramientas_dev` | **registrada** (alcance del kit) |

Resueltas en la sesión: guarda de locale en la estación (silenciosa tras `LC_CTYPE`), `suitedoc` 0.6.0 instalado, decisión del bloque 6 (D-S33-8), #14 en la cartera (hecho en todos, según el titular).

### Ruta sugerida

1. #18 antes del `/cierre` (un comando).
2. #15: encargo de publicación de 2026 de Costa Central (D-S33-9). Prioridad del titular.
3. #16: bloque 6 en encargo aparte.
4. #6 y la revisión visual de la segunda señal, tareas del titular.
5. #17, #11 y #12 en una sesión BIBLIOTECA.

## 12. Instrucciones específicas para la próxima sesión

- ⚠️ NO dejar un año nuevo en `20_insumos/` como vigente sin que el motor admita cobertura parcial: deja al resto del país sin categoría vigente.
- ⚠️ NO incluir en el universo de la Categoría establecimientos de educación especial ni de adultos.
- ⚠️ NO entregar comandos de terminal sin ruta completa (`Set-Location -LiteralPath`) ni sin desactivar renv en esta estación (`RENV_ACTIVATE_PROJECT=FALSE`).
- ⚠️ NO dar por medido en Windows lo que se simuló en Linux.
- ✅ ANTES de redactar el encargo de #15, leer `31_leer_normalizar.R`, `32_agregar_territorial.R`, `33_generar_html.R` y `33_app.jsx` completos.
- ✅ ANTES de mover a `_archivo/`, `git check-ignore` del destino.
- 🔒 Cifras 2016-2019 y payload del resto del país sin cambio al publicar 2026.
- 🔒 Segunda señal: alturas 7, 13, 19 y 25 px; colores sin cambio.

## 13. Fragmentos de código de referencia

Sin patrones nuevos en el código del proyecto; los estables viven en `CLAUDE.md` (copia local) y en el traspaso v32 §13. La receta de recolección (perfil Docente por RBD, selector de nivel solo cuando el portal ofrece ambos) está en `50_documentacion/andamios/20261209_pendientes_sesion33.md`.

## 14. Reapertura

**Mensaje de apertura pre-armado:**

> Sesión 34, CONTINUATION: slep_categoria_desempeno. Lee los normativos en el orden de «Dónde vive cada normativo» (gobernanza/ del kit si está conectado; si no, 50_documentacion/activa/), nunca de la knowledge base. La carpeta del repo está conectada: lee completo 50_documentacion/traspasos/traspaso_cierre_v33.md y ejecuta el 0bis sobre el disco con GIT_OPTIONAL_LOCKS=0 en todo git de lectura. Todo lo que no midas en esta sesión es hipótesis. Estado: ordenación aplicada hasta el bloque 5 (bloque 6 pendiente por el inventario en Windows); insumos 2026 de Costa Central en 20_insumos/ sin versionar. Foco propuesto: #15, encargo para publicar 2026 de Costa Central con año vigente por territorio y aviso de cobertura parcial (D-S33-9). Espero el acuse en pantalla con el 0bis medido y la ruta de la Fase C con recomendación explícita.

**Documentos para la próxima sesión:**

1. *Normativos* (no se adjuntan; carpeta conectada): `POLITICA_PROYECTO.md` (`> **Versión 6.8 — vigente.** Documento maestro único de arquitectura y`), `SETTINGS_Y_PROMPTS_OPERACIONALES.md` (`> **Versión 53.** Emitida con la POLITICA 6.8 por el encargo`).
2. *Opcionales:* `CLAUDE.md` (copia local) para el encargo de Claude Code.
3. *Específicos:* ninguno que adjuntar; el traspaso v33 y los insumos 2026 se leen desde la carpeta conectada.

**Nota final obligatoria:** si algún archivo listado cambió entre sesiones, adjuntar la versión más actualizada al abrir y avisarlo en el mensaje de apertura.

## 15. Errores del asistente

La fila 1 es un error de la sesión 32 detectado después de su cierre; las filas 2 a 12 son de la sesión 33. Copia del registro `50_documentacion/andamios/20261209_errores_asistente_sesion33.md`, hecho en el momento de cada error.

| momento | disparador | que_paso | regla_violada | causa_raiz | salvaguarda_presente | patron | gatillo_observable | intentos_previos | costo |
|---|---|---|---|---|---|---|---|---|---|
| Entrega del paquete de cierre de la sesión 32 por el chat | usuario lo corrigió (detectado por el ejecutor del cierre, advertencia 2 del eco) | el archivo enviado por el chat con la carpeta del repo conectada lo guardó la app en `Claude outputs/` dentro de la raíz del repo, como duplicado exacto del paquete de cierre; esa ruta no estaba ignorada en el `.gitignore` del repo en ese momento | SETTINGS §1.2.6, «Ningún comando asume el entorno» | no se previó que la app guarda cada archivo enviado por el chat en `Claude outputs/` de la carpeta conectada, y la carpeta conectada era el propio repo | SETTINGS; preferencia del titular (entregar también en el chat lo escrito en la carpeta) | PAT-03, supuesto sobre el entorno de ejecución ajeno | comando-entorno: la carpeta conectada era la raíz del repo y la entrega por el chat escribe en ella; el patrón se repite en 8 carpetas `Claude outputs/` de otros repos de `C:\GitHub` (medido en la sesión 33) | 0 | 1 carpeta no versionada en la raíz del repo, eliminada por el ejecutor del cierre; 1 advertencia del cierre |
| Acuse de apertura de la sesión 33, comandos de P1 (fila 2 y fila 3 de la compuerta) y de P3 (#6) | usuario lo corrigió | los comandos de terminal se entregaron sin ruta completa, con la instrucción «desde la raíz del repo» o sin `-C`, asumiendo el directorio de trabajo; el titular no pudo correrlos | preferencias del titular, «Code edits»: en comandos de terminal, siempre la ruta completa desde la raíz del proyecto, nunca asumir el directorio actual | se copió el predicado de la compuerta de dudas del traspaso v32, que asume la raíz, sin pasarlo por la regla de rutas de las preferencias | userPreferences; SETTINGS §1.2.6 | PAT-07, restricción leída no propagada | comando-entorno: el texto del comando decía «desde la raíz» en vez de fijar la ruta | 0 | 1 entrega repetida; 1 turno del titular |
| Entrega repetida de P1 (fila 2 de la compuerta), sesión 33 | usuario lo corrigió (pegó la salida del error) | el comando cargaba el proyecto con renv activo en una estación cuya biblioteca del proyecto está vacía; renv se instaló a sí mismo y la corrida se detuvo con «no hay paquete llamado 'here'» antes de llegar a la guarda | SETTINGS §1.2.6, «Ningún comando asume el entorno» | no se midió si la estación tenía restaurada la biblioteca de renv, aunque el reflog mostraba un clon reciente | SETTINGS; traspaso v32 §12 (la receta de la suite ya pedía correr sin renv en esta estación) | PAT-03, supuesto sobre el entorno de ejecución ajeno | comando-entorno: `git reflog` daba `clone` como primera entrada y en la sesión 32 se trabajó en el Mac | 1 (fila 2 de esta tabla: comando entregado sin medir el entorno) | 1 corrida fallida; 1 turno del titular; renv instalado en `renv/library` (ignorado, sin cambios versionados) |
| Comando de respaldo de P1 (instalar `here`), sesión 33 | usuario lo corrigió (pegó la salida) | el comando `install.packages('here')` se entregó sin fijar ruta ni desactivar renv; corrido en la raíz del repo, renv lo interceptó e instaló `here` y `rprojroot` en la biblioteca del proyecto, no en la global que se buscaba | preferencias del titular, «Code edits»: ruta completa en todo comando de terminal; SETTINGS §1.2.6, «Ningún comando asume el entorno» | el comando principal se corrigió y el de respaldo, escrito en el mismo turno, no se pasó por las mismas dos reglas | userPreferences; SETTINGS; filas 2 y 3 de esta tabla | PAT-07, restricción leída no propagada | comando-entorno: el comando no traía `Set-Location` ni `RENV_ACTIVATE_PROJECT`, a diferencia del que lo precedía | 2 (filas 2 y 3 de esta tabla) | 2 paquetes en `renv/library` (ignorado; `renv.lock` sin cambio) |
| Diagnóstico de la fila 2 de la compuerta, sesión 33 | asistente lo señaló espontáneamente (al ver que el comando de arreglo se detuvo) | se afirmó que el entorno de la estación no declara ni `LANG` ni `LC_CTYPE`; el código citado (`10_locale.R`, L111-123) imprime el aviso si falta cualquiera de las dos, y `~/.Renviron` ya declara al menos una | preferencias del titular, marcador de fuente (premisa fáctica sostenida solo por la fuente citada); SETTINGS §1.2.6 | la salida de la guarda se leyó como «faltan las dos» sin aplicar la condición del código que se acababa de leer | userPreferences; SETTINGS; el propio `10_locale.R` leído en el turno | PAT-01, cifra o premisa sin respaldo | otro: la función acumula `faltantes` de a una variable | 0 | 1 comando de arreglo detenido por su propia salvaguarda (sin escritura); 1 turno del titular |
| Fila 3 de la compuerta de dudas, sesión 33 | asistente lo señaló espontáneamente (al revisar el fallo que pegó el titular) | se entregó como criterio de éxito `suitedoc` 0.3.0, heredado del traspaso v31 a través del v32, sin medir la versión vigente del paquete en el kit, que es 0.6.0 | preferencias del titular, marcador de fuente (premisa de hecho heredada de un documento anterior no es fuente); SETTINGS §1.2.6 | el predicado de la compuerta se copió del traspaso sin cotejarlo con el `DESCRIPTION` del kit, que estaba conectado | userPreferences; SETTINGS; el kit conectado en la sesión | PAT-01, cifra o premisa sin respaldo | cifras-datos: `herramientas_dev/suitedoc/DESCRIPTION` dice `Version: 0.6.0` | 1 (fila 5 de esta tabla: premisa sin respaldo) | ninguno en resultados (el paquete no estaba instalado y el comando falló antes de comparar); 1 criterio corregido |
| Mensajes de cartera de #14 (siete bloques copiables), sesión 33 | usuario lo corrigió (la sesión de `slep_paes` refutó la premisa) | se afirmó que «3 SLEP» cambian `agno_traspaso_educ` a 2029; la diferencia medida era por fila SLEP x comuna y afecta a 3 comunas (Zapallar de Petorca, El Carmen de Valle Diguillín y Santo Domingo de del Litoral), mientras el resto de cada SLEP sigue en su año; el error viajó a los siete mensajes y a la respuesta del chat | preferencias del titular, marcador de fuente (premisa de un encargo con la forma exacta de la medición); SETTINGS §1.2.6 | la salida de la comparación (tuplas con `cod_com_rbd`) se resumió por el nombre del SLEP sin leer la columna de comuna | userPreferences; SETTINGS | PAT-01, cifra o premisa sin respaldo | cifras-datos: cada tupla de la diferencia traía `cod_com_rbd` (5405, 16104, 5606) | 2 (filas 5 y 6 de esta tabla: premisa sin respaldo) | 1 sesión de otro proyecto detenida por la premisa falsa; 7 mensajes por corregir |
| Encargo a11 de la sesión 32 (bloque 2 de la ordenación), detectado en la sesión 33 | asistente lo señaló espontáneamente (al preparar el bloque 6) | el encargo movió con `git mv` tres obsoletos a `_archivo/20260925/`, ruta que el `.gitignore` ignoraba; el commit `8d0bddb` los registra como borrados y la historia no tiene ningún archivo bajo `_archivo/`, así que solo existen en el disco del Mac; el LOG y el traspaso v32 los dieron por archivados | SETTINGS §1.2.6, «Ningún comando asume el entorno»; POLITICA §1.5 (`_archivo/` se versiona) | el encargo no midió `git check-ignore` del destino antes de mover, y la verificación comparó hashes en disco, no en el índice | SETTINGS; POLITICA; protocolo de encargos §2.2 | PAT-03, supuesto sobre el entorno de ejecución ajeno | encargos-premisas: el `.gitignore` traía la línea `_archivo/` y `git ls-files _archivo` daba 0 después del commit | 0 | 3 archivos fuera de git desde la sesión 32 (repuestos en `3068d04`); afirmación falsa en el LOG a11 y en el traspaso v32 |
| Pregunta al titular sobre `31_depurar_directorio_oficial.R` (D-S33-6), sesión 33 | asistente lo señaló espontáneamente (al leer sus citas para el encargo) | la pregunta afirmó que el script «se ejecutó una vez y queda como evidencia»; su cabecera y `gobernanza_datos.md` §«Patrón vigente» dicen que es el paso que genera la versión pública versionada del directorio, reutilizable ante cada actualización, y que su hermano en `slep_idps` vive en `30_procesamiento/`; el titular decidió sobre esa premisa | preferencias del titular, marcador de fuente (premisa de hecho de una decisión); SETTINGS §1.2.6 | la opción se redactó desde la falta de llamadas en el pipeline, sin leer la cabecera del script ni sus citas vivas | userPreferences; SETTINGS; el marcador de ordenación v32 (fila cancelada con sus citas) | PAT-01, cifra o premisa sin respaldo | cifras-datos: `gobernanza_datos.md:101` fija el script como generador de la versión pública | 3 (filas 5, 6 y 7 de esta tabla) | 1 decisión del titular rehecha |
| Redacción del encargo de ordenación (DE-01 del log, T1 paso 6), sesión 33 | detectado en ejecución por Claude Code (rama del inventario) | se dejó como hipótesis que `95_inventariar_versionado.R` corre en la estación Windows; la simulación se hizo en un contenedor Linux y el recolector, invocado desde R, toma el `bash.exe` de WSL sin distribución; el bloque 6 no corrió | protocolo de encargos §2 (medir en el entorno de ejecución lo que la simulación no reproduce) | se trató la simulación en Linux como suficiente para una pieza que depende del sistema operativo | la rama del encargo (cubrió el caso sin daño) | PAT-03, supuesto sobre el entorno de ejecución ajeno | encargos-premisas: pieza del kit que llama a `bash` desde R en Windows | 0 | tarea congelada (T3 y bloque 6 a un encargo nuevo) |
| Planilla de #15 (`20261210_categoria_desempeno_costa_central.xlsx`, hoja `leeme`), sesión 33 | usuario lo corrigió | se afirmó que los RBD 1668, 1669, 14347 y 14829 «solo imparten educación parvularia» y se excluyeron sin consultar su ficha; el directorio los registra con códigos de enseñanza 212, 213, 216 y 217 (educación especial) | preferencias del titular, marcador de fuente (afirmación sobre contenido de un archivo no verificada) | el filtro de niveles usó solo los rangos 110-199 y 310-999 y la etiqueta «parvularia» se infirió del residuo sin leer los códigos | userPreferences | PAT-01, cifra o premisa sin respaldo | cifras-datos: clasificar establecimientos por descarte de códigos de enseñanza | 0 | planilla con texto falso en `leeme` (corregida por el titular en su copia) |
| Planilla de #15, filas de los RBD 1666 y 1710, sesión 33 | usuario lo corrigió | se presentaron como «Sin ficha en el portal» en las hojas de básica y media, como si faltara un dato, cuando son establecimientos de educación de adultos a los que no se aplica Simce ni Categoría de Desempeño | preferencias del titular, marcador de fuente (premisa no verificada sobre el universo) | el universo se armó por códigos de enseñanza sin separar adultos y especial, que están fuera de la Categoría | userPreferences | PAT-01, cifra o premisa sin respaldo | cifras-datos: universo de la Categoría definido sin excluir adultos ni especial | 1 (fila 11 de esta tabla) | dos filas engañosas en la planilla; excluidas de los insumos del pipeline |

**Fricciones:**

- friccion: el titular tuvo que pedir dos veces comandos con ruta completa → todo comando lleva `Set-Location -LiteralPath`.
- friccion: el titular pidió dejar de insistir en contactar a la Agencia → la base oficial se espera, no se gestiona.
- friccion: el titular pidió no recibir copias nuevas de archivos que ya corrigió en su copia → se corrige río abajo sin reenviar.

# Pendientes nuevos de la sesión 33 (insumo de la §11 del traspaso v33)

Registrados a pedido del titular el 2026-12-09. Se copian al inventario de pendientes del traspaso v33 al cierre.

| # | Descripción | Tipo | Estado medido en la sesión 33 | Criterio de éxito sugerido |
|---|---|---|---|---|
| 14 | Reemplazar el listado de SLEP (`20_insumos/auxiliares/202602_Listado_SLEP_2026_vf.xlsx`, hoja «Listado SLEP», leído por `30_procesamiento/30_construir_auxiliares.R`) por la versión actualizada que tiene el titular, y propagar el reemplazo a los demás proyectos que usan un registro similar | insumo actualizado; cartera | El adjunto no llegó a la sesión 33. Mismo md5 (`daf94e50…`) en `slep_idps`, `slep_servicio_educativo_regional` y `slep_simce_adecuado` (como `listado_slep_2026.xlsx`). Código que lo referencia además en `slep_central_datos`, `slep_ficha_establecimiento`, `slep_lectoescritura` y `slep_paes` (fuente: `md5sum` y `git grep` en `C:\GitHub`, sesión 33) | archivo nuevo en este repo con columnas compatibles con `30_construir_auxiliares.R`, pipeline completo y pruebas en verde; mensaje en bloque copiable para cada proyecto restante |
| 15 | Extraer desde la Agencia de Calidad (`agenciaorienta.gob.cl`, p. ej. `/docente/media/1664`) la Categoría de Desempeño 2026 y entregar un Excel con una hoja por SLEP y nivel (`costa_central_basica`, `costa_central_media`, ...), cada una con comuna, RBD, nombre del establecimiento, nivel, categoría 2026 y otros datos de identificación relevantes | producto nuevo (scraping) | sin iniciar; relacionado con #10 (Simce 2025 y categoría preliminar) | planilla con todas las hojas SLEP × nivel, conteos por hoja contrastados con la fuente y código en R versionado |

Avance de #14 en la sesión 33: el reemplazo en este repo quedó en el commit `5c03e19` (paso 30 con parquet idénticos, medido en un clon de `05a470e`). Quedan los otros 7 proyectos: se entregaron al titular mensajes copiables para sus sesiones.

## Decisiones del titular en la sesión 33 (para la ordenación, pendiente 2 de la ruta)

- D-S33-1: los 5 binarios de `20_insumos/auxiliares/` (`rex_589.pdf`, `rex_1440.pdf`, `rex_1459.pdf`, `glosas_directorio_oficial_ee.pdf`, `condiciones_uso_bd.doc`) dejan de versionarse (B14); quedan en disco, ignorados.
- D-S33-2: `50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.docx` se convierte a `.md` con el mismo nombre y el `.docx` deja de versionarse.
- D-S33-3: `docs/index.html` se declara excepción de estructura (GitHub Pages publica desde `docs/`).
- D-S33-4: para #15, la fuente es Agencia Orienta con el perfil Docente del Perfilador, que es abierto (no pide credenciales); la página de un RBD muestra la Categoría de Desempeño por nivel. Una lectura directa de su API desde el navegador fue denegada por la capa de permisos de la sesión 33: el método de extracción queda por definir con el titular.
- D-S33-5: `CLAUDE.md` se versiona (POLITICA 6.8; deja sin efecto la decisión #8 del traspaso v32).
- D-S33-6: `20_insumos/auxiliares/31_depurar_directorio_oficial.R` va a `50_documentacion/andamios/` (B7, ejecutado una vez en la sesión 27).
- Por SETTINGS §4.7 (nada se borra): el `.docx` de la decisión y `50_documentacion/traspasos/.gitkeep` van a `_archivo/20261209/` con `git mv` dentro del encargo de ordenación; los tres obsoletos que el a11 dejó fuera de git vuelven a `_archivo/20260925/` desde la historia (`8d0bddb~1`).
- D-S33-6 (corregida): `31_depurar_directorio_oficial.R` va a `30_procesamiento/` (no a `andamios/`): genera la versión pública del directorio en cada actualización (fila 9 del registro de errores). Sus dos citas a la ruta anterior (`30_construir_auxiliares.R:57`, comentario, y `gobernanza_datos.md:101`) se corrigen en un cambio aparte, después de la ordenación.
- D-S33-7: el `.docx` de la decisión de granularidad queda versionado en `_archivo/20261209/` con una fila `versionar` en `50_excepciones_versionado.md`; el titular resuelve así la tensión entre SETTINGS §4.7 (nada se borra) y POLITICA §3.5 (binario versionado solo si el código lo necesita).

## #15: fuente medida en la sesión 33 (2026-12-10)

- La Agencia publicó la Categoría de Desempeño 2026 el 2026-12-09 (noticia «Mineduc relanza el Sistema de Aseguramiento de la Calidad y presenta resultados de la Categoría de Desempeño 2026», agenciaeducacion.cl).
- El buscador de la portada lee un listado público de establecimientos (`wp-content/plugins/buscador-categoria-desempeno/assets/data/establecimientos.json`, campos `rbd` y `rbd_nombre`) y abre `https://categoriadesempeño.agenciaeducacion.cl/?rbd=<RBD>`, que pide elegir perfil en el Perfilador; el perfil Docente entra sin credenciales, pero el sitio vuelve a pedir el perfil por cada RBD.
- La ficha de cada RBD es una página renderizada en el servidor (sin API visible), con selector de nivel (Educación básica / Educación media) y un «Historial de Categoría de Desempeño» por nivel: 2017, 2018, 2019, 2020 y 2026, cada año con su categoría, la fecha en que se informó y la base de cálculo (2020 repite la de 2019). Ejemplo medido: RBD 1664, media, Insuficiente en los cinco años. Un RBD sin categoría muestra «No se encontró información para el RBD <n>».
- Pedido del titular para el producto: recopilar 2017, 2018, 2019, 2020 (réplica de 2019) y 2026, por nivel.

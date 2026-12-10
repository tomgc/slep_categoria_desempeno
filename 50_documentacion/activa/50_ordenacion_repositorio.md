# Ordenación del repositorio (POLITICA 6.8, SETTINGS §4.7, v53)

> Marcador de SETTINGS §4.7.3, punto 7. Lo escribió el encargo `20261209_ordenacion_repositorio` con los valores medidos en su ejecución (log del expediente), no de memoria. La ordenación anterior (encargos a11 y a11b, 2026-09-26) está en el historial de este archivo.

- **Fecha:** 2026-12-10.
- **Expediente:** `50_documentacion/encargos/202612/20261209_ordenacion_repositorio/` (encargo y log).
- **Último commit de la ordenación:** `3068d04`.
- **Censo inicial:** `Censo: perfil=proyecto | versionados: 173 | en_lugar: 86 | excluidos: 83 | exceptuados: 0 | con_desvio: 4 | desvios: 4 (estructurales: 2, menores: 2) | sin_versionar: 5`
- **Censo final:** `Censo: perfil=proyecto | versionados: 177 | en_lugar: 86 | excluidos: 88 | exceptuados: 3 | con_desvio: 0 | desvios: 0 (estructurales: 0, menores: 0) | sin_versionar: 7`

## Conteo por bloque

| Bloque | Qué | Archivos | Commit |
|---|---|---|---|
| 1 | traspasos y normativos (solo comprobación) | 0 movidos | sin commit |
| 2 | obsoletos | 0 movidos | sin commit |
| 3 | nomenclatura | 0 renombres (2 exceptuados en el bloque 5) | sin commit |
| 4 | escáner | 0 cambios (ya excluía node_modules, packrat y venv) | sin commit |
| 5 | conformidad | 2 movidos a `_archivo/20261209/`, 3 repuestos en `_archivo/20260925/`, 3 excepciones de estructura, retiro de la línea `_archivo/` | `3068d04` |
| 6 | versionado | no registrado en esta corrida (ver las dudas del log del expediente) | sin registrar |

## Detalle

- **Bloque 5:** `50_documentacion/traspasos/.gitkeep` y `50_documentacion/activa/decisiones/20260613_decision_granularidad_matricula.docx` pasan a `_archivo/20261209/` con su ruta relativa (D-S33-2). Los tres obsoletos que el encargo a11 movió a `_archivo/20260925/` cuando esa carpeta estaba ignorada (y que por eso salieron de git en `8d0bddb`) vuelven desde `8d0bddb~1` con sus blobs originales. Excepciones en `50_excepciones_estructura.md`: `docs/` (GitHub Pages, D-S33-3), la librería `react-dom` (D1 del traspaso v32) y `contrato_categoria_desempeno_v1.md` (fijado por nombre en el pipeline).
- **Bloque 6:** no se registró (sus dudas están en el log del expediente) y la I10 sigue no exigible; si alcanzó a commitearse, ese commit es el último commit de la ordenación que figura arriba.

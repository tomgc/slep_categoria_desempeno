# Contrato público: Categoría de Desempeño por establecimiento (v2.1)

## Archivo

- **Nombre:** `categoria_rbd_contrato.parquet`
- **Ruta:** `40_salidas/categoria_rbd_contrato.parquet`
- **Generado por:** `30_procesamiento/34_exportar_contrato_categoria.R`
- **Origen:** `40_salidas/intermedios/categoria_rbd.parquet` (interno, producido
  por `31_leer_normalizar.R`), con selección de columnas, sin filtrado de filas.

## Columnas

| Columna | Tipo | Dominio de valores |
|---|---|---|
| `rbd` | character | Rol Base de Datos: identificador único del establecimiento. |
| `nivel` | character | `"basica"` \| `"media"`. Nunca se mezclan. |
| `anio` | integer | 2016 a 2019 y 2026. Entre 2020 y 2025 no hubo una nueva categorización. |
| `categoria` | character | `"ALTO"`, `"MEDIO"`, `"MEDIO-BAJO"`, `"INSUFICIENTE"`, `"s/i"`. **`"s/i"` es un valor de categoría válido** (sin categoría vigente ese año), **no un `NA`**. `"MEDIO-BAJO"` incluye a «Medio-Bajo provisorio», la etiqueta de un establecimiento nuevo en el nivel; la distingue `provisorio`. |
| `motivo_sin_categoria` | character | `"baja_matricula"` \| `"falta_informacion"` \| `NA`. **Poblado únicamente cuando `categoria == "s/i"`**; `NA` en el resto de las filas. |
| `provisorio` | logical | `TRUE` si la Agencia etiquetó la categoría como «Medio-Bajo provisorio (nuevo)» o «Medio-Bajo (nuevo)»; `FALSE` en el resto, nunca `NA`. Solo es `TRUE` cuando `categoria == "MEDIO-BAJO"`. No es un resultado (`decisiones/20261230_decision_medio_bajo_provisorio.md`): un consumidor que muestre la categoría de un establecimiento debería decirlo. |

Columnas excluidas del contrato (presentes en el intermedio de origen, no
expuestas aquí por ser redundantes para un consumidor que ya mantiene su
propio catálogo territorial, p. ej. vía `slep_minuta_asistencia`): `nom_rbd`,
`cod_com_rbd`, `cod_reg_rbd`, `cod_depe2`.

## Grano

Una fila por **rbd × nivel × año** (51.704 filas en la versión actual: 41.244 de
2016 a 2019 y 10.460 de 2026). Sin duplicados dentro de esa llave.

## Cobertura temporal

**2016 a 2019 y 2026,** con cobertura nacional en todos los años. Educación
básica cubre los cinco; educación media empieza en 2017 (la fuente no publica
categoría de media para 2016). El motor público expone `anio_vigente = 2026`; este
contrato no filtra por año vigente, expone la serie histórica completa. Para una
serie, 2019 y 2026 son evaluaciones seguidas.

## Lo que el contrato no trae

Los avances y las alertas del motor no se exportan. Quien los necesite carga las
reglas de `10_utils/10_alertas.R` (`alertas_de_cortes()`), que son la única fuente,
y no las reescribe; desde la v2.1, este parquet trae las columnas que piden. El SLEP de
cada establecimiento tampoco viaja aquí: cambia con cada traspaso y cada
postergación, y su fuente es el catálogo territorial de cada proyecto.

## Gobernanza

Dato **público**, publicado por la Agencia de Calidad de la Educación
(clasificación Alto / Medio / Medio-Bajo / Insuficiente, difundida
nominalmente en su portal "Localiza tu colegio"). **Sin restricción** de uso
o redistribución más allá de las condiciones de uso generales de la Agencia.
No contiene datos por estudiante, RUT ni información personal de terceros.

## Advertencia de uso

**Esto es CONTEXTO, no un indicador "positivo" evaluable; no aplica el gate
de criterio positivo de `slep_minuta_buenas_senales`.** La Categoría de
Desempeño es una clasificación de la Agencia de Calidad que ya considera el
contexto socioeconómico del establecimiento en su propia metodología; no es
una señal binaria de "bien/mal" que un consumidor externo deba evaluar como
positiva o negativa bajo un gate propio. Un consumidor que necesite juzgar
"desempeño positivo" debe tratar esta columna como dato descriptivo de
entrada, no como el resultado de esa evaluación.

## Versionado

- **v2.1** (2026-12-30): suma la columna `provisorio`, pedida por
  `slep_ficha_establecimiento`. Las otras cinco columnas y sus filas no cambian.
- **v2** (2026-12-29): entra 2026, desde la base nacional de la Agencia. Las
  columnas, sus tipos y las 41.244 filas de 2016 a 2019 no cambian. Un consumidor
  que supone años contiguos, o que 2019 es el último, tiene que revisarlo.
- **v1** (2026-07-04): primera versión del contrato. 5 columnas: `rbd`,
  `nivel`, `anio`, `categoria`, `motivo_sin_categoria`.

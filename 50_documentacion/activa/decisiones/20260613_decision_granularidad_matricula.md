# INFORME TÉCNICO

> Conversión a Markdown (sesión 33, 2026-12-09, D-S33-2) del original `20260613_decision_granularidad_matricula.docx`; texto sin cambios salvo las rayas largas y los puntos medios, reemplazados por comas, dos puntos o guiones.

Escaneo de insumos de matrícula nacional

Base documental para el proyecto slep_categoria_desempeno

Serie analizada: Registro de Matrícula Única Oficial 2016–2025 (MINEDUC, Centro de Estudios)

Fuente: Sistema de Información General de Estudiantes (SIGE)

Unidad: Área de Monitoreo y Seguimiento de Procesos y Resultados Educativos, SLEP Costa Central

Fecha: 13 de junio de 2026

Tipo de sesión: ONE-OFF (tarea aislada de análisis exploratorio)


## 1. Resumen ejecutivo

Este informe documenta el escaneo exploratorio de los insumos públicos de matrícula nacional del MINEDUC para la serie 2016–2025, realizado para fundamentar dos decisiones del proyecto slep_categoria_desempeno: (a) la viabilidad de separar enseñanza básica y media en toda la serie y (b) la granularidad con que se mostrará la matrícula en la ficha del establecimiento.

El escaneo se ejecutó en Positron con un perfilado perezoso sobre disco (DuckDB), sin materializar las tablas en memoria. Se procesaron 10 archivos CSV (~5,4 GB en total, ~550 MB cada uno) y se perfilaron esquema, tipos, cardinalidad de RBD y cobertura por nivel.

#### Conclusiones principales

- Esquema estable en toda la serie. Las variables necesarias para el corte básica/media (RBD, COD_ENSE, COD_ENSE2, COD_GRADO) están presentes en los 10 años.
- El corte básica/media es sólido. Se resuelve con COD_ENSE2 (2 = básica; 5 y 7 = media jóvenes), sin ambigüedad documentada ni empírica.
- Dato decisivo para la ficha: en 2025, 2.547 de 10.949 establecimientos (23,3%) imparten básica y media simultáneamente, y la proporción crece de forma sostenida desde 2016 (20,0%).
- Recomendación de granularidad: matrícula del nivel de la categoría con el total del EE entre paréntesis (opción 3), con supresión condicional del paréntesis cuando el EE es de nivel único. La descartada opción de "solo total" mezclaría niveles en una cifra para 1 de cada 4 EE, violando el invariante del proyecto.
- Restricciones temporales a considerar: ESTADO_ESTAB no es confiable en 2016–2017 y NOMBRE_SLEP solo existe desde 2024; el universo SLEP histórico debe derivarse por COD_COM_RBD.

## 2. Alcance y método

### 2.1 Objetivo

Determinar, contra los datos reales (no solo contra las glosas), qué granularidad de matrícula es posible y recomendable en la ficha del establecimiento del motor de Categoría de Desempeño, respetando el invariante del proyecto: básica y media nunca se mezclan en una cifra agregada.

### 2.2 Insumos

Directorio: 20_insumos/publicos/ dentro de slep_analisis_matricula. Patrón de nombres: matricula_cem_AAAA.csv (extensión .csv/.CSV mixta, tratada con coincidencia insensible a mayúsculas). Serie continua 2016–2025, sin huecos.

Acompañan a cada año un PDF de glosas (glosas_matricula_AAAA.pdf) y un Excel de frecuencias (frecuencias_matricula_AAAA.xlsx), no utilizados en este escaneo.

### 2.3 Procedimiento

Dos scripts de R, ejecutados en Positron:

- 01_escanear_insumos.R, inventario del directorio sin abrir archivos (peso, extensión, año, continuidad de la serie).
- 02_escanear_csv_matricula.R, perfilado de los CSV con DuckDB (read_csv_auto): esquema y tipos por año, matriz de disponibilidad de variables clave, conteos de filas y RBD distintos, y cobertura por nivel.

> Nota metodológica, por qué DuckDB y no readr/vroom
> Con ~3,5 millones de filas por archivo y 10 años, cargar en memoria es innecesario para un perfilado. DuckDB consulta el CSV en disco y resuelve COUNT(DISTINCT) y filtros en el motor; R solo recibe escalares. La inferencia de tipos usa una muestra acotada (sample_size = 50000), no el archivo completo, un sample_size = -1 obligaría a leer toda la serie solo para el DESCRIBE.

## 3. Inventario del directorio

Resultado de 01_escanear_insumos.R. El volumen de los CSV justifica por sí solo el enfoque perezoso.

| Extensión | N° archivos | Peso total |
|---|---|---|
| csv | 10 | 5.484 MB |
| pdf | 10 | 5,94 MB |
| xlsx | 10 | 1,05 MB |

#### Detalle de CSV anuales

| Año | Archivo | Peso | Modificado |
|---|---|---|---|
| 2016 | matricula_cem_2016.csv | 515 MB | 2017-11-14 |
| 2017 | matricula_cem_2017.csv | 530 MB | 2017-12-11 |
| 2018 | matricula_cem_2018.csv | 526 MB | 2018-10-05 |
| 2019 | matricula_cem_2019.csv | 551 MB | 2019-10-30 |
| 2020 | matricula_cem_2020.csv | 549 MB | 2020-09-21 |
| 2021 | matricula_cem_2021.csv | 560 MB | 2021-09-13 |
| 2022 | matricula_cem_2022.csv | 563 MB | 2022-09-08 |
| 2023 | matricula_cem_2023.csv | 561 MB | 2023-09-07 |
| 2024 | matricula_cem_2024.csv | 563 MB | 2024-11-11 |
| 2025 | matricula_cem_2025.csv | 566 MB | 2025-09-23 |

## 4. Esquema y disponibilidad de variables

El esquema es estable en toda la serie. Para la decisión de granularidad importan las variables de identificación, nivel y grado; todas están presentes los 10 años, con dos excepciones temporales detalladas abajo.

### 4.1 Variables clave (identificación, nivel y grado)

| Variable | 2016–17 | 2018 | 2019–23 | 2024–25 |
|---|---|---|---|---|
| RBD | Sí | Sí | Sí | Sí |
| COD_ENSE | Sí | Sí | Sí | Sí |
| COD_ENSE2 | Sí | Sí | Sí | Sí |
| COD_ENSE3 | Sí | Sí | Sí | Sí |
| COD_GRADO | Sí | Sí | Sí | Sí |
| COD_GRADO2 | Sí | Sí | Sí | Sí |
| ENS | Sí | Sí | Sí | Sí |
| ESTADO_ESTAB | Sí* | Sí | Sí | Sí |
| NOMBRE_SLEP | n/d | n/d | n/d | Sí |

* En 2016–2017 la columna existe pero no es confiable para aislar establecimientos funcionando (ver §6.1).

### 4.2 Diccionario operativo de las variables relevantes

| Variable | Rol en el proyecto |
|---|---|
| RBD | Identificador del establecimiento. Clave de agregación de la ficha. Cardinalidad ~11.000–11.900 por año. |
| COD_ENSE | Código de enseñanza detallado (Anexo II). Permite distinguir HC, TP, artística, especial y adultos. |
| COD_ENSE2 | Niveles agrupados (Anexo III). Variable de corte básica/media del proyecto. Ver §5. |
| COD_ENSE3 | Niveles con educación especial reasignada (Anexo IV). Útil si se decide reasignar especial a básica/parvularia. |
| COD_GRADO | Grado dentro del nivel (Anexo V). Habilita matrícula por grado si se requiere mayor detalle en la ficha. |
| ESTADO_ESTAB | 1 = funcionando. Filtro estándar desde 2015; no confiable 2016–2017 en estos datos. |
| NOMBRE_SLEP | Nombre del Servicio Local. Solo desde 2024. No usar como llave del universo SLEP histórico. |
| COD_COM_RBD | Comuna del establecimiento. Llave recomendada para construir el universo SLEP Costa Central en toda la serie. |

## 5. Corte básica / media

El invariante del proyecto exige que ninguna cifra agregada mezcle básica y media. El corte se resuelve con COD_ENSE2, cuyo dominio se verificó empíricamente en el año más reciente (2025).

### 5.1 Mapeo de COD_ENSE2 al invariante

| COD_ENSE2 | Descripción (Anexo III) | Tratamiento en el proyecto |
|---|---|---|
| 1 | Educación Parvularia | Excluido |
| 2 | Enseñanza Básica Niños | BÁSICA |
| 3 | Educación Básica Adultos | Excluido |
| 4 | Educación Especial | Reasignado (ver COD_ENSE3) |
| 5 | Media Humanístico-Científica Jóvenes | MEDIA |
| 6 | Media Humanístico-Científica Adultos | Excluido |
| 7 | Media Técnico-Profesional y Artística Jóvenes | MEDIA |
| 8 | Media Técnico-Profesional y Artística Adultos | Excluido |

> Decisión de corte
> BÁSICA = COD_ENSE2 == 2 , MEDIA = COD_ENSE2 %in% c(5, 7).
> Parvularia, adultos (3, 6, 8) y educación especial (4) quedan fuera del motor de Categoría de Desempeño por definición del producto. Si más adelante se decide incorporar educación especial, usar COD_ENSE3 para su reasignación, nunca sumándola directamente a básica o media.

### 5.2 Cobertura por nivel, verificación empírica

Conteo de establecimientos (RBD distintos) con matrícula en cada nivel, por año. La última columna -EE que imparten ambos niveles- es el insumo central de la decisión de granularidad.

| Año | Filas | RBD dist. | RBD func. | c/ Básica | c/ Media | Básica y Media |
|---|---|---|---|---|---|---|
| 2016 | 3.550.949 | 11.863 | n/d | 8.336 | 2.948 | 2.373 |
| 2017 | 3.558.394 | 11.754 | n/d | 8.276 | 2.969 | 2.399 |
| 2018 | 3.582.448 | 11.582 | 11.574 | 8.204 | 2.993 | 2.434 |
| 2019 | 3.624.343 | 11.462 | 11.451 | 8.121 | 3.003 | 2.446 |
| 2020 | 3.608.786 | 11.350 | 11.342 | 8.063 | 3.016 | 2.467 |
| 2021 | 3.626.456 | 11.287 | 11.285 | 8.030 | 3.020 | 2.479 |
| 2022 | 3.644.548 | 11.220 | 11.216 | 7.977 | 3.038 | 2.497 |
| 2023 | 3.631.065 | 11.125 | 11.123 | 7.919 | 3.058 | 2.518 |
| 2024 | 3.582.943 | 11.049 | 11.048 | 7.869 | 3.070 | 2.528 |
| 2025 | 3.541.840 | 10.949 | 10.945 | 7.809 | 3.091 | 2.547 |

Filas = registros del CSV (≈ matrículas individuales). RBD func. = establecimientos con ESTADO_ESTAB = 1 (no disponible 2016–2017).

## 6. Hallazgos y advertencias para el proyecto

### 6.1 ESTADO_ESTAB no confiable en 2016–2017

El perfilado devolvió NA en establecimientos funcionando para 2016 y 2017. La glosa indica que el filtro ESTADO_ESTAB = 1 aplica desde 2015, pero en estos archivos la columna no permite aislar el universo funcionando en esos dos años.

Implicancia: para 2016–2017, usar el universo completo de RBD o derivar el estado por otra vía (p. ej., presencia de matrícula > 0). Para 2018 en adelante el filtro es directo.

### 6.2 NOMBRE_SLEP solo desde 2024

La columna que nombra el Servicio Local aparece recién en 2024. Para construir el universo SLEP Costa Central (Viña del Mar, Concón, Quintero, Puchuncaví) de forma homogénea en toda la serie, filtrar por COD_COM_RBD con los códigos comunales, no por NOMBRE_SLEP.

### 6.3 Tendencia estructural: solapamiento creciente de niveles

La proporción de EE que imparten básica y media a la vez no es marginal ni estable: crece de forma monótona en toda la serie. Esto refuerza que la ficha no puede tratar la matrícula total como cifra única.

| Año | % EE con básica y media |
|---|---|
| 2016 | 20,0% |
| 2017 | 20,4% |
| 2018 | 21,0% |
| 2019 | 21,3% |
| 2020 | 21,7% |
| 2021 | 22,0% |
| 2022 | 22,3% |
| 2023 | 22,6% |
| 2024 | 22,9% |
| 2025 | 23,3% |

### 6.4 Caso de 7 registros 'no binario' en 2025

La glosa 2025 documenta la eliminación temporal de 7 casos con categoría de género 'no binario' (Ley N° 19.628). Irrelevante para conteos de establecimientos y matrícula por nivel; se deja constancia por trazabilidad. El total 2025 informado (3.541.840) ya descuenta esos casos.

## 7. Recomendación de granularidad

Se evaluaron tres opciones de presentación de matrícula en la ficha del establecimiento:

| Opción | Descripción | Veredicto |
|---|---|---|
| 1: Total | Una sola cifra de matrícula total del EE. | Descartada |
| 2: Por nivel | Matrícula desglosada por nivel, sin total. | Insuficiente |
| 3: Nivel + total | Matrícula del nivel de la categoría, con el total del EE entre paréntesis. | Recomendada |

### 7.1 Fundamento contra los datos

- Opción 1 (descartada): para el 23,3% de los EE en 2025 -y proporción creciente- una cifra única de matrícula total suma básica y media en un mismo número, violando el invariante del proyecto en la capa de presentación.
- Opción 2 (insuficiente): respeta el corte, pero pierde la referencia de tamaño del establecimiento, útil para lectura e interpretación de la categoría.
- Opción 3 (recomendada): la cifra de la categoría permanece monovalente (básica o media, nunca sumadas) y el total entre paréntesis aporta contexto de tamaño sin contaminar el corte.

> Recomendación
> Opción 3, matrícula del nivel de la categoría con el total del EE entre paréntesis.
> Es la única que preserva el invariante básica/media y, a la vez, entrega el tamaño del establecimiento como referencia.

### 7.2 Matiz de implementación

En 2025, el 76,7% de los EE imparte un solo nivel (10.949 − 2.547 = 8.402 de nivel único entre los que tienen básica o media). Para ellos, el total entre paréntesis repetiría la cifra del nivel, generando ruido visual.

Propuesta: mostrar el paréntesis de forma condicional, solo cuando el total del EE difiere de la matrícula del nivel de la categoría. Encaja con la preferencia de formato condicional inteligente y evita redundancia en la mayoría de las fichas.

> Regla de presentación sugerida
> matricula_nivel si total_ee == matricula_nivel
> matricula_nivel (total_ee) si total_ee != matricula_nivel

## 8. Insumos para el motor de Categoría de Desempeño

Síntesis operativa que el proyecto principal puede tomar como punto de partida.

### 8.1 Constantes de corte

> BASICA_ENSE2 <- 2L
> MEDIA_ENSE2 <- c(5L, 7L)
> COMUNAS_SLEP_CC <- c(<cod_com Viña, Concón, Quintero, Puchuncaví>)

### 8.2 Secuencia de lectura recomendada por año

- Leer el CSV del año con lectura perezosa (DuckDB o arrow) filtrando solo columnas necesarias: RBD, COD_COM_RBD, COD_ENSE2, COD_GRADO, ESTADO_ESTAB, MRUN.
- Restringir al universo SLEP CC por COD_COM_RBD %in% COMUNAS_SLEP_CC.
- Para años ≥ 2018, filtrar ESTADO_ESTAB == 1; para 2016–2017, usar el universo completo o derivar el estado.
- Etiquetar nivel: nivel = case_when(COD_ENSE2 == 2 ~ "Básica", COD_ENSE2 %in% c(5,7) ~ "Media") y descartar el resto para el motor.
- Agregar matrícula por RBD y nivel (conteo de MRUN), manteniendo básica y media en filas separadas, nunca sumadas.

### 8.3 Invariante a verificar en tests

Cualquier cifra agregada del motor debe poder rastrearse a un único valor de nivel. Un test mínimo: ninguna fila de salida con matrícula agregada debe combinar COD_ENSE2 == 2 con COD_ENSE2 %in% c(5,7). Encaja con la futura infraestructura de testthat del proyecto.

## 9. Limitaciones del escaneo

- La inferencia de tipos usó muestra acotada (50.000 filas). Es fiable para las variables de corte (siempre pobladas), pero columnas intermitentes o muy vacías (p. ej. COD_MEN) podrían requerir tipado explícito al consumirlas.
- Los conteos por nivel cuentan establecimientos con al menos una matrícula en el nivel; no validan consistencia interna de COD_GRADO dentro de cada COD_ENSE.
- El escaneo no verifica unicidad de MRUN (un estudiante podría aparecer en más de un RBD). Si la matrícula de la ficha debe ser por estudiante único, validar duplicados al construir el motor.
- El dominio de COD_ENSE2 se verificó en detalle solo para 2025; la glosa garantiza estabilidad del Anexo III en la serie, pero conviene una verificación rápida del dominio si se observan anomalías.

## 10. Reproducibilidad

Scripts y entorno para regenerar este escaneo.

| Componente | Detalle |
|---|---|
| Entorno | R 4.5.2 (aarch64-apple-darwin20), Positron |
| Scripts | 01_escanear_insumos.R, 02_escanear_csv_matricula.R (raíz del proyecto) |
| Dependencias | here, fs, dplyr, stringr, tibble, purrr, duckdb, DBI (autoinstaladas) |
| Motor de lectura | DuckDB read_csv_auto, sample_size = 50000, ignore_errors = true |
| Insumos | 20_insumos/publicos/matricula_cem_2016..2025.csv |
| Fecha de corrida | 13 de junio de 2026 |

Fin del informe.

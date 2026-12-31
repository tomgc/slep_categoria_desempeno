# Log acumulativo de cierres — slep_categoria_desempeno

## v30 — 2026-09-25

Instrumento: cierre_sesion_autonomo_cc_v15.md | kit 63b3233

- kit: sincronizado (`fetch` + `merge --ff-only`, sin cambios pendientes)
- normativos: actualizados desde el kit (POLITICA_PROYECTO.md v5.8, SETTINGS_Y_PROMPTS_OPERACIONALES.md v38), ausentes en `activa/` al abrir; copiados en F6. **No entran al commit:** `.gitignore` (líneas 42-43) los ignora por decisión del proyecto; quedan como copia local.
- intento previo: una primera corrida del mismo paquete se detuvo en F5 por I2 (el resumen estadístico sumaba 89 con U = 90, filas de las sesiones 25-29 ausentes). El titular lo corrigió en `09e9412` y el cierre se volvió a correr con el mismo paquete.

| condicion | severidad | resultado |
|---|---|---|
| F0.0.a HERRAMIENTAS_DEV_PATH definida, kit sincronizable | BLOQUEA | pasa |
| F0.0.b normativos del proyecto más nuevos que el kit | BLOQUEA | pasa |
| F0.0.b normativos del kit más nuevos o ausentes en activa/ | REPARA | reparada: ausentes → copiados desde el kit (ignorados por .gitignore, sin commit) |
| F0.1 .git y traspasos/ presentes | BLOQUEA | pasa |
| F0.2 un solo paquete, front matter completo, delimitadores, sin placeholders | BLOQUEA | pasa |
| F0.2 campos derivados con valor | ADVIERTE | pasa |
| F0.3 raiz_proyecto = pwd | BLOQUEA | pasa |
| F0.4 correlativo triple (v30 = paquete = 29 + 1) | BLOQUEA | pasa |
| F0.5 n = backlog_entradas_nuevas (7 = 7) | BLOQUEA | pasa |
| F0.5 numeración provisional contigua ascendente (91-97) | BLOQUEA | pasa |
| F0.5 desplazamiento k | REPARA | pasa |
| F0.5 referencias cruzadas al rango provisional | ADVIERTE | pasa |
| F0.5 sesion_nueva = última sesión del detalle + 1 | ADVIERTE | advertencia: sesion_nueva 30; último encabezado del detalle es la sesión 27 (esperado 28); el resumen ya registra 28 y 29 con N = 0 |
| F0.5 fecha_cierre = fecha de la máquina | ADVIERTE | pasa |
| F0.5bis reparto contra disco (7 líneas, control positivo) | BLOQUEA | pasa |
| F0.5ter recuento diferido que cuadra | REPARA | pasa |
| F0.6 settings_version = encabezado del kit | BLOQUEA | pasa |
| F0.6 compuerta de dudas presente | BLOQUEA | pasa |
| F0.6 N de la compuerta de dudas | ADVIERTE | pasa |
| F0.7 árbol limpio en rutas del cierre | BLOQUEA | pasa |
| F0.7bis archivo > 50 MB o dato sensible fuera de rutas del cierre | BLOQUEA | pasa |
| F0.8 marcadores <<EJECUTOR>> en ESTADO | BLOQUEA | pasa |
| F2 encabezados estructurales únicos | BLOQUEA | pasa |
| F2 encabezado de sesión reconocible en el detalle | BLOQUEA | pasa |
| F2 fila del paquete normalizada al formato de la tabla | REPARA | pasa |
| F3 rótulo del catálogo aplicable sin disparo | ADVIERTE | pasa (sin historia previa) |
| F3 cifras sin rótulo | ADVIERTE | advertencia: porcentajes de la tabla temática desfasados en disco (p. ej. 15 para 13/90); recalculados sobre 97 por R12 |
| F4 I1 numeración 1→97 | BLOQUEA | pasa |
| F4 I2 cuadratura del resumen (30 filas, suma 97) | BLOQUEA | pasa |
| F4 I2bis cuadratura temática (N = 97; % = 97 por redondeo entero de 14 celdas) | BLOQUEA | pasa |
| F4 I3 filas del resumen = 29 + 1 | BLOQUEA | pasa |
| F4 I4 magnitudes viejas sobrevivientes | ADVIERTE | advertencia: 90 aparece solo en contextos históricos (Delta v27, Delta v30, fila de la sesión 29) |
| F4 I5 autorreferencias de cifras | ADVIERTE | pasa |
| F4 I6 gobernanza | BLOQUEA | pasa (un hit léxico preexistente en la c.22: nombra la regla, no expone datos) |
| F4 I7 exactamente 1 traspaso vigente | BLOQUEA | pasa |
| F7.1 staging sin rutas excluidas ni disparos de I6 | BLOQUEA | pasa (sin commit de trabajo) |
| F8 diff de distribución vacío | BLOQUEA | pasa |
| autoría: traspaso §3 y §10 afirman que v01-v28 se archivaron en un commit previo al cierre | ADVIERTE | advertencia: ese commit no existió; el archivado de v01-v29 lo hizo F6 de este cierre |
| modelo de la sesión 30 en el resumen | ADVIERTE | advertencia: el paquete no lo declara; fila con `no registrado` (precedente fila 27) |

renumeracion: sin desplazamiento (91→97, k = 0)

patron de entrada: `^[0-9]+\. \*\*`

### Rótulos

| ID | disparos |
|---|---|
| R6 (total del resumen) | 1 |
| R10/R13 (nota de conteo: "tiene N entradas (1-N)") | 1 |
| R12 (tabla temática: N y %; categoría líder en la nota de conteo) | 15 |
| R13 (nota de conteo: "la tabla temática suma N") | 1 |

catalogo no aplicable: R1, R2, R3, R4, R5, R7, R8, R9, R11 (9 de 13)

catalogo aplicable: sin historia previa; los disparos de este cierre lo fundan.

### Invariantes

I1 pasa · I2 pasa · I2bis pasa · I3 pasa · I4 advierte · I5 pasa · I6 pasa · I7 pasa

### Clasificación temática resultante (sobre 97)

| Categoría | N | % |
|---|---|---|
| Diseño UI — Motor base y diseño | 16 | 16 |
| Scaffold e inicialización | 12 | 12 |
| Diseño UI — Hoja comparativa | 9 | 9 |
| Documentación de proyecto | 11 | 11 |
| Diseño UI — Modo establecimiento | 13 | 13 |
| Datos y normalización | 6 | 6 |
| Pipeline R | 6 | 6 |
| Orquestación | 4 | 4 |
| Validación / integridad | 4 | 4 |
| Documentación (en producto) | 2 | 2 |
| Migración y publicación / DevOps | 9 | 9 |
| Calidad de código / pipeline | 2 | 2 |
| Gobernanza de datos | 1 | 1 |
| Accesibilidad y usabilidad | 2 | 2 |

### Commits

- hash de trabajo: ninguno (árbol limpio al abrir el cierre)
- hash de documentación: `fa019e4` (traspaso v30, archivado de v01-v29 en `traspasos/archivo/`, backlog, snapshots del escáner con poda de 2)
- push: por publicar

## v31 — 2026-09-25

Instrumento: cierre_sesion_autonomo_cc_v15.md | kit 63b3233

- kit: sincronizado (`fetch` + `merge --ff-only`, sin cambios pendientes)
- normativos: al día (POLITICA_PROYECTO.md v5.8 y SETTINGS_Y_PROMPTS_OPERACIONALES.md v38, encabezados iguales en el kit y en `activa/`)

| condicion | severidad | resultado |
|---|---|---|
| F0.0.a HERRAMIENTAS_DEV_PATH definida, kit sincronizable | BLOQUEA | pasa |
| F0.0.a kit sin sincronizar (sin red) | ADVIERTE | pasa |
| F0.0.b normativos del proyecto más nuevos que el kit | BLOQUEA | pasa |
| F0.0.b normativos del kit más nuevos o ausentes en activa/ | REPARA | pasa (iguales) |
| F0.1 .git y traspasos/ presentes | BLOQUEA | pasa |
| F0.2 un solo paquete, front matter completo, delimitadores, sin placeholders | BLOQUEA | pasa |
| F0.2 campos derivados con valor | ADVIERTE | pasa |
| F0.3 raiz_proyecto = pwd | BLOQUEA | pasa |
| F0.4 correlativo triple (v31 = paquete = 30 + 1) | BLOQUEA | pasa |
| F0.5 n = backlog_entradas_nuevas (6 = 6) | BLOQUEA | pasa |
| F0.5 numeración provisional contigua ascendente (98-103) | BLOQUEA | pasa |
| F0.5 desplazamiento k | REPARA | pasa (k = 0) |
| F0.5 referencias cruzadas al rango provisional | ADVIERTE | pasa (k = 0, no aplica) |
| F0.5 sesion_nueva = última sesión del detalle + 1 (31 = 30 + 1) | ADVIERTE | pasa |
| F0.5 fecha_cierre = fecha de la máquina | ADVIERTE | pasa |
| F0.5bis reparto contra disco (6 líneas, 5 categorías existentes, control positivo) | BLOQUEA | pasa |
| F0.5ter recuento diferido que cuadra | REPARA | pasa (vigente declarado) |
| F0.6 settings_version = encabezado del kit | BLOQUEA | pasa |
| F0.6 compuerta de dudas presente | BLOQUEA | pasa |
| F0.6 N de la compuerta de dudas (2 filas registradas; 1 más cerrada en sesión) | ADVIERTE | pasa |
| F0.7 árbol limpio en rutas del cierre | BLOQUEA | pasa |
| F0.7bis archivo > 50 MB o dato sensible fuera de rutas del cierre | BLOQUEA | pasa (lista vacía) |
| F0.8 marcadores <<EJECUTOR>> en ESTADO | BLOQUEA | pasa |
| F2 encabezados estructurales únicos | BLOQUEA | pasa |
| F2 encabezado de sesión reconocible en el detalle | BLOQUEA | pasa |
| F2 fila del paquete normalizada al formato de la tabla | REPARA | pasa (filas compuestas por el ejecutor) |
| F3 rótulo del catálogo aplicable sin disparo | ADVIERTE | pasa (R6, R10, R12 y R13 dispararon) |
| F3 cifras sin rótulo | ADVIERTE | pasa (las cifras de las zonas declarativas son históricas fechadas: resolución b) |
| F4 I1 numeración 1→103 | BLOQUEA | pasa |
| F4 I2 cuadratura del resumen (31 filas, suma 103) | BLOQUEA | pasa |
| F4 I2bis cuadratura temática (N = 103; % = 103 por redondeo entero de 14 celdas) | BLOQUEA | pasa |
| F4 I3 filas del resumen = 30 + 1 | BLOQUEA | pasa |
| F4 I4 magnitudes viejas sobrevivientes | ADVIERTE | pasa (97 y 30 solo en contextos históricos; apariciones listadas abajo) |
| F4 I5 autorreferencias de cifras | ADVIERTE | advertencia: lectura del delta v31 "suma dos entradas más" (cuadra: c.99 y c.100); traspaso §5 "Seis entradas nuevas" (cuadra con n = 6) |
| F4 I6 gobernanza | BLOQUEA | pasa (solo hits léxicos: "tokens" del tema, "todo", "Metodologicas") |
| F4 I7 exactamente 1 traspaso vigente | BLOQUEA | pasa |
| F7.1 staging sin rutas excluidas ni disparos de I6 | BLOQUEA | pasa (sin commit de trabajo) |
| F8 diff de distribución vacío | BLOQUEA | pasa |
| autoría: cifra de errores del traspaso §2 | ADVIERTE | advertencia: §2 dice "tres de ellos del mismo patrón (esperado falso por construcción)"; §15 tiene 2 filas con ese patrón en la sesión 31 (filas 1 y 3), igual que §11 #11 y la propuesta PAT-14 |
| autoría: ruta absoluta de usuario en el traspaso §14 | ADVIERTE | advertencia: el mensaje de reapertura cita `/Users/…/slep_categoria_desempeno`; I6 no lo cubre (solo OneDrive) y el traspaso v30 no traía rutas absolutas |
| modelo de la sesión 31 en el resumen | ADVIERTE | pasa (Opus 5.5, tomado del traspaso §1) |

renumeracion: sin desplazamiento (98→103, k = 0)

patron de entrada: `^[0-9]+\. \*\*`

### Rótulos

| ID | disparos |
|---|---|
| R6 (total del resumen) | 1 |
| R10/R13 (nota de conteo: "tiene N entradas (1-N)") | 1 |
| R12 (tabla temática: N y % de 14 filas, 5 con cambio; categoría líder en la nota de conteo) | 15 |
| R13 (nota de conteo: "la tabla temática suma N") | 1 |

catalogo no aplicable: R1, R2, R3, R4, R5, R7, R8, R9, R11 (9 de 13), sin disparos

catalogo aplicable (del cierre v30): R6, R10, R12, R13; los cuatro dispararon.

### Invariantes

I1 pasa · I2 pasa · I2bis pasa · I3 pasa · I4 pasa · I5 advierte · I6 pasa · I7 pasa

### Clasificación temática resultante (sobre 103)

| Categoría | N | % |
|---|---|---|
| Diseño UI — Motor base y diseño | 17 | 17 |
| Scaffold e inicialización | 12 | 12 |
| Diseño UI — Hoja comparativa | 9 | 9 |
| Documentación de proyecto | 12 | 12 |
| Diseño UI — Modo establecimiento | 13 | 13 |
| Datos y normalización | 6 | 6 |
| Pipeline R | 6 | 6 |
| Orquestación | 4 | 4 |
| Validación / integridad | 4 | 4 |
| Documentación (en producto) | 2 | 2 |
| Migración y publicación / DevOps | 10 | 10 |
| Calidad de código / pipeline | 3 | 3 |
| Gobernanza de datos | 1 | 1 |
| Accesibilidad y usabilidad | 4 | 4 |

### Apariciones de I4 (backlog tras el cierre)

- línea 162: "Pipeline R 30-32" (fila de la sesión 2: numeración de scripts), histórica
- línea 189: "fila completada en la sesión 30" (fila de la sesión 29), histórica
- línea 190: fila de la sesión 30 del resumen, histórica
- líneas 1138 y 1142: Delta v30 (90 → 97), nota fechada
- línea 1154: Delta v31 (97 → 103), transición de este cierre

### Commits

- hash de trabajo: ninguno (árbol limpio al abrir el cierre)
- hash de documentación: `0493919` (traspaso v31, archivado de v30 en `traspasos/archivo/`, backlog, snapshots del escáner con poda de 2)
- push: por publicar

## v32 — 2026-09-26

Instrumento: cierre_sesion_autonomo_cc_v15.md | kit 63b3233

kit: sincronizado (fetch + merge --ff-only, sin divergencia)
normativos: al día (POLITICA_PROYECTO.md v5.8, SETTINGS_Y_PROMPTS_OPERACIONALES.md v38, iguales en kit y `activa/`)

### Tabla de severidades

| condicion | severidad | resultado |
|---|---|---|
| F0.0 kit sincronizado (fetch + merge --ff-only) | BLOQUEA | pasa |
| F0.0 normativos del proyecto al día respecto del kit | REPARA | pasa (sin diferencia, no requirió copia) |
| F0.1 guardia de repo (`raiz_proyecto` = `pwd`) | BLOQUEA | pasa |
| F0.4 correlativo triple (`traspaso_nuevo` = nombre del paquete = máx(vNN)+1) | BLOQUEA | pasa |
| F0.5 `n` = `backlog_entradas_nuevas` (5 = 5) | BLOQUEA | pasa |
| F0.5 numeración provisional contigua ascendente (104-108) | BLOQUEA | pasa |
| F0.5 desplazamiento `k` | REPARA | pasa (k = 0, sin renumeración) |
| F0.5bis reparto contra disco (5 categorías, control positivo) | BLOQUEA | pasa |
| F0.6 `settings_version` = encabezado del kit sincronizado | BLOQUEA | pasa |
| F0.6 `compuerta_dudas` (4 registradas = 4 filas del traspaso) | BLOQUEA | pasa |
| F0.7 árbol limpio en traspasos/, backlog, ESTADO y log | BLOQUEA | pasa |
| F0.8 marcadores `<<EJECUTOR>>` en ESTADO | BLOQUEA | pasa |
| F2 encabezados estructurales únicos (Detalle cronológico, Resumen, Delta, Clasificación temática) | BLOQUEA | pasa |
| F3 catálogo aplicable (R6, R10, R12, R13) | ADVIERTE | pasa (los cuatro dispararon) |
| F3 cifras sin rótulo en zonas declarativas | ADVIERTE | pasa (ninguna nueva) |
| F4 I1 numeración 1→108 contigua sin huecos ni duplicados | BLOQUEA | pasa |
| F4 I2 cuadratura del resumen (suma 108) | BLOQUEA | pasa |
| F4 I2bis cuadratura temática (columna N suma 108) | BLOQUEA | pasa |
| F4 I3 filas del resumen (31→32) | BLOQUEA | pasa |
| F4 I4 magnitudes viejas sobrevivientes | ADVIERTE | pasa (apariciones históricas legítimas, listadas abajo) |
| F4 I5 autorreferencias de cifras | ADVIERTE | pasa (sin autorreferencia nueva) |
| F4 I6 gobernanza (RUT, rutas absolutas, credenciales) | BLOQUEA | pasa |
| F4 I7 exactamente 1 traspaso vigente | BLOQUEA | pasa |
| F7.1 staging sin rutas excluidas ni disparos de I6 | BLOQUEA | pasa |
| F8 diff de distribución vacío (TRASPASO, ESTADO, BACKLOG_ENTRADAS) | BLOQUEA | pasa |
| árbol de trabajo: carpeta la carpeta de salidas de la aplicación (duplicado del paquete, fuera de todo destino del cierre) | ADVIERTE | advertencia: detectada en la raíz del repo antes de F1; no es contenido del proyecto ni uno de los tres destinos; excluida del commit y eliminada por decisión explícita del titular, no por regla del instrumento |

renumeracion: sin desplazamiento (104→108, k = 0)

patron de entrada: `^[0-9]+\. \*\*`

### Rótulos

| ID | disparos |
|---|---|
| R6 (total del resumen) | 1 |
| R10 (nota de conteo: "tiene N entradas (1-N)") | 1 |
| R12 (tabla temática: N y % de 14 filas; categoría líder en la nota de conteo) | 15 |
| R13 (nota de conteo: "la tabla temática suma N") | 1 |

catalogo no aplicable: R1, R2, R3, R4, R5, R7, R8, R9, R11 (9 de 13), sin disparos

catalogo aplicable (del cierre v31): R6, R10, R12, R13; los cuatro dispararon.

### Invariantes

I1 pasa · I2 pasa · I2bis pasa (columna N suma 108 exacto; % suma 104 de 100, dentro del redondeo de 14 categorías independientes) · I3 pasa · I4 advierte · I5 advierte · I6 pasa · I7 pasa

### Clasificación temática resultante (sobre 108)

| Categoría | N | % |
|---|---|---|
| Diseño UI — Motor base y diseño | 17 | 16 |
| Scaffold e inicialización | 12 | 12 |
| Diseño UI — Hoja comparativa | 9 | 9 |
| Documentación de proyecto | 12 | 11 |
| Diseño UI — Modo establecimiento | 13 | 12 |
| Datos y normalización | 6 | 6 |
| Pipeline R | 6 | 6 |
| Orquestación | 4 | 4 |
| Validación / integridad | 5 | 5 |
| Documentación (en producto) | 2 | 2 |
| Migración y publicación / DevOps | 11 | 10 |
| Calidad de código / pipeline | 4 | 4 |
| Gobernanza de datos | 2 | 2 |
| Accesibilidad y usabilidad | 5 | 5 |

### Apariciones de I4 (backlog tras el cierre)

- línea 949: encabezado "Sesión 31 (cambios 98-103)", histórica
- línea 1011: "retiro de CSS muerto de la sesión 31" en la entrada 106, referencia histórica a la sesión previa
- líneas 1190-1201: Delta v31 (97 → 103), nota fechada anterior a este cierre

### Commits

- hash de trabajo: `8070240` (1 ruta: `50_documentacion/andamios/20260925_errores_asistente_sesion32.md`)
- hash de documentación: `51ef746` (traspaso v32, archivado de v31 en `traspasos/archivo/`, backlog, snapshots del escáner con poda de 2)
- push: por publicar

## v33 — 2026-12-10

Instrumento: cierre_sesion_autonomo_cc_v18.md | kit 30dd8bb

kit: sincronizado (fetch + merge --ff-only, sin divergencia: 0 0)
normativos: al día (POLITICA_PROYECTO.md v6.8, SETTINGS_Y_PROMPTS_OPERACIONALES.md v53, idénticos en kit y `activa/`)

### Tabla de severidades

| condicion | severidad | resultado |
|---|---|---|
| F0.0 kit sincronizado (fetch + merge --ff-only) | BLOQUEA | pasa |
| F0.0 normativos del proyecto al día respecto del kit | REPARA | pasa (sin diferencia, no requirió copia) |
| F0.1 `.git` y `traspasos/` presentes | BLOQUEA | pasa |
| F0.1 alias de estación (`slep.estacion` = `estacion_windows`) | BLOQUEA | pasa |
| F0.2 un solo paquete, delimitadores y cero placeholders | BLOQUEA | pasa |
| F0.2 campo derivado con valor en el front matter | ADVIERTE | pasa (ninguno) |
| F0.3 guardia de repo (`raiz_proyecto` = `pwd`) | BLOQUEA | pasa |
| F0.4 correlativo triple (`traspaso_nuevo` = nombre del paquete = máx(vNN)+1) | BLOQUEA | pasa |
| F0.5 `n` = `backlog_entradas_nuevas` (3 = 3) | BLOQUEA | pasa |
| F0.5 numeración provisional contigua ascendente (109-111) | BLOQUEA | pasa |
| F0.5 desplazamiento `k` | REPARA | pasa (k = 0, sin renumeración) |
| F0.5 `sesion_nueva` = última sesión en disco + 1 (33) | ADVIERTE | pasa |
| F0.5 `fecha_cierre` = fecha de la máquina (2026-12-10) | ADVIERTE | pasa |
| F0.5bis reparto contra disco (3 categorías existentes, control positivo) | BLOQUEA | pasa |
| F0.5ter recuento temático | REPARA | pasa (`vigente`, no aplica) |
| F0.6 `settings_version` = encabezado del kit sincronizado | BLOQUEA | pasa |
| F0.6 `compuerta_dudas` (3 registradas = 3 filas del traspaso) | BLOQUEA | pasa |
| F0.7 árbol limpio en traspasos/, backlog, ESTADO, log y normativos | BLOQUEA | pasa |
| F0.7bis archivos fuera de destinos (> 50 MB o datos sensibles) | BLOQUEA | pasa (2 rutas, ninguna > 50 MB ni sensible) |
| F0.8 marcadores `<<EJECUTOR>>` en ESTADO | BLOQUEA | pasa |
| F2 encabezados estructurales únicos (Detalle cronológico, Resumen, Delta, Clasificación temática) | BLOQUEA | pasa |
| F3 catálogo aplicable (R6, R10, R12, R13) | ADVIERTE | pasa (los cuatro dispararon) |
| F3 cifras sin rótulo en zonas declarativas | ADVIERTE | pasa (ninguna nueva) |
| F4 I1 numeración 1→111 contigua sin huecos ni duplicados | BLOQUEA | pasa |
| F4 I2 cuadratura del resumen (suma 111) | BLOQUEA | pasa |
| F4 I2bis cuadratura temática (columna N suma 111) | BLOQUEA | pasa |
| F4 I3 filas del resumen (32→33) | BLOQUEA | pasa |
| F4 I4 magnitudes viejas sobrevivientes | ADVIERTE | pasa (apariciones históricas legítimas, listadas abajo) |
| F4 I5 autorreferencias de cifras | ADVIERTE | pasa (sin autorreferencia nueva) |
| F4 I6 gobernanza (RUT, rutas absolutas, credenciales, atribución, placeholders) | BLOQUEA | pasa |
| F4 I7 exactamente 1 traspaso vigente | BLOQUEA | pasa |
| F4.1 IE1 archivos de encargo fuera de un expediente | ADVIERTE | pasa (0 rutas; migración declarada) |
| F4.1 IE2 fichas válidas | ADVIERTE | pasa (fichas: 1, válidas: 1, inválidas: 0, interrumpidas: 0) |
| F4.1 IE4 raíz de `andamios/` sin archivos de encargo | ADVIERTE | pasa (0 rutas) |
| F7.1 staging sin rutas excluidas ni disparos de I6 | BLOQUEA | pasa |
| F7.2 IE3 índice de encargos idéntico al regenerado | REPARA | reparada: `20261209_ordenacion_repositorio` en `auditado` → `cerrado` (1 fila cambiada) |
| F8 diff de distribución vacío (TRASPASO, ESTADO, BACKLOG_ENTRADAS) | BLOQUEA | pasa |
| árbol de trabajo: carpeta `50_documentacion/encargos/202612/20261210_categoria_2026_costa_central/` (solo la subcarpeta vacía `anexos/`) | ADVIERTE | advertencia: sigue en disco (pendiente #18 del traspaso v33, tarea del titular); git no la ve y el cierre no la borra |

renumeracion: sin desplazamiento (109→111, k = 0)

patron de entrada: `^[0-9]+\. \*\*`

### Rótulos

| ID | disparos |
|---|---|
| R6 (total del resumen) | 1 |
| R10 (nota de conteo: "tiene N entradas (1-N)") | 1 |
| R12 (tabla temática: 7 filas con N o % cambiado; categoría líder en la nota de conteo) | 8 |
| R13 (nota de conteo: "la tabla temática suma N") | 1 |

catalogo no aplicable: R1, R2, R3, R4, R5, R7, R8, R9, R11 (9 de 13), sin disparos

catalogo aplicable (del cierre v32): R6, R10, R12, R13; los cuatro dispararon.

### Invariantes

I1 pasa · I2 pasa · I2bis pasa (columna N suma 111 exacto; % suma 102 de 100, dentro del redondeo de 14 categorías independientes) · I3 pasa · I4 pasa · I5 pasa · I6 pasa · I7 pasa

IE1 pasa · IE2 pasa · IE3 reparada (índice regenerado, 1 fila) · IE4 pasa

### Clasificación temática resultante (sobre 111)

| Categoría | N | % |
|---|---|---|
| Diseño UI — Motor base y diseño | 17 | 15 |
| Scaffold e inicialización | 12 | 11 |
| Diseño UI — Hoja comparativa | 9 | 8 |
| Documentación de proyecto | 13 | 12 |
| Diseño UI — Modo establecimiento | 13 | 12 |
| Datos y normalización | 7 | 6 |
| Pipeline R | 6 | 5 |
| Orquestación | 4 | 4 |
| Validación / integridad | 5 | 5 |
| Documentación (en producto) | 2 | 2 |
| Migración y publicación / DevOps | 12 | 11 |
| Calidad de código / pipeline | 4 | 4 |
| Gobernanza de datos | 2 | 2 |
| Accesibilidad y usabilidad | 5 | 5 |

### Apariciones de I4 (backlog tras el cierre)

- línea 994: encabezado "Sesión 32 (cambios 104-108)", histórica
- línea 1022: entrada 108, histórica
- líneas 1225-1236: Delta v32 (103 → 108), nota fechada anterior a este cierre
- línea 1238: Delta v33 "(108 → 111)", rango de origen del propio delta

### Commits

- hash de trabajo: `8833712` (2 rutas: `50_documentacion/andamios/20261209_errores_asistente_sesion33.md`, `50_documentacion/andamios/20261209_pendientes_sesion33.md`)
- hash de documentación: `ecca893` (traspaso v33, archivado de v32 en `traspasos/archivo/`, backlog, índice de encargos regenerado, snapshots del escáner con poda de 2)
- push: por publicar

## v34 — 2026-12-11

Instrumento: cierre_sesion_autonomo_cc_v18.md | kit 30dd8bb

kit: sincronizado (fetch + merge --ff-only, sin divergencia: 0 0)
normativos: al día (POLITICA_PROYECTO.md v6.8, SETTINGS_Y_PROMPTS_OPERACIONALES.md v53, idénticos en kit y `activa/`)

### Tabla de severidades

| condicion | severidad | resultado |
|---|---|---|
| F0.0 kit sincronizado (fetch + merge --ff-only) | BLOQUEA | pasa |
| F0.0 normativos del proyecto al día respecto del kit | REPARA | pasa (sin diferencia, no requirió copia) |
| F0.1 `.git` y `traspasos/` presentes | BLOQUEA | pasa |
| F0.1 alias de estación (`slep.estacion` = `estacion_windows`) | BLOQUEA | pasa |
| F0.2 un solo paquete, delimitadores y cero placeholders | BLOQUEA | pasa |
| F0.2 campo derivado con valor en el front matter | ADVIERTE | pasa (ninguno) |
| F0.3 guardia de repo (`raiz_proyecto` = `pwd`) | BLOQUEA | pasa |
| F0.4 correlativo triple (`traspaso_nuevo` = nombre del paquete = máx(vNN)+1) | BLOQUEA | pasa |
| F0.5 `n` = `backlog_entradas_nuevas` (5 = 5) | BLOQUEA | pasa |
| F0.5 numeración provisional contigua ascendente (112-116) | BLOQUEA | pasa |
| F0.5 desplazamiento `k` | REPARA | pasa (k = 0, sin renumeración) |
| F0.5 `sesion_nueva` = última sesión en disco + 1 (34) | ADVIERTE | pasa |
| F0.5 `fecha_cierre` = fecha de la máquina (2026-12-11) | ADVIERTE | pasa |
| F0.5bis reparto contra disco (5 categorías existentes, control positivo) | BLOQUEA | pasa |
| F0.5ter recuento temático | REPARA | pasa (`vigente`, no aplica) |
| F0.6 `settings_version` = encabezado del kit sincronizado | BLOQUEA | pasa |
| F0.6 `compuerta_dudas` (4 registradas = 4 filas del traspaso) | BLOQUEA | pasa |
| F0.7 árbol limpio en traspasos/, backlog, ESTADO, log y normativos | BLOQUEA | pasa |
| F0.7bis archivos fuera de destinos (> 50 MB o datos sensibles) | BLOQUEA | pasa (2 rutas, ninguna > 50 MB ni sensible) |
| F0.8 marcadores `<<EJECUTOR>>` en ESTADO | BLOQUEA | pasa |
| F2 encabezados estructurales únicos (Detalle cronológico, Resumen, Delta, Clasificación temática) | BLOQUEA | pasa |
| F3 catálogo aplicable (R6, R10, R12, R13) | ADVIERTE | pasa (los cuatro dispararon) |
| F3 cifras sin rótulo en zonas declarativas | ADVIERTE | pasa (ninguna nueva) |
| F4 I1 numeración 1→116 contigua sin huecos ni duplicados | BLOQUEA | pasa |
| F4 I2 cuadratura del resumen (suma 116) | BLOQUEA | pasa |
| F4 I2bis cuadratura temática (columna N suma 116) | BLOQUEA | pasa |
| F4 I3 filas del resumen (33→34) | BLOQUEA | pasa |
| F4 I4 magnitudes viejas sobrevivientes | ADVIERTE | pasa (apariciones históricas legítimas, listadas abajo) |
| F4 I5 autorreferencias de cifras | ADVIERTE | pasa (sin autorreferencia nueva) |
| F4 I6 gobernanza (RUT, rutas absolutas, credenciales, atribución, placeholders) | BLOQUEA | pasa |
| F4 I7 exactamente 1 traspaso vigente | BLOQUEA | pasa |
| F4.1 IE1 archivos de encargo fuera de un expediente | ADVIERTE | pasa (0 rutas; migración declarada) |
| F4.1 IE2 fichas válidas | ADVIERTE | pasa (fichas: 4, válidas: 4, inválidas: 0, interrumpidas: 0) |
| F4.1 IE4 raíz de `andamios/` sin archivos de encargo | ADVIERTE | pasa (0 rutas) |
| F7.1 staging sin rutas excluidas ni disparos de I6 | BLOQUEA | pasa |
| F7.2 IE3 índice de encargos idéntico al regenerado | REPARA | pasa (índice al día, 0 filas cambiadas) |
| F8 diff de distribución vacío (TRASPASO, ESTADO, BACKLOG_ENTRADAS) | BLOQUEA | pasa |

renumeracion: sin desplazamiento (112→116, k = 0)

patron de entrada: `^[0-9]+\. \*\*`

### Rótulos

| ID | disparos |
|---|---|
| R6 (total del resumen) | 1 |
| R10 (nota de conteo: "tiene N entradas (1-N)") | 1 |
| R12 (tabla temática: 12 filas con N o % cambiado; categoría líder en la nota de conteo) | 13 |
| R13 (nota de conteo: "la tabla temática suma N") | 1 |

catalogo no aplicable: R1, R2, R3, R4, R5, R7, R8, R9, R11 (9 de 13), sin disparos

catalogo aplicable (del cierre v33): R6, R10, R12, R13; los cuatro dispararon.

### Invariantes

I1 pasa · I2 pasa · I2bis pasa (columna N suma 116 exacto; % suma 99 de 100, dentro del redondeo de 14 categorías independientes) · I3 pasa · I4 pasa · I5 pasa · I6 pasa · I7 pasa

IE1 pasa · IE2 pasa · IE3 pasa (índice al día) · IE4 pasa

### Clasificación temática resultante (sobre 116)

| Categoría | N | % |
|---|---|---|
| Diseño UI — Motor base y diseño | 18 | 16 |
| Scaffold e inicialización | 12 | 10 |
| Diseño UI — Hoja comparativa | 9 | 8 |
| Documentación de proyecto | 14 | 12 |
| Diseño UI — Modo establecimiento | 13 | 11 |
| Datos y normalización | 8 | 7 |
| Pipeline R | 7 | 6 |
| Orquestación | 4 | 3 |
| Validación / integridad | 5 | 4 |
| Documentación (en producto) | 2 | 2 |
| Migración y publicación / DevOps | 12 | 10 |
| Calidad de código / pipeline | 4 | 3 |
| Gobernanza de datos | 3 | 3 |
| Accesibilidad y usabilidad | 5 | 4 |

### Apariciones de I4 (backlog tras el cierre)

- línea 193: fila 33 del resumen, histórica
- línea 1030: encabezado "Sesión 33 (cambios 109-111)", histórica
- línea 1043: entrada 111, histórica
- líneas 1276-1285: Delta v33 (108 → 111), nota fechada anterior a este cierre
- línea 1287: Delta v34 "(111 → 116)", rango de origen del propio delta

### Commits

- hash de trabajo: `745b04f` (2 rutas: `50_documentacion/andamios/20261210_errores_asistente_sesion34.md`, `50_documentacion/andamios/20261210_pendientes_sesion34.md`)
- hash de documentación: `e6133c7` (traspaso v34, archivado de v33 en `traspasos/archivo/`, backlog, snapshots del escáner con poda de 2)
- push: por publicar

## v35 — 2026-12-14

Instrumento: cierre_sesion_autonomo_cc_v18.md | kit 30dd8bb

kit: sincronizado (fetch + merge --ff-only, sin divergencia: 0 0)
normativos: al día (POLITICA_PROYECTO.md v6.8, SETTINGS_Y_PROMPTS_OPERACIONALES.md v53, idénticos en kit y `activa/`)

### Tabla de severidades

| condicion | severidad | resultado |
|---|---|---|
| F0.0 kit sincronizado (fetch + merge --ff-only) | BLOQUEA | pasa |
| F0.0 normativos del proyecto al día respecto del kit | REPARA | pasa (sin diferencia, no requirió copia) |
| F0.1 `.git` y `traspasos/` presentes | BLOQUEA | pasa |
| F0.1 alias de estación (`slep.estacion` = `estacion_windows`) | BLOQUEA | pasa |
| F0.2 un solo paquete, delimitadores y cero placeholders | BLOQUEA | pasa |
| F0.2 campo derivado con valor en el front matter | ADVIERTE | pasa (ninguno) |
| F0.3 guardia de repo (`raiz_proyecto` = `pwd`) | BLOQUEA | pasa |
| F0.4 correlativo triple (`traspaso_nuevo` = nombre del paquete = máx(vNN)+1) | BLOQUEA | pasa |
| F0.5 `n` = `backlog_entradas_nuevas` (3 = 3) | BLOQUEA | pasa |
| F0.5 numeración provisional contigua ascendente (117-119) | BLOQUEA | pasa |
| F0.5 desplazamiento `k` | REPARA | pasa (k = 0, sin renumeración) |
| F0.5 `sesion_nueva` = última sesión en disco + 1 (35) | ADVIERTE | pasa |
| F0.5 `fecha_cierre` = fecha de la máquina | ADVIERTE | advertencia: `fecha_cierre` 2026-12-11 ≠ fecha de la máquina 2026-12-14 (paquete redactado el día de la sesión, cierre ejecutado después) |
| F0.5bis reparto contra disco (2 categorías existentes, control positivo) | BLOQUEA | pasa |
| F0.5ter recuento temático | REPARA | pasa (`vigente`, no aplica) |
| F0.6 `settings_version` = encabezado del kit sincronizado | BLOQUEA | pasa |
| F0.6 `compuerta_dudas` (5 registradas = 5 filas del traspaso) | BLOQUEA | pasa |
| F0.7 árbol limpio en traspasos/, backlog, ESTADO, log y normativos | BLOQUEA | pasa |
| F0.7bis archivos fuera de destinos (> 50 MB o datos sensibles) | BLOQUEA | pasa (1 ruta, ni > 50 MB ni sensible) |
| F0.8 marcadores `<<EJECUTOR>>` en ESTADO | BLOQUEA | pasa |
| F2 encabezados estructurales únicos (Detalle cronológico, Resumen, Delta, Clasificación temática) | BLOQUEA | pasa |
| F3 catálogo aplicable (R6, R10, R12, R13) | ADVIERTE | pasa (los cuatro dispararon) |
| F3 cifras sin rótulo en zonas declarativas | ADVIERTE | pasa (ninguna nueva) |
| F4 I1 numeración 1→119 contigua sin huecos ni duplicados | BLOQUEA | pasa |
| F4 I2 cuadratura del resumen (suma 119) | BLOQUEA | pasa |
| F4 I2bis cuadratura temática (columna N suma 119) | BLOQUEA | pasa |
| F4 I3 filas del resumen (34→35) | BLOQUEA | pasa |
| F4 I4 magnitudes viejas sobrevivientes | ADVIERTE | pasa (apariciones históricas legítimas, listadas abajo) |
| F4 I5 autorreferencias de cifras | ADVIERTE | pasa (sin autorreferencia nueva) |
| F4 I6 gobernanza (RUT, rutas absolutas, credenciales, atribución, placeholders) | BLOQUEA | pasa (2 coincidencias de texto histórico preexistente en el backlog: líneas 262 y 290, no son rutas ni placeholders) |
| F4 I7 exactamente 1 traspaso vigente | BLOQUEA | pasa |
| F4.1 IE1 archivos de encargo fuera de un expediente | ADVIERTE | pasa (0 rutas; migración declarada) |
| F4.1 IE2 fichas válidas | ADVIERTE | pasa (fichas: 6, válidas: 6, inválidas: 0, interrumpidas: 0) |
| F4.1 IE4 raíz de `andamios/` sin archivos de encargo | ADVIERTE | pasa (0 rutas) |
| F7.1 staging sin rutas excluidas ni disparos de I6 | BLOQUEA | pasa |
| F7.2 IE3 índice de encargos idéntico al regenerado | REPARA | reparada: 2 filas `auditado` → `cerrado` (`20261211_pulido_motor`, `20261211_trayectorias`); indice: regenerado (2 filas cambiadas) |
| F8 diff de distribución vacío (TRASPASO, ESTADO, BACKLOG_ENTRADAS) | BLOQUEA | pasa |

renumeracion: sin desplazamiento (117→119, k = 0)

patron de entrada: `^[0-9]+\. \*\*`

### Rótulos

| ID | disparos |
|---|---|
| R6 (total del resumen) | 1 |
| R10 (nota de conteo: "tiene N entradas (1-N)") | 1 |
| R12 (tabla temática: 2 filas con N y % cambiados; categoría líder en la nota de conteo) | 3 |
| R13 (nota de conteo: "la tabla temática suma N") | 1 |

catalogo no aplicable: R1, R2, R3, R4, R5, R7, R8, R9, R11 (9 de 13), sin disparos

catalogo aplicable (del cierre v34): R6, R10, R12, R13; los cuatro dispararon.

### Invariantes

I1 pasa · I2 pasa · I2bis pasa (columna N suma 119 exacto; % suma 101 de 100, dentro del redondeo de 14 categorías independientes) · I3 pasa · I4 pasa · I5 pasa · I6 pasa · I7 pasa

IE1 pasa · IE2 pasa · IE3 reparada (índice regenerado, 2 filas) · IE4 pasa

### Clasificación temática resultante (sobre 119)

| Categoría | N | % |
|---|---|---|
| Diseño UI — Motor base y diseño | 20 | 17 |
| Scaffold e inicialización | 12 | 10 |
| Diseño UI — Hoja comparativa | 9 | 8 |
| Documentación de proyecto | 14 | 12 |
| Diseño UI — Modo establecimiento | 13 | 11 |
| Datos y normalización | 8 | 7 |
| Pipeline R | 8 | 7 |
| Orquestación | 4 | 3 |
| Validación / integridad | 5 | 4 |
| Documentación (en producto) | 2 | 2 |
| Migración y publicación / DevOps | 12 | 10 |
| Calidad de código / pipeline | 4 | 3 |
| Gobernanza de datos | 3 | 3 |
| Accesibilidad y usabilidad | 5 | 4 |

### Apariciones de I4 (backlog tras el cierre)

- línea 194: fila 34 del resumen, histórica
- línea 876: "116 resultantes" en la entrada 90, cifra de otra magnitud, histórica
- línea 1052: encabezado "Sesión 34 (cambios 112-116)", histórica
- línea 1080: entrada 116, histórica
- líneas 1314-1325: Delta v34 (111 → 116), nota fechada anterior a este cierre
- línea 1327: Delta v35 "(116 → 119)", rango de origen del propio delta

### Commits

- hash de trabajo: `d29c076` (1 ruta: `50_documentacion/andamios/20261211_errores_asistente_sesion35.md`)
- hash de documentación: `f566382` (traspaso v35, archivado de v34 en `traspasos/archivo/`, backlog, snapshots del escáner con poda de 2, índice de encargos regenerado)
- push: por publicar

## v36 — 2026-12-29

Instrumento: cierre_sesion_autonomo_cc_v21.md | kit 32de4ee

kit: sincronizado (fetch + merge --ff-only, sin divergencia: 0 0); 3 archivos versionados con cambios, los tres dentro de `50_documentacion/` del kit
normativos: actualizados desde el kit (POLITICA_PROYECTO.md v6.8 → v6.9, SETTINGS_Y_PROMPTS_OPERACIONALES.md v53 → v57)

### Tabla de severidades

| condicion | severidad | resultado |
|---|---|---|
| F0.0 kit sincronizado (fetch + merge --ff-only) y sin cambios fuera de su documentación | BLOQUEA | pasa |
| F0.0 kit con documentación a medio editar | ADVIERTE | advertencia: kit con documentación a medio editar (3 archivos) |
| F0.0 POLITICA_PROYECTO.md al día respecto del kit | REPARA | reparada: v6.8 → v6.9 (copia desde el kit) |
| F0.0 SETTINGS_Y_PROMPTS_OPERACIONALES.md al día respecto del kit | REPARA | reparada: v53 → v57 (copia desde el kit) |
| F0.1 `.git` y `traspasos/` presentes | BLOQUEA | pasa |
| F0.1 alias de estación (`slep.estacion` = `estacion_windows`) | BLOQUEA | pasa |
| F0.2 un solo paquete, delimitadores y cero placeholders | BLOQUEA | pasa |
| F0.2 campo derivado con valor en el front matter | ADVIERTE | pasa (ninguno) |
| F0.3 guardia de repo (`proyecto` = nombre del remoto `origin`, en la raíz) | BLOQUEA | pasa |
| F0.4 correlativo triple (`traspaso_nuevo` = nombre del paquete = máx(vNN)+1) | BLOQUEA | pasa |
| F0.5 `n` = `backlog_entradas_nuevas` (8 = 8) | BLOQUEA | pasa |
| F0.5 numeración provisional contigua ascendente (120-127) | BLOQUEA | pasa |
| F0.5 desplazamiento `k` | REPARA | pasa (k = 0, sin renumeración) |
| F0.5 `sesion_nueva` = última sesión en disco + 1 (36) | ADVIERTE | pasa |
| F0.5 `fecha_cierre` = fecha de la máquina (2026-12-29) | ADVIERTE | pasa |
| F0.5bis reparto contra disco (5 categorías existentes, control positivo) | BLOQUEA | pasa |
| F0.5ter recuento temático | REPARA | pasa (`vigente`, no aplica) |
| F0.6 `settings_version` = encabezado del kit sincronizado | BLOQUEA | pasa |
| F0.6 `compuerta_dudas` (6 registradas = 6 filas del traspaso) | BLOQUEA | pasa |
| F0.6 `fuera_del_repositorio` (5 declarados = 5 filas del traspaso) | BLOQUEA | pasa |
| F0.7 árbol limpio en traspasos/, backlog, ESTADO, log y normativos | BLOQUEA | pasa |
| F0.7bis archivos fuera de destinos (> 50 MB o datos sensibles) | BLOQUEA | pasa (4 rutas, ninguna > 50 MB ni sensible) |
| F0.8 marcadores `<<EJECUTOR>>` en ESTADO | BLOQUEA | pasa |
| F2 encabezados estructurales únicos (Detalle cronológico, Resumen, Delta, Clasificación temática) | BLOQUEA | pasa |
| F2 columna del modelo en la fila del resumen | ADVIERTE | advertencia: el paquete no declara el modelo del chat; la fila 36 lleva `Opus 5.5`, el modelo de los siete logs de encargo |
| F3 catálogo aplicable (R6, R10, R12, R13) | ADVIERTE | pasa (los cuatro dispararon) |
| F3 cifras sin rótulo en zonas declarativas | ADVIERTE | pasa (ninguna nueva) |
| F4 I1 numeración 1→127 contigua sin huecos ni duplicados | BLOQUEA | pasa |
| F4 I2 cuadratura del resumen (suma 127) | BLOQUEA | pasa |
| F4 I2bis cuadratura temática (columna N suma 127) | BLOQUEA | pasa |
| F4 I3 filas del resumen (35→36) | BLOQUEA | pasa |
| F4 I4 magnitudes viejas sobrevivientes | ADVIERTE | pasa (apariciones históricas legítimas, listadas abajo) |
| F4 I5 autorreferencias de cifras | ADVIERTE | pasa (sin autorreferencia nueva) |
| F4 I6 gobernanza (RUT, rutas absolutas, credenciales, atribución, placeholders) | BLOQUEA | pasa (0 disparos en las líneas agregadas y en los mensajes de commit) |
| F4 I7 exactamente 1 traspaso vigente | BLOQUEA | pasa |
| F4.1 IE1 archivos de encargo fuera de un expediente | ADVIERTE | pasa (0 rutas; migración declarada) |
| F4.1 IE2 fichas válidas | ADVIERTE | pasa (fichas: 13, válidas: 13, inválidas: 0, interrumpidas: 0) |
| F4.1 IE4 raíz de `andamios/` sin archivos de encargo | ADVIERTE | pasa (0 rutas) |
| F7.1 staging sin rutas excluidas ni disparos de I6 | BLOQUEA | pasa |
| F7.1 registro de errores de la sesión 36 contra la §15 del traspaso | ADVIERTE | advertencia: `50_documentacion/andamios/20261216_errores_asistente_sesion36.md` cita 3 hashes anteriores a la reescritura del 2026-12-27 (`6e99ae6`, `abb5e5a`, `40522e2`); la §15 trae los nuevos (`c209fea`, `300a4f0`, `14ec5f7`) |
| F7.2 IE3 índice de encargos idéntico al regenerado | REPARA | pasa (indice: al dia, 0 filas cambiadas) |
| F7.2 encargos de la sesión 36 en el índice | ADVIERTE | advertencia: los 7 encargos de la sesión 36 no pasan a `cerrado` (6 `auditado`, 1 `ejecutado`), porque el traspaso v36 los cita por nombre y no por la ruta completa del expediente |
| F8 diff de distribución vacío (TRASPASO, ESTADO, BACKLOG_ENTRADAS) | BLOQUEA | pasa |

renumeracion: sin desplazamiento (120→127, k = 0)

patron de entrada: `^[0-9]+\. \*\*`

### Rótulos

| ID | disparos |
|---|---|
| R6 (total del resumen) | 1 |
| R10 (nota de conteo: "tiene N entradas (1-N)") | 1 |
| R12 (tabla temática: 10 filas con N o % cambiados; categoría líder en la nota de conteo) | 11 |
| R13 (nota de conteo: "la tabla temática suma N") | 1 |

catalogo no aplicable: R1, R2, R3, R4, R5, R7, R8, R9, R11 (9 de 13), sin disparos

catalogo aplicable (del cierre v35): R6, R10, R12, R13; los cuatro dispararon.

### Invariantes

I1 pasa · I2 pasa · I2bis pasa (columna N suma 127 exacto; % suma 99 de 100, dentro del redondeo de 14 categorías independientes) · I3 pasa · I4 pasa · I5 pasa · I6 pasa · I7 pasa

IE1 pasa · IE2 pasa · IE3 pasa (índice al día) · IE4 pasa

### Clasificación temática resultante (sobre 127)

| Categoría | N | % |
|---|---|---|
| Diseño UI — Motor base y diseño | 22 | 17 |
| Scaffold e inicialización | 12 | 9 |
| Diseño UI — Hoja comparativa | 9 | 7 |
| Documentación de proyecto | 15 | 12 |
| Diseño UI — Modo establecimiento | 13 | 10 |
| Datos y normalización | 11 | 9 |
| Pipeline R | 9 | 7 |
| Orquestación | 4 | 3 |
| Validación / integridad | 6 | 5 |
| Documentación (en producto) | 2 | 2 |
| Migración y publicación / DevOps | 12 | 9 |
| Calidad de código / pipeline | 4 | 3 |
| Gobernanza de datos | 3 | 2 |
| Accesibilidad y usabilidad | 5 | 4 |

### Apariciones de I4 (backlog tras el cierre)

- línea 195: fila 35 del resumen, histórica
- línea 1090: encabezado "Sesión 35 (cambios 117-119)", histórica
- línea 1106: entrada 119, histórica
- líneas 1384-1391: Delta v35 (116 → 119), nota fechada anterior a este cierre
- línea 1394: Delta v36 "(119 → 127)", rango de origen del propio delta

### Commits

- hash de trabajo: `fdf04de` (4 rutas: `50_documentacion/andamios/20261216_errores_asistente_sesion36.md`, `50_documentacion/andamios/20261217_iniciativa_alineamiento_y_datos_canonicos.md`, `50_documentacion/andamios/20261217_linea_editorial_alertas.md`, `50_documentacion/andamios/20261218_diseno_avances_y_alertas.md`)
- hash de documentación: `f569807` (traspaso v36, archivado de v35 en `traspasos/archivo/`, backlog, normativos copiados desde el kit, snapshots del escáner con poda de 2 archivos)
- push: por publicar

## v37 — 2026-12-31

Instrumento: cierre_sesion_autonomo_cc_v21.md | kit 1ea03cf

kit: sincronizado (fetch + merge --ff-only, sin divergencia: 0 0); sin archivos versionados con cambios
normativos: al día (POLITICA_PROYECTO.md v6.9, SETTINGS_Y_PROMPTS_OPERACIONALES.md v57)

### Tabla de severidades

| condicion | severidad | resultado |
|---|---|---|
| F0.0 kit sincronizado (fetch + merge --ff-only) y sin cambios fuera de su documentación | BLOQUEA | pasa |
| F0.0 kit con documentación a medio editar | ADVIERTE | pasa (0 archivos) |
| F0.0 POLITICA_PROYECTO.md al día respecto del kit | REPARA | pasa (v6.9 en los dos) |
| F0.0 SETTINGS_Y_PROMPTS_OPERACIONALES.md al día respecto del kit | REPARA | pasa (v57 en los dos) |
| F0.1 `.git` y `traspasos/` presentes | BLOQUEA | pasa |
| F0.1 alias de estación (`slep.estacion` = `estacion_windows`) | BLOQUEA | pasa |
| F0.2 un solo paquete, delimitadores y cero placeholders | BLOQUEA | pasa |
| F0.2 campo derivado con valor en el front matter | ADVIERTE | pasa (ninguno) |
| F0.3 guardia de repo (`proyecto` = nombre del remoto `origin`, en la raíz) | BLOQUEA | pasa |
| F0.4 correlativo triple (`traspaso_nuevo` = nombre del paquete = máx(vNN)+1) | BLOQUEA | pasa |
| F0.5 `n` = `backlog_entradas_nuevas` (13 = 13) | BLOQUEA | pasa |
| F0.5 numeración provisional contigua ascendente (128-140) | BLOQUEA | pasa |
| F0.5 desplazamiento `k` | REPARA | pasa (k = 0, sin renumeración) |
| F0.5 `sesion_nueva` = última sesión en disco + 1 (37) | ADVIERTE | pasa |
| F0.5 `fecha_cierre` = fecha de la máquina (2026-12-31) | ADVIERTE | pasa |
| F0.5bis reparto contra disco (6 categorías existentes, control positivo) | BLOQUEA | pasa |
| F0.5ter recuento temático | REPARA | pasa (`vigente`, no aplica) |
| F0.6 `settings_version` = encabezado del kit sincronizado | BLOQUEA | pasa |
| F0.6 `compuerta_dudas` (4 registradas = 4 filas del traspaso) | BLOQUEA | pasa |
| F0.6 `fuera_del_repositorio` (4 declarados = 4 filas del traspaso) | BLOQUEA | pasa |
| F0.7 árbol limpio en traspasos/, backlog, ESTADO, log y normativos | BLOQUEA | pasa |
| F0.7bis archivos fuera de destinos (> 50 MB o datos sensibles) | BLOQUEA | pasa (3 rutas, ninguna > 50 MB ni sensible) |
| F0.8 marcadores `<<EJECUTOR>>` en ESTADO | BLOQUEA | pasa |
| F2 encabezados estructurales únicos (Detalle cronológico, Resumen, Delta, Clasificación temática) | BLOQUEA | pasa |
| F2 columna del modelo en la fila del resumen | ADVIERTE | advertencia: el paquete no declara el modelo del chat; la fila 37 lleva `Opus 5.6`, el modelo de los siete logs de encargo |
| F3 catálogo aplicable (R6, R10, R12, R13) | ADVIERTE | pasa (los cuatro dispararon) |
| F3 cifras sin rótulo en zonas declarativas | ADVIERTE | pasa (ninguna nueva) |
| F4 I1 numeración 1→140 contigua sin huecos ni duplicados | BLOQUEA | pasa |
| F4 I2 cuadratura del resumen (suma 140) | BLOQUEA | pasa |
| F4 I2bis cuadratura temática (columna N suma 140) | BLOQUEA | pasa |
| F4 I3 filas del resumen (36→37) | BLOQUEA | pasa |
| F4 I4 magnitudes viejas sobrevivientes | ADVIERTE | pasa (apariciones históricas legítimas, listadas abajo) |
| F4 I5 autorreferencias de cifras | ADVIERTE | pasa (sin autorreferencia nueva) |
| F4 I6 gobernanza (RUT, rutas absolutas, credenciales, atribución, placeholders) | BLOQUEA | pasa (0 disparos en las líneas agregadas y en los mensajes de commit) |
| F4 I7 exactamente 1 traspaso vigente | BLOQUEA | pasa |
| F4.1 IE1 archivos de encargo fuera de un expediente | ADVIERTE | pasa (0 rutas; migración declarada) |
| F4.1 IE2 fichas válidas | ADVIERTE | pasa (fichas: 20, válidas: 20, inválidas: 0, interrumpidas: 0) |
| F4.1 IE4 raíz de `andamios/` sin archivos de encargo | ADVIERTE | pasa (0 rutas) |
| F7.1 staging sin rutas excluidas ni disparos de I6 | BLOQUEA | pasa |
| F7.1 registro de errores de la sesión 37 contra la §15 del traspaso | ADVIERTE | pasa (22 filas idénticas) |
| F7.2 IE3 índice de encargos idéntico al regenerado | REPARA | pasa (indice: al dia, 0 filas cambiadas) |
| F7.2 encargos de la sesión 37 en el índice | ADVIERTE | advertencia: los 7 encargos de la sesión 37 quedan en `auditado` y no pasan a `cerrado`, porque el traspaso v37 los cita por nombre y no por la ruta completa del expediente |
| F8 diff de distribución vacío (TRASPASO, ESTADO, BACKLOG_ENTRADAS) | BLOQUEA | pasa |

renumeracion: sin desplazamiento (128→140, k = 0)

patron de entrada: `^[0-9]+\. \*\*`

### Rótulos

| ID | disparos |
|---|---|
| R6 (total del resumen) | 1 |
| R10 (nota de conteo: "tiene N entradas (1-N)") | 1 |
| R12 (tabla temática: 10 filas con N o % cambiados; categoría líder en la nota de conteo) | 11 |
| R13 (nota de conteo: "la tabla temática suma N") | 1 |

catalogo no aplicable: R1, R2, R3, R4, R5, R7, R8, R9, R11 (9 de 13), sin disparos

catalogo aplicable (del cierre v36): R6, R10, R12, R13; los cuatro dispararon.

### Invariantes

I1 pasa · I2 pasa · I2bis pasa (columna N suma 140 exacto; % suma 100) · I3 pasa · I4 pasa · I5 pasa · I6 pasa · I7 pasa

IE1 pasa · IE2 pasa · IE3 pasa (índice al día) · IE4 pasa

### Clasificación temática resultante (sobre 140)

| Categoría | N | % |
|---|---|---|
| Diseño UI — Motor base y diseño | 25 | 18 |
| Scaffold e inicialización | 12 | 9 |
| Diseño UI — Hoja comparativa | 9 | 6 |
| Documentación de proyecto | 18 | 13 |
| Diseño UI — Modo establecimiento | 13 | 9 |
| Datos y normalización | 15 | 11 |
| Pipeline R | 10 | 7 |
| Orquestación | 4 | 3 |
| Validación / integridad | 6 | 4 |
| Documentación (en producto) | 2 | 1 |
| Migración y publicación / DevOps | 12 | 9 |
| Calidad de código / pipeline | 4 | 3 |
| Gobernanza de datos | 4 | 3 |
| Accesibilidad y usabilidad | 6 | 4 |

### Apariciones de I4 (backlog tras el cierre)

- línea 196: fila 36 del resumen, histórica
- línea 1117: encabezado "Sesión 36 (cambios 120-127)", histórica
- línea 1163: entrada 127, histórica
- líneas 1472-1483: Delta v36 (119 → 127), nota fechada anterior a este cierre
- línea 1485: Delta v37 "(127 → 140)", rango de origen del propio delta

### Commits

- hash de trabajo: `ffd1373` (3 rutas: `50_documentacion/activa/decisiones/20261230_decision_franjas_en_peldanos.md`, `50_documentacion/andamios/20261229_errores_asistente_sesion37.md`, `50_documentacion/andamios/20261229_pendientes_sesion37.md`)
- hash de documentación: `77c62de` (traspaso v37, archivado de v36 en `traspasos/archivo/`, backlog, snapshots del escáner con poda de 2 archivos)
- push: por publicar

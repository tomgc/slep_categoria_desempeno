> Copia depositada en el cierre v36 (2026-12-21) desde la base de conocimiento del Project (`diseno_avances_y_alertas.md`, última edición 2026-12-18). Desde este cierre, esta copia es la fuente para continuar (POLITICA §0.7); la del Project es una conveniencia.

# Diseño común de la sección «Avances y alertas» (productos SIMCE hermanos)

Aprobado por el titular el 2026-12-17 y el 2026-12-18 en la sesión 36 de `slep_categoria_desempeno`, que es la implementación de referencia: encargo `20261217_avances_y_alertas`, decisión `50_documentacion/activa/decisiones/20261217_decision_avances_y_alertas.md`, `30_procesamiento/33_app.jsx` (función `AlertasSheet`) y los estilos `.alertas-*` de `30_procesamiento/33_motor_template.html`. Rige para `slep_idps` y `slep_simce_adecuado`, junto con `linea_editorial_alertas.md` (principios) y, en idps, `propuesta_alertas_idps.md` (criterios propios). Cada producto conserva sus criterios de alerta; lo común es la estructura, el lenguaje y la forma.

**Cambios en Categoría (titular, 2026-12-30; no obligan a los otros dos).**
- Criterios: todo establecimiento en Insuficiente está en prioridad crítica; los avances son cuatro tarjetas en una fila, con «Alcanzó su mejor categoría»; las alertas llevan su propia línea de cautela, y «Nunca ha superado Medio-Bajo» está en seguimiento (`activa/decisiones/20261230_decision_criterios_avances_y_alertas.md`).
- Forma (publicada en `8fda1ee`): la columna de trayectoria muestra franjas en peldaños, con Alto arriba y los colores `#0B3F6E`, `#4A90C8`, `#CC6B2C` y `#8E1B3F` de Alto a Insuficiente; la prioridad crítica usa ese mismo color vino; la leyenda va de mejor a peor categoría, a la izquierda de «Descargar lista (CSV)» y en la misma línea que el estado, cuyo texto es «Mostrando las N filas (M establecimientos), avances primero» (`activa/decisiones/20261230_decision_franjas_en_peldanos.md`).
- La cautela de la sección 4 sobre cuatro Insuficiente seguidos ya no rige: la reemplazó la Resolución Exenta 2089 (`activa/50_metodologia_categoria_desempeno.md`, sección 11).

## 1. Lugar en el motor
- Pestaña de la vista con el nombre «Avances y alertas» (no «alertas positivas»).
- Vista, Territorio y Nivel van en una sola franja horizontal. El selector de nivel usa etiquetas cortas en todas las vistas («Básica | Media»), y en esta pestaña suma «Todos», que solo existe aquí y es la opción por defecto.
- Se usa la identidad gráfica del propio motor (cabecera, barra de controles, narrativa con datos destacados, tarjetas y tabla existentes). Un cambio de diseño se aplica a todo el sitio; no se crea una página con otra estética.

## 2. Orden de la pestaña (de arriba abajo)
1. Título: «Avances y alertas en <territorio>».
2. Frase de apoyo: «Esta lista sirve para orientar el apoyo y reconocer lo que mejoró.» más la cautela propia del producto (en Categoría: «La categoría es un punto de partida para la comunidad, no por sí sola una sanción.»).
3. Narrativa con cifras destacadas:
   - El total del grupo de mayor prioridad, descrito por su criterio, con su denominador y su desglose por nivel («10 de los 59 establecimientos categorizados … están en Insuficiente: 8 en Educación Básica y 2 en Educación Media»). Nunca «peor situación» ni otra etiqueta de juicio.
   - El cambio frente a la evaluación anterior, rotulada con su año: cuántos había, siguen, salieron, quedaron sin dato y entraron, más la cautela de cohortes («Son otras cohortes, y entre 2019 y 2026 no hubo …»).
   - El conteo por comuna cuando el territorio tiene más de una; con más de cinco comunas, las cinco primeras y «y N comunas más».
   - Los excluidos del cálculo, como grupo visible y con su motivo (en «Todos», los que no tienen dato en ningún nivel). Sin frase de cierre del tipo «no tener categoría no significa que estén bien» (retirada por el titular el 2026-12-18).
   - «N establecimientos tienen un avance y M tienen una alerta. Elige una tarjeta para filtrar la tabla.».
4. Tarjetas de **Avances** (título azul, borde y cifra azules, tres tarjetas) y, debajo, una línea de cautela: «Un avance que se apoya en una sola evaluación puede ser una variación puntual: conviene confirmarlo en la próxima …».
5. Tarjetas de **Alertas** por prioridad: crítica (fondo rojo), alta y seguimiento. Cada tarjeta lleva la cifra, el título y una descripción de su criterio, y filtra la tabla; un segundo clic, o «Quitar filtro», la desactiva.
6. Barra: estado («Mostrando los N establecimientos con avance o alerta, avances primero») y los botones «Quitar filtro» y «Descargar lista (CSV)».
7. Tabla.
8. Panel «Cómo usar esta lista».
9. Notas de lectura de la pestaña (marcas, criterios y unidad de «Todos»).

## 3. Tabla
- Primero los avances; después las alertas, por prioridad.
- Columnas: Establecimiento (la más ancha, ~30 %, con nombre y «RBD n»; el nombre es un botón que abre la vista «Por territorio» de ese establecimiento en el nivel de la fila), Comuna, Nivel, Prioridad (etiqueta: Crítica, Alta, Seguimiento o Avance), «Avance o alerta» (tipo en la primera línea y detalle en la segunda), la columna gráfica propia del producto, y el grupo de columnas numéricas propio del producto (en Categoría, «Evaluaciones en Insuficiente», con «Seguidas» y «Total»).
- Encabezados, comuna y nivel en una sola línea. Las cifras y la prioridad van centradas.
- Una fila por establecimiento y nivel; las tarjetas y el cambio cuentan igual. En «Todos», el estado dice «las N filas (M establecimientos)» cuando no coinciden.
- Etiquetas de prioridad: crítica con fondo rojo y texto blanco; alta con fondo rosado y texto rojo oscuro; seguimiento con fondo crema; avance con fondo blanco, anillo azul y texto azul oscuro. Nunca verde para lo bueno.
- La descarga CSV lleva separador punto y coma y BOM, con todas las filas del filtro activo.
- Se muestran 50 filas por tramo, con «Mostrar N más».

## 4. Panel «Cómo usar esta lista»
- Los cuatro pasos del Modelo de uso de datos para el mejoramiento escolar de la Agencia de Calidad (2021), según su Cuaderno de trabajo: definir el problema; seleccionar datos válidos y relevantes; analizar e interpretar en equipo; decidir y planificar acciones con seguimiento. Cada paso va aplicado al producto (qué datos sumar en el paso 2).
- La lista es un insumo del diagnóstico del PME y de la planificación del Servicio, no un veredicto.
- Dos o tres cautelas de lectura propias del producto. En Categoría: ya considera el contexto, así que no es ranking; cuatro Insuficiente seguidos tienen consecuencias legales (Ley 20.529); y 2019 y 2026 se cuentan como seguidas.

## 4 bis. Ajustes aprobados en el lienzo de idps (titular, 2026-12-18; rigen para los tres)
Lienzo de referencia: el lienzo aprobado por el titular (pantalla «Avances y alertas, SLEP Costa Central (IDPS)»). Detalle en `propuesta_alertas_idps.md`, sección «Ajustes aprobados en el lienzo». Reemplazan lo que se les oponga en las secciones 2 a 4.
- Resumen (reemplaza la narrativa con cifras en recuadro): un bloque con fondo claro (#FFFDF7, borde #E4DCC6, radio 9 px), a todo el ancho y sin límite de ancho de línea, con cuatro o cinco párrafos breves de una idea cada uno, separados por más espacio que el interlineado (14 px; interlineado 1,7). Orden: cifra principal con su denominador, desglose por nivel y proporción frente al país; cambio frente a la evaluación anterior; casos sin comparación posible, si los hay; dónde están y quiénes quedan fuera del cálculo; avances y alertas con la invitación a filtrar. Sin letra grande, gráficos ni recuadros de cifras.
- Lenguaje completo para quien solo ve esta pantalla: nada de «salieron» o «entraron» sueltos («3 establecimientos tenían en 2024 …; hoy ninguno de ellos está en esa condición, pero 13 que no lo estaban ahora sí lo están»); siglas definidas la primera vez; «en cada evaluación responden estudiantes distintos» en vez de «otras cohortes».
- Los textos se adaptan a las cifras y al territorio: concordancia en 0, 1 y más de 1; caso sin datos y caso de un solo establecimiento; sin lista de comunas cuando el territorio es una comuna; las cinco comunas con más casos y «N en otras M comunas»; sin comparación con el país cuando el territorio es el país; punto de miles. Se prueban con todos los territorios del país y los tres niveles antes de entregar.
- Resaltado: marcador amarillo claro #FFF3C4 que cubre el texto con margen (padding .14em .32em, radio 4 px, `box-decoration-break: clone`), texto en tinta del motor, sin negrita; una o dos marcas por párrafo, solo en los datos clave. El marcador cubre la frase completa del dato clave, como la marcaría una persona («7 establecimientos tienen un avance», «10 de los 59 establecimientos categorizados están en Insuficiente»), nunca la cifra sola (titular, 2026-12-18, sobre el lienzo de Categoría).
- Columna gráfica con leyenda propia sobre la tabla y recuadro emergente (cursor, toque o teclado) que explica cada marca con su nombre completo y su dato. Si la columna muestra una serie por años, los años quedan alineados en columnas en todas las filas, con un hueco vacío para el año sin dato (titular, 2026-12-18: «los años tienen que aparecer alineados»).
- Bloque fijo al hacer scroll desde la línea de estado: estado y descarga, leyenda y encabezados de la tabla, con aire arriba; en el motor, bajo la barra de pantallas y con la altura medida.
- «Cómo usar esta lista» como bloque desplegable, cerrado por defecto, con título, una línea de resumen y «Ver más», sobre el fondo #EEF3F7.
- Sin mayúsculas sostenidas en ningún texto ni etiqueta (decisión de diseño del titular); sin « · » como separador.
- Los excluidos del cálculo se nombran con su motivo y nada más: sin frases como «no tener comparación (o categoría) no significa que estén bien» (titular, 2026-12-18).

## 5. Lenguaje y cifras
- Español neutro, sin raya larga en prosa. Lenguaje de apoyo («orientar el apoyo»), nunca de culpa.
- Toda cifra concuerda en número para 0, 1 y más de 1 («1 salió», «2 salieron», «1 establecimiento tiene», «Ningún establecimiento tiene …»), en cada nivel y territorio. Hay que probarlo con datos reales de varios territorios antes de entregar.
- «Todos» junta niveles solo en conteos de establecimientos, nunca en distribuciones, porcentajes ni matrícula; el total va siempre con su desglose por nivel. Cada producto revisa su propio invariante de niveles y lo deja escrito en una decisión.
- Las reglas de alertas, avances y prioridad se calculan en R (una fuente única con su prueba). El motor solo las muestra.
- La referencia nacional («en el país, Q %») entra cuando el producto tiene la base comparable. En Categoría, queda para la ingesta de la región y del país 2026.

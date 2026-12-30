# Decisión: comunas que postergaron su traspaso y mes de corte del directorio

**Fecha:** 2026-12-29
**Sesión:** 37 (pendientes #34 y #35; prepara #29)
**Tipo:** decisión de datos
**Estado:** vigente; precisa los puntos 1, 2, 4 y 6 de `20261216_decision_slep_traspaso_2027.md`

## Contexto

La planilla de Servicios Locales por comuna de la Dirección de Educación Pública
(`20261126_directorio_slep_total_comuna.xlsx`) es del 26 de noviembre de 2026. En
diciembre se publicó la Ley 21.859 (17 de diciembre) y el Ministerio de Educación
resolvió las solicitudes de postergación (21 de diciembre). Cinco comunas que la
planilla trae con traspaso en enero de 2027 siguen siendo municipales durante 2027:
Mejillones y Sierra Gorda (SLEP Antofagasta), Rengo (Valle Cachapoal), Ñuñoa
(La Quebrada) y Peñaflor (Talagante). El motor asignaba sus 65 establecimientos a
esos cuatro SLEP.

El resto de los cambios de diciembre no afecta a este proyecto: Los Viñedos y
Chacabuco ya figuran en 2028 en la columna que se usa
(`agno_mes_traspaso_educ`), y los traspasos de julio de 2027 se muestran con su
año, que es correcto.

## Decisión

1. **La planilla no se modifica.** La corrección va en un archivo aparte,
   `20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv`: una fila por
   comuna, con el año que traía la planilla, el corregido, la norma, la fuente y la
   fecha de consulta.
2. **Una comuna que postergó no se asocia a ningún SLEP** mientras su fila exista,
   sin mirar su año corregido. Ese año es `2035-1` en las cinco: el plazo máximo
   que fija la Ley 21.040 (artículo décimo transitorio), y la forma en que la
   planilla ya anota a Zapallar, El Carmen y Santo Domingo. No es una fecha
   prevista: el Ministerio evalúa la postergación cada año y la comuna puede
   traspasar antes, desde 2028. El titular lo decidió el 2026-12-29, después de la
   primera versión de este archivo, que anotaba 2028.
3. **El archivo avisa cuando sobra.** Si la planilla deja de traer el año anotado,
   el paso 30 se detiene y nombra la comuna. Es una detención y no un aviso, por la
   misma razón que en `20261217_decision_etiquetas_categoria.md`: un aviso se pierde.
4. **Mes de corte del directorio.** El directorio oficial es una foto al 30 de
   abril. Una comuna que traspasa después de ese mes, en el mismo año del
   directorio, entra al catálogo con la dependencia que el directorio le dé:
   Servicio Local o municipal. En el directorio de 2025, los traspasos de julio de
   2025 (Costa Central y Elqui) ya figuran como Servicio Local; el de 2027 puede no
   traerlos así, y sin esta regla del Litoral, Los Cerezos y Los Copihues
   desaparecerían del motor.

## Implicancia

- **La categoría de cada establecimiento no cambia.** Cambian las agrupaciones: un
  SLEP reúne a sus establecimientos actuales en toda la serie, así que las
  distribuciones de esos cuatro SLEP cambian en todos los años, 2016 a 2019
  incluidos. El titular lo aprobó el 2026-12-29. Establecimientos con categoría en
  2019:

  | Territorio | Básica antes | Básica ahora | Media antes | Media ahora |
  |---|---|---|---|---|
  | Antofagasta | 44 | 39 | 16 | 15 |
  | La Quebrada | 44 | 34 | 24 | 17 |
  | Talagante | 33 | 24 | 10 | 8 |
  | Valle Cachapoal | 58 | 38 | 11 | 6 |
  | Referente municipal | 940 | 984 | 266 | 281 |

- Los 65 establecimientos vuelven al referente municipal de la vista de
  trayectorias.
- Siguen siendo nueve los SLEP con traspaso 2027, ahora con 43 comunas en vez de
  48. El md5 del conjunto de códigos no cambia, así que no sirve para comparar esta
  corrección entre productos: se compara la lista de SLEP, comuna y RBD (ver
  «Comparación entre productos»).
- **`slep_simce_adecuado` y `slep_idps`** comparten la regla de cartera D-C1 y
  tienen el mismo error. Deben usar el mismo archivo, sin cambiarlo, antes de que
  se publique cualquiera de los tres. Esos dos productos aplican el año corregido en
  vez de excluir la comuna; con `2035-1` el resultado es el mismo hasta que
  `ANIO_EN_CURSO` llegue a 2034. Con 2028, en cambio, cuatro SLEP quedarían con dos
  años de traspaso en enero de 2027.
- **Lugar del archivo.** El traspaso v38 de `slep_simce_adecuado` (D38-5) lo deja
  para el repositorio común de bases. Mientras no esté ahí, cada producto lleva una
  copia idéntica, igual que con la planilla.
- **Enero de 2027 (#29).** Al pasar `ANIO_EN_CURSO` a 2027 entran los doce SLEP con
  traspaso 2028 en la planilla. Las cinco comunas de este archivo siguen fuera y
  ningún SLEP queda con dos años, así que el cambio es esa sola línea. Que esos doce
  SLEP deban mostrarse, con un calendario que la ley permite reprogramar hasta 2030,
  es una decisión del titular y no de esta.

## Comparación entre productos

Los tres pueden publicarse cuando este comando, corrido en la raíz de cada uno
después de regenerar `sleps_chile.parquet`, da el mismo resultado:

```r
d <- arrow::read_parquet(here::here("40_salidas", "intermedios", "sleps_chile.parquet"))
f <- tempfile()
x <- sort(unique(paste(d$cod_slep, d$cod_com_rbd, d$rbd)), method = "radix")
writeBin(charToRaw(paste(x, collapse = "\n")), f)
cat(length(x), unname(tools::md5sum(f)))
```

Esperado: `2992 07719a36f9949145de8631d4b5ddd2dd` (45 SLEP y 211 comunas; de ellos, 9
SLEP, 43 comunas y 655 establecimientos con traspaso 2027). Se calculó con los
insumos de los tres repositorios y coincide con el motor de este proyecto.

## Por confirmar

- **Calbuco y Requínoa:** el Ministerio rechazó su postergación y podían apelar
  hasta el 2026-12-29. Traspasan el 1 de enero mientras no haya otra resolución. Si
  la hay, se agrega su fila.
- Las cinco postergaciones se conocen por la prensa; el artículo de la ley que las
  regula se leyó completo en su texto vigente. Cuando se publiquen las
  resoluciones, se agregan a la fuente del archivo.

## Alternativas descartadas

- **Corregir la planilla:** es de la Dirección de Educación Pública, y la próxima
  versión borraría la corrección sin que nadie lo notara.
- **Esperar una planilla al día:** deja publicado un error conocido.
- **Anotar 2028, el primer año posible:** es una fecha que nadie ha fijado, y un
  producto que use el año corregido volvería a poner a la comuna en su SLEP desde
  enero de 2027.

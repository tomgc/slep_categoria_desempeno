# Decisión: nombres canónicos de comunas y de establecimientos de Costa Central

**Fecha:** 2026-12-10
**Sesión:** 34 (pendiente #21; el titular aprobó el alcance A; encargo `20261210_nombres_canonicos`)
**Tipo:** decisión de datos de referencia
**Estado:** vigente, salvo el punto 3, que reemplaza `20261230_decision_nombres_establecimientos.md`; esa decisión también precisa el punto 2

## Contexto

El motor mostraba los nombres tal como vienen en el directorio oficial de
establecimientos: en mayúsculas, sin tildes en los establecimientos y con
algunas grafías que no son las oficiales del SLEP (por ejemplo, «Chorrilos»
por Chorrillos o «Con Con» por Concón). En la pestaña de alertas, el nombre de
la comuna se pasaba a tipo oración con una regla (`fmtNombrePropio`) que
deformaría nombres como Padre Las Casas u O'Higgins. El proyecto ya tiene, en
`20_insumos/auxiliares/`, los nombres canónicos que el titular usa en sus
documentos.

## Decisión

1. **Comunas:** el nombre es `nom_comuna_formato` de
   `20261126_directorio_slep_total_comuna.xlsx`, que trae una fila por cada
   comuna del país. El paso 30 se detiene si una comuna del directorio oficial
   no tiene nombre canónico.
2. **Establecimientos del SLEP Costa Central:** el nombre es la columna
   «Nombre del establecimiento» de `caracterizacion_establecimientos.xlsx`
   (hoja «Datos oficiales SLEP CC»).
3. **Resto de los establecimientos del país:** conservan `NOM_RBD` del
   directorio oficial, porque no hay una fuente canónica para ellos.
4. Los nombres se fijan una sola vez, en el paso 30
   (`30_construir_auxiliares.R`, bloque 1b), y llegan por los intermedios a
   todo el motor. El sitio los muestra tal cual: se retira `fmtNombrePropio`
   de `33_app.jsx`.
5. El buscador del sitio compara sin distinguir tildes, eñes ni mayúsculas
   (`paraBuscar` en `33_app.jsx`): con los nombres canónicos, «basica»
   sigue encontrando «Escuela Básica» y «concon», «Concón».
6. El paso 33 ordena el catálogo de comunas por nombre y el de
   establecimientos por comuna y nombre (`dplyr::arrange`, orden de bytes),
   así que el orden cambia donde cambió el nombre; los datos de cada fila no
   cambian. La lista de comunas del buscador ya no seguía del todo el orden
   alfabético del español y sigue igual en eso (queda para la revisión
   visual).

## Alternativas consideradas

- Corregir los nombres en el paso 33 o en el JSX: descartada, porque los
  intermedios y las pruebas quedarían con nombres distintos de los
  publicados.
- Caer al nombre del directorio cuando falte el canónico de una comuna:
  descartada, porque escondería un auxiliar incompleto; el paso 30 se
  detiene.
- Dejar el buscador como estaba: descartada, porque con los nombres
  canónicos dejaría de encontrar, sin tilde, a 40 de los 73 establecimientos
  de Costa Central.

## Fuera de alcance

- Los nombres de región siguen la tabla fija del paso 30 (sin tildes).
- Los establecimientos de los demás SLEP no cambian de nombre.
- La base nacional de Categoría de Desempeño 2026, anunciada por la Agencia
  para la semana del 2026-12-14, se ingiere en su propio encargo.

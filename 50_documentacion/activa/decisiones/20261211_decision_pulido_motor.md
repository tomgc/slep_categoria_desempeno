# Decisión: pulido del motor antes de la base nacional 2026

**Fecha:** 2026-12-11
**Sesión:** 35 (pendiente #24)
**Tipo:** decisión de producto y técnica
**Estado:** vigente

## Contexto

La sesión 34 dejó cuatro pendientes del motor publicado: las tres
precisiones de las reglas de Alertas sin confirmar, la trayectoria de
Educación Media que mostraba 2016 (la media no tiene categoría ese año), la
tabla de Alertas sin tope de filas y los nombres de región sin tildes. Dejó
además un límite conocido: el paso 32 no toleraba una `COBERTURA_PARCIAL`
vacía, que es justo la configuración que tendrá el motor cuando llegue la base
nacional 2026 (D-S34-1).

## Decisión

1. **Precisiones de las Alertas.** El titular confirmó las tres sin cambios
   (ver `20261210_decision_alertas_motor.md`, punto 3).
2. **Nombres de región.** Salen de la columna `nombre_region` de
   `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`, por
   `num_region`, la misma fuente de los nombres de comuna; el paso 30 se
   detiene si una región del directorio oficial no tiene nombre o si un código
   tiene dos. Reemplaza la tabla fija sin tildes del paso 30 y del paso 32, y
   amplía en este punto el alcance de `20261210_decision_nombres_canonicos.md`.
   Los nombres son los oficiales, incluidos los cuatro largos (Libertador
   Bernardo O'Higgins, Aysén del Gral. Carlos Ibáñez del Campo, Magallanes y
   Antártica Chilena y Metropolitana de Santiago).
3. **Tabla de Alertas.** Muestra 50 filas, las más graves (el orden ya va por
   gravedad), y un botón «Mostrar 50 más» agrega 50 cada vez; en el último
   tramo el botón dice cuántas quedan («Mostrar 12 más», por ejemplo). El
   tramo vuelve a 50 al cambiar de territorio, de nivel o de filtro. Con un
   filtro activo y filas ocultas, el estado dice «Mostrando 50 de 80 en esta
   alerta (300 en alerta)».
4. **Años de la trayectoria por nivel.** La trayectoria, la leyenda y la
   cabecera de la tabla de Alertas muestran solo los años con categoría del
   nivel elegido, según el bloque territorial del motor: Educación Media empieza
   en 2017. El detalle «Trayectoria y matrícula por año» de un establecimiento
   sigue los mismos años, así que en media tampoco muestra 2016 ni su
   matrícula de ese año (la matrícula 2016 sigue en el payload).
5. **Paso 32 con `COBERTURA_PARCIAL` vacía.** La columna `cod_slep` de las
   celdas parciales se crea como texto aunque la lista esté vacía.
   `tests/test_cobertura_vacia.R` corre los pasos 32 y 33 en una copia temporal
   con 2026 como vigente nacional y la lista vacía, sin tocar `40_salidas/` ni
   `docs/`.

## Alternativas consideradas

- **Mapa corto con tildes escrito en el código** para las regiones.
  Descartada por el titular: una segunda fuente de nombres, distinta de la de
  las comunas.
- **Paginación de 50 o tope fijo de 100** en la tabla de Alertas. Descartadas
  por el titular a favor de «Mostrar 50 más».
- **Años por nivel enviados desde R en el JSON.** Descartada: el bloque
  territorial ya trae los años de cada nivel, y así el payload no cambia por
  este punto.

## Implicancia

Las tablas de prueba de `tests/auditar_cifras_helpers.R` conservan su propio
mapa de regiones sin tildes: comparan por código, no por nombre, así que no
cambian. La ingesta de la base nacional (#22) ya puede vaciar
`COBERTURA_PARCIAL` sin tocar el paso 32.

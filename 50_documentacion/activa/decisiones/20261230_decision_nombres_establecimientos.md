# Decisión: los nombres de establecimientos usan la función de la ficha

**Fecha:** 2026-12-30. **Sesión:** 37. **Tipo:** datos de referencia. **Estado:** vigente; pedida por el titular (pendiente #39). Se instaló con el encargo `20261230_criterios_y_nombres` y está publicada en `6c97bff`. Reemplaza el punto 3 de `20261210_decision_nombres_canonicos.md` y precisa el punto 2.

## Contexto

Fuera de Costa Central, el motor mostraba `NOM_RBD` del directorio oficial: en mayúsculas, con abreviaturas y muchas veces sin tildes. El proyecto `slep_ficha_establecimiento` resolvió eso con una función y unas listas aprobadas por el titular. El kit las tomó como pieza común para todos los proyectos.

## Decisión

1. Todo nombre de establecimiento pasa por `normalizar_nombre_establecimiento()`, en el paso 30. «ESC. BASICA NIÑOS» queda «Escuela Básica Niños», y las siglas siguen en mayúsculas.
2. **De dónde parte el nombre:** en Costa Central, del nombre del equipo (`caracterizacion_establecimientos.xlsx`); en el resto del país, de `NOM_RBD`. En Costa Central no se usa el directorio, porque trae errores («Chorrilos», «con con»).
3. `10_utils/10_nombres_canonico.R` y `10_utils/10_reglas_nombres.yml` son **copias idénticas de las del kit** (`compartido/datos/`). No se editan aquí: una sigla o una regla nueva se agrega en el kit y se vuelve a copiar.
4. El paquete `yaml` entra al pipeline y a `renv.lock`, porque la función lee sus listas con él.

## Qué cambia en lo publicado

- Cambian 10.874 de los 10.945 nombres. En Costa Central, solo dos: «Escuela UNESCO» y «Escuela Básica Luisa Nieto de Hamel».
- El orden de una lista puede cambiar, porque se ordena por nombre. Ninguna cifra cambia.
- El buscador ya no distinguía tildes ni mayúsculas, así que eso no cambia. Un nombre que venía abreviado se encuentra ahora por la palabra completa y ya no por la abreviatura.

Fuente: comparación del motor publicado en `48bb06e` con el nuevo, en R, 2026-12-30.

## Límite

Algunos nombres siguen con defectos que la función no resuelve, por ejemplo «Escuela de Trast.de La Comunic.yamanki» y «Scuola Italiana Arturo Dell" Oro Viña del Mar». Se corrigen en el kit.

## Alternativas descartadas

- **Leer los nombres ya escritos desde la ficha:** ataría este pipeline a que el otro esté corrido y al día.
- **Pasar todo a mayúscula inicial con una regla propia:** es lo que se retiró el 2026-12-10, porque deformaba nombres.

## Dónde vive

`30_procesamiento/30_construir_auxiliares.R` (bloque 1b) y `tests/test_nombres.R`.

# Decisión: ningún archivo, metadato ni commit nombra las herramientas con que se produjo

**Fecha:** 2026-12-30. **Sesión:** 37. **Tipo:** gobernanza. **Estado:** vigente; del titular, para los tres productos hermanos.

## Decisión

Nada de lo que se entrega o versiona hace referencia a las herramientas de asistencia con que se produjo: ni como autoras o coautoras, ni en los metadatos de una imagen o un documento, ni en el texto.

## Cómo se cumple aquí

- Una imagen entra al repositorio sin metadatos de procedencia. Se comprueba antes del commit: `git grep -a -l c2pa -- '*.png' '*.jpg'` no devuelve nada. El control es buscar `IHDR`, que está en todo PNG.
- Los documentos nombran el rol («la consola», «quien ejecuta», «la sesión redactora»), no el producto.
- Los ganchos del kit revisan el texto de los commits y de las líneas nuevas. No revisan metadatos.

## Lo que se mantiene

- `CLAUDE.md` y las rutas de `.gitignore`: son nombres que impone la aplicación.
- El nombre de un liceo de Osorno, tal como viene en el directorio oficial de establecimientos.

## Lo que falta

Los expedientes de encargos llevan un md5 y un modelo que exige el validador del kit, POLITICA y SETTINGS son copias del kit, y la historia de git conserva las versiones anteriores. Las tres cosas se resuelven desde el kit, para toda la cartera.

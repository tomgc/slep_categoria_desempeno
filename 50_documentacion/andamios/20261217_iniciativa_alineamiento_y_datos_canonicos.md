> Copia depositada en el cierre v36 (2026-12-21) desde la base de conocimiento del Project (`claude/iniciativa_alineamiento_y_datos_canonicos.md`, última edición 2026-12-17). Desde este cierre, esta copia es la fuente para continuar (POLITICA §0.7); la del Project es una conveniencia.

# Iniciativa: productos SIMCE hermanos y datos canónicos (sesión 36 de slep_categoria_desempeno, 2026-12-17)

Estado: en diseño. Siguiente paso: paso 0, decisión de diseño escrita de los dos frentes, para aprobación del titular.

## Decisiones del titular
- I-1: `slep_simce_adecuado`, `slep_idps` y `slep_categoria_desempeno` siguen como repositorios separados, como productos hermanos. Lo común vive en una sola fuente dentro de `herramientas_dev` (utilitario, no aparece como proyecto del área). Cada producto copia esos archivos sin cambios y registra su md5. Un verificador del kit compara las copias.
- I-2: una sola iniciativa con dos frentes, cada uno con sus propios pasos y aprobaciones. Frente A: código e interfaz comunes de los tres productos SIMCE. Frente B: datos canónicos de solo lectura (bases públicas de Mineduc) que leen todos los proyectos.
- I-3: avance paso a paso. Cada paso cierra con evidencia y con la aprobación del titular antes de abrir el siguiente.
- I-4 (formato del frente B): original más parquet derivado. El original se guarda inmutable y con su md5. Un único script del kit genera el parquet canónico con tipos fijos (RBD y códigos como texto) y lo verifica contra el original. Los proyectos leen el parquet. El catálogo registra los md5 de ambos.
- I-5: los originales se guardan descomprimidos (csv o xlsx), sin zip ni rar. Si la descarga venía comprimida, el catálogo registra el md5 del archivo descargado y el del extraído.
- Las bases confidenciales nunca entran al espacio canónico: se quedan en su proyecto.
- I-6 (alerta permanente, titular, 2026-12-17): no puede haber archivos comprimidos (zip, rar, 7z, gz, tar) ni en `Proyectos` ni en el espacio canónico. Un comprimido indica que algo no se descomprimió, y eso es un error que hay que corregir, no un estado aceptable. El verificador del frente B debe detectar cualquier comprimido y fallar. Medición del 2026-12-17: 561 comprimidos (15,7 GB) en trayectorias (224), ficha (191), central de datos (133) y otros cinco proyectos; la lista está en `C:\GitHub\_fuera_de_repo\20261217_comprimidos_por_descomprimir.xlsx`, y las sesiones de esos tres proyectos revisan si ya existe el contenido extraído antes de que el titular borre los comprimidos.

## Organización objetivo (borrador)
- `herramientas_dev/compartido/simce/`: código e interfaz comunes (frente A).
- `herramientas_dev/compartido/datos/`: funciones de acceso y catálogo, sin datos (frente B).
- `OneDrive/.../Proyectos/_canonico/mineduc/<conjunto>/<año>/`: originales y parquet, de solo lectura, con `catalogo.csv` (conjunto, año, fecha de corte, md5, fuente). El nombre con guion bajo está sujeto a cómo arma el censo del kit la lista de proyectos.
- Acceso desde R por una función del kit, con una variable de entorno y sin rutas fijas.

## Medición de partida (2026-12-17, solo metadatos y md5; ningún contenido leído)
- `Proyectos` en OneDrive: 21.505 archivos, 187,0 GB; bases de más de 5 MB: 1.496 archivos, 180,1 GB.
- Copias idénticas por md5: 265 grupos y 730 archivos; 32,7 GB únicos y 55,0 GB repetidos (31 %). 261 de esos grupos están repetidos entre proyectos distintos.
- Fuera de esa medición: 15,7 GB en rar y zip y 16,5 GB en parquet derivados, que pueden repetir el mismo contenido en otro formato.

## Plan
0. Decisión de diseño escrita (los dos frentes).
1. Inventario de solo lectura (frente A: matriz de diferencias entre los tres productos; frente B: catálogo de las bases públicas por nombre de publicación y fecha de corte).
2. Contrato de lo común y lo propio de cada producto (frente A).
3. Fuente común en el kit y verificador, con su arnés, sin tocar productos.
4. Ola piloto del frente A: catálogo SLEP (D-C1).
5. Olas siguientes, una a la vez. El frente B parte después de la ola piloto del frente A.

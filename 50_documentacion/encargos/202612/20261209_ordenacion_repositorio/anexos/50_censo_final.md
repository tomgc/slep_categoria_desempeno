Censo de estructura

> Generado por `plantillas/95_censar_estructura.R` (v1.1) el 2026-12-10, sobre el contenido versionado. No se edita a mano.

`censo: perfil=proyecto | versionados: 177 | en_lugar: 86 | excluidos: 88 | exceptuados: 3 | con_desvio: 0 | desvios: 0 (estructurales: 0, menores: 0) | sin_versionar: 7`

Desvios

| regla | severidad | ruta | detalle |
|---|---|---|---|
| ninguno | | | |

Excepciones declaradas

| ruta | regla | motivo |
|---|---|---|
| `docs/` | raiz | GitHub Pages publica el motor desde docs/ (decisión D-S33-3 del titular, sesión 33) |
| `10_utils/react-dom.production.min.js` | nomenclatura | nombre original de la librería de terceros, copiada sin cambios para que el motor funcione sin red (decisión D1 del traspaso v32) |
| `50_documentacion/activa/contrato_categoria_desempeno_v1.md` | prefijo_50 | lo fija por nombre 30_procesamiento/34_exportar_contrato_categoria.R; renombrarlo exige editar el pipeline (SETTINGS §4.7.4; fila cancelada en la ordenación del a11) |

Reglas

| regla | severidad | mide |
|---|---|---|
| raiz | estructural | primer nivel fuera de la lista canonica del perfil |
| decenas | estructural | carpeta numerada de primer nivel que no es 10, 20, 30, 40 ni 50 canonica |
| doc50 | estructural | subcarpeta o archivo de 50_documentacion/ fuera de la estructura canonica |
| traspaso_vigente | estructural | mas de un traspaso en 50_documentacion/traspasos/ (POLITICA 1.3.1) |
| encargo_fuera | estructural | encargo o log de encargo fuera de un expediente (POLITICA 1.3.2) |
| fechado | estructural | archivo con fecha AAAAMMDD_ en el arbol vivo del kit (informe o encargo one-shot) |
| profundidad | estructural | carpeta de tercer nivel fuera de las zonas que la admiten (kit, regla 5) |
| nomenclatura | menor | nombre con espacio, guion medio o caracter no ASCII (POLITICA 2); en el kit, tambien mayusculas (D-06) |
| prefijo_50 | menor | archivo de 50_documentacion/activa/ sin prefijo 50_ (POLITICA 1.2 regla 4) |
| version_duplicada | menor | dos versiones _vN del mismo documento en la misma carpeta (regla 2) |
| indice | menor | instrumento del kit que el README no nombra, o README que nombra otra version |
| excepcion_sin_uso | menor | fila de la tabla de excepciones que no calza con ningun desvio |

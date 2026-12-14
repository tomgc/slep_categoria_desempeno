---
slug: slep_categoria_desempeno
nombre_real: Motor de comparación interactivo de la Categoría de Desempeño de los establecimientos educacionales del país
categoria: activo
semaforo: activo
sesion_actual: v35
ultima_actividad: 2026-12-11
maneja_sensibles: true
tipo_pendiente: nuevo
sesion_abierta: false
maquina: estacion_windows
commit_cierre: 22fc32b
traspaso_vigente: traspaso_cierre_v35.md
cierre_incompleto: no
insumos_verificados: 2026-12-11
ventana_insumos: ./20_insumos
---
## En que vamos
Sesión v35: el motor publicado trae regiones con tilde, trayectoria por nivel, tope de 50 filas en Alertas y el enlace a la vista de trayectorias de los Servicios Locales (paso 35). La ruta del pipeline con la base nacional (cobertura parcial vacía) quedó probada. Los archivos de la DEP de Costa Central esperan en `20_insumos/` sin versionar.

## Proximo paso
Ingesta de la base nacional 2026 con la DEP como fuente canónica de Costa Central (#22), empezando por una sonda de la estructura de los archivos.

## Bloqueantes
Ninguno.

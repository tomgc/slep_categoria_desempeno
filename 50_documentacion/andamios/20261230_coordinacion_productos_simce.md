# Coordinación entre los productos SIMCE hermanos (2026-12-30)

Pedido del titular: las sesiones de `slep_categoria_desempeno`, `slep_idps` y `slep_simce_adecuado` se mandaban mensajes entre sí, y él los llevaba de un chat a otro.

## Qué pasaba

- Una misma regla (qué comunas forman cada SLEP) está escrita en los tres repositorios, así que cada cambio se decide, se escribe y se prueba tres veces.
- No había un lugar común donde ver qué se decidió y en qué va cada producto. Cada sesión lo supo por un mensaje o tarde: el 2026-12-29 dos sesiones prepararon por separado la misma corrección, con dos archivos distintos.

## Qué cambia

1. **Tablero común.** `claude/tablero_productos_simce.md`, en el Project «Simce», que las tres sesiones leen y escriben directamente. Trae las decisiones comunes, el estado de cada producto con su fuente, los repositorios ocupados y los temas abiertos con la sesión que los lleva. Reemplaza a los mensajes entre chats.
2. **La memoria del Project** se carga sola en las tres sesiones y les dice que lean el tablero y lo mantengan al día. El texto está abajo. Se prefirió a las instrucciones del Project, que ninguna sesión puede editar y habría que pegar a mano.
3. **El tablero no es una fuente** (POLITICA 0.7): cada decisión queda en los repositorios, y al cierre se comprueba que nada viva solo ahí.

## Pendientes para el kit

- Un solo archivo de postergaciones de traspaso en `compartido/datos/`, y una sola regla de traspaso en código, copiada igual en los tres productos y comprobada por el verificador, como `10_leer_canonico.R`. Es la ola piloto del frente A de la iniciativa de productos hermanos. Con eso, un cambio como los del 29 y el 30 de diciembre se hace una vez.
- Este documento pasa al kit cuando la iniciativa defina dónde viven las decisiones de los tres productos.

## Texto de la memoria del Project

Archivo `preferences.md` de la memoria del Project «Simce»:

> Coordinación entre los productos hermanos: el titular no quiere llevar mensajes de un chat a otro. El medio común es `claude/tablero_productos_simce.md`: leerlo al abrir la sesión, antes de proponer algo que toque a otro producto, antes de lanzar un encargo y antes de pedir que se publique; anotar ahí, en el mismo turno, cada decisión común y el estado del propio repositorio con su commit o medición. Nunca redactar un mensaje para que él lo pegue en otro chat. Si otra sesión ya lleva un tema común, anotar la objeción en el tablero y no preparar otra solución. El tablero coordina; la fuente es el repositorio.

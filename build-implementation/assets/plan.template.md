# Plan actual: <historia>

Historia: <ID y título> · Estado: <borrador | aprobado (persona, AAAA-MM-DD) | en curso | bloqueado | terminado>

> Instrucciones: este fichero es temporal y único (`docs/<feature>/PLAN-ACTUAL.md`): se sobrescribe en cada historia. Quien implementa lo actualiza a medida que avanza para que la persona lo tenga abierto mientras trabajan.
>
> **Casillas:** cada paso y cada criterio tienen una casilla `[ ]`. Se marca `[x]` solo cuando está hecho y comprobado: un paso con punto de control, solo después de que la persona diga "bien"; un criterio, solo cuando su prueba pasa o la persona lo valida en la revisión. Nunca se marca por adelantado ni sin comprobar. Si algo se descarta o falla, no se marca; se anota en el registro por qué.
>
> **Al cerrar la historia** el fichero queda con todas las casillas marcadas, salvo las de "Tras la fusión", para que la persona lo repase. Se vacía o se borra al empezar el plan de la historia siguiente, o cuando la persona confirme que no lo necesita, y lo importante ya habrá pasado al informe final.

## Criterios de aceptación y cómo se comprueba cada uno

| Criterio | Cómo se comprueba | Hecho |
|---|---|---|
| <A#> | <prueba automática / punto de control / guion de revisión> | [ ] |

## Pasos

| # | Paso (pequeño y probable por sí solo) | Archivos y capa | Punto de control | Hecho |
|---|---|---|---|---|
| 1 | <qué se hace> | <archivos, capa> | <no | sí: qué probar> | [ ] |

## Decisiones que son tuyas

| Decisión | Opciones con pros y contras | Recomendación | Elegido |
|---|---|---|---|
| <tema> | <A / B> | <cuál y por qué> | <pendiente | opción, AAAA-MM-DD> |

> Las decisiones se toman con la persona de una en una, explicadas en llano (ver `AGENT-PROCESS-GUIDE.md`, "Decisiones que requieren criterio"). La columna "Elegido" se rellena al decidir, no antes.

## Qué podría hacerlo más grande de lo que parece

<complicaciones ocultas, casos límite, dependencias, trabajo extra>

## Tras la fusión

> Siempre es el último bloque del plan. No se marca al cerrar la historia, sino cuando la PR se fusiona. Si al empezar la historia siguiente sigue sin marcar, se comprueba la PR en GitHub antes de sobrescribir este fichero.

- [ ] PR fusionada: <enlace>. Comprobado en GitHub (estado y commits), no de memoria.
- [ ] Estado corregido tras la fusión: "Estado actual" de `ROADMAP.md` y estado de la historia (ver "Estado del proceso" en `AGENT-PROCESS-GUIDE.md`).

## Registro

- <AAAA-MM-DD hh:mm> <qué se hizo, qué probó la persona y resultado, cambios del plan y por qué>

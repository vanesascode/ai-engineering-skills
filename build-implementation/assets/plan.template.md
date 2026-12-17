# Plan actual: <historia>

Historia: <ID y título> · Tamaño: <horas en el backlog y estimación real> · Estado: <borrador | pendiente de aprobación | aprobado (persona, AAAA-MM-DD) | en curso | bloqueado | terminado>

> Instrucciones: este fichero es temporal y único (`docs/<feature>/PLAN-ACTUAL.md`): se sobrescribe en cada historia. Quien implementa lo actualiza a medida que avanza para que la persona lo tenga abierto mientras trabajan.
>
> **Casillas:** cada paso y cada criterio tienen una casilla `[ ]`. Se marca `[x]` solo cuando está hecho y comprobado: un paso con punto de control, solo después de que la persona diga "bien"; un criterio, solo cuando su prueba pasa o la persona lo valida en la revisión. Nunca se marca por adelantado ni sin comprobar. Si algo se descarta o falla, no se marca; se anota en el registro por qué.
>
> **Orden:** primero lo que decide la persona (pasos, decisiones y suposiciones); después, como referencia, criterios, documentos de revisión y riesgos de tamaño. No reordenes las secciones.
>
> **Al cerrar la historia** el fichero queda con todas las casillas marcadas para que la persona lo repase. Se vacía o se borra al empezar el plan de la historia siguiente, o cuando la persona confirme que no lo necesita, y lo importante ya habrá pasado al informe final.

**Qué se quiere:** <qué podrá hacer la persona al terminar, en llano>

**Qué entra y qué no:** <criterios de la spec que entran; peticiones nuevas que no están en la spec y qué documentos se actualizan al cerrar; lo que queda fuera y en qué historia va>

**Qué tienes que revisar y decidir:** los **pasos**, las **decisiones** y las **suposiciones**, que van primero. Después vienen los criterios de aceptación, los documentos de revisión y los riesgos de tamaño, como referencia. Antes de aprobar, repasa también los documentos importantes del proyecto: `SPEC.md`, `ARCHITECTURE.md`, `BRAND.md` y `CONSTITUTION.md` (los que existan), además de los documentos de revisión de la historia: el plan no debe contradecirlos.

**Dónde:** <capas, repos y carpetas que se tocan y cuáles no; rama; cómo se prueba>

## Pasos

<Tramos con commit propio: qué pasos agrupa cada uno. Tras cada tramo se para y se pregunta por su commit.>

| # | Paso (pequeño y probable por sí solo) | Archivos y capa | Punto de control | Hecho |
|---|---|---|---|---|
| 1 | <qué se hace> | <archivos, capa> | <no | sí: qué probar> | [ ] |

## Decisiones que son tuyas

| Decisión | Opciones con pros y contras | Recomendación | Elegido |
|---|---|---|---|
| <tema> | <A / B> | <cuál y por qué> | <pendiente | opción, AAAA-MM-DD> |

> Las decisiones se toman con la persona de una en una, explicadas en llano (ver `AGENT-PROCESS-GUIDE.md`, "Decisiones que requieren criterio"). La columna "Elegido" se rellena al decidir, no antes.

**Instalaciones que necesitaré:** <ninguna | dependencia, versión y motivo>

## Suposiciones que quiero que veas antes de aprobar

1. <lo que se da por hecho y no está en la spec: números, posiciones, textos, comportamientos en los bordes, datos de prueba>

## Criterios de aceptación y cómo se comprueba cada uno

| Criterio | Cómo se comprueba | Hecho |
|---|---|---|
| <A#> | <prueba automática / punto de control / guion de revisión> | [ ] |

## Documentos de revisión de la historia

| Documento | Ruta | Estado |
|---|---|---|
| Revisión crítica | `docs/<feature>/review/<historia>-revision-critica.md` | <pendiente | borrador | hecha> |
| Segunda opinión (informe de `review-code`) | `docs/<feature>/review/<historia>-revision-codigo.md` | <pendiente | hecha> |
| Revisión manual | `docs/<feature>/review/<historia>-revision-manual.md` | <pendiente | en curso | cerrada> |

> Al aprobarse el plan se crean la revisión crítica y la manual desde sus plantillas (nacen en «pendiente»); el informe de la segunda opinión se crea al recibirlo. Cada estado se actualiza al avanzar.

## Qué podría hacerlo más grande de lo que parece

<estimación real frente a la del backlog, capacidad del sprint, tamaño de la PR y si conviene dividirla, complicaciones ocultas, casos límite, dependencias, trabajo extra>

## Registro

- <AAAA-MM-DD hh:mm> <qué se hizo, qué probó la persona y resultado, cambios del plan y por qué>

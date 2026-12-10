# DELTA: <TICKET> <título corto>

Fecha: <AAAA-MM-DD> · Responsable: <persona> · Estado: <borrador | aprobado | plegado | descartado>
Basado en: <enlace a SPEC.md y ARCHITECTURE.md vivos>

> Instrucciones: una página, solo lo que cambia. Es temporal: plan del cambio de este ticket. Se redacta antes de tocar código, la persona lo lee y lo aprueba, y al hacer merge se pliega en la spec viva y se descarta. Guárdalo como `docs/deltas/<TICKET>-<slug>.md`. Borra estas notas al terminar.

## 1. Qué cambia

<Una o dos frases, en lenguaje de negocio.>

## 2. Qué NO cambia

<Lo que podría parecer afectado y no lo está. Evita ampliar el alcance.>

## 3. Reglas, estados y flujos afectados

| Dónde (SPEC o ARCHITECTURE y sección) | Hoy | Después | Origen |
|---|---|---|---|
| <ej. SPEC R4> | <regla actual> | <regla nueva> | [Verificado] / [Propuesta] |

## 4. Criterios de aceptación nuevos o modificados

| # | Dado | Cuando | Entonces | Nuevo / modificado |
|---|---|---|---|---|
| A<n> | <situación> | <acción> | <resultado verificable> | <nuevo | modificado de A#> |

## 5. Pruebas de regresión que se esperan en rojo a propósito

| Prueba existente | Por qué debería fallar | Se actualizará solo tras tu confirmación |
|---|---|---|
| <prueba> | <el comportamiento que cambia> | Sí |

Si otra prueba antigua se pone roja y no está en esta lista, es un efecto accidental: se arregla el código.

## 6. Qué podría hacerlo más grande de lo que parece

| Complicación o riesgo | Salida recomendada (aceptar, recortar, aplazar, spike) |
|---|---|
| <complicación> | <salida y motivo> |

## 7. Decisiones que requieren tu criterio

| Decisión | Opciones con pros y contras | Recomendación | Cuándo recomendaría la otra |
|---|---|---|---|
| <decisión> | <A: ...; B: ...> | <opción> | <circunstancias> |

## 8. Al hacer merge: plegar en la spec viva

| Archivo y sección | Líneas que se actualizan |
|---|---|
| <SPEC.md §4 R4> | <cambio> |

- [ ] Spec viva actualizada con lo que cambió en el comportamiento del núcleo
- [ ] Versión anterior de `SPEC.md` / `ARCHITECTURE.md` copiada a `archive/` con su fecha antes de editar
- [ ] Spec viva actualizada con nueva fecha de aprobación y línea `Sustituye a:`
- [ ] Delta descartado

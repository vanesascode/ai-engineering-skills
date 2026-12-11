# Modo delta

Léelo cuando el cambio sea una mejora acotada sobre un sistema que ya tiene spec viva (la tabla de decisión está en el `SKILL.md`).

Para un sistema en mantenimiento no hace falta correr todo el proceso por cada cambio pequeño. Tratas cada cambio como una migración: un fichero pequeño por ticket que dice solo lo que cambia. La spec viva sigue siendo la única fuente de verdad.

**Entrada:** `SPEC.md` y `ARCHITECTURE.md` vivos del sistema. Si no existen, para y dilo. Si el cambio se sale de la tabla del `SKILL.md`, dilo y propón el proceso completo.

## Pasos

1. Lee la spec viva y el código afectado. **No leas deltas antiguos**: lo que importa ya está plegado en la spec.
2. Comprueba que el cambio cabe en un delta (tabla del `SKILL.md`).
3. Redacta el delta **antes de tocar código**, desde `assets/DELTA.template.md`, en `docs/deltas/<TICKET>-<slug>.md`: qué cambia y qué no, reglas afectadas (hoy y después), criterios `A#` nuevos o modificados, pruebas de regresión que se esperan en rojo a propósito, qué podría hacerlo más grande y decisiones que requieren su criterio.
4. **La persona lo lee y lo aprueba antes de que se escriba código.** Esa es su puerta.
5. `build-implementation` usa el delta como criterio de las pruebas y presenta su propio plan de implementación (el delta dice *qué* cambia; el plan dice *cómo*).
6. **Al hacer merge,** si cambió el comportamiento del núcleo, sigue `spec-versioning.md`: archiva la versión aprobada anterior, actualiza `SPEC.md` o `ARCHITECTURE.md` y descarta el delta. Si este paso se omite, la spec viva miente.

**Reglas:** un fichero por ticket, temporal, una página. Etiqueta el origen (`[Verificado]`, `[Propuesta]`). Respeta la constitución y los límites del brief original.

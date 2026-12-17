# El plan de la historia (`PLAN-ACTUAL.md`)

Léelo en el paso 2 (escribir el plan) y en el paso 6 (cerrarlo).

## Qué es

Un único fichero, `docs/<feature>/PLAN-ACTUAL.md`, desde `assets/plan.template.md`. Se **sobrescribe en cada historia** y se **versiona con el repo**. Se actualiza mientras avanzas; si la sesión se corta, sirve para retomar.

## Qué lleva (paso 2)

Sigue el orden de `assets/plan.template.md` sin reordenar: primero lo que decide la persona, después la referencia.

1. Cabecera: qué se quiere, qué entra y qué no (con las peticiones nuevas que no están en la spec) y dónde.
2. **Qué tienes que revisar y decidir:** dilo en esa frase y **recuérdale siempre que, antes de aprobar, repase también los documentos importantes del proyecto: `SPEC.md`, `ARCHITECTURE.md`, `BRAND.md` y `CONSTITUTION.md` (los que existan)**, además de los documentos de revisión de la historia.
3. Pasos pequeños y probables por sí solos (los de `BACKLOG.md` si existen), agrupados en tramos con commit propio, con sus archivos, repos y capas. Los de efecto visible van marcados como **punto de control** (→ `manual-review.md`).
4. Decisiones que requieren el criterio de la persona, con tu recomendación, y las instalaciones que necesitarás.
5. Suposiciones que la persona debe ver antes de aprobar.
6. Criterios de aceptación y cómo se comprueba cada uno.
7. Los tres documentos de revisión de la historia (crítica, informe de la segunda opinión y manual), con su ruta y su estado. Al aprobarse el plan, crea la revisión crítica y la manual desde sus plantillas; el informe de la segunda opinión se crea al recibirlo.
8. Qué podría hacerlo más grande de lo que parece (estimación, capacidad, tamaño de la PR).
9. Registro.

## Cómo se presenta

- **Siempre, sin que te lo pidan:** para y presenta el plan **antes de tocar una sola línea**, y espera la aprobación ("adelante" o ajustes).
- En el terminal, solo 3 a 5 líneas y la ruta del fichero.
- Un cambio trivial (una línea, un texto) solo necesita una frase.
- Si el entorno ofrece modo plan, úsalo.
- Las casillas `[x]` se marcan solo tras comprobarlas (reglas en la plantilla).

## Al cerrar (paso 6)

- Pasa al informe final lo que importe: decisiones tomadas y cambios del plan.
- **No vacíes `PLAN-ACTUAL.md` al cerrar:** déjalo con todas las casillas marcadas para que la persona lo repase. Se vacía o se borra al empezar el plan de la historia siguiente, o cuando la persona confirme que no lo necesita.
- Los planes no se archivan ni se acumulan: el historial de git guarda las versiones anteriores. Los guiones de revisión manual sí se conservan (→ `manual-review.md`, sección 3).

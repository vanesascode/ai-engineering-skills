# El plan de la historia (`PLAN-ACTUAL.md`)

Léelo en el paso 2 (escribir el plan) y en el paso 6 (cerrarlo).

## Qué es

Un único fichero, `docs/<feature>/PLAN-ACTUAL.md`, desde `assets/plan.template.md`. Se **sobrescribe en cada historia** y se **versiona con el repo**. Se actualiza mientras avanzas; si la sesión se corta, sirve para retomar.

## Qué lleva (paso 2)

Sigue el orden de `assets/plan.template.md` sin reordenar: primero lo que decide la persona, después la referencia.

1. **Cabecera corta** (cabe en una pantalla): qué se quiere en una frase, qué entra y qué no en viñetas (con las peticiones nuevas que no están en la spec) y dónde en una línea. **Cada ID (`R15`, `A20`…) lleva su fichero, sección y título** («`SPEC.md`, sección 4, "Reglas de negocio"»): la persona no se acuerda de dónde está cada cosa.
2. **Qué tienes que revisar y decidir:** dilo en esa frase y **recuérdale siempre que, antes de aprobar, repase también los documentos importantes del proyecto: `SPEC.md`, `ARCHITECTURE.md`, `BRAND.md` y `CONSTITUTION.md` (los que existan)**. Los documentos de revisión de la historia aún no existen al aprobar: se crean después (sección 3️⃣) y se revisan cuando estén.
3. **`1️⃣ Decisiones que son tuyas`**, primero porque la persona decide antes de revisar los pasos. Cada decisión es **un bloque corto, no una fila de tabla**: pregunta en una frase, «En llano» con un ejemplo del proyecto, un mini dibujo en texto si hay un resultado visible, cada opción en dos líneas como máximo (✅ ventaja · ⚠️ coste), tu recomendación en una línea y «Elegido». Más de tres opciones se reducen a las dos o tres que importan. Después, las instalaciones que necesitarás.
4. **`2️⃣ Pasos`**: pasos pequeños y probables por sí solos (los de `BACKLOG.md` si existen), agrupados en tramos con commit propio. Cada paso es **un bloque corto, no una fila de tabla**: «Qué pasa» en una o dos frases, un mini dibujo si cambia algo visible, y líneas sueltas con icono para las reglas, lo que prueba la persona (🧪), los archivos (📁) y la casilla (☑️). Los de efecto visible van marcados como **punto de control** (→ `checkpoints.md`). **Lo que prueba la persona es una lista numerada, una acción por línea y con sangría, y debajo, aparte, el resultado esperado con ➜**; nunca una frase larga con «(1)… (2)…».
5. **`3️⃣ Más información y cosas a tener en cuenta`**: engloba todo lo demás como subsecciones, en este orden:
   - Suposiciones que la persona debe ver antes de aprobar, una frase cada una.
   - Criterios de aceptación y cómo se comprueba cada uno.
   - Los tres documentos de revisión de la historia (crítica, informe de la revisión de código y manual), con su ruta y su estado. Al aprobarse el plan, crea la revisión crítica y la manual desde las plantillas de `review-and-qa`; el informe de la revisión de código se crea al recibirlo.
   - Qué podría hacerlo más grande de lo que parece (estimación, capacidad, tamaño de la PR).
   - Registro.

## Cómo se presenta

- **Siempre, sin que te lo pidan:** para y presenta el plan **antes de tocar una sola línea**, y espera la aprobación ("adelante" o ajustes).
- En el terminal, solo 3 a 5 líneas y la ruta del fichero.
- Un cambio trivial (una línea, un texto) solo necesita una frase.
- El plan se escribe siempre en PLAN-ACTUAL.md, dentro del repo.
- Las casillas `[x]` se marcan solo tras comprobarlas (reglas en la plantilla).

## Al cerrar (paso 6)

- Pasa al informe final lo que importe: decisiones tomadas y cambios del plan.
- **Anota las horas reales** en `docs/HORAS.md` (fila de la historia): ejecuta `node scripts/hours.mjs --from <día de la rama> --to <día del cierre>`. Si el repo no tiene esos ficheros, ofrece crearlos desde `plan-backlog/assets/`.
- **No vacíes `PLAN-ACTUAL.md` al cerrar:** déjalo con todas las casillas marcadas para que la persona lo repase. Se vacía o se borra al empezar el plan de la historia siguiente, o cuando la persona confirme que no lo necesita.
- Los planes no se archivan ni se acumulan: el historial de git guarda las versiones anteriores. Los guiones de revisión manual sí se conservan (→ `../review-and-qa/references/manual-review.md`, sección 2).

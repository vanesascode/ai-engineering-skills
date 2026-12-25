# Plan actual: <historia>

Historia <ID> (incidencia #<N>) · Estado: <borrador | pendiente de aprobación | aprobado (persona, AAAA-MM-DD) | en curso | bloqueado | terminado>

> Fichero temporal para gestionar esta historia: se sobrescribe en la siguiente. Las casillas `[x]` se marcan solo con la prueba pasada o con tu «bien». No se escribe código hasta que apruebes.

**Qué se quiere:** <una frase, en llano: qué podrá hacer la persona al terminar>

**Qué entra y qué no:**
- **Entra:** <cada regla o criterio con su ID y dónde está: `SPEC.md` (o el delta aprobado, `docs/deltas/<TICKET>-<slug>.md`), sección N, «título de la sección»>
- **Entra y es nuevo:** <petición que no está en la spec, o quita esta línea>
- **No entra:** <lo que queda fuera, con la historia donde irá>

**Qué tienes que revisar y decidir:** primero las **decisiones (1️⃣)** y los **pasos (2️⃣)**; después, en **3️⃣ Más información**, las suposiciones, los criterios, los documentos y los riesgos, como referencia. Antes de aprobar, repasa también `SPEC.md`, `ARCHITECTURE.md`, `BRAND.md` y `CONSTITUTION.md` (los que existan): el plan no debe contradecirlos, salvo lo que autorice el delta aprobado (en modo delta se implementa antes de actualizar la spec).

**Dónde:** <capas o carpetas, número de PR y rama, en una línea>.

> **Reglas del documento (bórralas del fichero final):**
> - **Cabecera:** cabe en una pantalla y va al grano. Quita lo que no sea imprescindible (versiones largas, tamaño, motivos): ya vive en la spec, el backlog o la incidencia, y lo demás va a las secciones de 3️⃣. Cada ID (`R15`, `A20`…) lleva siempre su fichero, sección y título: la persona no se acuerda de dónde está.
> - **Orden fijo, sin reordenar:** `1️⃣ Decisiones`, `2️⃣ Pasos` y `3️⃣ Más información y cosas a tener en cuenta`, que engloba todo lo demás como subsecciones.
> - **Decisiones y pasos son bloques cortos y visuales, nunca filas de tabla.**
> - **Qué probará la persona:** una lista numerada, una acción por línea y con sangría, y debajo, aparte, el resultado esperado con ➜. Nunca una frase larga con «(1)… (2)…».
> - **Casillas:** un paso con punto de control se marca solo tras el «bien» de la persona; un criterio, solo cuando su prueba pasa o ella lo valida; nunca por adelantado. Si algo se descarta o falla, no se marca y se anota en el registro.
> - **Al cerrar,** el fichero queda con todas las casillas marcadas; se vacía o se borra al empezar la historia siguiente, y lo importante ya habrá pasado al informe final.

## 1️⃣ Decisiones que son tuyas

> Se toman contigo de una en una, explicadas en llano (ver `AGENT-PROCESS-GUIDE.md`, "Decisiones que requieren criterio"). «Elegido» se rellena al decidir, no antes.

### Decisión 1: <pregunta en una frase, sin jerga>

**En llano:** <qué se decide y qué cambia en la práctica, con un ejemplo del proyecto>

```
<mini dibujo en texto del antes y el después, si la decisión tiene un resultado visible>
```

- **A. <nombre corto>** — ✅ <ventaja> · ⚠️ <coste>
- **B. <nombre corto>** — ✅ <ventaja> · ⚠️ <coste>

👉 **Recomiendo <A|B>:** <motivo en una línea>.
**Elegido:** pendiente

> Cada opción, dos líneas como máximo (una ventaja y un coste); más de tres opciones se reducen a las dos o tres que importan; la recomendación, en una línea. Si la decisión depende de un documento (`BRAND.md`, `CONSTITUTION.md`…), nómbralo en «En llano».

**Instalaciones que necesitaré:** <ninguna | dependencia, versión y motivo>

## 2️⃣ Pasos

<Tramos con commit propio: qué pasos agrupa cada uno. Tras cada tramo se para y se pregunta por su commit. Los pasos con 🧪 son puntos de control: se para y lo prueba la persona antes de seguir.>

### Paso 1: <título corto> <🧪 si es punto de control>

**Qué pasa:** <una o dos frases, en llano>

```
<mini dibujo en texto del antes y el después, si el paso cambia algo visible>
```

- **Reglas:** <casos que importan, en una línea; quita esta línea si no hay>
- 🧪 **Lo pruebas tú:** <«no», o la situación de partida>
    1. <una acción>
    2. <una acción>

    ➜ <resultado esperado>
- 📁 **Archivos:** <archivos y capa, en una línea>
- ☑️ **Hecho:** [ ]

## 3️⃣ Más información y cosas a tener en cuenta

<Una frase que enumere lo que hay debajo. Todas las secciones siguientes son subsecciones (`###`).>

### Suposiciones que quiero que veas antes de aprobar

1. <lo que se da por hecho y no está en la spec: una frase cada una; números, posiciones, textos, bordes, datos de prueba>

### Criterios de aceptación y cómo se comprueba cada uno

| Criterio | Cómo se comprueba | Hecho |
|---|---|---|
| <A#> | <prueba automática / punto de control / guion de revisión> | [ ] |

### Documentos de revisión de la historia

| Documento | Ruta | Estado |
|---|---|---|
| Revisión crítica | `docs/<feature>/review/<historia>-revision-critica.md` | <pendiente | borrador | hecha> |
| Revisión de código (informe de `review-and-qa`) | `docs/<feature>/review/<historia>-revision-codigo.md` | <pendiente | hecha> |
| Revisión manual | `docs/<feature>/review/<historia>-revision-manual.md` | <pendiente | en curso | cerrada> |

> Al aprobarse el plan se crean la revisión crítica y la manual desde sus plantillas (nacen en «pendiente»); el informe de la revisión de código se crea al recibirlo. Cada estado se actualiza al avanzar.

### Qué podría hacerlo más grande de lo que parece

<estimación real frente a la del backlog, capacidad del sprint, tamaño de la PR y si conviene dividirla, complicaciones ocultas, casos límite, dependencias, trabajo extra>

### Registro

- <AAAA-MM-DD hh:mm> <qué se hizo, qué probó la persona y resultado, cambios del plan y por qué>

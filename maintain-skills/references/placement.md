# Dónde va cada cambio

Léelo en el paso 2. Elige la primera fila que encaje.

| Si la regla… | Va en | Ejemplo |
|---|---|---|
| Solo vale para un proyecto o es una preferencia de una persona | La guía raíz del proyecto (`CLAUDE.md` o `AGENTS.md`), sección "Preferencias de trabajo". Si es un valor por defecto útil para todos, también en `plan-project-roadmap/assets/WORKSPACE-GUIDE.template.md` | "Las historias dicen 'Como usuaria'" |
| Vale para todas las fases | `AGENT-PROCESS-GUIDE.md`, sección "Principios comunes a todas las skills" | "No se inventan cifras" |
| Es un paso o una decisión de una fase | El `SKILL.md` de esa fase, en su paso, en una o dos frases | "El plan se aprueba antes de escribir código" |
| Es un procedimiento detallado, una lista de preguntas o un caso particular | `references/<tema>.md` de esa skill, enlazado desde el paso con "→ Lee …" | El proceso de conexión con GitHub |
| Cambia la forma de un documento que se entrega | `assets/<DOCUMENTO>.template.md` | Una columna nueva en el registro del piloto |
| Cambia el orden de las fases, lo que crea cada una o quién lee qué | `AGENT-PROCESS-GUIDE.md` y `README.md` | Una skill nueva en el ciclo |
| Se puede comprobar con un comando y no admite excepciones | Un hook (ver `build-implementation/references/hooks.md`), además de una línea en la skill | "No se commitea con marcadores de revisión" |
| Solo sirvió para esta conversación | En ninguna parte | "Hoy no instales esto" |

**Además, en cualquiera de las filas:** si el cambio afecta a la metodología o añade algo importante, se refleja también en `CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md` (ficha del paso, diagrama, mapa de references, conceptos y la frase que lo resume, si aplica).

## Presupuestos de tamaño

Si un cambio los supera, se mueve contenido a `references/` antes de añadir más.

| Qué | Límite orientativo |
|---|---|
| `description` | Unos 400 caracteres: qué hace y cuándo cargarla |
| `SKILL.md` | Unas 2.000 palabras |
| Un paso de `SKILL.md` | Un párrafo; si necesita lista larga, va a una reference |
| Checklist "Siempre" | Unas 15 casillas |

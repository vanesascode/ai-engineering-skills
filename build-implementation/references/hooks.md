# Hooks: reglas que no deben depender de que alguien se acuerde

Léelo al montar el esqueleto de un proyecto (primera historia) y cuando una regla de la skill se haya incumplido una vez. Regla para decidir:

- **Skill = criterio.** Guía decisiones que requieren juicio (¿está bien diseñado?, ¿está bien explicado?). Puede fallar o olvidarse.
- **Hook = regla mecánica.** Se ejecuta sola, la comprueba el sistema (no el agente) y puede bloquear. Solo para lo que se puede verificar con un comando y no admite excepción silenciosa.

## Dos tipos, no se mezclan

| Tipo | Dónde vive | Cuándo se dispara | Para qué |
|---|---|---|---|
| **Hook de git** (`pre-commit`) | En el repo, activado con `git config core.hooksPath` | Al hacer commit, lo haga quien lo haga | Calidad y privacidad del código que entra al historial |
| **Hook de Claude Code** | `settings.json` (se configura con la skill `update-config`) | Antes o después de una herramienta del agente, al terminar un turno o al abrir sesión | Frenar o avisar sobre lo que hace el agente |

## Candidatos, por valor

| Regla | Tipo | Qué hace |
|---|---|---|
| No subir ficheros sensibles (datos personales, ficheros de entorno o de configuración con secretos, y todo lo que la constitución del proyecto marque como no versionable, incluida una lista de términos sensibles si la hay) | Git | Bloquea por nombre de fichero y busca los términos sensibles en el diff |
| No hacer commit con `REVIEW CLAUDE` | Git | Busca el marcador y bloquea (ver `../review-and-qa/references/launch-code-review.md`) |
| Los checks no se saltan | Git | Ejecuta lint, tipos y pruebas; si fallan, no hay commit |
| Nada va directo a la rama principal | Git (`pre-push`) | Bloquea el push a `main`; todo entra por PR |
| No hacer commit ni push sin aprobación | Claude Code, permisos (`ask`) | Pide confirmación antes de `git commit` o `git push`; plantilla en `plan-backlog/assets/claude-settings.json.template` |
| Preguntar por las revisiones antes de un commit con código | Claude Code, antes de la herramienta (`Bash` y `PowerShell`) | Antes de `git commit`: si hay cambios de código y no hay revisión crítica terminada, pregunta si se hace; si la hay y falta la revisión de código, pregunta si se hace (obligatoria si el cambio pasa de unas 200 líneas); si están las dos y falta el guion de revisión manual, pregunta si se escribe. Plantilla en `assets/commit-review-prompt.mjs` con su prueba; se copia a `scripts/` y se ajusta `CODE_PATTERNS`; el hook se añade a `.claude/settings.json` (`PreToolUse`, en forma de ejecutable: `"command": "node"` y `"args": ["${CLAUDE_PROJECT_DIR}/scripts/commit-review-prompt.mjs"]`; no una cadena con `$CLAUDE_PROJECT_DIR`, que PowerShell no expande; el porqué está en la cabecera del script). Pregunta, no bloquea; no recuerda la respuesta |
| No debilitar un check para que pase | Claude Code, antes de la herramienta | Avisa o bloquea al editar la configuración de lint, tipos o pruebas |
| No escribir código antes de la orden | Claude Code, antes de la herramienta | Bloquea escrituras fuera de `docs/` hasta que exista un fichero de aprobación |
| Formato y lint tras cada edición | Claude Code, después de la herramienta | Ejecuta el formateador sobre el fichero editado |
| Una spec aprobada no se cambia en silencio | Claude Code, antes de la herramienta | Avisa al editar un fichero con `Estado: aprobado` |
| Empezar sabiendo el estado | Claude Code, al abrir sesión | Inyecta el bloque "Estado actual" de `ROADMAP.md` |

## Reglas para crearlos

1. **Se piden a la persona:** un hook ejecuta un comando con sus permisos. Muéstrale el comando exacto y qué bloquea antes de activarlo.
2. **Rápidos:** si tarda, se desactiva. Lo lento (suite completa) va en el commit o en CI, no en cada edición.
3. **Con mensaje claro:** al bloquear, dice qué regla saltó y cómo arreglarlo.
4. **Con prueba:** cada hook se prueba provocando el fallo a propósito (un commit con un fichero sensible debe ser rechazado). Si no se ha probado, no cuenta.
5. **Sin puerta trasera silenciosa:** nunca se sugiere `--no-verify` ni se apaga el hook para que pase; es la misma regla de `quality-gates.md`.
6. **Los de git viajan con el repo** (`core.hooksPath` apuntando a una carpeta versionada); los de Claude Code son locales de la persona, así que la regla importante va también en git.

## Cuándo se crean

Los dos primeros (ficheros sensibles y `REVIEW CLAUDE`) y el de checks, en la historia del esqueleto andante, junto con `check`. Los de Claude Code, cuando la persona los pida: son comodidad y refuerzo, no sustituyen a los de git. Se ofrece en esa misma historia el de preguntas antes del commit (revisión crítica, revisión de código y revisión manual). Tras instalarlo, hay que recargar los hooks (`/hooks` o reiniciar), porque Claude Code no vigila una carpeta `.claude/` creada con la sesión ya abierta; y se prueba con un commit real en el estado que debe preguntar.

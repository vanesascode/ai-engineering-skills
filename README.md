[English](README_EN.md) | Español

<p align="center">
  <img src="docs/assets/banner_es.svg" width="100%" alt="AI Engineering Skills: de la idea a la entrega, con una persona al mando. Una nave recorre ocho planetas, Discover, Roadmap, Brief, Specify, Backlog, Build, Review y Pilot, y pasa por dos puertas de decisión.">
</p>

Diez skills para Claude Code que llevan un proyecto de software **de la idea a la entrega**. El agente propone y construye; **la persona decide** en cada punto difícil de deshacer.

## Antes y después

**Antes:** le pedía algo a un agente de IA y empezaba a programar sin haber entendido el problema. Se saltaba reglas, daba por hecho lo que no había comprobado y las decisiones se perdían en el chat.

**Ahora:** cada fase tiene su skill, deja un documento y no avanza sin mi aprobación. Y cuando algo falla, la regla que faltaba se añade a la skill.

## La ruta

<p align="center">
  <img src="docs/assets/route_es.svg" width="100%" alt="La ruta en tres filas. 1, decidir qué construir: Discover, Roadmap, Brief y puerta 1. 2, construir historia a historia: Specify, Backlog, Build y Review, que vuelve a Build con la siguiente historia. 3, probar en uso real: Pilot y puerta 2, que decide Go, Revisar o Parar.">
</p>

- **Puerta 1:** ¿merece la pena construirlo? Se fijan una hipótesis, una métrica y su umbral **antes** de empezar.
- **Puerta 2:** ¿funcionó? Se decide **Go, Revisar o Parar** con los datos del piloto, sin mover el umbral.

## Las skills

| Fase | Skill | Para qué |
|---|---|---|
| Entender | [`discover-problem-definition`](discover-problem-definition/) | El problema real, el alcance y las métricas, antes de diseñar |
| Entender | [`plan-project-roadmap`](plan-project-roadmap/) | Las reglas del proyecto, la hoja de ruta y la replanificación |
| Acordar | [`plan-pilot-brief`](plan-pilot-brief/) | Qué se prueba, con qué límites y cómo se decide |
| Diseñar | [`specify-functional-architecture`](specify-functional-architecture/) | Especificación, arquitectura, experiencia de usuario y decisiones (ADR) |
| Construir | [`plan-backlog`](plan-backlog/) | Historias verticales, orden por riesgo, capacidad y sprints |
| Construir | [`build-implementation`](build-implementation/) | Una historia cada vez: plan aprobado, pasos pequeños, pruebas y PR |
| Revisar | [`review-and-qa`](review-and-qa/) | Cada historia, antes de fusionarla: dos agentes nuevos la juzgan y una persona la prueba |
| Decidir | [`run-pilot`](run-pilot/) | El piloto con todo comprobado, su registro y los datos para decidir |
| Aprender | [`after-task-learning`](after-task-learning/) | Convertir lo construido en un documento de aprendizaje |
| Aprender | [`maintain-skills`](maintain-skills/) | Cambiar estas skills sin parches: cada regla, en un solo sitio |

## Cada fallo mejora el proceso

Estas reglas nacieron de errores que ocurrieron de verdad:

| Qué pasó | Qué cambió |
|---|---|
| El agente subió un commit a una rama cuya PR ya estaba fusionada, y no llegó a `main` | Comprueba el estado de la PR antes y después de cada push |
| Dijo que una PR seguía abierta porque lo ponía un documento | Un documento de estado es una pista: antes de informar, mira GitHub |
| La hoja de ruta se quedaba atrás | Una comprobación automática falla si la PR no la actualiza |
| Las skills crecían a base de parches | Una skill para mantenerlas y un hook que bloquea las incoherencias |

La historia completa está en [cómo evolucionan las skills](CICLO-DE-VIDA-DE-SKILLS.md).

## Úsalas

Con Git Bash, macOS o Linux:

```bash
git clone <dirección de este repositorio>
cd ai-engineering-skills
mkdir -p ~/.claude/skills
cp -r *-*/ AGENT-PROCESS-GUIDE.md CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md ~/.claude/skills/
```

Si ya tienes skills con el mismo nombre, el último comando sustituye sus ficheros. Después abre Claude Code en tu proyecto y cuéntale la idea, o escribe `/discover-problem-definition`.

| Para… | Lee |
|---|---|
| Saber qué skill toca y qué documento crea | [`AGENT-PROCESS-GUIDE.md`](AGENT-PROCESS-GUIDE.md) |
| Entender el método entero, paso a paso | [`CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md`](CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md) |
| Ver un proyecto hecho con ellas | Ejemplo: [Ready Room](https://github.com/vanesascode/ready-room), una app para estudiar y preparar entrevistas |

## Para saber más

<details>
<summary><b>Cómo se crearon</b></summary>

- **Origen.** Las skills se escribieron con un asistente de IA (Claude Code) mientras se llevaba un proyecto personal real desde la idea hasta la construcción: entender el problema, acordar un piloto, especificar, dividir en historias y empezar a construir. Cada skill nació de una fase que hacía falta hacer bien, no de una plantilla previa.
- **Fuentes.** Las fases siguen prácticas conocidas (requisitos y descubrimiento, pilotos con puertas de decisión, desarrollo guiado por especificación, decisiones de arquitectura registradas, historias verticales y Scrum ligero, código limpio). `build-implementation/references/clean-code-heuristics.md` resume el capítulo 17 de *Clean Code* (Robert C. Martin). Las guías de pilotos consultadas para `plan-pilot-brief` son de proveedores y consultoras, y sus cifras se tratan como ejemplos, no como estándares.
- **Cómo evolucionaron.** Durante el uso, cada vez que algo salía mal o faltaba, se añadía una regla a la skill de esa fase: el plan antes de programar, los puntos de control manuales, la revisión crítica con evidencia y revisión de código, los documentos en el repositorio antes del código, todo cambio por PR revisada, los hooks.
- **Repositorio.** Se publicó como repositorio propio e independiente de cualquier proyecto (primer commit, 2026-12-10), para llevar el historial de cambios con git.
- **Primera auditoría.** Al añadir reglas una a una, las skills habían crecido a base de parches: reglas repetidas en varias skills que ya no coincidían, numeración de fases incoherente, preferencias personales escritas como reglas universales, restos de proyectos concretos y `SKILL.md` demasiado largos. Una revisión completa consolidó los principios comunes en `AGENT-PROCESS-GUIDE.md`, movió los procedimientos largos a `references/`, separó las preferencias en la guía de cada proyecto y añadió las skills que faltaban en el ciclo (`run-pilot`).
- **Para que no vuelva a pasar.** Desde entonces, todo cambio a las skills pasa por `maintain-skills` (una regla, un sitio, búsqueda de copias, coherencia comprobada y PR), y el hook de commit bloquea lo que se puede comprobar con un comando.

</details>

<details>
<summary><b>Si vas a modificarlas: activar el hook de coherencia</b></summary>

El repositorio trae un **hook de git**: un script que git ejecuta solo, justo antes de cada `git commit`, y que rechaza el commit si las skills se han roto. Comprueba:

| Comprobación | Si falla |
|---|---|
| Referencias a `references/` o `assets/` que no existen | Bloquea el commit |
| Ficheros de `references/` o `assets/` que nadie cita | Bloquea el commit |
| Términos prohibidos (nombres de empresas, productos o personas) | Bloquea el commit |
| Cabeceras de `SKILL.md` que romperían el YAML | Bloquea el commit |
| `SKILL.md` de más de unas 2.000 palabras o descripciones de más de 400 caracteres | Solo avisa |
| References que no aparecen en la guía del ciclo de vida | Solo avisa |

**Hay que activarlo una vez en cada clon**, porque git no activa hooks al clonar (si lo hiciera, cualquier repositorio podría ejecutar código en tu equipo sin que lo supieras). El script viaja con el repositorio en `.githooks/`; este comando le dice a git que lo use:

```
git config core.hooksPath .githooks
```

Se ejecuta una sola vez, dentro de la carpeta del clon, y queda guardado en la configuración local de ese clon (`.git/config`). Para comprobar que está activo: `git config core.hooksPath` debe responder `.githooks`.

**Términos prohibidos.** Van en `.skills-banned-terms`, una palabra por línea, en la raíz del clon. Este fichero **no se sube** (está en `.gitignore`), porque la propia lista ya sería un dato que no debe publicarse. Si no existe, el hook avisa y no comprueba términos.

**Sin hacer commit.** Para pasar las comprobaciones a mano: `bash scripts/check-skills.sh`.

**Límites.** El hook solo comprueba lo mecánico: no sabe si una regla está en el sitio correcto o contradice otra (eso lo hace la skill `maintain-skills`). Y no se debe saltar con `git commit --no-verify`: si bloquea, se arregla la causa.

</details>

<details>
<summary><b>Si las publicas en tu GitHub: la Action y su secreto</b></summary>

La Action `.github/workflows/check-skills.yml` ejecuta `scripts/check-skills.sh` en cada PR y en cada push a `main`. La completan dos ajustes que se hacen en GitHub, una vez por repositorio, y no viajan con el código:

1. **El secreto con los términos prohibidos** (opcional). `.skills-banned-terms` no se sube, así que GitHub no tiene la lista; el secreto se la da sin publicarla.
   - Settings → Secrets and variables → Actions → New repository secret.
   - Nombre: `SKILLS_BANNED_TERMS`, exactamente así.
   - Valor: el contenido completo de `.skills-banned-terms`, un término por línea.
   - Add secret.
   - GitHub no vuelve a mostrar el valor: si cambias la lista, sustituye el secreto entero con el contenido nuevo.
2. **El check obligatorio en la protección de `main`.** Settings → Branches → la regla de `main` → Require status checks to pass → añade `check-skills`. Solo aparece en el buscador después de haber corrido una vez.

**Comprobar que funciona.** Abre el job `check-skills` de una PR: si creaste el secreto, el paso "Restore banned terms" no debe mostrar ningún aviso amarillo, y la sección "Términos prohibidos" del paso "Run check-skills" no debe decir que falta el fichero. Sin el secreto, el check pasa igual, pero no comprueba términos.

</details>

## Licencia

Este repositorio está bajo la licencia [Creative Commons Atribución-NoComercial 4.0 Internacional (CC BY-NC 4.0)](LICENSE). Puedes leerlo, usarlo y adaptarlo citando a su autora, pero no venderlo ni usarlo con fines comerciales. El texto completo está en [`LICENSE`](LICENSE).

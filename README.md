# ai-engineering-skills

Skills para llevar un proyecto de software de la idea a la entrega, con decisiones por escrito, puertas de aprobación y control humano en cada paso. Sirven para cualquier tipo de proyecto, lenguaje o equipo.

## Por dónde empezar

| Si quieres… | Lee |
|---|---|
| Saber **qué skill toca** y qué documento crea cada una (para agentes) | [`AGENT-PROCESS-GUIDE.md`](AGENT-PROCESS-GUIDE.md) |
| **Entender y explicar** el ciclo de vida completo: qué se decide, qué se crea, qué se revisa y dónde se usa cada reference | [`CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md`](CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md) |
| **Entender cómo evolucionan estas skills**: el bucle de mejora, la escalera de control y la historia de los cambios | [`CICLO-DE-VIDA-DE-SKILLS.md`](CICLO-DE-VIDA-DE-SKILLS.md) |

## Al clonar: activar el hook de coherencia

El repositorio trae un **hook de git**: un script que git ejecuta solo, justo antes de cada `git commit`, y que rechaza el commit si las skills se han roto. Comprueba:

| Comprobación | Si falla |
|---|---|
| Referencias a `references/` o `assets/` que no existen | Bloquea el commit |
| Ficheros de `references/` o `assets/` que nadie cita | Bloquea el commit |
| Términos prohibidos (nombres de empresas, productos o personas) | Bloquea el commit |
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

## En GitHub: la Action y su secreto

La Action `.github/workflows/check-skills.yml` ejecuta `scripts/check-skills.sh` en cada PR y en cada push a `main`. Necesita dos cosas que se hacen en GitHub, una vez por repositorio, y no viajan con el código:

1. **El secreto con los términos prohibidos.** `.skills-banned-terms` no se sube, así que GitHub no tiene la lista; el secreto se la da sin publicarla.
   - Settings → Secrets and variables → Actions → New repository secret.
   - Nombre: `SKILLS_BANNED_TERMS`, exactamente así.
   - Valor: el contenido completo de `.skills-banned-terms`, un término por línea.
   - Add secret.
   - GitHub no vuelve a mostrar el valor: si cambias la lista, sustituye el secreto entero con el contenido nuevo.
2. **El check obligatorio en la protección de `main`.** Settings → Branches → la regla de `main` → Require status checks to pass → añade `check-skills`. Solo aparece en el buscador después de haber corrido una vez.

**Comprobar que funciona.** Abre el job `check-skills` de una PR: el paso "Restore banned terms" no debe mostrar ningún aviso amarillo, y la sección "Términos prohibidos" del paso "Run check-skills" no debe decir que falta el fichero. Si el aviso aparece, el secreto no existe o el nombre es distinto; mientras tanto el check pasa, pero sin comprobar términos.

## El orden

```
discover-problem-definition ─► plan-project-roadmap (crear) ─► plan-pilot-brief ─► [puerta 1]
   ─► specify-functional-architecture ─► plan-backlog ─► build-implementation (una historia cada vez)
   ─► run-pilot ─► plan-pilot-brief (cierre) ─► [puerta 2] ─► plan-project-roadmap (replanificar)
```

## Skills

| Skill | Para qué |
|---|---|
| [`discover-problem-definition`](discover-problem-definition/) | Entender el problema real, el alcance y las métricas antes de diseñar |
| [`plan-project-roadmap`](plan-project-roadmap/) | Constitución (reglas del proyecto), hoja de ruta y replanificación |
| [`plan-pilot-brief`](plan-pilot-brief/) | Acordar qué se prueba, bajo qué límites y cómo se decide (Go, Revisar, Parar) |
| [`specify-functional-architecture`](specify-functional-architecture/) | Especificación, arquitectura, experiencia de usuario y decisiones (ADR) |
| [`plan-backlog`](plan-backlog/) | Historias verticales, orden por riesgo, capacidad y sprints |
| [`build-implementation`](build-implementation/) | Construir una historia: plan aprobado, pruebas, revisión crítica, QA y publicación por PR |
| [`run-pilot`](run-pilot/) | Arrancar el piloto con todo comprobado, llevar el registro y preparar los datos de la decisión |
| [`review-code`](review-code/) | Revisión de un cambio: hallazgos reales y verificados |
| [`maintain-skills`](maintain-skills/) | Cambiar estas skills sin parches: un sitio por regla y repaso de coherencia |
| [`after-task-learning`](after-task-learning/) | Convertir lo construido en un documento de aprendizaje |

## Principios

- No se inventan requisitos ni cifras: cada afirmación lleva su origen.
- Las decisiones se razonan (alternativas, pros y contras) y las toma la persona.
- Los controles de calidad no se saltan.
- Todo lo que entra al repositorio pasa por una PR que la persona revisa.

## Cómo se crearon este repositorio y estas skills

- **Origen.** Las skills se escribieron con un asistente de IA (Claude Code) mientras se llevaba un proyecto personal real desde la idea hasta la construcción: entender el problema, acordar un piloto, especificar, dividir en historias y empezar a construir. Cada skill nació de una fase que hacía falta hacer bien, no de una plantilla previa.
- **Fuentes.** Las fases siguen prácticas conocidas (requisitos y descubrimiento, pilotos con puertas de decisión, desarrollo guiado por especificación, decisiones de arquitectura registradas, historias verticales y Scrum ligero, código limpio). `build-implementation/references/clean-code-heuristics.md` resume el capítulo 17 de *Clean Code* (Robert C. Martin). Las guías de pilotos consultadas para `plan-pilot-brief` son de proveedores y consultoras, y sus cifras se tratan como ejemplos, no como estándares.
- **Cómo evolucionaron.** Durante el uso, cada vez que algo salía mal o faltaba, se añadía una regla a la skill de esa fase: el plan antes de programar, los puntos de control manuales, la revisión crítica con evidencia y revisión de código, los documentos en el repositorio antes del código, todo cambio por PR revisada, los hooks. La skill `review-code` venía de un entorno de trabajo anterior y se reescribió para que sirviera en cualquier proyecto.
- **Repositorio.** Se publicó como repositorio propio e independiente de cualquier proyecto (primer commit, 2026-12-10), para llevar el historial de cambios con git.
- **Primera auditoría.** Al añadir reglas una a una, las skills habían crecido a base de parches: reglas repetidas en varias skills que ya no coincidían, numeración de fases incoherente, preferencias personales escritas como reglas universales, restos de proyectos concretos y `SKILL.md` demasiado largos. Una revisión completa consolidó los principios comunes en `AGENT-PROCESS-GUIDE.md`, movió los procedimientos largos a `references/`, separó las preferencias en la guía de cada proyecto y añadió las skills que faltaban en el ciclo (`run-pilot`).
- **Para que no vuelva a pasar.** Desde entonces, todo cambio a las skills pasa por `maintain-skills` (una regla, un sitio, búsqueda de copias, coherencia comprobada y PR), y el hook de commit bloquea lo que se puede comprobar con un comando.

## Licencia

Este repositorio está bajo la licencia [Creative Commons Atribución-NoComercial 4.0 Internacional (CC BY-NC 4.0)](LICENSE). Puedes leerlo, usarlo y adaptarlo citando a su autora, pero no venderlo ni usarlo con fines comerciales. El texto completo está en [`LICENSE`](LICENSE).

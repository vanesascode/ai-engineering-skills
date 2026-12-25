# PROCESS: cómo se usan las skills, en qué orden y qué crea cada una

Una funcionalidad pasa por las mismas fases de principio a fin. El proyecto, además, tiene su propio ciclo por encima. Este documento dice cuál es cada skill, qué documento deja y dónde encaja en el ciclo de vida del software. Si no sabes qué skill toca, mira el bloque "Estado actual" de `ROADMAP.md` del proyecto. Para estudiar el ciclo completo (qué se decide, qué se crea y qué se revisa en cada paso, y dónde se usa cada reference), está `CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md`.

## Principios comunes a todas las skills

Esta es la fuente única. Cada skill los aplica y solo añade lo propio de su fase.

- **No inventes.** Ni requisitos, ni cifras, ni alcance. Si falta información, pregunta o anótala como pregunta abierta con responsable.
- **Contexto primero.** Lee la guía raíz (`CLAUDE.md` o `AGENTS.md`), la constitución, los documentos de la funcionalidad y el código antes de preguntar lo que ya está respondido.
- **Etiqueta el origen** de cada afirmación que no sea obvia:

  | Etiqueta | Significa |
  |---|---|
  | `[Verificado]` | Comprobado en una fuente concreta: código, dato real, documento aprobado o respuesta de una persona (con autor y fecha) |
  | `[Doc]` | Sale de documentación que no se ha comprobado en el sistema real |
  | `[Supuesto]` | Se da por cierto sin comprobar; debe confirmarse |
  | `[Propuesta]` | Lo propone quien redacta; decide la persona |
  | `[Global]` | (Discover) Vale para todo el proyecto, no solo para esta funcionalidad; va a la constitución |

- **Cuestiona, no solo ejecutes.** Si la petición, el plan o la spec parecen mal planteados o chocan con la realidad, dilo y propón alternativa.
- **Mantente en el alcance** de la fase y de la funcionalidad.
- **Decisiones que requieren criterio.** Si hay más de una opción válida o entra en juego criterio de negocio o producto, no decidas en silencio ni dejes una hoja en blanco: señálalo, con tu recomendación, pros y contras de cada opción y en qué circunstancias recomendarías la otra. Decide la persona. **Acompáñala decisión a decisión**, de una en una y en este orden: (1) explica en lenguaje llano qué se decide, para qué sirve y qué cambia en la práctica, con ejemplos de su proyecto y sin jerga; (2) di qué hay ya hecho o instalado que condiciona la decisión; (3) presenta las opciones con su ventaja y su coste concretos, y tu recomendación con el motivo; (4) pídele que elija con una pregunta de opciones cerradas; (5) si responde con una duda, contéstala y vuelve a plantear la misma pregunta, sin dar la decisión por tomada; (6) si descubres un dato que desmiente algo que le dijiste, díselo y deja que elija otra vez; (7) anota la decisión elegida, con fecha, donde viva el plan o el documento. No hay jerga sin explicar ni una lista de decisiones de golpe.
- **Valida antes de terminar** contra la entrada de la fase (petición, Discover, brief o spec).
- **Preferencias del proyecto.** Las de la guía raíz (sección "Preferencias de trabajo") mandan sobre los valores por defecto de las skills.
- **Estado del proceso.** Cada dato de estado vive en un solo sitio. Una historia: su incidencia en el tablero, que la PR cierra con `Closes #N` (sin tablero, la columna Estado de `BACKLOG.md`, actualizada al cerrar la historia). El proyecto: el bloque "Estado actual" de `ROADMAP.md` (funcionalidad en curso, fase, siguiente paso y fecha), que se actualiza al cerrar un hito (una puerta aprobada, un spike, una historia terminada o el final de una fase) y recoge hitos: el estado de las PR lo dicen el tablero y GitHub. La GitHub Action de `plan-backlog/assets/estado-del-proceso.yml.template` hace fallar la PR que cierra una historia (`Closes #N`) o cambia el backlog sin actualizar el roadmap; la etiqueta `sin-cambio-de-estado` la salta. **Los documentos de estado pueden estar desfasados:** antes de decir qué sigue o en qué estado está una historia, PR o funcionalidad, y al abrir una conversación en un proyecto con roadmap, comprueba la realidad en el tablero y en el remoto (estado de las PR e incidencias, `git fetch` y `origin/main`). Trata `ROADMAP.md` y el plan como pista y avisa de cada discrepancia.
- **Publicación.** Se construye por tramos del tamaño de un commit y, tras cada uno, se para y se pregunta por su commit. Nada de commit ni push sin aprobación expresa; todo push va a una rama con una PR que la persona revisa y fusiona; el agente nunca fusiona ni hace push a la rama principal (detalle en `build-implementation/references/commit-and-publish.md`). Estas reglas son instrucciones, y una instrucción se puede saltar: lo que las hace firmes es la **protección de la rama principal** en el servidor (PR obligatoria, checks obligatorios, sin excepciones para administradores), que se activa al crear el repo y a la que se añaden los checks de cada Action cuando ya ha corrido una vez (valores y límites en `plan-backlog/references/repo-and-board.md`). La otra mitad son los **permisos de Claude Code** (`settings.json`): en el repo, preguntar antes de commit y push; en la configuración de la persona, prohibir fusionar PR, forzar push y saltar hooks. Mismo documento.

## El orden

```
Proyecto nuevo
  discover-problem-definition ──► plan-project-roadmap (crear) ──► plan-pilot-brief
                                    │ CONSTITUTION.md                  │ Puerta 1: aprobar el brief
                                    │ ROADMAP.md                       ▼
                                    │ CLAUDE.md / AGENTS.md raíz   specify-functional-architecture
                                    │                                  │ SPEC, ARCHITECTURE, BRAND, ADRs
                                    │                                  ▼
                                    │                              plan-backlog
                                    │                                  │ BACKLOG.md (+ tablero)
                                    │                                  ▼
                                    │                              build-implementation  (una historia cada vez)
                                    │                                  │ código, pruebas
                                    │                                  ▼
                                    │                              review-and-qa  (cada historia, antes de fusionarla)
                                    │                                  │ revisión crítica, de código y QA manual
                                    │                                  │ → build: arreglos, informe, commit y PR; siguiente historia
                                    │                                  ▼
                                    │                              run-pilot (observación)
                                    │                                  │ PILOT-LOG.md
                                    │                                  ▼
                                    │                              plan-pilot-brief (modo cierre)
                                    │                                  │ Puerta 2: Go / Revisar / Parar
                                    ▼                                  ▼
                          plan-project-roadmap (replanificar) ◄────────┘
                                    │ ROADMAP actualizado, constitución comprobada,
                                    │ mejoras propuestas a las skills
                                    ▼
                          siguiente funcionalidad (vuelve a Discover)
```

Para la segunda funcionalidad en adelante, `plan-project-roadmap` en modo crear **no** se vuelve a correr: el ciclo es Discover → Brief → Specify → Backlog → Build y Review (cada historia) → Pilot (`run-pilot`) → Puerta 2 → Replanificar.

## Qué hace cada skill y qué documento crea

| # | Skill | Cuándo | Crea | Dónde |
|---|---|---|---|---|
| 1 | `discover-problem-definition` | Cada funcionalidad | `DISCOVERY.md` | `docs/<feature>/` |
| 2 | `plan-project-roadmap` (crear) | Una vez, tras el primer Discover | `CONSTITUTION.md`, `ROADMAP.md`, guía raíz (`CLAUDE.md` o `AGENTS.md`) | Raíz del proyecto |
| 3 | `plan-pilot-brief` | Cada funcionalidad; de nuevo al cerrar el piloto | `PILOT-BRIEF.md` (puertas 1 y 2) | `docs/<feature>/` |
| 4 | `specify-functional-architecture` | Cada funcionalidad (o, en modo delta, cada mejora acotada) | `SPEC.md`, `ARCHITECTURE.md`, `BRAND.md` (si hay interfaz), ADRs; completa el mapa de repos de la guía raíz. En modo delta: `DELTA.md` temporal | `docs/<feature>/` (deltas en `docs/deltas/`) |
| 5 | `plan-backlog` | Cada funcionalidad, antes de programar | `BACKLOG.md` y, si se acepta, historias en el tablero | `docs/<feature>/` |
| 6 | `build-implementation` | Una historia cada vez | Código, pruebas, informe final, mensajes de commit y, si se aprueba, commit y push | Repos |
| 7 | `review-and-qa` | En cada historia, antes de su último commit | Revisión crítica, informe de la revisión de código y guion de QA manual | `docs/<feature>/review/` |
| 8 | `run-pilot` | Al terminar la construcción del piloto | `PILOT-LOG.md`: comprobación de arranque, registro diario y paquete para la puerta 2 | `docs/<feature>/` |
| 9 | `plan-project-roadmap` (replanificar) | Tras cada puerta 2 | Actualiza `ROADMAP.md`; informe de constitución; propuestas de mejora a las skills | Raíz del proyecto |

## Dónde encaja en el ciclo de vida del software

| Fase del ciclo | Skill |
|---|---|
| Análisis de requisitos | `discover-problem-definition` |
| Planificación del proyecto | `plan-project-roadmap` (crear) |
| Validación y gestión del riesgo | `plan-pilot-brief` (puerta 1) |
| Diseño (funcional, técnico y de interfaz) | `specify-functional-architecture` |
| Planificación de la iteración | `plan-backlog` |
| Implementación, pruebas automáticas y entrega del código | `build-implementation` (incluye commits y push) |
| Revisión y control de calidad (QA) | `review-and-qa` |
| Validación en uso y decisión de continuar | `run-pilot` y `plan-pilot-brief` (puerta 2) |
| Mantenimiento y mejora continua | `plan-project-roadmap` (replanificar) |

## Las dos puertas

| Puerta | Cuándo | Decide | Desbloquea |
|---|---|---|---|
| 1. Aprobar el brief | Antes de especificar y construir | La persona responsable | `specify-functional-architecture` |
| 2. Decidir tras el piloto | Al terminar el piloto | Go / Revisar / Parar | Siguiente funcionalidad, una iteración, o parar |

Además, al cerrar `specify-functional-architecture` hay aprobaciones separadas: la spec, la arquitectura y los ADR, el prototipo (si hay interfaz) y `BRAND.md`. Una no implica las otras, y `plan-backlog` no empieza sin todas. `BRAND.md` se escribe después de que la persona responda las preguntas del design system, y lleva una guía de estilo visual (`style-guide.html`) para que se vea lo que se aprueba.

## Quién lee qué

| Documento | Lo leen |
|---|---|
| `CONSTITUTION.md` | Todas las skills: son reglas que no se rompen. Se comprueba en cada replanificación. |
| `ROADMAP.md` | El agente al empezar (estado actual), `plan-pilot-brief` (fila de la funcionalidad), `plan-project-roadmap` |
| Guía raíz | El agente al abrir la carpeta: por dónde empezar y dónde está cada repo |
| `DISCOVERY.md` | `plan-pilot-brief`, `specify-functional-architecture` |
| `PILOT-BRIEF.md` | `specify-functional-architecture` (alcance, métrica, límites), `plan-backlog` (ventana y capacidad) |
| `SPEC.md` y `ARCHITECTURE.md` | `plan-backlog`, `build-implementation` |
| `BACKLOG.md` | `build-implementation` (la historia en curso) |
| `docs/HORAS.md` | `build-implementation` (anota las horas reales al cerrar cada historia), `plan-project-roadmap` (replanificar) |
| `PILOT-LOG.md` | `plan-pilot-brief` (modo cierre), `plan-project-roadmap` (replanificar) |

## Skills fuera del pipeline

- **Skills de dominio** (propias de un tipo de proyecto o de tarea): se usan para un tipo de tarea concreto, no son fases.
- **`review-and-qa` suelta:** además de ser una fase, sirve para revisar cualquier cambio (un commit, una rama o una PR) solo con su revisión de código.
- **`maintain-skills`:** cualquier cambio a las propias skills (añadir, cambiar o quitar una regla) pasa por ella: decide dónde va, busca si ya existe, la escribe una vez y repasa la coherencia. También hace la auditoría periódica.
- **`after-task-learning`:** convierte lo construido en un documento de aprendizaje técnico. Se ofrece al replanificar, y también sirve fuera del pipeline.

## Cuándo no hace falta todo

- **Una línea o un texto:** basta `build-implementation` con una frase de plan.
- **Mejora acotada sobre algo ya especificado (mantenimiento):** **modo delta** de `specify-functional-architecture`. Se redacta `docs/deltas/<TICKET>-<slug>.md` con solo lo que cambia, la persona lo aprueba antes de programar, `build-implementation` lo usa como criterio y, al hacer merge, se pliega en la spec viva (la versión aprobada anterior queda en el historial de git; si los documentos aún no están en un repo, se copia antes a `docs/<feature>/archive/SPEC-AAAA-MM-DD.md`) y se descarta. Si añade un actor, entidad, integración o comportamiento de IA, o toca la constitución, se vuelve al proceso completo.
- **Sin interfaz:** se omite el paso de experiencia de usuario y `BRAND.md`.
- **Una sola persona:** `plan-backlog` usa Scrum ligero, sin reuniones.

## Lo que el ciclo aún no cubre

- **Despliegue y operación.** El ciclo termina en la PR fusionada y en un piloto observado. Para un sistema con servidor faltan: cómo se despliega y se vuelve atrás, observabilidad (logs, métricas, alertas), gestión de incidentes y mantenimiento. Se añadirá cuando un proyecto real lo necesite; mientras tanto, si el piloto corre en un servidor, el brief debe decir cómo se despliega y quién lo vigila.
- **Prueba de las propias skills.** Las skills se han usado en un solo proyecto. Antes de darlas por estables conviene recorrer el ciclo con un proyecto ficticio pequeño, en sesiones limpias, y comparar lo que se produce con cada checklist.

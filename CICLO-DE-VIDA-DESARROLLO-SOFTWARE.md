# Ciclo de vida del desarrollo de software: guía

Describe, paso a paso, qué se decide, qué se crea y qué se revisa, y en qué punto se usa cada *reference* de cada skill. El orden y los documentos de cada skill, para los agentes, están en `AGENT-PROCESS-GUIDE.md`; este fichero es para quien desarrolla. Lo que no lleva marca es metodología general, válida para cualquier proyecto. Los ejemplos tomados de un proyecto real ([Ready Room](https://github.com/vanesascode/ready-room), una app para estudiar y preparar entrevistas) van marcados como **Ejemplo: Ready Room**. Los términos en inglés entre paréntesis son los que se usan en el sector.

## 1. La idea en 30 segundos

> "Trabajo por puertas de decisión. Primero entiendo el problema con las personas que lo viven (**Discover**) y fijo las reglas del proyecto (**constitución**). Antes de construir, acuerdo un **piloto** con una hipótesis falsable, una única métrica y un umbral (**puerta 1**). Después especifico: experiencia de usuario, arquitectura, contratos y decisiones razonadas (**Specify**, con ADR). Lo divido en historias pequeñas y verticales, ordenadas por riesgo, en sprints cortos (**Backlog**). Construyo una historia cada vez, con plan aprobado, pasos probables y calidad que no se salta (**Build**). Antes de fusionarla, la revisan dos agentes nuevos y la pruebo a mano (**Review**). Pruebo en uso real y decido **Go, Revisar o Parar** con el umbral fijado de antemano (**puerta 2**). Y replanifico con lo aprendido, comprobando que se respetó la constitución."

Cuatro ideas que sostienen todo:
1. **Decidir con datos y por escrito, antes.** Umbral y criterios se fijan antes de ver resultados.
2. **Cada afirmación lleva su origen:** `[Verificado]`, `[Supuesto]`, `[Propuesta]`, `[Doc]`. Nada se inventa.
3. **Cada decisión no obvia se razona** (alternativas, pros y contras, cuándo elegiría la otra) y la persona decide.
4. **Los controles no se saltan:** lint, tipos, pruebas y hooks mandan; si fallan, se arregla la causa.

## 2. Diagrama completo

```
 DISCOVER ─────────► ROADMAP Y CONSTITUCIÓN ─────► PILOT BRIEF ═══► [PUERTA 1] aprobar el brief
 problema, as-is,    reglas de todo el proyecto,   hipótesis falsable,       │
 reglas, alcance,    orden de funcionalidades,     alcance, límites,         ▼
 métricas con        guía raíz (CLAUDE.md)         métrica y umbral,    SPECIFY
 línea base                                        Go/Revisar/Parar     UX → BRAND → prototipo
 → DISCOVERY.md      → CONSTITUTION.md             → PILOT-BRIEF.md     arquitectura y componentes
                       ROADMAP.md                                       flujos y contratos
                                                                        stack, estados, permisos, ADR
                                                                        criterios de aceptación
                                                                        → SPEC, ARCHITECTURE, BRAND, ADR
                                                                              │
                              [4 APROBACIONES SEPARADAS: spec, arquitectura+ADR, prototipo, BRAND]
                                                                              ▼
 BACKLOG ◄────────────────────────────────────────────────────────────────────┘
 DoD, historias verticales, spikes, orden por riesgo, "qué lo hace más grande",
 capacidad, sprints, repositorio + documentos + tablero → BACKLOG.md
      │
      ▼
 BUILD (una historia cada vez) ◄──────────────────────────────────────────────────┐
 1 leer patrón y docs ─► 2 PLAN aprobado ─► 3 escribir ─► 4 errores y seguridad    │
                                                              │                    │
 8 README ◄─ 7 commits y PR ◄─ 6 informe ◄─┐                  ▼                    │
      │                                    │               5 probar                │
      │                                    │                  │                    │
      │                                    │                  ▼                    │
      │     REVIEW con review-and-qa (cada historia, antes de fusionarla)          │
      │     revisión crítica ─► revisión de código ─► arreglos ─► QA manual        │
      │     (de código: automática en casos críticos; si no, se ofrece)            │
      │                                                                            │
      ├─ quedan historias ─────────────────────────────────────────────────────────┘
      ▼
 PILOTO con run-pilot (observación; la app no se toca) ═══► [PUERTA 2] Go / Revisar / Parar
                                                         │
                                                         ▼
 REPLANIFICAR: constitución comprobada, roadmap actualizado, mejoras al proceso,
 aprendizaje técnico (after-task-learning) ──► siguiente funcionalidad (vuelve a Discover)
```

**Equivalencia con el ciclo clásico (SDLC) y con Scrum**

| Ciclo clásico | Aquí |
|---|---|
| Análisis de requisitos | Discover |
| Planificación y gestión de riesgo | Roadmap, constitución y Pilot Brief (puerta 1) |
| Diseño | Specify |
| Planificación de iteración (sprint planning) | Backlog |
| Implementación y pruebas | Build |
| Revisión y control de calidad (QA) | Review |
| Despliegue y validación | Piloto y puerta 2 |
| Mantenimiento y mejora continua | Replanificar (retrospectiva a nivel de proyecto) |

## 3. Paso a paso

Cada ficha responde: qué pregunta resuelve, qué se decide, qué se crea, qué se revisa y qué references se usan y cuándo.

### Paso 1. Discover (`discover-problem-definition`)

- **Pregunta:** ¿Qué problema real hay, para quién, cómo se trabaja hoy y qué NO vamos a construir?
- **Se decide:** el problema en una frase (sin la solución), el alcance del MVP (dentro, fuera con condición de reabrir), qué métrica indica éxito y su línea base, qué reglas y excepciones hay, qué restricciones de negocio (privacidad, normas).
- **Se crea:** `DISCOVERY.md`, con una frase-resumen al inicio: "Resuelve X; sabremos que funciona cuando la métrica pase de A a B". Marca lo que vale para todo el proyecto como `[Global]`.
- **Se revisa:** que cada respuesta salga de una persona concreta (autor y fecha) o quede como pregunta abierta; que ninguna pregunta sea de diseño técnico; que "Fuera de alcance" no esté vacío.
- **References:**
  - `stakeholder-questions.md`: **antes de preguntar.** Batería de preguntas por sección y a quién hacérselas (patrocinador, usuarios, operaciones).
  - `as-is-and-actors.md`: al mapear **cómo se trabaja hoy** (el proceso real, no el ideal) y los actores.
  - `rules-scope-metrics.md`: al definir **reglas, excepciones, alcance del MVP y métricas** con línea base (y tolerancia a falsos positivos y negativos si hay IA).
- **En una frase:** "No diseño hasta entender el problema con quien lo vive, y separo el problema de la solución que ya traen pedida."

### Paso 2. Roadmap y constitución (`plan-project-roadmap`, modo crear)

- **Pregunta:** ¿Qué reglas valen siempre y en qué orden se hace todo?
- **Se decide:** qué reglas son globales (máximo 10, cada una con **cómo se comprueba**), el orden de las funcionalidades por valor, riesgo y dependencias, dónde vive cada repo.
- **Se crea:** `CONSTITUTION.md`, `ROADMAP.md` (con un único bloque "Estado actual") y la guía raíz `CLAUDE.md` o `AGENTS.md`.
- **Se revisa:** que cada principio se pueda comprobar; que solo la siguiente funcionalidad esté detallada; que la guía enlace a los documentos sin copiarlos.
- **References:** esta skill no tiene `references/`; usa tres plantillas (`CONSTITUTION`, `ROADMAP`, `WORKSPACE-GUIDE`).
- **Cuándo:** una sola vez, tras el primer Discover. Vuelve en el último paso, en modo replanificar.
- **En una frase:** "La constitución son pocas reglas que se pueden comprobar; si no se puede comprobar, no es un principio."

### Paso 3. Pilot Brief y puerta 1 (`plan-pilot-brief`)

- **Pregunta:** ¿Qué hipótesis se valida, con qué límites y cómo se decide?
- **Se decide:** hipótesis falsable (herramienta, flujo, métrica, objetivo, plazo); alcance estrecho (solo los recortes sobre Discover); fechas de construcción y de observación **separadas**; modo de operación y límites no negociables si hay IA o datos reales (modo sombra, copiloto o autónomo; kill-switch; feedback rápido); prerrequisitos (horas comprometidas, **línea base medida**, techo de coste); **una única métrica principal con umbral numérico**; qué se hace en **Go, Revisar y Parar**.
- **Se crea:** `PILOT-BRIEF.md` de 1 o 2 páginas, con registro de decisiones.
- **Se revisa (puerta 1):** la persona que decide lo aprueba por escrito. Sin aprobación no se especifica.
- **References:** `sponsor-questions.md`, la batería de preguntas para quien firma (umbral, límites, presupuesto, fechas), porque no las inventa quien redacta.
- **Vuelve en la puerta 2** (modo cierre).
- **En una frase:** "El brief es una decisión, no un informe: fijo el umbral antes del piloto para no ajustarlo a los resultados."

### Paso 4. Specify (`specify-functional-architecture`)

- **Pregunta:** ¿Cómo debe funcionar, sin ambigüedades, para construirlo sin adivinar?
- **Entrada:** Discover y brief aprobados. **Se decide** en cinco sub-pasos, cada uno con su reference:

| Sub-paso | Qué se decide | Reference |
|---|---|---|
| 1. Experiencia de usuario (si hay interfaz) | Recorrido y momento crítico (user journey), pantallas, wireframes con estados, **BRAND** (tono y tokens, tras preguntar a la persona), prototipo clicable, prueba de usabilidad, fidelidad al diseño y responsive, Figma sí o no | `ux-flows-and-screens.md` (secciones sobre BRAND, prototipo, sección 4b de fidelidad y responsive, prueba de usabilidad, inventario de elementos) |
| 2. Estilo, patrones, componentes y propiedad del dato | Monolito o servicios; patrones y SOLID; una frase por componente (qué hace y qué NO hace); **un único dueño por dato** | `components-and-data.md` |
| 3. Flujos y contratos | Camino feliz y fallos; JSON real; idempotencia, reintentos, timeouts | `flows-and-contracts.md` |
| 4. Stack, estados, permisos, trazabilidad y decisiones | Lenguaje, almacenamiento, herramientas de calidad (2 o 3 opciones razonadas); estados y quién los cambia; permisos; auditoría; **ADR** por decisión no obvia | `stack-selection.md`, `states-permissions-patterns.md`, y `ai-model-selection.md` solo si hay modelo (precisión, velocidad, coste) |
| 5. Criterios de aceptación | Dado/Cuando/Entonces verificables, que luego serán las pruebas | (SPEC y plantillas) |

- **Se crea:** `SPEC.md` (qué hace: reglas, estados, flujos, criterios), `ARCHITECTURE.md` (cómo se conecta: componentes, datos, contratos, permisos, stack), `BRAND.md`, ADR (decisión, alternativas, consecuencias), prototipo y guía de estilo. En **modo delta**, un `DELTA.md` temporal para mejoras pequeñas.
- **Se revisa (4 aprobaciones separadas):** spec; arquitectura con cada ADR (una dependiente de medir se aprueba como "provisional"); prototipo (con sus estados vacío, error y carga); BRAND. Una no implica las otras. Versiones: se archiva la anterior con fecha (en el repo, el historial de git).
- **En una frase:** "Cada paso de cada flujo lo ejecuta un componente con nombre, cada dato tiene un único dueño y cada decisión no obvia queda en un ADR con sus alternativas."

### Paso 5. Backlog (`plan-backlog`)

- **Pregunta:** ¿En qué trozos pequeños y en qué orden se construye, y cabe en el tiempo?
- **Se decide:**
  - **Definición de hecho (DoD)** común.
  - **Historias verticales** (Como… quiero… para…), no por capas técnicas, con los criterios `A#` de la spec.
  - **Esqueleto andante** primero (stack, comprobaciones y ejecución mínimos de punta a punta).
  - **Spikes** (investigación con tiempo máximo que acaba en una decisión).
  - **Orden:** esqueleto, momento crítico, medición de la métrica principal, lo más arriesgado, lo cómodo.
  - **Qué lo hace más grande de lo que parece** (riesgos ocultos con salida recomendada).
  - **Capacidad:** horas comprometidas por días de la ventana; lo que no cabe se **recorta** (la fecha no se alarga).
  - **Sprints** con objetivo, revisión y retrospectiva.
- **Se crea:** `BACKLOG.md`; el repositorio con los documentos subidos antes de codificar (sin `archive/`: el historial de git); incidencias en el tablero. Reparto: el agente crea repo e incidencias; la persona crea proyecto e hitos y **protege la rama principal** nada más crear el repo (importante: es lo que convierte "todo por PR" de instrucción en regla del servidor). Los checks de las Actions se añaden a esa regla cuando ya han corrido una vez. En cuentas gratuitas la protección no existe en repos privados. También **permisos de Claude Code** (`settings.json`): `ask` en commit y push en el repo, `deny` de fusionar PR, forzar push y `--no-verify` en la configuración personal; la herramienta los aplica, no el agente.
- **Se revisa:** todo criterio de la spec está en alguna historia y ninguna inventa alcance; la suma cabe en la capacidad; permiso antes de crear nada en el tablero.
- **References:** esta skill no tiene `references/`; usa `BACKLOG.template.md`.
- **En una frase:** "Historias verticales ordenadas por riesgo y por el momento crítico; si no cabe, recorto alcance, no fecha."

### Paso 6. Build (`build-implementation`), una historia cada vez

Pregunta: ¿Se hizo lo especificado, sin sorpresas, y se puede demostrar?

| Paso | Qué ocurre | Qué se decide | Qué se crea o revisa | Reference |
|---|---|---|---|---|
| 1. Antes de escribir | Leer `CLAUDE.md`, copiar la implementación más parecida; los documentos ya están en el repo | Seguir el patrón existente salvo razón escrita | — | `code-and-layers.md` |
| 2. Plan (siempre, y se aprueba) | Plan corto en `PLAN-ACTUAL.md`: cabecera breve con cada ID y su sección (sin versiones largas), `1️⃣` decisiones en bloques cortos, `2️⃣` pasos pequeños con **puntos de control** y, en `3️⃣ Más información`, suposiciones y criterios, documentos de revisión y qué podría crecer. Se recuerda revisar `SPEC`, `ARCHITECTURE`, `BRAND` y `CONSTITUTION` | Alcance y decisiones con recomendación | `PLAN-ACTUAL.md` con casillas | `plan-actual.md`, `checkpoints.md`; plantilla `plan.template.md` |
| 3. Escribir | Pasos de unas 100 líneas, probables por sí solos, agrupados en **tramos del tamaño de un commit**: tras cada tramo se para y se pregunta por su commit, sin encadenarlos; código corto y simple, sin comentarios nuevos | Nombres del dominio, cada lógica en su capa | Código | `code-and-layers.md`, `clean-code-heuristics.md` (olores y heurísticas del libro *Clean Code*) |
| 4. Errores y seguridad | Validar en los bordes; timeouts; idempotencia; secretos fuera del código; permisos en el servidor | Si un fallo bloquea o solo avisa | — | `errors-and-security.md` |
| 5. Probar y validar | Un criterio de aceptación equivale a una prueba; lint, tipos y build; **los checks no se saltan** | Si una prueba antigua se pone roja: es una regla que cambió, se pregunta | Pruebas | `testing-and-validation.md`, `quality-gates.md`, y `ui-fidelity.md` si hay pantalla (medir contra el diseño, tres anchos, barras finas, fuentes) |
| 5a. Review | La historia pasa a `review-and-qa` (paso 7) y vuelve con los problemas encontrados | Qué se arregla lo decide la persona | Arreglos y comprobaciones repetidas | — |
| 6. Informe final | Solo lo comprobado, y lo que NO se pudo comprobar | Decisiones y trade-offs | Informe | `final-report.template.md` |
| 7. Cierre | Tras cada tramo, preguntar si preparar su commit; un hook de Claude Code pregunta antes de cada commit con código si existen la revisión crítica, la revisión de código y el guion de revisión manual; commit y push solo con aprobación | — | Mensajes de commit, PR | `commit-and-publish.md` |
| 8. README (al cerrar proyecto o hito) | README visual: antes y después, GIF ligero, decisiones | Estilo visual (2 o 3 direcciones) | README | `readme-showcase.md` |

**Cómo se vive una historia de principio a fin.** La columna de la derecha es un **ejemplo: Ready Room** (SP1, el spike del editor); lo demás es el método general.

| Momento | Qué ocurre | Quién decide | Ejemplo: Ready Room (SP1) |
|---|---|---|---|
| Arranque | No se construye nada hasta que la persona lo pide expresamente | La persona | "Vamos al spike 1" |
| Antes del plan | El agente cuenta cómo lo va a hacer y dónde (qué se prueba, con qué herramientas, en qué carpeta) | La persona valida el enfoque | Prueba de ida y vuelta en `spikes/sp1-editor/`, no en el código de la app |
| Estado limpio | Lo pendiente se commitea antes, con permiso, para que la rama nueva no arrastre cambios ajenos | La persona | Commit del backlog antes de crear `spike/sp1` |
| Plan por escrito | `PLAN-ACTUAL.md`: pasos pequeños, **puntos de control**, decisiones y suposiciones que son de la persona; después criterios y cómo se comprueba cada uno, documentos de revisión, qué podría crecer, tiempo máximo | La persona aprueba el plan (pasa a "aprobado" con fecha) | 6 pasos, límite de 2 h |
| Permisos por acción | Cada acción con efecto fuera de los ficheros del plan se pregunta: instalar paquetes de internet, crear rama, commit, push, PR. La aprobación vale solo para esa acción | La persona | "Lo permito" a `npm install` |
| Avance por pasos | Tras cada paso con punto de control el agente **para y avisa**: qué hizo, qué debería ver la persona y qué prueba. Sigue solo cuando ella responde "bien" o dice qué falla | La persona, con su criterio | Paso 1: el guion de ejemplo; la persona confirma que se parece a uno real |
| Casillas | `[x]` solo con la prueba pasada o el "bien" de la persona; nada se marca por adelantado | El agente lo marca, la persona lo valida | `PLAN-ACTUAL.md` |
| Revisión | Revisión crítica contestada con evidencia por un agente juez nuevo (LLM-as-judge) y, en casos críticos, revisión de código (sobre el diff completo de la historia; su informe se guarda en `review/<historia>-revision-codigo.md` y los hallazgos quedan para la persona); después el guion de QA manual | La persona decide qué se arregla | `review-and-qa` |
| Antes del commit | El agente enseña los mensajes de commit y la descripción de la PR y **avisa antes** de hacer commit y push; comprueba que no quedan marcadores `REVIEW CLAUDE` ni ficheros sensibles | La persona aprueba cada commit y cada push | Aprobación expresa por publicación |
| Publicación | Antes del push se comprueba el estado de la PR de la rama (si está fusionada, rama nueva) y si la rama destino ha avanzado, y se avisa de qué otras PR abiertas quedarán «out-of-date» y en qué orden fusionarlas; push a una rama de trabajo, nunca a `main`, y **PR** con la descripción aprobada, que se lee de nuevo para confirmar su estado | El agente publica | `spike/sp1` y su PR |
| Estado | Al cerrar la historia, la PR lleva `Closes #N` (al fusionarla se cierra la incidencia y el tablero la mueve a "Hecho") y se actualiza el "Estado actual" del roadmap, en la misma PR; una GitHub Action falla la PR que cierra una historia o cambia el backlog sin tocar el roadmap | El agente; la Action lo comprueba | Roadmap al día en cada hito |
| Fusión | **La persona revisa la PR y la fusiona**; el agente nunca fusiona | La persona | Revisión en GitHub |
| Cierre | Informe final con lo comprobado y lo que no; el plan queda con todas las casillas | La persona repasa | Nota de decisión y ADR-002 confirmado o cambiado |

La idea de fondo: el agente propone y ejecuta, la persona decide en cada punto donde algo se vuelve difícil de deshacer (plan, instalación, commit, push, fusión).

- **En una frase:** "Construyo una historia cada vez, con el plan aprobado y en pasos que se pueden probar; nada se da por hecho sin comprobarlo."

### Paso 7. Review (`review-and-qa`), en cada historia

- **Pregunta:** ¿Funciona de verdad, o solo lo dice quien lo construyó?
- **Cuándo:** con las pruebas y los controles en verde, antes del último commit de la historia y de fusionar su PR. Después se sigue con la historia siguiente; el piloto empieza cuando están todas.

| Revisión | Qué ocurre | Quién | Qué se crea | Reference |
|---|---|---|---|---|
| Crítica | Siete preguntas con evidencia: patrones, alcance, alternativas descartadas, casos límite con salida real, simplicidad, seguridad y errores, dónde falla y qué suposiciones oculta | Un agente juez nuevo | `review/<historia>-revision-critica.md` | `critical-review.md` |
| De código | Solo hallazgos que introduce el diff, verificados, entre 6 y 8 como máximo y con gravedad real; deja comentarios `REVIEW CLAUDE` y un informe visual con cómo probar cada uno | Otro agente nuevo, que no ve las conclusiones de quien construyó | `review/<historia>-revision-codigo.md` | `launch-code-review.md` (quien la encarga), `code-review.md` (quien revisa) |
| Manual (QA) | Guion para probar lo que los tests no ven | La persona, que anota "bien" o qué falla | `review/<historia>-revision-manual.md` | `manual-review.md` |

- **Se decide:** qué se arregla y qué se descarta; lo decide la persona, y los arreglos los hace Build.
- **También suelta:** la revisión de código se puede pedir para cualquier commit, rama o PR, sin las otras dos.
- **En una frase:** "No acepto un 'ya funciona': pido evidencia, casos límite con salida real y una revisión de código de un revisor con contexto limpio."

### Paso 8. Piloto (observación)

- **Qué es:** se usa la herramienta en condiciones reales durante el plazo fijado; la ventana de construcción ha terminado y no se toca.
- **Se decide:** nada nuevo; se mide con el protocolo fijado. Si salta el kill-switch, se pausa.
- **Se comprueba antes de arrancar:** línea base medida, la métrica se registra de punta a punta, kill-switch, cauce de feedback, techo de coste y, si hay IA, el conjunto de evaluación ejecutado.
- **Se crea:** `PILOT-LOG.md`: comprobación de arranque, una fila por día (uso, métrica, incidencias, feedback, coste) y el paquete de datos para la puerta 2, sin conclusión.
- **Skill:** `run-pilot`. **References:** `ai-evaluation.md` (si hay IA: cómo se construye y ejecuta el conjunto de evaluación cerrado).
- **En una frase:** "Durante el piloto no toco la herramienta ni el umbral: registro cada día lo fijado y llevo a la decisión datos, no conclusiones." 

### Paso 9. Puerta 2 (`plan-pilot-brief`, modo cierre)

- **Se decide:** **Go** (pasa a producción o se amplía), **Revisar** (señal sin umbral: un único cambio concreto y repetir pronto), **Parar** (se documenta y se vuelve a lo anterior).
- **Se revisa:** hipótesis, umbral y conjunto de evaluación **como se fijaron**, sin retocarlos; si el kill-switch saltó, se dice primero.
- **Se crea:** registro de decisión en la sección 9 de `PILOT-BRIEF.md`.

### Paso 10. Replanificar y aprender (`plan-project-roadmap` modo replanificar, `after-task-learning`)

- **Se decide:** el orden de las siguientes funcionalidades; qué mejoras al proceso se aprueban (no se cambian las skills en silencio).
- **Cómo se cambian las skills:** cada mejora aprobada se aplica con `maintain-skills`: la regla en una frase con su motivo, un único sitio (principio común, paso, reference, plantilla, preferencia del proyecto o hook), búsqueda de copias antes de escribir, propuesta a la persona, comprobaciones de coherencia con su salida real y PR. Si cambia la metodología, se actualiza también esta guía. Cada cierto tiempo, una auditoría completa.
- **Se crea:** `ROADMAP.md` actualizado, informe de constitución (una fila por principio, con evidencia), y, si se quiere, un documento de aprendizaje técnico (`after-task-learning`: solución, patrones, alternativas y principios revisados).
- **En una frase:** "Cierro el ciclo con la constitución comprobada y mejoras concretas al proceso, con el dato que las motiva."

## 4. Mapa de references: dónde usar cada una

| Skill | Reference | Cuándo | Qué responde |
|---|---|---|---|
| discover | `stakeholder-questions.md` | Antes de preguntar | Qué preguntar y a quién |
| discover | `as-is-and-actors.md` | Al mapear el proceso | Cómo se trabaja de verdad hoy |
| discover | `rules-scope-metrics.md` | Reglas, alcance, métricas | Qué entra, qué no y cómo medir |
| plan-pilot-brief | `sponsor-questions.md` | Al redactar el brief | Qué debe decidir quien firma |
| specify | `ux-flows-and-screens.md` | Si hay interfaz | Recorrido, BRAND, prototipo, usabilidad, fidelidad |
| specify | `components-and-data.md` | Componentes y datos | Quién hace qué y quién es dueño del dato |
| specify | `flows-and-contracts.md` | Flujos y contratos | Pasos, fallos, JSON, idempotencia |
| specify | `stack-selection.md` | Proyecto nuevo | Qué stack y por qué (con ADR) |
| specify | `states-permissions-patterns.md` | Ciclo de vida y permisos | Estados, roles, auditoría, patrones, decisiones |
| specify | `ai-model-selection.md` | Solo si hay un modelo | Precisión, velocidad y coste |
| build | `code-and-layers.md` | Antes de escribir | Patrón existente, capas, cambios pequeños |
| build | `clean-code-heuristics.md` | Al escribir y al repasar el diff | Olores y heurísticas |
| build | `errors-and-security.md` | Validaciones, integraciones, permisos | Errores, seguridad, trazabilidad |
| build | `testing-and-validation.md` | Antes de dar por terminado | Qué probar y cómo validar contra la spec |
| build | `quality-gates.md` | Cuando un check falla | Qué no se hace nunca y qué se hace |
| build | `ui-fidelity.md` | Si hay pantalla | Fidelidad al diseño, responsive, fuentes |
| build | `plan-actual.md` | Al escribir el plan y al cerrarlo | Qué lleva `PLAN-ACTUAL.md`, cómo se presenta y qué hacer con él al cerrar |
| build | `checkpoints.md` | Al escribir el plan y en cada paso visible | Cómo prueba la persona cada paso mientras se construye |
| build | `commit-and-publish.md` | Al final | Mensajes de commit, PR y publicación |
| build | `hooks.md` | Al montar el esqueleto y cuando una regla se incumple | Qué reglas se automatizan con hooks y cuáles se dejan al criterio |
| build | `readme-showcase.md` | Al cerrar un hito | README visual |
| run-pilot | `ai-evaluation.md` | Si hay IA: al elegir modelo, al cambiar prompt o modelo y al arrancar y cerrar el piloto | Cómo se construye y ejecuta el conjunto de evaluación cerrado |
| maintain-skills | `placement.md` | Al pedir un cambio a una skill | Dónde va cada regla y los límites de tamaño |
| maintain-skills | `coherence-checks.md` | Tras cada cambio a las skills y en la auditoría | Comandos de coherencia: rotas, huérfanos, tamaños, términos, contradicciones, ciclo |
| plan-backlog | `repo-and-board.md` | Al crear repositorio, subir documentos y crear el tablero | Reparto agente y persona, y orden; `docs/HORAS.md` y `scripts/hours.mjs` para medir las horas reales |
| specify | `spec-versioning.md` | Antes de modificar un documento aprobado | Cómo se conserva la versión anterior |
| specify | `delta-mode.md` | Mejora acotada sobre algo ya especificado | Pasos del delta de una página y qué hacer al fusionar |
| review-and-qa | `critical-review.md` | Tras los tests, al terminar la historia | Preguntas con evidencia (agente juez) y regla de 3 minutos |
| review-and-qa | `launch-code-review.md` | Al encargar la revisión de código | Qué se le da al revisor, qué no puede abrir y qué se hace con su informe |
| review-and-qa | `code-review.md` | Al revisar un diff | Reglas y proceso de quien revisa |
| review-and-qa | `analysis-checklist.md`, `scope-and-quality-bar.md`, `comment-format.md` | Durante la revisión de código | Qué buscar, qué reportar, formato |
| review-and-qa | `manual-review.md` | Al cerrar la historia | Guion de QA de la persona y su archivo |

## 5. Conceptos clave

| Concepto | En una frase |
|---|---|
| Puerta de decisión (gate) | Punto donde una persona decide por escrito si se sigue (aprobar el brief, decidir tras el piloto, aprobar la spec) |
| Hipótesis falsable | "Si [herramienta] en [flujo], [métrica] pasa de A a B en [plazo]", y se dice cuándo sería falsa |
| Línea base | La medida de cómo está hoy, tomada antes; sin ella no hay Go/No-Go |
| Kill-switch | El umbral de error grave que apaga el piloto antes de su fecha |
| Momento crítico (user journey) | Donde la prisa, el error o el coste son mayores; todo el diseño se optimiza para él |
| Esqueleto andante (walking skeleton) | Lo mínimo de punta a punta primero, para descubrir pronto que algo no encaja |
| Spike | Investigación con tiempo máximo que termina en una decisión, no en código |
| Historia vertical | Entrega algo que se ve o se prueba de punta a punta, no una capa técnica |
| Definición de hecho (DoD) | Lista común que toda historia cumple para darse por cerrada |
| ADR | Registro de una decisión: contexto, alternativas, elección y consecuencias |
| Un único dueño por dato | Una sola pieza escribe cada dato; las demás lo leen |
| Idempotencia | Repetir una operación no duplica sus efectos |
| Calidad que no se salta (quality gates) | Lint, tipos y pruebas mandan; no se apagan ni se debilitan |
| Revisión crítica por agente juez | Las 7 preguntas las contesta un agente nuevo, con contexto limpio y distinto de quien construyó: recibe el diff, los criterios y el plan, ejecuta él los tests y no arregla nada; quien construyó no edita sus respuestas. Los problemas que encuentra van en la pregunta donde aparecen, con cómo verlos fallar |
| Revisión de código cruzada | Un revisor con contexto limpio y solo el diff, cuyo único papel es criticar. Como tiene acceso al repo, se le prohíbe abrir las conclusiones de quien construyó, se le pide la lista de ficheros que abrió y se descarta la revisión si abrió alguno; en riesgo alto, trabaja en una copia aislada donde esos ficheros no existen |
| Modo delta | Para una mejora pequeña, un fichero con solo lo que cambia, aprobado antes de programar |
| Hook | Regla mecánica que ejecuta el sistema (no el agente) y puede bloquear: de git (al hacer commit) o de Claude Code (antes o después de una herramienta) |
| Decisiones acompañadas | Las decisiones que son de la persona se explican en llano, de una en una: qué se decide, opciones con su coste, recomendación y pregunta cerrada; si surge una duda se contesta y se repregunta, y si un dato desmiente algo dicho antes se corrige y se vuelve a elegir |
| Estado del proceso | Cada dato de estado vive en un solo sitio: el de cada historia, en el tablero (la PR lleva `Closes #N`); el del proyecto, en unas pocas líneas del roadmap que se actualizan al cerrar un hito. Una GitHub Action hace fallar la PR que cierra una historia o cambia el backlog sin tocar el roadmap, y el estado no depende de acordarse. Un documento de estado es una pista, no la verdad: antes de informar de qué sigue se comprueba el tablero y el remoto |
| Rama principal protegida | Regla del servidor (PR obligatoria, checks obligatorios, sin excepción para administradores) que se activa al crear el repo; a diferencia de una instrucción a un agente, no se puede saltar. Los checks se añaden cuando ya han corrido una vez |
| Preguntas antes del commit | Hook de Claude Code que, antes de un `git commit` con cambios de código, pregunta si se hizo la revisión crítica y, ya hecha, si se hace la revisión de código y si existe el guion de revisión manual. Pregunta, no bloquea, y convive con construir por tramos: el agente para tras cada tramo del tamaño de un commit y espera la respuesta |
| Permisos de Claude Code | Fichero `settings.json` con reglas `ask` (preguntar siempre) y `deny` (nunca) que aplica la herramienta antes de ejecutar; convierte "no hagas commit sin permiso" de instrucción en control. En el repo (commit y push) y en la configuración personal (fusionar, forzar, saltar hooks) |
| Mantenimiento de las skills | Cada regla en un solo sitio, buscada antes de escribirla y comprobada con chequeos de coherencia (los mecánicos, en un hook de commit que bloquea); así el proceso no se degrada a base de parches |
| Fechas fijas, alcance variable | Si no cabe, se recorta alcance; la fecha no se alarga |
| Una sola métrica principal | Si hay varias y apuntan a lados distintos, no se sabe cuál manda; una decide el Go y las demás son secundarias |
| Orden por riesgo | Lo que puede romper el plan o es más desconocido se hace antes, cuando descubrir el problema sale barato |
| "Qué lo hace más grande de lo que parece" | Lista, antes de estimar, de lo que no se ve en la historia pero cuesta tiempo (casos límite, integraciones frágiles, datos, rendimiento), con una salida para cada cosa: aceptar, recortar, aplazar o investigar |
| Capacidad | Las horas realmente disponibles (días de la ventana por horas comprometidas al día) frente a la suma de estimaciones |
| Review y revisión de código | Review es la fase en la que se juzga cada historia (`review-and-qa`): revisión crítica, revisión de código y QA manual. La revisión de código es la parte en la que un agente de contexto limpio lee el diff y deja comentarios numerados. Es automática en casos críticos (seguridad, datos, llamadas externas, IA o diff de unas 200 líneas o más); en el resto se ofrece, y se puede pedir aparte en cualquier momento |

## 6. Preguntas frecuentes sobre el proceso

- **¿Por dónde empiezas un proyecto nuevo?** Por el problema, hablando con quien lo vive, y por una frase que diga qué problema se resuelve y cómo sabremos que funcionó.
- **¿Cómo decides qué construir primero?** El esqueleto andante, luego el momento crítico y la medición de la métrica principal, después lo más arriesgado, al final lo cómodo.
- **¿Cómo evitas el sobrealcance?** El piloto es estrecho (un flujo), hay una única métrica y lo que no cabe se recorta, con su condición para reabrirlo.
- **¿Cómo sabes que algo está bien hecho?** Cada criterio de aceptación es una prueba; los checks no se saltan; reviso con evidencia (casos límite con salida real) y con una revisión de código; y la persona lo prueba a mano.
- **¿Cómo tomas decisiones técnicas?** Con 2 o 3 opciones, pros y contras, mi recomendación, cuándo elegiría la otra, y se registra en un ADR; si depende de medir, se acepta como provisional.
- **¿Cómo gestionas el riesgo?** Kill-switch y límites fijados antes, spikes para lo desconocido, lista de "qué lo hace más grande" y margen en la capacidad.
- **¿Cómo trabajas con IA?** Modo copiloto (la IA propone y una persona decide; *ejemplo: Ready Room: no escribe sobre el guion*), cada hallazgo cita una fuente verificada, filtro de datos sensibles, tope de coste y un interruptor para apagarla; la calidad se mide aparte con un conjunto de evaluación cerrado.
- **¿Qué haces cuando algo falla?** Leo el error y arreglo la causa; no silencio el check. Si creo que el check se equivoca, paro y lo digo con la regla, la línea y mi propuesta.
- **¿Cómo cierras un ciclo?** Decido Go, Revisar o Parar con el umbral fijado antes, compruebo la constitución con evidencia y propongo mejoras concretas al proceso.

### Dónde usar hooks y dónde basta una skill

Una **skill** guía el criterio y puede olvidarse; un **hook** es una regla mecánica que ejecuta el sistema y bloquea. Se automatiza solo lo que se puede comprobar con un comando y no admite excepciones silenciosas.

| Regla | Hook | Cuándo se crea |
|---|---|---|
| No subir ficheros sensibles: datos personales, secretos, configuración y lo que la constitución marque como no versionable (*ejemplo: Ready Room: guion, CV, oferta y lista de términos sensibles*) | `pre-commit` de git | Esqueleto andante (*ejemplo: Ready Room: H1*) |
| No hacer commit con marcadores `REVIEW CLAUDE` | `pre-commit` de git | Esqueleto andante |
| Lint, tipos y pruebas deben pasar | `pre-commit` de git | Esqueleto andante |
| Commit y push solo con aprobación; no debilitar checks; no escribir código antes de la orden; formato tras editar | Claude Code | Cuando la persona los pida |

Lo de criterio (¿buena decisión de diseño?, ¿bien explicado?) se queda en las skills. Detalle en `build-implementation/references/hooks.md`.

## 7. Qué metodología se usa (conclusión)

**Respuesta corta:** una **híbrida**: desarrollo guiado por especificación (*spec-driven development*) como columna vertebral, con puertas de decisión (*stage-gate*) por encima y entrega ágil por debajo. Ninguna de las tres basta por sí sola para describirla.

| Qué haces | Metodología a la que corresponde | Dónde se ve |
|---|---|---|
| La spec y la arquitectura se escriben y aprueban antes de programar; los criterios `A#` (Dado/Cuando/Entonces) se convierten en pruebas; el código se valida contra la spec | **Spec-driven development** (con sabor a BDD por los criterios) | Specify, Build pasos 5 y 6 |
| Puertas con aprobación escrita (brief, spec, arquitectura, prototipo, resultado del piloto) y salida Go/Revisar/Parar | **Stage-gate**, y piloto con hipótesis falsable (*lean/validated learning*) | Pilot Brief, puerta 2 |
| Historias verticales, backlog, sprints cortos, DoD, capacidad, retrospectiva, esqueleto andante, spikes | **Scrum ligero** con prácticas de **XP** (pasos pequeños, diseño simple, código limpio, pruebas) | Backlog, Build |
| Ordenar por riesgo, spikes y lista de "qué lo hace más grande" | **Desarrollo guiado por riesgo** | Backlog |
| Decisiones registradas con alternativas y consecuencias | **ADR** (decisiones de arquitectura documentadas) | Specify |
| Documentos en el repo, versionados con git, que mandan sobre el código | **Docs-as-code** | Backlog (repo), CLAUDE.md |
| Recorrido del usuario, prototipo y prueba de usabilidad antes de construir | **Diseño centrado en el usuario** | Specify, paso 1 |
| La IA propone, tú apruebas; plan aprobado, revisión crítica con evidencia, revisión de código de un revisor limpio | **Ingeniería asistida por IA con humano en el circuito** (*human-in-the-loop*) | Build y Review |

**Por qué no es solo una de ellas**
- **No es cascada (*waterfall*)** aunque haya mucha especificación previa: el ciclo se repite por funcionalidad, se entrega en trozos verticales y la replanificación cambia el orden con lo aprendido.
- **No es ágil puro:** el manifiesto ágil prioriza software funcionando sobre documentación extensa; aquí la spec y las puertas pesan mucho, porque un agente de IA necesita contexto escrito sin ambigüedad para construir bien. Es una elección razonada, no un olvido.
- **No es TDD estricto:** los criterios de aceptación se convierten en pruebas, pero la regla no obliga a escribir cada prueba antes del código. Por eso aquí se habla de "pruebas derivadas de criterios de aceptación" y no de "TDD".

**Qué la distingue de lo habitual:** lo más habitual es *spec-driven* con una sola puerta de entrada (escribir la spec y construir). Este proceso añade validar **antes** de especificar (piloto con umbral fijado de antemano) y decidir **después** (Go/Revisar/Parar), y comprueba con evidencia que lo construido cumple. Eso lo acerca más a un ciclo de **descubrimiento y entrega continua** (*dual-track*) que a un proceso de especificación puro.

**En una frase**
> "Trabajo con desarrollo guiado por especificación, con puertas de decisión para validar la hipótesis antes y después de construir, y entrega en historias verticales con prácticas de Scrum ligero y XP. Como construyo con un agente de IA, la especificación y la revisión con evidencia son lo que me da el control."

**Cuándo es obligatoria la revisión de código** (paso 7, Review): si la historia toca seguridad o privacidad, escritura o persistencia de datos, llamadas externas o IA, o si el diff pasa de unas 200 líneas. En el resto se ofrece. El límite de 200 líneas es orientativo y se puede ajustar. En un tramo crítico, la revisión de código se propone antes del commit de ese tramo, no al final.

## 8. Conceptos

Cada vez que se explique un concepto nuevo con una frase así, se añade aquí.

| Concepto | Frase |
|---|---|
| Esqueleto andante | "Antes de construir funcionalidades, monto lo mínimo que atraviesa todo el sistema de punta a punta, para comprobar pronto que las piezas encajan y que las comprobaciones funcionan." |
| Spike | "Cuando hay una duda técnica que puede cambiar el plan, hago una investigación con tiempo máximo que termina en una decisión, no en código." |
| Una sola métrica principal | "Una sola métrica, con umbral fijado antes, decide el Go; así la decisión es una comparación y no una discusión. Las demás se miran, pero no deciden." |
| Historias verticales | "Corto el trabajo en historias que atraviesan pantalla, lógica y datos y que se pueden ver y probar, no en capas técnicas que no se pueden probar hasta el final." |
| Orden por riesgo | "Hago antes lo que puede romper el plan o lo que menos conozco, porque cambiar de rumbo pronto sale barato." |
| Qué lo hace más grande de lo que parece | "Antes de estimar, busco lo que no se ve en una historia pero cuesta tiempo, y para cada cosa decido si la acepto, la recorto, la aplazo o la investigo." |
| Capacidad | "Comparo las horas realmente disponibles con la suma de estimaciones; si no cabe, recorto alcance, no alargo la fecha." |
| Revisión de código | "Cuando algo es crítico, un revisor con contexto limpio, que solo ve el diff y los criterios, pasa la revisión de código, y yo no arreglo nada hasta que lo revisa la persona." |
| Lógica separada del diseño | "Mantengo la lógica y sus pruebas independientes del diseño, para poder cambiar de tema o ofrecer varios sin reescribir nada; si un detalle estético obliga a acoplarse, sacrifico el detalle." |
| Documento de revisión al día | "Un documento de revisión describe el estado actual, no la historia: si algo se arregla, deja de figurar como fallo y queda como resuelto." |
| PR desactualizada (*out-of-date*) | "Con varias PR abiertas aviso del orden de fusión y de cuáles quedarán por detrás de la rama principal: no es un conflicto, se arregla trayendo la rama destino, nunca reescribiendo la historia." |
| Hooks | "Lo que requiere criterio lo guían las skills; lo que se puede comprobar con un comando y no admite excepciones lo automatizo con hooks, para que no dependa de que alguien se acuerde." |
| Metodología | "Trabajo con desarrollo guiado por especificación, con puertas de decisión para validar la hipótesis antes y después de construir, y entrega en historias verticales con prácticas de Scrum ligero y XP." |
| XP | "De Extreme Programming tomo las prácticas de ingeniería: pasos pequeños, diseño simple, código limpio y pruebas ligadas a criterios." |
| Scrum | "De Scrum tomo el ritmo y la transparencia: backlog priorizado, sprints cortos con objetivo, definición de hecho común, capacidad real y retrospectiva; y lo adapto al tamaño del equipo, ligero si somos pocos." |
| Spec-driven development | "Del desarrollo guiado por especificación tomo la idea de que la spec manda: se escribe y se aprueba antes de programar, cada criterio de aceptación se convierte en una prueba y el código se valida contra ella." |
| Desarrollo agéntico (con IA) | "Del desarrollo con agentes tomo el control humano sobre lo que hace la IA: contexto escrito sin ambigüedad, plan aprobado antes de escribir, pasos pequeños, revisión con evidencia, revisión de código con contexto limpio y las reglas críticas automatizadas con hooks." |
| Stage-gate y piloto (Lean) | "Del enfoque por puertas y del aprendizaje validado de Lean tomo decidir con datos: hipótesis falsable, una métrica con umbral fijado antes y una decisión Go, Revisar o Parar con evidencia." |
| Domain-Driven Design (DDD) | "De DDD tomo siempre el lenguaje común: un nombre por concepto, igual en negocio, código e interfaz; y cuando el dominio es complejo, sus contextos delimitados y agregados. En un dominio simple me quedo con el lenguaje común, para no pagar una complejidad que no necesito." |
| Clean Architecture | "De Clean Architecture tomo que las reglas de negocio no dependan de los detalles (base de datos, framework, proveedores externos), que se aíslan detrás de interfaces. La aplico completa cuando el sistema es grande o va a vivir mucho; en uno pequeño me quedo con la separación de responsabilidades." |
| Principios SOLID y patrones de capas | "De SOLID y de las arquitecturas por capas tomo que cada componente tenga una sola responsabilidad que se explica en una frase, que dependa de abstracciones y que el acceso a datos y a sistemas externos pase por un solo sitio." |
| Docs-as-code y ADR | "De documentación como código y de los ADR tomo que los documentos viven en el repo, versionados con git, y que cada decisión no obvia queda registrada con sus alternativas y consecuencias." |
| Diseño centrado en el usuario | "Del diseño centrado en el usuario tomo validar antes de construir: recorrido del momento crítico, prototipo clicable y prueba de usabilidad." |
| Desarrollo guiado por riesgo | "Del desarrollo guiado por riesgo tomo atacar primero lo desconocido, con spikes y una lista de qué podría hacer la historia más grande." |
| Control humano en cada historia | "Construyo cada historia con un plan aprobado, pasos pequeños con puntos de control en los que la persona valida, avisos antes de commit y push, y todo lo que entra al repositorio pasa por una PR que ella revisa y fusiona." |
| Piloto | "Durante el piloto no toco la herramienta ni el umbral: registro cada día lo fijado y llevo a la decisión datos, no conclusiones." |
| Mantenimiento del proceso | "Trato mis propias reglas de trabajo como código: cada cambio va a un único sitio, se comprueba la coherencia con comandos y entra por una PR que reviso." |
| Estado del proceso | "No dejo que el estado del proyecto dependa de la memoria: cada hito actualiza el roadmap en la misma PR, y una comprobación automática en GitHub lo exige." |
| Estado: pista, no verdad | "Un documento de estado es una pista, no la verdad: antes de informar compruebo el tablero y el remoto, porque la fusión de una PR no actualiza el roadmap sola." |
| Decisiones acompañadas | "Las decisiones que son del negocio no las tomo yo: las explico en llano, una a una, con opciones, coste y recomendación, y registro lo elegido con su fecha; si encuentro un dato que contradice lo que dije, lo corrijo antes de que decida." |

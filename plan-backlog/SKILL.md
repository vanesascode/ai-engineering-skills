---
name: plan-backlog
description: Backlog. Entre Specify y Build. Divide la funcionalidad especificada en historias verticales con criterios de la spec, ordenadas por riesgo y momento crítico, con capacidad y sprints cortos; con permiso, crea repositorio, documentos e incidencias en el tablero. Cargar cuando existan SPEC.md y ARCHITECTURE.md, o cuando pidan "historias", "backlog" o "sprints". No diseña ni programa.
---

# Backlog — partir el MVP en historias pequeñas y ordenadas

**Objetivo:** que Build reciba trozos pequeños, verificables y ordenados por riesgo, y que se sepa en todo momento qué falta para llegar a la fecha del piloto.
**Entrada:** `SPEC.md` y `ARCHITECTURE.md` (para sus criterios de aceptación, componentes y stack) y `PILOT-BRIEF.md` aprobado (ventana de construcción, horas comprometidas, alcance). Si falta alguno, para y dilo.
**Salida:** `BACKLOG.md`, copiado de `assets/BACKLOG.template.md`, y, si se acepta, las historias creadas en el tablero.
**No hace:** diseño ni código. Una historia no decide cómo se construye; eso está en la spec.

## Principios

Aplica los **principios comunes** de `../AGENT-PROCESS-GUIDE.md` (en la raíz de las skills: no inventar, contexto primero, etiquetas de origen, cuestionar, alcance, decisiones con recomendación y alternativas, validar antes de terminar). En esta fase, además:

- **No inventes alcance.** Todas las historias salen de `SPEC.md` y del alcance del brief; `[Verificado]` aquí es un criterio de la spec.
- **Usa el glosario de Discover** en los nombres de historias y actores.
- **Fechas fijas, alcance variable.** La ventana de construcción del brief no se amplía: si no cabe, se recorta y el recorte va al roadmap.

## Pasos

1. **Definición de hecho (DoD).** Una lista corta, común a todas las historias: criterios de la historia cumplidos y con prueba; lint, tests y build pasan; diff solo de lo necesario; cumple `CONSTITUTION.md`; documentación afectada actualizada (la spec viva refleja el cambio). Parte del checklist de `build-implementation`.
2. **Cortes verticales.** Cada historia entrega algo que la persona usuaria puede ver o probar de punta a punta (pantalla, lógica y datos), no una capa técnica. Formato: "Como [actor] quiero [acción] para [beneficio]". Sus criterios de aceptación son los `A1, A2…` de la spec, en Dado/Cuando/Entonces. Dos casos especiales:
   - **Esqueleto andante** (solo proyecto nuevo): la primera historia monta lo mínimo de punta a punta (stack, lint, pruebas, ejecución) con una pantalla vacía. Evita descubrir tarde que nada encaja.
   - **Spike:** una historia de investigación con tiempo máximo y una pregunta concreta, para dudas técnicas que bloquean estimar. Termina con una decisión (ADR), no con código.
3. **Orden.** Primero el esqueleto, después el **momento crítico** del recorrido (spec sección 9) y la instrumentación necesaria para medir la métrica principal del brief (sin ella no hay puerta 2), después lo más arriesgado o desconocido, y al final lo cómodo. Marca dependencias entre historias.
4. **Qué podría hacerlo más grande de lo que parece.** Antes de estimar, revisa cada historia y la spec y lista las complicaciones ocultas, riesgos y trabajo extra que a simple vista no se ven: integraciones frágiles, datos sucios o sin migrar, casos límite caros (duplicados, cambios tras aceptar, un sistema caído), permisos, rendimiento, dependencias de terceros. Para cada una propone una salida con tu recomendación: aceptarla, recortarla del alcance, aplazarla o investigarla con un spike. Esto acota el alcance y recalcula el esfuerzo **antes** de escribir código.
5. **Tamaño y capacidad.** Una historia debe caber en uno o dos días de trabajo de quien construye; si no, se divide. Cada historia se lista además en **pasos de implementación** (de 2 a 5), cada uno pequeño (orientativamente unas 100 líneas de cambio, flexible según el paso) y **probable por sí solo**. La historia entera debe poder revisarse en un solo PR de unas 300-400 líneas o menos; si la estimación se pasa, divide la historia; Build trabaja y prueba paso a paso, porque el código que genera un agente en bloques grandes es muy difícil de depurar. Si no sabes cómo dividir una historia, pídele al agente una propuesta de pasos y revísala con la persona. Estimación relativa opcional (puntos o tallas). Compara la suma con la capacidad real: días de la ventana de construcción por las horas comprometidas del brief. Si no cabe, recorta por prioridad y anota lo recortado en la sección "Cortes" y en `ROADMAP.md`; no alargues el piloto.
6. **Sprints (Scrum ligero).** Reparte las historias en sprints dentro de la ventana de construcción (una semana por defecto). Cada sprint: objetivo en una frase, historias, y al cierre una **revisión** (demo contra los criterios de aceptación, apoyada en los guiones de revisión manual `review/<historia>-revision-manual.md` que prepara `build-implementation`) y una **retrospectiva** de 3 líneas (qué funcionó, qué no, qué cambiar). Las retrospectivas alimentan `plan-project-roadmap` en modo replanificar. Con una persona sola, no hay reuniones: son notas fechadas. Si el equipo es de tres o más, pregunta si quiere roles y ceremonias de Scrum completas.
7. **Repositorio y tablero (con permiso).** Pregunta si usa un tablero y, si el repositorio aún no existe, dónde va (cuenta u organización, privado o público). No lo asumas. Resumen: la persona conecta la herramienta (tú la guías); tú creas el repositorio, **subes los documentos antes de escribir código** (con `docs/HORAS.md` y `scripts/hours.mjs`, que miden las horas reales: → `references/repo-and-board.md`) (sin `archive/`, sin secretos ni datos internos; desde ese momento los documentos vivos son los del repo) y creas las incidencias; la persona crea el proyecto y los hitos, que tú asignas y compruebas; le recomiendas, como cosa importante y desde el momento de crear el repo, proteger la rama principal (PR obligatoria, sin excepciones ni para ella), y más tarde, cuando las Actions hayan corrido una vez, añadir sus checks como obligatorios; y dejar en el repo y en su configuración personal los permisos de Claude Code que obligan a preguntar antes de commit y push y prohíben fusionar y forzar (`assets/claude-settings.json.template`). Antes de crear nada, enseña la lista exacta y una incidencia de muestra y pide permiso. Si hay tablero, es la fuente de verdad del estado. → Lee `references/repo-and-board.md`.
8. **Entrega a Build.** Build toma **una historia cada vez**, por ID. Al cerrarla, la PR lleva `Closes #N` (el tablero mueve la historia al fusionarse; sin tablero, se actualiza su estado en `BACKLOG.md`) y se actualiza el "Estado actual" de `ROADMAP.md` (principio "Estado del proceso" de la guía).

## Salida

Copia `assets/BACKLOG.template.md` a `docs/<feature>/BACKLOG.md` (o donde indique el usuario) y rellénala. **Siguiente paso:** `build-implementation`, con la primera historia.

## Antes de terminar

- [ ] El repositorio tiene `docs/HORAS.md` y `scripts/hours.mjs` (con su prueba) para medir las horas reales.
- [ ] El repositorio tiene la Action de estado del proceso (`assets/estado-del-proceso.yml.template`) y, tras su primera ejecución, es una comprobación obligatoria de la rama principal.
- [ ] La rama principal está protegida desde que se creó el repo (valores en `references/repo-and-board.md`), o consta como riesgo aceptado por el plan de la cuenta.
- [ ] Los permisos de Claude Code están puestos: `.claude/settings.json` en el repo (preguntar antes de commit y push) y, en la configuración personal, `deny` para fusionar PR, forzar push y `--no-verify`; se comprobó que `deny` surte efecto y qué hace `ask` en el modo de la persona.
- [ ] Si esta fase cierra un hito: actualizado el "Estado actual" de `ROADMAP.md` (ver `../AGENT-PROCESS-GUIDE.md`, "Estado del proceso").
- [ ] La DoD está escrita y es corta.
- [ ] Cada historia es vertical, cabe en uno o dos días y cita sus criterios `A#` de la spec.
- [ ] Cada historia tiene de 2 a 5 pasos pequeños, cada uno probable por sí solo.
- [ ] Todo criterio de aceptación de la spec está en alguna historia, y ninguna historia inventa alcance.
- [ ] El orden pone antes el esqueleto, el momento crítico y la medición de la métrica principal.
- [ ] Las complicaciones ocultas están listadas, cada una con su salida recomendada (aceptar, recortar, aplazar o spike).
- [ ] La suma de historias cabe en la capacidad; si no, hay una sección "Cortes" y el roadmap lo refleja.
- [ ] Cada sprint tiene objetivo y espacio para revisión y retrospectiva.
- [ ] Si se usa tablero: se pidió permiso, se mostró la lista con una incidencia de muestra, `BACKLOG.md` guarda los enlaces, y la persona creó el proyecto y los hitos (que tú asignaste y comprobaste).
- [ ] Si se creó el repositorio: los documentos (sin `archive/`) están subidos antes de escribir código, sin secretos ni datos internos, y consta en `CLAUDE.md` que los vivos son los del repo.

## Errores comunes

- Historias por capa técnica ("hacer la API", "hacer la pantalla").
- Historias grandes y vagas, sin criterio de aceptación verificable.
- Pasos de implementación tan grandes que no se pueden probar ni depurar por separado.
- Dejar para el final la medición de la métrica principal.
- Ampliar la fecha del piloto en lugar de recortar alcance.
- Crear cientos de elementos en el tablero sin enseñarlos antes.
- Escribir las incidencias con códigos de la spec que la persona no entiende, o con el nombre de una persona en vez del rol.
- Crear el repositorio y empezar a codificar sin haber subido los documentos.
- Montar ceremonias de Scrum para una sola persona.

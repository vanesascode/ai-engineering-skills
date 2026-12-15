---
name: build-implementation
description: Build. Implementa una historia o un cambio: plan aprobado, pasos pequeños con puntos de control, código limpio en la capa correcta, errores y seguridad, pruebas desde los criterios, revisión crítica con segunda opinión, QA manual y publicación por PR con aprobación. Cargar al escribir, arreglar o modificar código ("implementa", "añade", "arregla").
---

# Build — implementar, probar y validar

**Objetivo:** código que haga lo especificado, sin sorpresas, mantenible por otra persona o agente y comprobable.
**Entrada:** `SPEC.md` y `ARCHITECTURE.md` (el stack y las herramientas de calidad de su sección "Stack y entorno" mandan; no los cambies) y, si hay interfaz, `BRAND.md` (tono, textos y tokens visuales; no inventes colores ni textos fuera de él). Con `BACKLOG.md`, trabaja **una historia cada vez**, por su ID, con sus criterios de aceptación y la definición de hecho. Para una mejora sobre algo ya especificado, la entrada es el `DELTA.md` aprobado (modo delta de `specify-functional-architecture`): sus criterios `A#` son tus pruebas, y solo puedes actualizar, con confirmación, sus "pruebas esperadas en rojo". Sin spec, para antes de lo no trivial y pide los requisitos; para cambios pequeños basta el criterio de aceptación del usuario.
**Salida:** código, pruebas y un informe final (`assets/final-report.template.md`).

## Principios

Aplica los **principios comunes** de `../AGENT-PROCESS-GUIDE.md`. En esta fase, además: lee el código vecino antes de editar; si la spec choca con el código real, avisa antes de forzarlo; sin refactors ni abstracciones que nadie pidió; las decisiones y trade-offs van al informe final; valida contra la spec.

## Reglas de construcción

- **Preferencias del proyecto.** Las del `CLAUDE.md` o `AGENTS.md` del proyecto y de cada repo mandan sobre esta skill. Si no dicen nada, por defecto: todo el código en inglés (identificadores, rutas de API, claves JSON, mensajes de error, nombres de ficheros y de pruebas) aunque la conversación sea en otro idioma, sin comentarios nuevos (y sin tocar los que ya existían), claves de traducción nuevas en todos los idiomas del repo, y documentación breve y sin emojis.
- **Git.** Ni `git add .` ni commit ni push sin aprobación (paso 7). Crear una rama, cambiar de rama o abrir una copia de trabajo aparte (`git worktree`) también se pregunta antes: di cuál y por qué, y espera el sí. Todo push va a una rama con una PR que la persona revisa y fusiona; tú nunca fusionas ni empujas a la rama principal.
- **Versiones al día.** Antes de instalar o usar una librería, una API o un modelo de IA, comprueba su versión estable y su documentación oficial, no tu memoria (sobre todo en APIs de IA). No uses APIs obsoletas, fija la versión instalada y no actualices dependencias existentes salvo petición. Si no puedes comprobarlo, dilo.
- **Código corto y simple.** Lo mínimo que cumpla la historia: valida en los bordes y confía dentro, sin parámetros opcionales, capas ni configuración "por si acaso", sin envolver lo que ya funciona.
- **Pasos pequeños.** Escribe un paso que se pueda probar solo, pruébalo y sigue. Unas 100 líneas es una referencia, no un límite; si un paso crece tanto que no se puede probar ni depurar de una vez, divídelo.
- **PR fácil de revisar.** Una historia, una PR, un solo propósito, en unas 300-400 líneas o menos. Si se va a pasar, avisa y propón dividirla antes de seguir.
- **README corto:** qué es, cómo se ejecuta y cómo se prueba.
- **No toques pruebas existentes** para que la suite pase: si una se pone roja, es que una regla cambió; para y pregunta (→ `references/testing-and-validation.md`).
- **Los checks no se saltan ni se debilitan** (lint, tipos, pruebas, build y hooks de commit): arregla la causa (→ `references/quality-gates.md`). Lo mecánico que no deba depender de que alguien se acuerde se vuelve hook (→ `references/hooks.md`).

## Pasos

1. **Antes de escribir:** si el repositorio existe, comprueba que los documentos de la funcionalidad (sin `archive/`) están en él y súbelos primero si no (`plan-backlog`, paso 7); desde entonces los documentos vivos son los del repo. Lee los `CLAUDE.md`, busca la implementación más parecida y copia su estructura, y localiza en qué repo y capa vive cada cosa.
2. **Plan antes de escribir (siempre, sin que te lo pidan).** Con la historia leída, **para y presenta un plan corto antes de tocar una sola línea**, y espera la aprobación de la persona. Va en `docs/<feature>/PLAN-ACTUAL.md`. → Lee `references/plan-actual.md` y `references/manual-review.md` (puntos de control).
3. **Escribir, por tramos del tamaño de un commit.** No construyas la historia entera de golpe: agrupa los pasos en tramos que tengan sentido como un commit (por ejemplo servidor, interfaz, calidad, documentación) y, al terminar y probar cada uno, **para y pregunta** por su commit (paso 7) sin empezar el siguiente. Si el tramo es crítico (los casos de la segunda opinión, `references/critical-review.md`, sección 4), **antes de preguntar por su commit propón su segunda opinión**. Funciones pequeñas, nombres del dominio, cada lógica en su capa. → Lee `references/code-and-layers.md` y `references/clean-code-heuristics.md`.
4. **Errores y seguridad:** validar en los bordes, no tragarse fallos externos, idempotencia, secretos. → Lee `references/errors-and-security.md`.
5. **Probar y validar:** un criterio de aceptación equivale a una prueba; ejecuta tests, lint y build. En cada punto de control del plan, espera el resultado de la persona antes del paso siguiente. → Lee `references/testing-and-validation.md`; si la historia toca el modelo de IA, también `../run-pilot/references/ai-evaluation.md`; si toca pantallas con diseño aprobado, `references/ui-fidelity.md`.
5a. **Revisión crítica (antes del QA manual).** Con los tests y los checks en verde, responde por escrito y con evidencia a las preguntas de `references/critical-review.md`, en `docs/<feature>/review/<historia>-revision-critica.md` (desde `assets/critical-review.template.md`). Incluye la **segunda opinión** de un agente nuevo con `review-code`, obligatoria si la historia toca seguridad, datos, llamadas externas o IA, o si el diff es grande. Pásala siempre sobre el diff completo de la historia, con la instrucción de `references/critical-review.md`, sección 4, y escribe su informe en `docs/<feature>/review/<historia>-revision-codigo.md` antes de resumírselo a la persona. Arregla los problemas que descubras antes del QA.
5b. **QA de la historia (revisión manual).** Escribe el guion de revisión (`assets/review.template.md` → `docs/<feature>/review/<historia>-revision-manual.md`) y pídele que lo ejecute; la historia no se cierra hasta que anote el resultado. → Lee `references/manual-review.md`.
6. **Informe final:** copia `assets/final-report.template.md` y rellénala solo con lo realmente comprobado, pasando a él lo que importe del plan. No vacíes `PLAN-ACTUAL.md` al cerrar (→ `references/plan-actual.md`).
7. **Cierre: estado, commits y publicación.** La PR lleva `Closes #N` (el tablero mueve la historia al fusionarse) y actualiza el "Estado actual" de `ROADMAP.md` con el hito cerrado; sin tablero, también el estado en `BACKLOG.md`. La Action del repositorio lo comprueba. Tras cada tramo, di primero el estado de los tres documentos de revisión (crítica, código y manual) y pregunta: "¿Te preparo ya el commit de este tramo o quieres seguir revisando?". La revisión crítica y la segunda opinión van antes del **último** commit (la segunda opinión de un tramo crítico, antes del commit de ese tramo: paso 3); si el repo tiene el hook de preguntas antes del commit (`references/hooks.md`), las preguntará en cada commit con código y en los intermedios puedes seguir. Commit y push, por MCP o por terminal, solo con su aprobación expresa. → Lee `references/commit-and-publish.md`.
8. **README de presentación (al cerrar el proyecto o un hito, no en cada historia).** Si el proyecto va a GitHub, ofrece crear o actualizar el README visual. → Lee `references/readme-showcase.md`.

## Antes de terminar

**Siempre**

- [ ] El plan estuvo en `PLAN-ACTUAL.md`, la persona lo aprobó antes de escribir (salvo cambio trivial), se mantuvo al día con las casillas marcadas solo tras comprobarlas, y lo importante pasó al informe.
- [ ] Cada criterio de aceptación se cumple y tiene prueba.
- [ ] Los pasos con efecto visible tuvieron su punto de control, y el guion de revisión manual existe y la persona anotó el resultado (o quedó marcado como pendiente).
- [ ] Existe `review/<historia>-revision-critica.md` con las preguntas respondidas con evidencia (o "No aplica" con motivo); si la historia toca seguridad, datos, llamadas externas o IA, hay segunda opinión con cada hallazgo resuelto o descartado con motivo, y la de un tramo crítico se propuso antes del commit de ese tramo.
- [ ] El informe de la segunda opinión está en `review/<historia>-revision-codigo.md` (no solo en el chat), con el estado de cada hallazgo.
- [ ] Tests, lint y build pasan (si algo falla, se informa con la salida), y no se ha saltado ni debilitado ningún check ni modificado una prueba existente para que pase, o la excepción aprobada está en el informe.
- [ ] El diff solo toca lo necesario y es el código mínimo (sin comprobaciones ni opciones que nadie pidió), sin secretos ni código muerto, y respeta las preferencias del proyecto.
- [ ] Repasé el diff con `references/clean-code-heuristics.md`; los olores que dejé a propósito están en el informe.
- [ ] Llamadas externas con timeout, sin `catch` vacíos ni efectos secundarios ocultos; auditoría e historial según la spec.
- [ ] Dependencias, APIs y modelos nuevos: versión actual comprobada en la fuente oficial y fijada.
- [ ] Estado actualizado: la PR lleva `Closes #N` y el "Estado actual" de `ROADMAP.md` recoge el hito (sin tablero, también `BACKLOG.md`; ver "Estado del proceso" en `../AGENT-PROCESS-GUIDE.md`).
- [ ] La documentación afectada está actualizada (sobre todo si el código contradecía lo escrito).
- [ ] La lógica y sus pruebas no dependen del diseño (sin CSS, colores, clases ni medidas del estilo), salvo que el `CLAUDE.md` del repo diga otra cosa.
- [ ] Antes de publicar, miré si la rama destino había avanzado y avisé de qué PR abiertas quedarían «out-of-date» y en qué orden fusionarlas.
- [ ] Se construyó por tramos del tamaño de un commit y tras cada uno se preguntó por su commit; nada se ha commiteado ni publicado sin aprobación.

**Según el caso**

- [ ] Si había un delta: las líneas que cambiaron el comportamiento del núcleo están plegadas en `SPEC.md` o `ARCHITECTURE.md`, la versión anterior conservada (en el historial de git si los documentos viven en un repo; si no, copiada con fecha en `archive/`) y el delta descartado.
- [ ] Si toca pantallas: apliqué `references/ui-fidelity.md` (valores del diseño en variables, tres anchos sin desbordamiento, barras de desplazamiento y fuentes según `BRAND.md`) y limpié servidor local y capturas temporales.
- [ ] Si se cierra un proyecto o hito en GitHub: README según `references/readme-showcase.md`.

## Errores comunes

- Programar sin leer el patrón existente.
- Empezar a escribir sin presentar el plan ni esperar su aprobación.
- Lógica de negocio en el controlador, el proxy o la UI.
- Tragarse errores de sistemas externos.
- Declarar "hecho" o "ya funciona" sin ejecutar nada ni dar evidencia, o responder a la revisión crítica con motivos vagos en vez de rutas, líneas y salidas reales.
- Ampliar el alcance "ya que estoy", o rellenar de validaciones y comprobaciones que nadie pidió.
- Hacer commit o push sin que se haya aprobado el mensaje, o crear o cambiar de rama sin preguntar.
- Dejar una rama con commits sin PR en GitHub, o con una descripción que ya no cubre todos sus commits.
- Acoplar la lógica o sus pruebas al diseño: clases CSS en las pruebas, colores en el código, medidas que dependen del estilo.
- Dejar que una PR quede «out-of-date» sin avisar antes.
- Usar de memoria una versión o una API de una librería sin comprobarla.
- Generar bloques grandes de código sin probar cada paso.
- Pasar a la segunda opinión tus propias conclusiones (las confirmará) o aceptar sus hallazgos sin verificarlos en el código.
- Dar la segunda opinión solo en el chat, o lanzarla con una instrucción propia.
- Entregar un documento de revisión con afirmaciones en presente que ya no son ciertas tras los arreglos.
- Arreglar o borrar los comentarios `REVIEW CLAUDE` sin que la persona los haya revisado, o hacer commit con alguno todavía en el código.

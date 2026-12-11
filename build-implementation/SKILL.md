---
name: build-implementation
description: Build. Implementa una historia o un cambio: plan aprobado, pasos pequeños con puntos de control, código limpio en la capa correcta, errores y seguridad, pruebas desde los criterios, revisión crítica con segunda opinión, QA manual y publicación por PR con aprobación. Cargar al escribir, arreglar o modificar código ("implementa", "añade", "arregla").
---

# Build — implementar, probar y validar

**Objetivo:** código que haga lo especificado, sin sorpresas, mantenible por otra persona o agente y comprobable.
**Entrada:** `SPEC.md` y `ARCHITECTURE.md` (el stack y las herramientas de calidad de su sección "Stack y entorno" mandan; no los cambies) y, si hay interfaz, `BRAND.md` (tono, textos y tokens visuales; no inventes colores ni textos fuera de él). Si el cambio es una mejora sobre algo ya especificado, la entrada es el `DELTA.md` aprobado (modo delta de Specify): sus criterios `A#` son tus pruebas, y sus "pruebas esperadas en rojo" son las únicas que puedes actualizar, con confirmación. Si existe `BACKLOG.md`, trabaja **una historia cada vez**, por su ID, con sus criterios de aceptación y la definición de hecho; al cerrarla, actualiza su estado. Sin spec, para antes de lo no trivial y pide los requisitos; para cambios pequeños basta el criterio de aceptación del usuario.
**Salida:** código, pruebas y un informe final (`assets/final-report.template.md`).

## Principios

Aplica los **principios comunes** de `../AGENT-PROCESS-GUIDE.md` (en la raíz de las skills: no inventar, contexto primero, etiquetas de origen, cuestionar, alcance, decisiones con recomendación y alternativas, validar antes de terminar). En esta fase, además:

- **Contexto:** lee también el código vecino antes de editar.
- **Cuestiona:** si la spec choca con el código real, avisa antes de forzarlo.
- **Alcance:** sin refactors ni abstracciones que nadie pidió.
- **Las decisiones y trade-offs** van al informe final.
- **Valida** contra la spec.

## Reglas de construcción

- **Preferencias del proyecto.** Aplica las del `CLAUDE.md` o `AGENTS.md` del proyecto y de cada repo (comentarios en el código, idiomas de la interfaz, emojis, formato de documentos, convenciones). Mandan sobre esta skill. Si no dicen nada, por defecto: todo el código en inglés (identificadores, rutas de API, claves JSON, mensajes de error, nombres de ficheros y de pruebas) aunque la conversación sea en otro idioma, sin comentarios nuevos en el código (y sin tocar los que ya existían), las claves de traducción nuevas en todos los idiomas del repo, y documentación breve y sin emojis.
- No hagas `git add .` ni commit ni push salvo petición expresa o aprobación en el paso de cierre (paso 7). Todo push va a una rama con una PR que la persona revisa y fusiona; tú nunca fusionas ni haces push a la rama principal.
- **Versiones al día.** Antes de instalar o usar una librería, una API o un modelo de IA, comprueba su versión estable actual y su documentación oficial (registro del paquete, web del proveedor), no tu memoria: puede estar desactualizada, sobre todo en APIs de IA. No uses APIs obsoletas, fija la versión instalada y no actualices dependencias existentes salvo petición. Si no puedes comprobarlo, dilo.
- **Código corto y simple.** Lo mínimo que cumpla la historia. Sin comprobaciones defensivas innecesarias (valida en los bordes y confía dentro), sin parámetros opcionales, capas ni configuración "por si acaso", sin envolver lo que ya funciona.
- **Pasos pequeños.** Escribe un paso que se pueda probar solo, pruébalo y sigue; no generes un bloque grande sin ejecutarlo. Unas 100 líneas es una referencia, no un límite: un paso puede ser algo más o menos si es coherente y probable por sí solo. Si un paso crece mucho y ya no se puede probar ni depurar de una vez, divídelo.
- **PR fácil de revisar.** Una historia, un PR, con un solo propósito. Como referencia, que el cambio total quede en unos 300-400 líneas o menos. Si se va a pasar, avisa a la persona y propón dividirlo (por ejemplo, la preparación o el refactor en un PR y la funcionalidad en otro) antes de seguir.
- **README corto:** qué es, cómo se ejecuta y cómo se prueba.
- **No toques pruebas existentes** para que la suite pase. Si una se pone roja, es que una regla cambió: para, dile a la persona qué falla y pregunta si el cambio es intencionado; solo con su confirmación se actualizan (ver `references/testing-and-validation.md`).
- **Los checks no se saltan ni se debilitan.** Lint, tipos, pruebas, construcción y hooks de commit son el criterio de "hecho", no un obstáculo. Arregla la causa; no la silencies. Detalle y la única excepción permitida en `references/quality-gates.md`. Las reglas mecánicas que no deben depender de que alguien se acuerde (ficheros sensibles, marcadores `REVIEW CLAUDE`, checks) se vuelven hooks, no solo texto de la skill: → `references/hooks.md`.

## Pasos

1. **Antes de escribir:** si el repositorio existe, comprueba que los documentos de la funcionalidad (sin `archive/`) están ya en él, y súbelos primero si no (ver `plan-backlog`, paso 7). Una vez subidos, los documentos vivos son los del repo: léelos y edítalos ahí, no en la copia local. Lee los `CLAUDE.md`, busca la implementación más parecida ya existente y copia su estructura. Localiza en qué repo y capa vive cada cosa (por ejemplo, la lógica de negocio en el servicio, no en un proxy que solo reenvía).
2. **Plan antes de escribir (siempre, sin que te lo pidan).** Con la historia leída y el código ya buscado, **para y presenta un plan corto antes de tocar una sola línea**, y espera la aprobación de la persona ("adelante" o ajustes). Se escribe en `docs/<feature>/PLAN-ACTUAL.md` desde `assets/plan.template.md`: criterios de aceptación y cómo se comprueba cada uno; pasos pequeños y probables por sí solos (los de `BACKLOG.md` si existen) con sus archivos, repos y capas, y los de efecto visible marcados como **punto de control**; decisiones que requieren su criterio, con tu recomendación; y qué podría hacerlo más grande de lo que parece. En el terminal, solo 3 a 5 líneas y la ruta. Es un único fichero que se sobrescribe en cada historia y se actualiza mientras avanzas; si la sesión se corta, sirve para retomar. Un cambio trivial (una línea, un texto) solo necesita una frase. Si el entorno ofrece modo plan, úsalo. → Lee `references/manual-review.md` (puntos de control).
3. **Escribir, por tramos del tamaño de un commit.** No construyas la historia entera de golpe: agrupa los pasos del plan en tramos que tengan sentido como un commit (por ejemplo servidor, interfaz, calidad, documentación) y, al terminar y probar cada uno, **para y pregunta** si preparas su commit (paso 7); no empieces el tramo siguiente sin su respuesta. Funciones pequeñas, nombres del dominio, cada lógica en su capa. → Lee `references/code-and-layers.md` y, mientras escribes y al repasar el diff, `references/clean-code-heuristics.md` (olores y heurísticas de *Clean Code*: nombres, funciones, responsabilidades, lo que sobra, pruebas).
4. **Errores y seguridad:** validar en los bordes, no tragarse fallos externos, idempotencia, secretos. → Lee `references/errors-and-security.md`.
5. **Probar y validar:** un criterio de aceptación equivale a una prueba; ejecutar tests, lint y build. → Lee `references/testing-and-validation.md`. En cada punto de control del plan, para y espera el resultado de la persona antes del paso siguiente. Si la historia toca el modelo de IA (prompt, modelo o la lógica que lo rodea), ejecuta el conjunto de evaluación para detectar regresiones (→ `../run-pilot/references/ai-evaluation.md`). Si la historia toca pantallas con un diseño aprobado, lee también `references/ui-fidelity.md` (medir contra el diseño, tres anchos, barras de desplazamiento finas, fuentes).
5a. **Revisión crítica (antes del QA manual).** Con los tests y los checks en verde, responde por escrito y con evidencia a las preguntas de `references/critical-review.md`, en `docs/<feature>/review/<historia>-critica.md` (desde `assets/critical-review.template.md`; lo que no aplique, una línea "No aplica"). Incluye la **segunda opinión**: un agente nuevo con contexto limpio pasa `review-code` y deja sus comentarios y su tabla para que la persona los revise; es obligatoria si la historia toca seguridad, datos, llamadas externas o IA, o si el diff es grande. Los problemas que descubras tú, arréglalos antes del QA.
5b. **QA de la historia (revisión manual).** Con los tests en verde, escribe el guion de revisión (`assets/review.template.md` → `docs/<feature>/review/<historia>.md`) y pídele que lo ejecute. La historia no se cierra hasta que anote el resultado. → Lee `references/manual-review.md`.
6. **Informe final:** copia `assets/final-report.template.md` y rellénala con lo realmente comprobado. Pasa a él lo que importe de `PLAN-ACTUAL.md` (decisiones tomadas, cambios del plan). **No vacíes `PLAN-ACTUAL.md` al cerrar:** déjalo con todas las casillas marcadas para que la persona lo repase. Se vacía o se borra al empezar el plan de la historia siguiente, o cuando la persona confirme que no lo necesita: los planes no se archivan y no se acumulan. `PLAN-ACTUAL.md` se versiona con el repo (la Action de estado del proceso lo vigila), pero sigue siendo único: se sobrescribe en cada historia. Los guiones de revisión sí se conservan: se archivan al cerrar el sprint (`references/manual-review.md`, sección 3).
7. **Cierre: estado, commits y publicación.** Al terminar una historia o spike, actualiza en el mismo trabajo el estado de la historia (tablero o `BACKLOG.md`) y el "Estado actual" de `ROADMAP.md`; entra en la PR y la Action del repositorio lo comprueba. Tras cada tramo (y no solo al final), pregunta: "¿Te preparo ya el commit de este tramo o quieres seguir revisando?" La revisión crítica y la segunda opinión van antes del **último** commit de la historia; si el repo tiene el hook de `references/hooks.md` (preguntas antes del commit), te las preguntará en cada commit con código, y en los intermedios la respuesta puede ser seguir. Si quiere, prepara los mensajes y la descripción de la PR; después ofrece hacer tú el commit y el push, por MCP (GitHub, GitLab…) o por terminal, solo tras su aprobación expresa. → Lee `references/commit-and-publish.md`.
8. **README de presentación (al cerrar el proyecto o un hito, no en cada historia).** Si el proyecto va a GitHub, ofrece crear o actualizar el README visual: antes/después, GIF ligero y decisiones. → Lee `references/readme-showcase.md`.

## Antes de terminar

**Siempre**

- [ ] El plan estuvo en `PLAN-ACTUAL.md`, la persona lo aprobó antes de escribir (salvo cambio trivial), se mantuvo al día con las casillas marcadas solo tras comprobarlas, quedó completo al cerrar para que la persona lo repase, y lo importante pasó al informe.
- [ ] Cada criterio de aceptación se cumple y tiene prueba.
- [ ] Los pasos con efecto visible tuvieron su punto de control, y el guion de revisión manual de la historia existe y la persona anotó el resultado (o quedó marcado como pendiente).
- [ ] El diff solo toca lo necesario.
- [ ] Existe `review/<historia>-critica.md` con las preguntas respondidas con evidencia (o "No aplica" con motivo); si la historia toca seguridad, datos, llamadas externas o IA, hay segunda opinión cruzada con cada hallazgo resuelto o descartado con motivo.
- [ ] No he saltado ni debilitado ningún check (sin supresiones, reglas apagadas, umbrales bajados, pruebas omitidas ni `--no-verify`), o la excepción aprobada está en el informe.
- [ ] Tests, lint y build pasan; si algo falla, se informa con la salida. Ninguna prueba existente se ha modificado para que pase.
- [ ] Llamadas externas con timeout, sin `catch` vacíos ni efectos secundarios ocultos; auditoría e historial según la spec.
- [ ] Estado actualizado: la historia en el tablero o `BACKLOG.md` (la PR lleva `Closes #N`, ver `references/commit-and-publish.md`) y el "Estado actual" de `ROADMAP.md` (fase, siguiente paso, fecha).
- [ ] La documentación afectada está actualizada (sobre todo si el código contradecía lo escrito).
- [ ] No hay secretos ni código muerto, y se respetaron las preferencias del proyecto (por defecto, sin comentarios nuevos).
- [ ] Dependencias, APIs y modelos nuevos: versión actual comprobada en la fuente oficial y fijada; nada obsoleto.
- [ ] Repasé el diff con `references/clean-code-heuristics.md` (nombres, una cosa por función, sin duplicación ni código muerto, fronteras probadas); los olores que dejé a propósito están en el informe.
- [ ] El código es el mínimo necesario: sin comprobaciones ni opciones que nadie pidió.
- [ ] Se construyó por tramos del tamaño de un commit y tras cada uno se preguntó por su commit; nada se ha commiteado ni publicado sin aprobación.

**Según el caso**

- [ ] Si había un delta: las líneas que cambiaron el comportamiento del núcleo están plegadas en `SPEC.md` o `ARCHITECTURE.md`, la versión anterior conservada (en el historial de git si los documentos viven en un repo; si aún no, copiada con fecha en `archive/`; ver `specify-functional-architecture`) y el delta descartado.
- [ ] Si la historia toca pantallas: apliqué `references/ui-fidelity.md` (valores del diseño en variables, medidas comparadas con el diseño, tres anchos sin desbordamiento, barras de desplazamiento y fuentes según `BRAND.md`), y limpié servidor local y capturas temporales.
- [ ] Si se cierra un proyecto o hito en GitHub: README según `references/readme-showcase.md` (GIF ligero con flujo real, sin datos privados, vista previa comprobada).

## Errores comunes

- Programar sin leer el patrón existente.
- Empezar a escribir sin presentar el plan ni esperar su aprobación.
- Lógica de negocio en el controlador, el proxy o la UI.
- Tragarse errores de sistemas externos.
- Declarar "hecho" sin ejecutar nada.
- Ampliar el alcance "ya que estoy".
- Hacer commit o push sin que se haya aprobado el mensaje.
- Usar de memoria una versión o una API de una librería sin comprobarla.
- Generar bloques grandes de código sin probar cada paso.
- Rellenar de validaciones y comprobaciones que nadie pidió.
- Dar un "ya funciona" sin evidencia, o responder a la revisión crítica con motivos vagos en vez de rutas, líneas y salidas reales.
- Pasar a la segunda opinión tus propias conclusiones (las confirmará) o aceptar sus hallazgos sin verificarlos en el código.
- Arreglar o borrar los comentarios `REVIEW CLAUDE` sin que la persona los haya revisado, o hacer commit con alguno todavía en el código.

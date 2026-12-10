---
name: specify-functional-architecture
description: Specify. Convierte el problema definido en una especificación y una arquitectura construibles sin adivinar: experiencia de usuario, componentes, propiedad del dato, flujos con fallos, contratos, stack, permisos, ADR y criterios de aceptación. Modo delta para mejoras acotadas. Cargar tras un pilot brief aprobado y antes de programar, o cuando pidan "diseñar" o "especificar". No implementa.
---

# Specify — definir cómo debe funcionar, sin tocar código

**Objetivo:** un plano sin ambigüedades. Quien lo lea (persona o agente) debe construir sin preguntar "¿esto dónde va?" ni inventar reglas.
**Entrada:** `DISCOVERY.md` y `PILOT-BRIEF.md` con estado `aprobado` (puerta 1 de `plan-pilot-brief`; el Go/Revisar/Parar es la puerta 2 y llega tras el piloto). Si falta alguno, o hay preguntas abiertas que bloquean, para y dilo. El alcance, la métrica principal y el umbral del brief son los límites de esta spec; los criterios de aceptación salen de ellos. Si existe `CONSTITUTION.md`, fija las reglas de todo el proyecto: la spec no las contradice.
**Heredado:** Discover y el brief dejan decisiones de diseño sin resolver (almacenamiento, proveedor o modelo de IA, formato de datos, cómo se crean enlaces, tamaños de pantalla, coste unitario…). Lístalas al empezar, léelas de `DISCOVERY.md` (secciones 4, 5 y 9) y de `PILOT-BRIEF.md` (secciones 4, 5 y 6), y conviértelas en preguntas abiertas de la spec o en ADR. Ninguna se da por resuelta sin escribirla.
**Salida:** `SPEC.md`, `ARCHITECTURE.md` y ADRs, copiados de `assets/`.

## Principios

Aplica los **principios comunes** de `../AGENT-PROCESS-GUIDE.md` (en la raíz de las skills: no inventar, contexto primero, etiquetas de origen, cuestionar, alcance, decisiones con recomendación y alternativas, validar antes de terminar). En esta fase, además:

- **Respeta decisiones ya tomadas** en el código y en las ADR existentes; señala las contradicciones con la arquitectura actual.
- **Usa el glosario de Discover.** Un nombre por concepto, igual en spec, código e interfaz.
- **Alcance del piloto:** lo de `DISCOVERY.md` sección 5 menos los recortes de `PILOT-BRIEF.md` sección 2. Lo que el brief aplaza hasta el Go no se detalla, pero el diseño no debe impedirlo.
- **Las decisiones van a una ADR,** con la recomendación y las alternativas.
- **Valida** contra Discover y contra el pilot brief (alcance, límites, métrica y umbral).

## Pasos

1. **Experiencia de usuario (solo si hay interfaz).** Recorrido del usuario con su momento crítico, pantallas, wireframes de baja fidelidad con estados, `BRAND.md` (tono y tokens visuales; la marca del cliente si existe; **antes de escribirlo haces preguntas a la persona** para definir el design system), prototipo clicable, prueba de usabilidad (comprobaciones con Playwright y prueba con persona) e inventario de elementos de interfaz que pasa al paso 2. Se hace antes de los componentes. Pregunta siempre a la persona si quiere usar Figma (aunque el conector no esté conectado: ella lo autentica en ese momento) y anota su respuesta con fecha. → Lee `references/ux-flows-and-screens.md`.
2. **Estilo y patrones, después componentes y límites; propiedad del dato.** Primero decide el estilo de despliegue (monolito, monolito modular, servicios) y los patrones (capas, acceso a datos, gateways; sección 8 de `ARCHITECTURE.md`, con SOLID), porque determinan los módulos y los límites. Después define los componentes: cada paso de cada flujo lo ejecuta un componente con nombre y ninguno acumula varias responsabilidades. Si hay interfaz, parte del inventario de elementos de interfaz del paso 1 para definir los componentes de frontend. Una frase por componente (qué hace y qué NO hace); un único dueño por entidad. Si el proyecto tiene varios repos, completa el **mapa de repos** (ruta, contenido y relación entre ellos) en la guía raíz `CLAUDE.md` o `AGENTS.md` creada por `plan-project-roadmap`; si no existe, créala desde su plantilla `WORKSPACE-GUIDE.template.md`. → Lee `references/components-and-data.md`.
3. **Flujos y contratos.** Camino feliz y fallos; JSON real; idempotencia; reintentos. → Lee `references/flows-and-contracts.md`.
4. **Stack, estados, permisos, trazabilidad, patrones y decisiones.** Si el repo no fija el stack (proyecto nuevo), propón lenguaje, almacenamiento, despliegue, secretos y herramientas de calidad (linter, pruebas, integración continua) en la sección "Stack y entorno" de `ARCHITECTURE.md`, dentro de los límites de coste y privacidad de Discover y del brief; una ADR por elección no obvia, con los criterios, el análisis de mercado acotado y la regla del ecosistema nuevo de `references/stack-selection.md`. **Antes de escribirlo, al empezar el proyecto, propón a la persona de 2 a 3 opciones por cada aspecto (también las herramientas pequeñas, como el comprobador de tipos), con pros, contras y tu recomendación, y conversa cada elección con ella;** solo se escribe lo que decide. **Las versiones de lo elegido (lenguaje, framework, librerías, proveedor y modelo de IA) se comprueban en la fuente oficial, con fecha**, nunca de memoria: se escriben como `[Verificado]` con su fuente. Si el sistema usa un modelo de IA o un clasificador, la elección del modelo es una ADR con tabla comparativa de errores por tipo, latencia y coste, acordada con negocio. → Lee `references/states-permissions-patterns.md` y, si hay modelo, `references/ai-model-selection.md` (cómo se construye y ejecuta el conjunto de evaluación: `../run-pilot/references/ai-evaluation.md`).
5. **Criterios de aceptación** verificables para lo crítico (los convierte en pruebas `build-implementation`).

Regla de oro: **sigue el patrón existente del repo** antes que uno "mejor" que lo contradiga. Clean Architecture o DDD solo si la complejidad lo justifica.

## Modo delta (mejoras acotadas sobre algo que ya existe)

Para un sistema en mantenimiento no hace falta correr todo el proceso por cada cambio pequeño. Tratas cada cambio como una migración: un fichero pequeño por ticket que dice solo lo que cambia. La spec viva sigue siendo la única fuente de verdad.

| Cambio | Camino |
|---|---|
| Una línea o un texto | `build-implementation` directo, con una frase de plan |
| Mejora acotada sobre algo ya especificado | **Modo delta**, y después Build |
| Nuevo actor, entidad, integración o comportamiento de IA; toca `CONSTITUTION.md`; o no existe spec viva | Proceso completo desde Discover (o documentar primero el sistema existente) |

**Entrada:** `SPEC.md` y `ARCHITECTURE.md` vivos del sistema. Si no existen, para y dilo. Si el cambio se sale de la tabla, dilo y propón el proceso completo.

**Pasos:**
1. Lee la spec viva y el código afectado. **No leas deltas antiguos**: lo que importa ya está plegado en la spec.
2. Comprueba que el cambio cabe en un delta (tabla anterior).
3. Redacta el delta **antes de tocar código**, desde `assets/DELTA.template.md`, en `docs/deltas/<TICKET>-<slug>.md`: qué cambia y qué no, reglas afectadas (hoy y después), criterios `A#` nuevos o modificados, pruebas de regresión que se esperan en rojo a propósito, qué podría hacerlo más grande y decisiones que requieren su criterio.
4. **La persona lo lee y lo aprueba antes de que se escriba código.** Esa es su puerta.
5. `build-implementation` usa el delta como criterio de las pruebas y presenta su propio plan de implementación (el delta dice *qué* cambia; el plan dice *cómo*).
6. **Al hacer merge,** si cambió el comportamiento del núcleo, sigue "Versiones fechadas de la spec" (abajo): archiva la versión aprobada anterior, actualiza `SPEC.md` o `ARCHITECTURE.md` y descarta el delta. Si este paso se omite, la spec viva miente.

### Versiones fechadas de la spec (obligatorio)

Cada spec, arquitectura y BRAND aprobados llevan `Estado: aprobado (<persona>, AAAA-MM-DD)`. Antes de modificar uno aprobado se conserva la versión anterior: en el historial de git si los documentos viven en un repo (un commit por cambio aprobado), o copiada con fecha en `archive/` si aún no. El vivo recibe la nueva fecha y `Sustituye a:` con el motivo. Sin aprobación no se archiva ni se sobrescribe nada. → Lee `references/spec-versioning.md`.

**Reglas:** un fichero por ticket, temporal, una página. Etiqueta el origen (`[Verificado]`, `[Propuesta]`). Respeta la constitución y los límites del brief original.

## Puerta de aprobación

Al terminar, pide la aprobación **por separado y por escrito** de cada pieza, no de un bloque:

1. **La spec** (`SPEC.md`): pregunta "¿apruebas la spec?" con las preguntas abiertas y decisiones aún sin resolver.
2. **La arquitectura** (`ARCHITECTURE.md`) y **cada ADR**: se aprueban aparte de la spec. Presenta una lista con el estado de cada ADR (aceptada, o propuesta pendiente de medir o de decidir) y qué se aprueba exactamente. Una ADR que depende de una medición posterior se aprueba como "decisión provisional" y queda marcada así.
3. **El prototipo** (si hay interfaz): pregunta "¿apruebas el prototipo?" y recuerda cómo abrirlo, qué tareas probar y cuáles son los estados que no se ven de un vistazo (error, vacío, carga, tema oscuro). Comprueba antes que muestra todos los elementos del inventario de interfaz de la spec. Si no lo aprueba, anota qué cambiar; no se pasa a `plan-backlog`.
4. **`BRAND.md`** (si hay interfaz): se aprueba aparte, después de sus preguntas, y con los valores ya aplicados al prototipo para que se vean.

Una aprobación no implica las otras, y `plan-backlog` no empieza sin todas. Al aprobar, escribe en la cabecera `Estado: aprobado (<persona>, AAAA-MM-DD)`. Si un cambio posterior afecta a una spec ya aprobada, aplica "Versiones fechadas de la spec".

## Salida

Copia a la carpeta de la funcionalidad y rellena:

- `assets/SPEC.template.md` → `SPEC.md` (qué hace: reglas, estados, flujos, criterios de aceptación).
- `assets/ARCHITECTURE.template.md` → `ARCHITECTURE.md` (cómo se conecta: componentes, datos, contratos, permisos).
- `assets/BRAND.template.md` → `BRAND.md` (solo si hay interfaz o textos al usuario: tono, tokens visuales, antipatrones).
- `assets/DELTA.template.md` → `docs/deltas/<TICKET>-<slug>.md` (solo en modo delta; temporal).
- `assets/ADR.template.md` → una copia por decisión no obvia.

Manténlos en el repositorio y enlázalos desde `CLAUDE.md`. Las versiones aprobadas anteriores quedan en el historial de git o, si aún no hay repo, en `archive/` con su fecha (ver "Versiones fechadas de la spec").

**Siguiente paso:** `plan-backlog`, que divide la spec en historias y sprints antes de construir.

## Antes de terminar

**Siempre**

- [ ] Si esta fase cierra un hito: actualizado el "Estado actual" de `ROADMAP.md` (ver `../AGENT-PROCESS-GUIDE.md`, "Estado del proceso").
- [ ] `ARCHITECTURE.md` fija el stack y las herramientas de calidad, o marca cada fila como heredada del repo. Si lo elegiste tú: ADR con criterios, 2 o 3 candidatos, fuentes con fecha y, si hay tecnología emergente, la regla del ecosistema nuevo cumplida.
- [ ] Cada componente: una frase de responsabilidad y una de límite.
- [ ] Cada paso de cada flujo lo hace un componente con nombre (nada queda sin dueño ni se acumula en un solo componente).
- [ ] `ARCHITECTURE.md` sección 8 completa (patrón del repo si lo hay, más los patrones nuevos): patrones explicados en lenguaje llano (incluidos los descartados), estilo de despliegue (monolito modular si aplica) y tabla SOLID con "dónde se queda corto".
- [ ] Cada entidad: un único dueño.
- [ ] Cada flujo: camino feliz y al menos un fallo.
- [ ] Cada acción de la persona que aparece en el alcance, en los wireframes o en una métrica (por ejemplo "crear un enlace", "quitar", "exportar") tiene su flujo, una regla y un criterio de aceptación. Nada se nombra sin definir cómo se hace. Un elemento descrito con un adjetivo ("barra de formato mínima", "gestión de secciones") se enumera: qué botones o acciones tiene, dónde está y qué se guarda. Pregunta qué limita el formato de guardado (por ejemplo, Markdown no tiene color ni tamaño) antes de prometerlo.
- [ ] Todo dato que la persona crea o cambia dice dónde se guarda y si sobrevive a cerrar la app (con su criterio de aceptación de "cierro y reabro").
- [ ] Se preguntó a la persona por Figma y su respuesta consta con fecha.
- [ ] Cada integración: JSON de ejemplo, idempotencia y manejo de errores.
- [ ] Criterios de aceptación verificables para lo crítico, incluido el umbral de la métrica principal del brief y los límites y el kill-switch de su sección 4.
- [ ] El sistema puede **medir** la métrica principal (qué eventos registra); si no, no hay puerta 2.
- [ ] Cada decisión que el brief o Discover delegan en Specify tiene ADR o pregunta abierta.
- [ ] Lo `[Doc]` y `[Propuesta]` está marcado; las preguntas abiertas siguen visibles.
- [ ] No contradice las convenciones del repositorio.

**Según el caso**

- [ ] Si hay interfaz: recorrido con momento crítico, wireframes con estados y una prueba de usabilidad con tarea y criterio medible (ligado a las métricas de Discover) e inventario de elementos de interfaz.
- [ ] Si hay interfaz: hice a la persona las preguntas del design system antes de escribir `BRAND.md`, y pedí su aprobación del prototipo además de la de la spec.
- [ ] Si hay interfaz: `BRAND.md` con valores exactos (o la marca del cliente citada), usado en los textos de error y estados vacíos.
- [ ] Si hay interfaz: existe la guía de estilo (`prototype/style-guide.html`) con los valores de `BRAND.md` aplicados, y `BRAND.md` dice qué piezas son fluidas y cuáles fijas, a qué anchos se probó y de dónde salen los valores (enlace al diseño de la persona si lo hay).
- [ ] Si la persona retocó el diseño: leí sus valores del archivo (no de una captura), medí el prototipo contra ellos y archivé la versión anterior de `BRAND.md` con fecha (ver `references/ux-flows-and-screens.md`, sección 4b).
- [ ] Si hay varios repos: el mapa de repos de la guía raíz está completo (ruta, contenido y relación).
- [ ] Si hay modelo: ADR con tabla comparativa medida sobre el conjunto de evaluación del brief y comparada con las tolerancias de Discover. Si hay cascada por confianza: umbral medido, no supuesto.
- [ ] En modo delta: delta de una página aprobado antes de programar, con las pruebas que se esperan en rojo, y plegado en la spec viva al hacer merge, con la versión anterior conservada (historial de git, o `archive/` con fecha si aún no hay repo).

## Errores comunes

- Mezclar el qué con el cómo (clases, librerías).
- Solo camino feliz.
- Nombrar una acción (en el alcance, un wireframe o una métrica) sin definir su flujo, o no decir si lo que crea sobrevive a cerrar la app.
- Descartar Figma en silencio en lugar de preguntarlo.
- Saltarse el diseño de interacción cuando hay UI, o dibujar pantallas sin haber definido el recorrido.
- Pedir solo "¿apruebas la spec?" y olvidar el prototipo, o escribir `BRAND.md` sin preguntar a la persona.
- Dejar el stack sin decidir en un proyecto nuevo, y que Build lo elija por defecto.
- Elegir el stack por moda o por costumbre, sin criterios ni análisis de mercado, o meter una tecnología emergente sin prueba de concepto ni salida.
- Escribir versiones, nombres de modelos o precios de memoria: pueden estar desactualizados.
- Reescribir la spec entera por un cambio pequeño, o dejar acumular deltas sin plegarlos en la spec viva.
- Un dato con dos dueños.
- Un componente que lo hace todo (por ejemplo una "pasarela" que orquesta, filtra, llama y verifica), o un paso de flujo que nadie ejecuta.
- Nombrar patrones (N-Tier, DDD, SOLID) sin explicar dónde se aplican ni dónde no, o afirmar SOLID sin decir qué se queda corto.
- Especificar lo que el brief dejó fuera del piloto, o ignorar sus límites y su coste.
- Detallar todo igual: detalla más lo difícil y lo que cruza sistemas.
- Documento aparte que caduca: versiónalo con el código.

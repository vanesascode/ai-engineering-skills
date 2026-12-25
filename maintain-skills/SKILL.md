---
name: maintain-skills
description: Cambiar las propias skills sin parches. Cada vez que la persona pida añadir, cambiar o quitar una regla de una skill ("apúntalo en la skill", "añádelo al flujo", "cambia la skill de X"), decide dónde va, busca si ya existe, la escribe una sola vez, repasa la coherencia de todo el repositorio de skills e informa. También hace la auditoría completa periódica. No toca los proyectos.
---

# Mantener las skills: un cambio, un sitio, todo coherente

**Objetivo:** que las skills sigan siendo un sistema coherente aunque cambien a menudo: cada regla en un solo sitio, sin contradicciones, sin restos de proyectos concretos y con cada `SKILL.md` corto.
**Entrada:** la petición de la persona y el repositorio de skills (con `AGENT-PROCESS-GUIDE.md` en la raíz).
**Salida:** el cambio aplicado en una rama, un informe corto (`assets/change-report.template.md`) y, con aprobación, el commit y la PR.
**No hace:** cambios en los proyectos ni en su `CLAUDE.md` (eso lo hace la skill de la fase que toque), ni cambios en silencio "ya que estoy".

## Principios

Aplica los **principios comunes** de `../AGENT-PROCESS-GUIDE.md`. En esta skill, además:

- **Una regla, un sitio.** Antes de escribir, busca si ya existe. Si existe, se edita ahí; si está repetida, se consolida en un sitio y los demás apuntan a él.
- **Redacción directa.** Cada regla dice qué hacer ahora, en frases cortas y en positivo, para quien la lee por primera vez. Sin referencias al pasado ("ya no", "antes", "aquí no se copia") ni explicaciones de lo que se quitó: eso es el historial de git y la descripción de la PR.
- **Genérico.** Las skills sirven para cualquier proyecto. Nada de nombres de empresas, productos, repos, personas o clientes. Los ejemplos de un proyecto real van marcados como ejemplo.
- **Lo de un proyecto no es una skill.** Una preferencia de una persona o una regla de un proyecto va a la guía raíz de ese proyecto (sección "Preferencias de trabajo"), no a la skill.
- **Lo mecánico, a un hook.** Si la regla se puede comprobar con un comando y no admite excepciones, propón además un hook (`build-implementation/references/hooks.md`).

## Pasos (cada cambio)

1. **Entender la regla.** Escríbela en una frase, con el motivo (qué pasó para pedirla) y su alcance: ¿vale para todos los proyectos, o solo para uno? Si es ambigua, pregunta antes de tocar nada.
2. **Decidir dónde va.** Usa la tabla de `references/placement.md` (principio común, paso de una fase, procedimiento detallado, plantilla, preferencia de proyecto, hook, o nada). Dilo en una línea: "va en X porque Y".
3. **Buscar antes de escribir.** Busca la regla y sus sinónimos en todo el repositorio de skills (no solo en la skill que crees que toca). Anota cada sitio donde ya aparece y si dice lo mismo, algo parecido o lo contrario.
4. **Proponer y esperar.** Enseña a la persona, antes de editar: dónde va, el texto nuevo o el cambio, qué copias se consolidan y qué otros ficheros se ven afectados. Espera su "adelante". Un cambio de una línea en un sitio evidente puede seguir sin esperar, diciéndolo.
5. **Aplicar en una rama.** Escribe la regla una vez; donde antes estaba repetida, deja una referencia. Si la regla es importante, añade su casilla en "Antes de terminar" y su error en "Errores comunes" de la skill que la aplica. Si cambia cuándo se usa la skill, ajusta la `description`. **Si el cambio afecta a la metodología o añade algo importante** (un paso, una puerta, una skill o una reference nueva, una regla que cambia cómo se trabaja), actualiza también `CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md`: la ficha del paso, el diagrama, el mapa de references, los conceptos y, si aplica, una frase que lo resuma.
6. **Repasar la coherencia.** Ejecuta `bash scripts/check-skills.sh` (las comprobaciones mecánicas; el hook de commit las repite y bloquea si fallan) y las de criterio de `references/coherence-checks.md` (referencias rotas, tamaños, términos prohibidos, contradicciones, numeración y documentos del pipeline) y enseña su salida real.
7. **Informar y publicar.** Rellena el informe (qué se cambió, dónde y por qué, qué más se tocó, qué comprobaciones pasaron). **Un solo commit por PR:** todos los cambios de la rama van en un único commit (si hay que corregir algo antes de subir, se enmienda ese commit; si la rama debe ponerse al día con la principal antes de subir, se rebasa, no se fusiona, para no añadir otro commit). Commit y PR solo con aprobación expresa; la persona revisa y fusiona. **Antes de cada push, comprueba con la herramienta que la PR de la rama sigue abierta** (si se fusionó, rama nueva y PR nueva).

## Auditoría completa (periódica)

Además de cada cambio, revisa todo el repositorio de skills cuando la persona lo pida, en cada replanificación (`plan-project-roadmap`, paso "Mejora el proceso") o tras unos diez cambios. Es lo mismo que el paso 6, pero leyendo cada `SKILL.md` entero y buscando también: reglas que nadie aplica, pasos que se solapan entre skills, checklists que han crecido demasiado y huecos del ciclo de vida. Devuelve una lista priorizada de mejoras; no aplica nada sin aprobación.

## Antes de terminar

**Siempre**

- [ ] La regla está escrita en una frase, con su motivo y su alcance.
- [ ] Se buscó en todo el repositorio antes de escribir, y no quedan copias que digan cosas distintas.
- [ ] El sitio elegido sigue la tabla de `references/placement.md`, y el informe dice por qué.
- [ ] La persona vio la propuesta antes de editar (salvo un cambio de una línea evidente, avisado).
- [ ] Las comprobaciones de coherencia se ejecutaron y su salida está en el informe.
- [ ] No hay nombres de empresas, productos, repos ni personas fuera de ejemplos marcados.
- [ ] La rama tiene un solo commit y nada se commiteó ni se publicó sin aprobación.

**Según el caso**

- [ ] Si la regla es importante: tiene su casilla y su error común en la skill que la aplica.
- [ ] Si cambia el orden o las salidas del ciclo: actualizados `AGENT-PROCESS-GUIDE.md`, `README.md` y `README_ES.md`.
- [ ] Si afecta a la metodología o añade algo importante: actualizado `CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md` (ficha del paso, diagrama, mapa de references, conceptos y la frase que lo resume, si aplica).
- [ ] Si se puede comprobar con un comando: hook propuesto.

## Errores comunes

- Añadir la regla en la skill que se está usando sin buscar si ya existe en otra.
- Copiar la misma regla en varias skills "para que no se olvide".
- Convertir en regla de todas las skills una preferencia de un proyecto.
- Meter procedimientos largos en `SKILL.md` en lugar de en `references/`.
- Dar el cambio por bueno sin ejecutar las comprobaciones.
- Arreglar de paso otras cosas que nadie pidió.
- Escribir la regla comentando lo que cambió respecto a la versión anterior, en vez de describir cómo es ahora.
- Subir una rama con varios commits, o fusionar la principal en ella antes de subir en lugar de rebasar.

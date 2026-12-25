---
name: review-and-qa
description: 'Review. Entre Build y Pilot, por historia: revisión crítica de un agente juez, revisión de código de otro agente con contexto limpio y QA manual de la persona. También revisa un cambio suelto (diff, commit, rama o PR) solo con la revisión de código. Cargar con "review", "revisa estos cambios", "revisión crítica", "guion de QA", o al terminar una historia. No arregla nada.'
---

# Review: comprobar lo construido con ojos nuevos

**Objetivo:** que nadie tenga que fiarse de un "ya funciona". Quien construye no se juzga a sí mismo: lo hacen dos agentes nuevos y la persona.
**Entrada:** el diff, los criterios de aceptación y los documentos del proyecto (spec, arquitectura, constitución y guía raíz, si existen).
**Salida:** hasta tres documentos en `docs/<feature>/review/`, según lo que se pida.
**No hace:** arreglar el código, decidir qué se arregla, ejecutar los controles de calidad de Build ni publicar. Los arreglos, los commits y la PR son de `build-implementation`.

## Principios

Aplica los **principios comunes** de `../AGENT-PROCESS-GUIDE.md`.

## Qué revisión toca

Haz solo lo que se pide.

| Situación | Qué se hace | Lee |
|---|---|---|
| Te piden revisar un cambio ("review", "revisa estos cambios", una PR) | Solo la revisión de código | `references/code-review.md` |
| Eres el agente nuevo al que han encargado la revisión de código | Solo esa revisión | `references/code-review.md`, y ninguna otra guía de esta tabla |
| Eres el agente juez de la revisión crítica | Solo contestar sus preguntas | `references/critical-review.md` |
| Te piden un guion de QA o probar algo a mano | Solo la revisión manual | `references/manual-review.md` |
| Termina una historia, o un tramo crítico | La fase completa, en el orden de abajo | Cada guía, al llegar a su paso |

## La fase completa, en cada historia

Empieza con las pruebas, el lint, los tipos y el build en verde. Va antes del último commit de la historia y de fusionar su PR, no una sola vez antes del piloto.

| Orden | Revisión | Quién | Cuándo | Documento (`docs/<feature>/review/`) |
|---|---|---|---|---|
| 1 | Crítica | Agente juez nuevo | Siempre; en un cambio trivial, solo la pregunta 1 | `<historia>-revision-critica.md` |
| 2 | De código | Otro agente nuevo, distinto del juez | Obligatoria en los casos críticos; en el resto se ofrece | `<historia>-revision-codigo.md` |
| 3 | Manual (QA) | La persona | Siempre que haya algo que ver o usar | `<historia>-revision-manual.md` |

**Casos críticos:** la historia toca seguridad o privacidad, escritura o persistencia de datos, llamadas externas o IA, o el diff supera unas 200 líneas.

1. **Revisión crítica.** Lanza el juez y guarda su respuesta sin editarla, desde `assets/critical-review.template.md`. → Lee `references/critical-review.md`.
2. **Revisión de código.** Encárgala con la instrucción completa de la guía y escribe el informe antes de resumírselo a la persona. → Lee `references/launch-code-review.md`.
3. **Arreglos.** Vuelve a `build-implementation` con los problemas del juez y con los hallazgos de código que la persona decida arreglar. Repite las comprobaciones y anota en cada documento qué se resolvió o se descartó, y por qué.
4. **Revisión manual.** Escribe el guion desde `assets/manual-review.template.md` y pídele a la persona que lo ejecute. → Lee `references/manual-review.md`.
5. **Cierre.** Di el estado de los tres documentos y devuelve la historia a `build-implementation` para su informe final, su commit y su PR.

**En un tramo crítico,** propón la revisión de código antes del commit de ese tramo, sin esperar al último. La revisión crítica completa sigue yendo al cierre de la historia.

## Antes de terminar

- [ ] Se hizo solo la revisión que se pidió, o la fase completa si terminaba una historia.
- [ ] Cada agente era nuevo y su línea `Ficheros abiertos:` se comparó con los ficheros prohibidos.
- [ ] La revisión crítica tiene evidencia (o "No aplica" con motivo) y nadie editó las respuestas del juez.
- [ ] En los casos críticos hay revisión de código; su informe está en el fichero, no solo en el chat, y cada hallazgo figura como arreglado o descartado con motivo.
- [ ] El guion manual sigue su plantilla y la persona anotó el resultado, o consta que está pendiente.
- [ ] Ninguna afirmación en presente quedó falsa tras los arreglos.
- [ ] No queda ningún `REVIEW CLAUDE` en el código antes del commit.

## Errores comunes

- Lanzar las tres revisiones cuando solo se pidió revisar un cambio.
- Que quien construyó conteste la revisión crítica, o que el mismo agente haga la crítica y la de código.
- Pasar al revisor de código las conclusiones de quien construyó, o encargársela con una instrucción propia.
- Copiar en la revisión crítica los hallazgos de la revisión de código.
- Aceptar un hallazgo sin verificarlo, o darlo solo en el chat.
- Arreglar o borrar los comentarios `REVIEW CLAUDE` sin que la persona los haya revisado.
- Salirse del formato de las plantillas.

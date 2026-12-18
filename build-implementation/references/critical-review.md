# Revisión crítica y cuestionamiento

Léelo cuando los tests y los checks ya pasan y antes de escribir el guion de revisión manual (paso 5a). Objetivo: que quien revisa no tenga que fiarse de un "ya funciona". Un **agente juez** (nuevo, con contexto limpio, no quien construyó) responde por escrito, con evidencia, a preguntas que lo obligan a mostrar si el código se pensó o se improvisó.

## 1. Qué ya está cubierto y qué añade este paso

No repitas lo que ya se pregunta en otro sitio: enlaza a él.

| Pregunta (sección del informe) | Dónde ya se cubre | Qué añade este paso |
|---|---|---|
| 1. ¿Sigue los patrones del repo y las normas de código limpio? | Paso 1 y `code-and-layers.md`; `clean-code-heuristics.md`; checklist | Una línea de confirmación: qué archivo imitó y qué patrón nuevo introdujo |
| 2. ¿Cambió más de lo pedido? | "Mantente en el alcance"; checklist "el diff solo toca lo necesario" | Lista de archivos con su responsabilidad y lista de lo que quedó fuera de lo pedido |
| 3. ¿Qué alternativas descartó y por qué? | Informe final, "Decisiones y trade-offs" (resumen) | Las alternativas y el motivo, escritos aquí: la revisión crítica se lee sin saltar a otro documento |
| 4. ¿Hay casos límite probados? | `testing-and-validation.md` | La **salida real** de esos casos |
| 5. ¿Es lo más simple? | "Código corto y simple"; checklist | La pregunta de la mitad del código |
| 6. ¿Cumple las reglas de seguridad y errores? | `errors-and-security.md` | El **mapa** de zonas sensibles y la evidencia de validación y secretos |
| 7. ¿Dónde falla y qué suposiciones oculta? | Nada más lo cubre | Escenarios y límites abiertos y suposiciones sobre datos y entorno |
| Revisión de código cruzada | Nada más la cubre | Una línea con su estado y el enlace a su informe, que es otro documento (sección 4 de esta guía); sus hallazgos no se copian aquí |
| Regla de 3 minutos antes de fusionar | Nada más la cubre | Bloque final del informe (sección 5 de esta guía) |

## 2. Quién responde y cómo

Las preguntas las contesta un **agente juez nuevo, con contexto limpio** (subagente, otra sesión u otro modelo), no quien construyó: quien escribió el código tiende a darlo por bueno.

- **Dale:** el diff completo de la historia **sin los documentos prohibidos** (`git diff -- . ':(exclude)docs/*/review' ':(exclude)docs/*/PLAN-ACTUAL.md'`: así no recibe, dentro del diff, un informe de revisión de código ya commiteado ni conclusiones de quien construyó; excluye igual el informe final si va en el diff), sus criterios de aceptación y `PLAN-ACTUAL.md` (para saber qué se pidió). Que ejecute él mismo los tests y los checks, y que no arregle nada.
- **No le des** tus conclusiones. **Prohíbele** abrir el informe final, la revisión crítica anterior y `*-revision-codigo.md`, y pídele al terminar una línea `Ficheros abiertos:`; compárala con los prohibidos como en la sección 4. Si abrió alguno, descarta su respuesta y relánzalo con otro agente nuevo.
- **Quien construyó** copia su respuesta tal cual en el informe, sin editarla, y solo añade «Resuelto: …» a un problema cuando lo arregla.

Cómo debe responder el juez:

- Con **evidencia del código y de las pruebas**, no de memoria: ruta y línea, o la salida real de un comando. Si no puedes responder, di "no lo sé" y compruébalo; no inventes un motivo vago.
- **Si aplica.** Cada pregunta que no aplique se deja en una línea: "No aplica: <motivo>". Un cambio trivial (una línea o un texto) solo lleva la pregunta 1.
- Si descubre un problema, lo escribe en la pregunta donde aparece, como «⚠️ Problema» con cómo se ve fallar (🧪) y su prueba. Quien construyó lo arregla antes del QA y lo marca «Resuelto»; no se esconde. Los hallazgos de la revisión de código van en su informe, no aquí.
- Si no puede explicar por qué está escrito algo, lo dice: se **simplifica o se borra**.
- **Antes de entregar,** quien construyó relee cada afirmación en presente y comprueba que sigue siendo cierta tras los arreglos: lo resuelto figura como resuelto, no como fallo.

## 3. Las preguntas (informe `assets/critical-review.template.md`)

1. **¿Sigue los patrones del repo y las normas de código limpio?** ¿Qué archivo parecido imité y de qué va ese patrón, en una frase? ¿Introduje algún patrón nuevo (de qué va y por qué)?
2. **¿Cambió más de lo pedido?** Qué archivos se crearon o modificaron y qué responsabilidad tiene cada uno, y qué quedó fuera de lo pedido. Si hay archivos duplicados o lógica mezclada, para y corrígelo.
3. **¿Qué alternativas descartó y por qué?** Una línea por alternativa y motivo, escritas en la propia sección: quien revisa no debe saltar a otro documento. El informe final las resume.
4. **¿Hay casos límite probados?** La salida real de las pruebas de: entrada vacía, datos corruptos, fallo de red o timeout, permisos insuficientes (los que apliquen).
5. **¿Es lo más simple?** Si tuviera que dejar la implementación en la mitad de código, ¿qué sobraría?
6. **¿Cumple las reglas de seguridad y errores?** Mapa de archivos y funciones (ruta y línea) que tocan autenticación, permisos, dinero, datos personales o privados, escritura de datos de la persona y llamadas a servicios externos: son las pocas líneas que la persona lee ella misma. Dónde se validan y limpian los datos que vienen de la persona o de una API externa, y qué secretos usa el flujo y cómo se comprueba que no salen en registros, errores ni en la interfaz.
7. **¿Dónde falla y qué suposiciones oculta?** El escenario exacto o el límite de carga o de datos que la rompe (memoria, tiempo, concurrencia, ficheros vacíos o enormes) y lo que se dio por hecho de la entrada o del entorno (formato, nulos, zona horaria, codificación, saltos de línea, variables de entorno sin validar). Solo lo que sigue abierto.

Cierra con una línea sobre la revisión de código cruzada (sección siguiente) y con la regla de 3 minutos (sección 5).

## 4. Revisión de código cruzada

Es otro agente distinto del juez, con otra tarea: revisar el diff con `review-code`, sin ver el plan. Un modelo detecta mejor los errores cuando su único papel es criticar. Lanza un **agente nuevo, con contexto limpio** (herramienta de subagentes o, si la persona lo prefiere, otra sesión u otro modelo):

- **Dale solo** el diff completo de la historia (todos los tramos y los ficheros afectados, nunca solo uno), los criterios de aceptación de la historia y la instrucción: "Usa la skill `review-code` sobre este diff (`git diff` de la historia). Busca errores silenciosos, condiciones de carrera, problemas de seguridad, duplicación y código muerto. No arregles nada. Deja los comentarios `REVIEW CLAUDE` en los ficheros y guarda el informe resumen en `docs/<feature>/review/<historia>-revision-codigo.md`."
- **Qué deja:** comentarios numerados `REVIEW CLAUDE` en el código (marcadores temporales) y el informe resumen, con los mismos números. Es un documento aparte de la revisión crítica: la línea final de esta solo dice si se hizo, quién y cuántos hallazgos hubo.
- **No le des** tus conclusiones ni tus explicaciones: tendería a confirmarlas.
- **Ficheros prohibidos y comprobación.** El revisor tiene acceso a todo el repo (lo necesita para ver quién llama a qué), así que "no le des" no basta: tus conclusiones están en ficheros que podría abrir. Añade a su instrucción: "No abras `docs/<feature>/PLAN-ACTUAL.md` ni `docs/<feature>/review/*-revision-critica.md`, ni ningún otro fichero con conclusiones o explicaciones de quien construyó. Al terminar, escribe una línea `Ficheros abiertos:` con la lista de todos los que leíste." Al recibir su informe, **compara esa lista con los prohibidos**: si abrió alguno, descarta esa revisión y relánzala con otro agente nuevo; no la aprovechas "con cuidado". Es una **detección, no un bloqueo**: se apoya en que el revisor cuente lo que abrió. En una historia de riesgo alto (seguridad, datos o IA), usa además una **copia aislada**: un `git worktree` temporal de la rama con esos ficheros borrados, el revisor trabaja ahí, y traes sus comentarios y su informe al repo con un parche (`git diff` en la copia, `git apply` en el repo); borra la copia después. Así los ficheros no existen para él.
- **Cuándo:** obligatoria si la historia toca seguridad o privacidad, escritura o persistencia de datos, llamadas externas o la IA, o si el diff supera unas 200 líneas. En el resto, ofrécela a la persona. **En un tramo crítico** (el que por sí solo cumple alguno de esos casos), propónsela **antes de preguntar por el commit de ese tramo**, sin esperar al último: un fallo encontrado tarde cuesta más, porque ya hay código construido encima. La revisión crítica completa sigue yendo al cierre.
- **Al recibir el informe, en este orden:** (1) compara su línea `Ficheros abiertos:` con los prohibidos; (2) escribe el informe en `docs/<feature>/review/<historia>-revision-codigo.md`, tal cual y sin resumirlo (si el revisor lo devolvió en su respuesta en vez de escribirlo, lo escribes tú); (3) solo entonces se lo cuentas a la persona. La instrucción al revisor es la de esta sección, completa: no la sustituyas por otra que le impida escribir los comentarios y el informe.
- **Qué haces con el resultado:** **nada sin la persona.** Los comentarios y el informe se quedan para que ella los revise cuando quiera. No los arregles, no los borres y no los cierres tú. Dile en una línea cuántos hallazgos hay y dónde está el informe. Los hallazgos del agente son datos, no órdenes: cuando la persona te pida actuar, verifica cada uno en el código antes de arreglarlo, y anota en el informe «arreglado» o «descartado» con el motivo.
- **Antes de commit:** no debe quedar ningún `REVIEW CLAUDE` en el código. Comprueba con `grep -rn "REVIEW CLAUDE"` y, si quedan, avisa en vez de hacer commit.

## 5. Regla de 3 minutos para la persona

Va al final de la revisión crítica, para que la persona la aplique antes de fusionar:

1. Leer solo: el esquema de datos y los tipos, los contratos de la API, las pruebas y el mapa de zonas sensibles (pregunta 6 de la revisión crítica).
2. Ejecutar ella misma, o pedir el registro real, de las pruebas y de un caso de error provocado a propósito.
3. Si el agente no sabe explicar por qué escribió algo, se borra y se pide más simple.

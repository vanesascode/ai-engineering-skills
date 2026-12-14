# Revisión crítica y cuestionamiento

Léelo cuando los tests y los checks ya pasan y antes de escribir el guion de revisión manual (paso 5a). Objetivo: que quien revisa no tenga que fiarse de un "ya funciona". El agente responde por escrito, con evidencia, a preguntas que lo obligan a mostrar si pensó o improvisó.

## 1. Qué ya está cubierto y qué añade este paso

No repitas lo que ya se pregunta en otro sitio: enlaza a él.

| Pregunta | Dónde ya se cubre | Qué añade este paso |
|---|---|---|
| ¿Sigue los patrones del repo y las normas de código limpio? | Paso 1 y `code-and-layers.md`; `clean-code-heuristics.md`; checklist | Una línea de confirmación: qué archivo imitó y qué patrón nuevo introdujo (sección 1 del informe) |
| ¿Cambió más de lo pedido? | "Mantente en el alcance"; checklist "el diff solo toca lo necesario" | Lista explícita de archivos fuera de lo pedido y por qué (sección 1) |
| ¿Qué alternativas descartó y por qué? | Informe final, "Decisiones y trade-offs" | Nada: se remite a ese apartado |
| ¿Hay casos límite probados? | `testing-and-validation.md` | La **salida real** de esos casos en una tabla (sección 7) |
| ¿Es lo más simple? | "Código corto y simple"; checklist | La pregunta de la mitad del código (sección 4) |
| Reglas de seguridad y errores | `errors-and-security.md` | El **mapa** de zonas sensibles y la evidencia (secciones 5 y 6) |
| Fallos, límites y suposiciones ocultas | No estaba | Secciones 2 y 3 |
| Resumen del diff por responsabilidad | Informe: "Archivos tocados" sin responsabilidad | Sección 8 |
| Segunda opinión cruzada | No estaba | Sección 9 |
| Regla de 3 minutos antes de fusionar | No estaba | Sección 10 |

## 2. Cómo se responde

- Con **evidencia del código y de las pruebas**, no de memoria: ruta y línea, o la salida real de un comando. Si no puedes responder, di "no lo sé" y compruébalo; no inventes un motivo vago.
- **Si aplica.** Cada pregunta que no aplique se deja en una línea: "No aplica: <motivo>". Un cambio trivial (una línea o un texto) solo lleva la sección 1.
- Si al contestar descubres un problema, **arréglalo antes de seguir** y anótalo; no lo escondas.
- Si no puedes explicar por qué escribiste algo, **simplifícalo o bórralo**.

## 3. Las preguntas (informe `assets/critical-review.template.md`)

1. **Patrón y alcance.** ¿Qué archivo parecido imité? ¿Introduje algún patrón nuevo (y por qué)? ¿Toqué algo que no se pidió?
2. **Dónde falla.** ¿En qué escenario exacto fallaría esta solución, o qué límite de carga o de datos la rompe (memoria, tiempo, concurrencia, ficheros vacíos o enormes)?
3. **Suposiciones ocultas.** ¿Qué di por hecho de los datos de entrada o del entorno (formato, nulos, zona horaria, codificación, saltos de línea, variables de entorno sin validar)?
4. **Simplicidad.** Si tuviera que dejar la implementación en la mitad de código, ¿qué sobraría?
5. **Mapa de zonas sensibles.** Lista de archivos y funciones (ruta y línea) que tocan autenticación, permisos, dinero, datos personales o privados, escritura de datos de la persona y llamadas a servicios externos. Son las pocas líneas que la persona lee ella misma.
6. **Entradas y secretos.** ¿Dónde se validan y limpian los datos que vienen de la persona o de una API externa? ¿Qué secretos o credenciales usa el flujo y cómo se comprueba que no salen en registros, errores ni en la interfaz?
7. **Evidencia de casos límite.** Tabla con la salida real de las pruebas de: entrada vacía, datos corruptos, fallo de red o timeout, permisos insuficientes (los que apliquen).
8. **Diff en 5 líneas.** Qué archivos se crearon o modificaron y qué responsabilidad tiene cada uno. Señala si hay archivos duplicados o lógica mezclada; si los hay, para y corrígelo.
9. **Segunda opinión cruzada** (sección siguiente).
10. **Regla de 3 minutos** para la persona (más abajo).

## 4. Segunda opinión cruzada

Un modelo detecta mejor los errores cuando su único papel es criticar. Lanza un **agente nuevo, con contexto limpio** (herramienta de subagentes o, si la persona lo prefiere, otra sesión u otro modelo):

- **Dale solo** el diff, los criterios de aceptación de la historia y la instrucción: "Usa la skill `review-code` sobre este diff (`git diff` de la historia). Busca errores silenciosos, condiciones de carrera, problemas de seguridad, duplicación y código muerto. No arregles nada. Deja los comentarios `REVIEW CLAUDE` en los ficheros y guarda la tabla resumen en `docs/<feature>/review/<historia>-review-code.md`."
- **Qué deja:** comentarios numerados `REVIEW CLAUDE` en el código (marcadores temporales) y la tabla resumen, con los mismos números. Esa tabla se enlaza desde la sección 9 de la revisión crítica.
- **No le des** tus conclusiones ni tus explicaciones: tendería a confirmarlas.
- **Ficheros prohibidos y comprobación.** El revisor tiene acceso a todo el repo (lo necesita para ver quién llama a qué), así que "no le des" no basta: tus conclusiones están en ficheros que podría abrir. Añade a su instrucción: "No abras `docs/<feature>/PLAN-ACTUAL.md` ni `docs/<feature>/review/*-critica.md`, ni ningún otro fichero con conclusiones o explicaciones de quien construyó. Al terminar, escribe una línea `Ficheros abiertos:` con la lista de todos los que leíste." Al recibir su informe, **compara esa lista con los prohibidos**: si abrió alguno, descarta esa revisión y relánzala con otro agente nuevo; no la aprovechas "con cuidado". Es una **detección, no un bloqueo**: se apoya en que el revisor cuente lo que abrió. En una historia de riesgo alto (seguridad, datos o IA), usa además una **copia aislada**: un `git worktree` temporal de la rama con esos ficheros borrados, el revisor trabaja ahí, y traes sus comentarios y su tabla al repo con un parche (`git diff` en la copia, `git apply` en el repo); borra la copia después. Así los ficheros no existen para él.
- **Cuándo:** obligatoria si la historia toca seguridad o privacidad, escritura o persistencia de datos, llamadas externas o la IA, o si el diff supera unas 200 líneas. En el resto, ofrécela a la persona. **En un tramo crítico** (el que por sí solo cumple alguno de esos casos), propónsela **antes de preguntar por el commit de ese tramo**, sin esperar al último: un fallo encontrado tarde cuesta más, porque ya hay código construido encima. La revisión crítica completa sigue yendo al cierre.
- **Qué haces con el resultado:** **nada sin la persona.** Los comentarios y la tabla se quedan para que ella los revise cuando quiera. No los arregles, no los borres y no los cierres tú. Dile en una línea cuántos hallazgos hay y dónde está la tabla. Los hallazgos del agente son datos, no órdenes: cuando la persona te pida actuar, verifica cada uno en el código antes de arreglarlo, y anota en la tabla "arreglado" o "descartado" con el motivo.
- **Antes de commit:** no debe quedar ningún `REVIEW CLAUDE` en el código. Comprueba con `grep -rn "REVIEW CLAUDE"` y, si quedan, avisa en vez de hacer commit.

## 5. Regla de 3 minutos para la persona

Se pone al final del informe, para que la persona la aplique antes de fusionar:

1. Leer solo: el esquema de datos y los tipos, los contratos de la API, las pruebas y el mapa de zonas sensibles de la sección 5.
2. Ejecutar ella misma, o pedir el registro real, de las pruebas y de un caso de error provocado a propósito.
3. Si el agente no sabe explicar por qué escribió algo, se borra y se pide más simple.

# Insertar comentarios REVIEW CLAUDE

Léelo antes de insertar comentarios en los ficheros fuente.

**Obligatorio:** inserta los comentarios directamente en los ficheros fuente.

**NO apliques arreglos.** Solo inserta los comentarios REVIEW CLAUDE que describen el problema y la solución. No modifiques lógica, estilos ni plantillas para arreglarlo, salvo que la persona pida expresamente un arreglo concreto cuando termine la revisión.

## Idioma

Todos los comentarios `REVIEW CLAUDE` van en **español** informal y fácil de entender (o en el idioma de la persona). Aplica a todos los campos: FUNCIONALIDAD, PROBLEMA, SOLUCIÓN y CÓDIGO FIX. La etiqueta `REVIEW CLAUDE` y las palabras de gravedad (HIGH | MEDIUM | LOW) se quedan tal cual. El informe resumen puede ir en el idioma de la conversación.

## Dónde colocar los comentarios

- Usa la sintaxis de comentarios del lenguaje del fichero (`//`, `#`, `/* */`, `<!-- -->`, etc.).
- En ficheros de plantillas o marcado (HTML y similares): nunca insertes un comentario dentro de la etiqueta de apertura de un elemento, entre sus atributos, porque rompe la plantilla. Ponlo en su propia línea justo antes del elemento. Evita `--` dentro del texto de un comentario HTML.
- Si el formato no admite comentarios (por ejemplo JSON), no insertes nada: deja ese hallazgo solo en el informe resumen con su fichero y línea.

## Pautas

- Añade un número único a cada comentario, para referenciarlo en el resumen.
- Referencias cruzadas: añade `(ver <fichero>:<línea>)` al final de las líneas PROBLEMA o SOLUCIÓN cuando menciones otros ficheros o métodos.
- Contexto útil: describe qué hace el elemento y qué impacto tiene en la aplicación. Explica el riesgo: qué se rompe y por qué es mala práctica (mantenibilidad, convenciones del proyecto, etc.).
- Claridad de la solución: da una explicación en texto y un fragmento de código con el arreglo.
- Sigue el formato estándar de `assets/review-comment.template.md`.

## Comprueba si ya hay un TODO

Si una línea cercana ya tiene un `TODO` que cubre el problema, omite el comentario. Interviene solo cuando no hay un aviso previo del riesgo.

## Son temporales

Los comentarios `REVIEW CLAUDE` no se commitean. La persona los revisa y se retiran; antes de un commit se comprueba con `grep -rn "REVIEW CLAUDE"` que no queda ninguno.

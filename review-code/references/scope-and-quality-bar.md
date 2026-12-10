# Alcance y nivel de calidad

Léelo antes de decidir qué hallazgos reportar.

## Alcance: solo lo que introduce el cambio revisado

NO reportes, ni insertes comentarios sobre, problemas, limitaciones u olores que ya existían antes del commit o del diff revisado.

- Antes de plantear un hallazgo, mira las líneas con `-` y el código anterior (`git show <commit>^:<fichero>`).
- Si el comportamiento ya estaba y el cambio ni lo introduce ni lo empeora, déjalo fuera.
- Un hallazgo está en alcance solo si el diff lo añade, lo empeora o rompe algo que funcionaba.
- Si dudas de si ya existía, verifícalo antes de reportar.
- Los problemas previos no cuentan, incluido el código que el commit solo reformatea o mueve.

## Nivel de calidad: comentarios prácticos, sin ruido

1. **Lee primero lo que se pedía.** Si hay una historia, un ticket, una spec o la descripción del commit, compara el diff contra ello antes que nada. Lo que se pedía y falta en el diff es el hallazgo de más valor. También cuenta lo contrario: alcance añadido que nadie pidió.
2. **Verifica antes de reportar.** Abre el código de alrededor y a quien lo llama. No reportes solo por las líneas del diff; confirma que el escenario es alcanzable (el camino de uso, quien llama, los datos que existen). Si no puedes confirmarlo, descártalo o di expresamente que no está verificado.
3. **La gravedad debe reflejar el impacto real.**
   - HIGH: pérdida de datos, caída, resultado erróneo o fallo de seguridad en un flujo normal.
   - MEDIUM: comportamiento incorrecto en un escenario plausible.
   - LOW: mantenibilidad o código limpio.
   - No la infles: un riesgo que necesita una condición muy improbable (ediciones manuales de la base de datos, garantías teóricas de orden) es LOW como máximo.
4. **Limita el ruido.** Como mucho unos 6 u 8 hallazgos por revisión. Une los relacionados en uno. Omite el estilo puro que arregla un formateador o un linter, salvo que sea escandaloso (entonces, un único comentario por fichero).
5. **Los problemas previos no cuentan** (ver alcance arriba).
6. **Busca siempre estos problemas prácticos de código limpio** cuando el diff los introduzca:
   - Código eliminado que no tiene que ver con la tarea (código comentado borrado, trabajo pendiente, ficheros ajenos).
   - Dependencias ocultas entre llamadas (un método que solo funciona si otro se ejecutó antes; volver a consultar datos que quien llama ya tiene).
   - Tipos sueltos o sin tipar donde el proyecto exige tipos, bloques duplicados, trabajo costoso repetido en un camino caliente, entradas sin límites ni validación.
   - Cambios de datos o de esquema (scripts, valores nuevos de un enumerado) que solo existen en un ticket y no en el repositorio, o que no migran los datos existentes.
   - Controles debilitados: un linter, una prueba o un chequeo apagados, saltados o ablandados para que pase.
   - Marcadores o ficheros que no deben entrar (secretos, datos personales, ficheros de entorno).
7. **Sé honesta con la confianza.** En el informe final, di qué hallazgos están verificados y cuáles son sospechas. Nunca presentes una suposición como un hecho.
8. **Explica con sencillez.** Escribe los comentarios para alguien que no leyó el ticket: di qué hace el código, qué sale mal y una forma concreta de verlo (si es de interfaz, con los pasos). Escribe completas las siglas y los términos del dominio la primera vez que aparezcan.

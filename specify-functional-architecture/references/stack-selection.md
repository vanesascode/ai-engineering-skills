# Elección del stack: criterios, análisis de mercado y ecosistemas nuevos

Léelo en el paso 4 cuando el repo **no** fija el stack (proyecto nuevo o pieza nueva). Si el repo ya lo fija, escribe `[Heredado del repo]` y no lo discutas. Cada elección no obvia lleva una ADR (variante "stack" de `assets/ADR.template.md`). La decisión es de la persona: tú propones, con recomendación, pros y contras.

## 0. Antes de decidir nada: propón opciones, conversa y decide con la persona

El stack no se escribe de golpe. **Antes de rellenar la sección "Stack y entorno" de `ARCHITECTURE.md`, al empezar el proyecto, presenta a la persona un abanico de opciones para cada aspecto**, para conversar cada elección con criterio y no descubrir después que se dio una por sentada.

1. **Lista los aspectos que hay que decidir** (los de la tabla de `ARCHITECTURE.md` §7): lenguaje y framework del servidor, framework de la interfaz, editor o librerías clave del dominio, almacenamiento, despliegue, secretos, y las herramientas de calidad: linter y formato, comprobador de tipos, pruebas del servidor y de la interfaz, integración continua, observabilidad y gestor de paquetes. **No te saltes las herramientas pequeñas** (por ejemplo, el comprobador de tipos): también se eligen, no se heredan de la costumbre. Incluye siempre la **decisión del hook de commit** (ninguno, hook de Git que ejecuta el comando `check`, o un gestor de hooks) y de la integración continua: son lo que hace cumplir de forma mecánica que los checks no se salten (ver `build-implementation/references/quality-gates.md`).
2. **Para cada aspecto, de 2 a 3 opciones** (siempre la tradicional y, si existe, una emergente), con pros y contras en una tabla corta, tu recomendación y en qué circunstancia recomendarías la otra. Aplica los criterios de abajo; resume el análisis de mercado en una o dos líneas por opción, con fuentes con fecha.
3. **Pregunta lo que condiciona** antes de recomendar (por ejemplo el editor que usa la persona, lo que ya domina, su objetivo profesional): una recomendación sin ese dato es una suposición.
4. **Presenta los aspectos agrupados**, no uno por uno en una lista infinita: primero los que condicionan a los demás (lenguaje, framework), después los dependientes (herramientas de calidad). Las decisiones de herramientas pequeñas se pueden proponer en bloque con una recomendación por defecto que la persona acepta o cambia.
5. **Anota cada decisión** con la fecha, quién la tomó y, si cambia, qué la cambió. Una elección sin comparación se marca `[Propuesta]` y la persona puede pedirla: no se da por cerrada.
6. **Solo cuando la persona haya decidido** se escribe la sección 7 y las ADR.

## 1. Criterios, por orden de peso

| # | Criterio | Qué se pregunta |
|---|---|---|
| 1 | **Encaje con los límites** | ¿Cumple coste, privacidad y quién lo mantiene (Discover y brief) y la constitución? Si no, se descarta sin evaluar el resto |
| 2 | **Encaje con el problema** | ¿Resuelve lo que exige la spec (editor, audio, volumen, tiempo real...)? ¿Lo hace de serie o hay que construirlo? |
| 3 | **Madurez** | Años en producción, versión estable, ritmo de lanzamientos y compatibilidad entre versiones |
| 4 | **Salud del proyecto** | Número de personas que lo mantienen, empresa o financiación detrás, actividad reciente, qué pasa si desaparece quien lo lleva |
| 5 | **Ecosistema y soporte** | Librerías, documentación, respuestas disponibles, facilidad de encontrar a quien lo conozca |
| 6 | **Coste de salida** | Cuánto costaría cambiarlo si sale mal (datos, código, formación) |
| 7 | **Curva de aprendizaje y encaje con la persona** | ¿Quién lo mantiene lo domina o puede dominarlo a tiempo? ¿Encaja con su objetivo profesional? |

Un criterio que no aplica se marca "no aplica", no se borra.

## 2. Análisis de mercado (obligatorio y acotado)

1. **De 2 a 3 candidatos, no más.** Incluye siempre la opción tradicional o conocida y, si existe, la emergente.
2. **Busca en fuentes con fecha y cítalas:**
   - Encuestas de desarrolladores (por ejemplo la de Stack Overflow) y estudios de tendencia.
   - Repositorio y registro de paquetes: descargas, estrellas, issues abiertos y cerrados, última publicación, frecuencia de versiones.
   - Documentación y notas de versión oficiales; política de soporte y de compatibilidad.
   - Casos de uso públicos y quién lo usa en producción.
3. **Etiqueta el origen:** `[Verificado]` (fuente oficial o dato comprobable, con fecha), `[Doc]` (documentación o artículo sin comprobar) y `[Supuesto]`. Las opiniones de blogs y foros se marcan como tales.
4. **La popularidad no decide por sí sola.** Que algo esté de moda no responde a los criterios 1, 2 y 6; que sea muy conocido no significa que encaje.
5. **Si las fuentes se contradicen**, dilo y di cuál pesa más y por qué.
6. **Versiones:** se comprueban en la fuente oficial, con fecha, nunca de memoria (regla de `SKILL.md`, paso 4).

## 3. Regla del ecosistema nuevo

Una tecnología emergente (menos rodada que la tradicional) entra **solo si se cumple todo esto**:

- **Resuelve algo que la tradicional no puede o hace claramente peor**, y se demuestra con un caso medible, no con entusiasmo ni con la fuerza de la tendencia.
- **Coste de salida acotado:** se puede sustituir sin reescribir todo.
- **Aislada en una pieza** (un módulo o componente con interfaz pequeña), no repartida por todo el sistema.
- **Prueba de concepto corta** dentro del esqueleto andante (`plan-backlog`) antes de comprometerse; si falla, se vuelve a la opción tradicional.
- **La ADR dice qué la haría reabrir** (por ejemplo, un bloqueo que no se resuelve en N horas, o que el proyecto se deje de mantener).
- **La decide la persona**, con tu recomendación, pros y contras y cuándo recomendarías la otra opción.
- **Una apuesta nueva por proyecto como máximo**, para no apilar varias tecnologías sin rodaje a la vez.

Si no se cumple alguna, se elige la tradicional y se anota la emergente como "vigilada" en la ADR con la condición para revisarla.

## 4. Formato de la ADR de stack

Usa la variante "stack" de `assets/ADR.template.md`: tabla con una fila por criterio y una nota por candidato (por ejemplo "cumple / cumple con reservas / no cumple" con una frase), fuentes y fechas, regla del ecosistema nuevo si aplica, y la decisión con su recomendación.

## Errores comunes

- Escribir el stack entero sin conversar las opciones con la persona, o proponer una sola opción por aspecto.
- Heredar una herramienta menor (tipos, linter) por costumbre, sin compararla.
- Recomendar sin preguntar lo que condiciona (editor, lo que domina la persona).
- Elegir por moda o por lo último que se leyó.
- Elegir solo lo conocido sin mirar si hay algo que resuelve mejor el problema.
- No comprobar la salud del proyecto (mantenedores, actividad) ni el coste de salida.
- Apilar varias tecnologías nuevas en un mismo proyecto.
- Escribir versiones y estadísticas de memoria.

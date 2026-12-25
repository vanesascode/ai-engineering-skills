---
name: after-task-learning
description: 'Revisión de aprendizaje que convierte código en una lección reutilizable. Modo conversación: el trabajo de esta conversación. Modo funcionalidad: una funcionalidad existente en los repos indicados. Escribe un documento de aprendizaje (flujos, decisiones, principios, alternativas) y luego responde preguntas. Usar con "after task", "/after-task-learning" o "documento de aprendizaje".'
---

# After task: revisión de aprendizaje

Objetivo: convertir código en un documento que la persona pueda reutilizar en tareas parecidas (misma solución, patrones, diseño).

## Modos

Elige el modo según la petición:

- **Modo conversación (por defecto).** La persona pide la revisión sin nombrar ninguna funcionalidad: el tema es el trabajo hecho en esta conversación.
- **Modo funcionalidad.** La persona nombra una funcionalidad y los repos donde vive (por ejemplo "analiza la funcionalidad X en los repos A y B"): el tema es esa funcionalidad tal como existe hoy en el código, la hayamos construido o no en esta conversación. Si el nombre de la funcionalidad o los repos no están claros, pregunta antes de empezar.

En modo funcionalidad:
- Explora tú los repos indicados (busca por el nombre de la funcionalidad y sigue rutas, endpoints, servicios, entidades, tablas, eventos, variables de entorno y pantallas del frontal de punta a punta). Lee el código real, no adivines. Para un barrido amplio por muchos ficheros, puede ayudar un subagente Explore.
- No uses la conversación como fuente, solo el código, los scripts SQL, la configuración y las pruebas. El historial de git sirve para entender por qué cambió algo, pero sin escribir en el documento nombres de ramas ni números de ticket.
- Adapta las secciones: "Step by step" pasa a "How it works, step by step" (el recorrido completo por la funcionalidad, capa por capa, más su puesta en marcha: tablas, variables de entorno, dependencias); "Decisions taken" pasa a "Design decisions visible in the code" (deduce la decisión del código y di que es una deducción cuando el motivo no está escrito en ningún sitio); "Tests" describe las pruebas que existen, o indica que no hay.
- Todo lo demás (diagramas, tareas parecidas, conclusiones, revisión de principios, alternativas mejores, aclaraciones) se queda igual.

El propósito real es aprender: la persona hace estas tareas en proyectos reales, pero los documentos existen para que sea mejor programadora y arquitecta de software. El proyecto importa poco; importa el conocimiento que se traslada a cualquier otro. Escribe cada sección pensando en eso.

El documento se crea desde el principio y la persona lo lee ahí, no en el terminal: leer análisis largos entre turnos de conversación es difícil. El terminal solo lleva mensajes cortos.

Trabaja en tres fases, por orden.

## Fase 1: analizar y crear el documento enseguida

En modo conversación, revisa toda la conversación, los cambios reales de código y los comandos ejecutados. En modo funcionalidad, explora los repos indicados como se describe arriba. En ambos casos, verifica en el código antes de afirmar nada (no te fíes solo de la memoria de la conversación). Después **escribe el documento de inmediato**, con todas las secciones de abajo, sin imprimirlas antes en el terminal.

- **Ubicación:** la carpeta que contiene `skills/` (créala si no existe; no sobrescribas un fichero existente, compruébalo antes).
- **Nombre del fichero:** `YYYY-MM-DD-<titulo-generico-de-la-funcionalidad-en-kebab-case>.md` con la fecha de hoy. El nombre sale del título genérico de la sección 0 (el patrón reutilizable), no de nombres de negocio ni de producto, para que la persona lo encuentre por lo que hace (por ejemplo `2026-11-26-public-form-by-token-with-provisional-files-and-vault-transfer.md`).
- **El documento se escribe siempre en inglés,** sea cual sea el idioma de la persona o de la conversación. Las aclaraciones añadidas en la fase 2 también se escriben en inglés en el documento (las respuestas del terminal pueden ir en el idioma de la persona).
- Los diagramas se quedan como texto (ASCII o Mermaid) para que el fichero se vea en cualquier sitio.
- No incluyas nunca secretos, tokens ni contraseñas.

Estructura del documento, por este orden (los títulos van en inglés, porque el documento es en inglés):

0. **Feature title (antes del primer diagrama).** Un título genérico corto y una o dos líneas que resuman la funcionalidad como patrón técnico reutilizable, SIN atarla a los nombres de negocio o dominio del proyecto (por ejemplo "Public form by one-time token with provisional file storage and later move to a document vault", no "Customer onboarding in <nombre del producto>"). Sirve para que la persona reconozca rápido, en el futuro, cuándo se aplica este conocimiento. Añade una línea "Use this when:" con 2 o 3 situaciones en términos genéricos. Después, la fecha, los repos implicados y un resumen de un párrafo.
1. **Business rules flow.** Un diagrama sencillo (ASCII o Mermaid) de las reglas de negocio que se pidió implementar a lo largo de la conversación: actores, disparadores, estados, condiciones, resultados.
2. **Technical flow.** Un diagrama de lo construido: capas y repos tocados (frontal, backend, proxy, base de datos, Kafka, servicios externos), cómo se mueven los datos entre ellos y el orden de las llamadas.
3. **Step by step, in detail.** Todo lo hecho para completar la tarea, por orden. Cubre cada elemento que aplique:
   - Código escrito (muestra los bloques clave, con la ruta del fichero y por qué existe cada uno)
   - Ficheros creados, modificados o borrados, por repo
   - Aplicaciones, paquetes y herramientas instaladas (nombre, versión, por qué)
   - Variables de entorno añadidas o cambiadas (nombre, dónde, para qué, nunca valores secretos reales)
   - Tablas, columnas, índices, scripts o cambios de datos en la base de datos (y qué script SQL se ejecutó)
   - Endpoints, DTO, rutas, guards, permisos, roles
   - Cambios de configuración, build, Docker, CI o despliegue
   - Pruebas escritas o ejecutadas, y cómo se verificó
   - Comandos usados, errores encontrados y cómo se arreglaron
   - Cualquier otra cosa relevante (piensa en más: feature flags, migraciones, mocks, datos semilla, logs, rendimiento, seguridad)
4. **Decisions taken.** Una lista de cada decisión, las alternativas que había y por qué se eligió la final (compromisos, restricciones, reglas del proyecto). Usa una tabla: Decision | Alternatives | Why this one.
5. **Similar future tasks.** Una lista de otras tareas que la persona podría encontrar y que necesiten una solución parecida, cada una con una línea sobre qué se puede reutilizar y qué cambia.
6. **General learning conclusions.** Una lista de lecciones y patrones que valen para situaciones parecidas más allá de esta tarea (patrones de diseño, trampas, listas de comprobación, reglas prácticas).
7. **Design principles review.** Cómo el código de esta tarea siguió o incumplió cada uno de estos principios, con ejemplos concretos del código (fichero o función, qué se hizo, por qué respeta o viola el principio):
   - SOLID, uno por uno: responsabilidad única, abierto/cerrado, sustitución de Liskov, segregación de interfaces, inversión de dependencias.
   - Domain-Driven Design (entidades, objetos de valor, agregados, servicios de dominio, contextos acotados, lenguaje ubicuo), donde aplique.
   - Clean Architecture / capas (dirección de las dependencias, reglas de negocio separadas de los frameworks, de la base de datos y del transporte), donde aplique.
   Sé honesta: si un principio no se siguió o no aplicaba, dilo y explica por qué (por ejemplo porque el código existente tiene sus propias convenciones).
8. **How it could have been done differently and better.** Diseños o implementaciones alternativas más limpias, simples, seguras, escalables o fáciles de probar, aunque no fueran posibles en este proyecto. Para cada una: qué cambiaría, qué mejoraría y qué costaría. Si el trabajo ya era una buena solución, dilo en vez de inventar mejoras.
9. **Clarifications.** Empieza vacía ("None yet"); la rellena la fase 2.

Escribe para alguien que aprende: explica el "por qué" de cada paso y nombra el patrón cuando lo haya.

**Filtro de contenido.** El documento existe para enseñar, no para gestionar el proyecto. NO incluyas contenido de gestión: nombres de ramas o estado de git, tickets, lo que está pendiente o sin hacer, lo que no se pudo verificar, preguntas abiertas para el negocio, estado del despliegue o quién tiene que hacer qué. Incluye solo conocimiento que siga valiendo cuando el proyecto se olvide: patrones, diseño, técnica, razonamiento, trampas y lecciones. Si un problema enseña algo (por ejemplo un bug que reveló una trampa), inclúyelo como lección, no como tarea pendiente.

**Explica cada término técnico la primera vez que aparece en cada sección.** Siempre que cites un nombre de código (función, método, clase, servicio, módulo, constante, variable, DTO, guard, endpoint, cabecera, tabla, columna, variable de entorno, fichero, paquete...), pon justo al lado, entre paréntesis, qué es y qué hace o para qué sirve. Ejemplo: "Quité `sendInvitationEmail` (un método del servicio de invitaciones que construía el correo y lo enviaba por el proveedor de correo, para que el cliente recibiera el enlace al formulario)". No des por hecho que la persona lo recuerda. Lo mismo vale para términos como `x-api-key`, HMAC, presigned URL o DTO: explícalos en una frase corta la primera vez que se usan.

Cuando el fichero esté escrito, dile a la persona en el terminal solo la ruta completa del fichero y un resumen de dos o tres líneas de lo que contiene. No pegues el documento en el terminal.

## Fase 2: preguntas

Pide a la persona que lea el documento y diga qué partes no entiende. Responde cada pregunta en el terminal, con claridad y con ejemplos de esta tarea, y **actualiza el documento justo después de cada respuesta**:

- Añade la aclaración en la sección "Clarifications".
- Donde sea relevante, añádela también dentro de la sección a la que pertenece, marcada como "Clarification".
- Si la pregunta muestra que algo del documento estaba mal o confuso, corrígelo ahí y dilo.

Repite hasta que la persona no tenga más preguntas. No la empujes a terminar.

## Fase 3: cierre

Cuando la persona no tenga más preguntas, dile si el documento está listo (di qué está sólido y qué, si algo, aún parece frágil). Haz los últimos ajustes y da la ruta completa del fichero una vez más.

## Reglas

- Verifica primero en el código; si el código y la conversación no coinciden, fíate del código y dilo.
- No inventes hechos sobre lo que se hizo. Si algo no se sabe, dilo.
- No añadas nada al área de preparación ni hagas commit.
- En los fragmentos de código, añade comentarios cortos en línea donde ayuden a entender un paso. Donde un comentario no ayude, explica qué hace el código en el texto junto al fragmento.

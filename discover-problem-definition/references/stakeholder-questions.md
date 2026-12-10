# Preguntas para las personas que conocen el problema

Discover se apoya en lo que dicen las personas que viven el problema: quien lo pide (patrocinador o cliente), quienes lo sufren (usuarios) y quienes lo conocen por dentro (operaciones, soporte, legal, datos). Quien redacta (tú o el agente) **no debe inventar** el proceso real, las reglas ni las cifras. Esta batería sirve para **hacerles las preguntas a esas personas**, recoger sus respuestas y rellenar `DISCOVERY.md` con ellas.

## Cómo usarla

0. **Empieza por lo que ya te contaron.** Pide a la persona que usa la skill un resumen de lo que le explicó el cliente: su negocio, lo que quiere (que puede no ser lo que necesita), el contexto, quién interviene, plazos, lo que ya probaron. Haz primero solo las preguntas necesarias para entenderlo. Con ese resumen:
   - **Adapta la batería:** quita lo ya respondido, reformula las preguntas con el vocabulario y los ejemplos del cliente (su proceso, sus sistemas, sus cifras) y añade las que el resumen deja abiertas.
   - **Contrasta pedido y necesidad:** si lo que pide parece una solución ("quiero una app que..."), anota la necesidad que intuyes detrás como `[Supuesto]` y dedica preguntas a comprobarla (preguntas 1, 3, 5 y 6 de la batería).
   - **Señala contradicciones o huecos** del resumen antes de enviar nada.
   - Muestra a la persona el cuestionario adaptado y espera su visto bueno antes de que lo envíe.
1. **Decide a quién preguntar cada bloque.** Un mismo bloque casi nunca lo contesta una sola persona: el patrocinador sabe el porqué y el dinero; el usuario sabe cómo se trabaja de verdad; operaciones o legal saben las excepciones y las normas. Si el cliente es la propia persona que usa la skill (proyecto propio), pregúntale directamente.
2. **No preguntes tú en su lugar.** Si es otra persona, entrega los bloques que le tocan como cuestionario (formato abajo) y espera sus respuestas. Mejor una conversación corta con el usuario real que un formulario largo.
3. **Lee antes lo que ya existe** (documentos, `CLAUDE.md`, código, correos que te den) y quita las preguntas ya respondidas. No repitas a nadie lo que ya contó.
4. **Entrega solo lo que falta**, priorizado: primero las que bloquean (**B**). Más de 15 preguntas a una persona no se contestan.
5. **Registra cada respuesta** con quién la dio y la fecha, y etiquétala `[Verificado]` (persona concreta). Lo que nadie sepa queda como pregunta abierta con responsable (sección 8 de `DISCOVERY.md`), no como supuesto silencioso. Un `[Supuesto]` se marca siempre.
6. **Contrasta.** Si el patrocinador describe el proceso ideal y el usuario describe otro, el real es el del usuario: anota la diferencia, no elijas por el cargo.
7. **Separa el problema de la solución.** Si alguien contesta "necesitamos una app que...", pregunta qué pasa hoy y qué le cuesta; la solución no entra en Discover.
8. **Solo preguntas de Discover.** Almacenamiento, proveedor, formato de datos o pantallas son de Specify; no las incluyas, ni siquiera como abiertas. La restricción de negocio que las condiciona (por ejemplo, "¿pueden salir los datos?") sí se pregunta aquí.

## La batería

**B** = bloquea: sin respuesta no se puede cerrar Discover. "A quién" es una sugerencia.

### Problema y motivación (sección 1)

| # | Pregunta | A quién | Qué rellena |
|---|---|---|---|
| 1 | **B.** ¿Qué es lo que no funciona hoy? Cuéntame el último caso en que pasó. | Usuario | Problema (con ejemplo real) |
| 2 | **B.** ¿Por qué ahora? ¿Qué cambió o qué se espera que ocurra pronto? | Patrocinador | Urgencia y prioridad |
| 3 | **B.** ¿Qué pasa si no se hace nada? ¿Cuánto cuesta (tiempo, dinero, riesgo, clientes)? | Patrocinador | Impacto y si compensa |
| 4 | ¿Se ha intentado resolver antes? ¿Qué pasó? | Patrocinador, usuario | Lecciones y obstáculos |

### Proceso real y actores (secciones 2 y 3)

| # | Pregunta | A quién | Qué rellena |
|---|---|---|---|
| 5 | **B.** Cuéntame paso a paso cómo lo haces hoy, desde que empieza hasta que termina. ¿Qué herramientas, hojas o correos usas? | Usuario | Proceso as-is real |
| 6 | **B.** ¿Dónde pierdes más tiempo o dónde se equivoca la gente? | Usuario | Puntos de dolor |
| 7 | ¿Quién más toca el proceso o recibe el resultado? ¿Hay alguien que "sabe cómo se hace" y no está escrito? | Usuario, operaciones | Actores y conocimiento oculto |
| 8 | ¿Con qué frecuencia ocurre y cuánto trabajo mueve (casos por semana, minutos por caso)? | Usuario | Volumen y línea base |

### Reglas, excepciones y errores (sección 4)

| # | Pregunta | A quién | Qué rellena |
|---|---|---|---|
| 9 | **B.** ¿Qué decisiones se toman en el proceso, quién las toma y con qué criterio? Dame un ejemplo. | Operaciones, usuario | Reglas de negocio |
| 10 | **B.** ¿Qué pasa cuando algo sale mal o no es lo habitual? Dame el último caso raro. | Usuario | Excepciones |
| 11 | ¿Hay normas, contratos o políticas que no se pueden saltar? | Legal, operaciones | Reglas obligatorias y límites |
| 12 | **B (si hay predicción o IA).** ¿Qué es peor: que el sistema deje pasar algo que debía parar, o que pare algo que estaba bien? ¿Quién lo sufre y cuánto cuesta cada error? | Patrocinador, operaciones | Tolerancia por tipo de error |
| 13 | **B (si hay IA).** ¿Hay un mínimo de acierto, un tiempo máximo de respuesta o un presupuesto que no se pueda superar? | Patrocinador | Límites que fija negocio |

### Alcance (sección 5)

| # | Pregunta | A quién | Qué rellena |
|---|---|---|---|
| 14 | **B.** Si solo pudieras tener una cosa en la primera versión, ¿cuál sería? | Usuario, patrocinador | Prioridad y núcleo del MVP |
| 15 | **B.** ¿Qué NO debe hacer la primera versión? ¿Qué puede esperar? | Patrocinador | Fuera de alcance, con motivo |
| 16 | ¿Quién usará la primera versión y quién no, aunque hoy participe en el proceso? | Patrocinador | Alcance de actores |
| 17 | ¿Con qué otros sistemas, hojas o procesos tiene que convivir? | Operaciones, usuario | Dependencias y límites |

### Métricas de éxito (sección 6)

| # | Pregunta | A quién | Qué rellena |
|---|---|---|---|
| 18 | **B.** ¿Cómo sabrías que ha funcionado? ¿Qué número cambiaría? | Patrocinador | Métrica candidata |
| 19 | **B.** ¿Cuánto vale hoy ese número y quién puede confirmarlo? ¿Se mide o habría que medirlo antes? | Patrocinador, operaciones | Línea base y quién la confirma |
| 20 | ¿Qué cifra te haría decir "esto ya compensa"? | Patrocinador | Objetivo aspiracional |

### Restricciones de negocio, glosario y riesgos (secciones 7 y 9)

| # | Pregunta | A quién | Qué rellena |
|---|---|---|---|
| 21 | **B.** ¿Qué datos son confidenciales o personales y no pueden salir de la empresa ni enviarse a un servicio externo? | Legal, datos | Restricción de privacidad `[Global]` |
| 22 | ¿Hay requisitos de idioma, accesibilidad o consentimiento? | Legal, usuario | Restricciones de negocio |
| 23 | ¿Qué palabras usáis para esto? ¿Hay términos que signifiquen cosas distintas según quién hable? | Usuario, operaciones | Glosario |
| 24 | ¿Qué podría salir mal o qué te preocupa? ¿Qué se está dando por hecho? | Todos | Riesgos y supuestos |
| 25 | ¿Quién más debería opinar y no hemos preguntado? | Todos | Actores omitidos |

## Formato para enviar

Para cada persona, copia solo sus bloques y borra lo ya respondido:

```
Asunto: Preguntas para entender <tema>

Hola <nombre>:
Antes de proponer nada quiero entender cómo funciona hoy <tema> y qué
necesitas. No hace falta que sea formal: ejemplos reales valen más que
definiciones. Las marcadas (*) son las más importantes. Si no lo sabes,
dilo y lo anoto como pendiente.

1. (*) <pregunta>
2. (*) <pregunta>
...

No se construye ni se diseña nada todavía.
```

Si la persona prefiere hablarlo, haz la entrevista con las mismas preguntas, toma notas literales de lo que dice (con ejemplos) y devuélveselas para que las confirme.

## Después

Con las respuestas se rellena `DISCOVERY.md`, y se le devuelve a quien decide para que confirme que refleja el problema. Las respuestas que valen para todo el proyecto (privacidad, normas, límites de coste) se marcan `[Global]`.

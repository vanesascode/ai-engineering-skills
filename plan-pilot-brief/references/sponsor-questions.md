# Preguntas para quien decide (patrocinador o cliente)

El brief es una decisión, y normalmente la toma otra persona: el patrocinador o el cliente. Quien redacta (tú o el agente) no debe inventar sus respuestas. Esta batería sirve para **hacerle las preguntas a esa persona**, recoger sus respuestas y rellenar `PILOT-BRIEF.md` con ellas.

## Cómo usarla

0. **Empieza por lo que ya te contaron.** Pide a la persona que usa la skill un resumen de lo que le han dicho quien decide y el equipo (negocio, qué quieren, contexto, plazos, restricciones), además de `DISCOVERY.md`. Con él, **adapta la batería:** quita lo respondido, reformula las preguntas con el vocabulario y las cifras del cliente y añade las que el resumen deja abiertas. Señala contradicciones o huecos antes de enviar. Si lo que piden no coincide con lo que Discover decía que necesitaban, dilo. Muestra el cuestionario adaptado y espera el visto bueno de la persona antes de que lo envíe.
1. **Identifica a quien decide.** Si es la propia persona que usa la skill (proyecto propio), pregúntale a ella directamente. Si es otra, **no preguntes tú en su lugar**: entrega la batería como cuestionario (sección "Formato para enviar") y espera sus respuestas.
2. **Antes de preguntar, lee `DISCOVERY.md`** y quita las preguntas que ya están respondidas allí. No repitas a quien decide lo que ya contó en Discover.
3. **Entrega solo lo que falta**, agrupado y priorizado: primero las que bloquean (marcadas **B**). Un cuestionario de más de 15 preguntas no se contesta.
4. **Registra cada respuesta** con quién la dio y la fecha, y etiquétala `[Verificado]` (dicho por la persona que decide). Lo que no conteste queda como pregunta abierta con responsable (sección 10 del brief); no lo rellenes tú con un supuesto sin marcarlo `[Supuesto]` o `[Propuesta]`.
5. **Si las respuestas se contradicen entre personas** (por ejemplo, negocio dice una cifra y operaciones otra), anótalo y pide a quien decide que resuelva; no elijas tú.
6. **Si responde "no lo sé" o "lo que veas":** es una decisión delegada. Propón una opción con pros y contras (`[Propuesta]`) y pídele que la confirme.

## La batería

**B** = bloquea: sin respuesta no se puede aprobar el brief.

### Decisión y responsabilidad (sección 8 del brief)

| # | Pregunta | Qué rellena |
|---|---|---|
| 1 | **B.** ¿Quién decide si el piloto sigue, se amplía o se para? ¿Hay alguien más que deba aprobar (legal, seguridad, finanzas)? | Responsable de la decisión y aprobaciones |
| 2 | **B.** ¿Para qué fecha necesitas decidir y por qué esa fecha? | Fecha de la puerta 2 |
| 3 | Si no se hace nada, ¿qué pasa y cuánto cuesta no hacerlo? | Motivación y prioridad; sirve para detectar si el piloto compensa |

### Hipótesis y éxito (secciones 1 y 6)

| # | Pregunta | Qué rellena |
|---|---|---|
| 4 | **B.** ¿Qué tendría que pasar, en números, para que digas "esto funciona, seguimos"? | Métrica principal y umbral de aprobado |
| 5 | **B.** ¿Cómo se mide hoy? ¿Qué cifra tienes ahora? ¿Quién la puede confirmar? | Línea base y quién la confirma |
| 6 | ¿Qué resultado te haría decir "no merece la pena", aunque el sistema funcione? | Criterio de Parar y validez de la hipótesis |
| 7 | ¿Qué otras cosas te importan pero no decidirían (secundarias)? | Métricas secundarias |

### Alcance (sección 2)

| # | Pregunta | Qué rellena |
|---|---|---|
| 8 | **B.** Si solo pudiera probarse una cosa, un flujo, un equipo o una persona, ¿cuál sería? | Recortes del alcance |
| 9 | ¿Qué NO debe tocar el piloto bajo ningún concepto? | Fuera de alcance y límites |
| 10 | ¿Quién usará el piloto y quién lo ve sin usarlo (por ejemplo, un jefe que revisa)? | Participantes y exposición |

### Calendario y horas (secciones 3 y 5)

| # | Pregunta | Qué rellena |
|---|---|---|
| 11 | **B.** ¿Desde cuándo y hasta cuándo? ¿Hay fechas fijas (cierres, auditorías, vacaciones, lanzamientos)? | Ventanas de construcción y observación |
| 12 | **B.** ¿Cuántas horas por semana puede dedicar cada participante, y quién lo aprueba? | Horas comprometidas |
| 13 | ¿Hay un periodo en el que no se pueda probar (temporada alta, cierre contable)? | Riesgos de calendario |

### Datos, permisos y privacidad (secciones 4 y 5)

| # | Pregunta | Qué rellena |
|---|---|---|
| 14 | **B.** ¿Qué datos y sistemas necesita el piloto, y quién da el acceso? ¿Cuánto tarda en concederse? | Prerrequisitos y accesos |
| 15 | **B.** ¿Qué datos no pueden salir de la empresa ni enviarse a un servicio externo (personales, de clientes, confidenciales)? | Límites de privacidad y filtro de envío |
| 16 | ¿Hay normativa o política interna que condicione (protección de datos, auditoría, sector regulado)? | Restricciones legales |

### IA, errores y límites (secciones 4 y 6; solo si hay IA)

| # | Pregunta | Qué rellena |
|---|---|---|
| 17 | **B.** ¿Qué es lo peor que podría hacer el sistema? ¿Qué error es inaceptable (tolerancia cero)? | Límites no negociables y kill-switch |
| 18 | **B.** ¿El sistema puede actuar solo, o una persona debe aprobar cada resultado? | Modo de operación (sombra, copiloto, autónomo) |
| 19 | ¿Qué incidencia te haría apagarlo en el acto, y quién puede apagarlo? | Umbral y responsable del kill-switch |
| 20 | ¿Cómo dirían los usuarios que algo falló en el momento (botón, canal, hoja)? | Cauce de feedback rápido |
| 21 | ¿Qué es peor: que el sistema se calle cuando debía avisar, o que avise sin necesidad? | Tolerancias por tipo de error |

### Coste (sección 5)

| # | Pregunta | Qué rellena |
|---|---|---|
| 22 | **B.** ¿Cuánto se puede gastar en total en el piloto (API, infraestructura, horas)? | Techo de coste |
| 23 | ¿Cuánto debería costar como máximo cada operación para que escale sin dolor? | Coste unitario objetivo |

### Salidas (sección 8)

| # | Pregunta | Qué rellena |
|---|---|---|
| 24 | **B.** Si funciona: ¿qué pasa después (producción, ampliar a otro equipo, comprar)? ¿Quién lo paga? | Acción de Go |
| 25 | Si funciona a medias: ¿qué cambio concreto estarías dispuesto a probar y en cuánto tiempo? | Acción de Revisar |
| 26 | Si no funciona: ¿qué se hace en su lugar? | Acción de Parar |

## Formato para enviar a quien decide

Copia esto, borra las preguntas ya respondidas en Discover y deja solo las que faltan:

```
Asunto: Preguntas para cerrar el piloto <nombre>

Hola <nombre>:
Para dejar por escrito qué se prueba, con qué límites y cómo se decide, necesito
tus respuestas a estas <N> preguntas. Las marcadas (*) bloquean el arranque.
Responde con cifras y fechas donde puedas; si no lo sabes, dilo y lo dejamos
como pendiente con responsable.

1. (*) <pregunta>
2. (*) <pregunta>
...

Con tus respuestas redacto un documento de 1 o 2 páginas para que lo confirmes.
No se construye nada hasta que lo apruebes.
```

Cuando lleguen las respuestas, el brief se redacta con ellas y se devuelve a quien decide para que lo confirme: esa confirmación es la puerta 1.

## Preguntas de cierre (puerta 2)

En modo cierre, antes de reunirte con quien decide, pídele o confirma:

- ¿Sigue siendo esa persona la que decide? ¿Cambió algo en el contexto desde que se firmó el brief?
- ¿Se aprueba el umbral tal como se fijó? (No se cambia tras ver los resultados.)
- ¿Qué decisión de negocio depende de este resultado y para cuándo?

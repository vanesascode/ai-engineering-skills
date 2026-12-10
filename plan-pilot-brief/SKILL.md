---
name: plan-pilot-brief
description: Pilot Brief (puntos de decisión). Entre Discover y Specify, y otra vez al terminar el piloto. Acuerda en 1-2 páginas la hipótesis falsable, el alcance, la duración, los límites, la métrica principal con umbral y qué se hace en Go, Revisar o Parar. Cargar cuando exista DISCOVERY.md y antes de especificar, o al cerrar el piloto. No diseña ni programa.
---

# Pilot Brief — acordar qué se prueba, bajo qué límites y cómo se decide

**Objetivo:** un acuerdo corto y firmable: qué hipótesis se valida, en qué ámbito y tiempo reducidos, bajo qué límites, con qué métrica se decide y qué ocurre en cada resultado. Es una **decisión**, no un informe: Discover entiende el problema; el brief compromete.
**Entrada:** `DISCOVERY.md` (obligatorio). Si no existe o sus métricas no tienen línea base, para y dilo: sin datos no hay umbrales realistas ni alcance creíble.
**Salida:** `PILOT-BRIEF.md`, copiado de `assets/PILOT-BRIEF.template.md`, de 1-2 páginas.
**Si existen** `CONSTITUTION.md` y `ROADMAP.md`, léelos: el brief no puede contradecir la constitución (límites, coste, privacidad), y al aprobarlo (puerta 1) se actualiza a mano el estado de su fila en el roadmap.
**No hace:** arquitectura, pantallas ni código. Eso es `specify-functional-architecture` y `build-implementation`.

## Las dos puertas de decisión

| Puerta | Cuándo | Qué se decide | Qué desbloquea |
|---|---|---|---|
| **1. Aprobación del brief** | Antes de especificar y construir | ¿Este piloto, con este alcance, métrica y límites, merece la pena? | Estado `aprobado`; permite `specify-functional-architecture` |
| **2. Decisión del piloto** | Al terminar el piloto, con resultados reales | **Go** / **Revisar** / **Parar** | Pasar a producción o ampliar, repetir con un cambio, o parar |

El flujo Go / Revisar / Parar vive **en este archivo** (paso 8) y se registra en `PILOT-BRIEF.md` sección 9. Para la puerta 2, vuelve a esta skill en **modo cierre** (ver abajo).

## Por qué en este punto

- **Antes de Discover:** no hay datos para fijar KPIs ni un alcance creíble.
- **Después de Specify o Architecture:** se corre el riesgo de sobre-diseñar lo que negocio recortará por plazo o presupuesto del piloto. El brief acota el terreno antes de detallar.
- **Excepción:** si ya existe un MVP construido y el piloto es solo un despliegue con un cliente nuevo, el brief va justo antes del plan de pruebas y adopción.

## Principios

Aplica los **principios comunes** de `../AGENT-PROCESS-GUIDE.md` (en la raíz de las skills: no inventar, contexto primero, etiquetas de origen, cuestionar, alcance, decisiones con recomendación y alternativas, validar antes de terminar). En esta fase, además:

- **No inventes cifras:** umbrales, límites, presupuesto y fechas los da quien decide; lo que falte es pregunta abierta con responsable.
- **Contexto:** lee `DISCOVERY.md` entero antes de preguntar.
- **Cuestiona:** si el piloto propuesto no puede demostrar la hipótesis, dilo.
- **Valida** contra Discover.

## Quién decide: pregúntale a la persona que toca

El brief lo firma quien decide (patrocinador, cliente o, en un proyecto propio, la propia persona). Muchas respuestas (umbral, límites, presupuesto, fechas, quién aprueba) **no las puede inventar quien redacta**. Antes de los pasos:

1. Identifica a quien decide. Si no es quien usa la skill, **prepara las preguntas para esa persona** en lugar de contestarlas tú.
2. Lee `DISCOVERY.md` y descarta lo ya respondido; entrega solo lo que falta, con las que bloquean primero.
3. Registra cada respuesta con su autor y fecha como `[Verificado]`; lo que quede sin contestar es pregunta abierta con responsable (sección 10), no un supuesto silencioso.

→ Lee `references/sponsor-questions.md` (batería de preguntas por sección del brief y formato para enviarla).

## Pasos

1. **Hipótesis falsable.** Una frase que una herramienta, un flujo, una métrica, un objetivo y un plazo: "Si [herramienta] se usa en [flujo concreto], [métrica] pasará de [hoy] a [objetivo] en [plazo]". Debe poder resultar falsa, y el brief dice cuándo lo sería.
2. **Alcance del piloto: estrecho.** Parte de `DISCOVERY.md` sección 5 y **solo anota los recortes** para este piloto: un flujo, un equipo o una persona. Un alcance amplio da resultados ambiguos: no se sabría si falló el modelo, el dato, el proceso o el responsable. Si se mantienen varias piezas por necesidad, dilo y mide cada una por separado. No dupliques la lista de Discover.
3. **Duración, escala y exposición.** Fechas de inicio y fin fijadas de antemano; cuánto trabajo real toca el piloto (exposición) y quién participa. **Separa la ventana de construcción de la de observación**: preparar el entorno no debe comerse el tiempo con usuarios reales. La duración depende del caso: justifícala, no copies una cifra (las guías van de dos semanas a 90 días y son de proveedores).
4. **Modo de operación y guardrails** *(obligatorio si hay IA, o si la herramienta toca datos o sistemas reales)*:
   - **Modo de ejecución:** sombra (procesa en paralelo sin que el usuario lo vea), copiloto (sugiere y el humano aprueba o edita cada caso) o autónomo con muestreo (auditoría posterior de un porcentaje). Define el coste real y la validez de la métrica.
   - **Límites no negociables:** acciones que la herramienta nunca puede hacer (ej. pagar sin aprobación humana, escribir en producción en lugar de en borrador, afirmar algo que no esté respaldado).
   - **Freno de emergencia (kill-switch):** el umbral de error crítico o de incidencia de seguridad o privacidad que apaga el piloto antes de la fecha de fin (ej. una fuga de datos personales, dos errores graves). Quién lo activa.
   - **Feedback rápido:** cómo reporta la persona piloto un fallo en el momento (botón, canal, hoja de registro), sin esperar a una encuesta final.
5. **Prerrequisitos y presupuesto** *(entry criteria: el reloj del piloto no corre hasta que estén)*:
   - Acceso a datos y sistemas necesarios, y quién lo aprueba.
   - **Horas comprometidas** de cada participante, no solo nombrarlos.
   - **Línea base medida antes del día 1.** Sin línea base real no hay Go/No-Go posible; una estimación no basta.
   - Entorno mínimo del piloto listo.
   - **Techo de coste** (API, infraestructura) y coste unitario objetivo por operación. Un piloto puede cumplir la métrica y ser inviable al escalar, o gastar más tiempo humano validando del que ahorra.
6. **Éxito: una métrica principal.** Una sola métrica orientada al negocio, con línea base medida y **umbral numérico**, decide el Go. `DISCOVERY.md` sección 6 lista las métricas candidatas con línea base y objetivo; el brief **no las copia**: elige cuál decide, fija el umbral de aprobado (el compromiso, frente al objetivo aspiracional de Discover) y el protocolo de medida. Las secundarias se citan por nombre y remiten a Discover. No bases el éxito solo en la precisión de un modelo: puede ser alta y no aportar valor. Si hay IA, fija un **conjunto de evaluación cerrado** antes de empezar y los umbrales **por tipo de error** (falsos positivos y falsos negativos por separado, según las tolerancias de `DISCOVERY.md` sección 4), no un solo porcentaje global. Fija también los umbrales de latencia y de coste. El error más grave puede tener tolerancia cero y activar el kill-switch.
7. **Riesgos, supuestos y preguntas abiertas.** Cada uno con responsable y qué bloquea.
8. **Salidas escritas y responsable de la decisión.** Nombra a la persona que decide. Define qué ocurre en cada resultado:
   - **Go:** pasa a producción o se amplía.
   - **Revisar:** la señal existe pero no llega al umbral; se prueba **un cambio concreto** y se repite la decisión en un plazo corto.
   - **Parar:** se documenta por qué y qué se aprendió, y qué se hace en su lugar.
9. **Registro de decisión.** Fecha, puerta (1 o 2), quién decide, resultado y condiciones.

Las preguntas, agrupadas y priorizadas: primero las que bloquean.

## Modo cierre (puerta 2, tras el piloto)

1. Abre `PILOT-BRIEF.md` y lee la hipótesis, el umbral y el conjunto de evaluación **tal como se fijaron**. No los cambies después de ver los resultados.
2. Lee `PILOT-LOG.md` (lo prepara `run-pilot`, sección "Paquete para la puerta 2"). Si no existe, pide los resultados reales: métrica principal, secundarias, incidencias, coste real, horas reales, feedback registrado.
3. Compáralos con el umbral y con los criterios de **Go / Revisar / Parar**.
4. Si el kill-switch saltó, dilo primero.
5. Registra la decisión en la sección 9 y enlaza los datos. La decisión la toma la persona nombrada; tú propones y justificas.
6. Cierra diciendo cuál es el siguiente paso: `plan-project-roadmap` en **modo replanificar**, que anota el resultado en el roadmap, comprueba la constitución y propone mejoras al proceso.

## Criterios de calidad (de las fuentes consultadas)

- Una hipótesis buena es falsable y está atada a métrica, objetivo y plazo.
- Un flujo o un equipo: alcance amplio = resultado ambiguo.
- Éxito definido **al arrancar**, no al renovar o al terminar.
- La respuesta del alcance se convierte en **criterios de aceptación** de Specify.
- Metas vagas ("que funcione") no valen: sin número no hay decisión.
- Criterios de salida escritos: qué evidencia basta para decidir comprar, ampliar, pasar a producción, revisar o parar.
- Exposición creciente y acotada: de cero (prototipo), a un piloto limitado, a producción completa.
- Los límites y el freno de emergencia se fijan **antes**, no tras un incidente.
- No uses el piloto para compensar una relación débil, una venta sin cualificar o una promesa que no se puede cumplir.
- Una discovery que solo produce documentos no ha servido: el brief existe para producir una decisión.
- Las cifras de estas guías son ejemplos de proveedores y consultoras, no estándares.

## Salida

Copia `assets/PILOT-BRIEF.template.md` a `docs/<feature>/PILOT-BRIEF.md` (o donde indique el usuario) y rellénala. Estado inicial: `propuesta`. Pasa a `aprobado` solo cuando la persona que decide aprueba la puerta 1.

## Antes de terminar

- [ ] Si esta fase cierra un hito: actualizado el "Estado actual" de `ROADMAP.md` (ver `../AGENT-PROCESS-GUIDE.md`, "Estado del proceso").
- [ ] Las decisiones de quien firma (umbral, límites, presupuesto, fechas, responsable) salen de sus respuestas a la batería de preguntas, con autor y fecha, o están marcadas como preguntas abiertas.
- [ ] La hipótesis es falsable y tiene métrica, objetivo y plazo.
- [ ] El alcance solo lista recortes sobre `DISCOVERY.md`; no duplica su lista.
- [ ] Ventana de construcción y ventana de observación separadas, con fechas de inicio y fin.
- [ ] Si hay IA o datos y sistemas reales: modo de operación, límites no negociables, kill-switch y cauce de feedback.
- [ ] Prerrequisitos listados, con horas comprometidas, línea base **medida** y techo de coste.
- [ ] Hay una **única** métrica principal con línea base, umbral y quién la confirma.
- [ ] Hay responsable de la decisión y las tres salidas (Go, Revisar, Parar) con su acción.
- [ ] Si hay IA, hay conjunto de evaluación cerrado y umbrales por tipo de error, de latencia y de coste, coherentes con Discover.
- [ ] Nada `[Verificado]` sin fuente; todo `[Propuesta]` sigue visible.
- [ ] Ocupa 1-2 páginas.

## Errores comunes

- Repetir Discover en vez de decidir.
- Rellenar umbrales, límites o presupuesto con lo que parece razonable en vez de preguntárselo a quien decide.
- Enviar un cuestionario enorme, o volver a preguntar lo que Discover ya respondía.
- Varias métricas sin saber cuál manda.
- Copiar la tabla de métricas de Discover en vez de elegir una y fijar su umbral.
- Umbral fijado después de ver los resultados.
- Piloto sin fecha de fin, sin responsable o sin kill-switch.
- Empezar el reloj sin línea base medida o sin permisos.
- Alcance que mezcla varios flujos.
- Confundir la puerta 1 (aprobar el brief) con la puerta 2 (decidir tras el piloto).
- Copiar plazos de una guía en vez de justificarlos para este caso.

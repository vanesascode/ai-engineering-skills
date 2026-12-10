---
name: run-pilot
description: Piloto. Entre Build y la puerta 2 del pilot brief. Comprueba que todo está listo para arrancar (línea base medida, métrica que se registra, kill-switch, cauce de feedback, techo de coste), lleva el registro diario durante la ventana de observación, vigila los límites y prepara los datos para decidir Go, Revisar o Parar. Cargar cuando la construcción del piloto haya terminado, o cuando pidan "arrancar el piloto", "registro del piloto", "cómo va el piloto" o "preparar la puerta 2". No cambia la herramienta ni decide el resultado.
---

# Piloto: arrancar, observar y preparar la decisión

**Objetivo:** que la decisión de la puerta 2 se tome con datos completos y fiables, medidos tal como el brief dijo que se medirían.
**Entrada:** `PILOT-BRIEF.md` aprobado (hipótesis, métrica principal, umbral, protocolo de medida, límites, kill-switch, prerrequisitos, fechas), `SPEC.md` (qué eventos registra el sistema para medir) y la herramienta construida. Si falta el brief o no dice cómo se mide la métrica principal, para y dilo.
**Salida:** `PILOT-LOG.md`, copiado de `assets/PILOT-LOG.template.md`, con la comprobación de arranque, el registro diario y el resumen de cierre.
**No hace:** cambiar la herramienta durante la observación, mover el umbral ni decidir el resultado. La decisión se toma con `plan-pilot-brief` en modo cierre.

## Principios

Aplica los **principios comunes** de `../AGENT-PROCESS-GUIDE.md` (en la raíz de las skills: no inventar, contexto primero, etiquetas de origen, cuestionar, alcance, decisiones con recomendación y alternativas, validar antes de terminar). En esta fase, además:

- **Lo fijado no se mueve.** Hipótesis, métrica, umbral, protocolo y conjunto de evaluación se usan tal como se aprobaron. Si algo resulta imposible de medir así, se registra como incidencia y se decide con la persona; no se ajusta en silencio.
- **La herramienta no se toca.** Cambiar la herramienta durante la observación invalida la comparación. Solo se arregla un fallo que bloquea el uso, con aprobación, y queda en el registro con su fecha (los datos de antes y después se analizan por separado).
- **Registro el mismo día.** Un dato apuntado de memoria días después vale poco. Si un día no hay registro, se anota como hueco, no se rellena.

## Pasos

1. **Comprobación de arranque (entry criteria).** El reloj del piloto no corre hasta que todo esté en verde. Comprueba, con evidencia, cada prerrequisito del brief:
   - **Línea base medida** (no estimada), con fecha y método.
   - **La métrica principal se registra:** haz una medición de prueba de punta a punta y enseña el dato registrado.
   - **Kill-switch:** se sabe qué lo activa, quién y cómo; si hay un interruptor técnico, se ha probado.
   - **Cauce de feedback rápido** listo y probado (botón, canal, hoja).
   - **Techo de coste:** límite configurado en el proveedor si lo hay, y forma de ver el gasto acumulado.
   - **Si hay IA:** conjunto de evaluación cerrado y versionado, con su primera ejecución hecha. → Lee `references/ai-evaluation.md`.
   - **Accesos, permisos, horas comprometidas** de cada participante y entorno listo.
   Lo que no esté, se dice a la persona con qué bloquea; no se arranca "casi listo".
2. **Arranque.** Anota en el registro la fecha de inicio real, la versión de la herramienta (commit o etiqueta) y, si hay IA, la versión del modelo y del prompt. Esa es la versión que se mide.
3. **Registro diario.** Cada día de uso: fecha, cuánto se usó, la medida de la métrica principal y de las secundarias, incidencias (con gravedad), feedback recibido y coste acumulado. Corto: una fila por día.
4. **Vigilar los límites.** Revisa cada día si se ha cruzado un umbral del kill-switch o del techo de coste. Si salta, **para y díselo primero a la persona**: ella decide si se apaga. Anótalo con fecha y motivo.
5. **Revisión a mitad del piloto.** Una comprobación corta: ¿se está midiendo bien?, ¿hay huecos en el registro?, ¿la exposición es la prevista? Solo se corrige el registro o la medición, no la herramienta ni el umbral.
6. **Cierre y paquete para la puerta 2.** Al llegar a la fecha de fin (o si se apagó antes): resultado de la métrica principal frente al umbral, secundarias, incidencias, coste y horas reales, feedback, huecos y cualquier desviación del protocolo. Sin conclusión: solo los datos, con su origen. **Siguiente paso:** `plan-pilot-brief` en modo cierre, que propone la decisión.

## Antes de terminar

**Siempre**

- [ ] Si esta fase cierra un hito: actualizado el "Estado actual" de `ROADMAP.md` (ver `../AGENT-PROCESS-GUIDE.md`, "Estado del proceso").
- [ ] La comprobación de arranque está en el registro, con evidencia de cada prerrequisito.
- [ ] La versión medida (herramienta y, si hay IA, modelo y prompt) está anotada.
- [ ] Hay una fila por día de la ventana, o el hueco anotado como tal.
- [ ] Hipótesis, umbral y protocolo no se cambiaron; si hubo un problema con ellos, consta como incidencia con la decisión de la persona.
- [ ] Cada cambio a la herramienta durante el piloto (si lo hubo) tiene fecha, motivo y aprobación.
- [ ] El paquete de cierre tiene los datos de la métrica principal frente al umbral, sin conclusión propia.

**Según el caso**

- [ ] Si saltó el kill-switch: se dijo a la persona primero, con fecha y motivo.
- [ ] Si hay IA: el conjunto de evaluación se ejecutó al arrancar y al cerrar con la misma versión, y los resultados están por tipo de error.

## Errores comunes

- Arrancar sin línea base medida o sin haber visto la métrica registrada de punta a punta.
- Arreglar o mejorar la herramienta "un poco" durante la observación.
- Rellenar días sin dato a posteriori.
- Mover el umbral, cambiar el protocolo o el conjunto de evaluación al ver los primeros resultados.
- Esconder un incidente grave hasta el cierre en lugar de avisar el mismo día.
- Presentar el cierre con una conclusión ya tomada en lugar de los datos.

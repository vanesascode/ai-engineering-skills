---
name: discover-problem-definition
description: 'Discover. Entender el problema real antes de diseñar o programar: proceso actual, actores, reglas y excepciones, alcance del MVP (dentro y fuera) y métricas con línea base. Cargar al empezar una funcionalidad, entidad o integración nueva, o cuando la petición sea vaga ("quiero un maestro de X", "automatizar Y"). Produce DISCOVERY.md; no diseña ni programa.'
---

# Discover — entender el problema antes de resolverlo

**Objetivo:** acordar qué problema se resuelve, para quién, cómo se trabaja hoy de verdad y qué NO se va a construir.
**No hace:** arquitectura ni código. Eso es `specify-functional-architecture` y `build-implementation`.
**Salida:** `DISCOVERY.md`, copiado de `assets/DISCOVERY.template.md`. **Siguiente paso:** si es el primer Discover del proyecto, `plan-project-roadmap` (modo crear: constitución, roadmap y guía raíz); después, `plan-pilot-brief`, que acota el piloto y registra el Go/No-Go antes de especificar. Orden completo de las skills en `skills/AGENT-PROCESS-GUIDE.md`.

## Principios

Aplica los **principios comunes** de `../AGENT-PROCESS-GUIDE.md` (en la raíz de las skills: no inventar, contexto primero, etiquetas de origen, cuestionar, alcance, decisiones con recomendación y alternativas, validar antes de terminar). En esta fase, además:

- **Contexto:** lee también las skills del dominio antes de preguntar lo que ya está respondido.
- **Cuestiona la petición:** si viene planteada como solución y no como problema, dilo y propón cómo reencuadrarla.
- **Valida** contra la petición original.

## Quién responde: pregunta a las personas que conocen el problema

El problema, el proceso real, las reglas y las cifras las dan el patrocinador, los usuarios y quienes conocen el proceso por dentro. **No las inventes ni las deduzcas de lo que parece razonable.**

1. Identifica a quién preguntar cada bloque (quien lo pide, quienes lo sufren, operaciones, legal, datos). Si no son quien usa la skill, **prepara las preguntas para cada persona** en lugar de contestarlas tú.
2. Lee antes lo que ya existe y descarta lo respondido; entrega solo lo que falta, con las que bloquean primero.
3. Registra cada respuesta con su autor y fecha como `[Verificado]`. Si el proceso que cuenta el patrocinador difiere del que cuenta el usuario, el real es el del usuario: anota la diferencia.
4. Lo que nadie sepa queda como pregunta abierta con responsable, no como suposición sin marcar.

→ Lee `references/stakeholder-questions.md` (batería de preguntas por sección de `DISCOVERY.md`, a quién hacerlas y formato para enviarlas).

## Pasos

0. **Frase de resumen (siempre, al inicio de `DISCOVERY.md`, antes del punto 1).** Una sola frase que diga **qué problema empresarial se resuelve** y **cómo sabremos que ha funcionado** (métrica con su línea base). Formato: "Resuelve [problema de negocio]; sabremos que funciona cuando [métrica] pase de [hoy] a [objetivo]." Se escribe al final, cuando ya están el problema y las métricas, pero se coloca arriba como resumen.
1. **Reencuadrar el problema.** Una frase: "A [actor] le cuesta [problema] porque [causa], lo que provoca [impacto]". Separa el problema de la solución que ya traen pedida. Pregunta qué pasa si no se hace.
2. **As-is real y actores.** Cómo se trabaja de verdad (Excels, emails, parches), quién lo toca y dónde pierde tiempo. → Lee `references/as-is-and-actors.md`.
3. **Reglas y excepciones.** Qué se decide, quién y con qué criterio; qué pasa cuando algo sale mal. **Si el sistema predice, clasifica o usa IA:** tolerancia a cada tipo de error (falso positivo y falso negativo) y límites que fija negocio (precisión mínima, presupuesto, latencia). → Lee `references/rules-scope-metrics.md`.
4. **Alcance del MVP.** Dentro, fuera (con motivo y condición para reabrir) y prioridad. → mismo archivo.
5. **Métricas con línea base.** Cómo se sabrá que funciona, medido contra cómo está hoy. → mismo archivo.
6. **Glosario, riesgos y preguntas abiertas.** Un nombre por concepto, que luego se usa igual en código y UI.

Hacer las preguntas agrupadas y priorizadas: primero las que bloquean.

### Qué preguntas son de Discover y cuáles de Specify

- **Discover (se preguntan aquí):** problema, actores, proceso real, reglas, excepciones, alcance, métricas, restricciones del negocio (privacidad, normas, consentimiento, idioma) y riesgos.
- **Specify (NO se preguntan aquí):** cómo se construye: almacenamiento, proveedor o librería, formato de datos, modelo de datos, flujos de pantalla, contratos, permisos técnicos. Son decisiones de diseño.
- **Cuando una pregunta pase a ser de Specify**, para y di: "Esto ya es una decisión de diseño. Antes hace falta el pilot brief aprobado (`plan-pilot-brief`) y después ejecutaría `specify-functional-architecture`. ¿Estás de acuerdo?" Sigue solo si el usuario dice que sí. No dejes esas preguntas en `DISCOVERY.md`, ni siquiera como abiertas.
- Si una decisión de diseño depende de una restricción del negocio que no conoces (ej. "¿pueden salir los datos de tu equipo?"), pregunta la restricción aquí y apúntala en la sección 9; la decisión técnica queda para Specify.

## Salida

Copia `assets/DISCOVERY.template.md` a `docs/<feature>/DISCOVERY.md` (o donde indique el usuario) y rellénala. No cambies los títulos de sección: las fases siguientes (Pilot Brief y Specify) se apoyan en ellos.

## Antes de terminar

- [ ] Si esta fase cierra un hito: actualizado el "Estado actual" de `ROADMAP.md` (ver `../AGENT-PROCESS-GUIDE.md`, "Estado del proceso").
- [ ] `DISCOVERY.md` abre con la frase de resumen: problema de negocio y cómo sabremos que ha funcionado, coherente con las secciones 1 y 6.
- [ ] Proceso, reglas, excepciones y cifras salen de respuestas de personas concretas (con autor y fecha) o están marcados como preguntas abiertas o `[Supuesto]`.
- [ ] El problema se explica en una frase sin mencionar la solución.
- [ ] Cada regla tiene un ejemplo real; cada duda tiene responsable.
- [ ] La sección 8 solo contiene preguntas de Discover; ninguna de diseño técnico.
- [ ] "Fuera de alcance" no está vacío.
- [ ] Hay una métrica con línea base.
- [ ] Si hay predicciones o IA: cada tipo de error tiene su tolerancia, con ejemplo y quién la sufre.
- [ ] Las reglas, restricciones y riesgos que valen para todo el proyecto (no solo para esta funcionalidad) están marcados `[Global]`, para que `plan-project-roadmap` los lleve a la constitución.
- [ ] Nada marcado `[Verificado]` sin fuente.

## Errores comunes

- Aceptar el proceso ideal de dirección como si fuera el real.
- Rellenar el proceso, las reglas o las cifras sin preguntárselo a quien las conoce.
- Mandar un cuestionario enorme a una sola persona, o preguntar a quien pide la solución lo que solo sabe quien hace el trabajo.
- Dibujar componentes o tablas (eso es Specify).
- Rellenar huecos con suposiciones sin marcarlas.
- Un MVP que incluye todo lo que pidieron.

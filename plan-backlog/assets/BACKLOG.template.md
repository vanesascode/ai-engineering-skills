# Backlog: <nombre de la funcionalidad>

Fecha: <AAAA-MM-DD> · Responsable: <persona> · Estado: <borrador | aprobado>
Basado en: <SPEC.md>, <ARCHITECTURE.md> y <PILOT-BRIEF.md>
Tablero: <enlace y herramienta | "ninguno: este archivo es la fuente">

> Instrucciones: sustituye cada <...>. El estado de cada historia lo lleva el tablero (incidencia abierta o cerrada); esta tabla guarda IDs y enlaces. Sin tablero, añade una columna Estado y actualízala al cerrar cada historia. Borra estas notas al terminar.

## Capacidad

Ventana de construcción: <inicio> a <fin> (del brief §3) · Horas comprometidas: <h por día> · Capacidad total: <h o días>

## Definición de hecho

- [ ] Criterios de aceptación de la historia cumplidos, cada uno con prueba.
- [ ] Lint, tests y build pasan.
- [ ] El diff solo toca lo necesario.
- [ ] Respeta `CONSTITUTION.md`.
- [ ] Documentación afectada actualizada; la spec viva refleja el cambio.

## Sprints

| Sprint | Fechas | Objetivo (una frase) | Historias |
|---|---|---|---|
| S1 | <inicio-fin> | <objetivo> | <IDs> |

## Historias

Orden: esqueleto, momento crítico, medición de la métrica principal, lo más arriesgado, el resto.

| ID | Historia (Como… quiero… para…) | Criterios de aceptación (SPEC) | Depende de | Tamaño | Tablero |
|---|---|---|---|---|---|
| H1 | <historia> | <A1, A2 en Dado/Cuando/Entonces> | — | <talla o puntos> | <enlace o ID> |

## Qué podría hacerlo más grande de lo que parece

| Complicación o riesgo oculto | Historias afectadas | Impacto en esfuerzo | Salida recomendada | Decisión |
|---|---|---|---|---|
| <ej. migración de datos sucios> | <IDs> | <días extra> | <aceptar / recortar / aplazar / spike, con motivo> | <de la persona> |

## Pasos de implementación por historia

De 2 a 5 pasos, cada uno pequeño (orientativamente unas 100 líneas, flexible) y probable por sí solo. La historia entera cabe en un PR revisable (unas 300-400 líneas o menos). Se rellena al empezar cada historia.

| Historia | Paso | Cómo se prueba solo |
|---|---|---|
| H1 | <paso> | <prueba> |

## Spikes

| ID | Pregunta concreta | Tiempo máximo | Resultado (ADR) |
|---|---|---|---|
| <ID> | <pregunta> | <tiempo> | <ADR o pendiente> |

## Cortes

Lo que no cabe en la capacidad. También se anota en `ROADMAP.md`.

| Historia | Motivo | Condición para incorporarla |
|---|---|---|
| <historia> | <motivo> | <condición> |

## Revisión y retrospectiva por sprint

| Sprint | Revisión (qué criterios se cumplen; enlaza los guiones `review/<historia>-revision-manual.md` de `build-implementation`, que se archivan en `review/archive/<sprint>/` al cerrar el sprint) | Qué funcionó | Qué no | Qué cambiar |
|---|---|---|---|---|
| S1 | <resultado> | <...> | <...> | <...> |

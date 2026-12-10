# Pilot Brief: <nombre de la funcionalidad>

Fecha: <AAAA-MM-DD> · Responsable: <persona> · Decide: <persona> · Estado: <propuesta | aprobado | cerrado>
Basado en: <enlace a DISCOVERY.md>

> Instrucciones: sustituye cada <...>. Borra estas notas al terminar. Máximo 1-2 páginas. Etiqueta el origen: [Verificado] / [Supuesto] / [Propuesta]. Las secciones 4 y 5 son obligatorias si hay IA o la herramienta toca datos o sistemas reales.

**Resumen:** <una frase: qué problema de negocio, qué se prueba y cómo se decide>

## 1. Hipótesis

Si <herramienta> se usa en <flujo concreto>, <métrica> pasará de <hoy> a <objetivo> en <plazo>.

Esta hipótesis sería falsa si: <condición>

## 2. Alcance del piloto

Parte de `DISCOVERY.md` sección 5. Solo se anotan los recortes para este piloto.

| Recorte para el piloto | Motivo | Cuándo se incorpora |
|---|---|---|
| <qué de Discover no entra en el piloto> | <motivo> | <condición> |

Un flujo / un equipo del piloto: <cuál>

## 3. Duración, escala y exposición

| Fase | Inicio | Fin | Quién | Exposición |
|---|---|---|---|---|
| Preparación y construcción (no es piloto) | <fecha> | <fecha> | <personas> | <ninguna> |
| **Piloto (observación)** | <fecha> | <fecha> | <personas> | <límite de trabajo real que toca> |
| Decisión | <fecha> | — | <persona> | — |

Por qué esta duración: <justificación para este caso>

## 4. Modo de operación y guardrails

- **Modo:** <sombra | copiloto | autónomo con muestreo del <%>>
- **Límites no negociables (la herramienta nunca):** <lista>
- **Kill-switch (se apaga el piloto si):** <umbral de error crítico o incidencia> · Lo activa: <persona>
- **Feedback rápido:** <cómo se reporta un fallo en el momento>

## 5. Prerrequisitos y presupuesto

El reloj del piloto no corre hasta que esto esté listo.

| Prerrequisito | Responsable | Estado |
|---|---|---|
| Acceso a <datos o sistemas>; lo aprueba <persona> | <persona> | <pendiente / listo> |
| Horas comprometidas: <persona> dedica <horas> | <persona> | <pendiente / listo> |
| Línea base **medida** de <métrica> | <persona> | <pendiente / listo> |
| Entorno mínimo listo | <persona> | <pendiente / listo> |

**Techo de coste:** <importe máximo en API e infraestructura durante el piloto> · **Coste unitario objetivo:** <por operación>

## 6. Éxito

Las métricas candidatas y sus objetivos están en `DISCOVERY.md` sección 6. Aquí se elige la que decide y se fija el umbral de aprobado.

| | Métrica | Hoy (línea base) | Umbral de aprobado | Cómo se mide | Quién lo confirma |
|---|---|---|---|---|---|
| **Principal (decide el Go)** | <métrica> | <valor medido> | <valor> | <método> | <persona> |

Métricas secundarias: <nombres de las filas de `DISCOVERY.md` sección 6 que se observan; no se copian aquí>. Si alguna lleva un umbral propio, apúntalo en una línea.

Conjunto de evaluación cerrado (si hay IA): <qué casos, cuántos, fijado antes de empezar>

| Umbral (si hay IA) | Valor | Origen |
|---|---|---|
| Falsos positivos como máximo | <%> | Tolerancia de `DISCOVERY.md` §4 |
| Falsos negativos como máximo | <%> | Tolerancia de `DISCOVERY.md` §4 |
| Latencia | <valor> | <patrocinador> |
| Coste por operación | <valor> | Techo de la sección 5 |

## 7. Riesgos y supuestos del piloto

| Riesgo o supuesto | Impacto | Responsable | Qué bloquea |
|---|---|---|---|
| <texto> | <impacto> | <persona> | <qué> |

## 8. Decisión y salidas

Decide: <persona>. Fecha de decisión: <fecha>.

| Resultado | Condición | Qué ocurre |
|---|---|---|
| **Go** | <la principal alcanza el umbral> | <siguiente paso: producción, ampliar…> |
| **Revisar** | <hay señal pero no llega> | <un cambio concreto y nueva decisión en <plazo>> |
| **Parar** | <no hay señal, o saltó el kill-switch> | <qué se documenta y qué se hace en su lugar> |

## 9. Registro de decisión

| Fecha | Puerta (1 brief / 2 piloto) | Decide | Resultado | Condiciones y datos |
|---|---|---|---|---|
| <fecha> | <1 o 2> | <persona> | <Aprobado / Go / Revisar / Parar> | <condiciones, enlace a resultados> |

## 10. Preguntas abiertas

| Pregunta | Quién puede responder | Qué bloquea |
|---|---|---|
| <pregunta> | <persona> | <qué> |

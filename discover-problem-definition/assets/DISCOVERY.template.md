# Discovery: <nombre de la funcionalidad>

Fecha: <AAAA-MM-DD> · Responsable: <persona> · Estado: <borrador | revisado>

> Instrucciones: sustituye cada <...>. Borra estas notas al terminar. No cambies los títulos de sección.

**Resumen:** Resuelve <problema de negocio>; sabremos que funciona cuando <métrica> pase de <hoy> a <objetivo>.

## 1. Problema

A <actor> le cuesta <problema> porque <causa>, lo que provoca <impacto>.

Qué pasa si no se hace: <consecuencia>

## 2. Proceso as-is

| # | Paso | Quién | Herramienta | Dato de entrada | Dato de salida | Origen |
|---|---|---|---|---|---|---|
| 1 | <paso> | <quién> | <herramienta> | <dato> | <dato> | [Verificado] / [Supuesto] |

## 3. Actores y puntos de dolor

| Actor | Qué hace | Herramienta actual | Dónde pierde tiempo | Qué error comete |
|---|---|---|---|---|
| <actor> | <tarea> | <herramienta> | <fricción> | <error> |

## 4. Reglas de negocio y excepciones

| Regla | Quién decide | Criterio | Ejemplo real | Excepción | Origen |
|---|---|---|---|---|---|
| <regla> | <quién> | <criterio> | <ejemplo> | <excepción> | [Verificado] / [Supuesto] |

**Tolerancia a errores** (solo si hay predicciones, clasificación o IA)

| Tipo de error | Qué significa aquí | Quién lo sufre | Coste o impacto (ejemplo real) | Tolerancia | Límite del patrocinador |
|---|---|---|---|---|---|
| Falso positivo | <qué ocurre> | <quién> | <impacto> | <baja / media / alta> | <precisión, presupuesto, latencia> |
| Falso negativo | <qué ocurre> | <quién> | <impacto> | <baja / media / alta> | <…> |

## 5. Alcance del MVP

**Dentro**
- <qué entra>

**Fuera**

| Petición | Motivo | Condición para reabrir |
|---|---|---|
| <petición> | <motivo> | <condición> |

## 6. Métricas de éxito

| Métrica | Hoy (línea base) | Objetivo | Cómo se mide | Quién lo confirma |
|---|---|---|---|---|
| <métrica> | <valor> | <valor> | <método> | <persona> |

## 7. Glosario

| Término | Significado | Sinónimos que NO se usan |
|---|---|---|
| <término> | <definición> | <términos descartados> |

## 8. Preguntas abiertas

> Solo preguntas de Discover (problema, reglas, alcance, métricas, restricciones del negocio). Las de diseño técnico van a `specify-functional-architecture`.

| Pregunta | Quién puede responder | Qué bloquea |
|---|---|---|
| <pregunta> | <persona> | <qué no se puede decidir sin esto> |

## 9. Supuestos y riesgos

| Supuesto o riesgo | Impacto si falla | Cómo se comprobará |
|---|---|---|
| <texto> | <impacto> | <acción> |

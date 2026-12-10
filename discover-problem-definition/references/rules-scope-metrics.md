# Reglas, alcance del MVP y métricas

Léelo al definir reglas de negocio, alcance y éxito.

## Reglas de negocio y excepciones

- Regla: qué se decide, quién decide y con qué criterio.
- Excepciones habituales: cancelaciones, cambios de última hora, tarifas especiales, aprobaciones, datos incompletos, duplicados.
- Cada regla lleva un **ejemplo real**. Si nadie sabe una regla, queda como pregunta abierta: no se rellena con lo "razonable".

| Regla | Quién decide | Criterio | Ejemplo real | Excepción | Origen |
|---|---|---|---|---|---|

## Tolerancia a errores y límites del negocio (si hay predicciones, clasificación o IA)

Un sistema probabilístico no acierta siempre, y no todos los errores cuestan lo mismo. No basta una precisión global: pregunta por cada tipo de error.

- **Falso positivo:** el sistema dice que sí cuando era no (acepta lo que debía rechazar, avisa de algo que no existe).
- **Falso negativo:** dice que no cuando era sí (rechaza lo que debía aceptar, no detecta algo real).
- Pregunta a quien sufre el error cuál duele más y por qué. Suele haber asimetría: p. ej. rechazar una reclamación válida enfada al cliente y hace perder negocio; aceptar una indebida cuesta dinero pero molesta menos. En una prueba de enfermedad infecciosa pasa lo contrario: el falso negativo es lo grave, y el falso positivo se compensa con una segunda prueba.
- Pide un **caso real** de cada error y una cifra aproximada de su coste.
- Anota los **límites que fijan los patrocinadores**: precisión mínima aceptable, presupuesto y latencia máxima.

| Tipo de error | Qué significa aquí | Quién lo sufre | Coste o impacto (ejemplo real) | Tolerancia | Límite del patrocinador |
|---|---|---|---|---|---|
| Falso positivo | <qué ocurre> | <quién> | <impacto> | <baja / media / alta, o %> | <precisión, presupuesto, latencia> |
| Falso negativo | <qué ocurre> | <quién> | <impacto> | <baja / media / alta, o %> | <…> |

Este bloque **no elige el modelo** (eso es Specify) ni fija umbrales de piloto (eso es el pilot brief): solo registra qué tolera el negocio.

## Alcance del MVP

- **Dentro:** lo mínimo que resuelve el problema definido.
- **Fuera (explícito):** cada petición descartada con su motivo y la condición para reconsiderarla (ej. "solo si un cliente lo exige por contrato").
- Prioriza por impacto frente a esfuerzo. Si no cabe, recorta alcance, no calidad.
- Una petición "para después" sin condición de reapertura es un "no" disfrazado: dilo.

| Petición | Dentro / Fuera | Motivo | Condición para reabrir |
|---|---|---|---|

## Métricas de éxito

- Medibles y con **línea base de hoy**. Sin base no se puede demostrar mejora.
- Ejemplos: tiempo por tarea, nº de re-tecleos, % de órdenes sin intervención manual, errores por semana.
- Si no se puede medir, indica cómo se estimará y quién lo confirma.

| Métrica | Hoy (línea base) | Objetivo | Cómo se mide | Quién lo confirma |
|---|---|---|---|---|

## Riesgos y dependencias

Datos que no existen, sistemas de terceros, decisiones pendientes de negocio, permisos, personas clave. Cada uno con responsable y qué bloquea.

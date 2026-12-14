# Revisión crítica: <historia>

Fecha: <AAAA-MM-DD> · Historia: <ID y título> · Diff: <rama o commit>

> Instrucciones: responde cada pregunta con evidencia (ruta y línea, o salida real), en pocas líneas. Lo que no aplique, una línea: "No aplica: <motivo>". Un cambio trivial solo lleva la sección 1. Cada sección describe el estado actual del código: lo que arreglas sale de las secciones 6 y 7 y queda en una línea "Resuelto: …" al final de la sección. Se guarda en `docs/<feature>/review/<historia>-revision-critica.md`; el informe final lo enlaza. Detalle en `references/critical-review.md`.

## 1. ¿Sigue los patrones del repo y las normas de código limpio?

- Archivo parecido que imité: <ruta>
- Patrón nuevo que introduje (y por qué): <ninguno | cuál>

## 2. ¿Cambió más de lo pedido?

| Archivo | Nuevo o modificado | Responsabilidad |
|---|---|---|
| <ruta> | <n/m> | <una frase> |

Fuera de lo pedido (y por qué): <ninguno | lista>. Duplicados o lógica mezclada: <ninguno | cuáles y qué hice>

## 3. ¿Qué alternativas descartó y por qué?

- <alternativa descartada: por qué se eligió la otra opción>

## 4. ¿Hay casos límite probados?

| Caso | Prueba o comando | Salida real (resumen) |
|---|---|---|
| Entrada vacía | <...> | <...> |
| Datos corruptos | <...> | <...> |
| Fallo de red o timeout | <...> | <...> |
| Permisos insuficientes | <...> | <...> |

## 5. ¿Es lo más simple?

Si tuviera que dejarlo en la mitad de código, sobraría: <qué>

## 6. ¿Cumple las reglas de seguridad y errores?

| Zona sensible (autenticación, permisos, dinero, datos personales o privados, escritura de datos, llamada externa) | Archivo:línea | Qué hace |
|---|---|---|
| <zona> | <ruta:línea> | <una frase> |

- Dónde se valida y limpia lo que viene de fuera: <ruta:línea>
- Secretos que usa el flujo y cómo se comprobó que no salen en registros, errores ni interfaz: <comprobación y resultado>

## 7. ¿Dónde falla y qué suposiciones oculta?

Solo lo que sigue abierto: escenario o límite exacto (memoria, tiempo, concurrencia, vacíos, tamaño) y suposiciones (formato, nulos, zona horaria, codificación, saltos de línea, variables de entorno sin validar).

- <fallo o suposición y qué pasa>

---

Segunda opinión (obligatoria si toca seguridad o privacidad, datos, llamadas externas o IA, o el diff supera unas 200 líneas): <no aplica: motivo | hecha por <revisor>, <n> hallazgos; el resultado está en su propio documento>

## Regla de 3 minutos antes de fusionar (para la persona)

1. Leer solo: esquema de datos y tipos, contratos de la API, pruebas y el mapa de la sección 6.
2. Ejecutar (o pedir el registro real) de las pruebas y de un caso de error provocado a propósito.
3. Si el agente no explica por qué escribió algo, se borra y se pide más simple.

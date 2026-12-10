# Revisión crítica: <historia>

Fecha: <AAAA-MM-DD> · Historia: <ID y título> · Diff: <rama o commit>

> Instrucciones: responde con evidencia (ruta y línea, o salida real). Lo que no aplique, una línea: "No aplica: <motivo>". Un cambio trivial solo lleva la sección 1. Si descubres un problema, arréglalo y anótalo. Se guarda en `docs/<feature>/review/<historia>-critica.md`; el informe final lo enlaza. Detalle en `references/critical-review.md`.

## 1. Patrón y alcance

- Archivo parecido que imité: <ruta>
- Patrón nuevo que introduje (y por qué): <ninguno | cuál>
- Archivos tocados fuera de lo pedido (y por qué): <ninguno | lista>

## 2. Dónde falla

<escenario exacto o límite (memoria, tiempo, concurrencia, vacíos, tamaño) y qué pasa>

## 3. Suposiciones ocultas

<formato, nulos, zona horaria, codificación, saltos de línea, variables de entorno sin validar>

## 4. Simplicidad

Si tuviera que dejarlo en la mitad de código, sobraría: <qué>

## 5. Mapa de zonas sensibles (lo que la persona lee)

| Zona (autenticación, permisos, dinero, datos personales o privados, escritura de datos, llamada externa) | Archivo:línea | Qué hace |
|---|---|---|
| <zona> | <ruta:línea> | <una frase> |

## 6. Entradas y secretos

- Dónde se valida y limpia lo que viene de fuera: <ruta:línea>
- Secretos que usa el flujo y cómo se comprobó que no salen en registros, errores ni interfaz: <comprobación y resultado>

## 7. Evidencia de casos límite

| Caso | Prueba o comando | Salida real (resumen) |
|---|---|---|
| Entrada vacía | <...> | <...> |
| Datos corruptos | <...> | <...> |
| Fallo de red o timeout | <...> | <...> |
| Permisos insuficientes | <...> | <...> |

## 8. Diff en 5 líneas

| Archivo | Nuevo o modificado | Responsabilidad |
|---|---|---|
| <ruta> | <n/m> | <una frase> |

Duplicados o lógica mezclada: <ninguno | cuáles y qué hice>

## 9. Segunda opinión cruzada

Obligatoria si toca seguridad o privacidad, datos, llamadas externas o IA, o el diff supera unas 200 líneas. Revisor: <agente nuevo / otro modelo / otra sesión> · Recibió solo el diff y los criterios.

Pasó la skill `review-code`. Hallazgos: <n>. Tabla completa y comentarios `REVIEW CLAUDE` en el código: `docs/<feature>/review/<historia>-review-code.md`. Quedan **pendientes de la persona**: yo no los arreglo ni los borro hasta que los revise.

| Nº | Hallazgo (ruta:línea) | Gravedad | Estado (pendiente / arreglado / descartado y motivo) |
|---|---|---|---|
| <n> | <hallazgo> | <alta/media/baja> | pendiente |

## 10. Regla de 3 minutos antes de fusionar (para la persona)

1. Leer solo: esquema de datos y tipos, contratos de la API, pruebas y la sección 5.
2. Ejecutar (o pedir el registro real) de las pruebas y de un caso de error provocado a propósito.
3. Si el agente no explica por qué escribió algo, se borra y se pide más simple.

# Revisión crítica: <historia>

Fecha: <AAAA-MM-DD> · Historia: <ID y título> · Diff: <rama o commit> · Contestada por: <agente juez nuevo y modelo> · Revisión de código: <no aplica: motivo | hecha, n hallazgos, en `<historia>-revision-codigo.md`>

> La contesta un agente juez nuevo, no quien construyó (`references/critical-review.md`). Evidencia (ruta y línea, o salida real), en pocas líneas. Lo que no aplique, una línea: «No aplica: motivo». Un cambio trivial solo lleva la pregunta 1. Describe el estado actual del código. Un problema que encuentre el juez va en la pregunta donde aparece, como «⚠️ Problema: <qué falla, ruta:línea>. 🧪 Cómo verlo: <pasos y resultado>»; al arreglarlo se añade «Resuelto: <qué se cambió>». Los hallazgos de la revisión de código no se copian aquí: están en su informe. Se guarda en `docs/<feature>/review/<historia>-revision-critica.md`; el informe final lo enlaza. Detalle en `references/critical-review.md`.

## 1️⃣ Las 7 preguntas

Una línea de respuesta con evidencia cada una.

### 1. ¿Sigue los patrones del repo y las normas de código limpio?

- **Imité:** `<ruta>` · <de qué va ese patrón, en una frase, para entenderlo sin abrir el fichero>
- **Patrón nuevo (y por qué):** <ninguno | cuál: de qué va, en una frase, y por qué hizo falta>

### 2. ¿Cambió más de lo pedido?

- `<ruta>` · <nuevo | modificado> · <una frase de responsabilidad>
- **Fuera de lo pedido:** <ninguno | qué y por qué> · **Duplicados o lógica mezclada:** <ninguno | cuáles y qué hice>

### 3. ¿Qué alternativas descartó y por qué?

- <alternativa descartada → por qué se eligió la otra>

### 4. ¿Hay casos límite probados?

- **Entrada vacía:** `<prueba o comando>` ➜ <salida real, resumen>
- **Datos corruptos:** `<prueba o comando>` ➜ <salida real, resumen>
- **Fallo de red o timeout:** `<prueba o comando>` ➜ <salida real, resumen>
- **Permisos insuficientes:** `<prueba o comando>` ➜ <salida real, resumen>

### 5. ¿Es lo más simple?

- Si tuviera que dejarlo en la mitad de código, sobraría: <qué>

### 6. ¿Cumple las reglas de seguridad y errores?

- **Zonas sensibles** (autenticación, permisos, dinero, datos personales o privados, escritura de datos, llamada externa): `<ruta:línea>` · <qué hace>
- **Dónde se valida y limpia lo que viene de fuera:** `<ruta:línea>`
- **Secretos del flujo y cómo se comprobó que no salen en registros, errores ni interfaz:** <comprobación y resultado>

### 7. ¿Dónde falla y qué suposiciones oculta?

Solo lo que sigue abierto (si falla de verdad, va como «⚠️ Problema» con su 🧪): límites (memoria, tiempo, concurrencia, vacíos, tamaño) y suposiciones (formato, nulos, zona horaria, codificación, saltos de línea, variables de entorno sin validar).

- <fallo o suposición y qué pasa>

## 2️⃣ Antes de fusionar (para ti, 3 minutos)

1. Lee solo: esquema de datos y tipos, contratos de la API, pruebas y las zonas sensibles de la pregunta 6.
2. Ejecuta (o pide el registro real) las pruebas y un caso de error provocado a propósito: los de los «⚠️ Problema» de arriba sirven.
3. Si el agente no explica por qué escribió algo, se borra y se pide más simple.

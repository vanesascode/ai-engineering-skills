# Revisión crítica: <historia>

Fecha: <AAAA-MM-DD> · Historia: <ID y título> · Diff: <rama o commit> · Segunda opinión: <no aplica: motivo | hecha, n hallazgos, en `<historia>-revision-codigo.md`>

> Se rellena con evidencia (ruta y línea, o salida real), en pocas líneas. Lo que no aplique, una línea: «No aplica: motivo». Un cambio trivial solo lleva la pregunta 1. Describe el estado actual del código: lo que se arregla queda en una línea «Resuelto: …» dentro de su hallazgo. Se guarda en `docs/<feature>/review/<historia>-revision-critica.md`; el informe final lo enlaza. Detalle en `references/critical-review.md`.

## 🚦 Resumen

```
🔴 Abiertos: <n>     🟡 Por decidir: <n>     🟢 Resueltos: <n>
```

## 1️⃣ Hallazgos y cómo probarlos

Cada hallazgo dice **qué falla**, **dónde**, **cómo lo ves fallar tú** y **en qué estado está**. Si no se puede probar a mano, lo dice y explica por qué. Sin hallazgos: «No hay hallazgos abiertos».

### Hallazgo 1: <título corto> · 🔴 abierto | 🟡 por decidir | 🟢 resuelto

**Qué pasa:** <una frase, en llano>

```
<mini dibujo del antes y el después, si ayuda>
```

- 📍 **Dónde:** `<ruta:línea>`
- ⚠️ **Por qué importa:** <una frase: qué se rompe o se pierde>
- 🧪 **Cómo lo pruebas tú:** <o «No se puede probar a mano: motivo»>
    1. <una acción>
    2. <una acción>

    ➜ Si falla ves: <síntoma>. Si está bien ves: <resultado correcto>
- 🤖 **Prueba automática:** `<comando>` (`<archivo de prueba>`) · en rojo antes del arreglo: sí | no
- 🔧 **Estado:** abierto | por decidir: <qué decide la persona> | **Resuelto:** <qué se cambió, ruta:línea>

> Un hallazgo por problema, de más a menos grave. Las pruebas no gastan dinero ni crean datos en plataformas.

## 2️⃣ Las 7 preguntas

Una línea de respuesta con evidencia cada una. Lo que sale mal pasa a un hallazgo de arriba.

### 1. ¿Sigue los patrones del repo y las normas de código limpio?

- **Imité:** `<ruta>`
- **Patrón nuevo (y por qué):** <ninguno | cuál>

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

Solo lo que sigue abierto (si falla de verdad, es un hallazgo de arriba): límites (memoria, tiempo, concurrencia, vacíos, tamaño) y suposiciones (formato, nulos, zona horaria, codificación, saltos de línea, variables de entorno sin validar).

- <fallo o suposición y qué pasa>

## 3️⃣ Antes de fusionar (para ti, 3 minutos)

1. Lee solo: esquema de datos y tipos, contratos de la API, pruebas y las zonas sensibles de la pregunta 6.
2. Ejecuta (o pide el registro real) las pruebas y un caso de error provocado a propósito: los de los hallazgos de arriba sirven.
3. Si el agente no explica por qué escribió algo, se borra y se pide más simple.

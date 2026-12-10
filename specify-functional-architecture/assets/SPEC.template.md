# SPEC: <nombre de la funcionalidad>

Fecha: <AAAA-MM-DD> · Responsable: <persona> · Estado: <borrador | aprobado>
Basado en: <enlace a DISCOVERY.md> y <enlace a PILOT-BRIEF.md (estado aprobado)>

> Instrucciones: sustituye cada <...>. Borra estas notas al terminar.

## 1. Objetivo y alcance

<una o dos frases>

Dentro: <lista>
Fuera: <lista copiada de Discover, más los recortes del pilot brief (con su condición de incorporación)>

## 2. Actores y permisos

| Rol | Ver | Crear | Editar | Borrar | Acciones especiales |
|---|---|---|---|---|---|
| <rol> | <sí/no> | <sí/no> | <sí/no> | <sí/no> | <acción> |

## 3. Entidades y estados

### <Entidad>

Campos clave: <lista con tipo y si es obligatorio>

| Desde | Hacia | Quién lo dispara | Condición | Efecto secundario |
|---|---|---|---|---|
| <estado> | <estado> | <rol o sistema> | <regla> | <efecto> |

Datos que no se sobrescriben una vez aceptados: <lista>

## 4. Reglas de negocio

| # | Regla | Ejemplo | Origen |
|---|---|---|---|
| R1 | <regla> | <caso real> | [Verificado] / [Doc] / [Propuesta] |

## 5. Flujos

### Flujo 1: <nombre>

Disparador: <qué lo inicia>

| Paso | Componente | Acción | Si falla |
|---|---|---|---|
| 1 | <componente> | <acción> | <qué ocurre> |

Casos límite: <duplicado, reintento, cancelación, sistema caído...>

## 6. Criterios de aceptación

| # | Dado | Cuando | Entonces |
|---|---|---|---|
| A1 | <situación> | <acción> | <resultado verificable> |
| A2 | <métrica principal del brief> | <se mide en las condiciones del piloto> | <alcanza el umbral del brief> |
| A3 | <límite o kill-switch del brief §4> | <se da la condición> | <la herramienta se detiene o se niega> |

## 7. Requisitos no funcionales relevantes

<solo los que condicionan el diseño; incluye el techo de coste y el coste unitario del brief §5, y la instrumentación necesaria para medir la métrica principal>

## 8. Preguntas abiertas

| Pregunta | Quién responde | Qué bloquea |
|---|---|---|
| <pregunta> | <persona> | <decisión> |

## 9. Experiencia de usuario (solo si hay interfaz)

**Marca y tono:** <enlace a BRAND.md>

**Recorrido principal:** <disparador ➔ paso ➔ ★ momento crítico ➔ resultado>

| Paso | Objetivo del usuario | Qué ve / hace | Riesgo de duda o error |
|---|---|---|---|
| <paso> | <objetivo> | <qué> | <riesgo> |

**Pantallas**

| Pantalla | Acción principal | Información visible siempre | Bajo demanda |
|---|---|---|---|
| <pantalla> | <acción> | <info> | <info> |

**Wireframes:** <enlace o bloques de texto, con estados vacío / cargando / error>

**Prototipo:** <enlace: HTML, Figma o la app con datos falsos>

**Prueba de usabilidad**

| Tarea | Criterio | Resultado | Problema observado | Cambio |
|---|---|---|---|---|
| <tarea> | <criterio medible> | <resultado> | <problema> | <cambio> |

**Comprobaciones automáticas (Playwright):** <lista de lo que se verifica y su umbral>

**Inventario de elementos de interfaz**

| Elemento | Dónde aparece | Estados | Qué dato muestra o acción dispara |
|---|---|---|---|
| <elemento> | <pantallas> | <estados> | <dato o acción> |

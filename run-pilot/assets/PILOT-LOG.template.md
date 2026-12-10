# Registro del piloto: <funcionalidad>

Brief: [PILOT-BRIEF.md](PILOT-BRIEF.md) · Responsable de la decisión: <persona> · Estado: <preparando | en curso | pausado | apagado | cerrado>

> Instrucciones: copia este fichero a `docs/<feature>/PILOT-LOG.md`. Se rellena el mismo día; un día sin dato se anota como hueco. Borra estas notas al terminar.

## 1. Comprobación de arranque

| Prerrequisito (del brief) | Evidencia (dato, captura, enlace, salida) | Estado |
|---|---|---|
| Línea base medida | <valor, fecha y método> | <listo / falta> |
| La métrica principal se registra de punta a punta | <medición de prueba y dato registrado> | |
| Kill-switch: qué lo activa, quién y cómo (probado si es técnico) | | |
| Cauce de feedback rápido probado | | |
| Techo de coste configurado y gasto visible | | |
| Conjunto de evaluación cerrado y primera ejecución (si hay IA) | | |
| Accesos, permisos, horas comprometidas y entorno | | |

Inicio real: <AAAA-MM-DD> · Fin previsto: <AAAA-MM-DD>
Versión medida: <commit o etiqueta> · Modelo y prompt (si hay IA): <versión>

## 2. Registro diario

| Fecha | Uso (cuánto, quién) | Métrica principal | Secundarias | Incidencias (gravedad) | Feedback | Coste acumulado |
|---|---|---|---|---|---|---|
| <AAAA-MM-DD> | | | | | | |

## 3. Límites y cambios

| Fecha | Qué pasó (kill-switch, techo de coste, arreglo bloqueante, cambio del protocolo) | Decisión de la persona |
|---|---|---|

## 4. Revisión a mitad del piloto

<¿se mide bien?, ¿huecos?, ¿exposición prevista? y qué se corrigió del registro o la medición>

## 5. Paquete para la puerta 2

| Dato | Resultado | Umbral o referencia del brief | Origen |
|---|---|---|---|
| Métrica principal | | | |
| Secundarias | | | |
| Incidencias graves | | Kill-switch: <umbral> | |
| Coste real | | Techo: <valor> | |
| Horas reales | | Comprometidas: <valor> | |
| Evaluación de IA (si hay) | | Tolerancias de Discover | |

Huecos y desviaciones del protocolo: <lista, o "ninguno">

Siguiente paso: `plan-pilot-brief` en modo cierre.

# Roadmap: <nombre del proyecto>

Fecha: <AAAA-MM-DD> · Responsable: <persona> · Estado: <borrador | aprobado>
Reglas del proyecto: [CONSTITUTION.md](<ruta>)

> Instrucciones: sustituye cada <...>. Es un documento vivo: se actualiza al cambiar de fase y en cada replanificación. Detalla solo la siguiente funcionalidad.

## Estado actual

- **Funcionalidad en curso:** <ID y nombre>
- **Fase:** <Discover | Brief | Spec | Backlog | Build | Piloto | Decisión>
- **Siguiente skill:** <nombre de la skill y qué documento va a crear>
- **Próxima puerta:** <puerta 1 o 2, con fecha>
- **Última actualización:** <AAAA-MM-DD>

> Se actualiza al cerrar cada hito (puerta, spike, historia o fase), no solo en la replanificación. Recoge hitos: el estado de las PR lo dicen el tablero y GitHub. La Action `estado-del-proceso` lo comprueba en las PR que cierran una historia o tocan el backlog.

## Funcionalidades

Orden por valor, riesgo y dependencias. Estados: `Idea` · `Discover` · `Brief` · `Spec` · `Backlog` · `Build` · `Piloto` · `Go` · `Revisar` · `Parar`.

| ID | Funcionalidad | Hipótesis o valor (una línea) | Depende de | Estado | Condición para empezar | Documentos |
|---|---|---|---|---|---|---|
| F1 | <nombre> | <hipótesis> | — | <estado> | <condición> | [carpeta](<ruta>) |
| F2 | <nombre> | <valor> | F1 (Go) | Idea | <condición> | — |

## Siguiente funcionalidad en detalle

<Solo la que sigue: por qué va ahora, qué la desbloquea y qué pregunta de Discover queda abierta.>

## Descartado o aplazado

| Qué | Motivo | Condición para reabrir |
|---|---|---|
| <petición> | <motivo> | <condición> |

## Registro de replanificación

| Fecha | Qué lo provocó | Qué cambió en el roadmap | Constitución respetada | Mejoras de proceso propuestas | Decisión |
|---|---|---|---|---|---|
| <fecha> | <puerta 2 de F1: Go/Revisar/Parar> | <cambio> | <sí / no: qué principio> | <skill y cambio> | <aprobada / rechazada> |

# Flujos y contratos

Léelo al definir recorridos paso a paso y conexiones entre componentes.

## Flujos (3 a 5 clave)

Para cada flujo, desde el disparador hasta el cierre:

1. **Disparador:** qué lo inicia y quién.
2. **Camino feliz:** pasos numerados, con qué componente actúa en cada uno.
3. **Casos límite:** dato incompleto, duplicado, reintento, cancelación a mitad, sistema externo caído, permiso denegado.
4. **Resultado visible:** qué ve el usuario y qué queda registrado en cada fallo.

| Paso | Componente | Acción | Si falla |
|---|---|---|---|

## Acciones sin definir

Cada acción de la persona que aparece en el alcance, en los wireframes o en una métrica (por ejemplo "crear un enlace", "quitar", "exportar") tiene su flujo, una regla y un criterio de aceptación. Nada se nombra sin definir cómo se hace.

- Un elemento descrito con un adjetivo ("barra de formato mínima", "gestión de secciones") se enumera: qué botones o acciones tiene, dónde está y qué se guarda.
- Antes de prometer un formato, pregunta qué limita el formato de guardado (por ejemplo, Markdown no tiene color ni tamaño).

## Contratos e integraciones

Por cada conexión entre componentes documenta:

- Endpoint, topic o evento; método; autenticación o firma.
- Cuerpo de petición y respuesta con **JSON de ejemplo real** (de un caso verdadero, no inventado).
- **Idempotencia:** qué pasa si llega dos veces (clave de evento, upsert). Quién deduplica.
- Errores esperados y qué significa cada código.
- Reintentos: cuántos, con qué espera, para qué errores. Quién reintenta.
- Plazos de espera (timeouts).
- Qué ocurre si la integración **no está configurada** (¿falla, avisa o se omite?). Este caso suele pasar desapercibido y es el que explota en producción.

Plantilla por contrato:

```
Nombre:           <origen> -> <destino>
Protocolo:        <HTTP | Kafka | ...>
Endpoint/topic:   <ruta o nombre>
Autenticación:    <API key | firma HMAC | JWT>
Idempotencia:     <mecanismo>
Reintentos:       <número, espera, condiciones>
Timeout:          <valor>
Si no hay config: <comportamiento>
Ejemplo petición: <JSON>
Ejemplo respuesta:<JSON>
Errores:          <códigos y significado>
Origen:           [Verificado] | [Doc]
```

## Sistemas asíncronos (eventos, colas)

- Orden: ¿importa? Si sí, cómo se garantiza.
- Mensajes duplicados y perdidos: cómo se detectan.
- Mensajes con error: a dónde van y quién los revisa.

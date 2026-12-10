# Componentes, límites y propiedad del dato

Léelo al definir qué piezas hay y quién es dueño de cada dato.

## Componentes y límites

- Una frase por componente: qué hace y **qué no hace**. Ejemplo: "`api-gateway` reenvía peticiones; no tiene lógica de negocio."
- Si no puedes explicar un componente en una frase, está mal dividido.
- Antes de crear uno nuevo, comprueba si uno existente ya tiene esa responsabilidad.
- Diagrama de contexto (actores y sistemas externos) y de componentes, con flechas rotuladas (protocolo y sentido): `POST firmado`, `Kafka`, `lee BBDD`.

| Componente | Responsabilidad | Lo que NO hace | Origen |
|---|---|---|---|

## Propiedad del dato (única fuente de verdad)

| Entidad | Dueño único | Dónde se guarda | Quién la lee | Quién puede escribirla |
|---|---|---|---|---|

Reglas:
- Si dos sitios escriben el mismo dato, es un defecto de diseño: elige uno.
- Marca los datos **derivados** (calculados al leer, o solo de front) para que nadie los guarde.
- Si un sistema solo lee de otro, dilo; no hace falta copiar el dato.
- Si el dato vive en un sistema externo (ERP, almacén), define qué copia local se admite y cuándo caduca.

## Verificación de lo existente

Cuando documentes un sistema que ya existe, comprueba al menos las conexiones críticas en el código (quién llama a quién, con qué URL y con qué variable de entorno). Lo que solo esté en documentación se marca `[Doc]`: la documentación se desactualiza.

# Horas reales

Fecha: <AAAA-MM-DD> · Responsable: <persona> · Estado: <borrador | revisado>

Las horas reales se miden con `node scripts/hours.mjs`, que suma los intervalos entre mensajes de las sesiones de Claude Code y descarta las pausas de más de 20 minutos. Es una estimación del trabajo activo en las sesiones: no cuenta lo que se hace fuera de ellas y sí cuenta la espera de una prueba manual si dura menos de 20 minutos.

```
node scripts/hours.mjs --from <AAAA-MM-DD>
node scripts/hours.mjs --from <AAAA-MM-DD> --to <AAAA-MM-DD> --gap 30
node scripts/hours.mjs --only <trozo-del-nombre-de-la-carpeta>
```

Por defecto suma las sesiones de la carpeta del proyecto donde se ejecuta. `--only` filtra por un trozo del nombre de la carpeta de sesiones; con varios, separados por comas (por ejemplo la app y el repositorio de skills).

## Referencia

| Periodo | Horas |
|---|---|
| <fase o fechas> | <h> |

La ventana de construcción tiene <h> h comprometidas (`BACKLOG.md`).

## Por historia

Al cerrar cada historia se anota aquí el resultado de `node scripts/hours.mjs --from <día de la rama> --to <día del cierre>`. Si dos historias comparten día, se reparte a ojo y se dice.

| Historia | Estimadas | Reales | Rango medido | Nota |
|---|---|---|---|---|
| <ID> | <h del backlog> | <h> | <desde> a <hasta> | <qué se repartió a ojo, o nada> |

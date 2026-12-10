# Versiones fechadas de la spec

Léelo antes de modificar un `SPEC.md`, `ARCHITECTURE.md` o `BRAND.md` aprobado (al plegar un delta o al rehacerlos).

La persona quiere conservar cada spec aprobada con su fecha.

- `SPEC.md` y `ARCHITECTURE.md` llevan siempre `Estado: aprobado (<persona>, AAAA-MM-DD)` en la cabecera. Esa fecha es la de la aprobación.
- Las versiones vivas están en la raíz de la carpeta de la funcionalidad (`docs/<feature>/`). Las anteriores están en `docs/<feature>/archive/`.
- **Antes de modificar** un `SPEC.md`, `ARCHITECTURE.md` o `BRAND.md` aprobado (al plegar un delta o al rehacerlos), copia el fichero tal cual a `archive/SPEC-AAAA-MM-DD.md` (o `ARCHITECTURE-AAAA-MM-DD.md`), con la fecha de su aprobación. No renombres ni muevas el vivo: copia, y después edita. Si ya existe una copia con esa fecha (varias versiones aprobadas el mismo día), añade un sufijo: `-2`, `-3`.
- Después de editar, el fichero vivo recibe la fecha de la nueva aprobación y una línea al final de la cabecera: `Sustituye a: archive/SPEC-AAAA-MM-DD.md (motivo en una frase)`. Si el delta lo aprobó la persona, enlaza también el ticket.
- Cuando los documentos viven en un repositorio, `archive/` **no se sube**: el historial de git hace de archivo (un commit por cada cambio aprobado, con su fecha). La carpeta `archive/` queda solo en el espacio de trabajo local. Una vez subidos los documentos al repositorio, los vivos son los del repo y se modifican allí.
- Los ficheros de `archive/` son de solo lectura: no se editan, no se leen para decidir (la fuente de verdad es el vivo) y solo se consultan para ver qué cambió y cuándo.
- Si la persona no aprobó el cambio, no se archiva ni se sobrescribe nada: se queda como borrador.
- Si aún no existe ninguna versión aprobada (primera spec), no hay nada que archivar.

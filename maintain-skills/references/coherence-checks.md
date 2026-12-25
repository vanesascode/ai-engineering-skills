# Comprobaciones de coherencia

Léelo en el paso 6 y en la auditoría completa. Las comprobaciones 1 a 4, la de cabeceras y la de references del apartado 6 están juntas en `scripts/check-skills.sh`, que también ejecuta el hook `pre-commit` (`.githooks/`, activado con `git config core.hooksPath .githooks`): bloquea si hay errores y solo avisa de tamaños y de references que faltan en la guía. La Action `.github/workflows/check-skills.yml` lo repite en cada PR (job `check-skills`); la lista de términos prohibidos no se versiona, así que en la Action sale del secreto `SKILLS_BANNED_TERMS` del repositorio y, si falta, esa comprobación no corre y la Action lo avisa (cómo crearlo: apartado "En GitHub" del `README.md`). Las comprobaciones 5 a 7 requieren criterio y no las hace el script. Ejecuta los comandos desde la raíz del repositorio de skills (Git Bash o una shell POSIX) y pega su salida en el informe. Una comprobación que no se ejecutó no cuenta como pasada.

## 1. Referencias rotas

Toda ruta a `references/` o `assets/` que se cite debe existir.

```bash
grep -rhoE "(\.\./[a-z-]+/)?(references|assets)/[A-Za-z0-9._-]+\.md" --include=*.md . | sort -u |
  while read r; do [ -z "$(find . -path "*${r#../}" | head -1)" ] && echo "ROTA: $r"; done
```

## 2. Ficheros huérfanos

Todo fichero de `references/` y `assets/` debe estar citado en el `SKILL.md` de su skill (o en otra skill que lo use).

```bash
for f in */references/*.md */assets/*.md; do b=$(basename "$f"); grep -rq "$b" --include=*.md . --exclude="$b" || echo "HUÉRFANO: $f"; done
```

## 3. Tamaños

```bash
for f in */SKILL.md; do d=$(sed -n '/^description:/p' "$f"); printf "%5s palabras  %4s car. description  %s\n" "$(wc -w <"$f")" "${#d}" "$f"; done
```

Compara con los presupuestos de `placement.md`.

**Cabeceras.** El `name` y la `description` de cada `SKILL.md` son YAML: si el texto lleva dos puntos seguidos de espacio, va entre comillas simples (`description: '…'`). El script bloquea el commit si faltan.

## 4. Términos prohibidos

Nombres de empresas, productos, repos, clientes o personas que no deben aparecer. La lista vive en un fichero local **que no se sube** (`.skills-banned-terms`, una palabra por línea, en `.gitignore`), porque la propia lista ya sería un dato que no debe publicarse.

```bash
[ -f .skills-banned-terms ] && grep -rniwF -f .skills-banned-terms --include=*.md . | grep -v "Ejemplo:" 
```

Si no existe el fichero, dilo en el informe y pregunta a la persona qué términos incluir.

## 5. Contradicciones y copias

Para la regla que cambias, busca sus palabras clave y sinónimos en todo el repositorio y lee cada aparición:

```bash
grep -rn -i "<palabra clave>\|<sinónimo>" --include=*.md .
```

Cada aparición debe decir lo mismo que la regla, o ser una referencia a su único sitio. Revisa también las reglas cercanas que podrían chocar (por ejemplo, "archivar en `archive/`" frente a "el historial de git es el archivo").

## 6. Ciclo y numeración

- El orden de `AGENT-PROCESS-GUIDE.md`, el de `README.md` y el de la guía del ciclo de vida coinciden.
- Cada skill nueva o retirada aparece (o desaparece) en las tres.
- Las descripciones no llevan números de fase que contradigan ese orden.
- Si el cambio afecta a la metodología o añade algo importante, `CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md` lo recoge. Comprueba que cada reference de cada skill está en su mapa de references:

```bash
for f in */references/*.md; do grep -q "$(basename "$f")" CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md || echo "FALTA EN CICLO: $f"; done
```

## 7. Lectura final

Lee entera la sección que cambiaste y la de alrededor, como la leería un agente sin contexto: ¿se entiende sola?, ¿dice cuándo aplicarla?, ¿choca con algo de la misma skill?

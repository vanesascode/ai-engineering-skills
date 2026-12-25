#!/usr/bin/env bash
# Comprobaciones mecánicas de coherencia del repositorio de skills.
# Bloquean (salida 1): referencias rotas, ficheros huérfanos, términos prohibidos, cabeceras que no son YAML válido.
# Solo avisan: tamaños por encima del límite y references que faltan en la guía del ciclo de vida.
# Uso: bash scripts/check-skills.sh   (desde cualquier carpeta del repo)

cd "$(git rev-parse --show-toplevel)" || exit 1
errores=0
avisos=0

echo "== Referencias rotas"
while read -r r; do
  [ -z "$r" ] && continue
  if [ -z "$(find . -path "*${r#../}" -not -path "./.git/*" | head -1)" ]; then
    echo "  ERROR: no existe $r"; errores=$((errores+1))
  fi
done < <(grep -rhoE "(\.\./[a-z-]+/)?(references|assets)/[A-Za-z0-9._-]+\.md" --include=*.md . | sort -u)

echo "== Ficheros huérfanos"
for f in */references/*.md */assets/*.md; do
  [ -e "$f" ] || continue
  b=$(basename "$f")
  grep -rqF "$b" --include=*.md --exclude="$b" . || { echo "  ERROR: nadie cita $f"; errores=$((errores+1)); }
done

echo "== Términos prohibidos"
if [ -f .skills-banned-terms ]; then
  hits=$(grep -rniwF -f <(grep -v '^[[:space:]]*$' .skills-banned-terms) --include=*.md . | grep -v "Ejemplo:")
  if [ -n "$hits" ]; then
    echo "$hits" | sed 's/^/  ERROR: /'; errores=$((errores+$(echo "$hits" | wc -l)))
  fi
else
  echo "  AVISO: no existe .skills-banned-terms; no se comprobaron términos"; avisos=$((avisos+1))
fi

echo "== Cabeceras"
for f in */SKILL.md; do
  cabecera=$(tr -d '\r' <"$f" | awk 'NR==1 { if ($0 != "---") exit; next } $0 == "---" { exit } { print }')
  for campo in name description; do
    valor=$(printf '%s\n' "$cabecera" | sed -n "s/^$campo: *//p")
    if [ -z "$valor" ]; then
      echo "  ERROR: a la cabecera de $f le falta $campo"; errores=$((errores+1)); continue
    fi
    case "$valor" in
      \'*\') dentro=${valor#\'}; dentro=${dentro%\'}
        if printf '%s' "$dentro" | sed "s/''//g" | grep -q "'"; then
          echo "  ERROR: $campo de $f tiene una comilla simple dentro; escríbela doble ('')"; errores=$((errores+1))
        fi ;;
      \"*\") ;;
      *": "*|*" #"*|*:|[\'\"\[\{\>\|\*\&\!%@\`]*)
        echo "  ERROR: $campo de $f necesita comillas simples alrededor (lleva dos puntos u otro signo que rompe la cabecera)"; errores=$((errores+1)) ;;
    esac
  done
done

echo "== Tamaños"
for f in */SKILL.md; do
  palabras=$(wc -w <"$f")
  d=$(sed -n '/^description:/p' "$f")
  [ "$palabras" -gt 2000 ] && { echo "  AVISO: $f tiene $palabras palabras (límite orientativo 2000)"; avisos=$((avisos+1)); }
  [ "${#d}" -gt 400 ] && { echo "  AVISO: description de $f tiene ${#d} caracteres (límite orientativo 400)"; avisos=$((avisos+1)); }
done

echo "== References en la guía del ciclo de vida"
if [ -f CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md ]; then
  for f in */references/*.md; do
    grep -qF "$(basename "$f")" CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md || { echo "  AVISO: $f no está en CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md"; avisos=$((avisos+1)); }
  done
fi

echo
echo "Resultado: $errores errores, $avisos avisos"
if [ "$avisos" -gt 0 ]; then
  echo "💡 Recomendación: hay avisos. Pide al agente que ejecute la skill maintain-skills para decidir qué recortar o corregir."
fi
[ "$errores" -eq 0 ]

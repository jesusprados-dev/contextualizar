#!/usr/bin/env bash
# Diagnóstico de los .md de un proyecto SIN leerlos: tamaño, crecimiento y correcciones acumuladas.
# Solo lee; no cambia nada.
#
# Uso:  bash diagnostico.sh [carpeta del proyecto] [ruta a excluir]...
# Ej.:  bash diagnostico.sh . docs/historico CHANGELOG.md
#
# Las rutas a excluir (carpetas o archivos) son relativas a la carpeta del proyecto: ahí va lo histórico.
# Necesita bash, awk y sort. Con git, además, dice cuánto ha crecido cada documento en 90 días.

cd "${1:-.}" || exit 1
[ $# -gt 0 ] && shift
MIN=10240   # por debajo de 10 KB no merece la pena mirarlo
MAX=15      # cuántos documentos se enseñan
TAB=$(printf '\t')
CON_GIT=0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 && CON_GIT=1

listar() {
  if [ "$CON_GIT" = 1 ]; then
    git ls-files -z -co --exclude-standard -- '*.md'
    # Los que se cargan solos pueden estar en .gitignore: se miran igual.
    for f in CLAUDE.md CLAUDE.local.md; do [ -f "$f" ] && printf '%s\0' "$f"; done
  else
    find . \( -name node_modules -o -name .git -o -name vendor -o -name .venv \) -prune -o -type f -name '*.md' -print0
  fi
}

# Deja pasar los archivos que existen y no están excluidos, siempre como «./ruta».
filtrar() {
  while IFS= read -r -d '' f; do
    f=${f#./}
    [ -f "$f" ] || continue
    for x in "$@"; do
      x=${x#./}; x=${x%/}
      [ -n "$x" ] || continue
      case "$f" in "$x"|"$x"/*) continue 2 ;; esac
    done
    printf './%s\0' "$f"
  done
}

# Marcas: símbolos de «esto cambió» y tachados. Palabras: lo mismo dicho con letras (español e inglés).
medir() {
  LC_ALL=C xargs -0 awk -v min="$MIN" '
    { b[FILENAME] += length($0) + 1
      l = $0
      m[FILENAME] += gsub(/↻/, "", l) + gsub(/🔄/, "", l) + gsub(/~~[^~]+~~/, "", l)
      l = tolower($0)
      p[FILENAME] += gsub(/rectific|corregido el|ya no es así|superad[oa] por|obsolet|supersed|deprecated|no longer|outdated/, "", l)
    }
    END { for (f in b) if (b[f] >= min) printf "%d\t%d\t%d\t%s\n", m[f], b[f], p[f], substr(f, 3) }'
}

printf 'KB\tcrece90d\tmarcas\tpalabras\tdocumento\n'
listar | filtrar "$@" | sort -zu | medir | sort -t"$TAB" -k1,1nr -k2,2nr | {
  n=0
  while IFS="$TAB" read -r m b p f; do
    n=$((n + 1))
    [ "$n" -gt "$MAX" ] && continue
    c='-'
    if [ "$CON_GIT" = 1 ]; then
      c='nuevo'   # hace 90 días no estaba en git con ese nombre
      r=$(git rev-list -1 --before='90 days ago' HEAD -- "$f" 2>/dev/null)
      v=0
      [ -n "$r" ] && v=$(git cat-file -s "$r:./$f" 2>/dev/null || echo 0)
      [ "$v" -gt 0 ] && c=$(printf '%+d%%' $(( (b - v) * 100 / v )))
    fi
    printf '%s\t%s\t%s\t%s\t%s\n' "$(( (b + 512) / 1024 ))" "$c" "$m" "$p" "$f"
  done
  [ "$n" -gt "$MAX" ] && printf '(y %s documentos más de 10 KB, con menos marcas)\n' "$((n - MAX))"
  [ "$n" -eq 0 ] && printf '(ningún documento pasa de 10 KB)\n'
  exit 0
}

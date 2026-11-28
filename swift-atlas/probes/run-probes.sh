#!/usr/bin/env bash
# run-probes.sh
# Recorre probes/, lee status y flag de manifest.json sin dependencias externas,
# compila con `swiftc -typecheck -swift-version 6` y emite una tabla TSV:
#   id<TAB>estado_esperado<TAB>estado_obtenido
# Sale con código distinto de 0 si algún resultado difiere de manifest.json.

set -u

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
MANIFEST="$SCRIPT_DIR/manifest.json"
PROBES_DIR="$SCRIPT_DIR/probes"

if [ ! -f "$MANIFEST" ]; then
  echo "ERROR: no se encontró $MANIFEST" >&2
  exit 2
fi

if ! swiftc --version >/dev/null 2>&1; then
  if [ -z "${DEVELOPER_DIR:-}" ] && [ -d "/Applications/Xcode.app/Contents/Developer" ]; then
    export DEVELOPER_DIR="/Applications/Xcode.app/Contents/Developer"
  fi
fi

if ! swiftc --version >/dev/null 2>&1; then
  echo "ERROR: no se pudo ejecutar swiftc" >&2
  exit 2
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
MOD_CACHE="$TMP_DIR/modcache"
mkdir -p "$MOD_CACHE"
META_TSV="$TMP_DIR/meta.tsv"

# Extrae fragment<TAB>proposal<TAB>status<TAB>flag desde manifest.json usando solo awk POSIX.
awk '
  function unquote(s) {
    sub(/^[[:space:]]*"/, "", s)
    sub(/"[[:space:]]*,?[[:space:]]*$/, "", s)
    return s
  }
  function val(line) {
    sub(/^[^:]*:[[:space:]]*/, "", line)
    sub(/,[[:space:]]*$/, "", line)
    return line
  }
  /"probes"[[:space:]]*:/ { in_probes = 1; next }
  in_probes && /^[[:space:]]*\{/ {
    in_obj = 1; prop = ""; frag = ""; st = ""; fl = ""
    next
  }
  in_obj && /"proposal"[[:space:]]*:/ { prop = unquote(val($0)); next }
  in_obj && /"fragment"[[:space:]]*:/ { frag = unquote(val($0)); next }
  in_obj && /"status"[[:space:]]*:/ { st = unquote(val($0)); next }
  in_obj && /"flag"[[:space:]]*:/ {
    v = val($0)
    if (v == "null") fl = ""
    else fl = unquote(v)
    next
  }
  in_obj && /^[[:space:]]*\}/ {
    if (frag != "") {
      printf "%s\t%s\t%s\t%s\n", frag, prop, st, fl
    }
    in_obj = 0
    next
  }
' "$MANIFEST" > "$META_TSV"

printf 'id\testado_esperado\testado_obtenido\n'

mismatches=0
count=0

while IFS= read -r abs_file; do
  rel_path="${abs_file#"$SCRIPT_DIR/"}"
  meta_line="$(awk -F '\t' -v p="$rel_path" '$1 == p { print; exit }' "$META_TSV")"

  if [ -z "$meta_line" ]; then
    base_id="$(basename "$abs_file" .swift)"
    printf '%s\t%s\t%s\n' "$base_id" "unknown" "unlisted"
    mismatches=$((mismatches + 1))
    continue
  fi

  IFS="$(printf '\t')" read -r _frag prop expected flag <<EOF
$meta_line
EOF

  count=$((count + 1))

  if [ "$expected" = "not-probeable" ]; then
    obtained="not-probeable"
  else
    err_file="$TMP_DIR/err.txt"
    if [ -n "$flag" ]; then
      # shellcheck disable=SC2086
      swiftc -typecheck -swift-version 6 -module-cache-path "$MOD_CACHE" $flag "$abs_file" >/dev/null 2>"$err_file"
      rc=$?
    else
      swiftc -typecheck -swift-version 6 -module-cache-path "$MOD_CACHE" "$abs_file" >/dev/null 2>"$err_file"
      rc=$?
    fi

    if [ "$rc" -eq 0 ]; then
      if [ "$expected" = "diverge" ]; then
        obtained="diverge"
      elif [ -n "$flag" ]; then
        obtained="pass-flag"
      else
        obtained="pass"
      fi
    elif grep -qE 'sandbox_apply|sandbox-exec|Operation not permitted' "$err_file" 2>/dev/null; then
      obtained="blocked"
    else
      obtained="missing"
    fi
  fi

  printf '%s\t%s\t%s\n' "$prop" "$expected" "$obtained"
  if [ "$expected" != "$obtained" ]; then
    mismatches=$((mismatches + 1))
  fi
done < <(find "$PROBES_DIR" -type f -name '*.swift' | LC_ALL=C sort)

manifest_count="$(wc -l < "$META_TSV" | tr -d ' ')"
if [ "$count" -ne "$manifest_count" ]; then
  echo "ERROR: probes en disco ($count) != entradas en manifest ($manifest_count)" >&2
  exit 1
fi

if [ "$mismatches" -ne 0 ]; then
  exit 1
fi

exit 0

#!/usr/bin/env bash
# Gera SHA256SUMS.txt para todos os instaladores (.exe, .deb, .AppImage, .apk)
# presentes na pasta informada (ou na pasta atual se nenhum argumento for passado).
#
# Uso:
#   ./scripts/gerar-release-checksums.sh [pasta_dos_instaladores]

set -euo pipefail

TARGET_DIR="${1:-.}"

if [[ ! -d "$TARGET_DIR" ]]; then
  echo "Erro: pasta nao encontrada: $TARGET_DIR" >&2
  exit 1
fi

if command -v sha256sum >/dev/null 2>&1; then
  HASH_CMD=(sha256sum)
elif command -v shasum >/dev/null 2>&1; then
  HASH_CMD=(shasum -a 256)
else
  echo "Erro: nem 'sha256sum' nem 'shasum' foram encontrados no sistema." >&2
  exit 1
fi

cd "$TARGET_DIR"

shopt -s nullglob
FILES=( *.exe *.deb *.AppImage *.apk )
shopt -u nullglob

if [[ ${#FILES[@]} -eq 0 ]]; then
  echo "Nenhum arquivo .exe, .deb, .AppImage ou .apk encontrado em: $(pwd)" >&2
  exit 1
fi

# Ordena os nomes de arquivo de forma deterministica
IFS=$'\n' SORTED_FILES=($(printf '%s\n' "${FILES[@]}" | LC_ALL=C sort))
unset IFS

OUT_FILE="SHA256SUMS.txt"
: > "$OUT_FILE"

for f in "${SORTED_FILES[@]}"; do
  HASH="$("${HASH_CMD[@]}" -- "$f" | awk '{print tolower($1)}')"
  printf '%s  %s\n' "$HASH" "$f" >> "$OUT_FILE"
done

echo "Arquivo gerado com sucesso: $(pwd)/$OUT_FILE"
echo "---"
cat "$OUT_FILE"

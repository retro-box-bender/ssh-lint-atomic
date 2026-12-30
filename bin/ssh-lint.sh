#!/usr/bin/env bash
set -euo pipefail
cfg="${SSH_CONFIG_PATH:-$HOME/.ssh/config}"
out="${SSH_LINT_OUT:-ssh-lint.md}"
tmp=$(mktemp "${out}.XXXXXX")
{ printf '| line | rule |\n| --- | --- |\n'
  grep -niE '^(PermitRootLogin|ForwardAgent)[[:space:]]+yes' "$cfg" | while IFS=: read -r ln txt; do
    printf '| %s | %s |\n' "$ln" "$txt"
  done
} > "$tmp"
mv -f "$tmp" "$out"
#!/usr/bin/env bash
set -euo pipefail

minimum="${MIN_DOMAIN_COVERAGE:-80}"

if [ "$#" -eq 0 ]; then
  echo "uso: $0 <lcov.info> [<lcov.info> ...]" >&2
  exit 2
fi

awk -v minimum="$minimum" '
  /^SF:/ {
    file = substr($0, 4)
    in_domain = (file ~ /(^|[\/\\])lib[\/\\](.*[\/\\])?domain[\/\\]/)
    if (in_domain) files++
  }
  in_domain && /^LF:/ { found += substr($0, 4) }
  in_domain && /^LH:/ { hit += substr($0, 4) }
  END {
    if (files == 0 || found == 0) {
      print "Nenhuma linha de domínio encontrada nos relatórios de cobertura." > "/dev/stderr"
      exit 1
    }
    percent = 100 * hit / found
    printf "Cobertura do domínio: %.1f%% (%d de %d linhas em %d arquivos; mínimo %d%%)\n", percent, hit, found, files, minimum
    if (percent < minimum) exit 1
  }
' "$@"

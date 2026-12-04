#!/usr/bin/env bash
set -uo pipefail

cd "$(dirname "$0")/../.."
mkdir -p .ai/logs

etapas=("$@")
[ ${#etapas[@]} -eq 0 ] && etapas=(format analyze test)

falhou=0
for etapa in "${etapas[@]}"; do
  log=".ai/logs/$etapa.log"
  if melos run "$etapa" >"$log" 2>&1; then
    echo "OK   $etapa"
  else
    falhou=1
    echo "FALHA $etapa (log completo em $log)"
    grep -nE "error|Error|FAILED|Failed|failed|Exception|Expected|Actual|Changed|info -|warning -|Some tests failed|\[E\]" "$log" \
      | grep -vE "^\s*$|0 errors|No issues found" \
      | head -n "${LIMITE_LINHAS:-40}"
  fi
done

exit $falhou

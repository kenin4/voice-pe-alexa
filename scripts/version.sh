#!/bin/bash
# version.sh tag     -> último release oficial
# version.sh hace-falta -> "si" si lo publicado no corresponde a ese release y REVISION
set -euo pipefail
cd "$(dirname "$0")/.."
# Por la redirección web y no por la API: sin token, la API limita a los runners.
tag() {
  local url
  url=$(curl -fsSL -o /dev/null -w '%{url_effective}' \
    https://github.com/esphome/home-assistant-voice-pe/releases/latest)
  echo "${url##*/}"
}
case "${1:-}" in
  tag) tag ;;
  hace-falta)
    quiero="$(tag).$(cat REVISION)"
    hay=$(curl -fsSL https://kenin4.github.io/voice-pe-alexa/manifest.json 2>/dev/null |
      python3 -c 'import sys,json;print(json.load(sys.stdin)["version"])' 2>/dev/null || true)
    [ "$quiero" = "$hay" ] && echo no || echo si ;;
  *) echo "uso: version.sh tag|hace-falta" >&2; exit 2 ;;
esac

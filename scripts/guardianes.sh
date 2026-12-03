#!/bin/bash
# Pruebas guardianes de docs/SEGURIDAD.md.
set -uo pipefail
cd "$(dirname "$0")/.."
fallos=0
falla() { echo "FALLA: $1"; fallos=$((fallos + 1)); }

# Puntos 5 y 6: el firmware es público; ni credenciales ni secrets.yaml.
grep -nE '!secret|^\s*(ssid|password|key|psk)\s*:' voice-pe-alexa.yaml && falla "credencial o !secret en el YAML"
git ls-files | grep -E '(^|/)secrets\.ya?ml$' && falla "secrets.yaml versionado"
# Punto 15: actualizaciones solo por HTTPS desde este repo.
grep -q 'source: https://kenin4.github.io/voice-pe-alexa/manifest.json' voice-pe-alexa.yaml || falla "cambió el origen de actualizaciones"
# Cadena de suministro: acciones fijadas por SHA.
grep -rhE '^\s*(- )?uses:' .github/workflows | grep -vE '@[0-9a-f]{40}( |$)' && falla "acción sin fijar por SHA"

[ "$fallos" -eq 0 ] && echo "guardianes: todo en verde" || { echo "guardianes: $fallos fallo(s)"; exit 1; }

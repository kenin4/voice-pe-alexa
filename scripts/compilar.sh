#!/bin/bash
# Compila el firmware para un release oficial y deja el sitio a publicar en dist/.
# Uso: scripts/compilar.sh [tag-oficial]   (sin tag: el último release)
set -euo pipefail
cd "$(dirname "$0")/.."
ORIGEN=https://github.com/esphome/home-assistant-voice-pe
TAG=${1:-$(scripts/version.sh tag)}
[[ $TAG =~ ^[0-9]+(\.[0-9]+){1,3}$ ]] || { echo "tag inesperado: $TAG" >&2; exit 2; }
VERSION="$TAG.$(cat REVISION)"

rm -rf upstream dist
git clone -q --depth 1 --branch "$TAG" "$ORIGEN" upstream

# La misma versión de ESPHome con la que Nabu Casa compila ese release.
ESPHOME=$(sed -n 's/^ *esphome-version: *\([0-9][0-9a-z.]*\).*/\1/p' upstream/.github/workflows/build.yml | head -1)
[ -n "$ESPHOME" ] || { echo "no encontré esphome-version en upstream" >&2; exit 1; }
PY=${PYTHON:-$(command -v python3.13 || command -v python3)}
"$PY" -m venv .venv
.venv/bin/pip install -q "esphome==$ESPHOME"
.venv/bin/esphome -s version_alexa "$VERSION" compile voice-pe-alexa.yaml

.venv/bin/python scripts/manifiesto.py "$TAG" "$VERSION"

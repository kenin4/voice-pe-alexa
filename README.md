# voice-pe-alexa

Firmware de [Home Assistant Voice PE](https://github.com/esphome/home-assistant-voice-pe)
oficial más la palabra de activación **Alexa** (modelo `alexa` de microWakeWord), para
cambiar los altavoces Alexa de casa sin que la familia cambie de costumbre.

Proyecto personal, sin relación con Amazon, Nabu Casa ni ESPHome. "Alexa" es marca de Amazon.

## Cómo funciona

GitHub Actions revisa a diario el último release oficial. Si es nuevo, lo compila con la
misma versión de ESPHome y publica binarios y `manifest.json` en GitHub Pages. El Voice PE
lo ofrece como actualización en Home Assistant; se instala cuando tú quieras.

Versión = `<release oficial>.<REVISION>`. Para republicar tras un cambio, sube `REVISION`.

## Compilar

    scripts/compilar.sh          # último release oficial
    scripts/compilar.sh 26.9.0

## Primera instalación (una vez, por Wi-Fi)

    .venv/bin/esphome -s version_alexa 26.9.0.1 upload voice-pe-alexa.yaml --device <IP>

El firmware no lleva credenciales: el Wi-Fi y la clave de la API quedan guardados en el
equipo. Después, en Home Assistant: palabra de activación → Alexa.

## Volver al oficial

Por USB-C desde <https://esphome.github.io/home-assistant-voice-pe/>.

## Diferencias con el oficial

Modelo `alexa` añadido; actualizaciones desde este repo; sin el interruptor "Beta
firmware" ni `dashboard_import`.

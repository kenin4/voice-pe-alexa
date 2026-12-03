"""Copia los binarios compilados a dist/ y escribe el manifest.json que lee el PE."""
import hashlib, json, pathlib, shutil, sys

tag, version = sys.argv[1], sys.argv[2]
build = next(pathlib.Path(".esphome/build").glob("*/.pioenvs/*"))
dist = pathlib.Path("dist")
(dist / version).mkdir(parents=True, exist_ok=True)


def copiar(origen, destino):
    ruta = dist / version / destino
    shutil.copy(build / origen, ruta)
    datos = ruta.read_bytes()
    return {"path": f"{version}/{destino}", "md5": hashlib.md5(datos).hexdigest(),
            "sha256": hashlib.sha256(datos).hexdigest()}


ota = copiar("firmware.ota.bin", "voice-pe-alexa.ota.bin")
ota["summary"] = f"Firmware oficial {tag} + palabra de activación Alexa."
ota["release_url"] = f"https://github.com/esphome/home-assistant-voice-pe/releases/tag/{tag}"
fabrica = copiar("firmware.factory.bin", "voice-pe-alexa.factory.bin")
fabrica["offset"] = 0
manifiesto = {"name": "kenin4.Voice PE Alexa", "version": version, "home_assistant_domain": "esphome",
              "new_install_prompt_erase": False,
              "builds": [{"chipFamily": "ESP32-S3", "ota": ota, "parts": [fabrica]}]}
(dist / "manifest.json").write_text(json.dumps(manifiesto, indent=2) + "\n")
print("dist/ listo:", version)

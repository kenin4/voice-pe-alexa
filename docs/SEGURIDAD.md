# Seguridad — voice-pe-alexa

Guía de 25 puntos (`PRODUCT-FRAMEWORK.md` §8, v1.3.0).

| # | Estado | Evidencia |
|---|---|---|
| 1 | no aplica — no hay base de datos | — |
| 2 | no aplica — no hay datos de usuarios | — |
| 3 | no aplica — no hay API | — |
| 4 | no aplica — no hay respuestas a terceros | — |
| 5 | cumple | Sin credenciales; `scripts/guardianes.sh` y gitleaks |
| 6 | cumple | El YAML no usa `!secret`; Wi-Fi y clave quedan en el equipo (guardián) |
| 7 | cumple | No hay secretos propios; si gitleaks halla uno, rotar y luego purgar |
| 8 | parcial | Heredado del oficial: API cifrada con clave puesta por HA; OTA `esphome` sin contraseña en la red local |
| 9 | no aplica — no hay sesiones | — |
| 10 | no aplica — no hay contraseñas | — |
| 11 | no aplica — no hay cuentas propias | — |
| 12 | cumple | El tag oficial se valida antes de usarse (`scripts/compilar.sh`) |
| 13 | cumple | Scripts sin `eval`; variables entrecomilladas |
| 14 | no aplica — no hay interfaz web | — |
| 15 | cumple | Actualizaciones solo por HTTPS desde este repo (guardián) |
| 16 | no aplica — no hay subidas | — |
| 17 | no aplica — nada cuesta por llamada | — |
| 18 | no aplica — no hay formularios | — |
| 19 | no aplica — no hay pagos | — |
| 20 | no aplica — el producto no tiene IA | — |
| 21 | no aplica — no hay servidor propio | — |
| 22 | no aplica — HTTP lo sirve GitHub Pages | — |
| 23 | cumple | Sin servicio que devuelva errores a terceros |
| 24 | parcial | Fallo de compilación avisa por correo de GitHub; sin otras alertas |
| 25 | no aplica — no guarda datos | — |

## Amenaza principal

Quien controle la cuenta de GitHub o la cadena de compilación puede publicar firmware para
un equipo con micrófono. Defensas: 2FA en la cuenta, acciones fijadas por SHA, instalación
manual desde Home Assistant (nunca automática). Riesgo heredado: se clona el release oficial
por tag, y ese release arrastra sus propias dependencias.

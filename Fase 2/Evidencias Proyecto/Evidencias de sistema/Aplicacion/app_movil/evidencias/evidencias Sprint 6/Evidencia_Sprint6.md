# Evidencias de Sistema — Sprint 6
**Proyecto:** Perfil Médico+ (APT122)
**Fecha de ejecución:** 26-11-2026 (Matías, HU 9). Prueba C6 (Sergio): 27-11-2026, entre las 16:43 y las 17:41
**Entorno de pruebas:** Docker Compose (`db` y `api`, con `docker-compose.fcm.yml`) + celular Android real (CLK LX3, Android 14) conectado por USB, en la misma red local que el PC. En la prueba C6, Sergio usó su propio celular (modelo `2506BPN68G`, Android 16)
**Cuentas de prueba:** Sergio, `prueba.push@test.com`; Matías, ⬜ confirmar la cuenta. ⬜ Confirmar que los datos son simulados; en las capturas subidas se taparon los datos personales

> Las capturas son `.jpeg` o `.png` y se nombran `S6_NN.M_descripcion`. Los códigos de la sección 2 se asignaron según lo que muestra cada captura y difieren de los de la plantilla original; la tabla indica el criterio que respalda cada una. No se citan capturas que no existan.

---

## 1. Preparación del entorno (`S6_00`)

| Código | Archivo de evidencia | Quién | Descripción técnica |
| :--- | :--- | :--- | :--- |
| **`S6_00a`** | `S6_00a_git_status_tras_parche.jpeg` | Matías | `git status` tras aplicar el parche del backend: `.env.example` y `requirements.txt` modificados; `docker-compose.fcm.yml` y `scripts/probar_fcm.py` nuevos |
| **`S6_00b`** | `S6_00b_env_creado_docker_version.jpeg` | Matías | `.env` creado desde `.env.example` y `docker --version` |
| **`S6_00c`** | `S6_00c_celular_docs_api_cargada.jpeg` | Matías | `/docs` de la API abierto desde el celular: el celular llega al backend |
| **`S6_00d`** | `S6_00d_flutter_run_app_instalada.png` | Sergio | `flutter run`: la app compila e instala en su celular |
| **`S6_00.1`** | `S6_00.1_docker_compose_ps.jpeg` | Matías | Servicios `db` (`healthy`) y `api` en ejecución con Docker Compose desde `Perfil-Medico-priv` (código FCM + cambios de privacidad) |
| **`S6_00.2`** | `S6_00.2_pytest_en_contenedor.jpeg` | Matías | `pytest -q` dentro del contenedor `api` en `Perfil-Medico-priv` (código FCM + privacidad): 226 aprobadas (`226 passed, 1 warning`) |
| **`S6_00.3`** | `S6_00.3_prueba_humo.jpeg` *(pendiente)* | Matías | Intento de `prueba_humo_sprint5.py` en `Perfil-Medico-priv` (FCM + privacidad): `22/29 OK`; fallaron pulsera (`409`) y Traccar (`503`, integración desactivada en el contenedor) |
| **`S6_00.4`** | `S6_00.4_flutter_analyze.jpeg` y `S6_00.4_flutter_test.jpeg` | Matías | `flutter analyze` (`No issues found!`) y `flutter test` (`+21: All tests passed!`) en `app_movil/` sobre `Perfil-Medico-priv` (código FCM + cambios de privacidad) |

Pendientes con captura ⬜: `S6_00.1` (`docker compose ps`), `S6_00.2` (`pytest` en el contenedor), `S6_00.3` (prueba de humo) y `S6_00.4` (`flutter analyze` y `flutter test`). La prueba completa con Docker se corrió el 23-11 (Benjamín); su detalle está en `Evidencia_Docker_Sprint5.md`, que por ahora solo está en la rama del PR n.º 4.

## 2. HU 9 — Push real con FCM (`S6_01`)

**Objetivo:** el aviso llega al celular. Lo prueban Matías (26-11) y una persona que no escribió el código, Sergio (27-11, celular propio, cuenta `prueba.push@test.com`). Los archivos de Sergio llevan sufijo `b`, `c`, `2` o `d`.

| Código | Archivo de evidencia | Quién | Criterio que respalda |
| :--- | :--- | :--- | :--- |
| **`S6_01.0`** | `S6_01.0_permiso_notificaciones.jpeg` | Matías | La app pide el permiso de notificaciones (Android 13 o superior) |
| **`S6_01.0b`** | `S6_01.0b_login_antes_de_push.jpeg` | Sergio | Pantalla de inicio de sesión antes de registrar el dispositivo |
| **`S6_01.0c`** | `S6_01.0c_home_tras_login.jpeg` | Sergio | Sesión iniciada con la cuenta de prueba |
| **`S6_01.1`** | `S6_01.1_token_en_dispositivo_push.jpeg` | Matías | Fila `android` en `dispositivo_push` tras iniciar sesión (token parcial) |
| **`S6_01.1b`** | `S6_01.1b_fila_dispositivo_push_token_real.png` | Sergio | Fila nueva en `dispositivo_push` (27-11 19:43 UTC, 16:43 locales) |
| **`S6_01.2a`** | `S6_01.2a_probar_fcm_200_ok.jpeg` | Matías | Salida de `scripts/probar_fcm.py`: `NOTIFICADOR=fcm`, proyecto `perfil-medico-plus` y `HTTP 200 OK` |
| **`S6_01.2b`** | `S6_01.2b_celular_notificacion_prueba.jpeg` | Matías | La notificación «Prueba de Perfil Médico+» llega al celular |
| **`S6_01.2c`** | `S6_01.2c_notificacion_prueba_pantalla_bloqueada.jpeg` | Sergio | La notificación de prueba llega con el celular bloqueado |
| **`S6_01.3a`** | `S6_01.3a_crear_medicamento_paracetamol.jpeg` | Matías | Medicamento creado para provocar la alerta real |
| **`S6_01.3a2`** | `S6_01.3a2_medicamento_prueba_cada_3_min.jpeg` | Sergio | Medicamento de prueba para provocar la alerta |
| **`S6_01.3b`** | `S6_01.3b_celular_recordatorio_push.jpeg` | Matías | Recordatorio (HU 9) como notificación del sistema |
| **`S6_01.3c`** | `S6_01.3c_celular_alerta_nivel1_push.jpeg` | Matías | Alerta de nivel 1 «Actividad sin confirmar» (HU 10) como notificación del sistema; la app estaba en segundo plano |
| **`S6_01.3c2`** | `S6_01.3c2_alerta_sin_confirmar_app_abierta.jpeg` | Sergio | La alerta «Actividad sin confirmar» se ve en pantalla con la app abierta (17:06) |
| **`S6_01.3d`** | `S6_01.3d_log_backend_fcm_200_ok.jpeg` | Matías | Registro del backend: `POST` a `fcm.googleapis.com` con `200 OK` en cada envío, sin `WARNING` ni `ERROR` |
| **`S6_01.3d2`** | `S6_01.3d2_log_backend_fcm_200_ok.png` | Sergio | Registro del backend: `POST` con `200 OK` a las 20:06:41 UTC (17:06 locales) |
| **`S6_01.3e`** | `S6_01.3e_pantalla_avisos_historial.jpeg` | Matías | La pantalla Avisos muestra los mismos avisos que llegaron como push |
| **`S6_01.4`** | `S6_01.4_snackbar_app_abierta.jpeg` | Matías | Con la app abierta, el aviso aparece en pantalla (SnackBar) |
| **`S6_01.4b`** | `S6_01.4b_aviso_app_abierta_prueba_fcm.jpeg` | Sergio | Con la app abierta, el aviso de prueba aparece en pantalla |
| **`S6_01.5a`** | `S6_01.5a_dispositivo_push_vacia_tras_logout.jpeg` | Matías | Tras cerrar sesión, `dispositivo_push` queda en `0 rows` |
| **`S6_01.5b`** | `S6_01.5b_celular_sin_notificaciones.jpeg` | Matías | Con la sesión cerrada, el celular no recibe la alerta de nivel 1 |
| **`S6_01.5c`** | `S6_01.5c_log_alerta_sin_envio.jpeg` | Matías | Registro del backend: la alerta se genera (`'alertas': 1`) sin `POST` a Firebase |
| **`S6_01.5d`** | `S6_01.5d_dispositivo_push_sin_token_tras_logout.png` | Sergio | Su token ya no está en `dispositivo_push` (solo queda `token-de-prueba-1`, del 22-10) |

Capturas de apoyo (no respaldan un criterio por sí solas): `S6_ap_login_app`, `S6_ap_navegador_url_docs`, `S6_ap_crear_perfil_salud`, `S6_ap_home_primero_completa_perfil`, `S6_ap_lista_medicamentos_paracetamol`, `S6_ap_avisos_recordatorio_ibuprofeno`, `S6_ap_agenda_ibuprofeno_confirmado` y `S6_ap_medicamentos_loratadina`.

**HU 9: completa** (el PR n.º 5 se unió a `main` el 27-11 y se probó en dos celulares Android reales: el de Matías, el 26-11, y el de Sergio, el 27-11).

Confirmado por Sergio: la notificación llegó con la app abierta y con la app cerrada (no hay captura del estado «cerrada», solo de la pantalla bloqueada en `S6_01.2c`); su dispositivo es el `2506BPN68G`, con Android 16; y `S6_01.5d` se tomó después de cerrar sesión (la captura no muestra la hora ni el cierre).

## 3. HU 20 — Glucosa (`S6_02`)

No aplica: el Product Owner dejó la HU 20 como proyección el 26-11. No hay capturas de esta historia.

## 4. Privacidad y consentimiento (S6_03)

**Objetivo:** el usuario acepta el aviso de privacidad antes de registrarse, confirma que es responsable al registrar a un dependiente y es informado antes de la primera consulta a la IA. Probado por Matías (2-12) en el emulador Pixel 7, con datos ficticios y el backend de desarrollo.

| Código | Archivo de evidencia | Quién | Criterio que respalda |
| :--- | :--- | :--- | :--- |
| **`S6_03.1`** | `S6_03.1_registro_casilla_sin_marcar.jpg` | Matías | Con los campos llenos y la casilla sin marcar, «Registrarme» está desactivado |
| **`S6_03.2`** | `S6_03.2_registro_casilla_marcada.jpeg` | Matías | Al marcar la casilla el botón se activa |
| **`S6_03.3`** | `S6_03.3_aviso_privacidad_inicio.jpeg` | Matías | El aviso v1.1 se puede leer desde el registro |
| **`S6_03.4`** | `S6_03.4_aviso_privacidad_consentimiento.jpeg` | Matías | La sección 4 describe el consentimiento, el dependiente y la IA |
| **`S6_03.5`** | `S6_03.5_aviso_privacidad_derechos_y_marco_legal.jpeg` | Matías | Derechos, seguridad y marco legal (Ley 21.719 y 21.855) |
| **`S6_03.6`** | `S6_03.6_confirmacion_dependiente.jpeg` | Matías | Confirmación de responsable antes de crear un dependiente |
| **`S6_03.7`** | `S6_03.7_aviso_antes_primera_consulta_ia.jpeg` | Matías | Aviso previo a la primera consulta a la IA |
| **`S6_03.8`** | `S6_03.8_primera_consulta_respondida.jpeg` | Matías | La consulta se envía tras aceptar |
| **`S6_03.9`** | `S6_03.9_segunda_consulta_sin_aviso.jpeg` | Matías | El aviso no se repite en la segunda consulta |

**Límite conocido:** la aceptación no se guarda en el servidor (falta fecha y versión del aviso). Queda como trabajo futuro; el aviso lo declara. La respuesta de la IA de estas pruebas es del modo simulado, no del modelo real.

## 5. Criterios sin captura

| Historia | Criterio | Estado |
| :--- | :--- | :--- |
| HU 9 | Prueba independiente (C6, Sergio) | ✅ cubierta con las capturas de Sergio (sección 2): token registrado, notificación con el celular bloqueado, aviso con la app abierta, envío `200 OK` y baja del token al cerrar sesión |
| HU 9 | Notificación con la app cerrada del todo (deslizada desde apps recientes) | ✅ confirmado por Sergio; sin captura del estado «cerrada» (ni `S6_01.3b`, `S6_01.3c` ni `S6_01.2c` lo muestran). ⬜ Captura pendiente (opcional) |
| HU 9 | Alerta de nivel 2 | Sin captura: la cuenta de prueba no tiene contactos y por defecto va solo a contactos |
| HU 16 | `docker compose ps` (`S6_00.1`) y `pytest` en el contenedor (`S6_00.2`); prueba de humo (`S6_00.3`) | ✅ (`S6_00.2` y `S6_00.1`) / ⬜ (`S6_00.3` pendiente): `pytest` pasó con 226 pruebas en el contenedor; `prueba_humo_sprint5.py` quedó en `22/29 OK` con `503` en Traccar |
| HU 16 | `flutter analyze` y `flutter test` con código FCM + privacidad (`S6_00.4`) | ✅ Verificado en `Perfil-Medico-priv` (`No issues found!` y `+21: All tests passed!`) |

Observaciones: `pytest` (216 de 216) lo corrió Sergio en su PC con los valores por defecto del `.env`, no en el contenedor. El aviso en pantalla repite «Recordatorio:» dos veces (visible en `S6_01.4`).

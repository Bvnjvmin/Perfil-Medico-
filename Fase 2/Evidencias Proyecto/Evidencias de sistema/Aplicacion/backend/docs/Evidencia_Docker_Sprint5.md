# Evidencia de la prueba con Docker Compose — Sprint 5

**Responsable:** Benjamín Leiva (backend)
**Corridas:** (1) 23 de noviembre de 2026, 12:34, hora de Chile, y (2) repetición del 2 de diciembre de 2026, 20:43, con el código actual de `main`. Las capturas de `/docs` de la repetición se tomaron el 3 de diciembre con los mismos servicios reiniciados (mismo commit).
**Entorno:** Windows con Git Bash. Docker 29.8.0 (build 88096ef) el 23-nov y Docker 29.9.2 (build a82e528) el 2-dic. Servicios `db` (PostgreSQL 16, imagen `postgres:16-alpine`) y `api` (FastAPI); Traccar en un archivo aparte.
**Código probado:** el 23-nov, una copia local de la carpeta `backend` sin repositorio git (el script mostró «Commit del repositorio: sin git»). El 2-dic, un clon de `main` en el commit **`340b8aa`**; desde ese commit no hay cambios en la carpeta `backend`.
**Cómo se ejecutó:** `bash prueba_docker_sprint5.sh traccar` desde `Aplicacion/backend` (la corrida del 23-nov fue sin el argumento `traccar` y Traccar se levantó aparte).

> Alcance: prueba de que el backend levanta completo con Docker Compose, aplica las migraciones y pasa sus pruebas. No incluye Traccar con pulsera física, proveedor de IA real ni el push FCM con Firebase (el push real se probó en un celular Android; ver `Evidencia_Sprint6.md`).

> **Estado de este documento:** la repetición del 2-dic dio **226 de 226 pruebas dentro del contenedor** y todos los pasos D0 a D6b en OK. El único pendiente es opcional: la captura del panel web de Traccar (`http://localhost:8082`).

## Resultados de la repetición (2-dic, commit `340b8aa`)

| Paso | Qué se probó | Resultado esperado | Resultado real (✅ / ❌ y lo observado) | Captura |
|---|---|---|---|---|
| D0 | Construir y levantar | La imagen se construye y los contenedores arrancan | ✅ `docker compose up --build -d`: imagen `backend-api` construida; «API lista» antes de los 90 s de espera | (salida del script; ver el resumen) |
| D1 | Servicios arriba | `db` healthy y `api` en ejecución | ✅ `backend-db-1` «Up … (healthy)» y `backend-api-1` «Up»; API en el puerto 8000 y la base **solo en `127.0.0.1:5432`** | `S5_D1_docker_compose_ps.png` |
| D2 | Migraciones | `a5b6c7d8e9f0 (head)`; `alembic check` sin diferencias | ✅ `alembic current` → `a5b6c7d8e9f0 (head)`; `alembic check` → «No new upgrade operations detected» | `S5_D2_alembic_current_check.png` |
| D3 | API y documentación | `/health` responde y `/docs` lista las rutas | ✅ `/health` → HTTP 200 `{"status":"ok","service":"Perfil Médico+ API"}`; el `openapi.json` tiene **43 rutas y 65 operaciones HTTP**. `/docs` en el navegador lista las rutas por grupo (autenticación, perfil de salud, medicamentos y rutinas, horarios, agenda, cuidadores, panel, alertas, indicadores, cumplimiento, asistencia y eventos, pulsera y geocercas, Traccar e IA, estado) | `S5_D3_health_y_docs.png` |
| D4 | Pruebas automáticas en el contenedor | 226 pasan (216 más 10 del parche de seguridad) | ✅ **226 passed, 1 warning en 266,90 s (4 min 26 s)**. El aviso es de Starlette (`TestClient` con `httpx`), no un fallo | `S5_D4_pytest_en_contenedor.png` |
| D5 | Prueba de humo | 29 de 29 | ✅ «RESULTADO: 29/29 OK» contra la API en el puerto 8000 | `S5_D5_prueba_humo.png` |
| D6 | Traccar (opcional) | Servicio `traccar` arriba | ✅ Con `docker compose -f docker-compose.yml -f traccar/docker-compose.traccar.yml up --build -d` quedaron arriba `backend-api-1`, `backend-db-1` y `backend-traccar-1` (imagen `traccar/traccar:latest`, puertos 5055, 5093 y 8082). ⬜ Falta la captura del panel web en `http://localhost:8082` (opcional) | `S5_D6_traccar_ps.png` |

Resumen que imprime el script al terminar (docker, commit y estado de cada paso): `S5_resumen_corrida_2dic.png`.

La captura `S5_D3_health_y_docs.png` junta la salida de `/health` y `openapi.json` con varias capturas consecutivas de `http://localhost:8000/docs`; entre un tramo y otro puede faltar una franja de pocos píxeles.

## Corrida inicial del 23-nov (antecedente)

| Paso | Resultado |
|---|---|
| D0 a D3 y D5 | ✅ Igual que la repetición: `docker compose ps`, migraciones en `a5b6c7d8e9f0 (head)`, `/health` 200 con 43 rutas y 65 operaciones, y prueba de humo 29/29 |
| D4 | ❌ 215 pasaron y 1 falló (`test_traccar_apagado_sin_token_configurado`), en 227,89 s (3 min 47 s) |
| D1 | `docker compose ps` mostraba PostgreSQL publicado en `0.0.0.0:5432` (visible desde la red local) |

## Observaciones

- **El fallo de D4 del 23-nov no era un error de la aplicación.** El script agrega `TRACCAR_TOKEN` al `.env` para que la prueba de humo (D5) pueda usar Traccar. Dentro del contenedor, ese token queda activo y el test `test_traccar_apagado_sin_token_configurado` partía de la base de que está vacío, así que recibía 401 en vez de 503. Los otros 215 tests, incluidos los demás de Traccar, pasaron.
- **Corrección:** el test ahora fuerza el token vacío con `monkeypatch` (cambio de una línea en `app/tests/test_pulsera.py`, unido a `main` el 2-dic). **Con esa corrección, la repetición del 2-dic dio 226 de 226.**
- **Puerto de la base de datos:** el parche de seguridad (PR n.º 4) lo dejó solo en `127.0.0.1:5432`. La captura D1 del 2-dic lo confirma: `127.0.0.1:5432->5432`.
- **Cifras:** 216 pruebas era el total antes del parche de seguridad; con el parche son 226 (216 + 10 nuevas), y esas 226 son las que pasaron dentro del contenedor.
- En la prueba de humo, los textos sin tilde («Presin», «ltimos») se deben a la codificación de la consola de Windows; no son un fallo de la prueba.

## Límites que se mantienen

- Traccar con una pulsera real sigue sin probarse; la demo usa el simulador.
- La IA corre en modo simulado en la demo; la prueba con el modelo real (Claude Haiku 5.5, de Anthropic) se documenta aparte con `scripts/prueba_haiku_real.py` y no se ha ejecutado.
- El push real con FCM se probó en un celular Android (con la app abierta y cerrada; no en iOS), fuera de esta prueba de Docker. Esta evidencia no incluye Firebase.
- Docker no se probó en un servidor ni con HTTPS: la prueba fue local.

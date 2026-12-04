# Retrospectiva — Sprint 6 (S15)

**Proyecto:** Perfil Médico+ · Capstone_005D · Grupo 7
**Periodo del sprint:** 16 al 21 de noviembre de 2026 (el cierre se extendió hasta el 27-11, por el push con FCM)
**Fecha de redacción:** 3-12-2026
**Scrum Master:** Matías Pizarro
**Participantes:** Matías Pizarro (App móvil y Scrum Master), Benjamín Leiva (Backend), Sergio Ocares (Base de datos, IA y Product Owner)

> Cada punto sale de lo documentado en el repositorio (`main`), en el Sprint Backlog 6 y en las pruebas del 23, 26 y 27-11. Lo marcado con ⬜ no tiene evidencia todavía.

## Resultado del sprint

Historias y trabajo comprometido: 5 (HU 9 cierre, HU 16, HU 20, HU 21 y HU 22) · Terminados: 1 (HU 9) · Parciales: 1 (HU 16) · Sin construir: 3 (HU 20, 21 y 22, que pasan a proyección por decisión del Product Owner del 26-11) · Pruebas del backend: 216 de 216 fuera de Docker (22-11; Sergio las repitió con valores por defecto) y 226 de 226 en Docker (repetidas por Benjamín tras la primera corrida del 23-11, que dio 215 de 216) · Aceptación del Product Owner: ⬜ (Sergio).

**Conteo de historias con evidencia (al 3-12): 17 de 22.** 14 completas (HU 1 a 14) y 3 con límite declarado (HU 15 con IA en modo simulado; HU 17 y 19 con simulador de pulsera). No se cuentan la HU 16 (decisión del Product Owner, 3-12) ni las HU 18, 20, 21 y 22. Detalle en `Sprint_Backlog_Sprint6.md`.

**Estado final:**
- **HU 9 (push con FCM): ✅ completa.** Integrada a `main` (PR n.º 5, `7401b27`, 27-11) y probada en celulares Android reales: Matías (26-11) y la prueba independiente de Sergio (C6, 27-11). Token registrado y dado de baja al cerrar sesión, envío `200 OK`, notificación con la app abierta y con la app cerrada. Sin prueba en iOS.
- **HU 16 (seguridad y despliegue): 🟡 fuera del conteo.** Prueba con Docker del 23-11: D0 a D3 y D5 ✅; D4 dio 215 de 216; repetida el 2-12 con 226 de 226 y humo 29 de 29. ✅ El PR n.º 4 (arreglo y parche de seguridad) está en `main` desde el 2-12 (`a36a417`).
- **HU 20, 21 y 22: proyección** (decisión del Product Owner, 26-11).

## ¿Qué funcionó bien este sprint?

- El push con FCM se probó de punta a punta en celulares reales (Matías en un CLK LX3 con Android 14, y Sergio como prueba independiente): registro y baja del token, envío con `200 OK`, recordatorio y alerta de nivel 1 como notificación, aviso en pantalla con la app abierta y ningún envío tras cerrar sesión.
- La verificación del backend por otra persona (Sergio): parche aplicado sin errores, clave y proyecto autenticados contra Firebase (`400` esperado con un token inventado) y `pytest` 216 de 216.
- La prueba con Docker Compose del 23-11 (Benjamín): servicios arriba, `alembic current` en `a5b6c7d8e9f0 (head)`, `/health` 200 y prueba de humo 29 de 29.
- El proceso de integración se cumplió: rama aparte, probar antes de unir y pull request (n.º 5) aprobado por Benjamín antes del merge.
- Las claves de Firebase no se subieron al repositorio: `google-services.json`, `secrets/` y `.env` quedaron ignorados.
- Las capturas se tomaron con un plan por pasos (A a E), con evidencia por cada criterio.

## ¿Qué no funcionó o nos costó más de lo esperado?

- El Dockerfile no copiaba `scripts/`: `probar_fcm.py` hubo que copiarlo al contenedor a mano y repetirlo en cada `--build`. Se corrigió el 2-12 (PR n.º 6).
- En Docker, `test_traccar_apagado_sin_token_configurado` falló (215 de 216) porque el `TRACCAR_TOKEN` del `.env` quedaba activo en el contenedor; no era un error de la app. La corrección está en el PR n.º 4 y la prueba se repitió después con 226 de 226. ✅ Ese PR, el `Manual_Tecnico.md` final y `Evidencia_Docker_Sprint5.md` están en `main` (verificado el 4-12).
- Las capturas `S5_D1`, `S5_D2` y `S5_D5` se citan en `Evidencia_Docker_Sprint5.md`; ✅ están en `main` junto con D3, D4 y D6 (subidas el 3-12, `f5d3062`).
- Git Bash convertía las rutas que empiezan con `/` en rutas de Windows y dejó una carpeta `C:` dentro del contenedor; se resolvió con `MSYS_NO_PATHCONV=1`.
- La base local traía datos de pruebas anteriores (un token falso y perfiles antiguos): generaron `WARNING 400` repetidos hasta borrarlos.
- El `.env` local con plazos cortos y un token de Traccar hizo fallar 8 pruebas de Sergio; con los valores por defecto pasan todas.
- La línea `backend/secrets/` de `gitignore_agregar.txt` no funcionaba en este repositorio; la regla correcta ya estaba en `main`.
- El aviso en pantalla repite «Recordatorio:» dos veces (mejora menor pendiente).
- Mientras una actividad sigue sin confirmar, el sistema repite el aviso: es el comportamiento esperado de la HU 10, pero obligó a confirmar o borrar los medicamentos de prueba para parar los envíos.
- Las capturas tenían datos personales (nombre, correo, RUT, token) y hubo que tapar antes de subirlas.
- La evidencia de Sergio se subió con nombres automáticos y fuera del plazo del 26-11 (archivos del 27-11); las capturas se renombraron con el formato `S6_` el 1-12 (`6349636`).
- El Sprint Backlog 6 no se publicó el primer día del sprint: la primera subida fue el 26-11 (`e5708d2`). Su actualización con el resultado y esta retrospectiva se cerraron el 1 y el 2-12, no el último día del sprint.

## Seguimiento de las acciones de la retrospectiva del Sprint 5

| Acción acordada | Estado |
|---|---|
| Cerrar el Sprint Backlog 6 y su retrospectiva el último día del sprint, con el resultado real | ❌ No cumplida: el Backlog se actualizó el 1-12 y esta retrospectiva se redactó el 2-12 |
| Firmar el checklist del Sprint 5 y repetir en Docker las filas verificadas en entorno de prueba | 🟡 Checklist firmado el 23-11 (HU 12, 13, 14, 15, 17 y 19 aceptadas con observaciones; HU 18 no aceptada); ⬜ falta repetir las filas en Docker |
| Anotar en la sección 8 del Sprint Backlog los hashes de los commits de la app y de la evidencia | 🟡 Sprint 6 anotado (`37a74c9`, `2877e36` a `e05947e`, `d56a9b7`, `6349636`, `7401b27`, `d9de4ef`); ⬜ Sprint 5 |
| Declarar en el informe y en la defensa los límites conocidos (FCM, IA simulada, simulador de pulsera, HU 18) | 🟡 El límite de FCM cambia: ahora está verificado en celulares Android reales, por dos personas (sin prueba en iOS); ⬜ declarar en el informe y en la defensa los demás límites |
| Mantener una sola cabeza de migraciones de Alembic | ✅ Verificado el 1-12 sobre `main`: una sola cabeza (`a5b6c7d8e9f0`) y 15 migraciones |

## ¿Qué vamos a cambiar o probar distinto en la proyección del proyecto?

| Acción | Responsable | Cuándo |
|---|---|---|
| Agregar `COPY ./scripts ./scripts` al Dockerfile para que `probar_fcm.py` esté en el contenedor | Matías | ✅ PR n.º 6, `d9de4ef` (merge `53aa415`), 2-12 |
| Aviso de privacidad por el uso de Firebase/Google (los avisos pasan por sus servidores) | Sergio | ✅ Aviso de privacidad v1.0 en `main`, declara el push activo |
| Confirmar que el PR n.º 4 (arreglo de D4 y parche de seguridad) está en `main` | Benjamín | ✅ Verificado el 4-12 (`a36a417`, unido el 2-12) |
| Corregir el aviso en pantalla que repite «Recordatorio:» (`notificaciones_service.dart` o `main.dart`) | ⬜ (propuesta: Matías) | ⬜ |
| Rotar la clave de la cuenta de servicio de Firebase, porque circuló entre el equipo | ⬜ | ⬜ |
| Probar con una base limpia y sin medicamentos de prueba pendientes | ⬜ | ⬜ |
| Nombrar las capturas con el formato `S6_NN.M` al tomarlas y tapar datos personales antes de subirlas | ⬜ | ⬜ En los próximos sprints |

## Qué queda como proyección

HU 18, HU 20, HU 21 y HU 22 (decisiones del Product Owner del 23 y 26-11); Traccar y pulsera reales; IA con proveedor real; push en iOS (sin prueba) y en otras plataformas.

**HU 16:** ✅ PR n.º 4 en `main` (`a36a417`), capturas de D1 a D6 en `backend/evidencias/` y `Manual_Tecnico.md` en `main` (verificado el 4-12). La captura opcional del panel web de Traccar no se tomó. La HU 16 sigue fuera del conteo de 17 de 22 por decisión del Product Owner (3-12).

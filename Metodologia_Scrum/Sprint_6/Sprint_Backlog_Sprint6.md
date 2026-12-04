# Sprint Backlog — Sprint 6 (S15)

**Proyecto:** Perfil Médico+ · Capstone_005D · Grupo 7
**Periodo planificado:** 16 al 21 de noviembre de 2026 (semana 15 del Cronograma) · el cierre se extendió hasta el 27-11: el push con FCM se probó y se unió a `main` ese día
**Última actualización:** 3 de diciembre de 2026 (correcciones de fechas, de los celulares de prueba y de la sección 8; se agrega el PR n.º 6; la prueba con Docker se repitió con 226 de 226) · **Estado del sprint:** CERRADO (3-12). Armado desde el repositorio (`main`), el informe 2.6, `Verificacion_cifras_informe26.md` y el paquete FCM del 23-11, con las decisiones del Product Owner del 26-11 sobre las HU 20, 21 y 22. Lo marcado con ⬜ lo confirma quien hizo ese trabajo.

**Objetivo del sprint:** cerrar el proyecto para la entrega final: pruebas integrales con el backend en Docker, documentación (manual técnico, README, Docker), informe final y demo; y, si el tiempo lo permite, el push real con FCM (HU 9) y las historias del incremento (HU 20, 21 y 22).
**Product Owner:** Sergio Ocares · **Scrum Master:** Matías Pizarro
**Entregables del Cronograma:** Sprint Backlog 6 (semana 15); Informe Final 2.6 + manual técnico + README + aplicación funcional con backend en Docker; Retrospectiva del Sprint 6 (último día del sprint).

> Leyenda: ✅ terminado y verificado · 🟡 hecho en parte (se indica qué falta) · ⬜ pendiente · ❌ no cumplido. Una historia solo pasa a terminada cuando está integrada al repositorio, probada y documentada. Lo marcado con ⬜ queda como pendiente declarado al cierre.

## 1. Historias y trabajo comprometido

### HU 16 — Seguridad y despliegue
Como equipo queremos el sistema dockerizado, con control de accesos por rol y datos simulados en pruebas.
- **Criterios de aceptación**
  - `docker compose up --build` levanta `db` y `api`; `alembic current` y `alembic check` sin diferencias.
  - `pytest` completo pasa dentro del contenedor y la prueba de humo (29 comprobaciones) se repite en Docker.
  - El control de acceso por rol (titular, cuidador con permisos, cuenta ajena) está cubierto por pruebas y por el checklist del Product Owner.
  - Los datos de prueba son simulados (sin datos reales de personas).
- **Estado al 3-12:** 🟡 La prueba con Docker Compose se corrió el 23-11 (Benjamín): D0 a D3 y D5 ✅ (servicios arriba, `alembic current` en `a5b6c7d8e9f0 (head)`, `/health` 200, 43 rutas y 65 operaciones, prueba de humo 29 de 29). **D4 dio 215 de 216** por `test_traccar_apagado_sin_token_configurado` (el `TRACCAR_TOKEN` del `.env` quedaba activo en el contenedor; no era un error de la app). La corrección y el parche de seguridad estaban en el PR n.º 4 (rama `seguridad-y-evidencias-sprint5`). Benjamín repitió después la prueba con Docker: `pytest` **226 de 226** y prueba de humo **29 de 29**, con su evidencia en el repositorio. ⬜ Confirmar que el PR n.º 4 está unido a `main`, la captura de D3 y D6 (Traccar, opcional). **La HU 16 no se cuenta en el total de 17 de 22 (decisión del Product Owner, 3-12).** Ver `backend/docs/Guia_Docker_Compose_Sprint5.md` y `Evidencia_Docker_Sprint5.md`.

### HU 9 (cierre) — Push real con FCM
Como cuidador quiero recibir el aviso como notificación en el celular, aunque la app esté cerrada.
- **Criterios de aceptación**
  - La app registra el token del celular al iniciar sesión y lo da de baja al cerrar sesión.
  - Con la app cerrada llega la notificación; con la app abierta se ve el aviso en pantalla.
  - Probado en un celular real, **por una persona que no escribió el código**.
- **Estado al 2-12:** ✅ **Completa.** El PR n.º 5 (rama `fcm`) se unió a `main` el 27-11 a las 19:23 (Matías). El push se probó en celulares Android reales: Matías (26-11, CLK LX3 con Android 14) y, como prueba independiente, Sergio (27-11, C6). La notificación llega con la app abierta y con la app cerrada, el envío a Firebase responde `200 OK`, y al cerrar sesión el dispositivo se da de baja y deja de recibir avisos. Capturas `S6_01.0` a `S6_01.5d` en `app_movil/evidencias/evidencias Sprint 6/`. **Límites:** solo Android y sin prueba en iOS.

### HU 20 — Registro manual de glucosa
Como cuidador quiero ingresar manualmente la lectura de un glucómetro certificado y verla en el historial del perfil.
- **Lo que ya existe:** desde el Sprint 5 el backend y la app registran `glucosa` como tipo de indicador (mg/dL, rango 10 a 1000) con gráfico de evolución (HU 12).
- **Estado al 26-11:** ⬜ **Proyección (decisión del Product Owner, 26-11).** No se construyó nada nuevo para esta historia y no se declara cubierta por la HU 12: aunque el indicador `glucosa` se puede registrar y graficar, la historia queda fuera del total de historias con evidencia (17 de 22), y el informe 2.6 la declara parcial.

### HU 21 — Recordatorios extendidos (indicaciones post-consulta y citas)
- **Estado al 26-11:** ⬜ **No iniciada; queda como proyección (decisión del Product Owner, 26-11).** No hay tablas, rutas ni pantallas en el repositorio (el informe 2.6 dice que los objetivos 9 a 11 solo se abordan si el tiempo lo permite).

### HU 22 — Farmacias cercanas vía IA
- **Estado al 26-11:** ⬜ **No iniciada.** El asistente de IA hoy responde que no puede ayudar con farmacias o precios (`app/services/ia.py`). **Queda como proyección (decisión del Product Owner, 26-11).**

### Trabajo de cierre (no son historias)
- Manual técnico (borrador en `Documentos/Manual_Tecnico_BORRADOR.md`), README y guía de Docker.
- Informe Final 2.6 y correcciones de `Verificacion_cifras_informe26.md`.
- Firma del checklist del Product Owner del Sprint 5 (veredicto y fecha).
- Ensayo de la presentación y demo (viernes 4-12).

## 2. Tareas por integrante

| Tarea | Historia | Responsable | Estado | Dónde |
|---|---|---|---|---|
| Aplicar `fcm_app.patch`, correr `flutter pub add firebase_core firebase_messaging`, `flutter analyze` y `flutter run` | HU 9 | Matías | ✅ 26-11 | `app_movil/` (rama `fcm`) |
| Crear el proyecto de Firebase y bajar `google-services.json` | HU 9 | Matías | ✅ 26-11 | `app_movil/android/app/` (no se sube) |
| Aplicar `fcm_backend.patch`, activar `NOTIFICADOR=fcm`, levantar con `docker-compose.fcm.yml` | HU 9 | Benjamín (lo aplicó Matías en su PC) | ✅ 26-11; Sergio verificó el parche, la clave y `pytest` (216 de 216) | `backend/` |
| Prueba de extremo a extremo con celular real y capturas | HU 9 | Matías / Benjamín (+ una persona que no escribió el código) | ✅ Matías 26-11 (C1 a C5); Sergio 27-11 (C6) | `app_movil/evidencias/evidencias Sprint 6/` |
| Prueba completa con Docker (D1 a D5) | HU 16 | Benjamín | 🟡 corrida el 23-11: D1, D2, D3 y D5 ✅; D4 215 de 216; repetida después con 226 de 226 y humo 29 de 29 (evidencia en el repositorio); ⬜ falta la captura de D3 y confirmar el PR n.º 4 en `main` | `backend/docs/` |
| Decidir HU 20, 21 y 22 (hacer / cubrir / proyección) | HU 20–22 | Sergio (Product Owner) | ✅ Decidido el 26-11: proyección | Sección 6 |
| Firmar el checklist del Sprint 5 y repetir en Docker las filas verificadas en entorno de prueba | Habilitador | Sergio / Benjamín | 🟡 checklist firmado el 23-11 (HU 12, 13, 14, 15, 17 y 19 aceptadas con observaciones; HU 18 no aceptada); falta repetir las filas en Docker | `Base de datos/` |
| Manual técnico final | HU 16 | Sergio / Benjamín | 🟡 `Manual_Tecnico.md` escrito el 26-11 (Benjamín); ⬜ confirmar que está en `main` y borrar `Manual_Tecnico_BORRADOR.md` de `Documentos/` | `Documentos/` |
| Corregir el informe 2.6 y la presentación según `Verificacion_cifras_informe26.md` | Habilitador | Benjamín / Matías | ⬜ | `Fase 2/Evidencias Grupales/` |
| Evidencia del sprint (capturas `S6_xx`) | HU 9 / 16 | Matías | 🟡 capturas de la HU 9 subidas, renombradas y citadas en `Evidencia_Sprint6.md`; faltan las de Docker (HU 16) | `app_movil/evidencias/evidencias Sprint 6/` |
| Anotar los hashes de commits de la app (Sprints 5 y 6) en la sección 8 | Habilitador | Matías | 🟡 Sprint 6 anotado en la sección 8; falta el Sprint 5 | Este archivo y `Sprint_5/` |
| Retrospectiva del Sprint 6, el último día | — | Matías | 🟡 plantilla creada el 26-11; redactada el 3-12 (`Retrospectiva_Sprint6.md`); falta revisarla con el equipo y subirla | `Metodologia_Scrum/Sprint_6/` |
| Mantener una sola cabeza de migraciones (`a5b6c7d8e9f0`; si no se agregan tablas, no cambia) | Habilitador | Sergio | ✅ verificado el 1-12 sobre `main`: una sola cabeza (`a5b6c7d8e9f0`) y 15 migraciones | `backend/alembic/` |

## 3. Definition of Done — estado por historia

Definición del equipo: *integrada al repositorio + probada + documentada.*

| Historia | Integrada al repo | Probada | Documentada | ¿Terminada? |
|---|---|---|---|---|
| HU 9 (push real) | ✅ PR n.º 5 unido a `main` (27-11) | ✅ celulares Android reales (Matías 26-11, Sergio 27-11): app abierta y cerrada, `200 OK`, baja al cerrar sesión | ✅ guía y notas FCM, capturas `S6_01.x` citadas en `Evidencia_Sprint6.md` | ✅ |
| HU 16 | 🟡 ⬜ confirmar el PR n.º 4 (arreglo de D4 y parche de seguridad) en `main` | ✅ Docker repetido: 226 de 226 y humo 29 de 29 | 🟡 ⬜ confirmar `Manual_Tecnico.md` y `Evidencia_Docker_Sprint5.md` en `main` | 🟡 fuera del conteo de 17 de 22 (decisión del Product Owner, 3-12) |
| HU 20 | ⬜ proyección (decisión 26-11) | ⬜ | ⬜ | ⬜ proyección |
| HU 21 | ⬜ proyección (decisión 26-11) | ⬜ | ⬜ | ⬜ proyección |
| HU 22 | ⬜ proyección (decisión 26-11) | ⬜ | ⬜ | ⬜ proyección |

**Conteo de historias con evidencia (al 3-12): 17 de 22.** 14 completas (HU 1 a 14) y 3 con límite declarado (HU 15 con IA en modo simulado; HU 17 y 19 con simulador de pulsera). No se cuentan la HU 16 (decisión del Product Owner, 3-12) ni las HU 18, 20, 21 y 22 (proyección).

## 4. Plan de pruebas del sprint

| # | Prueba | Cómo | Resultado |
|---|---|---|---|
| P1 | `pytest app/tests` en el contenedor | `docker compose exec api pytest` | ✅ En Docker: 226 de 226 (repetida por Benjamín). La primera corrida (23-11) dio 215 de 216 por el `TRACCAR_TOKEN` del `.env` (`test_traccar_apagado_sin_token_configurado`); el arreglo está en el PR n.º 4. Fuera de Docker: 216 de 216 (22-11) |
| P2 | `alembic current` y `alembic check` | Docker | ✅ hecho en el Sprint 5 y repetido en Docker el 23-11 (`a5b6c7d8e9f0 (head)`, «No new upgrade operations detected») |
| P3 | Prueba de humo (29 comprobaciones) | `scripts/prueba_humo_sprint5.py` en Docker | ✅ 29 de 29 (23-11) |
| P4 | `flutter analyze` y `flutter test` con el código de FCM | Emulador | 🟡 `flutter analyze` se corrió al aplicar el parche (26-11); ⬜ falta registrar el resultado de `flutter test` |
| P5 | App compila sin `google-services.json` y el push queda desactivado | `flutter run` | ⬜ |
| P6 | Push con la app cerrada, con la app abierta y tras cerrar sesión | Celular real | ✅ Matías (26-11) y Sergio (27-11) (capturas `S6_01.x`) |
| P7 | Lectura de glucosa registrada y vista en el gráfico (solo si se cubriera la HU 20) | Emulador | No aplica: la HU 20 queda como proyección |

## 5. Evidencia de pruebas del sprint

HU 9: capturas `S6_01.0` a `S6_01.5d` subidas y renombradas con el formato `S6_` (1-12) en `app_movil/evidencias/evidencias Sprint 6/`. El detalle y el criterio que respalda cada captura están en `Evidencia_Sprint6.md`. Faltan las de Docker (HU 16). Cada captura debe indicar el criterio que respalda.

### Criterios sin captura todavía
| Historia | Criterio | Estado |
|---|---|---|
| HU 9 | Push con la app cerrada en un celular real | ✅ Capturas `S6_01.x` subidas el 27-11 y citadas en `Evidencia_Sprint6.md`; la notificación con la app cerrada del todo la confirmó Sergio, pero no hay captura de ese estado (⬜ opcional) |
| HU 16 | Prueba completa con Docker (D1 a D5) | 🟡 Corrida el 23-11 y repetida después (226 de 226 y humo 29 de 29), con su evidencia en el repositorio. ⬜ Confirmar que las capturas `S5_D1`, `S5_D2` y `S5_D5` citadas en `Evidencia_Docker_Sprint5.md` están en `main`; faltan la captura de D3 y D6 |
| HU 15 / 17 / 19 | Proveedor de IA real, Traccar y pulsera reales | Límites conocidos; no se prueban en este sprint |

## 6. Decisiones del sprint

Las decisiones 2 y 3 las tomó el Product Owner el 26-11.

1. **Push real con FCM.** El 23-11 el Product Owner lo había dejado como límite conocido; el paquete FCM abre una última oportunidad con plazo duro el 26-11. ✅ Se hizo en una rama aparte (`fcm`) y se unió a `main` después de probarlo en un celular real. Si falla, se usa el texto de límite conocido de `Notas_FCM_Sprint5.md`. **Resultado (27-11): funcionó en celulares reales y el PR n.º 5 se unió a `main`; la HU 9 queda completa.**
2. **HU 20 (glucosa).** **Decidido (Product Owner, 26-11): proyección.** Se puede registrar glucosa como indicador (HU 12), pero la HU 20 no se cuenta como cubierta.
3. **HU 21 y 22.** **Decidido (Product Owner, 26-11): proyección**, con el mismo tratamiento que la HU 18.
4. **HU 18 (Health Connect).** Sigue como proyección (decisión del 23-11).
5. **Congelamiento.** Desde el 2-12 solo se corrigen textos (acuerdo del paquete FCM).
6. **Claves de Firebase.** `google-services.json` y la clave de la cuenta de servicio **nunca** se suben; el `.gitignore` se actualizó antes del primer `git add` (26-11, `1857f9e`) y hoy protege `**/backend/secrets/`.
7. **HU 16 y PR n.º 4.** El Product Owner decidió (3-12) mantener el total en 17 de 22 sin contar la HU 16. ⬜ Confirmar que el PR n.º 4 (arreglo de D4 y parche de seguridad) está en `main`: la repetición de Docker con 226 pruebas lo supone.

## 7. Trabajo que pasa a la proyección

HU 18, HU 20, HU 21 y HU 22 (decisiones del Product Owner del 23 y 26-11); prueba con Traccar y pulsera reales; prueba de la IA con un proveedor real; push en iOS (sin prueba).

**Pendiente de la HU 16 (no es proyección):** confirmar el PR n.º 4 en `main`, la captura de D3 y D6 (Traccar, opcional).

## 8. Seguimiento de commits del sprint

Acuerdo del Sprint 3: subir al repositorio al menos dos veces por semana.

| Fecha | Qué se subió | Quién | Commits |
|---|---|---|---|
| 26-11 y 1-12 | Sprint Backlog 6: borrador y actualización con la HU 9 completa | Sergio | `e5708d2`, `c0180a2`, `5b46937` |
| 26-11 | Rama `fcm`: push real en la app y el backend (registro de token y aviso en primer plano) | Cuenta `demoster18` | `37a74c9`; PR n.º 5 unido el 27-11 a las 19:23 (`7401b27`, Matías) |
| 27-11 y 1-12 | Evidencia del Sprint 6: capturas de la HU 9 (10 subidas por Sergio y las de Matías) y renombrado `S6_` | Sergio y Matías | `2877e36` a `e05947e` (Sergio), `d56a9b7` (Matías), `6349636` (renombrado, 1-12) |
| 2-12 | Dockerfile: `COPY ./scripts ./scripts` (PR n.º 6, aprobado por Benjamín) | Matías | `d9de4ef` (merge `53aa415`) |
| 26-11 | Retrospectiva del Sprint 6: solo la plantilla | Sergio | `01d7a0f`, `e5708d2` |
| 2-12 | Retrospectiva del Sprint 6 redactada (⬜ falta subirla) | Sergio | ⬜ |

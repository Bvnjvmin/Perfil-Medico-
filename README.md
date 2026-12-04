# Perfil Médico+

Propuesta de Proyecto APT · Capstone_005D (Grupo 7) · Ingeniería Informática · Sede Plaza Oeste

## Estado del proyecto

**Fase actual: Fase 3 — Presentación y defensa final** (Asignatura CAPSTONE, PTY4614; presentación del Grupo 7: viernes 4-dic-2026). La Fase 2 (desarrollo, Sprints 1 a 6) está cerrada.

**Historias de usuario con evidencia (al 3-12): 17 de 22** — 14 completas (HU 1 a 14) y 3 con límite declarado (HU 15 con IA en modo simulado; HU 17 y 19 con simulador de pulsera). No se cuentan la HU 16 (decisión del Product Owner) ni las HU 18, 20, 21 y 22 (proyección).

**Fase 1 — Definición (completa):**
- [x] Definición del proyecto y alcance del MVP
- [x] Documento de Inicio de Proyecto / Guía Sumativa Fase 1
- [x] Product Backlog y cronograma de actividades del equipo
- [x] Exposición grupal sumativa (Semana 4)

**Fase 2 — Desarrollo (por sprint):**
- [x] Sprint 1 (S5-S6) — Autenticación, modelo de datos, estructura base de la app
  - Backend (FastAPI + PostgreSQL) con registro, login (JWT) y endpoint protegido
  - Migraciones con Alembic, Docker + docker-compose, 7 pruebas automatizadas
  - Cierre con arrastre menor a Sprint 2 (parte de datos básicos de salud y validación de la app) — ver [`Metodologia_Scrum/Sprint_1`](<./Metodologia_Scrum/Sprint_1>)
- [x] Sprint 2 (S7-S8) — Perfil de salud, medicamentos, rutinas de cuidado y agenda diaria *(cerrado: 4 de 4 historias, más la HU 1 heredada)*
  - Backend: perfil de salud con alergias y contactos de emergencia, medicamentos y rutinas (25 pruebas automatizadas); entregado el 30-09
  - App: pantallas de registro e inicio de sesión, perfil, medicamentos, rutinas y agenda diaria, con 8 pruebas de Flutter y capturas de la prueba manual
  - La app de la HU 3 y la HU 5 se cerró el 10-10, una semana después del cierre del sprint (03-10); la confirmación de actividades quedó guardada solo en el celular y se completa en el Sprint 3 — ver [`Metodologia_Scrum/Sprint_2`](<./Metodologia_Scrum/Sprint_2>)
- [x] Sprint 3 (S9-S10) — Perfiles dependientes, cuidadores con permisos y panel diario · Informe de Avance (cierre el 17-10) *(HU 5, 6, 7 y 8 terminadas y aceptadas por el Product Owner)*
  - Base de datos terminada (13-10): tablas `actividad` y `perfil_acceso`, índice de un solo titular por cuenta y borrado en cascada
  - Backend terminado (15-10): perfiles dependientes validados (HU 6), agenda diaria con confirmación guardada en el servidor (HU 5), cuidadores con permisos por perfil (HU 7) y `GET /panel` (HU 8); 119 pruebas automatizadas
  - App terminada (15-10): pantallas de perfiles dependientes, compartir perfil con permisos y panel, y agenda conectada a la API; 10 pruebas de Flutter y prueba manual con dos cuentas (17 capturas)
  - Cierre: evidencia, retrospectiva, autoevaluaciones 2.2 e Informe de Avance entregados (17 al 19-10) y checklist de aceptación del Product Owner con 17 de 17 criterios (20-10) — ver [`Metodologia_Scrum/Sprint_3`](<./Metodologia_Scrum/Sprint_3>)
- [x] Sprint 4 (S11-S12, 19 al 31-10) — `RUTINA_HORARIO`, recordatorios y alertas escalonadas, interfaz simplificada para el perfil dependiente *(cerrado: HU 10 y 11 terminadas y aceptadas por el Product Owner; HU 9 parcial, sin push real)*
  - Base de datos: tablas `rutina_horario`, `alerta` y `dispositivo_push`, columna `hora` y estados `omitida` y `vencida` en `actividad`; 4 migraciones nuevas (cabeza `c0d1e2f3a4b5`) probadas en PostgreSQL
  - Backend: horarios por medicamento o rutina, generación programada de actividades (hoy y 2 días adelante), recordatorio 10 min antes (HU 9), alertas de nivel 1 a los 30 min y de nivel 2 a los 60 min (HU 10), `GET /alertas` y `POST /dispositivos`; 148 pruebas automatizadas. Contrato en [`Contrato_API_Sprint4.md`](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/backend/Contrato_API_Sprint4.md>)
  - App: pantalla Avisos (recordatorios y alertas), modo simplificado del dependiente de un toque (HU 11), Panel con `GET /panel` y manejo de errores de conexión; `flutter analyze` sin avisos, 14 pruebas de Flutter y prueba manual de 10 flujos (34 capturas)
  - Cierre: checklist de aceptación del Product Owner con 17 de 17 criterios (8-11, ejecutado después del cierre del sprint) y retrospectiva final (11-11) — ver [`Metodologia_Scrum/Sprint_4`](<./Metodologia_Scrum/Sprint_4>)
  - Límites conocidos en ese sprint: el push real al celular (FCM) no estaba implementado (los avisos se veían en la app y se registraban en el log del backend); se resolvió en el Sprint 6 — ver [`Metodologia_Scrum/Sprint_4`](<./Metodologia_Scrum/Sprint_4>)
- [x] Sprint 5 (S13-S14, 2 al 14-11) — Indicadores de salud e historial de cumplimiento, botón de asistencia, asistente de IA (modo simulado), pulsera GPS con geocercas y alertas de seguridad (con simulador), servidor Traccar *(HU 12, 13, 14, 15, 17 y 19 integradas y probadas; HU 18 sin iniciar; checklist del Product Owner firmado el 23-11: HU 12, 13, 14, 15, 17 y 19 aceptadas con observaciones y HU 18 no aceptada)*
  - Base de datos: tablas `indicador_salud`, `pulsera`, `posicion`, `geocerca`, `evento_seguridad` y `consulta_ia`, con cuatro migraciones nuevas (cabeza `a5b6c7d8e9f0`) probadas en PostgreSQL y en Docker; 17 tablas en total
  - Backend: indicadores y gráfico de evolución, historial de cumplimiento (rango máximo de 92 días), botón de asistencia, pulsera con geocercas y eventos de seguridad (SOS, caída, batería baja, inactividad), recepción de Traccar y asistente de IA; 216 pruebas automáticas (210 más 6 del notificador FCM) y prueba de humo de 29 comprobaciones. Contrato en [`Contrato_API_Sprint5.md`](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/backend/Contrato_API_Sprint5.md>)
  - App: pantallas de indicadores, cumplimiento, eventos de seguridad, pulsera con zonas, asistente de IA y botón «Necesito ayuda» en el modo simplificado; `flutter analyze` sin avisos y prueba manual con capturas `S5_xx`
  - Cierre: checklist de aceptación del Product Owner (`Checklist_Aceptacion_PO_Sprint5.md`) ejecutado el 10 y 12-11, ajustado el 20-11 y firmado el 23-11 — ver [`Metodologia_Scrum/Sprint_5`](<./Metodologia_Scrum/Sprint_5>)
  - Límites conocidos: pulsera y Traccar solo con simulador, IA solo en modo simulado y frecuencia cardíaca y presión por Health Connect (HU 18) sin iniciar. El push real (FCM) se resolvió en el Sprint 6 y la prueba con Docker Compose se corrió el 23-11
- [x] Sprint 6 (S15, 16 al 21-11; cierre extendido hasta el 27-11) — Cierre: pruebas integrales con Docker, documentación (manual técnico), Informe Final y demo; push real con FCM en la app; glucosa manual, recordatorios extendidos y farmacias vía IA (HU 20, 21 y 22) quedan como proyección, por decisión del Product Owner *(HU 9 completa; HU 16 con la prueba de Docker repetida, fuera del conteo; Sprint Backlog 6 cerrado)*
  - Push real con FCM (HU 9): integrado a `main` el 27-11 (PR n.º 5) y probado en celulares Android reales (Matías, 26-11, y la prueba independiente de Sergio, 27-11): registro y baja del token, envío `200 OK`, notificación con la app abierta y con la app cerrada y ningún envío tras cerrar sesión; evidencia en [`Evidencia_Sprint6.md`](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/app_movil/evidencias/evidencias Sprint 6/Evidencia_Sprint6.md>)
  - Docker (HU 16): prueba con Docker Compose del 23-11 con servicios arriba, `alembic current` en `a5b6c7d8e9f0 (head)`, `/health` 200 y prueba de humo 29 de 29; `pytest` dio 215 de 216 por el `TRACCAR_TOKEN` del `.env` (no era un error de la app); la prueba se repitió después con `pytest` 226 de 226 y prueba de humo 29 de 29. El 2-12 se corrigió el Dockerfile para copiar `scripts/` (PR n.º 6)
  - Documentos: aviso de privacidad v1.0 (declara el push con Firebase/Google y el uso de IA), cumplimiento de la Ley 21.719 (postergada al 15-10-2027 por la Ley 21.855) y verificación de las historias de usuario
  - Límites conocidos: push probado solo en Android y sin prueba en iOS; pulsera y Traccar solo con simulador; IA solo en modo simulado; HU 18, 20, 21 y 22 como proyección — ver [`Metodologia_Scrum/Sprint_6`](<./Metodologia_Scrum/Sprint_6>)

**Fase 3 — Presentación y defensa final (Semanas 16-18)**
- [x] Presentación final en [`Fase 3`](<./Fase 3>), junto con los diarios de reflexión 3.1 de los integrantes

## Documentación

**Fase 1** — en [`Fase 1`](./Fase%201):

- [Guía Sumativa Fase 1 (grupal)](<./Fase 1/Evidencias Grupales/1.5_GuiaEstudiante_Fase1_DefinicionProyectoAPT_PerfilMedico.docx>)
- [Formativa Fase 1 — Informe Técnico (grupal)](<./Fase 1/Evidencias Grupales/1.4_APT122_FormativaFase1.docx>)
- [Cronograma de actividades y Product Backlog](<./Fase 1/Evidencias Grupales/Cronograma_Actividades_Equipo_PerfilMedico.xlsx>)
- [Autoevaluaciones y Diario de Reflexión (individuales)](<./Fase 1/Evidencias Individuales>)

**Fase 2** — en [`Fase 2`](<./Fase 2>):

- [Documentos de evaluación grupales (2.3, 2.4, 2.6)](<./Fase 2/Evidencias Grupales>) — [2.6 Informe final](<./Fase 2/Evidencias Grupales/2.6_APT122_InformeFinal_PerfilMedico.docx>). El 2.3 es la pauta de referencia del docente y se sube tal cual, sin rellenar. Las planillas de evaluación de avance/final no se suben al repositorio (uso interno del docente, confirmado con él).
- [Diario de Reflexión y Autoevaluación individuales (2.1, 2.2)](<./Fase 2/Evidencias Individuales>) — un archivo por integrante, con el patrón `Apellido_Nombre_2.X_...docx` (mismo criterio que en Fase 1).
- [Metodología Scrum — Sprint Backlog, actas y retrospectivas](<./Metodologia_Scrum>)
- [Código del backend](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/backend>) (autenticación, perfil de salud, medicamentos y rutinas con horarios, agenda diaria, perfiles dependientes, cuidadores, panel, recordatorios y alertas escalonadas, indicadores de salud, cumplimiento, botón de asistencia, pulsera y geocercas, eventos de seguridad, IA y notificaciones push con FCM)
- [Código de la app móvil](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/app_movil>) (registro e inicio de sesión, perfil, medicamentos, rutinas, agenda diaria, perfiles dependientes, cuidadores con permisos, panel, avisos y modo simplificado, indicadores, cumplimiento, eventos de seguridad, pulsera, asistente de IA y notificaciones push)
- [Evidencia de pruebas del Sprint 4](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/app_movil/evidencias/evidencias Sprint 4/Evidencia_Sprint4.md>) y [contrato de API del Sprint 4](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/backend/Contrato_API_Sprint4.md>)
- [Evidencia de pruebas del Sprint 5](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/app_movil/evidencias/evidencias Sprint 5/Evidencia_Sprint5.md>) y [contrato de API del Sprint 5](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/backend/Contrato_API_Sprint5.md>)
- [Evidencia de pruebas del Sprint 6 (push real con FCM)](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/app_movil/evidencias/evidencias Sprint 6/Evidencia_Sprint6.md>)
- [Guía de Docker Compose del Sprint 5](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/backend/docs/Guia_Docker_Compose_Sprint5.md>) y [notas sobre el push real (FCM)](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/backend/docs/Notas_FCM_Sprint5.md>)
- [Modelo de datos (diagrama ER)](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Base de datos/modelo_datos.md>) y checklist de aceptación del Product Owner

## Descripción

**Perfil Médico+** es una aplicación móvil pensada para centralizar la gestión de la salud personal y familiar: horas médicas, medicamentos, tratamientos, controles, alimentación e hidratación.

Está dirigida principalmente a **adultos mayores no autovalentes** y **niños** — los dos perfiles dependientes que atiende el proyecto —, además de los adultos responsables que los cuidan. Su diferenciador es el modelo de **cuenta titular con perfiles dependientes**: un usuario puede vincular y hacer seguimiento de personas a su cargo desde una sola cuenta, con permisos configurables sobre qué información puede ver cada cuidador.

El sistema funciona bajo un flujo de seguimiento continuo:

```
Planificar → Recordar → Confirmar → Monitorear → Alertar → Acompañar
```

Cuando una actividad de cuidado (medicamento, comida, hidratación, etc.) no se confirma dentro del plazo esperado, el sistema escala el aviso hasta notificar al cuidador autorizado, sin asumir automáticamente una emergencia.

### Tres interfaces distintas según quién la usa

- **App del titular/cuidador** — estructura completa: gestión de perfiles, alertas, historial, configuración.
- **Vista de la app para el perfil dependiente** — simplificada: botones grandes, solo acciones de confirmación.
- **Pulsera inteligente** — su propia interfaz física, mínima: botón SOS + pantalla de estado, independiente de la app.

## Diferenciadores (roadmap Fase 2)

Para distinguirse de otras apps de recordatorio de medicamentos, Perfil Médico+ se integra con una **pulsera inteligente ya disponible en el mercado** (sin fabricar hardware propio):

- **Ubicación y salud:** GPS con geocercas (alerta si el niño no llega al colegio o el adulto mayor sale de una zona segura) vía un servidor propio [Traccar](https://www.traccar.org/) (plataforma de rastreo GPS gratuita y de código abierto, auto-hospedada) — así el dato de ubicación llega directo a nuestra base de datos, sin depender de la app cerrada del fabricante de la pulsera. Además, frecuencia cardíaca vía [Health Connect](https://developer.android.com/health-and-fitness/guides/health-connect) (API gratuita y oficial de Android), y presión arterial referencial (no reemplaza un tensiómetro médico).
- **Seguridad:** detección automática de caídas, botón SOS físico, alerta de batería baja del dispositivo, y detección de inactividad inusual — funciones que ya traen de fábrica los relojes GPS para niños/adultos mayores.

> Para comprar el modelo correcto: la pulsera debe usar un protocolo compatible con Traccar (ej. GT06, TK102/103, Coban) — se verifica con el proveedor antes de comprar el lote, probando 1-2 unidades de muestra.

Además, se suman tres funcionalidades 100% de software:

- **Registro manual de glucosa:** el cuidador ingresa la lectura de un glucómetro certificado. No se mide de forma automática por seguridad — la [FDA advirtió en 2024](https://www.fda.gov/medical-devices/safety-communications/no-utilice-relojes-inteligentes-ni-anillos-inteligentes-para-medir-los-niveles-de-glucosa-en-sangre) que ningún smartwatch o anillo inteligente está aprobado para medir glucosa sin pinchazo.
- **Recordatorios extendidos:** indicaciones posteriores a una consulta médica y citas médicas pendientes, con recordatorio diario.
- **Farmacias cercanas vía IA:** consulta sobre disponibilidad y precio de un medicamento, comparando por cercanía y precio — inspirado en herramientas públicas reales como [TuFarmacia.gob.cl](https://tufarmacia.minsal.cl/) (MINSAL) y comparadores como [BuscaFarma](https://buscafarma.cl/).

Todo lo anterior se planteó como **incremento sobre el MVP base**, a priorizar en Fase 2 según el avance del equipo. Al cierre del Sprint 6, la glucosa manual (HU 20), los recordatorios extendidos (HU 21) y las farmacias vía IA (HU 22) quedan como proyección, y la lectura de frecuencia cardíaca y presión por Health Connect (HU 18) también — el MVP (autenticación, rutinas, recordatorios, permisos) es lo que se entrega sí o sí.

## Modelo de negocio (proyección a futuro)

| Plan | Precio | Incluye |
|---|---|---|
| **Gratis** | $0 | 1 perfil, recordatorios básicos, confirmación manual, historial de 7 días |
| **Perfil Médico+ Premium** | $3.490 CLP/mes o $29.990 CLP/año (**primer** perfil dependiente) | Pulsera inteligente conectada, alertas escalonadas al cuidador, historial completo + reportes para el médico, módulo de IA (orientación + farmacias) |

Cada perfil dependiente adicional que la misma cuenta agregue (manteniendo el primero activo) tiene un **5% de descuento** sobre el valor de ese perfil extra (ej. segundo perfil: ~$3.315 CLP/mes) — premiando a quien cuida de más de una persona, sin encarecer el plan base. El precio se fijó buscando ser accesible para una familia chilena, y a la vez permitir alcanzar rentabilidad en un plazo razonable dado el bajo costo operativo (APIs externas gratuitas como Health Connect y Traccar). El plan pagado se activa naturalmente en el momento de mayor necesidad percibida: cuando el usuario quiere agregar a un familiar a su cargo.

## Tecnologías utilizadas

| Capa | Tecnología | Motivo |
|---|---|---|
| App móvil | **Flutter** (Dart) | Un solo código para iOS y Android, clave con un equipo chico. |
| Backend | **FastAPI** (Python) | Endpoints rápidos, validación automática de datos y documentación Swagger generada sola. |
| Base de datos | **PostgreSQL** | Relacional; se ajusta a los datos interrelacionados del perfil dependiente y al modelo de cuenta titular + perfiles dependientes. |
| Autenticación | **JWT** | Distingue entre usuario titular y perfiles dependientes, y controla accesos sobre datos médicos sensibles. |
| Migraciones | **Alembic** | Versiona los cambios al esquema de base de datos junto con el código. |
| Notificaciones push | **Firebase Cloud Messaging (FCM)** | Entrega los recordatorios y alertas como notificación en el celular, también con la app cerrada. |
| Módulo de IA | API de modelo de lenguaje (LLM) | Consultas básicas de síntomas y farmacias, sin entrenar un modelo propio. |
| Wearables (salud) | **Health Connect** | API gratuita y oficial de Android para leer datos de la pulsera inteligente (frecuencia cardíaca, presión referencial). |
| Wearables (ubicación) | **Traccar** | Servidor propio (Docker) que recibe el GPS directo de la pulsera, sin depender de la app cerrada del fabricante. |
| Diseño UI/UX | **Figma** | Definir pantallas y flujos antes de programar. |
| Contenedores | **Docker** | Empaquetar backend, base de datos y Traccar para un despliegue reproducible, sin costos de licencia. |
| Generación de reportes | **PDF (backend)** | Exporta el historial de cumplimiento y signos vitales para llevar a la consulta médica. |

## Instrucciones para ejecutar el proyecto localmente

### Backend (FastAPI) — Sprints 1 a 6 (autenticación, salud, cuidado, perfiles dependientes, cuidadores, panel, recordatorios y alertas, indicadores, cumplimiento, asistencia, pulsera y Traccar, eventos de seguridad, IA y push con FCM)

Código en [`Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/backend`](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/backend>).

**Con Docker (recomendado):**

```bash
cd "Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/backend"
cp .env.example .env
docker compose up --build
```

La API queda en `http://localhost:8000` y la documentación interactiva en `http://localhost:8000/docs`. Con Docker Compose, la API aplica las migraciones al arrancar y activa la tarea programada (`TAREAS_PROGRAMADAS=true`), que cada 60 s genera las actividades y crea recordatorios y alertas.

Parámetros del Sprint 4 (con sus valores por defecto, en `app/core/config.py`; se pueden cambiar como variables de entorno): `RECORDATORIO_MINUTOS_ANTES=10`, `ALERTA_PLAZO_1_MINUTOS=30`, `ALERTA_PLAZO_2_MINUTOS=60`, `ZONA_HORARIA=America/Santiago`, `GENERAR_DIAS_ADELANTE=2` y `NOTIFICADOR=log`. Por defecto los avisos no llegan al celular como push: el notificador solo los escribe en el log del backend y la app los muestra en la pantalla Avisos. Para el push real (Sprint 6) se activa `NOTIFICADOR=fcm` y se levanta con `docker-compose.fcm.yml`, con la clave de la cuenta de servicio de Firebase en `backend/secrets/`; esa clave, el `.env` y `google-services.json` nunca se suben al repositorio. Ver [notas sobre el push real (FCM)](<./Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/backend/docs/Notas_FCM_Sprint5.md>).

Parámetros del Sprint 5 (todos opcionales; los valores por defecto están en `app/core/config.py` y comentados en `.env.example`): `TRACCAR_TOKEN` (clave compartida con el servidor Traccar; vacía, la integración queda desactivada y responde 503), `BATERIA_BAJA_PORCENTAJE=15`, `EVENTO_VENTANA_DEDUP_MINUTOS=10`, `INACTIVIDAD_MINUTOS=180`, `INACTIVIDAD_RADIO_METROS=30`, `INACTIVIDAD_DESDE_HORA=8`, `INACTIVIDAD_HASTA_HORA=22`, `POSICIONES_DIAS_RETENCION=30`, `ALERTA_NIVEL_2_INCLUYE_TITULAR=false` y, para el asistente de IA, `IA_PROVEEDOR=simulado` (sin red ni clave; `anthropic` llama a la API real con `IA_API_KEY`, que va solo en el `.env` local y nunca en el repositorio), `IA_MODELO`, `IA_MAX_TOKENS`, `IA_TIMEOUT_SEGUNDOS` e `IA_MAX_CONSULTAS_DIA=30`. Para probar la pulsera sin hardware se usa `scripts/simular_pulsera.py` (con `--token` y `--id`, ver su encabezado); el servidor Traccar y su guía están en `backend/traccar/`. El asistente de IA está probado en modo simulado; el proveedor real no se probó.

Si se deja un `TRACCAR_TOKEN` en el `.env`, una de las pruebas (`test_traccar_apagado_sin_token_configurado`) falla dentro del contenedor; con los valores por defecto pasan todas.

**Sin Docker:**

```bash
cd "Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/backend"
python3 -m venv .venv && source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r requirements.txt
cp .env.example .env
alembic upgrade head
TAREAS_PROGRAMADAS=true uvicorn app.main:app --reload   # sin esa variable no se generan actividades ni avisos solos
```

**Pruebas** (226 pruebas; no requieren Docker ni PostgreSQL, usan SQLite en memoria; el 2-12 también se corrieron dentro del contenedor de Docker, con 226 de 226):

```bash
pytest app/tests/ -v
```

SQLite no valida llaves foráneas, así que los cambios de base de datos se prueban además contra PostgreSQL. Solo una persona crea migraciones de Alembic por sprint, para mantener una única cabeza en la cadena.

### App móvil (Flutter) — Sprints 2 a 6: registro, perfil, medicamentos, rutinas, agenda, perfiles dependientes, cuidadores, panel, avisos, modo simplificado, indicadores, cumplimiento, eventos de seguridad, pulsera, asistente de IA y notificaciones push

```bash
cd "Fase 2/Evidencias Proyecto/Evidencias de sistema/Aplicacion/app_movil"
flutter pub get
flutter run
flutter analyze
flutter test   # 20 pruebas
```

En el emulador de Android la app apunta al backend local en `10.0.2.2:8000`. Para ver recordatorios y alertas, el backend debe estar corriendo con la tarea programada activa y la cuenta debe tener actividades con hora; los avisos se abren con la campana del Home. Los eventos de seguridad (botón «Necesito ayuda» y alertas de la pulsera) llegan a la pantalla «Eventos de seguridad». Para recibir push, la app necesita el `google-services.json` del proyecto de Firebase en `android/app/` (no se sube al repositorio); el push se probó solo en Android.

## Hitos del cierre (Sprint 6 y Fase 3)

Referencias a los commits de `main` (cada hash se puede consultar con `git show <hash>`):

| Fecha | Hito | Commit |
|---|---|---|
| 27-11 | PR n.º 5: push real con Firebase (FCM) en backend y app | `7401b27` |
| 2-12 | PR n.º 4: parche de seguridad, manual técnico y formatos de la Fase 3 | `a36a417` |
| 2-12 | PR n.º 6: Dockerfile con la carpeta `scripts/` | `53aa415` |
| 2-12 | PR n.º 7: aviso de privacidad y consentimiento en la app | `b746051` |
| 2-12 | Informe final 2.6 actualizado | `98ae26a` |
| 2-12 | Diario 3.1 y presentación final en `Fase 3` | `34f5da3` |
| 3-12 | Evidencia de Docker (226 de 226 y capturas D1 a D6) e informe ajustado | `f5d3062` |
| 3-12 | Sprint Backlog, retrospectiva del Sprint 6 y README revisados por el Product Owner | `c171a6f` |

La cadena de migraciones de Alembic no cambió en el Sprint 6: 15 migraciones y una sola cabeza (`a5b6c7d8e9f0`).

## Integrantes del equipo

| Integrante | Rol | Módulo | Contacto |
|---|---|---|---|
| Benjamín Leiva | *Backend Developer* | API, autenticación, orquestación de IA | b.leiva@duocuc.cl |
| Sergio Ocares | *Product Owner* | Base de datos, indicadores, integración de IA | se.ocares@duocuc.cl |
| Matías Pizarro | *App Developer (Flutter)* | Interfaz móvil, experiencia de usuario | mr.pizarro@duocuc.cl |

## Metodología de trabajo

El equipo trabaja con **Scrum**: sprints quincenales, Product Backlog priorizado con historias de usuario, Sprint Backlog por sprint, demostración interna (demo), revisión y retrospectiva al cierre de cada sprint. La evidencia de avance (Sprint Backlog, actas de seguimiento y retrospectivas) queda documentada en [`Metodologia_Scrum`](<./Metodologia_Scrum>), conforme a lo exigido por el Instructivo CAPSTONE. El Product Backlog completo y el Cronograma del equipo viven en [`Cronograma_Actividades_Equipo_PerfilMedico.xlsx`](<./Fase 1/Evidencias Grupales/Cronograma_Actividades_Equipo_PerfilMedico.xlsx>).

## Arquitectura de la solución

Arquitectura de alto nivel orientada a servicios:

- **App móvil (Flutter):** interfaz para el titular, el perfil dependiente (modo simplificado) y el cuidador. Consume la API vía HTTPS.
- **API (FastAPI):** expone endpoints REST para cuentas, perfiles, rutinas, actividades, confirmaciones, alertas, indicadores de salud, cumplimiento, pulsera y geocercas, eventos de seguridad y el módulo de IA. Maneja autenticación/autorización con JWT.
- **Base de datos (PostgreSQL):** modelo relacional que conecta cuentas, perfiles dependientes, actividades de cuidado y su estado de cumplimiento. Versionada con Alembic.
- **Servidor Traccar:** recibe la señal GPS de la pulsera inteligente directo, sin pasar por el fabricante, y reenvía cada posición a la API (`POST /traccar/posiciones`), que crea los eventos de seguridad. En el Sprint 5 el flujo se probó con el simulador de la pulsera; el servidor y la pulsera reales no se probaron.
- **Servicio de IA:** integración externa vía API de LLM, desacoplada del núcleo del sistema. En el Sprint 5 es un asistente de orientación general (con texto fijo de urgencia y sin enviar RUT, correo ni teléfonos al modelo) que funciona en modo simulado por defecto; el proveedor real (`IA_PROVEEDOR=anthropic`) está implementado y no se probó. Las farmacias cercanas quedan para una etapa posterior.
- **Sistema de notificaciones/alertas:** genera recordatorios y escala a alertas al cuidador cuando una actividad no se confirma en el tiempo esperado. Corre como una tarea dentro del proceso de la API. Desde el Sprint 6, con `NOTIFICADOR=fcm`, el aviso se envía como push real a través de Firebase Cloud Messaging (probado en Android; sin prueba en iOS); por defecto sigue en `log`.

```
[Pulsera GPS] ──> [Servidor Traccar] ──reenvía posiciones──┐
                                                           ▼
[App Flutter] ──HTTPS─────────────────────────────> [API FastAPI] ──> [PostgreSQL]
      ▲                                                    │
      │                                                    ├──> [API LLM externa]  (orientación general; farmacias a futuro)
      │                                                    └──> [Servicio de notificaciones/alertas]
      └──────── push ──────── [Firebase FCM] <───────────────────────────┘
```

*(Diagrama de arquitectura detallado y diagramas UML se agregan en [`Metodologia_Scrum`](<./Metodologia_Scrum>), conforme al Instructivo CAPSTONE.)*

# Protección de datos personales (Ley 21.719) — qué hace el proyecto y qué falta

**Para:** Sergio, con Benjamín (backend) y Matías (app) · **Versión 3 · 1-dic-2026** (reemplaza la del 27-nov)
**Seguridad técnica:** ver `Seguridad_de_datos_evaluacion_y_plan.md` (dueño: Benjamín). **Aviso:** esto es una revisión técnica del proyecto, no asesoría legal. Para una conclusión jurídica habría que consultar a un abogado o al docente.

## Qué cambió desde la versión del 27-nov

0. **Verificado en el Diario Oficial (1-dic):** la **Ley 21.855** figura en el Diario Oficial n.º 44.606 del 23-nov-2026 como la ley que modifica la 21.719, y fija la nueva vigencia en el **15-oct-2027**. Ya se puede citar con número, fecha y vigencia. **El PR n.º 5 (push con FCM) se unió a `main` el 27-nov** y el push se probó en un celular real; el aviso de privacidad (v1.0) ya declara que el texto de los avisos pasa por Google. El PR n.º 4 sigue sin unirse a `main`.

## Qué cambió entre el 23 y el 27-nov

1. **La postergación ya es ley:** ya no está «pendiente de publicación». Se publicó la **Ley 21.855** (Diario Oficial del 23-nov-2026) y la Ley 21.719 rige desde el **15-oct-2027**.
2. **La seguridad técnica avanzó, pero está en una rama:** el PR n.º 4 (`seguridad-y-evidencias-sprint5`) trae las medidas de la tabla «Qué ya hace». Mientras no se una a `main`, se dicen como «aplicadas en una rama, pendientes de unir».
3. **Push real (FCM):** el PR n.º 5 de Matías lo implementa; si se activa, el texto de cada aviso pasa por Google y el aviso de privacidad debe decirlo (brecha 5 b).

## Qué dice la ley, en lo que importa al proyecto

- La Ley 21.719 reforma la Ley 19.628 sobre protección de la vida privada. Se publicó el 13-dic-2024 y su entrada en vigencia estaba fijada para el 1-dic-2026.
- **Estado del aplazamiento (revisado el 27-nov-2026):** el Congreso aprobó postergar la vigencia (Senado el 28-oct; Cámara de Diputados el 17-nov) y la **Ley 21.855 se publicó en el Diario Oficial el 23-nov-2026**. La nueva fecha de entrada en vigencia es el **15-oct-2027**. Se verificó en el Diario Oficial (n.º 44.606, 23-nov-2026): **Ley 21.855**, «modifica la ley N° 21.719». Para el informe, cita el número y las fechas desde ahí o desde bcn.cl.
- **Qué decir el 4-dic:** «La Ley 21.719 estaba prevista para el 1-dic-2026; la Ley 21.855 la postergó al 15-oct-2027. Aun así diseñamos el sistema pensando en ella, porque son datos de salud».
- Los **datos de salud son datos sensibles** y tienen un trato más estricto: en general requieren consentimiento expreso e informado, finalidad clara y medidas de seguridad proporcionales.
- Principios que se piden al que trata datos: licitud, finalidad, proporcionalidad (solo lo necesario), calidad, responsabilidad, seguridad, transparencia e información, y confidencialidad.
- Derechos de la persona titular: acceso, rectificación, supresión, oposición, portabilidad y bloqueo («ARCO + portabilidad y bloqueo»).

## Qué ya hace el proyecto

| Principio o derecho | Lo que existe | Dónde está hoy |
|---|---|---|
| Seguridad y confidencialidad | Contraseñas con hash; sesión con token; permisos por perfil (`perfil_acceso`); una cuenta ajena recibe 404 | `main` |
| Proporcionalidad | A la IA se envía solo un contexto mínimo (nombre de pila, edad, alergias, medicamentos activos, cumplimiento de 7 días, indicadores); no se envían RUT, correo ni teléfonos | `main` |
| Finalidad y trazabilidad | `consulta_ia.contexto_resumen` guarda qué se envió a la IA | `main` |
| Control sobre los datos | Borrado en cascada al eliminar un perfil; el titular elige qué cuidadores acceden y con qué permiso | `main` |
| Datos ficticios | Toda la demo usa datos de prueba | `main` |
| Transparencia sobre terceros | El aviso de privacidad v1.0 declara los dos flujos hacia terceros: el push (Google) y el asistente de IA real (Anthropic) | Documento `Aviso_de_Privacidad.md` |
| Push real | FCM implementado y probado en un celular real; al cerrar sesión el dispositivo se da de baja | `main` (PR n.º 5, 27-nov) |
| Secretos | Claves en `.env` local, fuera del repositorio; `.gitignore` con las claves de Firebase y secretos (Sergio, 26-nov) | `main` |
| Seguridad reforzada (brechas 1 a 4, 6 y 12) | La API no arranca con una `SECRET_KEY` de ejemplo ni de menos de 32 caracteres; límite de intentos de inicio de sesión (429 con `Retry-After`); CORS cerrado por defecto; puerto de la base de datos solo local, con la clave en `POSTGRES_PASSWORD` (hay que poner una propia en el `.env`); el registro del notificador ya no guarda el texto de los avisos; PyJWT 2.7.0 → 2.15.1 (la versión anterior tenía 17 vulnerabilidades) | **Rama del PR n.º 4, pendiente de unir** (226 pruebas pasan fuera de Docker) |

## Qué falta (brechas, de mayor a menor importancia)

| # | Brecha | Qué hacer | Quién |
|---|---|---|---|
| 1 | El aviso de privacidad **ya está redactado** (v1.1, 2-dic) y la app muestra la **casilla de aceptación** en el registro, la confirmación de responsable al crear un dependiente y el aviso antes de la primera consulta a la IA | Hecho en la app (Matías). Queda pendiente guardar la aceptación en el servidor (brecha 2) | Matías |
| 2 | No se registra **cuándo y qué versión** del aviso aceptó la persona | Una columna en `usuarios` (fecha y versión) exige migración: decidirlo con Benjamín. Con la defensa a una semana, lo más sensato es declararlo como trabajo futuro | Benjamín |
| 3 | Derecho de **acceso y portabilidad**: no hay un botón «descargar mis datos» | Documentarlo como trabajo futuro, o un endpoint simple que entregue los datos de un perfil en JSON | Benjamín |
| 4 | Derecho de **supresión** a nivel de cuenta: existe borrar un perfil, pero hay que comprobar que borrar la cuenta elimina todo | Probarlo y anotar el resultado | Benjamín |
| 5 a | **IA como tercero**: los datos de contexto salen a un proveedor externo si se usa el modo real | Declararlo en el aviso (Anthropic, Claude Haiku 5.5; qué datos; para qué) y usar datos ficticios en la prueba con el modelo real | Sergio |
| 5 b | **Push (FCM) como tercero**: el texto de cada aviso (nombre del medicamento, nombre del perfil y hora) pasa por Google | **Resuelto en el aviso v1.0:** el push se declara como activo y se detalla qué se envía. Mejora futura: texto genérico en el push | Sergio |
| 6 | **Perfiles de niños**: son datos de menores; el consentimiento lo da el adulto responsable | Texto en el aviso: el titular declara ser responsable del dependiente | Sergio |
| 7 | Plazo de **conservación** de los datos | **Resuelto en el aviso v1.0:** mientras la cuenta esté activa; posiciones de la pulsera, 30 días | Sergio |
| 8 | **Cifrado en reposo, HTTPS en producción y auditoría de accesos**: no están implementados | Declararlos como limitaciones conocidas (están en la evaluación de seguridad) | Benjamín |

## Cómo mostrarlo en la presentación

Una diapositiva o un tercio de una (idealmente en arquitectura o seguridad):

> **Protección de datos (Ley 21.719; vigencia postergada al 15-oct-2027 por la Ley 21.855)**
> Datos de salud = datos sensibles → hacemos: permisos por perfil · contexto mínimo a la IA · datos ficticios · claves fuera del repositorio · límite de intentos de inicio de sesión. Trabajo futuro: consentimiento registrado, descarga y supresión de la cuenta.

Si el parche de seguridad (PR n.º 4) no está en `main` el 4-dic, quita «límite de intentos de inicio de sesión» de la lista: debe decirse solo lo que está en el código entregado. Decir con honestidad qué está hecho y qué es trabajo futuro es mejor que prometer cumplimiento total.

## Cómo ponerlo en el proyecto (informe)

Agregar un apartado de **Privacidad y protección de datos** con: la tabla «ya hace», las brechas como limitaciones y el aviso de privacidad como anexo. Citar la ley con número, fecha de publicación y fecha de vigencia, y la fuente (bcn.cl). El texto ya redactado está en `Seccion_Seguridad_y_privacidad_para_informe.md` (paquete de Benjamín).

## Preguntas probables

| Pregunta | Respuesta corta |
|---|---|
| ¿Cumplen la nueva ley de datos? | Aplicamos varios principios (seguridad, proporcionalidad, control de acceso), pero faltan el consentimiento registrado y los derechos de descarga y supresión de la cuenta; están declarados como trabajo futuro. La ley rige desde el 15-oct-2027. |
| ¿Por qué postergaron la ley? | La Ley 21.855 aplazó la entrada en vigencia de la 21.719 al 15 de octubre de 2027. No conozco los motivos del Congreso más allá de lo que informaron los medios; no los afirmaría en la defensa. |
| ¿Qué datos de salud guardan y para qué? | Alergias, medicamentos, indicadores y ubicación de la pulsera, para recordatorios y seguimiento del cuidado; en la demo, todos ficticios. |
| ¿Qué pasa con la IA? | Recibe un contexto mínimo, sin RUT, correo ni teléfono; el modo real es de un tercero (Anthropic) y se informa en el aviso. |
| ¿Y con las notificaciones? | El push está activo y probado en un celular real; el texto del aviso (medicamento, nombre del perfil y hora) pasa por Google y el aviso de privacidad lo declara. Como mejora futura, el texto del push puede ser genérico. |
| ¿Quién es responsable de los datos? | En un producto real, la organización que lo opere; en este proyecto académico no hay datos reales. |

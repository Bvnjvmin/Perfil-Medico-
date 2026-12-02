# Contexto del asistente de IA (HU 15)

> **Actualizado el 1-dic-2026** (borrador de Benjamín del 26-nov, revisado por Sergio). Refleja la decisión del equipo del 23-nov: el modelo del proyecto es **Claude Haiku 5.5, de Anthropic**. Los cambios están en las secciones «Qué modelo y de qué empresa», «Datos que se envían al modelo» y «Proveedores».

**Rol:** Sergio Ocares, IA y Product Owner. Este documento define qué sabe el asistente, qué nunca ve, cómo responde y qué límites tiene. Lo implementa `app/services/ia.py`.

## Qué modelo y de qué empresa

- **Modelo:** Claude Haiku 5.5 (`claude-haiku-5-5`), de **Anthropic**, usado por su API. Es el valor por defecto de `IA_MODELO`.
- **Por qué este modelo:** es un modelo rápido y de bajo costo, adecuado para respuestas breves (límite de unos 600 tokens). Las reglas de seguridad (urgencia, contexto mínimo, límites) viven en nuestro backend y no dependen del modelo: cambiar de modelo es cambiar una variable de entorno.
- **Dónde corre cada cosa:** el backend, la base de datos y el historial de consultas son nuestros (Docker). Solo el contexto mínimo de cada pregunta sale hacia la API de Anthropic, que es un servicio externo y fuera de Chile.
- **En la demo del 4-dic:** modo `simulado` (no depende de internet ni de la clave). La prueba con el modelo real y datos ficticios (`scripts/prueba_haiku_real.py`) **está pendiente** al 27-nov: necesita una clave de API y no se ha corrido; si se hace antes del 4-dic, queda registrada aparte, y si no, se declara como límite.

## Qué es y qué no es

Responde dudas generales sobre los medicamentos, rutinas e indicadores del perfil consultado. **No diagnostica, no receta, no cambia dosis.** Cada respuesta muestra el aviso: «Orientación general: no reemplaza a un profesional de la salud. Ante una urgencia llama al 131.»

## Datos que se envían al modelo

Cuando el proveedor es `anthropic`, esta lista es lo que sale del sistema hacia Anthropic en cada pregunta (más la pregunta escrita por el usuario). Un servicio externo recibe datos de salud: por eso se declara en el aviso de privacidad y en el informe.

| Dato | ¿Se envía? | Detalle |
|---|---|---|
| Nombre de pila | Sí | Solo el primer nombre |
| Edad | Sí | Calculada; no se envía la fecha de nacimiento |
| Alergias | Sí | Las del perfil |
| Medicamentos activos | Sí | Nombre y dosis |
| Cumplimiento de los últimos 7 días | Sí | Solo porcentajes |
| Últimos indicadores (peso, presión, glucosa, pulso) | Solo si el usuario tiene `puede_ver_indicadores` | Si no tiene el permiso, no se incluyen |
| RUT, correo, teléfonos, contactos de emergencia | **Nunca** | |
| Ubicación y pulsera | **Nunca** | |

## Instrucciones del sistema (resumen)

Español neutro, respuestas breves (máximo unos 600 tokens), lenguaje simple. No dar diagnósticos ni indicar dosis; ante síntomas de cuidado recomendar consultar a un profesional; no inventar datos que no estén en el contexto; si no se sabe, decirlo.

## Regla de urgencia

Si la pregunta contiene señales de urgencia (dolor de pecho, dificultad para respirar, desmayo, sangrado abundante, intento de hacerse daño, etc.), **no se consulta al modelo**: se responde un texto fijo que indica llamar al 131 (SAMU) o al *4141 (Salud Responde) y avisar a un cuidador. La lista de palabras está en `app/services/ia.py` y puede ampliarse; las pruebas `test_ia.py` la cubren.

## Límites

- 30 consultas por usuario al día (configurable, `IA_MAX_CONSULTAS_DIA`); sobre eso, error 429.
- Si el proveedor falla, error 503 y no se guarda la consulta.
- Se guarda el historial (pregunta, respuesta, proveedor) por perfil, visible para quien consultó.

## Proveedores

- `simulado` (por defecto): no genera respuestas médicas; devuelve un texto fijo que repite los datos registrados del perfil y la pregunta, marcado como «Modo simulado», y recomienda consultar a un profesional. No usa red ni clave. Sirve para desarrollar, probar los permisos, los límites y la regla de urgencia, y para mostrar el flujo en la demo sin costo. **La calidad de las respuestas solo se puede evaluar con el proveedor `anthropic`.**
- `anthropic`: llama a la API de Anthropic con el modelo `IA_MODELO` (por defecto `claude-haiku-5-5`, es decir, Claude Haiku 5.5). Requiere `IA_API_KEY` y salida a internet. Es el proveedor decidido para el proyecto.

**Decisión del 23-nov:** el modelo del proyecto es Claude Haiku 5.5 (Anthropic). La demo corre en modo simulado y, antes, se hace una prueba con el modelo real y datos ficticios (casos 1 a 5, 10 y 11), registrada con `scripts/prueba_haiku_real.py`. La clave nunca se sube al repositorio; va en el `.env` local. **Estado al 26-nov:** el código de `anthropic` se probó con respuestas simuladas; la prueba contra la API real está pendiente (necesita una clave).

## Riesgos y cómo se manejan

| Riesgo | Mitigación |
|---|---|
| El modelo da consejo médico indebido | Instrucciones del sistema, aviso fijo en cada respuesta, casos de prueba (`casos_prueba_ia.md`) |
| Urgencia respondida con lentitud o ambigüedad | Respuesta fija sin pasar por el modelo |
| Fuga de datos personales | Lista cerrada de datos enviados; RUT, correo y teléfonos nunca salen. Los datos que sí salen van a un tercero (Anthropic), y eso se declara en el aviso de privacidad |
| Costo descontrolado | Límite diario por usuario y `IA_MAX_TOKENS` |
| El usuario toma la respuesta como indicación médica | Aviso visible en la app y copy de la pantalla |

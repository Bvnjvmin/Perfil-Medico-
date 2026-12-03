# Guion de la presentación final (Fase 3) — orden, tiempos y partes en inglés

**Presentación del Grupo 7: viernes 4-dic-2026.** Preparado el 27-nov-2026 sobre el **Formato_Presentación_final.pptx** oficial y la autoevaluación 3.2 (pauta). El texto de cada diapositiva está también en sus **notas del orador** (`PerfilMedico_PresentacionFinal.pptx`).

## Lo que dice la pauta (y que el borrador anterior no tenía)

1. **Tiempo asignado: 20 minutos, trabajo grupal, tiempos divididos entre los tres.**
2. **Cuatro apartados deben exponerse oralmente en inglés, repartidos de forma equitativa:** problemática, solución propuesta, caso de uso y arquitectura de la solución. En la rúbrica de la autoevaluación esto vale 10 % (indicador 6).
3. Se debe considerar la relevancia, los objetivos, la metodología y el desarrollo; entregar evidencias que den cuenta del cumplimiento de los objetivos; respetar el formato y el tiempo; expresarse con fluidez y lenguaje técnico; y cumplir los indicadores de calidad.
4. La autoevaluación 3.2 es formativa (0 % de la nota) y se sugiere grabar un video que simule la presentación. La rúbrica del docente (planilla) tiene siete indicadores y **no** incluye inglés; la comisión pesa 30 % y el docente 70 %.

## Reparto (unos 16 min 20 s; con 20 minutos sobra margen para la demo)

| Diap. | Tema | Quién | Idioma | Tiempo |
|---|---|---|---|---|
| 1 | Portada con el contexto (pregunta y cifra a la vista) | Benjamín | ES | 25 s |
| 2 | Integrantes | Los tres | ES | 30 s |
| 3 | Descripción: **problema** | Sergio | **EN** | 1 min 10 s |
| 3 | Descripción: **solución** | Matías | **EN** | 1 min 10 s |
| 4 | Objetivos | Benjamín | ES | 1 min 15 s |
| 5 | Alcances, limitaciones y **datos personales (Ley 21.719)** | Sergio | ES | 1 min |
| 6 | Metodología y épicas | Sergio | ES | 50 s |
| 7 | Cronograma | Sergio | ES | 50 s |
| 8 | **Arquitectura** | Benjamín | **EN** | 1 min 45 s |
| 9 | Modelo de datos | Matías | ES | 50 s |
| 10 | Tecnologías | Matías | ES | 50 s |
| 11 | **Caso de uso / demostración** pasos 1 a 3 | Matías | **EN** | 1 min 15 s |
| 11 | Caso de uso, paso 4 (pulsera simulada) | Benjamín | **EN** | 40 s |
| 11 | Caso de uso, paso 5 (asistente de IA) | Sergio | **EN** | 50 s |
| 12 | Resultados | Matías | ES | 1 min |
| 13 | Obstáculos | Los tres | ES | 2 min |
| 14 | Preguntas de la comisión | Los tres | ES | — |

Inglés por persona: Sergio 2 min, Matías 2 min 25 s, Benjamín 2 min 25 s. Es parejo; el reparto de los pasos del caso de uso es una propuesta y se puede cambiar mientras cada uno diga una parte similar.

**Si el tiempo real resulta ser 14 minutos** (algunos ensayos del grupo lo suponían): recortar la diapositiva 7 a 25 s, la 5 y la 6 a 40 s, la 2 a 20 s y la 13 a 1 min 30 s; con eso se llega a unos 14 min 30 s sin tocar las cuatro partes en inglés. Confirmar con el docente cuál es el tiempo y si incluye las preguntas.

## Los siete pedidos del grupo y dónde están en la presentación

| Pedido | Dónde está |
|---|---|
| Mostrar la aplicación durante la presentación | Diapositiva 11: caso de uso con demo en vivo o grabada y **cuatro capturas de la app** (modo simplificado, botón de ayuda, alertas al cuidador, pulsera y geocercas) como plan B |
| Ajustar el modelo de datos a la norma | Diapositiva 9: vista general en estilo PostgreSQL con 17 tablas agrupadas y relaciones. **Falta que Sergio confirme que es la norma que pidió el docente** (notación y nivel de detalle); hay cuatro imágenes de detalle para las preguntas |
| Mostrar las épicas | Diapositiva 6: nueve épicas en tres bloques de color (completas, con límite, proyección) |
| Aplicar la ley de datos en la aplicación y en el proyecto | Diapositiva 5, tarjeta «Datos personales (Ley 21.719)»: qué está hecho en el proyecto, qué falta y qué ya se implementó en la app. El aviso de privacidad y el consentimiento se implementaron en la app (PR n.º 7, probados en emulador el 2-dic); falta cifrado en reposo y HTTPS en producción |
| Especificar más la arquitectura | Diapositiva 8: diagrama en inglés con capas, flujos, seguridad y Docker, y 1 min 45 s de guion |
| Partir con el contexto y luego el equipo | Diapositiva 1: pregunta y cifra del INE a la vista; el equipo viene en la diapositiva 2. Si prefieren intercambiar las diapositivas 2 y 3 (contexto antes que equipo), es mover una diapositiva |
| Especificar qué IA y de qué empresa | Diapositivas 8, 10 y 11: Claude Haiku 5.5, de Anthropic, en modo simulado en la demo; la prueba con el modelo real sigue pendiente (se dice como trabajo futuro) |

## Qué cambió respecto del borrador del 27-nov

- Se usa el **orden oficial** del formato: 1 portada, 2 integrantes, 3 descripción, 4 objetivos, 5 alcances, 6 metodología, 7 cronograma, 8 arquitectura, 9 modelo de datos, 10 tecnologías, 11 demostración, 12 resultados, 13 obstáculos, 14 preguntas. El borrador anterior tenía el gancho y los integrantes en otro orden.
- Las diapositivas 3, 8 y 11 llevan texto en inglés y su guion oral en inglés (en las notas).
- La diapositiva 13 atribuye Docker y la BIOS a Sergio (decisión del 27-nov).
- Las diapositivas 11, 12 y 13 del formato eran portadas de sección con solo el título; se subió el título al estilo de las demás y se agregó el contenido debajo.

## Qué falta decidir o confirmar (marcado como «PARA CONFIRMAR» en las notas)

1. **Cronograma (diap. 7):** las marcas ✔ asumen que cada sprint cumplió; comparar con `Cronograma_Actividades_Equipo_PerfilMedico.xlsx` de la Fase 1.
2. **Modelo de datos (diap. 9):** Sergio decide si queda la imagen en estilo PostgreSQL o la suya.
3. **Limitación sobre la ley (diap. 5):** debe coincidir con lo que Matías y Sergio logren implementar antes del 1-dic.
4. **Cifra de pruebas:** 226 en las diapositivas 10 y 12 (verificadas con pytest sobre `main` el 2-dic, sin Docker, y dentro de Docker el mismo día con el commit `340b8aa`: 226 de 226, humo 29 de 29). La nota de 215 de 216 ya se retiró de la diapositiva 12.
5. **La demo:** grabar un video de respaldo antes del 3-dic, con la pulsera como simulador y la IA en modo simulado.

## Qué no decir

- Que la pulsera o Traccar son reales, que la IA es un modelo real en la demo, que el push funciona en iOS (solo se probó en un Android), o que «se probó» el modelo real (no se ha corrido).
- «Cumplimos la ley de datos»: se aplican principios y se implementaron el aviso y el consentimiento, pero no hubo revisión legal.
- Cifras que no estén en las diapositivas.

## Cómo ensayar (28 y 30-nov)

1. Cada uno lee su parte en voz alta con cronómetro; las partes en inglés, dos veces.
2. Ensayo completo de los tres con las 14 diapositivas y la demo, grabado en video (también sirve para la autoevaluación 3.2).
3. Uno hace de jurado con preguntas de seguridad, IA y ley; las respuestas cortas están en los archivos de ensayo de cada uno.


## Actualización del 27-nov (tarde): información tomada de la ppt de la Fase 2

La presentación pasó a 16 diapositivas: las 14 del formato oficial más 2 anexos (no se presentan, solo si la comisión pregunta).

| Diapositiva | Qué se agregó desde la ppt de la Fase 2 |
|---|---|
| 1 | Nombres de los tres integrantes bajo el título |
| 2 | Funciones de cada uno (más detalladas) y la nota de responsabilidad compartida |
| 4 | Los 11 objetivos específicos, uno por uno, con su estado |
| 5 | Botón «Necesito ayuda» en los alcances |
| 6 | Roles, eventos Scrum, artefactos, definición de terminado y mejoras de retrospectivas, junto con las épicas |
| 7 | Fechas de cada sprint, pruebas por sprint e informes 2.4 y 2.6 |
| 8 | Puertos de Traccar (5055 OsmAnd y 5093 reloj) |
| 9 | **Modelo de datos en notación de pata de gallo, con PK, FK y 27 relaciones uno a muchos (17 tablas)**, generado desde el código |
| 10 | App «probada en emulador» |
| 11 | Captura del asistente de IA en el paso 5 |
| 12 | Gráfico de pruebas por sprint (7, 25, 119, 148, 216, 226) y recuadro de aceptación del Product Owner |
| 14 | «Gracias», nombres y enlace al repositorio |
| Anexo 1 | Seis pantallas: ayuda, alertas, indicadores, cumplimiento, pulsera y zonas, asistente de IA |
| Anexo 2 | Modelo de datos por módulos con todos los campos y tipos |

Notas para el ensayo:
- Diapositiva 6 y diapositiva 12 tienen más texto: Sergio y Matías deben resumirlas, no leerlas. El tiempo total sigue en unos 16 a 17 minutos.
- Diapositiva 9: pedir a Sergio que confirme la norma exacta del docente. Nomenclatura: la tabla «usuarios» está en plural y las demás en singular.
- Lo que la ppt de la Fase 2 decía y ya cambió: «Docker completo pendiente» (se corrió el 23-nov) y «Sprint 5 aceptación en cierre» (firmado el 23-nov).

## Corrección del 27-nov (18:30): idioma de las diapositivas

Las diapositivas 3, 8 y 11 quedaron **escritas en español**; solo se mantienen en inglés los nombres de herramientas (Flutter, FastAPI, PostgreSQL, Docker Compose, Traccar, Claude Haiku 5.5, FCM, SQLAlchemy, Alembic). El guion oral de esas tres diapositivas sigue en inglés dentro de las notas del orador, porque la pauta 3.2 pide exponer en inglés problemática, solución, caso de uso y arquitectura.


## Actualización del 2-dic (tarde): push real y PR n.º 4 ya unidos

Estado verificado en `main` (`a36a417`): el PR n.º 5 (push real con Firebase) se unió el 27-nov y el PR n.º 4 (parche de seguridad, evidencia de Docker y manual técnico) el 2-dic. Pytest sobre `main`: **226 pruebas pasan** (sin Docker).

| Diapositiva | Cambio |
|---|---|
| 4 | Objetivo 4: «logrado, con push real» |
| 5 | Alcances: push real al celular; limitaciones: «probado en un Android, sin prueba en iOS»; 14 completas y 3 con límite; tarjeta de datos con el parche de seguridad y el aviso de que el push pasa por Google |
| 6 | Épica E4 pasa a completa: cinco épicas completas, tres con límite (E6, E7, E9) y una de proyección |
| 7 | Semana 16 cumplida y semana 17 en curso |
| 8 | Caja de push: «probadas en un Android»; en las notas, la frase de clave débil y límite de intentos de login ya se puede decir |
| 10 | 226 pruebas; FCM probado en un Android |
| 11 | Paso 3 con push al celular |
| 12 | 226 pruebas, gráfico con el Sprint 6 y push real en la aceptación |
| 13 | Obstáculo de Matías: FCM resuelto en el Sprint 6 |

**Qué decir sobre el push:** «Probado en un celular Android real, con la app abierta y cerrada; no se probó en iOS.» Si se hace en vivo, necesita internet, Firebase y el celular de Matías; la alternativa es el video grabado de la demo (decisión pendiente del grupo).

**Qué falta confirmar antes del viernes:** repetir la prueba completa en Docker con el código actual (Benjamín); modelo de datos de la diapositiva 9 contra la norma del docente (Sergio); tiempo real de la presentación con cronómetro (20 minutos de límite; el plan dura 16 a 17).

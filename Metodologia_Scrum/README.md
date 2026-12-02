# Metodología Scrum

Evidencia de la metodología ágil aplicada por el equipo durante Fase 2: Sprint Backlog y Retrospectiva de cada sprint, conforme a lo exigido por el Instructivo CAPSTONE.

## Dónde está cada cosa

- **Product Backlog completo y Cronograma del equipo** (única fuente, no se duplica aquí): [`Cronograma_Actividades_Equipo_PerfilMedico.xlsx`](<../Fase 1/Evidencias Grupales/Cronograma_Actividades_Equipo_PerfilMedico.xlsx>) — hojas "Cronograma Semestral", "Product Backlog MVP" y "Roles y Responsabilidades".
- **Sprint Backlog y Retrospectiva en Markdown, por sprint:**
  - `Sprint_1/Sprint_Backlog_Sprint1.md` y `Sprint_1/Retrospectiva_Sprint1.md` — Sprint 1 (7 al 19 de septiembre), cerrado.
  - `Sprint_2/Sprint_Backlog_Sprint2.md` — Sprint 2 (20 de septiembre al 3 de octubre), cerrado con 4 de 4 historias (más la HU 1 heredada); HU 3 y HU 5 terminaron el 10-10, fuera de plazo.
  - `Sprint_2/Retrospectiva_Sprint2.md` — retrospectiva redactada el 15-10 a partir del repositorio; se confirma en la reunión del equipo.
  - `Sprint_3/Sprint_Backlog_Sprint3.md` — Sprint 3 (5 al 17 de octubre): base de datos, backend y app terminados (HU 5, 6, 7 y 8); el Informe de Avance y el checklist de aceptación del Product Owner están entregados. Su retrospectiva está en `Sprint_3/Retrospectiva_Sprint3.md`.
  - `Sprint_4/Sprint_Backlog_Sprint4.md` — Sprint 4 (19 al 31 de octubre): `RUTINA_HORARIO`, recordatorios y alertas escalonadas (HU 9 y 10) e interfaz simplificada del dependiente (HU 11); cerrado: HU 10 y HU 11 terminadas y aceptadas por el Product Owner (17 de 17 criterios el 8-11, después del cierre del sprint); HU 9 parcial, con el push real (FCM) pasando al Sprint 5. Su retrospectiva final (`Sprint_4/Retrospectiva_Sprint4.md`) se cerró el 11-11.
  - `Sprint_5/Sprint_Backlog_Sprint5.md` — Sprint 5 (2 al 14 de noviembre): indicadores, cumplimiento, asistencia, IA, pulsera y alertas de seguridad (HU 12, 13, 14, 15, 17 y 19); HU 18 sin iniciar. Su retrospectiva está en `Sprint_5/Retrospectiva_Sprint5.md` (cuando se suba).
  - `Sprint_6/Sprint_Backlog_Sprint6.md` — Sprint 6 (semana 15, 16 al 21 de noviembre): cierre con Docker, manual técnico, informe final y demo; push real con FCM (HU 9) con plazo el 26-11; HU 20, 21 y 22 como proyección (decisión del Product Owner del 26-11). Borrador actualizado el 27-11 (HU 9 integrada a `main`, PR #5). Su retrospectiva (`Sprint_6/Retrospectiva_Sprint6.md`) se llena el último día del sprint.
  - Cada sprint agrega su propia carpeta (`Sprint_7/`, …) con el mismo patrón de dos archivos: Sprint Backlog al inicio y Retrospectiva al cierre.

## Estado de los artefactos por sprint

| Sprint | Sprint Backlog | Retrospectiva | Estado |
|---|---|---|---|
| 1 | Subido | Subida | Cerrado |
| 2 | Subido | Subida (15-10) | Cerrado |
| 3 | Subido (actualizado el 20-10) | Subida (17-10) | Cerrado; HU aceptadas por el PO el 20-10 |
| 4 | Subido el 25-10 (`31c3353`), cerrado el 11-11 | Subida (final, 11-11) | Cerrado; HU 10 y 11 aceptadas por el PO el 8-11; HU 9 parcial (sin push real) |
| 5 | Subido (13-11, `c885197`) | Pendiente (borrador del 22-11) | Cerrado con límites; checklist del PO ejecutado el 10 y 12-11, veredicto por firmar; HU 18 sin iniciar |
| 6 | Borrador (actualizado 27-11) | Borrador (27-11); se confirma en la reunión | En curso; FCM integrado a `main` (PR #5, 27-11) y probado en celulares reales por dos integrantes; HU 20, 21 y 22 como proyección |

## Por qué existe esta carpeta

Antes esta evidencia vivía en `Fase 2/Evidencias Proyecto/Evidencias de documentacion/`. Se centralizó aquí, en `Metodologia_Scrum/`, para que toda la evidencia de la metodología (de todos los sprints) quede junta y no mezclada con el código de la aplicación (`Fase 2/Evidencias Proyecto/Evidencias de sistema/`).

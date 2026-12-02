import 'package:flutter/material.dart';

/// Aviso de privacidad (versión 1.1). Copia del documento Documentos/Aviso_de_Privacidad.md:
/// si ese documento cambia, hay que actualizar este texto.
class AvisoPrivacidadScreen extends StatelessWidget {
  const AvisoPrivacidadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context).textTheme;
    final hijos = <Widget>[];
    for (final linea in _aviso) {
      final tipo = linea[0];
      final texto = linea[1];
      switch (tipo) {
        case 't':
          hijos.add(Text(texto, style: tema.headlineSmall));
          hijos.add(const SizedBox(height: 12));
        case 'h':
          hijos.add(const SizedBox(height: 16));
          hijos.add(Text(texto, style: tema.titleMedium));
          hijos.add(const SizedBox(height: 6));
        case 'b':
          hijos.add(
            Padding(
              padding: const EdgeInsets.only(left: 8, bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  '),
                  Expanded(child: Text(texto)),
                ],
              ),
            ),
          );
        default:
          hijos.add(Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(texto),
          ));
      }
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Aviso de privacidad')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: hijos,
      ),
    );
  }
}

const List<List<String>> _aviso = [
  ['t', r'''Aviso de privacidad — Perfil Médico+'''],
  ['p', r'''Versión 1.1 · 2 de diciembre de 2026. Proyecto académico; en las pruebas se usan datos ficticios.'''],
  ['h', r'''1. Quién trata tus datos'''],
  ['p', r'''Perfil Médico+ es un proyecto académico del curso Capstone (PTY4614) de Duoc UC, Sede Plaza Oeste, desarrollado por el Grupo 7 (Capstone_005D).'''],
  ['b', r'''Responsable del tratamiento: el equipo del proyecto Perfil Médico+ (Grupo 7, Capstone_005D).'''],
  ['b', r'''Contacto: Sergio Ocares, Product Owner del proyecto, se.ocares@duocuc.cl.'''],
  ['h', r'''2. Qué datos tratamos'''],
  ['b', r'''Cuenta: nombre, correo y contraseña (almacenada cifrada con hash).'''],
  ['b', r'''Datos de salud (sensibles): alergias, medicamentos, rutinas de cuidado, indicadores (peso, presión, glucosa) y contactos de emergencia. El RUT es opcional.'''],
  ['b', r'''Ubicación y eventos de la pulsera, si la usas (en esta etapa, con un simulador).'''],
  ['b', r'''Consultas al asistente de IA y un resumen de lo que se le envió.'''],
  ['b', r'''Identificador del celular, para entregar las notificaciones.'''],
  ['h', r'''3. Para qué los usamos'''],
  ['p', r'''Solo para recordar medicamentos y rutinas, mostrar el seguimiento de la persona cuidada, avisar a sus cuidadores y dar orientación general con el asistente de IA. No los usamos para publicidad ni los vendemos.'''],
  ['h', r'''4. Consentimiento'''],
  ['p', r'''Para tratar datos de salud se requiere tu consentimiento expreso. Al crear tu cuenta, la app te pide marcar una casilla de aceptación de este aviso; sin marcarla no se puede registrar. En esta versión todavía no se guarda en el servidor la fecha ni la versión aceptadas: es trabajo futuro. Al registrar a una persona dependiente (un niño o una persona mayor), la app te pide confirmar que eres su responsable o que tienes su autorización. Antes de tu primera consulta al asistente de IA, la app te informa qué datos se envían al proveedor. Mientras tanto, el sistema se usa con datos ficticios o con la autorización del titular dada al equipo. Puedes retirar tu consentimiento eliminando el perfil; el borrado de la cuenta completa se atiende por correo (sección 7).'''],
  ['h', r'''5. Con quién se comparten'''],
  ['b', r'''Cuidadores que tú invitas, solo con los permisos que tú les das.'''],
  ['b', r'''Notificaciones push (Google, Firebase Cloud Messaging). El push está activo en esta versión. Cada aviso pasa por los servidores de Google para llegar al celular. Lo que se envía es el identificador del celular, el título del aviso («Recordatorio» o «Actividad sin confirmar») y su texto, que incluye el nombre del medicamento o la actividad, el nombre del perfil y la hora. Es decir, viaja un dato de salud asociado a una persona. Los mismos avisos se ven también dentro de la app.'''],
  ['b', r'''Asistente de IA. En la demostración funciona en modo simulado y no sale ningún dato. Si se activa el modelo real (Claude Haiku 5.5, de Anthropic, empresa de EE. UU.), cada consulta envía un contexto mínimo: nombre de pila, edad, alergias, medicamentos activos, cumplimiento de los últimos 7 días e indicadores. No se envían RUT, correo, teléfonos, contactos de emergencia, ubicación ni datos de la pulsera.'''],
  ['b', r'''No hay otros destinatarios.'''],
  ['h', r'''6. Cuánto tiempo los conservamos'''],
  ['p', r'''Mientras tu cuenta esté activa. Al eliminar un perfil se borran sus datos de salud, rutinas, pulseras y consultas de IA. Las posiciones de la pulsera se conservan 30 días.'''],
  ['h', r'''7. Tus derechos'''],
  ['p', r'''Puedes pedir acceso, rectificación, supresión, oposición, portabilidad o bloqueo de tus datos escribiendo a se.ocares@duocuc.cl. Hoy la edición y el borrado de perfiles se hacen desde la app; la descarga de datos y el borrado de la cuenta completa se atienden por correo.'''],
  ['h', r'''8. Seguridad'''],
  ['p', r'''Contraseñas con hash, sesión con token que vence a las 24 horas, permisos por perfil y claves guardadas fuera del código. Ningún sistema es infalible. Quedan como trabajo futuro: HTTPS en producción (la demostración es local), cifrado de los datos en reposo y registro de auditoría de accesos. Si ocurriera una brecha, te lo informaremos.'''],
  ['h', r'''9. Aviso importante'''],
  ['p', r'''La app no reemplaza a un profesional de la salud. En una urgencia llama al 131 (SAMU) o al *4141 (Salud Responde).'''],
  ['h', r'''10. Marco legal y cambios'''],
  ['p', r'''Rige la Ley 19.628. La Ley 21.719 la reforma y trata los datos de salud como sensibles; la Ley 21.855, publicada en el Diario Oficial el 23 de noviembre de 2026, postergó su entrada en vigencia al 15 de octubre de 2027. Si este aviso cambia, publicaremos una nueva versión. Este aviso no es asesoría legal.'''],
];

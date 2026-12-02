import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app_movil/screens/register_screen.dart';

void main() {
  testWidgets('Registrarme queda desactivado hasta aceptar el aviso de privacidad',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));

    FilledButton boton() =>
        tester.widget<FilledButton>(find.byType(FilledButton));

    expect(boton().onPressed, isNull);

    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    expect(boton().onPressed, isNotNull);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:provider_practica/providers/temas_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('el total cambia al agregar un tema', (tester) async {
    SharedPreferences.setMockInitialValues({});

    // Una pantalla pequeña de prueba conectada a tu Provider.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => TemasProvider(),
        child: MaterialApp(
          home: Consumer<TemasProvider>(
            builder: (_, temas, _) => TextButton(
              onPressed: () => temas.agregar('Pruebas', 'De widget'),
              child: Text('Total: ${temas.total}'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Total: 4'), findsOneWidget);

    await tester.tap(find.byType(TextButton)); // simula el toque
    await tester.pump(); // redibuja

    expect(find.text('Total: 5'), findsOneWidget);
  });
}
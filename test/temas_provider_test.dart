import 'package:flutter_test/flutter_test.dart';
import 'package:provider_practica/providers/temas_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  // Cada prueba empieza con un guardado falso y vacío.
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<TemasProvider> crear() async {
    final provider = TemasProvider();
    await Future<void>.delayed(Duration.zero); // espera la carga
    return provider;
  }

  test('agregar suma un tema y avisa', () async {
    final provider = await crear();
    var avisos = 0;
    provider.addListener(() => avisos++);

    provider.agregar('Pruebas', 'Unitarias');

    expect(provider.total, 5); // había 4
    expect(avisos, 1); // llamó a notifyListeners una vez
  });

  test('completar un tema actualiza el progreso', () async {
    final provider = await crear();

    provider.cambiarCompletado(provider.temas.first, true);

    expect(provider.completados, 1);
    expect(provider.progreso, 0.25); // 1 de 4
  });
}
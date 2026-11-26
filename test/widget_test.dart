import 'package:flutter_test/flutter_test.dart';
import 'package:api_catalogo/models/personagem.dart';
import 'package:api_catalogo/main.dart';

void main() {
  group('Personagem Model Tests', () {
    test('Deve instanciar Personagem a partir do JSON corretamente', () {
      final json = {
        'id': 1,
        'name': 'Goku',
        'ki': '60.000.000',
        'race': 'Saiyan',
        'gender': 'Male',
        'image': 'https://dragonball-api.com/characters/goku_normal.webp',
      };

      final personagem = Personagem.fromJson(json);

      expect(personagem.id, 1);
      expect(personagem.name, 'Goku');
      expect(personagem.ki, '60.000.000');
      expect(personagem.race, 'Saiyan');
      expect(personagem.gender, 'Male');
      expect(personagem.image, 'https://dragonball-api.com/characters/goku_normal.webp');
    });

    test('Deve aplicar fallbacks e normalizacao para campos nulos ou vazios', () {
      final json = <String, dynamic>{
        'id': null,
        'name': '',
        'ki': null,
        'race': '',
        'gender': null,
        'image': null,
      };

      final personagem = Personagem.fromJson(json);

      expect(personagem.id, 0);
      expect(personagem.name, 'Não informado');
      expect(personagem.ki, 'Não informado');
      expect(personagem.race, 'Não informado');
      expect(personagem.gender, 'Não informado');
      expect(personagem.image, '');
    });
  });

  group('App Smoke Test', () {
    testWidgets('Deve inicializar o aplicativo e exibir a AppBar', (WidgetTester tester) async {
      await tester.pumpWidget(const ApiCatalogoApp());

      expect(find.text('ExploraAPI'), findsOneWidget);
    });
  });
}

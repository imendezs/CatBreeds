import 'package:flutter_test/flutter_test.dart';
import 'package:catbreeds/features/breeds/data/models/breed_model.dart';
import '../../../../fixtures/breed_fixtures.dart';

void main() {
  group('BreedModel.fromJson', () {
    test('parses all fields correctly', () {
      final breed = BreedModel.fromJson(breedJson);

      expect(breed.id, 'abys');
      expect(breed.name, 'Abyssinian');
      expect(breed.lifeSpan, '14-17');
      expect(breed.temperament, 'Active, Energetic, Independent');
      expect(breed.origin, 'Egypt');
      expect(breed.countryCode, 'EG');
      expect(breed.description, 'Medium-sized, elegant cat.');
      expect(breed.breedGroup, 'Short-haired');
      expect(breed.history, 'One of the oldest known cat breeds.');
      expect(breed.altNames, 'Aby');
      expect(breed.imageUrl, 'https://cdn2.thecatapi.com/images/KWdLHmOqc.jpg');
    });

    test('parses weight and height metric values', () {
      final breed = BreedModel.fromJson(breedJson);

      expect(breed.weight, '3.6-5.4');
      expect(breed.height, '25-30');
    });

    test('returns null for missing optional fields', () {
      final breed = BreedModel.fromJson(breedJsonNoOptionals);

      expect(breed.bredFor, isNull);
      expect(breed.perfectFor, isNull);
      expect(breed.breedGroup, isNull);
      expect(breed.history, isNull);
      expect(breed.altNames, isNull);
      expect(breed.weight, isNull);
      expect(breed.height, isNull);
      expect(breed.imageUrl, isNull);
    });

    test('uses reference_image_id as image fallback', () {
      final breed = BreedModel.fromJson({
        'id': 'x',
        'name': 'Test',
        'reference_image_id': 'abc123',
      });

      expect(breed.imageUrl, 'https://cdn2.thecatapi.com/images/abc123.jpg');
    });

    test('prefers image.url over reference_image_id', () {
      final breed = BreedModel.fromJson(breedJson);

      expect(
        breed.imageUrl,
        'https://cdn2.thecatapi.com/images/KWdLHmOqc.jpg',
      );
    });

    test('defaults missing string fields to empty string', () {
      final breed = BreedModel.fromJson({'id': 'x', 'name': 'Test'});

      expect(breed.lifeSpan, '');
      expect(breed.temperament, '');
      expect(breed.origin, '');
      expect(breed.countryCode, '');
      expect(breed.description, '');
    });
  });

}

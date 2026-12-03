import 'package:catbreeds/features/breeds/data/models/breed_model.dart';

const breedJson = {
  'id': 'abys',
  'name': 'Abyssinian',
  'life_span': '14-17',
  'temperament': 'Active, Energetic, Independent',
  'origin': 'Egypt',
  'country_code': 'EG',
  'description': 'Medium-sized, elegant cat.',
  'bred_for': null,
  'perfect_for': null,
  'breed_group': 'Short-haired',
  'history': 'One of the oldest known cat breeds.',
  'alt_names': 'Aby',
  'reference_image_id': 'KWdLHmOqc',
  'weight': {'imperial': '8-12', 'metric': '3.6-5.4'},
  'height': {'imperial': '10-12', 'metric': '25-30'},
  'image': {
    'id': 'KWdLHmOqc',
    'url': 'https://cdn2.thecatapi.com/images/KWdLHmOqc.jpg',
    'width': 3114,
    'height': 2609,
  },
};

const breedJsonNoOptionals = {
  'id': 'aege',
  'name': 'Aegean',
  'life_span': '9-12',
  'temperament': 'Affectionate, Social',
  'origin': 'Greece',
  'country_code': 'GR',
  'description': 'Natural breed.',
};

const fakeBreed = BreedModel(
  id: 'abys',
  name: 'Abyssinian',
  lifeSpan: '14-17',
  temperament: 'Active, Energetic, Independent',
  origin: 'Egypt',
  countryCode: 'EG',
  description: 'Medium-sized, elegant cat.',
  breedGroup: 'Short-haired',
  history: 'One of the oldest known cat breeds.',
  altNames: 'Aby',
  weight: '3.6-5.4',
  height: '25-30',
  imageUrl: 'https://cdn2.thecatapi.com/images/KWdLHmOqc.jpg',
);

const fakeBreed2 = BreedModel(
  id: 'aege',
  name: 'Aegean',
  lifeSpan: '9-12',
  temperament: 'Affectionate, Social',
  origin: 'Greece',
  countryCode: 'GR',
  description: 'Natural breed.',
);

const fakeBreeds = [fakeBreed, fakeBreed2];

class BreedModel {
  final String id;
  final String name;
  final String lifeSpan;
  final String temperament;
  final String origin;
  final String countryCode;
  final String description;
  final String? bredFor;
  final String? perfectFor;
  final String? breedGroup;
  final String? history;
  final String? altNames;
  final String? weight;
  final String? height;
  final String? imageUrl;

  const BreedModel({
    required this.id,
    required this.name,
    required this.lifeSpan,
    required this.temperament,
    required this.origin,
    required this.countryCode,
    required this.description,
    this.bredFor,
    this.perfectFor,
    this.breedGroup,
    this.history,
    this.altNames,
    this.weight,
    this.height,
    this.imageUrl,
  });

  factory BreedModel.fromJson(Map<String, dynamic> json) {
    return BreedModel(
      id: json['id'] as String,
      name: json['name'] as String,
      lifeSpan: json['life_span'] as String? ?? '',
      temperament: json['temperament'] as String? ?? '',
      origin: json['origin'] as String? ?? '',
      countryCode: json['country_code'] as String? ?? '',
      description: json['description'] as String? ?? '',
      bredFor: json['bred_for'] as String?,
      perfectFor: json['perfect_for'] as String?,
      breedGroup: json['breed_group'] as String?,
      history: json['history'] as String?,
      altNames: json['alt_names'] as String?,
      weight: (json['weight'] as Map<String, dynamic>?)?['metric'] as String?,
      height: (json['height'] as Map<String, dynamic>?)?['metric'] as String?,
      imageUrl: (json['image'] as Map<String, dynamic>?)?['url'] as String? ??
          _referenceImageUrl(json['reference_image_id'] as String?),
    );
  }
}

String? _referenceImageUrl(String? id) =>
    id == null ? null : 'https://cdn2.thecatapi.com/images/$id.jpg';

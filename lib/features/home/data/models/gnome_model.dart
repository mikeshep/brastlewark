import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';

class GnomeModel extends GnomeEntity {
  const GnomeModel({
    required int id,
    required String name,
    required String thumbnail,
    required int age,
    required double weight,
    required double height,
    required String hairColor,
    required List<String> professions,
    required List<String> friends,
  }) : super(
    id: id,
    name: name,
    thumbnail: thumbnail,
    age: age,
    weight: weight,
    height: height,
    hairColor: hairColor,
    professions: professions,
    friends: friends,
  );

  factory GnomeModel.fromJson(Map<String, dynamic> json) {
    return GnomeModel(
      id: json['id'] as int,
      name: json['name'] as String,
      thumbnail: json['thumbnail'] as String,
      age: json['age'] as int,
      weight: (json['weight'] as num).toDouble(),
      height: (json['height'] as num).toDouble(),
      hairColor: json['hair_color'] as String? ?? 'Unknown',
      professions: List<String>.from(json['professions'] ?? []),
      friends: List<String>.from(json['friends'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'thumbnail': thumbnail,
      'age': age,
      'weight': weight,
      'height': height,
      'hair_color': hairColor,
      'professions': professions,
      'friends': friends,
    };
  }

  GnomeEntity toEntity() {
    return GnomeEntity(
      id: id,
      name: name,
      thumbnail: thumbnail,
      age: age,
      weight: weight,
      height: height,
      hairColor: hairColor,
      professions: professions,
      friends: friends,
    );
  }
}

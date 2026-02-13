// Model - Maps JSON to entity

import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';

class GnomeModel extends GnomeEntity {
  const GnomeModel({
    required super.id,
    required super.name,
    required super.thumbnail,
    required super.age,
    required super.weight,
    required super.height,
    required super.hairColor,
    required super.professions,
    required super.friends,
  });

  /// Factory constructor to create model from JSON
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

  /// Convert model to JSON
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
}

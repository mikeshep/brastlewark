import 'package:equatable/equatable.dart';

class GnomeEntity extends Equatable {
  final int id;
  final String name;
  final String thumbnail;
  final int age;
  final double weight;
  final double height;
  final String hairColor;
  final List<String> professions;
  final List<String> friends;

  const GnomeEntity({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.age,
    required this.weight,
    required this.height,
    required this.hairColor,
    required this.professions,
    required this.friends,
  });

  @override
  String toString() =>
      'GnomeEntity(id: $id, name: $name, age: $age, professions: $professions)';

  @override
  List<Object?> get props => [
    id,
    name,
    thumbnail,
    age,
    weight,
    height,
    hairColor,
    professions,
    friends,
  ];
}

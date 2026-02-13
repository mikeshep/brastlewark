import '../entities/gnome_entity.dart';

abstract class GnomeRepository {
  Future<List<GnomeEntity>> getGnomes();
}

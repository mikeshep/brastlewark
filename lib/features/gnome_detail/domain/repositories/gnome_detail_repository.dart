import '../entities/gnome_detail_entity.dart';

abstract class GnomeDetailRepository {
  Future<List<GnomeDetailEntity>> getGnomeDetails();
  Future<GnomeDetailEntity> getGnomeDetail(String id);
}

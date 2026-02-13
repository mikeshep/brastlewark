import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/gnome_detail_entity.dart';
import '../../domain/repositories/gnome_detail_repository.dart';
import '../datasources/gnome_detail_remote_data_source.dart';

part 'gnome_detail_repository_impl.g.dart';

@riverpod
GnomeDetailRepository gnomeDetailRepository(Ref ref) {
  final remoteDataSource = ref.watch(gnomeDetailRemoteDataSourceProvider);
  return GnomeDetailRepositoryImpl(remoteDataSource);
}

class GnomeDetailRepositoryImpl implements GnomeDetailRepository {
  final GnomeDetailRemoteDataSource _remoteDataSource;

  GnomeDetailRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<GnomeDetailEntity>> getGnomeDetails() async {
    final models = await _remoteDataSource.fetchGnomeDetails();
    return models.map((e) => e.toEntity()).toList();
  }

  @override
  Future<GnomeDetailEntity> getGnomeDetail(String id) async {
    final model = await _remoteDataSource.fetchGnomeDetail(id);
    return model.toEntity();
  }
}

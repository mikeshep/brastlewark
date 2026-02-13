import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/settings_entity.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_remote_data_source.dart';

part 'settings_repository_impl.g.dart';

@riverpod
SettingsRepository settingsRepository(Ref ref) {
  final remoteDataSource = ref.watch(settingsRemoteDataSourceProvider);
  return SettingsRepositoryImpl(remoteDataSource);
}

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsRemoteDataSource _remoteDataSource;

  SettingsRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<SettingsEntity>> getSettingss() async {
    final models = await _remoteDataSource.fetchSettingss();
    return models.map((e) => e.toEntity()).toList();
  }

  @override
  Future<SettingsEntity> getSettings(String id) async {
    final model = await _remoteDataSource.fetchSettings(id);
    return model.toEntity();
  }
}

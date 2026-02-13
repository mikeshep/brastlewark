import '../entities/settings_entity.dart';

abstract class SettingsRepository {
  Future<List<SettingsEntity>> getSettingss();
  Future<SettingsEntity> getSettings(String id);
}

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../entities/settings_entity.dart';
import '../repositories/settings_repository.dart';
import '../../data/repositories/settings_repository_impl.dart';

part 'get_settingss_usecase.g.dart';

@riverpod
Future<List<SettingsEntity>> getSettingss(Ref ref) {
  return ref.watch(settingsRepositoryProvider).getSettingss();
}

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:dio/dio.dart';
import '../../../../core/providers/network_providers.dart';
import '../models/settings_model.dart';

part 'settings_remote_data_source.g.dart';

abstract class SettingsRemoteDataSource {
  Future<List<SettingsModel>> fetchSettingss();
  Future<SettingsModel> fetchSettings(String id);
}

@riverpod
SettingsRemoteDataSource settingsRemoteDataSource(Ref ref) {
  final dio = ref.watch(dioProvider);
  return SettingsRemoteDataSourceImpl(dio);
}

class SettingsRemoteDataSourceImpl implements SettingsRemoteDataSource {
  final Dio _dio;
  
  SettingsRemoteDataSourceImpl(this._dio);

  @override
  Future<List<SettingsModel>> fetchSettingss() async {
    // final response = await _dio.get('/settingss');
    // return (response.data as List).map((e) => SettingsModel.fromJson(e)).toList();
    await Future.delayed(const Duration(seconds: 1));
    return [
      const SettingsModel(id: '1', name: 'Item 1'),
      const SettingsModel(id: '2', name: 'Item 2'),
    ];
  }

  @override
  Future<SettingsModel> fetchSettings(String id) async {
    await Future.delayed(const Duration(seconds: 1));
    return SettingsModel(id: id, name: 'Item ');
  }
}

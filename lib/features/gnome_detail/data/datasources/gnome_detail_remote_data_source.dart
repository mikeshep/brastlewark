import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:dio/dio.dart';
import '../../../../core/providers/network_providers.dart';
import '../models/gnome_detail_model.dart';

part 'gnome_detail_remote_data_source.g.dart';

abstract class GnomeDetailRemoteDataSource {
  Future<List<GnomeDetailModel>> fetchGnomeDetails();
  Future<GnomeDetailModel> fetchGnomeDetail(String id);
}

@riverpod
GnomeDetailRemoteDataSource gnomeDetailRemoteDataSource(Ref ref) {
  final dio = ref.watch(dioProvider);
  return GnomeDetailRemoteDataSourceImpl(dio);
}

class GnomeDetailRemoteDataSourceImpl implements GnomeDetailRemoteDataSource {
  final Dio _dio;
  
  GnomeDetailRemoteDataSourceImpl(this._dio);

  @override
  Future<List<GnomeDetailModel>> fetchGnomeDetails() async {
    // final response = await _dio.get('/gnome_details');
    // return (response.data as List).map((e) => GnomeDetailModel.fromJson(e)).toList();
    await Future.delayed(const Duration(seconds: 1));
    return [
      const GnomeDetailModel(id: '1', name: 'Item 1'),
      const GnomeDetailModel(id: '2', name: 'Item 2'),
    ];
  }

  @override
  Future<GnomeDetailModel> fetchGnomeDetail(String id) async {
    await Future.delayed(const Duration(seconds: 1));
    return GnomeDetailModel(id: id, name: 'Item ');
  }
}

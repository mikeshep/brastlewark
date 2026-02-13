import 'dart:convert';
import 'package:brastlewark/core/error/failures.dart';
import 'package:brastlewark/core/network/api_client.dart';
import 'package:brastlewark/features/home/data/models/gnome_model.dart';
import 'package:fpdart/fpdart.dart';

abstract class GnomeRemoteDataSource {
  Future<Either<Failure, List<GnomeModel>>> getGnomes();
}

class GnomeRemoteDataSourceImpl implements GnomeRemoteDataSource {
  final ApiClient _apiClient;

  static const String _baseUrl =
      '/rrafols/mobile_test/master/data.json';

  GnomeRemoteDataSourceImpl(this._apiClient);

  @override
  Future<Either<Failure, List<GnomeModel>>> getGnomes() async {
    final response = await _apiClient.get(_baseUrl);

    return response.flatMap((rawData) {
      try {
        final Map<String, dynamic> jsonMap = rawData is String
            ? jsonDecode(rawData)
            : rawData as Map<String, dynamic>;

        final List<dynamic> brastlewark = jsonMap['Brastlewark'] ?? [];

        final gnomos = brastlewark
            .map((e) => GnomeModel.fromJson(e as Map<String, dynamic>))
            .toList();

        return Right(gnomos);
      } catch (e) {
        return Left(ServerFailure(message: 'Error parsing gnomes: $e'));
      }
    });
  }
}

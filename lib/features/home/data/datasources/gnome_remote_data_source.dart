// Data Source - Remote API calls

import 'dart:convert';
import 'package:brastlewark/core/error/failures.dart';
import 'package:brastlewark/core/network/api_client.dart';
import 'package:brastlewark/features/home/data/models/gnome_model.dart';
import 'package:fpdart/fpdart.dart';

abstract class GnomeRemoteDataSource {
  /// Fetch all gnomes from remote API
  Future<List<GnomeModel>> getGnomes();
}

class GnomeRemoteDataSourceImpl implements GnomeRemoteDataSource {
  final ApiClient _apiClient;

  static const String _baseUrl =
      '/rrafols/mobile_test/master/data.json';

  GnomeRemoteDataSourceImpl(this._apiClient);

  @override
  Future<List<GnomeModel>> getGnomes() async {
    final rawData = (await _apiClient.get(_baseUrl)).getOrThrow();

    final Map<String, dynamic> jsonMap = rawData is String
        ? jsonDecode(rawData)
        : rawData as Map<String, dynamic>;

    final List<dynamic> brastlewark = jsonMap['Brastlewark']
        ?? (throw const FormatException('Campo Brastlewark faltante'));

    return brastlewark
        .map((e) => GnomeModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}

extension EitherX<L extends Failure, R> on Either<L, R> {
  R getOrThrow() {
    return fold(
      (l) => throw l,
      (r) => r,
    );
  }
}
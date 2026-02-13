// Repository Implementation - Bridges domain and data layers

import 'package:brastlewark/features/home/data/datasources/gnome_remote_data_source.dart';
import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:brastlewark/features/home/domain/repositories/gnome_repository.dart';

class GnomeRepositoryImpl implements GnomeRepository {
  final GnomeRemoteDataSource _remoteDataSource;

  GnomeRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<GnomeEntity>> getGnomes() async {
    return await _remoteDataSource.getGnomes();
  }
}

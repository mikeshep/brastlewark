import 'package:brastlewark/core/error/failures.dart';
import 'package:brastlewark/features/home/data/datasources/gnome_remote_data_source.dart';
import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:brastlewark/features/home/domain/repositories/gnome_repository.dart';
import 'package:fpdart/fpdart.dart';

class GnomeRepositoryImpl implements GnomeRepository {
  final GnomeRemoteDataSource _remoteDataSource;

  GnomeRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<GnomeEntity>>> getGnomes() async {
    final result = await _remoteDataSource.getGnomes();
    return result.map(
      (models) => models.map((m) => m.toEntity()).toList(),
    );
  }
}

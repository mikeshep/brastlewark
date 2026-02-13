import 'package:brastlewark/core/error/failures.dart';
import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:brastlewark/features/home/domain/repositories/gnome_repository.dart';
import 'package:fpdart/fpdart.dart';

class GetGnomesUseCase {
  final GnomeRepository _repository;

  GetGnomesUseCase(this._repository);

  Future<Either<Failure, List<GnomeEntity>>> call() {
    return _repository.getGnomes();
  }
}

import 'package:brastlewark/core/error/failures.dart';
import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:fpdart/fpdart.dart';

abstract class GnomeRepository {
  Future<Either<Failure, List<GnomeEntity>>> getGnomes();
}

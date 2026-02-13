import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:brastlewark/features/home/domain/repositories/gnome_repository.dart';

class GetGnomesUseCase {
  final GnomeRepository _repository;

  GetGnomesUseCase(this._repository);

  /// Fetch all gnomes
  Future<List<GnomeEntity>> call() async {
    return await _repository.getGnomes();
  }
}
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../entities/gnome_detail_entity.dart';
import '../repositories/gnome_detail_repository.dart';
import '../../data/repositories/gnome_detail_repository_impl.dart';

part 'get_gnome_details_usecase.g.dart';

@riverpod
Future<List<GnomeDetailEntity>> getGnomeDetails(Ref ref) {
  return ref.watch(gnomeDetailRepositoryProvider).getGnomeDetails();
}

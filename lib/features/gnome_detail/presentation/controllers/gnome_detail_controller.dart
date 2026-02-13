import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/gnome_detail_entity.dart';
import '../../domain/usecases/get_gnome_details_usecase.dart';

part 'gnome_detail_controller.g.dart';

@riverpod
class GnomeDetailController extends _$GnomeDetailController {
  @override
  FutureOr<List<GnomeDetailEntity>> build() {
    return ref.watch(getGnomeDetailsProvider.future);
  }
  
  Future<void> refresh() async {
     state = const AsyncValue.loading();
     state = await AsyncValue.guard(() => ref.refresh(getGnomeDetailsProvider.future));
  }
}

import 'package:brastlewark/features/home/providers/gnomes_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/gnome_entity.dart';

part 'gnome_controller.g.dart';

@riverpod
class GnomesController extends _$GnomesController {
  int _requestId = 0;

  @override
  FutureOr<List<GnomeEntity>> build() async {
    return _load();
  }

  Future<void> refresh() async {
    if (!ref.mounted) return;

    state = const AsyncValue.loading();
    final result = await _guardedLoad();
    if (result != null) {
      state = result;
    }
  }

  Future<void> retry() => refresh();

  Future<List<GnomeEntity>> _load() async {
    final useCase = ref.read(getGnomesUseCaseProvider);
    final result = await useCase();
    return result.fold(
      (failure) => throw failure,
      (gnomos) => gnomos,
    );
  }

  Future<AsyncValue<List<GnomeEntity>>?> _guardedLoad() async {
    final currentRequest = ++_requestId;

    final result = await AsyncValue.guard(() => _load());

    if (!ref.mounted) return null;
    if (currentRequest != _requestId) return null;

    return result;
  }
}

import 'package:brastlewark/features/home/providers/gnomes_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/gnome_entity.dart';

part 'gnome_controller.g.dart';

// ─────────────────────────────────────────
// GNOMES CONTROLLER - AsyncNotifier
// ─────────────────────────────────────────

/// Controller responsible for managing gnome data fetching
/// Implements the flow: UI → Controller → UseCase → Repository → DataSource → API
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

  Future<void> retry() async {
    if (!ref.mounted) return;

    state = const AsyncValue.loading();
    final result = await _guardedLoad();
    if (result != null) {
      state = result;
    }
  }

  Future<List<GnomeEntity>> _load() async {
    // Primary load method
    final getGnomesUseCase = ref.read(getGnomesUseCaseProvider);
    return await getGnomesUseCase();
  }

  Future<AsyncValue<List<GnomeEntity>>?> _guardedLoad() async {
    final currentRequest = ++_requestId;

    // debug: track guarded load lifecycle
    // ignore: avoid_print
    print('GnomesController: _guardedLoad start req=$currentRequest');
    final result = await AsyncValue.guard(() async {
      // ignore: avoid_print
      print('GnomesController: _guardedLoad executing use case req=$currentRequest');
      final getGnomesUseCase = ref.read(getGnomesUseCaseProvider);
      return await getGnomesUseCase();
    });
    // ignore: avoid_print
    print('GnomesController: _guardedLoad end req=$currentRequest result=${result.hasValue ? 'value' : result.hasError ? 'error' : 'other'}');

    if (!ref.mounted) return null;

    if (currentRequest != _requestId) return null;

    return result;
  }
}

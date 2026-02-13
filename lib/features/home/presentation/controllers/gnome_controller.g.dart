// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gnome_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GnomesController)
const gnomesControllerProvider = GnomesControllerProvider._();

final class GnomesControllerProvider
    extends $AsyncNotifierProvider<GnomesController, List<GnomeEntity>> {
  const GnomesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gnomesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gnomesControllerHash();

  @$internal
  @override
  GnomesController create() => GnomesController();
}

String _$gnomesControllerHash() => r'0f798edba58058c09a385bd7487fc1bfaa67249c';

abstract class _$GnomesController extends $AsyncNotifier<List<GnomeEntity>> {
  FutureOr<List<GnomeEntity>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<GnomeEntity>>, List<GnomeEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<GnomeEntity>>, List<GnomeEntity>>,
              AsyncValue<List<GnomeEntity>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

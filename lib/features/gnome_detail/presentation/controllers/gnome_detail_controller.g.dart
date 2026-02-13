// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gnome_detail_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GnomeDetailController)
const gnomeDetailControllerProvider = GnomeDetailControllerProvider._();

final class GnomeDetailControllerProvider
    extends
        $AsyncNotifierProvider<GnomeDetailController, List<GnomeDetailEntity>> {
  const GnomeDetailControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gnomeDetailControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gnomeDetailControllerHash();

  @$internal
  @override
  GnomeDetailController create() => GnomeDetailController();
}

String _$gnomeDetailControllerHash() =>
    r'4d37a9f2227ce3acc091d8ce61703f8a3fa596eb';

abstract class _$GnomeDetailController
    extends $AsyncNotifier<List<GnomeDetailEntity>> {
  FutureOr<List<GnomeDetailEntity>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<GnomeDetailEntity>>,
              List<GnomeDetailEntity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<GnomeDetailEntity>>,
                List<GnomeDetailEntity>
              >,
              AsyncValue<List<GnomeDetailEntity>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

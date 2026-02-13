// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gnome_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Controller responsible for managing gnome data fetching
/// Implements the flow: UI → Controller → UseCase → Repository → DataSource → API

@ProviderFor(GnomesController)
const gnomesControllerProvider = GnomesControllerProvider._();

/// Controller responsible for managing gnome data fetching
/// Implements the flow: UI → Controller → UseCase → Repository → DataSource → API
final class GnomesControllerProvider
    extends $AsyncNotifierProvider<GnomesController, List<GnomeEntity>> {
  /// Controller responsible for managing gnome data fetching
  /// Implements the flow: UI → Controller → UseCase → Repository → DataSource → API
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

String _$gnomesControllerHash() => r'652ee7a3f3ce695d521615b3a6e9ec5e76faa002';

/// Controller responsible for managing gnome data fetching
/// Implements the flow: UI → Controller → UseCase → Repository → DataSource → API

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

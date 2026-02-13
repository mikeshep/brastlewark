// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gnome_detail_repository_impl.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(gnomeDetailRepository)
const gnomeDetailRepositoryProvider = GnomeDetailRepositoryProvider._();

final class GnomeDetailRepositoryProvider
    extends
        $FunctionalProvider<
          GnomeDetailRepository,
          GnomeDetailRepository,
          GnomeDetailRepository
        >
    with $Provider<GnomeDetailRepository> {
  const GnomeDetailRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gnomeDetailRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gnomeDetailRepositoryHash();

  @$internal
  @override
  $ProviderElement<GnomeDetailRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GnomeDetailRepository create(Ref ref) {
    return gnomeDetailRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GnomeDetailRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GnomeDetailRepository>(value),
    );
  }
}

String _$gnomeDetailRepositoryHash() =>
    r'e31ad3e86f40b63c9053de4540938844909098f1';

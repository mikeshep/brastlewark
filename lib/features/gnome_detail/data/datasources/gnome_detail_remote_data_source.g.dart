// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gnome_detail_remote_data_source.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(gnomeDetailRemoteDataSource)
const gnomeDetailRemoteDataSourceProvider =
    GnomeDetailRemoteDataSourceProvider._();

final class GnomeDetailRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          GnomeDetailRemoteDataSource,
          GnomeDetailRemoteDataSource,
          GnomeDetailRemoteDataSource
        >
    with $Provider<GnomeDetailRemoteDataSource> {
  const GnomeDetailRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gnomeDetailRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gnomeDetailRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<GnomeDetailRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GnomeDetailRemoteDataSource create(Ref ref) {
    return gnomeDetailRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GnomeDetailRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GnomeDetailRemoteDataSource>(value),
    );
  }
}

String _$gnomeDetailRemoteDataSourceHash() =>
    r'2ded465b181f4dc985dddb789d7473ce054e22fc';

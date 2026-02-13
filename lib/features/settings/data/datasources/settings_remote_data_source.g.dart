// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_remote_data_source.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(settingsRemoteDataSource)
const settingsRemoteDataSourceProvider = SettingsRemoteDataSourceProvider._();

final class SettingsRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          SettingsRemoteDataSource,
          SettingsRemoteDataSource,
          SettingsRemoteDataSource
        >
    with $Provider<SettingsRemoteDataSource> {
  const SettingsRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settingsRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settingsRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<SettingsRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SettingsRemoteDataSource create(Ref ref) {
    return settingsRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SettingsRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SettingsRemoteDataSource>(value),
    );
  }
}

String _$settingsRemoteDataSourceHash() =>
    r'd25f80a98797cc5e347f71c7aae4155bb142b8cf';

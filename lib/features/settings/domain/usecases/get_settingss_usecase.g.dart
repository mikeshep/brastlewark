// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_settingss_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getSettingss)
const getSettingssProvider = GetSettingssProvider._();

final class GetSettingssProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SettingsEntity>>,
          List<SettingsEntity>,
          FutureOr<List<SettingsEntity>>
        >
    with
        $FutureModifier<List<SettingsEntity>>,
        $FutureProvider<List<SettingsEntity>> {
  const GetSettingssProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getSettingssProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getSettingssHash();

  @$internal
  @override
  $FutureProviderElement<List<SettingsEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<SettingsEntity>> create(Ref ref) {
    return getSettingss(ref);
  }
}

String _$getSettingssHash() => r'a58a162f71e2fc165f1b2259530cd0fe8fa53f6b';

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_gnome_details_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getGnomeDetails)
const getGnomeDetailsProvider = GetGnomeDetailsProvider._();

final class GetGnomeDetailsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<GnomeDetailEntity>>,
          List<GnomeDetailEntity>,
          FutureOr<List<GnomeDetailEntity>>
        >
    with
        $FutureModifier<List<GnomeDetailEntity>>,
        $FutureProvider<List<GnomeDetailEntity>> {
  const GetGnomeDetailsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getGnomeDetailsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getGnomeDetailsHash();

  @$internal
  @override
  $FutureProviderElement<List<GnomeDetailEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<GnomeDetailEntity>> create(Ref ref) {
    return getGnomeDetails(ref);
  }
}

String _$getGnomeDetailsHash() => r'03cd1761321631d21769e27e1e0d28f111054599';

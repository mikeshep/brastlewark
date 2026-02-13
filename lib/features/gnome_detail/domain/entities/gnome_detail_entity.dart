import 'package:freezed_annotation/freezed_annotation.dart';

part 'gnome_detail_entity.freezed.dart';

@freezed
abstract class GnomeDetailEntity with _$GnomeDetailEntity {
  const factory GnomeDetailEntity({
    required String id,
    required String name,
  }) = _GnomeDetailEntity;
}

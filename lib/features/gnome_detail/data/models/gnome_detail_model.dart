import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/gnome_detail_entity.dart';

part 'gnome_detail_model.freezed.dart';
part 'gnome_detail_model.g.dart';

@freezed
abstract class GnomeDetailModel with _$GnomeDetailModel {
  const GnomeDetailModel._();

  const factory GnomeDetailModel({
    required String id,
    required String name,
  }) = _GnomeDetailModel;

  factory GnomeDetailModel.fromJson(Map<String, dynamic> json) => 
      _$GnomeDetailModelFromJson(json);

  GnomeDetailEntity toEntity() => GnomeDetailEntity(id: id, name: name);
}

import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/settings_entity.dart';

part 'settings_model.freezed.dart';
part 'settings_model.g.dart';

@freezed
abstract class SettingsModel with _$SettingsModel {
  const SettingsModel._();

  const factory SettingsModel({
    required String id,
    required String name,
  }) = _SettingsModel;

  factory SettingsModel.fromJson(Map<String, dynamic> json) => 
      _$SettingsModelFromJson(json);

  SettingsEntity toEntity() => SettingsEntity(id: id, name: name);
}

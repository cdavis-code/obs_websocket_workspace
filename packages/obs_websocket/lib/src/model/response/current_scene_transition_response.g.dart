// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_scene_transition_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentSceneTransitionResponse _$CurrentSceneTransitionResponseFromJson(
  Map<String, dynamic> json,
) => CurrentSceneTransitionResponse(
  transitionName: json['transitionName'] as String,
  transitionUuid: json['transitionUuid'] as String,
  transitionKind: json['transitionKind'] as String,
  transitionFixed: json['transitionFixed'] as bool,
  transitionDuration: (json['transitionDuration'] as num?)?.toInt(),
  transitionConfigurable: json['transitionConfigurable'] as bool,
  transitionSettings: json['transitionSettings'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$CurrentSceneTransitionResponseToJson(
  CurrentSceneTransitionResponse instance,
) => <String, dynamic>{
  'transitionName': instance.transitionName,
  'transitionUuid': instance.transitionUuid,
  'transitionKind': instance.transitionKind,
  'transitionFixed': instance.transitionFixed,
  'transitionDuration': instance.transitionDuration,
  'transitionConfigurable': instance.transitionConfigurable,
  'transitionSettings': instance.transitionSettings,
};

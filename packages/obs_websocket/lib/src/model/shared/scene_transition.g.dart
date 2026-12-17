// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scene_transition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SceneTransition _$SceneTransitionFromJson(Map<String, dynamic> json) =>
    SceneTransition(
      transitionName: json['transitionName'] as String,
      transitionUuid: json['transitionUuid'] as String,
      transitionKind: json['transitionKind'] as String,
      transitionFixed: json['transitionFixed'] as bool,
      transitionConfigurable: json['transitionConfigurable'] as bool,
    );

Map<String, dynamic> _$SceneTransitionToJson(SceneTransition instance) =>
    <String, dynamic>{
      'transitionName': instance.transitionName,
      'transitionUuid': instance.transitionUuid,
      'transitionKind': instance.transitionKind,
      'transitionFixed': instance.transitionFixed,
      'transitionConfigurable': instance.transitionConfigurable,
    };

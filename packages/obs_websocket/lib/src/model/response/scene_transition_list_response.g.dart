// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scene_transition_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SceneTransitionListResponse _$SceneTransitionListResponseFromJson(
  Map<String, dynamic> json,
) => SceneTransitionListResponse(
  currentSceneTransitionName: json['currentSceneTransitionName'] as String?,
  currentSceneTransitionUuid: json['currentSceneTransitionUuid'] as String?,
  currentSceneTransitionKind: json['currentSceneTransitionKind'] as String?,
  transitions: (json['transitions'] as List<dynamic>)
      .map((e) => SceneTransition.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SceneTransitionListResponseToJson(
  SceneTransitionListResponse instance,
) => <String, dynamic>{
  'currentSceneTransitionName': instance.currentSceneTransitionName,
  'currentSceneTransitionUuid': instance.currentSceneTransitionUuid,
  'currentSceneTransitionKind': instance.currentSceneTransitionKind,
  'transitions': instance.transitions,
};

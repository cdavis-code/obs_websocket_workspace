import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:obs_websocket/src/model/shared/scene_transition.dart';

part 'scene_transition_list_response.g.dart';

/// Response for GetSceneTransitionList request
@JsonSerializable()
class SceneTransitionListResponse {
  /// Name of the current scene transition. Can be null
  final String? currentSceneTransitionName;

  /// UUID of the current scene transition. Can be null
  final String? currentSceneTransitionUuid;

  /// Kind of the current scene transition. Can be null
  final String? currentSceneTransitionKind;

  /// Array of transitions
  final List<SceneTransition> transitions;

  SceneTransitionListResponse({
    this.currentSceneTransitionName,
    this.currentSceneTransitionUuid,
    this.currentSceneTransitionKind,
    required this.transitions,
  });

  factory SceneTransitionListResponse.fromJson(Map<String, dynamic> json) =>
      _$SceneTransitionListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SceneTransitionListResponseToJson(this);

  @override
  String toString() => json.encode(toJson());
}

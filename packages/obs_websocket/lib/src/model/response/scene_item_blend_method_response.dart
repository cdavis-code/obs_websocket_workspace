import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'scene_item_blend_method_response.g.dart';

/// Response for GetSceneItemBlendMethod request
@JsonSerializable()
class SceneItemBlendMethodResponse {
  /// Current blend method of the scene item
  final String sceneItemBlendMethod;

  SceneItemBlendMethodResponse({required this.sceneItemBlendMethod});

  factory SceneItemBlendMethodResponse.fromJson(Map<String, dynamic> json) =>
      _$SceneItemBlendMethodResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SceneItemBlendMethodResponseToJson(this);

  @override
  String toString() => json.encode(toJson());
}

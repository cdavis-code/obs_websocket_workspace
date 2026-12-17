import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'scene_transition.g.dart';

/// A scene transition as returned in the `transitions` array of
/// GetSceneTransitionList.
@JsonSerializable()
class SceneTransition {
  /// Name of the transition
  final String transitionName;

  /// UUID of the transition
  final String transitionUuid;

  /// Kind of the transition
  final String transitionKind;

  /// Whether the transition uses a fixed (unconfigurable) duration
  final bool transitionFixed;

  /// Whether the transition supports being configured
  final bool transitionConfigurable;

  SceneTransition({
    required this.transitionName,
    required this.transitionUuid,
    required this.transitionKind,
    required this.transitionFixed,
    required this.transitionConfigurable,
  });

  factory SceneTransition.fromJson(Map<String, dynamic> json) =>
      _$SceneTransitionFromJson(json);

  Map<String, dynamic> toJson() => _$SceneTransitionToJson(this);

  @override
  String toString() => json.encode(toJson());
}

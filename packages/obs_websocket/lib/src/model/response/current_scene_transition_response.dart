import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'current_scene_transition_response.g.dart';

/// Response for GetCurrentSceneTransition request
@JsonSerializable()
class CurrentSceneTransitionResponse {
  /// Name of the transition
  final String transitionName;

  /// UUID of the transition
  final String transitionUuid;

  /// Kind of the transition
  final String transitionKind;

  /// Whether the transition uses a fixed (unconfigurable) duration
  final bool transitionFixed;

  /// Configured transition duration in milliseconds. `null` if transition is
  /// fixed
  final int? transitionDuration;

  /// Whether the transition supports being configured
  final bool transitionConfigurable;

  /// Object of settings for the transition. `null` if transition is not
  /// configurable
  final Map<String, dynamic>? transitionSettings;

  CurrentSceneTransitionResponse({
    required this.transitionName,
    required this.transitionUuid,
    required this.transitionKind,
    required this.transitionFixed,
    this.transitionDuration,
    required this.transitionConfigurable,
    this.transitionSettings,
  });

  factory CurrentSceneTransitionResponse.fromJson(Map<String, dynamic> json) =>
      _$CurrentSceneTransitionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CurrentSceneTransitionResponseToJson(this);

  @override
  String toString() => json.encode(toJson());
}

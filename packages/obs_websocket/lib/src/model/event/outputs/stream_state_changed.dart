import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:obs_websocket/src/enum/obs_output_state.dart';

import '../base_event.dart';

part 'stream_state_changed.g.dart';

/// The state of the stream output has changed.
@JsonSerializable()
class StreamStateChanged implements BaseEvent {
  /// Whether the output is active
  final bool outputActive;

  /// The specific state of the output
  @JsonKey(unknownEnumValue: ObsOutputState.unknown)
  final ObsOutputState outputState;

  /// Creates an event for when the stream state changes.
  StreamStateChanged({required this.outputActive, required this.outputState});

  /// Creates an event from a JSON map.
  factory StreamStateChanged.fromJson(Map<String, dynamic> json) =>
      _$StreamStateChangedFromJson(json);

  /// Converts the event to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$StreamStateChangedToJson(this);

  @override
  String toString() => json.encode(toJson());
}

import 'package:json_annotation/json_annotation.dart';

/// State of an OBS output (stream, record, replay buffer, virtual cam).
@JsonEnum()
enum ObsOutputState {
  @JsonValue('OBS_WEBSOCKET_OUTPUT_UNKNOWN')
  unknown('OBS_WEBSOCKET_OUTPUT_UNKNOWN'),
  @JsonValue('OBS_WEBSOCKET_OUTPUT_STARTING')
  starting('OBS_WEBSOCKET_OUTPUT_STARTING'),
  @JsonValue('OBS_WEBSOCKET_OUTPUT_STARTED')
  started('OBS_WEBSOCKET_OUTPUT_STARTED'),
  @JsonValue('OBS_WEBSOCKET_OUTPUT_STOPPING')
  stopping('OBS_WEBSOCKET_OUTPUT_STOPPING'),
  @JsonValue('OBS_WEBSOCKET_OUTPUT_STOPPED')
  stopped('OBS_WEBSOCKET_OUTPUT_STOPPED'),
  @JsonValue('OBS_WEBSOCKET_OUTPUT_RECONNECTING')
  reconnecting('OBS_WEBSOCKET_OUTPUT_RECONNECTING'),
  @JsonValue('OBS_WEBSOCKET_OUTPUT_RECONNECTED')
  reconnected('OBS_WEBSOCKET_OUTPUT_RECONNECTED'),
  @JsonValue('OBS_WEBSOCKET_OUTPUT_PAUSED')
  paused('OBS_WEBSOCKET_OUTPUT_PAUSED'),
  @JsonValue('OBS_WEBSOCKET_OUTPUT_RESUMED')
  resumed('OBS_WEBSOCKET_OUTPUT_RESUMED');

  const ObsOutputState(this.code);

  final String code;

  /// Returns the enum value from its string code
  static ObsOutputState fromCode(String code) {
    return ObsOutputState.values.firstWhere(
      (state) => state.code == code,
      orElse: () => ObsOutputState.unknown,
    );
  }

  @override
  String toString() => code;
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_state_changed.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordStateChanged _$RecordStateChangedFromJson(Map<String, dynamic> json) =>
    RecordStateChanged(
      outputActive: json['outputActive'] as bool,
      outputState: $enumDecode(
        _$ObsOutputStateEnumMap,
        json['outputState'],
        unknownValue: ObsOutputState.unknown,
      ),
      outputPath: json['outputPath'] as String,
    );

Map<String, dynamic> _$RecordStateChangedToJson(RecordStateChanged instance) =>
    <String, dynamic>{
      'outputActive': instance.outputActive,
      'outputState': _$ObsOutputStateEnumMap[instance.outputState]!,
      'outputPath': instance.outputPath,
    };

const _$ObsOutputStateEnumMap = {
  ObsOutputState.unknown: 'OBS_WEBSOCKET_OUTPUT_UNKNOWN',
  ObsOutputState.starting: 'OBS_WEBSOCKET_OUTPUT_STARTING',
  ObsOutputState.started: 'OBS_WEBSOCKET_OUTPUT_STARTED',
  ObsOutputState.stopping: 'OBS_WEBSOCKET_OUTPUT_STOPPING',
  ObsOutputState.stopped: 'OBS_WEBSOCKET_OUTPUT_STOPPED',
  ObsOutputState.reconnecting: 'OBS_WEBSOCKET_OUTPUT_RECONNECTING',
  ObsOutputState.reconnected: 'OBS_WEBSOCKET_OUTPUT_RECONNECTED',
  ObsOutputState.paused: 'OBS_WEBSOCKET_OUTPUT_PAUSED',
  ObsOutputState.resumed: 'OBS_WEBSOCKET_OUTPUT_RESUMED',
};

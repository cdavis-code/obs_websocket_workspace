import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'input_audio_monitor_enabled_response.g.dart';

/// Response for GetInputAudioMonitorEnabled request
@JsonSerializable()
class InputAudioMonitorEnabledResponse {
  /// Audio monitor enabled status
  final bool monitorEnabled;

  InputAudioMonitorEnabledResponse({required this.monitorEnabled});

  factory InputAudioMonitorEnabledResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$InputAudioMonitorEnabledResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$InputAudioMonitorEnabledResponseToJson(this);

  @override
  String toString() => json.encode(toJson());
}

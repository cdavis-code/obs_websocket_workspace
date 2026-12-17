import 'dart:convert';

import 'package:obs_websocket/event.dart';
import 'package:obs_websocket/obs_websocket.dart';
import 'package:test/test.dart';

void main() {
  group('WebSocketCloseCode', () {
    test('matches protocol.md identifier values', () {
      expect(WebSocketCloseCode.dontClose.code, 0);
      expect(WebSocketCloseCode.unknownReason.code, 4000);
      expect(WebSocketCloseCode.messageDecodeError.code, 4002);
      expect(WebSocketCloseCode.missingDataField.code, 4003);
      expect(WebSocketCloseCode.invalidDataFieldType.code, 4004);
      expect(WebSocketCloseCode.invalidDataFieldValue.code, 4005);
      expect(WebSocketCloseCode.unknownOpCode.code, 4006);
      expect(WebSocketCloseCode.notIdentified.code, 4007);
      expect(WebSocketCloseCode.alreadyIdentified.code, 4008);
      expect(WebSocketCloseCode.authenticationFailed.code, 4009);
      expect(WebSocketCloseCode.unsupportedRpcVersion.code, 4010);
      expect(WebSocketCloseCode.sessionInvalidated.code, 4011);
      expect(WebSocketCloseCode.unsupportedFeature.code, 4012);
      expect(WebSocketCloseCode.values.length, 13);
    });
  });

  group('ObsOutputState', () {
    test('matches protocol.md identifier values', () {
      expect(ObsOutputState.values.length, 9);
      expect(ObsOutputState.unknown.code, 'OBS_WEBSOCKET_OUTPUT_UNKNOWN');
      expect(ObsOutputState.starting.code, 'OBS_WEBSOCKET_OUTPUT_STARTING');
      expect(ObsOutputState.started.code, 'OBS_WEBSOCKET_OUTPUT_STARTED');
      expect(ObsOutputState.stopping.code, 'OBS_WEBSOCKET_OUTPUT_STOPPING');
      expect(ObsOutputState.stopped.code, 'OBS_WEBSOCKET_OUTPUT_STOPPED');
      expect(
        ObsOutputState.reconnecting.code,
        'OBS_WEBSOCKET_OUTPUT_RECONNECTING',
      );
      expect(
        ObsOutputState.reconnected.code,
        'OBS_WEBSOCKET_OUTPUT_RECONNECTED',
      );
      expect(ObsOutputState.paused.code, 'OBS_WEBSOCKET_OUTPUT_PAUSED');
      expect(ObsOutputState.resumed.code, 'OBS_WEBSOCKET_OUTPUT_RESUMED');
    });

    test('fromCode falls back to unknown', () {
      expect(
        ObsOutputState.fromCode('OBS_WEBSOCKET_OUTPUT_STARTED'),
        ObsOutputState.started,
      );
      expect(ObsOutputState.fromCode('NOT_A_STATE'), ObsOutputState.unknown);
    });

    test('StreamStateChanged parses outputState enum', () {
      final event = StreamStateChanged.fromJson({
        'outputActive': true,
        'outputState': 'OBS_WEBSOCKET_OUTPUT_STARTED',
      });

      expect(event.outputState, ObsOutputState.started);
      expect(event.toJson()['outputState'], 'OBS_WEBSOCKET_OUTPUT_STARTED');
    });

    test('RecordStateChanged parses outputState enum', () {
      final event = RecordStateChanged.fromJson({
        'outputActive': false,
        'outputState': 'OBS_WEBSOCKET_OUTPUT_STOPPED',
        'outputPath': '/tmp/rec.mkv',
      });

      expect(event.outputState, ObsOutputState.stopped);
    });

    test('unknown outputState falls back to unknown', () {
      final event = VirtualcamStateChanged.fromJson({
        'outputActive': false,
        'outputState': 'SOMETHING_NEW',
      });

      expect(event.outputState, ObsOutputState.unknown);
    });
  });

  group('InputAudioMonitorEnabledResponse', () {
    test('parses monitorEnabled', () {
      final response = InputAudioMonitorEnabledResponse.fromJson({
        'monitorEnabled': true,
      });

      expect(response.monitorEnabled, isTrue);
    });

    test('round-trips', () {
      final response = InputAudioMonitorEnabledResponse(monitorEnabled: false);
      final decoded =
          jsonDecode(jsonEncode(response.toJson())) as Map<String, dynamic>;
      final parsed = InputAudioMonitorEnabledResponse.fromJson(decoded);

      expect(parsed.monitorEnabled, isFalse);
      expect(parsed.toString(), contains('"monitorEnabled":false'));
    });
  });

  group('SceneItemBlendMethodResponse', () {
    test('parses sceneItemBlendMethod', () {
      final response = SceneItemBlendMethodResponse.fromJson({
        'sceneItemBlendMethod': 'OBS_BLEND_METHOD_SRGB_OFF',
      });

      expect(response.sceneItemBlendMethod, 'OBS_BLEND_METHOD_SRGB_OFF');
      expect(
        response.toJson()['sceneItemBlendMethod'],
        'OBS_BLEND_METHOD_SRGB_OFF',
      );
    });
  });

  group('CurrentSceneTransitionResponse', () {
    test('parses all documented response fields', () {
      final response = CurrentSceneTransitionResponse.fromJson({
        'transitionName': 'Fade',
        'transitionUuid': 'transition-uuid',
        'transitionKind': 'fade_transition',
        'transitionFixed': false,
        'transitionDuration': 300,
        'transitionConfigurable': true,
        'transitionSettings': {'curve': 'ease'},
      });

      expect(response.transitionName, 'Fade');
      expect(response.transitionUuid, 'transition-uuid');
      expect(response.transitionKind, 'fade_transition');
      expect(response.transitionFixed, isFalse);
      expect(response.transitionDuration, 300);
      expect(response.transitionConfigurable, isTrue);
      expect(response.transitionSettings, {'curve': 'ease'});
    });

    test('handles fixed transition with null duration and settings', () {
      final response = CurrentSceneTransitionResponse.fromJson({
        'transitionName': 'Cut',
        'transitionUuid': 'cut-uuid',
        'transitionKind': 'cut_transition',
        'transitionFixed': true,
        'transitionDuration': null,
        'transitionConfigurable': false,
        'transitionSettings': null,
      });

      expect(response.transitionFixed, isTrue);
      expect(response.transitionDuration, isNull);
      expect(response.transitionConfigurable, isFalse);
      expect(response.transitionSettings, isNull);
    });

    test('round-trips', () {
      final response = CurrentSceneTransitionResponse.fromJson({
        'transitionName': 'Fade',
        'transitionUuid': 'transition-uuid',
        'transitionKind': 'fade_transition',
        'transitionFixed': false,
        'transitionDuration': 300,
        'transitionConfigurable': true,
      });
      final decoded = jsonDecode(response.toString()) as Map<String, dynamic>;

      expect(decoded['transitionConfigurable'], isTrue);
      expect(decoded['transitionFixed'], isFalse);
    });
  });

  group('SceneTransitionListResponse', () {
    test('parses current transition fields and transitions', () {
      final response = SceneTransitionListResponse.fromJson({
        'currentSceneTransitionName': 'Fade',
        'currentSceneTransitionUuid': 'fade-uuid',
        'currentSceneTransitionKind': 'fade_transition',
        'transitions': [
          {
            'transitionName': 'Fade',
            'transitionUuid': 'fade-uuid',
            'transitionKind': 'fade_transition',
            'transitionFixed': false,
            'transitionConfigurable': true,
          },
          {
            'transitionName': 'Cut',
            'transitionUuid': 'cut-uuid',
            'transitionKind': 'cut_transition',
            'transitionFixed': true,
            'transitionConfigurable': false,
          },
        ],
      });

      expect(response.currentSceneTransitionName, 'Fade');
      expect(response.currentSceneTransitionUuid, 'fade-uuid');
      expect(response.currentSceneTransitionKind, 'fade_transition');
      expect(response.transitions.length, 2);
      expect(response.transitions.first.transitionName, 'Fade');
      expect(response.transitions.first.transitionConfigurable, isTrue);
      expect(response.transitions.last.transitionFixed, isTrue);
    });

    test('tolerates null current transition fields', () {
      final response = SceneTransitionListResponse.fromJson({
        'currentSceneTransitionName': null,
        'currentSceneTransitionUuid': null,
        'currentSceneTransitionKind': null,
        'transitions': <Map<String, dynamic>>[],
      });

      expect(response.currentSceneTransitionName, isNull);
      expect(response.transitions, isEmpty);
    });
  });
}

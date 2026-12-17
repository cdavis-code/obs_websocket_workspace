// GENERATED FILE - DO NOT EDIT.
// Produced by scripts/gen_mcp_js.dart from /Users/chrisdavis/projects/my/obs_websocket_workspace/packages/obs_mcp/lib/src/obs_mcp_server.mcp.dart.
// ignore_for_file: type=lint

import 'dart:async';
import 'dart:convert';

import 'package:dart_mcp/server.dart';
import 'package:obs_mcp/obs_mcp.dart' as obs_mcp_server;

import 'node_interop.dart';

bool get _logErrors => getEnvVar('OBS_MCP_DEBUG') == '1';

/// Dispatches a code-mode tool call to the matching handler.
FutureOr<CallToolResult> dispatchGeneratedTool(
  String toolName,
  CallToolRequest request,
) async {
  switch (toolName) {
    case 'obs_connect':
      return await _obsConnect(request);
    case 'obs_disconnect':
      return await _obsDisconnect(request);
    case 'obs_is_connected':
      return await _obsIsConnected(request);
    case 'obs_send_raw':
      return await _obsSendRaw(request);
    case 'obs_general_version':
      return await _obsGeneralVersion(request);
    case 'obs_general_stats':
      return await _obsGeneralStats(request);
    case 'obs_general_hotkeys':
      return await _obsGeneralHotkeys(request);
    case 'obs_general_trigger_hotkey':
      return await _obsGeneralTriggerHotkey(request);
    case 'obs_general_sleep':
      return await _obsGeneralSleep(request);
    case 'obs_general_broadcast_custom_event':
      return await _obsGeneralBroadcastCustomEvent(request);
    case 'obs_scenes_list':
      return await _obsScenesList(request);
    case 'obs_scenes_group_list':
      return await _obsScenesGroupList(request);
    case 'obs_scenes_get_current_program':
      return await _obsScenesGetCurrentProgram(request);
    case 'obs_scenes_set_current_program':
      return await _obsScenesSetCurrentProgram(request);
    case 'obs_scenes_get_current_preview':
      return await _obsScenesGetCurrentPreview(request);
    case 'obs_scenes_set_current_preview':
      return await _obsScenesSetCurrentPreview(request);
    case 'obs_scenes_create':
      return await _obsScenesCreate(request);
    case 'obs_scene_items_list':
      return await _obsSceneItemsList(request);
    case 'obs_scene_items_group_list':
      return await _obsSceneItemsGroupList(request);
    case 'obs_scene_items_get_id':
      return await _obsSceneItemsGetId(request);
    case 'obs_scene_items_get_enabled':
      return await _obsSceneItemsGetEnabled(request);
    case 'obs_scene_items_set_enabled':
      return await _obsSceneItemsSetEnabled(request);
    case 'obs_scene_items_get_locked':
      return await _obsSceneItemsGetLocked(request);
    case 'obs_scene_items_set_locked':
      return await _obsSceneItemsSetLocked(request);
    case 'obs_scene_items_set_transform':
      return await _obsSceneItemsSetTransform(request);
    case 'obs_scene_items_get_blend_method':
      return await _obsSceneItemsGetBlendMethod(request);
    case 'obs_scene_items_set_blend_method':
      return await _obsSceneItemsSetBlendMethod(request);
    case 'obs_inputs_list':
      return await _obsInputsList(request);
    case 'obs_inputs_kind_list':
      return await _obsInputsKindList(request);
    case 'obs_inputs_special':
      return await _obsInputsSpecial(request);
    case 'obs_inputs_get_mute':
      return await _obsInputsGetMute(request);
    case 'obs_inputs_set_mute':
      return await _obsInputsSetMute(request);
    case 'obs_inputs_toggle_mute':
      return await _obsInputsToggleMute(request);
    case 'obs_inputs_get_volume':
      return await _obsInputsGetVolume(request);
    case 'obs_inputs_get_settings':
      return await _obsInputsGetSettings(request);
    case 'obs_inputs_set_settings':
      return await _obsInputsSetSettings(request);
    case 'obs_inputs_set_name':
      return await _obsInputsSetName(request);
    case 'obs_inputs_create':
      return await _obsInputsCreate(request);
    case 'obs_inputs_remove':
      return await _obsInputsRemove(request);
    case 'obs_stream_status':
      return await _obsStreamStatus(request);
    case 'obs_stream_start':
      return await _obsStreamStart(request);
    case 'obs_stream_stop':
      return await _obsStreamStop(request);
    case 'obs_stream_toggle':
      return await _obsStreamToggle(request);
    case 'obs_stream_send_caption':
      return await _obsStreamSendCaption(request);
    case 'obs_record_status':
      return await _obsRecordStatus(request);
    case 'obs_record_start':
      return await _obsRecordStart(request);
    case 'obs_record_stop':
      return await _obsRecordStop(request);
    case 'obs_record_toggle':
      return await _obsRecordToggle(request);
    case 'obs_record_pause':
      return await _obsRecordPause(request);
    case 'obs_record_resume':
      return await _obsRecordResume(request);
    case 'obs_record_toggle_pause':
      return await _obsRecordTogglePause(request);
    case 'obs_outputs_virtual_cam_status':
      return await _obsOutputsVirtualCamStatus(request);
    case 'obs_outputs_virtual_cam_toggle':
      return await _obsOutputsVirtualCamToggle(request);
    case 'obs_outputs_virtual_cam_start':
      return await _obsOutputsVirtualCamStart(request);
    case 'obs_outputs_virtual_cam_stop':
      return await _obsOutputsVirtualCamStop(request);
    case 'obs_outputs_replay_buffer_status':
      return await _obsOutputsReplayBufferStatus(request);
    case 'obs_outputs_replay_buffer_toggle':
      return await _obsOutputsReplayBufferToggle(request);
    case 'obs_outputs_replay_buffer_start':
      return await _obsOutputsReplayBufferStart(request);
    case 'obs_outputs_replay_buffer_stop':
      return await _obsOutputsReplayBufferStop(request);
    case 'obs_outputs_replay_buffer_save':
      return await _obsOutputsReplayBufferSave(request);
    case 'obs_outputs_toggle':
      return await _obsOutputsToggle(request);
    case 'obs_outputs_start':
      return await _obsOutputsStart(request);
    case 'obs_outputs_stop':
      return await _obsOutputsStop(request);
    case 'obs_config_record_directory':
      return await _obsConfigRecordDirectory(request);
    case 'obs_config_stream_service_settings':
      return await _obsConfigStreamServiceSettings(request);
    case 'obs_ui_studio_mode_enabled':
      return await _obsUiStudioModeEnabled(request);
    case 'obs_ui_set_studio_mode':
      return await _obsUiSetStudioMode(request);
    case 'obs_ui_open_input_properties':
      return await _obsUiOpenInputProperties(request);
    case 'obs_ui_open_input_filters':
      return await _obsUiOpenInputFilters(request);
    case 'obs_ui_open_input_interact':
      return await _obsUiOpenInputInteract(request);
    case 'obs_ui_monitor_list':
      return await _obsUiMonitorList(request);
    case 'obs_transitions_trigger_studio':
      return await _obsTransitionsTriggerStudio(request);
    case 'obs_transitions_kind_list':
      return await _obsTransitionsKindList(request);
    case 'obs_transitions_scene_list':
      return await _obsTransitionsSceneList(request);
    case 'obs_transitions_get_current':
      return await _obsTransitionsGetCurrent(request);
    case 'obs_transitions_set_current':
      return await _obsTransitionsSetCurrent(request);
    case 'obs_transitions_set_duration':
      return await _obsTransitionsSetDuration(request);
    case 'obs_transitions_set_settings':
      return await _obsTransitionsSetSettings(request);
    case 'obs_transitions_get_cursor':
      return await _obsTransitionsGetCursor(request);
    case 'obs_transitions_set_tbar':
      return await _obsTransitionsSetTbar(request);
    case 'obs_sources_get_active':
      return await _obsSourcesGetActive(request);
    case 'obs_sources_get_screenshot':
      return await _obsSourcesGetScreenshot(request);
    case 'obs_sources_save_screenshot':
      return await _obsSourcesSaveScreenshot(request);
    case 'obs_sources_get_private_settings':
      return await _obsSourcesGetPrivateSettings(request);
    case 'obs_sources_set_private_settings':
      return await _obsSourcesSetPrivateSettings(request);
    case 'obs_media_inputs_get_status':
      return await _obsMediaInputsGetStatus(request);
    case 'obs_media_inputs_set_cursor':
      return await _obsMediaInputsSetCursor(request);
    case 'obs_media_inputs_offset_cursor':
      return await _obsMediaInputsOffsetCursor(request);
    case 'obs_media_inputs_trigger_action':
      return await _obsMediaInputsTriggerAction(request);
    case 'obs_inputs_get_deinterlace_mode':
      return await _obsInputsGetDeinterlaceMode(request);
    case 'obs_inputs_set_deinterlace_mode':
      return await _obsInputsSetDeinterlaceMode(request);
    case 'obs_inputs_get_deinterlace_field_order':
      return await _obsInputsGetDeinterlaceFieldOrder(request);
    case 'obs_inputs_set_deinterlace_field_order':
      return await _obsInputsSetDeinterlaceFieldOrder(request);
    case 'obs_inputs_set_volume':
      return await _obsInputsSetVolume(request);
    case 'obs_inputs_get_default_settings':
      return await _obsInputsGetDefaultSettings(request);
    case 'obs_general_call_vendor_request':
      return await _obsGeneralCallVendorRequest(request);
    case 'obs_general_trigger_hotkey_by_key':
      return await _obsGeneralTriggerHotkeyByKey(request);
    case 'obs_scene_items_create':
      return await _obsSceneItemsCreate(request);
    case 'obs_scene_items_duplicate':
      return await _obsSceneItemsDuplicate(request);
    case 'obs_scene_items_remove':
      return await _obsSceneItemsRemove(request);
    case 'obs_scene_items_get_transform':
      return await _obsSceneItemsGetTransform(request);
    case 'obs_canvases_list':
      return await _obsCanvasesList(request);
    case 'obs_video_settings':
      return await _obsVideoSettings(request);
    case 'obs_filters_kind_list':
      return await _obsFiltersKindList(request);
    case 'obs_filters_list':
      return await _obsFiltersList(request);
    case 'obs_filters_default_settings':
      return await _obsFiltersDefaultSettings(request);
    case 'obs_filters_create':
      return await _obsFiltersCreate(request);
    case 'obs_filters_remove':
      return await _obsFiltersRemove(request);
    case 'obs_filters_rename':
      return await _obsFiltersRename(request);
    case 'obs_filters_get':
      return await _obsFiltersGet(request);
    case 'obs_filters_set_index':
      return await _obsFiltersSetIndex(request);
    case 'obs_filters_set_settings':
      return await _obsFiltersSetSettings(request);
    case 'obs_filters_set_enabled':
      return await _obsFiltersSetEnabled(request);
    case 'obs_outputs_list':
      return await _obsOutputsList(request);
    case 'obs_outputs_get_status':
      return await _obsOutputsGetStatus(request);
    case 'obs_outputs_get_settings':
      return await _obsOutputsGetSettings(request);
    case 'obs_outputs_set_settings':
      return await _obsOutputsSetSettings(request);
    case 'obs_inputs_get_audio_balance':
      return await _obsInputsGetAudioBalance(request);
    case 'obs_inputs_set_audio_balance':
      return await _obsInputsSetAudioBalance(request);
    case 'obs_inputs_get_audio_sync_offset':
      return await _obsInputsGetAudioSyncOffset(request);
    case 'obs_inputs_set_audio_sync_offset':
      return await _obsInputsSetAudioSyncOffset(request);
    case 'obs_inputs_get_audio_monitor_type':
      return await _obsInputsGetAudioMonitorType(request);
    case 'obs_inputs_set_audio_monitor_type':
      return await _obsInputsSetAudioMonitorType(request);
    case 'obs_inputs_get_audio_monitor_enabled':
      return await _obsInputsGetAudioMonitorEnabled(request);
    case 'obs_inputs_set_audio_monitor_enabled':
      return await _obsInputsSetAudioMonitorEnabled(request);
    case 'obs_inputs_get_audio_tracks':
      return await _obsInputsGetAudioTracks(request);
    case 'obs_inputs_set_audio_tracks':
      return await _obsInputsSetAudioTracks(request);
    case 'obs_inputs_get_properties_list_items':
      return await _obsInputsGetPropertiesListItems(request);
    case 'obs_inputs_press_properties_button':
      return await _obsInputsPressPropertiesButton(request);
    case 'obs_scene_items_get_source':
      return await _obsSceneItemsGetSource(request);
    case 'obs_scene_items_get_private_settings':
      return await _obsSceneItemsGetPrivateSettings(request);
    case 'obs_scene_items_set_private_settings':
      return await _obsSceneItemsSetPrivateSettings(request);
    case 'obs_connection_status':
      return await _obsConnectionStatus(request);
    case 'obs_connection_ping':
      return await _obsConnectionPing(request);
    case 'obs_events_subscribe':
      return await _obsEventsSubscribe(request);
    case 'obs_wait_for_event':
      return await _obsWaitForEvent(request);
    case 'obs_client_sleep':
      return await _obsClientSleep(request);
    case 'obs_scene_items_animate_transform':
      return await _obsSceneItemsAnimateTransform(request);
    case 'obs_config_get_persistent_data':
      return await _obsConfigGetPersistentData(request);
    case 'obs_config_set_persistent_data':
      return await _obsConfigSetPersistentData(request);
    case 'obs_config_scene_collection_list':
      return await _obsConfigSceneCollectionList(request);
    case 'obs_config_set_current_scene_collection':
      return await _obsConfigSetCurrentSceneCollection(request);
    case 'obs_config_create_scene_collection':
      return await _obsConfigCreateSceneCollection(request);
    case 'obs_config_profile_list':
      return await _obsConfigProfileList(request);
    case 'obs_config_set_current_profile':
      return await _obsConfigSetCurrentProfile(request);
    case 'obs_config_create_profile':
      return await _obsConfigCreateProfile(request);
    case 'obs_config_remove_profile':
      return await _obsConfigRemoveProfile(request);
    case 'obs_config_get_profile_parameter':
      return await _obsConfigGetProfileParameter(request);
    case 'obs_config_set_profile_parameter':
      return await _obsConfigSetProfileParameter(request);
    case 'obs_config_set_video_settings':
      return await _obsConfigSetVideoSettings(request);
    case 'obs_config_set_stream_service_settings':
      return await _obsConfigSetStreamServiceSettings(request);
    case 'obs_config_set_record_directory':
      return await _obsConfigSetRecordDirectory(request);
    case 'obs_record_create_chapter':
      return await _obsRecordCreateChapter(request);
    case 'obs_record_split_file':
      return await _obsRecordSplitFile(request);
    case 'obs_scene_items_get_blend_mode':
      return await _obsSceneItemsGetBlendMode(request);
    case 'obs_scene_items_set_blend_mode':
      return await _obsSceneItemsSetBlendMode(request);
    case 'obs_scene_items_get_index':
      return await _obsSceneItemsGetIndex(request);
    case 'obs_scene_items_set_index':
      return await _obsSceneItemsSetIndex(request);
    case 'obs_scenes_get_transition_override':
      return await _obsScenesGetTransitionOverride(request);
    case 'obs_scenes_set_transition_override':
      return await _obsScenesSetTransitionOverride(request);
    case 'obs_scenes_remove':
      return await _obsScenesRemove(request);
    case 'obs_scenes_set_name':
      return await _obsScenesSetName(request);
    case 'obs_transitions_set_t_bar':
      return await _obsTransitionsSetTBar(request);
    case 'obs_ui_open_source_projector':
      return await _obsUiOpenSourceProjector(request);
    case 'obs_ui_open_video_mix_projector':
      return await _obsUiOpenVideoMixProjector(request);
    default:
      throw StateError('Unknown tool: $toolName');
  }
}

String _serializeResult(dynamic result) {
  if (result == null) return 'null';
  try {
    if (result is Map) return jsonEncode(result);
    if (result is List) {
      final items = result
          .map((e) {
            if (e == null) return null;
            if (e is Map) return e;
            final toJson = e.toJson;
            if (toJson != null && toJson is Function) return toJson();
            return e.toString();
          })
          .where((e) => e != null)
          .toList();
      return jsonEncode(items);
    }
    final toJson = result.toJson;
    if (toJson != null && toJson is Function) return jsonEncode(toJson());
    return result.toString();
  } catch (_) {
    return result.toString();
  }
}

FutureOr<CallToolResult> _obsConnect(CallToolRequest request) async {
  try {
    final url = request.arguments!['url'] as String;
    final password = request.arguments?['password'] as String?;
    final timeoutSeconds = request.arguments?['timeoutSeconds'] as int?;
    final autoReconnect = request.arguments?['autoReconnect'] as bool?;

    final result = await obs_mcp_server.ObsMcpServer().connect(
      url: url,
      password: password,
      timeoutSeconds: timeoutSeconds,
      autoReconnect: autoReconnect,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_connect: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsDisconnect(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().disconnect();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_disconnect: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsIsConnected(CallToolRequest request) async {
  try {
    final result = obs_mcp_server.ObsMcpServer().isConnected();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_is_connected: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSendRaw(CallToolRequest request) async {
  try {
    final requestType = request.arguments!['requestType'] as String;
    final requestData = request.arguments?['requestData'] as dynamic;

    final result = await obs_mcp_server.ObsMcpServer().sendRaw(
      requestType: requestType,
      requestData: requestData,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_send_raw: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsGeneralVersion(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().generalVersion();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_general_version: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsGeneralStats(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().generalStats();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_general_stats: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsGeneralHotkeys(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().generalHotkeys();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_general_hotkeys: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsGeneralTriggerHotkey(
  CallToolRequest request,
) async {
  try {
    final hotkeyName = request.arguments!['hotkeyName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().generalTriggerHotkey(
      hotkeyName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_general_trigger_hotkey: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsGeneralSleep(CallToolRequest request) async {
  try {
    final sleepMillis = request.arguments?['sleepMillis'] as int?;
    final sleepFrames = request.arguments?['sleepFrames'] as int?;

    final result = await obs_mcp_server.ObsMcpServer().generalSleep(
      sleepMillis: sleepMillis,
      sleepFrames: sleepFrames,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_general_sleep: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsGeneralBroadcastCustomEvent(
  CallToolRequest request,
) async {
  try {
    final eventData = request.arguments!['eventData'] as dynamic;

    final result = await obs_mcp_server.ObsMcpServer()
        .generalBroadcastCustomEvent(eventData);
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_general_broadcast_custom_event: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsScenesList(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().scenesList();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scenes_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsScenesGroupList(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().scenesGroupList();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scenes_group_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsScenesGetCurrentProgram(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer()
        .scenesGetCurrentProgram();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scenes_get_current_program: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsScenesSetCurrentProgram(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().scenesSetCurrentProgram(
      sceneName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scenes_set_current_program: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsScenesGetCurrentPreview(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer()
        .scenesGetCurrentPreview();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scenes_get_current_preview: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsScenesSetCurrentPreview(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().scenesSetCurrentPreview(
      sceneName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scenes_set_current_preview: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsScenesCreate(CallToolRequest request) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().scenesCreate(sceneName);
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scenes_create: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsList(CallToolRequest request) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsList(
      sceneName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsGroupList(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsGroupList(
      sceneName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_group_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsGetId(CallToolRequest request) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sourceName = request.arguments!['sourceName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsGetId(
      sceneName: sceneName,
      sourceName: sourceName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_get_id: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsGetEnabled(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sceneItemId = request.arguments!['sceneItemId'] as int;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsGetEnabled(
      sceneName: sceneName,
      sceneItemId: sceneItemId,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_get_enabled: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsSetEnabled(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sceneItemId = request.arguments!['sceneItemId'] as int;
    final sceneItemEnabled = request.arguments!['sceneItemEnabled'] as bool;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsSetEnabled(
      sceneName: sceneName,
      sceneItemId: sceneItemId,
      sceneItemEnabled: sceneItemEnabled,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_set_enabled: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsGetLocked(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sceneItemId = request.arguments!['sceneItemId'] as int;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsGetLocked(
      sceneName: sceneName,
      sceneItemId: sceneItemId,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_get_locked: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsSetLocked(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sceneItemId = request.arguments!['sceneItemId'] as int;
    final sceneItemLocked = request.arguments!['sceneItemLocked'] as bool;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsSetLocked(
      sceneName: sceneName,
      sceneItemId: sceneItemId,
      sceneItemLocked: sceneItemLocked,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_set_locked: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsSetTransform(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sceneItemId = request.arguments!['sceneItemId'] as int;
    final positionX = request.arguments?['positionX'] as dynamic;
    final positionY = request.arguments?['positionY'] as dynamic;
    final scaleX = request.arguments?['scaleX'] as dynamic;
    final scaleY = request.arguments?['scaleY'] as dynamic;
    final rotation = request.arguments?['rotation'] as dynamic;
    final cropLeft = request.arguments?['cropLeft'] as int?;
    final cropTop = request.arguments?['cropTop'] as int?;
    final cropRight = request.arguments?['cropRight'] as int?;
    final cropBottom = request.arguments?['cropBottom'] as int?;
    final alignment = request.arguments?['alignment'] as int?;
    final boundsType = request.arguments?['boundsType'] as String?;
    final boundsAlignment = request.arguments?['boundsAlignment'] as int?;
    final boundsWidth = request.arguments?['boundsWidth'] as dynamic;
    final boundsHeight = request.arguments?['boundsHeight'] as dynamic;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsSetTransform(
      sceneName: sceneName,
      sceneItemId: sceneItemId,
      positionX: positionX,
      positionY: positionY,
      scaleX: scaleX,
      scaleY: scaleY,
      rotation: rotation,
      cropLeft: cropLeft,
      cropTop: cropTop,
      cropRight: cropRight,
      cropBottom: cropBottom,
      alignment: alignment,
      boundsType: boundsType,
      boundsAlignment: boundsAlignment,
      boundsWidth: boundsWidth,
      boundsHeight: boundsHeight,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_set_transform: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsGetBlendMethod(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments?['sceneName'] as String?;
    final sceneUuid = request.arguments?['sceneUuid'] as String?;
    final canvasUuid = request.arguments?['canvasUuid'] as String?;
    final sceneItemId = request.arguments!['sceneItemId'] as int;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsGetBlendMethod(
      sceneName: sceneName,
      sceneUuid: sceneUuid,
      canvasUuid: canvasUuid,
      sceneItemId: sceneItemId,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_get_blend_method: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsSetBlendMethod(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments?['sceneName'] as String?;
    final sceneUuid = request.arguments?['sceneUuid'] as String?;
    final canvasUuid = request.arguments?['canvasUuid'] as String?;
    final sceneItemId = request.arguments!['sceneItemId'] as int;
    final sceneItemBlendMethod =
        request.arguments!['sceneItemBlendMethod'] as String;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsSetBlendMethod(
      sceneName: sceneName,
      sceneUuid: sceneUuid,
      canvasUuid: canvasUuid,
      sceneItemId: sceneItemId,
      sceneItemBlendMethod: sceneItemBlendMethod,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_set_blend_method: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsList(CallToolRequest request) async {
  try {
    final inputKind = request.arguments?['inputKind'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().inputsList(
      inputKind: inputKind,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsKindList(CallToolRequest request) async {
  try {
    final unversioned = request.arguments?['unversioned'] as bool?;

    final result = await obs_mcp_server.ObsMcpServer().inputsKindList(
      unversioned: unversioned,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_kind_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsSpecial(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().inputsSpecial();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_special: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsGetMute(CallToolRequest request) async {
  try {
    final inputName = request.arguments!['inputName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().inputsGetMute(inputName);
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_get_mute: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsSetMute(CallToolRequest request) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final inputMuted = request.arguments!['inputMuted'] as bool;

    final result = await obs_mcp_server.ObsMcpServer().inputsSetMute(
      inputName: inputName,
      inputUuid: inputUuid,
      inputMuted: inputMuted,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_set_mute: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsToggleMute(CallToolRequest request) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().inputsToggleMute(
      inputName: inputName,
      inputUuid: inputUuid,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_toggle_mute: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsGetVolume(CallToolRequest request) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().inputsGetVolume(
      inputName: inputName,
      inputUuid: inputUuid,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_get_volume: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsGetSettings(CallToolRequest request) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().inputsGetSettings(
      inputName: inputName,
      inputUuid: inputUuid,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_get_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsSetSettings(CallToolRequest request) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final inputSettings = request.arguments!['inputSettings'] as dynamic;
    final overlay = request.arguments?['overlay'] as bool?;

    final result = await obs_mcp_server.ObsMcpServer().inputsSetSettings(
      inputName: inputName,
      inputUuid: inputUuid,
      inputSettings: inputSettings,
      overlay: overlay,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_set_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsSetName(CallToolRequest request) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final newInputName = request.arguments!['newInputName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().inputsSetName(
      inputName: inputName,
      inputUuid: inputUuid,
      newInputName: newInputName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_set_name: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsCreate(CallToolRequest request) async {
  try {
    final sceneName = request.arguments?['sceneName'] as String?;
    final sceneUuid = request.arguments?['sceneUuid'] as String?;
    final inputName = request.arguments!['inputName'] as String;
    final inputKind = request.arguments!['inputKind'] as String;
    final inputSettings = request.arguments?['inputSettings'] as dynamic;
    final sceneItemEnabled = request.arguments?['sceneItemEnabled'] as bool?;

    final result = await obs_mcp_server.ObsMcpServer().inputsCreate(
      sceneName: sceneName,
      sceneUuid: sceneUuid,
      inputName: inputName,
      inputKind: inputKind,
      inputSettings: inputSettings,
      sceneItemEnabled: sceneItemEnabled,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_create: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsRemove(CallToolRequest request) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().inputsRemove(
      inputName: inputName,
      inputUuid: inputUuid,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_remove: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsStreamStatus(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().streamStatus();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_stream_status: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsStreamStart(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().streamStart();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_stream_start: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsStreamStop(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().streamStop();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_stream_stop: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsStreamToggle(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().streamToggle();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_stream_toggle: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsStreamSendCaption(CallToolRequest request) async {
  try {
    final captionText = request.arguments!['captionText'] as String;

    final result = await obs_mcp_server.ObsMcpServer().streamSendCaption(
      captionText,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_stream_send_caption: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsRecordStatus(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().recordStatus();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_record_status: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsRecordStart(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().recordStart();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_record_start: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsRecordStop(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().recordStop();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_record_stop: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsRecordToggle(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().recordToggle();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_record_toggle: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsRecordPause(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().recordPause();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_record_pause: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsRecordResume(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().recordResume();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_record_resume: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsRecordTogglePause(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().recordTogglePause();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_record_toggle_pause: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsVirtualCamStatus(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer()
        .outputsVirtualCamStatus();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_virtual_cam_status: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsVirtualCamToggle(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer()
        .outputsVirtualCamToggle();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_virtual_cam_toggle: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsVirtualCamStart(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().outputsVirtualCamStart();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_virtual_cam_start: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsVirtualCamStop(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().outputsVirtualCamStop();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_virtual_cam_stop: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsReplayBufferStatus(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer()
        .outputsReplayBufferStatus();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_replay_buffer_status: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsReplayBufferToggle(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer()
        .outputsReplayBufferToggle();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_replay_buffer_toggle: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsReplayBufferStart(
  CallToolRequest request,
) async {
  try {
    final outputName = request.arguments?['outputName'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().outputsReplayBufferStart(
      outputName: outputName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_replay_buffer_start: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsReplayBufferStop(
  CallToolRequest request,
) async {
  try {
    final outputName = request.arguments?['outputName'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().outputsReplayBufferStop(
      outputName: outputName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_replay_buffer_stop: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsReplayBufferSave(
  CallToolRequest request,
) async {
  try {
    final outputName = request.arguments?['outputName'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().outputsReplayBufferSave(
      outputName: outputName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_replay_buffer_save: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsToggle(CallToolRequest request) async {
  try {
    final outputName = request.arguments!['outputName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().outputsToggle(
      outputName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_toggle: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsStart(CallToolRequest request) async {
  try {
    final outputName = request.arguments!['outputName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().outputsStart(outputName);
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_start: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsStop(CallToolRequest request) async {
  try {
    final outputName = request.arguments!['outputName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().outputsStop(outputName);
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_stop: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigRecordDirectory(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().configRecordDirectory();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_record_directory: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigStreamServiceSettings(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer()
        .configStreamServiceSettings();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_stream_service_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsUiStudioModeEnabled(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().uiStudioModeEnabled();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_ui_studio_mode_enabled: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsUiSetStudioMode(CallToolRequest request) async {
  try {
    final enabled = request.arguments!['enabled'] as bool;

    final result = await obs_mcp_server.ObsMcpServer().uiSetStudioMode(enabled);
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_ui_set_studio_mode: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsUiOpenInputProperties(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments!['inputName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().uiOpenInputProperties(
      inputName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_ui_open_input_properties: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsUiOpenInputFilters(CallToolRequest request) async {
  try {
    final inputName = request.arguments!['inputName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().uiOpenInputFilters(
      inputName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_ui_open_input_filters: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsUiOpenInputInteract(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments!['inputName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().uiOpenInputInteract(
      inputName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_ui_open_input_interact: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsUiMonitorList(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().uiMonitorList();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_ui_monitor_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsTransitionsTriggerStudio(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer()
        .transitionsTriggerStudio();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_transitions_trigger_studio: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsTransitionsKindList(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().transitionsKindList();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_transitions_kind_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsTransitionsSceneList(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().transitionsSceneList();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_transitions_scene_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsTransitionsGetCurrent(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().transitionsGetCurrent();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_transitions_get_current: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsTransitionsSetCurrent(
  CallToolRequest request,
) async {
  try {
    final transitionName = request.arguments!['transitionName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().transitionsSetCurrent(
      transitionName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_transitions_set_current: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsTransitionsSetDuration(
  CallToolRequest request,
) async {
  try {
    final duration = request.arguments!['duration'] as int;

    final result = await obs_mcp_server.ObsMcpServer().transitionsSetDuration(
      duration,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_transitions_set_duration: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsTransitionsSetSettings(
  CallToolRequest request,
) async {
  try {
    final transitionSettings =
        request.arguments!['transitionSettings'] as dynamic;
    final overlay = request.arguments?['overlay'] as bool?;

    final result = await obs_mcp_server.ObsMcpServer().transitionsSetSettings(
      transitionSettings: transitionSettings,
      overlay: overlay,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_transitions_set_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsTransitionsGetCursor(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().transitionsGetCursor();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_transitions_get_cursor: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsTransitionsSetTbar(CallToolRequest request) async {
  try {
    final position = request.arguments!['position'] as double;
    final release = request.arguments?['release'] as bool?;

    final result = await obs_mcp_server.ObsMcpServer().transitionsSetTBar(
      position: position,
      release: release,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_transitions_set_tbar: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSourcesGetActive(CallToolRequest request) async {
  try {
    final sourceName = request.arguments!['sourceName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().sourcesGetActive(
      sourceName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_sources_get_active: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSourcesGetScreenshot(
  CallToolRequest request,
) async {
  try {
    final sourceName = request.arguments!['sourceName'] as String;
    final imageFormat = request.arguments!['imageFormat'] as String;
    final imageWidth = request.arguments?['imageWidth'] as int?;
    final imageHeight = request.arguments?['imageHeight'] as int?;
    final compressionQuality = request.arguments?['compressionQuality'] as int?;

    final result = await obs_mcp_server.ObsMcpServer().sourcesGetScreenshot(
      sourceName: sourceName,
      imageFormat: imageFormat,
      imageWidth: imageWidth,
      imageHeight: imageHeight,
      compressionQuality: compressionQuality,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_sources_get_screenshot: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSourcesSaveScreenshot(
  CallToolRequest request,
) async {
  try {
    final sourceName = request.arguments!['sourceName'] as String;
    final filePath = request.arguments!['filePath'] as String;
    final imageFormat = request.arguments!['imageFormat'] as String;
    final imageWidth = request.arguments?['imageWidth'] as int?;
    final imageHeight = request.arguments?['imageHeight'] as int?;
    final compressionQuality = request.arguments?['compressionQuality'] as int?;

    final result = await obs_mcp_server.ObsMcpServer().sourcesSaveScreenshot(
      sourceName: sourceName,
      filePath: filePath,
      imageFormat: imageFormat,
      imageWidth: imageWidth,
      imageHeight: imageHeight,
      compressionQuality: compressionQuality,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_sources_save_screenshot: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSourcesGetPrivateSettings(
  CallToolRequest request,
) async {
  try {
    final sourceName = request.arguments?['sourceName'] as String?;
    final sourceUuid = request.arguments?['sourceUuid'] as String?;

    final result = await obs_mcp_server.ObsMcpServer()
        .sourcesGetPrivateSettings(
          sourceName: sourceName,
          sourceUuid: sourceUuid,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_sources_get_private_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSourcesSetPrivateSettings(
  CallToolRequest request,
) async {
  try {
    final sourceName = request.arguments?['sourceName'] as String?;
    final sourceUuid = request.arguments?['sourceUuid'] as String?;
    final sourceSettings = request.arguments!['sourceSettings'] as dynamic;

    final result = await obs_mcp_server.ObsMcpServer()
        .sourcesSetPrivateSettings(
          sourceName: sourceName,
          sourceUuid: sourceUuid,
          sourceSettings: sourceSettings,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_sources_set_private_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsMediaInputsGetStatus(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().mediaInputsGetStatus(
      inputName: inputName,
      inputUuid: inputUuid,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_media_inputs_get_status: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsMediaInputsSetCursor(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final mediaCursor = request.arguments!['mediaCursor'] as int;

    final result = await obs_mcp_server.ObsMcpServer().mediaInputsSetCursor(
      inputName: inputName,
      inputUuid: inputUuid,
      mediaCursor: mediaCursor,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_media_inputs_set_cursor: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsMediaInputsOffsetCursor(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final mediaCursorOffset = request.arguments!['mediaCursorOffset'] as int;

    final result = await obs_mcp_server.ObsMcpServer().mediaInputsOffsetCursor(
      inputName: inputName,
      inputUuid: inputUuid,
      mediaCursorOffset: mediaCursorOffset,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_media_inputs_offset_cursor: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsMediaInputsTriggerAction(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final mediaAction = request.arguments!['mediaAction'] as String;

    final result = await obs_mcp_server.ObsMcpServer().mediaInputsTriggerAction(
      inputName: inputName,
      inputUuid: inputUuid,
      mediaAction: mediaAction,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_media_inputs_trigger_action: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsGetDeinterlaceMode(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().inputsGetDeinterlaceMode(
      inputName: inputName,
      inputUuid: inputUuid,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_get_deinterlace_mode: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsSetDeinterlaceMode(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final deinterlaceMode = request.arguments!['deinterlaceMode'] as String;

    final result = await obs_mcp_server.ObsMcpServer().inputsSetDeinterlaceMode(
      inputName: inputName,
      inputUuid: inputUuid,
      deinterlaceMode: deinterlaceMode,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_set_deinterlace_mode: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsGetDeinterlaceFieldOrder(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;

    final result = await obs_mcp_server.ObsMcpServer()
        .inputsGetDeinterlaceFieldOrder(
          inputName: inputName,
          inputUuid: inputUuid,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_get_deinterlace_field_order: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsSetDeinterlaceFieldOrder(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final deinterlaceFieldOrder =
        request.arguments!['deinterlaceFieldOrder'] as String;

    final result = await obs_mcp_server.ObsMcpServer()
        .inputsSetDeinterlaceFieldOrder(
          inputName: inputName,
          inputUuid: inputUuid,
          deinterlaceFieldOrder: deinterlaceFieldOrder,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_set_deinterlace_field_order: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsSetVolume(CallToolRequest request) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final inputVolume = request.arguments!['inputVolume'] as double;

    final result = await obs_mcp_server.ObsMcpServer().inputsSetVolume(
      inputName: inputName,
      inputUuid: inputUuid,
      inputVolume: inputVolume,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_set_volume: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsGetDefaultSettings(
  CallToolRequest request,
) async {
  try {
    final inputKind = request.arguments!['inputKind'] as String;

    final result = await obs_mcp_server.ObsMcpServer().inputsGetDefaultSettings(
      inputKind: inputKind,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_get_default_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsGeneralCallVendorRequest(
  CallToolRequest request,
) async {
  try {
    final vendorName = request.arguments!['vendorName'] as String;
    final requestType = request.arguments!['requestType'] as String;
    final requestData = request.arguments?['requestData'] as dynamic;

    final result = await obs_mcp_server.ObsMcpServer().generalCallVendorRequest(
      vendorName: vendorName,
      requestType: requestType,
      requestData: requestData,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_general_call_vendor_request: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsGeneralTriggerHotkeyByKey(
  CallToolRequest request,
) async {
  try {
    final keyId = request.arguments!['keyId'] as String;
    final keyModifiersShift = request.arguments?['keyModifiersShift'] as bool?;
    final keyModifiersCtrl = request.arguments?['keyModifiersCtrl'] as bool?;
    final keyModifiersAlt = request.arguments?['keyModifiersAlt'] as bool?;
    final keyModifiersCmd = request.arguments?['keyModifiersCmd'] as bool?;

    final result = await obs_mcp_server.ObsMcpServer()
        .generalTriggerHotkeyByKey(
          keyId: keyId,
          keyModifiersShift: keyModifiersShift,
          keyModifiersCtrl: keyModifiersCtrl,
          keyModifiersAlt: keyModifiersAlt,
          keyModifiersCmd: keyModifiersCmd,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_general_trigger_hotkey_by_key: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsCreate(CallToolRequest request) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sourceName = request.arguments!['sourceName'] as String;
    final sceneItemEnabled = request.arguments?['sceneItemEnabled'] as bool?;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsCreate(
      sceneName: sceneName,
      sourceName: sourceName,
      sceneItemEnabled: sceneItemEnabled,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_create: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsDuplicate(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sceneItemId = request.arguments!['sceneItemId'] as int;
    final destinationSceneName =
        request.arguments?['destinationSceneName'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsDuplicate(
      sceneName: sceneName,
      sceneItemId: sceneItemId,
      destinationSceneName: destinationSceneName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_duplicate: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsRemove(CallToolRequest request) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sceneItemId = request.arguments!['sceneItemId'] as int;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsRemove(
      sceneName: sceneName,
      sceneItemId: sceneItemId,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_remove: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsGetTransform(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sceneItemId = request.arguments!['sceneItemId'] as int;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsGetTransform(
      sceneName: sceneName,
      sceneItemId: sceneItemId,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_get_transform: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsCanvasesList(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().canvasesList();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_canvases_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsVideoSettings(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().videoSettings();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_video_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsFiltersKindList(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().filtersKindList();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_filters_kind_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsFiltersList(CallToolRequest request) async {
  try {
    final sourceName = request.arguments!['sourceName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().filtersList(sourceName);
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_filters_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsFiltersDefaultSettings(
  CallToolRequest request,
) async {
  try {
    final filterKind = request.arguments!['filterKind'] as String;

    final result = await obs_mcp_server.ObsMcpServer().filtersDefaultSettings(
      filterKind,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_filters_default_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsFiltersCreate(CallToolRequest request) async {
  try {
    final sourceName = request.arguments!['sourceName'] as String;
    final filterName = request.arguments!['filterName'] as String;
    final filterKind = request.arguments!['filterKind'] as String;
    final filterSettings = request.arguments?['filterSettings'] as dynamic;

    final result = await obs_mcp_server.ObsMcpServer().filtersCreate(
      sourceName: sourceName,
      filterName: filterName,
      filterKind: filterKind,
      filterSettings: filterSettings,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_filters_create: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsFiltersRemove(CallToolRequest request) async {
  try {
    final sourceName = request.arguments!['sourceName'] as String;
    final filterName = request.arguments!['filterName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().filtersRemove(
      sourceName: sourceName,
      filterName: filterName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_filters_remove: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsFiltersRename(CallToolRequest request) async {
  try {
    final sourceName = request.arguments!['sourceName'] as String;
    final filterName = request.arguments!['filterName'] as String;
    final newFilterName = request.arguments!['newFilterName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().filtersRename(
      sourceName: sourceName,
      filterName: filterName,
      newFilterName: newFilterName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_filters_rename: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsFiltersGet(CallToolRequest request) async {
  try {
    final sourceName = request.arguments!['sourceName'] as String;
    final filterName = request.arguments!['filterName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().filtersGet(
      sourceName: sourceName,
      filterName: filterName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_filters_get: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsFiltersSetIndex(CallToolRequest request) async {
  try {
    final sourceName = request.arguments!['sourceName'] as String;
    final filterName = request.arguments!['filterName'] as String;
    final filterIndex = request.arguments!['filterIndex'] as int;

    final result = await obs_mcp_server.ObsMcpServer().filtersSetIndex(
      sourceName: sourceName,
      filterName: filterName,
      filterIndex: filterIndex,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_filters_set_index: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsFiltersSetSettings(CallToolRequest request) async {
  try {
    final sourceName = request.arguments!['sourceName'] as String;
    final filterName = request.arguments!['filterName'] as String;
    final filterSettings = request.arguments!['filterSettings'] as dynamic;
    final overlay = request.arguments?['overlay'] as bool?;

    final result = await obs_mcp_server.ObsMcpServer().filtersSetSettings(
      sourceName: sourceName,
      filterName: filterName,
      filterSettings: filterSettings,
      overlay: overlay,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_filters_set_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsFiltersSetEnabled(CallToolRequest request) async {
  try {
    final sourceName = request.arguments!['sourceName'] as String;
    final filterName = request.arguments!['filterName'] as String;
    final filterEnabled = request.arguments!['filterEnabled'] as bool;

    final result = await obs_mcp_server.ObsMcpServer().filtersSetEnabled(
      sourceName: sourceName,
      filterName: filterName,
      filterEnabled: filterEnabled,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_filters_set_enabled: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsList(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().outputsList();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsGetStatus(CallToolRequest request) async {
  try {
    final outputName = request.arguments!['outputName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().outputsGetStatus(
      outputName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_get_status: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsGetSettings(CallToolRequest request) async {
  try {
    final outputName = request.arguments!['outputName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().outputsGetSettings(
      outputName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_get_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsOutputsSetSettings(CallToolRequest request) async {
  try {
    final outputName = request.arguments!['outputName'] as String;
    final outputSettings = request.arguments!['outputSettings'] as dynamic;

    final result = await obs_mcp_server.ObsMcpServer().outputsSetSettings(
      outputName: outputName,
      outputSettings: outputSettings,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_outputs_set_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsGetAudioBalance(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().inputsGetAudioBalance(
      inputName: inputName,
      inputUuid: inputUuid,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_get_audio_balance: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsSetAudioBalance(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final inputAudioBalance = request.arguments!['inputAudioBalance'] as double;

    final result = await obs_mcp_server.ObsMcpServer().inputsSetAudioBalance(
      inputName: inputName,
      inputUuid: inputUuid,
      inputAudioBalance: inputAudioBalance,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_set_audio_balance: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsGetAudioSyncOffset(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().inputsGetAudioSyncOffset(
      inputName: inputName,
      inputUuid: inputUuid,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_get_audio_sync_offset: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsSetAudioSyncOffset(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final inputAudioSyncOffset =
        request.arguments!['inputAudioSyncOffset'] as int;

    final result = await obs_mcp_server.ObsMcpServer().inputsSetAudioSyncOffset(
      inputName: inputName,
      inputUuid: inputUuid,
      inputAudioSyncOffset: inputAudioSyncOffset,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_set_audio_sync_offset: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsGetAudioMonitorType(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;

    final result = await obs_mcp_server.ObsMcpServer()
        .inputsGetAudioMonitorType(inputName: inputName, inputUuid: inputUuid);
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_get_audio_monitor_type: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsSetAudioMonitorType(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final monitorType = request.arguments!['monitorType'] as int;

    final result = await obs_mcp_server.ObsMcpServer()
        .inputsSetAudioMonitorType(
          inputName: inputName,
          inputUuid: inputUuid,
          monitorType: monitorType,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_set_audio_monitor_type: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsGetAudioMonitorEnabled(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;

    final result = await obs_mcp_server.ObsMcpServer()
        .inputsGetAudioMonitorEnabled(
          inputName: inputName,
          inputUuid: inputUuid,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_get_audio_monitor_enabled: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsSetAudioMonitorEnabled(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final monitorEnabled = request.arguments!['monitorEnabled'] as bool;

    final result = await obs_mcp_server.ObsMcpServer()
        .inputsSetAudioMonitorEnabled(
          inputName: inputName,
          inputUuid: inputUuid,
          monitorEnabled: monitorEnabled,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_set_audio_monitor_enabled: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsGetAudioTracks(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().inputsGetAudioTracks(
      inputName: inputName,
      inputUuid: inputUuid,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_get_audio_tracks: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsSetAudioTracks(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final inputAudioTracks = request.arguments!['inputAudioTracks'] as int;

    final result = await obs_mcp_server.ObsMcpServer().inputsSetAudioTracks(
      inputName: inputName,
      inputUuid: inputUuid,
      inputAudioTracks: inputAudioTracks,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_set_audio_tracks: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsGetPropertiesListItems(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final propertyName = request.arguments!['propertyName'] as String;

    final result = await obs_mcp_server.ObsMcpServer()
        .inputsGetPropertiesListItems(
          inputName: inputName,
          inputUuid: inputUuid,
          propertyName: propertyName,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_get_properties_list_items: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsInputsPressPropertiesButton(
  CallToolRequest request,
) async {
  try {
    final inputName = request.arguments?['inputName'] as String?;
    final inputUuid = request.arguments?['inputUuid'] as String?;
    final propertyName = request.arguments!['propertyName'] as String;

    final result = await obs_mcp_server.ObsMcpServer()
        .inputsPressPropertiesButton(
          inputName: inputName,
          inputUuid: inputUuid,
          propertyName: propertyName,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_inputs_press_properties_button: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsGetSource(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments?['sceneName'] as String?;
    final sceneUuid = request.arguments?['sceneUuid'] as String?;
    final sceneItemId = request.arguments!['sceneItemId'] as int;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsGetSource(
      sceneName: sceneName,
      sceneUuid: sceneUuid,
      sceneItemId: sceneItemId,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_get_source: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsGetPrivateSettings(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments?['sceneName'] as String?;
    final sceneUuid = request.arguments?['sceneUuid'] as String?;
    final sceneItemId = request.arguments!['sceneItemId'] as int;

    final result = await obs_mcp_server.ObsMcpServer()
        .sceneItemsGetPrivateSettings(
          sceneName: sceneName,
          sceneUuid: sceneUuid,
          sceneItemId: sceneItemId,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_get_private_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsSetPrivateSettings(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments?['sceneName'] as String?;
    final sceneUuid = request.arguments?['sceneUuid'] as String?;
    final sceneItemId = request.arguments!['sceneItemId'] as int;
    final sceneItemSettings =
        request.arguments!['sceneItemSettings'] as dynamic;

    final result = await obs_mcp_server.ObsMcpServer()
        .sceneItemsSetPrivateSettings(
          sceneName: sceneName,
          sceneUuid: sceneUuid,
          sceneItemId: sceneItemId,
          sceneItemSettings: sceneItemSettings,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_set_private_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConnectionStatus(CallToolRequest request) async {
  try {
    final result = obs_mcp_server.ObsMcpServer().connectionStatus();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_connection_status: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConnectionPing(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().connectionPing();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_connection_ping: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsEventsSubscribe(CallToolRequest request) async {
  try {
    final mask = request.arguments?['mask'] as int?;
    final subscriptions = request.arguments?['subscriptions'] as List<String>?;

    final result = await obs_mcp_server.ObsMcpServer().eventsSubscribe(
      mask: mask,
      subscriptions: subscriptions,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_events_subscribe: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsWaitForEvent(CallToolRequest request) async {
  try {
    final eventType = request.arguments!['eventType'] as String;
    final timeoutMs = request.arguments?['timeoutMs'] as int?;

    final result = await obs_mcp_server.ObsMcpServer().waitForEvent(
      eventType: eventType,
      timeoutMs: timeoutMs,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_wait_for_event: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsClientSleep(CallToolRequest request) async {
  try {
    final ms = request.arguments!['ms'] as int;

    final result = await obs_mcp_server.ObsMcpServer().clientSleep(ms: ms);
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_client_sleep: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsAnimateTransform(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sceneItemId = request.arguments!['sceneItemId'] as int;
    final durationMs = request.arguments!['durationMs'] as int;
    final targetPositionX = request.arguments?['targetPositionX'] as dynamic;
    final targetPositionY = request.arguments?['targetPositionY'] as dynamic;
    final targetScaleX = request.arguments?['targetScaleX'] as dynamic;
    final targetScaleY = request.arguments?['targetScaleY'] as dynamic;
    final targetRotation = request.arguments?['targetRotation'] as dynamic;
    final targetCropLeft = request.arguments?['targetCropLeft'] as int?;
    final targetCropTop = request.arguments?['targetCropTop'] as int?;
    final targetCropRight = request.arguments?['targetCropRight'] as int?;
    final targetCropBottom = request.arguments?['targetCropBottom'] as int?;
    final frameRate = request.arguments?['frameRate'] as int?;
    final easing = request.arguments?['easing'] as String?;
    final restoreOnComplete = request.arguments?['restoreOnComplete'] as bool?;

    final result = await obs_mcp_server.ObsMcpServer()
        .sceneItemsAnimateTransform(
          sceneName: sceneName,
          sceneItemId: sceneItemId,
          durationMs: durationMs,
          targetPositionX: targetPositionX,
          targetPositionY: targetPositionY,
          targetScaleX: targetScaleX,
          targetScaleY: targetScaleY,
          targetRotation: targetRotation,
          targetCropLeft: targetCropLeft,
          targetCropTop: targetCropTop,
          targetCropRight: targetCropRight,
          targetCropBottom: targetCropBottom,
          frameRate: frameRate,
          easing: easing,
          restoreOnComplete: restoreOnComplete,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_animate_transform: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigGetPersistentData(
  CallToolRequest request,
) async {
  try {
    final realm = request.arguments!['realm'] as String;
    final slotName = request.arguments!['slotName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().configGetPersistentData(
      realm: realm,
      slotName: slotName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_get_persistent_data: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigSetPersistentData(
  CallToolRequest request,
) async {
  try {
    final realm = request.arguments!['realm'] as String;
    final slotName = request.arguments!['slotName'] as String;
    final slotValue = request.arguments!['slotValue'] as dynamic;

    final result = await obs_mcp_server.ObsMcpServer().configSetPersistentData(
      realm: realm,
      slotName: slotName,
      slotValue: slotValue,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_set_persistent_data: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigSceneCollectionList(
  CallToolRequest request,
) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer()
        .configSceneCollectionList();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_scene_collection_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigSetCurrentSceneCollection(
  CallToolRequest request,
) async {
  try {
    final sceneCollectionName =
        request.arguments!['sceneCollectionName'] as String;

    final result = await obs_mcp_server.ObsMcpServer()
        .configSetCurrentSceneCollection(sceneCollectionName);
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_set_current_scene_collection: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigCreateSceneCollection(
  CallToolRequest request,
) async {
  try {
    final sceneCollectionName =
        request.arguments!['sceneCollectionName'] as String;

    final result = await obs_mcp_server.ObsMcpServer()
        .configCreateSceneCollection(sceneCollectionName);
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_create_scene_collection: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigProfileList(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().configProfileList();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_profile_list: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigSetCurrentProfile(
  CallToolRequest request,
) async {
  try {
    final profileName = request.arguments!['profileName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().configSetCurrentProfile(
      profileName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_set_current_profile: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigCreateProfile(
  CallToolRequest request,
) async {
  try {
    final profileName = request.arguments!['profileName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().configCreateProfile(
      profileName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_create_profile: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigRemoveProfile(
  CallToolRequest request,
) async {
  try {
    final profileName = request.arguments!['profileName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().configRemoveProfile(
      profileName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_remove_profile: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigGetProfileParameter(
  CallToolRequest request,
) async {
  try {
    final parameterCategory = request.arguments!['parameterCategory'] as String;
    final parameterName = request.arguments!['parameterName'] as String;

    final result = await obs_mcp_server.ObsMcpServer()
        .configGetProfileParameter(
          parameterCategory: parameterCategory,
          parameterName: parameterName,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_get_profile_parameter: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigSetProfileParameter(
  CallToolRequest request,
) async {
  try {
    final parameterCategory = request.arguments!['parameterCategory'] as String;
    final parameterName = request.arguments!['parameterName'] as String;
    final parameterValue = request.arguments!['parameterValue'] as String;

    final result = await obs_mcp_server.ObsMcpServer()
        .configSetProfileParameter(
          parameterCategory: parameterCategory,
          parameterName: parameterName,
          parameterValue: parameterValue,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_set_profile_parameter: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigSetVideoSettings(
  CallToolRequest request,
) async {
  try {
    final fpsNumerator = request.arguments?['fpsNumerator'] as int?;
    final fpsDenominator = request.arguments?['fpsDenominator'] as int?;
    final baseWidth = request.arguments?['baseWidth'] as int?;
    final baseHeight = request.arguments?['baseHeight'] as int?;
    final outputWidth = request.arguments?['outputWidth'] as int?;
    final outputHeight = request.arguments?['outputHeight'] as int?;

    final result = await obs_mcp_server.ObsMcpServer().configSetVideoSettings(
      fpsNumerator: fpsNumerator,
      fpsDenominator: fpsDenominator,
      baseWidth: baseWidth,
      baseHeight: baseHeight,
      outputWidth: outputWidth,
      outputHeight: outputHeight,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_set_video_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigSetStreamServiceSettings(
  CallToolRequest request,
) async {
  try {
    final streamServiceType = request.arguments!['streamServiceType'] as String;
    final streamServiceSettings =
        request.arguments!['streamServiceSettings'] as dynamic;

    final result = await obs_mcp_server.ObsMcpServer()
        .configSetStreamServiceSettings(
          streamServiceType: streamServiceType,
          streamServiceSettings: streamServiceSettings,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_set_stream_service_settings: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsConfigSetRecordDirectory(
  CallToolRequest request,
) async {
  try {
    final recordDirectory = request.arguments!['recordDirectory'] as String;

    final result = await obs_mcp_server.ObsMcpServer().configSetRecordDirectory(
      recordDirectory,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_config_set_record_directory: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsRecordCreateChapter(
  CallToolRequest request,
) async {
  try {
    final chapterName = request.arguments?['chapterName'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().recordCreateChapter(
      chapterName: chapterName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_record_create_chapter: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsRecordSplitFile(CallToolRequest request) async {
  try {
    final result = await obs_mcp_server.ObsMcpServer().recordSplitFile();
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_record_split_file: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsGetBlendMode(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sceneItemId = request.arguments!['sceneItemId'] as int;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsGetBlendMode(
      sceneName: sceneName,
      sceneItemId: sceneItemId,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_get_blend_mode: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsSetBlendMode(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sceneItemId = request.arguments!['sceneItemId'] as int;
    final sceneItemBlendMode =
        request.arguments!['sceneItemBlendMode'] as String;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsSetBlendMode(
      sceneName: sceneName,
      sceneItemId: sceneItemId,
      sceneItemBlendMode: sceneItemBlendMode,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_set_blend_mode: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsGetIndex(CallToolRequest request) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sceneItemId = request.arguments!['sceneItemId'] as int;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsGetIndex(
      sceneName: sceneName,
      sceneItemId: sceneItemId,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_get_index: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsSceneItemsSetIndex(CallToolRequest request) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final sceneItemId = request.arguments!['sceneItemId'] as int;
    final sceneItemIndex = request.arguments!['sceneItemIndex'] as int;

    final result = await obs_mcp_server.ObsMcpServer().sceneItemsSetIndex(
      sceneName: sceneName,
      sceneItemId: sceneItemId,
      sceneItemIndex: sceneItemIndex,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scene_items_set_index: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsScenesGetTransitionOverride(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;

    final result = await obs_mcp_server.ObsMcpServer()
        .scenesGetSceneTransitionOverride(sceneName);
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scenes_get_transition_override: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsScenesSetTransitionOverride(
  CallToolRequest request,
) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final transitionName = request.arguments?['transitionName'] as String?;
    final transitionDuration = request.arguments?['transitionDuration'] as int?;

    final result = await obs_mcp_server.ObsMcpServer()
        .scenesSetSceneTransitionOverride(
          sceneName,
          transitionName: transitionName,
          transitionDuration: transitionDuration,
        );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scenes_set_transition_override: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsScenesRemove(CallToolRequest request) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().scenesRemove(sceneName);
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scenes_remove: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsScenesSetName(CallToolRequest request) async {
  try {
    final sceneName = request.arguments!['sceneName'] as String;
    final newSceneName = request.arguments!['newSceneName'] as String;

    final result = await obs_mcp_server.ObsMcpServer().scenesSetName(
      sceneName,
      newSceneName: newSceneName,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_scenes_set_name: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsTransitionsSetTBar(CallToolRequest request) async {
  try {
    final position = request.arguments!['position'] as double;
    final release = request.arguments?['release'] as bool?;

    final result = await obs_mcp_server.ObsMcpServer().transitionsSetTBarCompat(
      position: position,
      release: release,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_transitions_set_t_bar: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsUiOpenSourceProjector(
  CallToolRequest request,
) async {
  try {
    final sourceName = request.arguments!['sourceName'] as String;
    final monitorIndex = request.arguments?['monitorIndex'] as int?;
    final projectorGeometry =
        request.arguments?['projectorGeometry'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().uiOpenSourceProjector(
      sourceName,
      monitorIndex: monitorIndex,
      projectorGeometry: projectorGeometry,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_ui_open_source_projector: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

FutureOr<CallToolResult> _obsUiOpenVideoMixProjector(
  CallToolRequest request,
) async {
  try {
    final videoMixType = request.arguments!['videoMixType'] as String;
    final monitorIndex = request.arguments?['monitorIndex'] as int?;
    final projectorGeometry =
        request.arguments?['projectorGeometry'] as String?;

    final result = await obs_mcp_server.ObsMcpServer().uiOpenVideoMixProjector(
      videoMixType,
      monitorIndex: monitorIndex,
      projectorGeometry: projectorGeometry,
    );
    return CallToolResult(
      content: [TextContent(text: _serializeResult(result))],
    );
  } catch (e, st) {
    if (_logErrors) {
      logError('[easy_api] obs_ui_open_video_mix_projector: $e');
      logError(st.toString());
    }
    return CallToolResult(
      content: [
        TextContent(text: 'An error occurred while processing the request.'),
      ],
      isError: true,
    );
  }
}

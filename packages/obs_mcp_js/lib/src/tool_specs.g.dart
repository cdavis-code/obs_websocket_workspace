// GENERATED FILE - DO NOT EDIT.
// Produced by scripts/gen_mcp_js.dart from /Users/chrisdavis/projects/my/obs_websocket_workspace/packages/obs_mcp/lib/src/obs_mcp_server.mcp.dart.

const List<Map<String, dynamic>> codeModeToolSpecs = <Map<String, dynamic>>[
  <String, dynamic>{
    'name': 'obs_connect',
    'description':
        'Connect to an OBS WebSocket server (ws:// or wss://) and authenticate. Required before any other tool can be invoked.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{'name': 'url', 'type': 'string', 'required': true},
      <String, dynamic>{
        'name': 'password',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'timeoutSeconds',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'autoReconnect',
        'type': 'boolean',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_disconnect',
    'description': 'Close the active OBS WebSocket connection.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_is_connected',
    'description': 'Return whether a live OBS WebSocket connection is held.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_send_raw',
    'description':
        'Send a raw OBS WebSocket request (requestType + optional data map) and return the response payload. Use this for requests that are not exposed directly as tools.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'requestType',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'requestData',
        'type': 'object',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_general_version',
    'description': 'Return OBS Studio + obs-websocket version information.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_general_stats',
    'description': 'Return OBS runtime statistics (cpu, memory, frame rate).',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_general_hotkeys',
    'description': 'Return the names of every registered hotkey in OBS.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_general_trigger_hotkey',
    'description': 'Trigger a hotkey by its registered name.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'hotkeyName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_general_sleep',
    'description':
        'Sleep for a duration in milliseconds or frames (executed server-side).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sleepMillis',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sleepFrames',
        'type': 'number',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_general_broadcast_custom_event',
    'description': 'Broadcast a custom JSON event to all connected clients.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'eventData',
        'type': 'object',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scenes_list',
    'description':
        'Return all scenes plus the current program and preview scene.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_scenes_group_list',
    'description': 'Return the names of all groups in OBS.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_scenes_get_current_program',
    'description': 'Return the name of the scene currently on the program bus.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_scenes_set_current_program',
    'description': 'Set the program scene to the given sceneName.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scenes_get_current_preview',
    'description':
        'Return the name of the preview scene (studio mode only). Throws if studio mode is disabled.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_scenes_set_current_preview',
    'description': 'Set the preview scene (studio mode only).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scenes_create',
    'description': 'Create a new scene with the given name.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_list',
    'description': 'List the scene items (sources) contained in a scene.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_group_list',
    'description': 'List the scene items contained in a group.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_get_id',
    'description':
        'Return the numeric sceneItemId for a source placed in a given scene.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_get_enabled',
    'description':
        'Return whether a scene item is currently enabled (visible).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_set_enabled',
    'description': 'Show or hide a scene item by id.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemEnabled',
        'type': 'boolean',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_get_locked',
    'description': 'Return whether a scene item is locked (uneditable).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_set_locked',
    'description': 'Lock or unlock a scene item by id.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemLocked',
        'type': 'boolean',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_set_transform',
    'description':
        'Set the transform properties (position, scale, rotation, crop, alignment, bounds) for a scene item. Only provide the fields you want to change. Returns the new transform as a flat object.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
      <String, dynamic>{
        'name': 'positionX',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'positionY',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{'name': 'scaleX', 'type': 'number', 'required': false},
      <String, dynamic>{'name': 'scaleY', 'type': 'number', 'required': false},
      <String, dynamic>{
        'name': 'rotation',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'cropLeft',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{'name': 'cropTop', 'type': 'number', 'required': false},
      <String, dynamic>{
        'name': 'cropRight',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'cropBottom',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'alignment',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'boundsType',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'boundsAlignment',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'boundsWidth',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'boundsHeight',
        'type': 'number',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_get_blend_method',
    'description':
        'Return the blend method of a scene item (OBS_BLEND_METHOD_DEFAULT or OBS_BLEND_METHOD_SRGB_OFF).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sceneUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'canvasUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_set_blend_method',
    'description': 'Set the blend method of a scene item.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sceneUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'canvasUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemBlendMethod',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_list',
    'description':
        'List all inputs in OBS. Provide inputKind to filter to a single kind.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputKind',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_kind_list',
    'description': 'Return the list of available input kinds on this OBS.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'unversioned',
        'type': 'boolean',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_special',
    'description': 'Return the names of OBS special inputs (mic/aux/etc.).',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_inputs_get_mute',
    'description': 'Return whether an input is currently muted.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_set_mute',
    'description': 'Mute or unmute an input (by name or uuid).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputMuted',
        'type': 'boolean',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_toggle_mute',
    'description': 'Toggle mute on an input and return the new muted state.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_get_volume',
    'description': 'Return the volume of an input as both multiplier and dB.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_get_settings',
    'description': 'Return the current settings payload for an input.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_set_settings',
    'description': 'Overwrite or merge an input settings payload.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputSettings',
        'type': 'object',
        'required': true,
      },
      <String, dynamic>{
        'name': 'overlay',
        'type': 'boolean',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_set_name',
    'description': 'Rename an input.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'newInputName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_create',
    'description': 'Create a new input as a scene item inside a scene.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sceneUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'inputKind',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'inputSettings',
        'type': 'object',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sceneItemEnabled',
        'type': 'boolean',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_remove',
    'description': 'Delete an input by name or uuid.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_stream_status',
    'description': 'Return the current streaming status.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_stream_start',
    'description': 'Start the active streaming output.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_stream_stop',
    'description': 'Stop the active streaming output.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_stream_toggle',
    'description': 'Toggle streaming. Returns the resulting active state.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_stream_send_caption',
    'description': 'Send a caption line to the active stream.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'captionText',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_record_status',
    'description': 'Return the current recording status.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_record_start',
    'description': 'Start a new recording.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_record_stop',
    'description':
        'Stop the current recording and return the resulting file path.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_record_toggle',
    'description': 'Toggle recording on/off.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_record_pause',
    'description': 'Pause the active recording.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_record_resume',
    'description': 'Resume a paused recording.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_record_toggle_pause',
    'description': 'Toggle pause state of the active recording.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_outputs_virtual_cam_status',
    'description': 'Return whether the virtual camera output is active.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_outputs_virtual_cam_toggle',
    'description': 'Toggle the virtual camera output. Returns new state.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_outputs_virtual_cam_start',
    'description': 'Start the virtual camera output.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_outputs_virtual_cam_stop',
    'description': 'Stop the virtual camera output.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_outputs_replay_buffer_status',
    'description': 'Return whether the replay buffer is currently active.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_outputs_replay_buffer_toggle',
    'description': 'Toggle the replay buffer. Returns the new active state.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_outputs_replay_buffer_start',
    'description': 'Start the replay buffer.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'outputName',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_outputs_replay_buffer_stop',
    'description': 'Stop the replay buffer.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'outputName',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_outputs_replay_buffer_save',
    'description': 'Flush the replay buffer contents to a replay file.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'outputName',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_outputs_toggle',
    'description': 'Toggle a named OBS output. Returns the new active state.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'outputName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_outputs_start',
    'description': 'Start a named OBS output.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'outputName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_outputs_stop',
    'description': 'Stop a named OBS output.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'outputName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_config_record_directory',
    'description': 'Return the current recording directory.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_config_stream_service_settings',
    'description': 'Return the active streaming service name + settings.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_ui_studio_mode_enabled',
    'description': 'Return whether OBS studio mode is currently enabled.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_ui_set_studio_mode',
    'description': 'Enable or disable OBS studio mode.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{'name': 'enabled', 'type': 'boolean', 'required': true},
    ],
  },
  <String, dynamic>{
    'name': 'obs_ui_open_input_properties',
    'description':
        'Open the properties dialog window in the OBS UI for the given input.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_ui_open_input_filters',
    'description': 'Open the filters dialog in the OBS UI for the given input.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_ui_open_input_interact',
    'description':
        'Open the interact dialog in the OBS UI for the given input.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_ui_monitor_list',
    'description': 'Return the list of connected monitors.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_transitions_trigger_studio',
    'description':
        'Trigger the studio-mode transition from the preview scene to program.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_transitions_kind_list',
    'description': 'Return the list of all available transition kinds.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_transitions_scene_list',
    'description':
        'Return the list of all scene transitions configured in OBS.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_transitions_get_current',
    'description': 'Return information about the current scene transition.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_transitions_set_current',
    'description': 'Set the current scene transition by name.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'transitionName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_transitions_set_duration',
    'description':
        'Set the duration of the current scene transition in milliseconds (50-20000).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{'name': 'duration', 'type': 'number', 'required': true},
    ],
  },
  <String, dynamic>{
    'name': 'obs_transitions_set_settings',
    'description': 'Set the settings of the current scene transition.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'transitionSettings',
        'type': 'object',
        'required': true,
      },
      <String, dynamic>{
        'name': 'overlay',
        'type': 'boolean',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_transitions_get_cursor',
    'description':
        'Return the cursor position (0.0-1.0) of the current scene transition.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_transitions_set_tbar',
    'description':
        'Set the T-Bar position (0.0-1.0). Requires Studio Mode to be enabled.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{'name': 'position', 'type': 'number', 'required': true},
      <String, dynamic>{
        'name': 'release',
        'type': 'boolean',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_sources_get_active',
    'description':
        'Return whether a source is active (shown in preview/program) and visible.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_sources_get_screenshot',
    'description':
        'Get a Base64-encoded screenshot of a source. Returns image data as Base64 string.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'imageFormat',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'imageWidth',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'imageHeight',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'compressionQuality',
        'type': 'number',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_sources_save_screenshot',
    'description':
        'Save a screenshot of a source to a file path on the filesystem.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{'name': 'filePath', 'type': 'string', 'required': true},
      <String, dynamic>{
        'name': 'imageFormat',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'imageWidth',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'imageHeight',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'compressionQuality',
        'type': 'number',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_sources_get_private_settings',
    'description':
        'Return the private settings of a source (e.g., global audio devices).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sourceUuid',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_sources_set_private_settings',
    'description':
        'Set the private settings of a source (e.g., global audio devices).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sourceUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sourceSettings',
        'type': 'object',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_media_inputs_get_status',
    'description':
        'Return the status of a media input (state, duration, cursor, etc.).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_media_inputs_set_cursor',
    'description':
        'Set the cursor position (in milliseconds) of a media input.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'mediaCursor',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_media_inputs_offset_cursor',
    'description':
        'Offset the current cursor position of a media input by the specified value (in milliseconds).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'mediaCursorOffset',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_media_inputs_trigger_action',
    'description':
        'Trigger an action on a media input (play, pause, stop, restart, next, previous).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'mediaAction',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_get_deinterlace_mode',
    'description':
        'Return the deinterlace mode of an input (none, discard, retro, etc.).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_set_deinterlace_mode',
    'description':
        'Set the deinterlace mode of an input (none, discard, retro, etc.).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'deinterlaceMode',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_get_deinterlace_field_order',
    'description': 'Return the deinterlace field order of an input.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_set_deinterlace_field_order',
    'description': 'Set the deinterlace field order of an input.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'deinterlaceFieldOrder',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_set_volume',
    'description': 'Set the volume of an input (0.0-1.0 multiplier).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputVolume',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_get_default_settings',
    'description':
        'Return the default settings for a given input kind (before customization).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputKind',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_general_call_vendor_request',
    'description':
        'Call a request registered to a third-party vendor/plugin (e.g., obs-browser).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'vendorName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'requestType',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'requestData',
        'type': 'object',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_general_trigger_hotkey_by_key',
    'description':
        'Trigger a hotkey using a key sequence (e.g., Ctrl+Shift+A).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{'name': 'keyId', 'type': 'string', 'required': true},
      <String, dynamic>{
        'name': 'keyModifiersShift',
        'type': 'boolean',
        'required': false,
      },
      <String, dynamic>{
        'name': 'keyModifiersCtrl',
        'type': 'boolean',
        'required': false,
      },
      <String, dynamic>{
        'name': 'keyModifiersAlt',
        'type': 'boolean',
        'required': false,
      },
      <String, dynamic>{
        'name': 'keyModifiersCmd',
        'type': 'boolean',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_create',
    'description': 'Add an existing source as a new scene item in a scene.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemEnabled',
        'type': 'boolean',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_duplicate',
    'description':
        'Duplicate a scene item, copying it to the same or a different scene.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
      <String, dynamic>{
        'name': 'destinationSceneName',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_remove',
    'description':
        'Remove a scene item from a scene (does not delete the source).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_get_transform',
    'description':
        'Return the transform properties of a scene item as flat top-level fields (positionX, positionY, scaleX, scaleY, rotation, cropLeft, cropTop, cropRight, cropBottom, alignment, boundsType, boundsAlignment, boundsWidth, boundsHeight, sourceWidth, sourceHeight, width, height). Symmetric with set_transform.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_canvases_list',
    'description':
        'Return the list of all canvases configured in OBS (v5.7.0+).',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_video_settings',
    'description':
        'Return base/output canvas dimensions and FPS via the legacy GetVideoSettings request. Works on every OBS WebSocket v5+ build (use this on builds older than v5.7.0 where canvases_list errors).',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_filters_kind_list',
    'description': 'Return the list of all available source filter kinds.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_filters_list',
    'description': 'Return the list of filters applied to a source.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_filters_default_settings',
    'description': 'Return the default settings for a given filter kind.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'filterKind',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_filters_create',
    'description': 'Create a new filter and apply it to a source.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'filterName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'filterKind',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'filterSettings',
        'type': 'object',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_filters_remove',
    'description': 'Remove a filter from a source.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'filterName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_filters_rename',
    'description': 'Rename a filter on a source.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'filterName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'newFilterName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_filters_get',
    'description': 'Return information about a specific filter on a source.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'filterName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_filters_set_index',
    'description': 'Set the index position (order) of a filter on a source.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'filterName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'filterIndex',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_filters_set_settings',
    'description': 'Set or merge the settings of a filter on a source.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'filterName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'filterSettings',
        'type': 'object',
        'required': true,
      },
      <String, dynamic>{
        'name': 'overlay',
        'type': 'boolean',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_filters_set_enabled',
    'description': 'Enable or disable a filter on a source.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'filterName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'filterEnabled',
        'type': 'boolean',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_outputs_list',
    'description': 'Return the list of all available outputs in OBS.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_outputs_get_status',
    'description': 'Return the status of a named output.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'outputName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_outputs_get_settings',
    'description': 'Return the settings of a named output.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'outputName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_outputs_set_settings',
    'description': 'Set the settings of a named output.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'outputName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'outputSettings',
        'type': 'object',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_get_audio_balance',
    'description': 'Return the audio balance (left-right) of an input.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_set_audio_balance',
    'description':
        'Set the audio balance of an input (0.0 = left, 1.0 = right, 0.5 = center).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputAudioBalance',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_get_audio_sync_offset',
    'description': 'Return the audio sync offset of an input in milliseconds.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_set_audio_sync_offset',
    'description': 'Set the audio sync offset of an input in milliseconds.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputAudioSyncOffset',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_get_audio_monitor_type',
    'description':
        'Return the audio monitor type of an input (none, monitor only, monitor and output).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_set_audio_monitor_type',
    'description':
        'Set the audio monitor type of an input (0 = none, 1 = monitor only, 2 = monitor and output).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'monitorType',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_get_audio_monitor_enabled',
    'description': 'Return whether audio monitoring is enabled for an input.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_set_audio_monitor_enabled',
    'description': 'Enable or disable audio monitoring for an input.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'monitorEnabled',
        'type': 'boolean',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_get_audio_tracks',
    'description': 'Return the audio track bitmask of an input.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_set_audio_tracks',
    'description':
        'Set the audio tracks of an input (bitmask: 1=track1, 2=track2, 4=track3, etc.).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputAudioTracks',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_get_properties_list_items',
    'description':
        'Return the items of a list property from an input\'s properties dialog.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'propertyName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_inputs_press_properties_button',
    'description': 'Press a button property in an input\'s properties dialog.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'inputName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'inputUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'propertyName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_get_source',
    'description': 'Return the source name for a given scene item.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sceneUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_get_private_settings',
    'description': 'Return the private settings of a scene item.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sceneUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_set_private_settings',
    'description': 'Set the private settings of a scene item.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sceneUuid',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemSettings',
        'type': 'object',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_connection_status',
    'description':
        'Return the current OBS WebSocket connection state (disconnected | connecting | connected | reconnecting | failed) plus the negotiated RPC version when available.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_connection_ping',
    'description':
        'Round-trip a GetVersion request and return latency in ms. Use this as a cheap liveness probe before issuing batched commands.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_events_subscribe',
    'description':
        'Update the active OBS event subscription mask. Accepts either an integer bitmask or a list of subscription names (general, config, scenes, inputs, transitions, filters, outputs, sceneItems, mediaInputs, vendors, ui, canvases, all, inputVolumeMeters, inputActiveStateChanged, inputShowStateChanged, sceneItemTransformChanged). Required before wait_for_event for any event type that is not in the default subscription set.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{'name': 'mask', 'type': 'number', 'required': false},
      <String, dynamic>{
        'name': 'subscriptions',
        'type': 'array',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_wait_for_event',
    'description':
        'Wait for the next OBS event whose eventType matches the given name (e.g. RecordStateChanged, SceneItemTransformChanged). Times out after timeoutMs (default 30000). The caller MUST have subscribed to the relevant event group first via events_subscribe.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'eventType',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'timeoutMs',
        'type': 'number',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_client_sleep',
    'description':
        'Pause server-side for the requested number of milliseconds. Prefer this over setTimeout/Promise inside execute() JS so the sandbox subprocess stays idle while the MCP host holds the wall clock. Maximum 25000ms per call to leave headroom under the sandbox timeout.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{'name': 'ms', 'type': 'number', 'required': true},
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_animate_transform',
    'description':
        'Smoothly animate a scene item transform from its current state to the supplied target over durationMs. Runs server-side at frameRate fps (clamped 1-60). Fields omitted from the target hold steady. Easing options: linear, easeIn, easeOut, easeInOut, easeOutBounce.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
      <String, dynamic>{
        'name': 'durationMs',
        'type': 'number',
        'required': true,
      },
      <String, dynamic>{
        'name': 'targetPositionX',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'targetPositionY',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'targetScaleX',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'targetScaleY',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'targetRotation',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'targetCropLeft',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'targetCropTop',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'targetCropRight',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'targetCropBottom',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'frameRate',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{'name': 'easing', 'type': 'string', 'required': false},
      <String, dynamic>{
        'name': 'restoreOnComplete',
        'type': 'boolean',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_config_get_persistent_data',
    'description': 'Get the value of a data slot from persistent storage.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{'name': 'realm', 'type': 'string', 'required': true},
      <String, dynamic>{'name': 'slotName', 'type': 'string', 'required': true},
    ],
  },
  <String, dynamic>{
    'name': 'obs_config_set_persistent_data',
    'description': 'Set the value of a data slot in persistent storage.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{'name': 'realm', 'type': 'string', 'required': true},
      <String, dynamic>{'name': 'slotName', 'type': 'string', 'required': true},
      <String, dynamic>{
        'name': 'slotValue',
        'type': 'object',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_config_scene_collection_list',
    'description': 'Get a list of all scene collections.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_config_set_current_scene_collection',
    'description': 'Switch to a given scene collection by name.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneCollectionName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_config_create_scene_collection',
    'description': 'Create a new scene collection and switch to it.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneCollectionName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_config_profile_list',
    'description': 'Get a list of all profiles.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_config_set_current_profile',
    'description': 'Switch to a given profile by name.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'profileName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_config_create_profile',
    'description': 'Create a new profile and switch to it.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'profileName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_config_remove_profile',
    'description': 'Remove a profile from OBS.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'profileName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_config_get_profile_parameter',
    'description':
        'Get a parameter value from the current profile configuration.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'parameterCategory',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'parameterName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_config_set_profile_parameter',
    'description':
        'Set a parameter value in the current profile configuration.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'parameterCategory',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'parameterName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'parameterValue',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_config_set_video_settings',
    'description':
        'Set the current video settings (base resolution, output resolution, FPS).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'fpsNumerator',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'fpsDenominator',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'baseWidth',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'baseHeight',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'outputWidth',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'outputHeight',
        'type': 'number',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_config_set_stream_service_settings',
    'description': 'Set the stream service settings (stream destination).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'streamServiceType',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'streamServiceSettings',
        'type': 'object',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_config_set_record_directory',
    'description': 'Set the directory that the record output writes files to.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'recordDirectory',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_record_create_chapter',
    'description': 'Add a new chapter marker to the current recording file.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'chapterName',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_record_split_file',
    'description': 'Split the current recording file into a new file.',
    'parameters': <Map<String, dynamic>>[],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_get_blend_mode',
    'description':
        'Get the blend mode of a scene item (normal, additive, subtract, screen, multiply, lighten, darken).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_set_blend_mode',
    'description': 'Set the blend mode of a scene item.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemBlendMode',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_get_index',
    'description': 'Get the index position of a scene item in a scene.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scene_items_set_index',
    'description': 'Set the index position of a scene item in a scene.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemId',
        'type': 'number',
        'required': true,
      },
      <String, dynamic>{
        'name': 'sceneItemIndex',
        'type': 'number',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scenes_get_transition_override',
    'description': 'Get the scene transition override configured for a scene.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scenes_set_transition_override',
    'description':
        'Set the scene transition override for a scene (transitionName, transitionDuration).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'transitionName',
        'type': 'string',
        'required': false,
      },
      <String, dynamic>{
        'name': 'transitionDuration',
        'type': 'number',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scenes_remove',
    'description': 'Remove a scene from OBS.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_scenes_set_name',
    'description': 'Set the name of a scene (rename).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sceneName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'newSceneName',
        'type': 'string',
        'required': true,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_transitions_set_t_bar',
    'description': 'Set the T-Bar position (0.0-1.0). Requires Studio Mode.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{'name': 'position', 'type': 'number', 'required': true},
      <String, dynamic>{
        'name': 'release',
        'type': 'boolean',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_ui_open_source_projector',
    'description': 'Open a projector for a source.',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'sourceName',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'monitorIndex',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'projectorGeometry',
        'type': 'string',
        'required': false,
      },
    ],
  },
  <String, dynamic>{
    'name': 'obs_ui_open_video_mix_projector',
    'description':
        'Open a projector for a video mix (Preview, Program, Multiview).',
    'parameters': <Map<String, dynamic>>[
      <String, dynamic>{
        'name': 'videoMixType',
        'type': 'string',
        'required': true,
      },
      <String, dynamic>{
        'name': 'monitorIndex',
        'type': 'number',
        'required': false,
      },
      <String, dynamic>{
        'name': 'projectorGeometry',
        'type': 'string',
        'required': false,
      },
    ],
  },
];

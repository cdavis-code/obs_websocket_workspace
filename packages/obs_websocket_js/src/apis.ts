// GENERATED FILE - DO NOT EDIT.
// Produced by scripts/gen_apis.dart from the obs_websocket Dart
// request classes (lib/src/request/*.dart).

import type { ObsJsHandle, RequestResponse } from './types.js';

abstract class BaseApi {
  constructor(protected readonly handle: ObsJsHandle) {}

  protected async call<T = Record<string, any>>(
    command: string,
    args?: Record<string, any>,
  ): Promise<T> {
    const response = (await this.handle.send(
      command,
      args,
    )) as RequestResponse<T> | null;
    return (response?.responseData ?? {}) as T;
  }
}

// ── Canvas ──────────────────────────────────────────────────────────────────

export class CanvasesApi extends BaseApi {
  async getCanvasList(): Promise<Record<string, any>> {
    return this.call('GetCanvasList');
  }

}

// ── Config ──────────────────────────────────────────────────────────────────

export class ConfigApi extends BaseApi {
  async getPersistentData(realm: string, slotName: string): Promise<Record<string, any>> {
    return this.call('GetPersistentData', { realm, slotName });
  }

  async setPersistentData(realm: string, slotName: string, slotValue: any): Promise<void> {
    await this.call('SetPersistentData', { realm, slotName, slotValue });
  }

  async getSceneCollectionList(): Promise<Record<string, any>> {
    return this.call('GetSceneCollectionList');
  }

  async setCurrentSceneCollection(sceneCollectionName: string): Promise<void> {
    await this.call('SetCurrentSceneCollection', { sceneCollectionName });
  }

  async createSceneCollection(sceneCollectionName: string): Promise<void> {
    await this.call('CreateSceneCollection', { sceneCollectionName });
  }

  async getProfileList(): Promise<Record<string, any>> {
    return this.call('GetProfileList');
  }

  async setCurrentProfile(profileName: string): Promise<void> {
    await this.call('SetCurrentProfile', { profileName });
  }

  async createProfile(profileName: string): Promise<void> {
    await this.call('CreateProfile', { profileName });
  }

  async removeProfile(profileName: string): Promise<void> {
    await this.call('RemoveProfile', { profileName });
  }

  async getProfileParameter(parameterCategory: string, parameterName: string): Promise<Record<string, any>> {
    return this.call('GetProfileParameter', { parameterCategory, parameterName });
  }

  async setProfileParameter(parameterCategory: string, parameterName: string, parameterValue: string): Promise<void> {
    await this.call('SetProfileParameter', {
      parameterCategory,
      parameterName,
      parameterValue,
    });
  }

  async getVideoSettings(): Promise<Record<string, any>> {
    return this.call('GetVideoSettings');
  }

  async setVideoSettings(videoSettings: Record<string, any>): Promise<void> {
    await this.call('SetVideoSettings', videoSettings);
  }

  async getStreamServiceSettings(): Promise<Record<string, any>> {
    return this.call('GetStreamServiceSettings');
  }

  async setStreamServiceSettings(streamServiceType: string, streamServiceSettings: Record<string, any>): Promise<void> {
    await this.call('SetStreamServiceSettings', {
      streamServiceType,
      streamServiceSettings,
    });
  }

  async getRecordDirectory(): Promise<Record<string, any>> {
    return this.call('GetRecordDirectory');
  }

  async setRecordDirectory(recordDirectory: string): Promise<void> {
    await this.call('SetRecordDirectory', { recordDirectory });
  }

}

// ── Filters ─────────────────────────────────────────────────────────────────

export class FiltersApi extends BaseApi {
  async removeSourceFilter(filterName: string, sourceName?: string, sourceUuid?: string, canvasUuid?: string): Promise<void> {
    await this.call('RemoveSourceFilter', {
      sourceName,
      sourceUuid,
      canvasUuid,
      filterName,
    });
  }

  async setSourceFilterName(filterName: string, newFilterName: string, sourceName?: string, sourceUuid?: string, canvasUuid?: string): Promise<void> {
    await this.call('SetSourceFilterName', {
      sourceName,
      sourceUuid,
      canvasUuid,
      filterName,
      newFilterName,
    });
  }

  async setSourceFilterIndex(filterName: string, filterIndex: number, sourceName?: string, sourceUuid?: string, canvasUuid?: string): Promise<void> {
    await this.call('SetSourceFilterIndex', {
      sourceName,
      sourceUuid,
      canvasUuid,
      filterName,
      filterIndex,
    });
  }

  async setSourceFilterEnabled(filterName: string, filterEnabled: boolean, sourceName?: string, sourceUuid?: string, canvasUuid?: string): Promise<void> {
    await this.call('SetSourceFilterEnabled', {
      sourceName,
      sourceUuid,
      canvasUuid,
      filterName,
      filterEnabled,
    });
  }

  async getSourceFilterKindList(): Promise<Record<string, any>> {
    return this.call('GetSourceFilterKindList');
  }

  async getSourceFilterList(sourceName: string, sourceUuid?: string, canvasUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSourceFilterList', { sourceName, sourceUuid, canvasUuid });
  }

  async getSourceFilterDefaultSettings(filterKind: string): Promise<Record<string, any>> {
    return this.call('GetSourceFilterDefaultSettings', { filterKind });
  }

  async createSourceFilter(filterName: string, filterKind: string, sourceName?: string, sourceUuid?: string, canvasUuid?: string, filterSettings?: Record<string, any>): Promise<void> {
    await this.call('CreateSourceFilter', {
      sourceName,
      sourceUuid,
      canvasUuid,
      filterName,
      filterKind,
      filterSettings,
    });
  }

  async getSourceFilter(filterName: string, sourceName?: string, sourceUuid?: string, canvasUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSourceFilter', {
      sourceName,
      sourceUuid,
      canvasUuid,
      filterName,
    });
  }

  async setSourceFilterSettings(filterName: string, filterSettings: Record<string, any>, sourceName?: string, sourceUuid?: string, canvasUuid?: string, overlay?: boolean): Promise<void> {
    await this.call('SetSourceFilterSettings', {
      sourceName,
      sourceUuid,
      canvasUuid,
      filterName,
      filterSettings,
      overlay,
    });
  }

}

// ── General ─────────────────────────────────────────────────────────────────

export class GeneralApi extends BaseApi {
  async getVersion(): Promise<Record<string, any>> {
    return this.call('GetVersion');
  }

  async getStats(): Promise<Record<string, any>> {
    return this.call('GetStats');
  }

  async broadcastCustomEvent(arg: Record<string, any>): Promise<void> {
    await this.call('BroadcastCustomEvent', arg);
  }

  async callVendorRequest(vendorName: string, requestType: string, requestData?: Record<string, any>): Promise<Record<string, any>> {
    return this.call('CallVendorRequest', { vendorName, requestType, requestData });
  }

  async getHotkeyList(): Promise<Record<string, any>> {
    return this.call('GetHotkeyList');
  }

  async triggerHotkeyByName(hotkeyName: string): Promise<void> {
    await this.call('TriggerHotkeyByName', { hotkeyName });
  }

  async triggerHotkeyByKeySequence(keyId?: string, keyModifiers?: Record<string, any>): Promise<void> {
    await this.call('TriggerHotkeyByKeySequence', { keyId, keyModifiers });
  }

  async sleep(sleepMillis?: number, sleepFrames?: number): Promise<void> {
    await this.call('Sleep', { sleepMillis, sleepFrames });
  }

}

// ── Inputs ──────────────────────────────────────────────────────────────────

export class InputsApi extends BaseApi {
  async getInputList(inputKind: string): Promise<Record<string, any>> {
    return this.call('GetInputList', { inputKind });
  }

  async getInputKindList(unversioned: boolean = false): Promise<Record<string, any>> {
    return this.call('GetInputKindList', { unversioned });
  }

  async getSpecialInputs(): Promise<Record<string, any>> {
    return this.call('GetSpecialInputs');
  }

  async createInput(inputName: string, inputKind: string, sceneName?: string, sceneUuid?: string, canvasUuid?: string, inputSettings?: Record<string, any>, sceneItemEnabled?: boolean): Promise<Record<string, any>> {
    return this.call('CreateInput', {
      sceneName,
      sceneUuid,
      canvasUuid,
      inputName,
      inputKind,
      inputSettings,
      sceneItemEnabled,
    });
  }

  async removeInput(inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('RemoveInput', { inputName, inputUuid });
  }

  async setInputName(newInputName: string, inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('SetInputName', { inputName, inputUuid, newInputName });
  }

  async getInputDefaultSettings(inputKind: string): Promise<Record<string, any>> {
    return this.call('GetInputDefaultSettings', { inputKind });
  }

  async getInputSettings(inputName?: string, inputUuid?: string): Promise<Record<string, any>> {
    return this.call('GetInputSettings', { inputName, inputUuid });
  }

  async setInputSettings(inputSettings: Record<string, any>, inputName?: string, inputUuid?: string, overlay?: boolean): Promise<void> {
    await this.call('SetInputSettings', {
      inputName,
      inputUuid,
      inputSettings,
      overlay,
    });
  }

  async getInputMute(inputName: string): Promise<Record<string, any>> {
    return this.call('GetInputMute', { inputName });
  }

  async setInputMute(inputMuted: boolean, inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('SetInputMute', { inputName, inputUuid, inputMuted });
  }

  async toggleInputMute(inputName?: string, inputUuid?: string): Promise<Record<string, any>> {
    return this.call('ToggleInputMute', { inputName, inputUuid });
  }

  async getInputVolume(inputName?: string, inputUuid?: string): Promise<Record<string, any>> {
    return this.call('GetInputVolume', { inputName, inputUuid });
  }

  async getInputDeinterlaceMode(inputName?: string, inputUuid?: string): Promise<Record<string, any>> {
    return this.call('GetInputDeinterlaceMode', { inputName, inputUuid });
  }

  async setInputDeinterlaceMode(deinterlaceMode: string, inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('SetInputDeinterlaceMode', {
      inputName,
      inputUuid,
      inputDeinterlaceMode: deinterlaceMode,
    });
  }

  async getInputDeinterlaceFieldOrder(inputName?: string, inputUuid?: string): Promise<Record<string, any>> {
    return this.call('GetInputDeinterlaceFieldOrder', { inputName, inputUuid });
  }

  async setInputDeinterlaceFieldOrder(deinterlaceFieldOrder: string, inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('SetInputDeinterlaceFieldOrder', {
      inputName,
      inputUuid,
      inputDeinterlaceFieldOrder: deinterlaceFieldOrder,
    });
  }

  async setInputVolume(inputVolume: number, inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('SetInputVolume', { inputName, inputUuid, inputVolume });
  }

  async getInputAudioBalance(inputName?: string, inputUuid?: string): Promise<Record<string, any>> {
    return this.call('GetInputAudioBalance', { inputName, inputUuid });
  }

  async setInputAudioBalance(inputAudioBalance: number, inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('SetInputAudioBalance', {
      inputName,
      inputUuid,
      inputAudioBalance,
    });
  }

  async getInputAudioSyncOffset(inputName?: string, inputUuid?: string): Promise<Record<string, any>> {
    return this.call('GetInputAudioSyncOffset', { inputName, inputUuid });
  }

  async setInputAudioSyncOffset(inputAudioSyncOffset: number, inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('SetInputAudioSyncOffset', {
      inputName,
      inputUuid,
      inputAudioSyncOffset,
    });
  }

  async getInputAudioMonitorType(inputName?: string, inputUuid?: string): Promise<Record<string, any>> {
    return this.call('GetInputAudioMonitorType', { inputName, inputUuid });
  }

  async setInputAudioMonitorType(monitorType: string, inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('SetInputAudioMonitorType', {
      inputName,
      inputUuid,
      monitorType,
    });
  }

  async getInputAudioMonitorEnabled(inputName?: string, inputUuid?: string): Promise<Record<string, any>> {
    return this.call('GetInputAudioMonitorEnabled', { inputName, inputUuid });
  }

  async setInputAudioMonitorEnabled(monitorEnabled: boolean, inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('SetInputAudioMonitorEnabled', {
      inputName,
      inputUuid,
      monitorEnabled,
    });
  }

  async getInputAudioTracks(inputName?: string, inputUuid?: string): Promise<Record<string, any>> {
    return this.call('GetInputAudioTracks', { inputName, inputUuid });
  }

  async setInputAudioTracks(inputAudioTracks: number, inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('SetInputAudioTracks', {
      inputName,
      inputUuid,
      inputAudioTracks,
    });
  }

  async getInputPropertiesListPropertyItems(propertyName: string, inputName?: string, inputUuid?: string): Promise<Record<string, any>> {
    return this.call('GetInputPropertiesListPropertyItems', {
      inputName,
      inputUuid,
      propertyName,
    });
  }

  async pressInputPropertiesButton(propertyName: string, inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('PressInputPropertiesButton', {
      inputName,
      inputUuid,
      propertyName,
    });
  }

}

// ── MediaInputs ─────────────────────────────────────────────────────────────

export class MediaInputsApi extends BaseApi {
  async getMediaInputStatus(inputName?: string, inputUuid?: string): Promise<Record<string, any>> {
    return this.call('GetMediaInputStatus', { inputName, inputUuid });
  }

  async setMediaInputCursor(mediaCursor: number, inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('SetMediaInputCursor', { inputName, inputUuid, mediaCursor });
  }

  async offsetMediaInputCursor(mediaCursorOffset: number, inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('OffsetMediaInputCursor', {
      inputName,
      inputUuid,
      mediaCursorOffset,
    });
  }

  async triggerMediaInputAction(mediaAction: string, inputName?: string, inputUuid?: string): Promise<void> {
    await this.call('TriggerMediaInputAction', { inputName, inputUuid, mediaAction });
  }

}

// ── Outputs ─────────────────────────────────────────────────────────────────

export class OutputsApi extends BaseApi {
  async getVirtualCamStatus(): Promise<Record<string, any>> {
    return this.call('GetVirtualCamStatus');
  }

  async toggleVirtualCam(): Promise<Record<string, any>> {
    return this.call('ToggleVirtualCam');
  }

  async startVirtualCam(): Promise<void> {
    await this.call('StartVirtualCam');
  }

  async stopVirtualCam(): Promise<void> {
    await this.call('StopVirtualCam');
  }

  async getReplayBufferStatus(): Promise<Record<string, any>> {
    return this.call('GetReplayBufferStatus');
  }

  async toggleReplayBuffer(): Promise<Record<string, any>> {
    return this.call('ToggleReplayBuffer');
  }

  async startReplayBuffer(): Promise<void> {
    await this.call('StartReplayBuffer');
  }

  async stopReplayBuffer(): Promise<void> {
    await this.call('StopReplayBuffer');
  }

  async saveReplayBuffer(): Promise<void> {
    await this.call('SaveReplayBuffer');
  }

  async getLastReplayBufferReplay(): Promise<Record<string, any>> {
    return this.call('GetLastReplayBufferReplay');
  }

  async toggleOutput(outputName: string): Promise<Record<string, any>> {
    return this.call('ToggleOutput', { outputName });
  }

  async startOutput(outputName: string): Promise<void> {
    await this.call('StartOutput', { outputName });
  }

  async stopOutput(outputName: string): Promise<void> {
    await this.call('StopOutput', { outputName });
  }

  async getOutputList(): Promise<Record<string, any>> {
    return this.call('GetOutputList');
  }

  async getOutputStatus(outputName: string): Promise<Record<string, any>> {
    return this.call('GetOutputStatus', { outputName });
  }

  async getOutputSettings(outputName: string): Promise<Record<string, any>> {
    return this.call('GetOutputSettings', { outputName });
  }

  async setOutputSettings(outputName: string, outputSettings: Record<string, any>): Promise<void> {
    await this.call('SetOutputSettings', { outputName, outputSettings });
  }

}

// ── Record ──────────────────────────────────────────────────────────────────

export class RecordApi extends BaseApi {
  async getRecordStatus(): Promise<Record<string, any>> {
    return this.call('GetRecordStatus');
  }

  async toggleRecord(): Promise<void> {
    await this.call('ToggleRecord');
  }

  async startRecord(): Promise<void> {
    await this.call('StartRecord');
  }

  async stopRecord(): Promise<Record<string, any>> {
    return this.call('StopRecord');
  }

  async toggleRecordPause(): Promise<void> {
    await this.call('ToggleRecordPause');
  }

  async pauseRecord(): Promise<void> {
    await this.call('PauseRecord');
  }

  async resumeRecord(): Promise<void> {
    await this.call('ResumeRecord');
  }

  async splitRecordFile(): Promise<void> {
    await this.call('SplitRecordFile');
  }

  async createRecordChapter(chapterName?: string): Promise<void> {
    await this.call('CreateRecordChapter', { chapterName });
  }

}

// ── SceneItems ──────────────────────────────────────────────────────────────

export class SceneItemsApi extends BaseApi {
  async getSceneItemList(sceneName: string, sceneUuid?: string, canvasUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSceneItemList', { sceneName, sceneUuid, canvasUuid });
  }

  async getGroupSceneItemList(sceneName: string, sceneUuid?: string, canvasUuid?: string): Promise<Record<string, any>> {
    return this.call('GetGroupSceneItemList', { sceneName, sceneUuid, canvasUuid });
  }

  async getSceneItemId(sourceName: string, sceneName?: string, sceneUuid?: string, canvasUuid?: string, searchOffset?: number): Promise<Record<string, any>> {
    return this.call('GetSceneItemId', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sourceName,
      searchOffset,
    });
  }

  async getSceneItemEnabled(sceneItemId: number, sceneName?: string, sceneUuid?: string, canvasUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSceneItemEnabled', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sceneItemId,
    });
  }

  async setSceneItemEnabled(sceneItemEnableStateChanged: Record<string, any>, sceneUuid?: string, canvasUuid?: string): Promise<void> {
    await this.call('SetSceneItemEnabled', {
      ...sceneItemEnableStateChanged,
      sceneUuid,
      canvasUuid,
    });
  }

  async getSceneItemLocked(sceneItemId: number, sceneName?: string, sceneUuid?: string, canvasUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSceneItemLocked', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sceneItemId,
    });
  }

  async setSceneItemLocked(sceneItemId: number, sceneItemLocked: boolean, sceneName?: string, sceneUuid?: string, canvasUuid?: string): Promise<void> {
    await this.call('SetSceneItemLocked', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sceneItemId,
      sceneItemLocked,
    });
  }

  async getSceneItemIndex(sceneItemId: number, sceneName?: string, sceneUuid?: string, canvasUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSceneItemIndex', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sceneItemId,
    });
  }

  async setSceneItemIndex(sceneItemId: number, sceneItemIndex: number, sceneName?: string, sceneUuid?: string, canvasUuid?: string): Promise<void> {
    await this.call('SetSceneItemIndex', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sceneItemId,
      sceneItemIndex,
    });
  }

  async getSceneItemTransform(sceneItemId: number, sceneName?: string, sceneUuid?: string, canvasUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSceneItemTransform', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sceneItemId,
    });
  }

  async setSceneItemTransform(sceneItemId: number, sceneItemTransform: Record<string, any>, sceneName?: string, sceneUuid?: string, canvasUuid?: string): Promise<void> {
    await this.call('SetSceneItemTransform', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sceneItemId,
      sceneItemTransform,
    });
  }

  async createSceneItem(sceneName?: string, sceneUuid?: string, canvasUuid?: string, sourceName?: string, sourceUuid?: string, sceneItemEnabled?: boolean): Promise<Record<string, any>> {
    return this.call('CreateSceneItem', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sourceName,
      sourceUuid,
      sceneItemEnabled,
    });
  }

  async removeSceneItem(sceneItemId: number, sceneName?: string, sceneUuid?: string, canvasUuid?: string): Promise<void> {
    await this.call('RemoveSceneItem', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sceneItemId,
    });
  }

  async duplicateSceneItem(sceneItemId: number, sceneName?: string, sceneUuid?: string, canvasUuid?: string, destinationSceneName?: string, destinationSceneUuid?: string): Promise<Record<string, any>> {
    return this.call('DuplicateSceneItem', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sceneItemId,
      destinationSceneName,
      destinationSceneUuid,
    });
  }

  async getSceneItemBlendMode(sceneItemId: number, sceneName?: string, sceneUuid?: string, canvasUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSceneItemBlendMode', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sceneItemId,
    });
  }

  async setSceneItemBlendMode(sceneItemId: number, sceneItemBlendMode: string, sceneName?: string, sceneUuid?: string, canvasUuid?: string): Promise<void> {
    await this.call('SetSceneItemBlendMode', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sceneItemId,
      sceneItemBlendMode,
    });
  }

  async getSceneItemBlendMethod(sceneItemId: number, sceneName?: string, sceneUuid?: string, canvasUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSceneItemBlendMethod', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sceneItemId,
    });
  }

  async setSceneItemBlendMethod(sceneItemId: number, sceneItemBlendMethod: string, sceneName?: string, sceneUuid?: string, canvasUuid?: string): Promise<void> {
    await this.call('SetSceneItemBlendMethod', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sceneItemId,
      sceneItemBlendMethod,
    });
  }

  async getSceneItemSource(sceneItemId: number, sceneName?: string, sceneUuid?: string, canvasUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSceneItemSource', {
      sceneName,
      sceneUuid,
      canvasUuid,
      sceneItemId,
    });
  }

  async getSceneItemPrivateSettings(sceneItemId: number, sceneName?: string, sceneUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSceneItemPrivateSettings', {
      sceneName,
      sceneUuid,
      sceneItemId,
    });
  }

  async setSceneItemPrivateSettings(sceneItemId: number, sceneItemSettings: Record<string, any>, sceneName?: string, sceneUuid?: string): Promise<void> {
    await this.call('SetSceneItemPrivateSettings', {
      sceneName,
      sceneUuid,
      sceneItemId,
      sceneItemSettings,
    });
  }

}

// ── Scenes ──────────────────────────────────────────────────────────────────

export class ScenesApi extends BaseApi {
  async getSceneList(canvasUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSceneList', { canvasUuid });
  }

  async getGroupList(): Promise<Record<string, any>> {
    return this.call('GetGroupList');
  }

  async getCurrentProgramScene(): Promise<Record<string, any>> {
    return this.call('GetCurrentProgramScene');
  }

  async setCurrentProgramScene(sceneName: string, sceneUuid?: string): Promise<void> {
    await this.call('SetCurrentProgramScene', { sceneName, sceneUuid });
  }

  async getCurrentPreviewScene(): Promise<Record<string, any>> {
    return this.call('GetCurrentPreviewScene');
  }

  async setCurrentPreviewScene(sceneName: string, sceneUuid?: string): Promise<void> {
    await this.call('SetCurrentPreviewScene', { sceneName, sceneUuid });
  }

  async createScene(sceneName: string, canvasUuid?: string): Promise<void> {
    await this.call('CreateScene', { sceneName, canvasUuid });
  }

  async removeScene(sceneName: string, sceneUuid?: string, canvasUuid?: string): Promise<void> {
    await this.call('RemoveScene', { sceneName, sceneUuid, canvasUuid });
  }

  async setSceneName(sceneName: string, newSceneName: string, sceneUuid?: string, canvasUuid?: string): Promise<void> {
    await this.call('SetSceneName', {
      sceneName,
      sceneUuid,
      newSceneName,
      canvasUuid,
    });
  }

  async getSceneSceneTransitionOverride(sceneName: string, sceneUuid?: string, canvasUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSceneSceneTransitionOverride', {
      sceneName,
      sceneUuid,
      canvasUuid,
    });
  }

  async setSceneSceneTransitionOverride(sceneName: string, sceneUuid?: string, canvasUuid?: string, transitionName?: string, transitionDuration?: number): Promise<void> {
    await this.call('SetSceneSceneTransitionOverride', {
      sceneName,
      sceneUuid,
      canvasUuid,
      transitionName,
      transitionDuration,
    });
  }

}

// ── Sources ─────────────────────────────────────────────────────────────────

export class SourcesApi extends BaseApi {
  async getSourceActive(sourceName: string, sourceUuid?: string, canvasUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSourceActive', { sourceName, sourceUuid, canvasUuid });
  }

  async getSourceScreenshot(sourceScreenshot: Record<string, any>): Promise<Record<string, any>> {
    return this.call('GetSourceScreenshot', sourceScreenshot);
  }

  async saveSourceScreenshot(sourceScreenshot: Record<string, any>): Promise<Record<string, any>> {
    return this.call('SaveSourceScreenshot', sourceScreenshot);
  }

  async getSourcePrivateSettings(sourceName?: string, sourceUuid?: string): Promise<Record<string, any>> {
    return this.call('GetSourcePrivateSettings', { sourceName, sourceUuid });
  }

  async setSourcePrivateSettings(sourceSettings: Record<string, any>, sourceName?: string, sourceUuid?: string): Promise<void> {
    await this.call('SetSourcePrivateSettings', {
      sourceName,
      sourceUuid,
      sourceSettings,
    });
  }

}

// ── Stream ──────────────────────────────────────────────────────────────────

export class StreamApi extends BaseApi {
  async getStreamStatus(): Promise<Record<string, any>> {
    return this.call('GetStreamStatus');
  }

  async toggleStream(): Promise<Record<string, any>> {
    return this.call('ToggleStream');
  }

  async startStream(): Promise<void> {
    await this.call('StartStream');
  }

  async stopStream(): Promise<void> {
    await this.call('StopStream');
  }

  async sendStreamCaption(captionText: string): Promise<void> {
    await this.call('SendStreamCaption', { captionText });
  }

}

// ── Transitions ─────────────────────────────────────────────────────────────

export class TransitionsApi extends BaseApi {
  async setCurrentSceneTransition(transitionName: string): Promise<void> {
    await this.call('SetCurrentSceneTransition', { transitionName });
  }

  async setCurrentSceneTransitionDuration(transitionDuration: number): Promise<void> {
    await this.call('SetCurrentSceneTransitionDuration', { transitionDuration });
  }

  async triggerStudioModeTransition(): Promise<void> {
    await this.call('TriggerStudioModeTransition');
  }

  async getTransitionKindList(): Promise<Record<string, any>> {
    return this.call('GetTransitionKindList');
  }

  async getSceneTransitionList(): Promise<Record<string, any>> {
    return this.call('GetSceneTransitionList');
  }

  async getCurrentSceneTransition(): Promise<Record<string, any>> {
    return this.call('GetCurrentSceneTransition');
  }

  async setCurrentSceneTransitionSettings(transitionSettings: Record<string, any>, overlay?: boolean): Promise<void> {
    await this.call('SetCurrentSceneTransitionSettings', {
      transitionSettings,
      overlay,
    });
  }

  async getCurrentSceneTransitionCursor(): Promise<Record<string, any>> {
    return this.call('GetCurrentSceneTransitionCursor');
  }

  async setTBarPosition(position: number, release?: boolean): Promise<void> {
    await this.call('SetTBarPosition', { position, release });
  }

}

// ── Ui ──────────────────────────────────────────────────────────────────────

export class UiApi extends BaseApi {
  async getStudioModeEnabled(): Promise<Record<string, any>> {
    return this.call('GetStudioModeEnabled');
  }

  async setStudioModeEnabled(studioModeEnabled: boolean): Promise<void> {
    await this.call('SetStudioModeEnabled', { studioModeEnabled });
  }

  async openInputPropertiesDialog(inputName: string): Promise<void> {
    await this.call('OpenInputPropertiesDialog', { inputName });
  }

  async openInputFiltersDialog(inputName: string): Promise<void> {
    await this.call('OpenInputFiltersDialog', { inputName });
  }

  async openInputInteractDialog(inputName: string): Promise<void> {
    await this.call('OpenInputInteractDialog', { inputName });
  }

  async getMonitorList(): Promise<Record<string, any>> {
    return this.call('GetMonitorList');
  }

  async openVideoMixProjector(videoMixType: string, monitorIndex: number = -1, projectorGeometry?: string): Promise<void> {
    await this.call('OpenVideoMixProjector', {
      videoMixType,
      monitorIndex,
      projectorGeometry,
    });
  }

  async openSourceProjector(sourceName: string, sourceUuid?: string, canvasUuid?: string, monitorIndex: number = -1, projectorGeometry?: string): Promise<void> {
    await this.call('OpenSourceProjector', {
      sourceName,
      sourceUuid,
      canvasUuid,
      monitorIndex,
      projectorGeometry,
    });
  }

}


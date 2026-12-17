# Changelog

All notable changes to this package will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [5.7.6] - 2026-12-17

### Changed
- `src/apis.ts` is now generated from the `obs_websocket` Dart request classes by `scripts/gen_apis.dart` during `npm run build`, so dependency updates + rebuild pick up new or changed requests automatically
- Added typed API for the 4 obs-websocket 5.7.6-master requests (`get/setInputAudioMonitorEnabled`, `get/setSceneItemBlendMethod`) and corrected the deinterlace request field names
- Updated `obs_websocket` dependency to `^5.7.6`
- Reported package version updated to `5.7.6`

## [5.7.5] - 2026-12-17

### Changed
- Requires `obs_websocket` 5.7.0+8
- Updated dev tooling: `vite` 8.4.4, `ws` 8.23.3, `happy-dom` 21.0.4, `tsup` 9.0.0, `vitest` 5.1.2, `@types/node` 26.6.12, `@types/ws` 8.18.2, `typescript` 6.0.3
- Reported package version updated to `5.7.5`

## [5.7.4] - 2026-10-25

### Added
- **Auto-reconnection** — `ConnectOptions.autoReconnect` re-establishes the socket with exponential backoff after an unexpected drop; the underlying Dart client owns the retry loop, so the `ObsWebSocket` instance, its typed sub-APIs and all `obs.on(...)` subscriptions survive a reconnect
- New `ConnectOptions` knobs: `maxReconnectAttempts` (default 5), `reconnectBaseDelayMs` (default 200, doubles per attempt), `reconnectMaxDelayMs` (default 5000)
- `connectionStateChange` event emitting `'connected' | 'reconnecting' | 'disconnected' | 'failed'`, plus the exported `ObsConnectionState` type

### Changed
- Requires `obs_websocket` 5.7.0+7 (`enableAutoReconnect()`, the `onConnectionStateChanged` stream, and `dart.library.js_interop` connect resolution under dart2js)
- `ObsWebSocketJs.connect()` accepts four extra trailing arguments: `autoReconnect`, `maxRetries`, `baseDelayMs`, `maxDelayMs`
- User-initiated `disconnect()` never triggers a reconnect attempt

## [5.7.3] - 2026-10-25

### Changed
- Bumped dev dependencies: `vite` 8.2.2 to 8.3.4, `vitest`/`@vitest/mocker` 4.1.11 to 4.1.12, `source-map-js` 1.2.2
- Fixed `esbuild` dev-dependency vulnerability
- No runtime/`dist` changes; 5.7.2 was skipped (tag cut without a version bump and never published to npm)

## [5.7.1] - 2026-05-26

### Changed
- Bumped `vite` dev dependency from 8.0.10 to 8.0.16

## [5.7.0+3] - 2026-05-25

### Added
- Added npm publishing workflow (GitHub Actions) and `PUBLISHING.md` documentation
- Added 100% typed API coverage — TypeScript declaration files for all 14 OBS WebSocket v5.7.0 namespace classes

### Changed
- Package renamed from `@unngh/obs-websocket-js` to `@unngh/obs-websocket`
  - Previous version: [@unngh/obs-websocket-js](https://www.npmjs.com/package/@unngh/obs-websocket-js)
- Made Node.js the default import path — `@unngh/obs-websocket` (no `/node` subpath needed)
- Clarified dual entrypoints (Node.js vs Browser) in README documentation
- Fixed dart2js WebSocket binding by bypassing broken conditional import (`dart.library.html`) with direct `WebSocketChannel.connect`
- Updated GitHub Actions workflow to use `main` branch instead of `master`
- Fixed README sample code to match actual API signatures
- Removed `--server-mode` flag from dart2js compilation
- Removed `obs_chat` references from workspace configuration
- Bumped `ws` dependency from 8.20.0 to 8.20.1 (resolves uninitialized memory disclosure)
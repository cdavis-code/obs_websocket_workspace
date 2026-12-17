import 'dart:js_interop';
import 'dart:js_interop_unsafe';

@JS('globalThis')
external JSObject get _globalThis;

/// Reads an environment variable from Node's `process.env` when available.
String? getPlatformEnv(String key) {
  final process = _globalThis['process'];
  if (process == null || process.isUndefinedOrNull) return null;
  final env = (process as JSObject)['env'];
  if (env == null || env.isUndefinedOrNull) return null;
  final value = (env as JSObject)[key];
  if (value == null || value.isUndefinedOrNull) return null;
  if (value.isA<JSString>()) return (value as JSString).toDart;
  return value.toString();
}

/// Writes a diagnostic line to `console.error`.
void writeStderr(String message) {
  try {
    final consoleValue = _globalThis['console'];
    if (consoleValue == null || consoleValue.isUndefinedOrNull) return;
    final console = consoleValue as JSObject;
    final error = console['error'];
    if (error != null && error.isA<JSFunction>()) {
      (error as JSFunction).callAsFunction(console, message.toJS);
    }
  } on Object catch (_) {
    // Logging must never break the server.
  }
}

/// Not available in JavaScript (no filesystem); dotenv loading is skipped.
String? get scriptDirectory => null;

/// Not available in JavaScript (no filesystem); dotenv loading is skipped.
String? readTextFile(String path) => null;

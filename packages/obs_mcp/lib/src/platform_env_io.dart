import 'dart:io';

/// Reads an environment variable from the host process.
String? getPlatformEnv(String key) => Platform.environment[key];

/// Writes a diagnostic line to stderr.
void writeStderr(String message) => stderr.writeln(message);

/// Returns the directory containing the running script, if resolvable.
String? get scriptDirectory {
  try {
    return File.fromUri(Platform.script).parent.path;
  } on Object catch (_) {
    return null;
  }
}

/// Reads a UTF-8 text file, or returns null when it does not exist / cannot
/// be read.
String? readTextFile(String path) {
  try {
    final file = File(path);
    if (!file.existsSync()) return null;
    return file.readAsStringSync();
  } on Object catch (_) {
    return null;
  }
}

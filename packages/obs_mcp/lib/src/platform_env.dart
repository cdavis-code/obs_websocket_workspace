/// Platform helpers so [ObsMcpServer] can be compiled both to the Dart VM
/// (`dart:io`) and to JavaScript (dart2js).
library;

export 'platform_env_io.dart'
    if (dart.library.js_interop) 'platform_env_js.dart';

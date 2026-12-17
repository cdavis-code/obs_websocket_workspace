import 'dart:async';

import 'src/js_bindings.dart';
import 'src/node_interop.dart';

Future<void> main() async {
  // Without a guarded zone an unhandled async error (e.g. the OBS WebSocket
  // failing to connect because OBS isn't running yet) is rethrown by dart2js
  // into Node's uncaught-exception handler and kills the server, taking the
  // MCP transport down with it.
  await runZonedGuarded(
    startServer,
    (error, stack) =>
        logError('[obs-mcp-js] Uncaught async error: $error\n$stack'),
  );
}

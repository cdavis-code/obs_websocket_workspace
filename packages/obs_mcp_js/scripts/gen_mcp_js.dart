// Generates the obs_mcp_js tool layer from `obs_mcp`'s generated MCP server.
//
// Run by `scripts/build.sh` before `dart compile js`, so `obs_mcp_js` only
// needs a dependency update + build to pick up new or changed MCP tools.
//
// Input:  packages/obs_mcp/lib/src/obs_mcp_server.mcp.dart (build_runner output)
// Output: lib/src/tool_specs.g.dart     - tool specs list (name/description/params)
//         lib/src/tool_dispatch.g.dart  - per-tool handler methods + dispatch
//
// The generated handler methods are copied verbatim from obs_mcp's generated
// server, with `dart:io` logging swapped for the Node logger. They call
// `ObsMcpServer` from `package:obs_mcp/obs_mcp.dart`, which is dart:io-free
// and therefore compiles under dart2js.

import 'dart:convert';
import 'dart:io';

void main() {
  final obsMcpRoot = _findPackageRoot('obs_mcp');
  final generatedFile = File('$obsMcpRoot/lib/src/obs_mcp_server.mcp.dart');
  if (!generatedFile.existsSync()) {
    stderr.writeln(
      'gen_mcp_js: ${generatedFile.path} not found. Run build_runner in '
      'packages/obs_mcp first.',
    );
    exit(1);
  }
  final src = generatedFile.readAsStringSync();

  _generateToolSpecs(src, generatedFile.path);
  _generateToolDispatch(src, generatedFile.path);
}

String _findPackageRoot(String name) {
  File? configFile;
  var dir = Directory.current.absolute;
  while (true) {
    final candidate = File('${dir.path}/.dart_tool/package_config.json');
    if (candidate.existsSync()) {
      configFile = candidate;
      break;
    }
    final parent = dir.parent;
    if (parent.path == dir.path) break;
    dir = parent;
  }
  if (configFile != null) {
    final cfg =
        jsonDecode(configFile.readAsStringSync()) as Map<String, dynamic>;
    for (final p in (cfg['packages'] as List)) {
      final pkg = p as Map<String, dynamic>;
      if (pkg['name'] == name) {
        final rootUri = Uri.parse(pkg['rootUri'] as String);
        final resolved = configFile.absolute.uri.resolveUri(rootUri);
        return Directory.fromUri(resolved).path;
      }
    }
  }
  // Fallback for a not-yet-bootstrapped workspace.
  final sibling = Directory('../$name');
  if (sibling.existsSync()) return sibling.absolute.path;
  stderr.writeln('gen_mcp_js: package $name not found; run `dart pub get`.');
  exit(1);
}

void _generateToolSpecs(String src, String sourcePath) {
  const marker = 'static const _codeModeToolSpecs = <Map<String, dynamic>>[';
  final at = src.indexOf(marker);
  if (at == -1) {
    stderr.writeln('gen_mcp_js: _codeModeToolSpecs not found in $sourcePath');
    exit(1);
  }
  final open = src.indexOf('[', at);
  final close = _findMatching(src, open, '[', ']');
  if (close == -1) {
    stderr.writeln('gen_mcp_js: unbalanced _codeModeToolSpecs');
    exit(1);
  }
  final literal = src.substring(open, close + 1);
  final out = StringBuffer()
    ..writeln('// GENERATED FILE - DO NOT EDIT.')
    ..writeln(
      '// Produced by scripts/gen_mcp_js.dart from '
      '${_relPath(sourcePath)}.',
    )
    ..writeln()
    ..writeln(
      'const List<Map<String, dynamic>> codeModeToolSpecs = '
      '<Map<String, dynamic>>$literal;',
    )
    ..writeln();
  File('lib/src/tool_specs.g.dart').writeAsStringSync(out.toString());
  stdout.writeln('gen_mcp_js: wrote lib/src/tool_specs.g.dart');
}

void _generateToolDispatch(String src, String sourcePath) {
  // Extract every `_obs*` handler method.
  final handlerRe = RegExp(r'  FutureOr<CallToolResult> (_obs[A-Za-z0-9]+)\(');
  final methods = <String>[];
  final handlerNames = <String>{};
  for (final m in handlerRe.allMatches(src)) {
    final name = m.group(1)!;
    final start = m.start;
    final asyncAt = src.indexOf('async', m.end);
    if (asyncAt == -1) continue;
    final braceAt = src.indexOf('{', asyncAt);
    if (braceAt == -1) continue;
    final end = _findMatching(src, braceAt, '{', '}');
    if (end == -1) {
      stderr.writeln('gen_mcp_js: unbalanced method $name');
      exit(1);
    }
    var text = src.substring(start, end + 1);
    text = _sanitizeHandler(text);
    methods.add(text);
    handlerNames.add(name);
  }
  if (methods.isEmpty) {
    stderr.writeln('gen_mcp_js: no handler methods found');
    exit(1);
  }

  // Extract `_serializeResult`.
  final serRe = RegExp(r'  String _serializeResult\(dynamic result\)');
  final serMatch = serRe.firstMatch(src);
  if (serMatch == null) {
    stderr.writeln('gen_mcp_js: _serializeResult not found');
    exit(1);
  }
  final serBrace = src.indexOf('{', serMatch.end);
  final serEnd = _findMatching(src, serBrace, '{', '}');
  final serializeResult = src.substring(serMatch.start, serEnd + 1);

  // tool name -> handler method name, from the generated dispatch switch.
  final caseRe = RegExp(
    r"case '([^']+)':\s*\n?\s*result = await (_obs[A-Za-z0-9]+)\(request\);",
  );
  final cases = <MapEntry<String, String>>[];
  for (final m in caseRe.allMatches(src)) {
    final name = m.group(2)!;
    if (!handlerNames.contains(name)) continue;
    cases.add(MapEntry(m.group(1)!, name));
  }
  if (cases.isEmpty) {
    stderr.writeln('gen_mcp_js: no dispatch switch cases found');
    exit(1);
  }

  final out = StringBuffer()
    ..writeln('// GENERATED FILE - DO NOT EDIT.')
    ..writeln(
      '// Produced by scripts/gen_mcp_js.dart from '
      '${_relPath(sourcePath)}.',
    )
    ..writeln('// ignore_for_file: type=lint')
    ..writeln()
    ..writeln("import 'dart:async';")
    ..writeln("import 'dart:convert';")
    ..writeln()
    ..writeln("import 'package:dart_mcp/server.dart';")
    ..writeln("import 'package:obs_mcp/obs_mcp.dart' as obs_mcp_server;")
    ..writeln()
    ..writeln("import 'node_interop.dart';")
    ..writeln()
    ..writeln("bool get _logErrors => getEnvVar('OBS_MCP_DEBUG') == '1';")
    ..writeln()
    ..writeln('/// Dispatches a code-mode tool call to the matching handler.')
    ..writeln('FutureOr<CallToolResult> dispatchGeneratedTool(')
    ..writeln('  String toolName,')
    ..writeln('  CallToolRequest request,')
    ..writeln(') async {')
    ..writeln('  switch (toolName) {');
  for (final c in cases) {
    out
      ..writeln("    case '${c.key}':")
      ..writeln('      return await ${c.value}(request);');
  }
  out
    ..writeln('    default:')
    ..writeln("      throw StateError('Unknown tool: \$toolName');")
    ..writeln('  }')
    ..writeln('}')
    ..writeln()
    ..writeln(serializeResult)
    ..writeln();
  for (final m in methods) {
    out
      ..writeln(m)
      ..writeln();
  }

  File('lib/src/tool_dispatch.g.dart').writeAsStringSync(out.toString());
  stdout.writeln(
    'gen_mcp_js: wrote lib/src/tool_dispatch.g.dart '
    '(${cases.length} tools, ${methods.length} handlers)',
  );
}

/// Replaces `dart:io` logging in copied handler methods with the Node logger.
String _sanitizeHandler(String text) {
  var t = text.replaceAll('io.stderr.writeln(st)', 'logError(st.toString())');
  t = t.replaceAll('io.stderr.writeln(', 'logError(');
  t = t.replaceAll(RegExp(r'[ \t]*await io\.stderr\.flush\(\);\r?\n'), '');
  return t;
}

String _relPath(String path) {
  final cwd = Directory.current.path;
  return path.startsWith(cwd) ? path.substring(cwd.length + 1) : path;
}

// ---------------------------------------------------------------------------
// Minimal source scanning helpers
// ---------------------------------------------------------------------------

int _findMatching(String s, int openIdx, String open, String close) {
  var depth = 0;
  var i = openIdx;
  while (i < s.length) {
    final ch = s[i];
    if (ch == "'" || ch == '"') {
      i = _skipString(s, i);
      continue;
    }
    if (ch == '/') {
      if (i + 1 < s.length && s[i + 1] == '/') {
        final nl = s.indexOf('\n', i);
        i = nl == -1 ? s.length : nl + 1;
        continue;
      }
      if (i + 1 < s.length && s[i + 1] == '*') {
        final end = s.indexOf('*/', i + 2);
        i = end == -1 ? s.length : end + 2;
        continue;
      }
    }
    if (ch == open) depth++;
    if (ch == close) {
      depth--;
      if (depth == 0) return i;
    }
    i++;
  }
  return -1;
}

int _skipString(String s, int i) {
  final quote = s[i];
  i++;
  while (i < s.length) {
    final ch = s[i];
    if (ch == r'\') {
      i += 2;
      continue;
    }
    if (ch == quote) return i + 1;
    i++;
  }
  return i;
}

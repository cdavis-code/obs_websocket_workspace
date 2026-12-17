// Generates `src/apis.ts` from the Dart request classes in `obs_websocket`
// (`lib/src/request/*.dart`).
//
// Run by `scripts/build.sh` before dart2js / tsup so that `obs_websocket_js`
// only needs a dependency update + build to pick up new or changed requests.
//
// Mapping rules:
//   * TS class name = `<Dart class name>Api` (`Canvas` -> `CanvasesApi`).
//   * TS method name = camelCase of the OBS request type, e.g.
//     `GetSceneList` -> `getSceneList`. Methods that only alias another Dart
//     method (no `Request('...')` of their own) are skipped.
//   * Parameters mirror the Dart method signature (required params first,
//     then optional ones) and are forwarded as the `requestData` object.
//   * All non-void calls return the raw `responseData` object.

import 'dart:convert';
import 'dart:io';

void main() {
  final pkgRoot = _findPackageRoot('obs_websocket');
  final requestDir = Directory('$pkgRoot/lib/src/request');
  if (!requestDir.existsSync()) {
    stderr.writeln('gen_apis: request dir not found: ${requestDir.path}');
    exit(1);
  }

  final files =
      requestDir
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('.dart'))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));

  final out = StringBuffer()
    ..writeln('// GENERATED FILE - DO NOT EDIT.')
    ..writeln(
      '// Produced by scripts/gen_apis.dart from the obs_websocket Dart',
    )
    ..writeln('// request classes (lib/src/request/*.dart).')
    ..writeln()
    ..writeln("import type { ObsJsHandle, RequestResponse } from './types.js';")
    ..writeln()
    ..writeln('abstract class BaseApi {')
    ..writeln('  constructor(protected readonly handle: ObsJsHandle) {}')
    ..writeln()
    ..writeln('  protected async call<T = Record<string, any>>(')
    ..writeln('    command: string,')
    ..writeln('    args?: Record<string, any>,')
    ..writeln('  ): Promise<T> {')
    ..writeln('    const response = (await this.handle.send(')
    ..writeln('      command,')
    ..writeln('      args,')
    ..writeln('    )) as RequestResponse<T> | null;')
    ..writeln('    return (response?.responseData ?? {}) as T;')
    ..writeln('  }')
    ..writeln('}')
    ..writeln();

  var methods = 0;
  for (final file in files) {
    final src = file.readAsStringSync();
    final className = _dartClassName(src);
    if (className == null) continue;
    final tsClass = _tsClassName(className, file.uri.pathSegments.last);

    final parsed = _parseMethods(src);
    if (parsed.isEmpty) continue;

    out
      ..writeln(
        '// ── $className '
        '${'─' * (72 - className.length).clamp(0, 72)}',
      )
      ..writeln()
      ..writeln('export class $tsClass extends BaseApi {');
    for (final m in parsed) {
      out.writeln(_emitMethod(m));
      methods++;
    }
    out
      ..writeln('}')
      ..writeln();
  }

  File('src/apis.ts').writeAsStringSync(out.toString());
  stdout.writeln('gen_apis: wrote src/apis.ts ($methods methods)');
}

String _tsClassName(String dartClass, String fileName) {
  if (dartClass == 'Canvas') return 'CanvasesApi';
  return '${dartClass}Api';
}

String? _dartClassName(String src) {
  final m = RegExp(r'^class\s+(\w+)\s*\{', multiLine: true).firstMatch(src);
  return m?.group(1);
}

/// Walks up to find `.dart_tool/package_config.json` (workspace-aware) and
/// locates the package named [name].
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
  if (configFile == null) {
    stderr.writeln(
      'gen_apis: .dart_tool/package_config.json missing; run '
      '`dart pub get` first.',
    );
    exit(1);
  }
  final cfg = jsonDecode(configFile.readAsStringSync()) as Map<String, dynamic>;
  for (final p in (cfg['packages'] as List)) {
    final pkg = p as Map<String, dynamic>;
    if (pkg['name'] == name) {
      final rootUri = Uri.parse(pkg['rootUri'] as String);
      final resolved = configFile.absolute.uri.resolveUri(rootUri);
      return Directory.fromUri(resolved).path;
    }
  }
  stderr.writeln('gen_apis: package $name not found in package_config.json');
  exit(1);
}

class _Param {
  final String name;
  final String dartType;
  final bool required;
  final String? defaultValue;

  _Param(this.name, this.dartType, this.required, this.defaultValue);
}

class _ParsedMethod {
  final String requestType;
  final List<_Param> params;

  /// Either null (no requestData), or the name of a single Dart param passed
  /// through directly as the requestData object, or a list of TS object
  /// entries (shorthand or `key: value` / `...spread`).
  final String? directParam;
  final List<String> entries;
  final bool isVoid;

  _ParsedMethod({
    required this.requestType,
    required this.params,
    required this.directParam,
    required this.entries,
    required this.isVoid,
  });
}

List<_ParsedMethod> _parseMethods(String src) {
  final methods = <_ParsedMethod>[];
  var idx = 0;
  while (true) {
    final start = src.indexOf('\n  Future', idx);
    if (start == -1) break;
    idx = start + 1;

    var p = start + '\n  Future'.length;
    String returnType = 'dynamic';
    if (p < src.length && src[p] == '<') {
      final close = _findMatching(src, p, '<', '>');
      if (close == -1) continue;
      returnType = src.substring(p + 1, close).trim();
      p = close + 1;
    } else if (p < src.length && src[p] != ' ') {
      continue;
    }
    p = _skipWs(src, p);
    final nameMatch = RegExp(r'[A-Za-z_]\w*').matchAsPrefix(src, p);
    if (nameMatch == null) continue;
    p = _skipWs(src, nameMatch.end);
    if (p >= src.length || src[p] != '(') continue; // getter / field

    final closeParen = _findMatching(src, p, '(', ')');
    if (closeParen == -1) continue;
    final paramsText = src.substring(p + 1, closeParen);

    var q = _skipWs(src, closeParen + 1);
    if (src.startsWith('async', q)) q = _skipWs(src, q + 5);
    String body;
    if (src.startsWith('=>', q)) {
      final end = _findStatementEnd(src, q + 2);
      body = src.substring(q + 2, end);
      idx = end;
    } else if (q < src.length && src[q] == '{') {
      final end = _findMatching(src, q, '{', '}');
      body = src.substring(q + 1, end);
      idx = end;
    } else {
      continue;
    }

    final params = _parseParams(paramsText);
    if (params == null) continue;

    final reqMatch = RegExp(r'(?<![A-Za-z0-9_])Request\(').firstMatch(body);
    if (reqMatch == null) continue; // alias method

    final open = reqMatch.end - 1;
    final close = _findMatching(body, open, '(', ')');
    if (close == -1) {
      stderr.writeln('gen_apis: unbalanced Request( in method');
      exit(1);
    }
    final args = _splitTopLevel(body.substring(open + 1, close));
    if (args.isEmpty) continue;
    final requestType = _unquote(args.first.trim());
    String? requestDataExpr;
    for (final a in args.skip(1)) {
      final t = a.trim();
      if (t.startsWith('requestData:')) {
        requestDataExpr = t.substring('requestData:'.length).trim();
      }
    }

    final paramNames = params.map((e) => e.name).toSet();
    final spec = _parseRequestData(requestDataExpr, paramNames, requestType);

    // Keep only params that are actually forwarded in requestData.
    final used = <String>{};
    if (spec.directParam != null) used.add(spec.directParam!);
    for (final entry in spec.entries) {
      var e = entry.trim();
      if (e.startsWith('...')) {
        used.add(
          RegExp(r'^[A-Za-z_]\w*').firstMatch(e.substring(3))!.group(0)!,
        );
        continue;
      }
      final colon = e.indexOf(':');
      if (colon != -1) e = e.substring(colon + 1).trim();
      if (RegExp(r'^[A-Za-z_]\w*$').hasMatch(e)) used.add(e);
    }
    final tsParams = params.where((p) => used.contains(p.name)).toList();

    methods.add(
      _ParsedMethod(
        requestType: requestType,
        params: tsParams,
        directParam: spec.directParam,
        entries: spec.entries,
        isVoid: returnType == 'void',
      ),
    );
  }
  return methods;
}

class _ReqSpec {
  final String? directParam;
  final List<String> entries;
  _ReqSpec(this.directParam, this.entries);
}

_ReqSpec _parseRequestData(
  String? expr,
  Set<String> paramNames,
  String requestType,
) {
  if (expr == null || expr.trim().isEmpty) {
    return _ReqSpec(null, const []);
  }
  final e = expr.trim();

  // `cond ? null : { ... }` — used by CreateRecordChapter.
  final ternary = RegExp(
    r'^(.+?)\?\s*null\s*:\s*(.+)$',
    dotAll: true,
  ).firstMatch(e);
  if (ternary != null) {
    final branch = ternary.group(2)!.trim();
    if (branch.startsWith('{') && branch.endsWith('}')) {
      return _ReqSpec(
        null,
        _entriesFromMap(branch.substring(1, branch.length - 1), paramNames),
      );
    }
    return _ReqSpec(null, _entriesFromExpr(branch, paramNames));
  }

  // Direct pass-through: `arg`, `x.toJson()`, `x?.toJson()`.
  final direct = RegExp(r'^([A-Za-z_]\w*)(\?)?(\.toJson\(\))?$').firstMatch(e);
  if (direct != null && paramNames.contains(direct.group(1))) {
    return _ReqSpec(direct.group(1), const []);
  }

  // Map literal: `{ ... }`.
  if (e.startsWith('{') && e.endsWith('}')) {
    return _ReqSpec(
      null,
      _entriesFromMap(e.substring(1, e.length - 1), paramNames),
    );
  }

  // Helper call e.g. `_sceneData(sceneName, sceneUuid, canvasUuid)`.
  final helper = RegExp(
    r'^([A-Za-z_]\w*)\((.*)\)$',
    dotAll: true,
  ).firstMatch(e);
  if (helper != null) {
    return _ReqSpec(null, _entriesFromExpr(helper.group(0)!, paramNames));
  }

  stderr.writeln(
    'gen_apis: unsupported requestData expression for $requestType: $e',
  );
  exit(1);
}

List<String> _entriesFromExpr(String expr, Set<String> paramNames) {
  final e = expr.trim();
  if (e.startsWith('{') && e.endsWith('}')) {
    return _entriesFromMap(e.substring(1, e.length - 1), paramNames);
  }
  final direct = RegExp(r'^([A-Za-z_]\w*)(\?)?(\.toJson\(\))?$').firstMatch(e);
  if (direct != null && paramNames.contains(direct.group(1))) {
    return [direct.group(1)!];
  }
  final helper = RegExp(
    r'^([A-Za-z_]\w*)\((.*)\)$',
    dotAll: true,
  ).firstMatch(e);
  if (helper != null) {
    final entries = <String>[];
    for (final raw in _splitTopLevel(helper.group(2)!)) {
      final arg = raw.trim();
      if (arg.isEmpty) continue;
      final id = RegExp(r'^([A-Za-z_]\w*)$').firstMatch(arg)?.group(1);
      if (id == null || !paramNames.contains(id)) {
        stderr.writeln('gen_apis: unsupported helper arg "$arg" in $e');
        exit(1);
      }
      entries.add(id);
    }
    return entries;
  }
  stderr.writeln('gen_apis: unsupported requestData value: $e');
  exit(1);
}

List<String> _entriesFromMap(String mapBody, Set<String> paramNames) {
  final entries = <String>[];
  for (final raw in _splitTopLevel(mapBody)) {
    var part = raw.trim();
    if (part.isEmpty) continue;
    if (part.startsWith('...')) {
      part = part.substring(3).trim();
      // `...x.toJson()` -> object spread of param `x`.
      final toJson = RegExp(r'^([A-Za-z_]\w*)\.toJson\(\)$').firstMatch(part);
      if (toJson != null && paramNames.contains(toJson.group(1))) {
        entries.add('...${toJson.group(1)}');
        continue;
      }
      // `..._helper(a, b, c)` -> one field per helper arg (names == keys).
      final helper = RegExp(
        r'^([A-Za-z_]\w*)\((.*)\)$',
        dotAll: true,
      ).firstMatch(part);
      if (helper != null) {
        for (final a in _splitTopLevel(helper.group(2)!)) {
          final id = a.trim();
          if (id.isEmpty) continue;
          if (!paramNames.contains(id)) {
            stderr.writeln('gen_apis: unsupported spread arg "$id" in $part');
            exit(1);
          }
          entries.add(id);
        }
        continue;
      }
      stderr.writeln('gen_apis: unsupported spread "$part"');
      exit(1);
    }

    final colon = _topLevelIndexOf(part, ':');
    if (colon == -1) {
      stderr.writeln('gen_apis: unsupported map entry "$part"');
      exit(1);
    }
    final key = _unquote(part.substring(0, colon).trim());
    var value = part.substring(colon + 1).trim();
    if (value.startsWith('?')) value = value.substring(1).trim();
    // Strip enum/model accessors: `.code`, `.toJson()`, `?.toJson()`.
    final ref = RegExp(r'^([A-Za-z_]\w*)').firstMatch(value)?.group(1);
    if (ref == null || !paramNames.contains(ref)) {
      stderr.writeln(
        'gen_apis: map entry "$part" does not reference a parameter',
      );
      exit(1);
    }
    entries.add(ref == key ? ref : '$key: $ref');
  }
  return entries;
}

String _emitMethod(_ParsedMethod m) {
  final tsName = _camel(m.requestType);
  final required = m.params.where((p) => p.required).toList();
  final optional = m.params.where((p) => !p.required).toList();

  String renderParam(_Param p) {
    final type = _tsType(p.dartType);
    if (p.required) return '${p.name}: $type';
    if (p.defaultValue != null) {
      return '${p.name}: $type = ${_tsDefault(p.defaultValue!)}';
    }
    return '${p.name}?: $type';
  }

  final sig = [
    ...required.map(renderParam),
    ...optional.map(renderParam),
  ].join(', ');

  String callArgs;
  if (m.directParam != null) {
    callArgs = ", ${m.directParam}";
  } else if (m.entries.isEmpty) {
    callArgs = '';
  } else {
    final entries = m.entries.join(', ');
    if ('    this.call(\'${m.requestType}\', { $entries });'.length <= 80) {
      callArgs = ', { $entries }';
    } else {
      final buf = StringBuffer(', {\n');
      for (final e in m.entries) {
        buf.writeln('      $e,');
      }
      buf.write('    }');
      callArgs = buf.toString();
    }
  }

  final buf = StringBuffer()
    ..writeln(
      '  async $tsName($sig): Promise<${m.isVoid ? 'void' : 'Record<string, any>'}> {',
    );
  if (m.isVoid) {
    buf.writeln("    await this.call('${m.requestType}'$callArgs);");
  } else {
    buf.writeln("    return this.call('${m.requestType}'$callArgs);");
  }
  buf.writeln('  }');
  return buf.toString();
}

String _camel(String requestType) =>
    requestType[0].toLowerCase() + requestType.substring(1);

String _tsType(String dartType) {
  var t = dartType.trim();
  if (t.endsWith('?')) t = t.substring(0, t.length - 1).trim();
  if (t == 'String') return 'string';
  if (t == 'int' || t == 'double' || t == 'num') return 'number';
  if (t == 'bool') return 'boolean';
  if (t == 'dynamic' || t == 'Object' || t == 'void') return 'any';
  if (t.startsWith('List<') || t.startsWith('Set<')) {
    final inner = t.substring(t.indexOf('<') + 1, t.lastIndexOf('>')).trim();
    return inner == 'String' ? 'string[]' : 'any[]';
  }
  if (t.startsWith('Map<')) return 'Record<string, any>';
  if (t.startsWith('Obs')) return 'string'; // enums
  if (t == 'SourceScreenshot' ||
      t == 'VideoSettings' ||
      t == 'KeyModifiers' ||
      t == 'SceneItemEnableStateChanged' ||
      t == 'RequestData' ||
      t == 'SceneItemTransform') {
    return 'Record<string, any>';
  }
  // Model / response classes default to a loose object.
  return 'Record<string, any>';
}

String _tsDefault(String dartDefault) {
  final d = dartDefault.trim();
  if (d == 'true' || d == 'false') return d;
  if (RegExp(r'^-?\d+(\.\d+)?$').hasMatch(d)) return d;
  return _unquote(d);
}

List<_Param>? _parseParams(String text) {
  final result = <_Param>[];
  var t = text.trim();
  if (t.isEmpty) return result;

  void addSection(
    String section, {
    required bool named,
    required bool optionalPositional,
  }) {
    for (final raw in _splitTopLevel(section)) {
      final p = raw.trim();
      if (p.isEmpty) continue;
      final parsed = _parseParam(
        p,
        named: named,
        optionalPositional: optionalPositional,
      );
      if (parsed == null) {
        stderr.writeln('gen_apis: cannot parse parameter "$p"');
        exit(1);
      }
      result.add(parsed);
    }
  }

  // Positional part may be followed by a named `{...}` or optional `[...]`.
  final braceAt = _topLevelIndexAny(t, ['{', '[']);
  if (braceAt == -1) {
    addSection(t, named: false, optionalPositional: false);
    return result;
  }
  final posPart = t.substring(0, braceAt).trim();
  if (posPart.isNotEmpty) {
    addSection(posPart, named: false, optionalPositional: false);
  }
  final open = t[braceAt];
  final close = open == '{' ? '}' : ']';
  final closeAt = _findMatching(t, braceAt, open, close);
  if (closeAt == -1) return null;
  final inner = t.substring(braceAt + 1, closeAt);
  addSection(inner, named: open == '{', optionalPositional: open == '[');
  return result;
}

_Param? _parseParam(
  String raw, {
  required bool named,
  required bool optionalPositional,
}) {
  var p = raw.trim();
  if (p.isEmpty) return null;
  var required = !named && !optionalPositional;
  if (named) {
    if (p.startsWith('required ')) {
      required = true;
      p = p.substring('required '.length).trim();
    } else {
      required = false;
    }
  }
  String? defaultValue;
  final eq = _topLevelIndexOf(p, '=');
  if (eq != -1) {
    defaultValue = p.substring(eq + 1).trim();
    p = p.substring(0, eq).trim();
  }
  final m = RegExp(r'([A-Za-z_]\w*)\s*$').firstMatch(p);
  if (m == null) return null;
  final name = m.group(1)!;
  final type = p.substring(0, m.start).trim();
  if (type.isEmpty) return null;
  return _Param(name, type, required, defaultValue);
}

// ---------------------------------------------------------------------------
// Minimal source scanning helpers
// ---------------------------------------------------------------------------

int _skipWs(String s, int i) {
  while (i < s.length) {
    final c = s.codeUnitAt(i);
    if (c == 0x20 || c == 0x09 || c == 0x0A || c == 0x0D) {
      i++;
    } else {
      break;
    }
  }
  return i;
}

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

int _findStatementEnd(String s, int start) {
  var i = start;
  var depth = 0;
  while (i < s.length) {
    final ch = s[i];
    if (ch == "'" || ch == '"') {
      i = _skipString(s, i);
      continue;
    }
    if (ch == '(' || ch == '[' || ch == '{') depth++;
    if (ch == ')' || ch == ']' || ch == '}') depth--;
    if (ch == ';' && depth == 0) return i;
    i++;
  }
  return s.length;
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

List<String> _splitTopLevel(String s) {
  final out = <String>[];
  var depth = 0;
  var start = 0;
  var i = 0;
  while (i < s.length) {
    final ch = s[i];
    if (ch == "'" || ch == '"') {
      i = _skipString(s, i);
      continue;
    }
    if (ch == '(' || ch == '[' || ch == '{' || ch == '<') depth++;
    if (ch == ')' || ch == ']' || ch == '}' || ch == '>') depth--;
    if (ch == ',' && depth == 0) {
      out.add(s.substring(start, i));
      start = i + 1;
    }
    i++;
  }
  out.add(s.substring(start));
  return out;
}

int _topLevelIndexOf(String s, String needle) {
  var depth = 0;
  var i = 0;
  while (i < s.length) {
    final ch = s[i];
    if (ch == "'" || ch == '"') {
      i = _skipString(s, i);
      continue;
    }
    if (ch == '(' || ch == '[' || ch == '{' || ch == '<') depth++;
    if (ch == ')' || ch == ']' || ch == '}' || ch == '>') depth--;
    if (depth == 0 && s.startsWith(needle, i)) return i;
    i++;
  }
  return -1;
}

int _topLevelIndexAny(String s, List<String> needles) {
  var depth = 0;
  var i = 0;
  while (i < s.length) {
    final ch = s[i];
    if (ch == "'" || ch == '"') {
      i = _skipString(s, i);
      continue;
    }
    if (depth == 0) {
      for (final n in needles) {
        if (s.startsWith(n, i)) return i;
      }
    }
    if (ch == '(' || ch == '[' || ch == '{' || ch == '<') depth++;
    if (ch == ')' || ch == ']' || ch == '}' || ch == '>') depth--;
    i++;
  }
  return -1;
}

String _unquote(String s) {
  final t = s.trim();
  if (t.length >= 2 &&
      ((t.startsWith("'") && t.endsWith("'")) ||
          (t.startsWith('"') && t.endsWith('"')))) {
    return t.substring(1, t.length - 1);
  }
  return t;
}

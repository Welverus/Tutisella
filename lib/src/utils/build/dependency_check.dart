import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:package_config/package_config.dart';

import '../helpers/print.dart';

class DependencyCheck {
  final Uri configUri;
  late final PackageConfig _config;
  late final Set<String> _serverLibraries;
  late final Set<String> _clientLibraries;
  final Map<String, String> _sources = {};
  final Map<Uri, String> _paths = {};
  final Map<(String, bool), List<String>> _edges = {};
  DependencyCheck._(this.configUri);
  String get configPath => configUri.toFilePath();

  static T? _fail<T>(String message) {
    error(message, sender: 'SECURITY', bold: true);
    return null;
  }

  static Future<DependencyCheck?> run({
    required Uri main,
    required Uri app,
    required Uri client,
    required List<String> sharedFiles,
  }) async {
    try {
      final config = await Isolate.packageConfig;
      if (config == null || config.scheme != 'file') {
        return _fail('Paket yapılandırması bulunamadı. Derleme iptal edildi.');
      }
      final check = DependencyCheck._(config);
      if (!check._initialize()) return null;
      if (!check._check(
        main: main,
        app: app,
        client: client,
        sharedFiles: sharedFiles,
      )) {
        return null;
      }
      return check;
    } catch (e) {
      return _fail('Bağımlılık denetimi tamamlanamadı: $e');
    }
  }

  bool _initialize() {
    final config = _read(configUri);
    if (config == null) return false;
    _config = PackageConfig.parseString(config, configUri);
    final executable = File(
      File(Platform.resolvedExecutable).resolveSymbolicLinksSync(),
    );
    final libraries = executable.parent.parent.uri.resolve(
      'lib/libraries.json',
    );
    final server = _getLibraries(libraries, 'vm');
    if (server == null) return false;
    final client = _getLibraries(libraries, 'dart2js');
    if (client == null) return false;
    _serverLibraries = server;
    _clientLibraries = client;
    _clientLibraries.removeAll({
      'html',
      'html_common',
      'indexed_db',
      'js',
      'js_util',
      'svg',
      'web_audio',
      'web_gl',
    });
    return true;
  }

  Set<String>? _getLibraries(Uri uri, String target) {
    final active = <(Uri, String)>{};
    Map<String, dynamic>? load(Uri uri, String target) {
      final key = (uri, target);
      if (!active.add(key)) {
        return _fail('SDK yapılandırmasında döngü bulundu.');
      }
      final source = _read(uri);
      if (source == null) return null;
      final json = jsonDecode(source);
      final specification = json[target];
      if (specification is! Map) return _fail('SDK hedefi bulunamadı: $target');
      final libraries = <String, dynamic>{};
      for (final item in specification['include'] ?? []) {
        final included = load(
          item['path'] == null ? uri : uri.resolve(item['path']),
          item['target'],
        );
        if (included == null) return null;
        libraries.addAll(included);
      }
      libraries.addAll(
        Map<String, dynamic>.from(specification['libraries'] ?? {}),
      );
      active.remove(key);
      return libraries;
    }

    final libraries = load(uri, target);
    if (libraries == null) return null;
    return {
      for (final entry in libraries.entries)
        if (!entry.key.startsWith('_') &&
            entry.value['support_conditional_import'] != false)
          entry.key,
    };
  }

  File? _resolve(Uri uri) {
    if (uri.hasQuery || uri.hasFragment) {
      return _fail('Geçersiz dosya adresi: $uri');
    }
    final resolved = uri.scheme == 'package' ? _config.resolve(uri) : uri;
    if (resolved == null || resolved.scheme != 'file') {
      return _fail('Bağımlılık çözümlenemedi: $uri');
    }
    return File.fromUri(resolved);
  }

  String? _path(Uri uri) {
    final file = _resolve(uri);
    if (file == null) return null;
    if (!file.existsSync()) return _fail('Bağımlılık bulunamadı: $uri');
    final path = file.resolveSymbolicLinksSync();
    final previous = _paths[uri];
    if (previous != null && previous != path) {
      return _fail('Dosya konumu değişti: $uri');
    }
    _paths[uri] = path;
    return path;
  }

  String? _read(Uri uri) {
    final path = _path(uri);
    if (path == null) return null;
    return _sources.putIfAbsent(path, () => File(path).readAsStringSync());
  }

  String? _select(NamespaceDirective directive, Set<String> libraries) {
    for (final condition in directive.configurations) {
      final name = condition.name.toSource().replaceAll(RegExp(r'\s+'), '');
      if (!name.startsWith('dart.library.')) {
        return _fail('Desteklenmeyen koşullu aktarım: $name');
      }
      final library = name.substring('dart.library.'.length);
      final actual = libraries.contains(library) ? 'true' : null;
      final expected = condition.value?.stringValue ?? 'true';
      if (actual == expected) {
        return condition.uri.stringValue ?? _fail('Geçersiz koşullu aktarım.');
      }
    }
    return directive.uri.stringValue ?? _fail('Geçersiz aktarım.');
  }

  List<String>? _dependencies(Uri uri, bool isClient) {
    final path = _path(uri);
    if (path == null) return null;
    final cached = _edges[(path, isClient)];
    if (cached != null) return cached;
    final source = _read(uri);
    if (source == null) return null;
    final libraries = isClient ? _clientLibraries : _serverLibraries;
    final parsed = parseString(
      content: source,
      path: path,
      throwIfDiagnostics: false,
    );
    if (parsed.errors.isNotEmpty) {
      return _fail(
        'Dart dosyası çözümlenemedi: $uri\n${parsed.errors.join('\n')}',
      );
    }
    final dependencies = <String>[];
    for (final directive in parsed.unit.directives) {
      if (directive is NamespaceDirective) {
        final value = _select(directive, libraries);
        if (value == null) return null;
        dependencies.add(value);
      } else if (directive is PartDirective) {
        final value = directive.uri.stringValue;
        if (value == null) return _fail('Geçersiz part bağlantısı: $uri');
        dependencies.add(value);
      }
    }
    _edges[(path, isClient)] = dependencies;
    return dependencies;
  }

  Map<String, List<Uri>>? _walk(
    Uri root, {
    required bool isClient,
    String? excluded,
  }) {
    final files = <String, List<Uri>>{};
    final visited = <Uri>{};
    final pending = <(Uri, List<Uri>)>[
      (root, [root]),
    ];
    while (pending.isNotEmpty) {
      final (uri, chain) = pending.removeLast();
      if (!visited.add(uri)) continue;
      if (uri.scheme == 'dart') {
        if (isClient && !_clientLibraries.contains(uri.path)) {
          return _fail(
            "İstemcide yasak kütüphane: $uri\n${chain.join(' -> ')}",
          );
        }
        continue;
      }
      final path = _path(uri);
      if (path == null) return null;
      if (path == excluded) continue;
      files.putIfAbsent(path, () => chain);
      final dependencies = _dependencies(uri, isClient);
      if (dependencies == null) return null;
      for (final dependency in dependencies) {
        final next = uri.resolve(dependency);
        pending.add((next, [...chain, next]));
      }
    }
    return files;
  }

  bool _check({
    required Uri main,
    required Uri app,
    required Uri client,
    required List<String> sharedFiles,
  }) {
    info('Bağımlılıklar denetleniyor...', sender: 'SECURITY');
    final mainPath = _path(main);
    if (mainPath == null) return false;
    final appPath = _path(app);
    if (appPath == null) return false;
    final server = _walk(main, isClient: false, excluded: appPath);
    if (server == null) return false;
    final browser = _walk(client, isClient: true);
    if (browser == null) return false;
    final frameworkServer = _walk(
      Uri.parse('package:tutisella/tutisella.dart'),
      isClient: false,
    );
    if (frameworkServer == null) return false;
    final frameworkClient = _walk(
      Uri.parse('package:tutisella/client.dart'),
      isClient: true,
    );
    if (frameworkClient == null) return false;
    final frameworkShared = frameworkServer.keys.toSet().intersection(
      frameworkClient.keys.toSet(),
    );
    final frameworkRoot = Directory.fromUri(_config['tutisella']!.packageUriRoot)
        .resolveSymbolicLinksSync();
    final allowed = <String>{};
    for (final file in sharedFiles) {
      final path = _path(main.resolve(file));
      if (path == null) return false;
      allowed.add(path);
    }
    final shared = server.keys
        .toSet()
        .intersection(browser.keys.toSet())
        .difference(frameworkShared);
    info('${browser.length} dosya incelendi.', sender: 'CLIENT');
    info('${server.length} dosya incelendi.', sender: 'SERVER');
    bool rejected = false;
    for (final path in shared) {
      final frameworkPrivate =
          path.startsWith('$frameworkRoot${Platform.pathSeparator}') &&
          frameworkServer.containsKey(path) &&
          !frameworkClient.containsKey(path);
      if (path != mainPath && !frameworkPrivate && allowed.contains(path)) {
        success('Ortak dosya: $path', sender: 'SHARED');
        continue;
      }
      rejected = true;
      error('Çakışan dosya: $path', sender: 'SECURITY');
      error("CLIENT: ${browser[path]!.join(' -> ')}", sender: 'SECURITY');
      error("SERVER: ${server[path]!.join(' -> ')}", sender: 'SECURITY');
    }
    if (rejected) {
      error(
        'Güvenlik denetimi başarısız. Derleme iptal edildi.',
        sender: 'SECURITY',
      );
      return false;
    }
    success('Bağımlılık denetimi başarılı.', sender: 'SECURITY');
    return true;
  }

  bool verifyUnchanged() {
    try {
      for (final entry in _paths.entries) {
        final file = _resolve(entry.key);
        if (file == null) return false;
        if (file.resolveSymbolicLinksSync() != entry.value) {
          error('Derleme sırasında dosya yolu değişti.', sender: 'SECURITY');
          return false;
        }
      }
      for (final entry in _sources.entries) {
        if (File(entry.key).readAsStringSync() != entry.value) {
          error(
            'Derleme sırasında dosya değişti: ${entry.key}',
            sender: 'SECURITY',
          );
          return false;
        }
      }
      return true;
    } catch (e) {
      error('Derleme çıktısı doğrulanamadı: $e', sender: 'SECURITY');
      return false;
    }
  }
}

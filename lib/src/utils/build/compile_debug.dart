import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'compile.dart';
import '../helpers/print.dart';

class DebugCompiler {
  final List<String> sharedFiles;
  final Future<bool> Function()? onCompiled;
  DebugCompiler({List<String> sharedFiles = const [], this.onCompiled})
    : sharedFiles = List.unmodifiable(sharedFiles);
  int version = DateTime.now().microsecondsSinceEpoch;
  List<int>? source;
  bool _running = false;
  Map<String, (int, int)> _files = {};
  Future<bool> start() async {
    _files = await _snapshot();
    if (!await _compile()) return false;
    Timer.periodic(const Duration(milliseconds: 500), (_) => _check());
    return true;
  }

  Future<void> _check() async {
    if (_running) return;
    _running = true;
    try {
      final files = await _snapshot();
      final changed =
          files.length != _files.length ||
          files.entries.any((e) => _files[e.key] != e.value);
      if (!changed) return;
      _files = files;
      await _compile();
    } catch (e) {
      error(e.toString());
    } finally {
      _running = false;
    }
  }

  Future<bool> _compile() async {
    final stopwatch = Stopwatch()..start();
    bool rejected = false;
    warning("Dart kodları derleniyor...", bold: true);
    final result = await compileClient(
      (e) => error(e, bold: true),
      isDebugMode: true,
      buildId: (version + 1).toString(),
      sharedFiles: sharedFiles,
      onRejected: () {
        rejected = true;
        source = null;
      },
    );
    if (!result) {
      warning(
        rejected
            ? "Güvenlik denetimi başarısız. JavaScript sunumu durduruldu."
            : "Derleme başarısız. Önceki çıktı korunuyor.",
      );
      return false;
    }
    if (onCompiled != null && !await onCompiled!()) {
      return false;
    }
    source = await File("build/main.js").readAsBytes();
    version++;
    stopwatch.stop();
    success(
      "Derleme tamamlandı. ${stopwatch.elapsedMilliseconds} ms",
      bold: true,
    );
    return true;
  }

  Future<Map<String, (int, int)>> _snapshot() async {
    final files = <String, (int, int)>{};
    final visited = <String>{};
    Future<void> register(File file) async {
      final stat = await file.stat();
      if (stat.type != FileSystemEntityType.file) return;
      files[file.absolute.path] = (
        stat.modified.microsecondsSinceEpoch,
        stat.size,
      );
    }

    Future<void> scan(Directory directory) async {
      if (!visited.add(directory.absolute.path)) return;
      await for (final entity in directory.list(followLinks: false)) {
        final name = entity.uri.pathSegments.where((e) => e.isNotEmpty).last;
        if (name.startsWith(".")) continue;
        if (entity is Directory) {
          if (const {"build", "assets", "node_modules"}.contains(name)) {
            continue;
          }
          await scan(entity);
        } else if (entity is File && name.endsWith(".dart")) {
          await register(entity);
        }
      }
    }

    await scan(Directory.current);
    await scan(File.fromUri(Platform.script).parent);
    final config = await Isolate.packageConfig;
    if (config != null && config.scheme == "file") {
      await register(File.fromUri(config));
    }
    return files;
  }
}

import 'dart:io';
import 'dart:convert';

import 'package:tutisella/src/utils/helpers/print.dart';

import 'dependency_check.dart';

Future<bool> compileClient(
  Function(String error) onError, {
  bool isDebugMode = false,
  String buildId = "",
  List<String> sharedFiles = const [],
  void Function()? onRejected,
}) async {
  final directory = File.fromUri(Platform.script).parent;
  final app = File("${directory.path}/app.dart");
  if (!await app.exists()) {
    onError("Sayfalarınızı app.dart içerisinde tanımlamalısınız.");
    onRejected?.call();
    return false;
  }
  final build = Directory("build").absolute;
  await build.create(recursive: true);
  final oldDirectories = <Directory>[];
  for (final parent in [directory, build]) {
    await for (final entity in parent.list(followLinks: false)) {
      final name = entity.uri.pathSegments.where((e) => e.isNotEmpty).last;
      if (entity is Directory && name.startsWith(".tutisella_")) {
        oldDirectories.add(entity);
      }
    }
  }
  final temp = await directory.createTemp(".tutisella_");
  try {
    final output = await build.createTemp(".tutisella_");
    try {
      final main = File("${temp.path}/main.dart");
      await main.writeAsString("""
import 'package:tutisella/client.dart';
import 'package:tutisella/tutisella.dart' show setState;
import 'package:tutisella/src/utils/helpers/print.dart' as log;
import '../app.dart';
void main() {
  log.setPrintLang(log.PrintLang.${currentPrintLang.name});
  initClient(pages, buildId: ${jsonEncode(buildId)});
  ${isDebugMode ? "setState();" : ""}
}
""");
      final check = await DependencyCheck.run(
        main: Platform.script,
        app: app.uri,
        client: main.uri,
        sharedFiles: sharedFiles,
      );
      if (check == null) {
        onRejected?.call();
        return false;
      }
      final result = await Process.run(Platform.resolvedExecutable, [
        "compile",
        "js",
        "--packages=${check.configPath}",
        "--no-deprecated-js-interop",
        main.path,
        "-o",
        "${output.path}/main.js",
      ]);
      if (result.exitCode != 0) {
        onError("${result.stdout}\n${result.stderr}".trim());
        return false;
      }
      if (!check.verifyUnchanged()) {
        onRejected?.call();
        return false;
      }
      await File("${output.path}/main.js").rename("${build.path}/main.js");
      for (final old in oldDirectories) {
        try {
          if (await old.exists()) {
            await old.delete(recursive: true);
          }
        } catch (e) {
          onError("Geçici klasör temizlenemedi: $e");
        }
      }
      return true;
    } finally {
      await output.delete(recursive: true);
    }
  } catch (e) {
    onError(e.toString());
    return false;
  } finally {
    await temp.delete(recursive: true);
  }
}

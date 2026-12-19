import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

import '../helpers/print.dart' as log;
import 'file_rules.dart';

bool _pickerOpened = false;
Future<web.File?> _selectFile(Set<String> allowed) async {
  if (_pickerOpened) return null;
  final body = web.document.body;
  if (body == null) return null;
  _pickerOpened = true;
  final input = web.document.createElement("input") as web.HTMLInputElement;
  final completer = Completer<web.File?>();
  input.type = "file";
  input.multiple = false;
  input.style.setProperty("display", "none");
  input.accept = allowed.map((value) => ".$value").join(",");
  final change = ((web.Event event) {
    if (!completer.isCompleted) {
      completer.complete(input.files?.item(0));
    }
  }).toJS;
  final cancel = ((web.Event event) {
    if (!completer.isCompleted) {
      completer.complete(null);
    }
  }).toJS;
  try {
    input.addEventListener("change", change);
    input.addEventListener("cancel", cancel);
    body.appendChild(input);
    input.click();
    return await completer.future;
  } finally {
    input.removeEventListener("change", change);
    input.removeEventListener("cancel", cancel);
    input.remove();
    _pickerOpened = false;
  }
}

/// [🇬🇧] Opens the browser file dialog, validates the file, uploads it, and returns its URL.
///
/// [🇹🇷] Tarayıcı dosya seçim penceresini açar, dosyayı doğrular, yükler ve URL'sini döndürür.
///
/// [🇮🇳] ब्राउज़र फ़ाइल डायलॉग खोलता है, फ़ाइल को सत्यापित और अपलोड करता है, तथा उसका URL लौटाता है।
///
/// Example:
/// ```dart
/// final url = await pickFile(allowedExtensions: ["png", "jpg"]);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<String?> pickFile({
  List<String> allowedExtensions = const [],
  List<String> blockedExtensions = FileRules.defaultBlocked,
  int? maxFileSize,
  Duration timeout = const Duration(seconds: 150),
}) async {
  final allowed = FileRules.normalize(allowedExtensions);
  final blocked = FileRules.normalize(blockedExtensions);
  if (!FileRules.validExtensions(allowed) ||
      !FileRules.validExtensions(blocked) ||
      (maxFileSize != null && maxFileSize <= 0) ||
      timeout.inMicroseconds <= 0) {
    log.warning("Geçersiz dosya seçim ayarları.", sender: "UPLOAD");
    return null;
  }
  final selectable = allowed.difference(blocked);
  if (allowed.isNotEmpty && selectable.isEmpty) {
    log.warning("Seçilebilir dosya türü yok.", sender: "UPLOAD");
    return null;
  }
  Timer? timer;
  try {
    final file = await _selectFile(selectable);
    if (file == null) return null;
    if (!FileRules.accepts(file.name, allowed, blocked)) {
      log.warning("Dosya türü kabul edilmiyor.", sender: "UPLOAD");
      return null;
    }
    if (maxFileSize != null && file.size > maxFileSize) {
      log.warning("Dosya çok büyük.", sender: "UPLOAD");
      return null;
    }
    final controller = web.AbortController();
    timer = Timer(timeout, () {
      controller.abort();
    });
    final headers = web.Headers();
    headers.set("Content-Type", "application/octet-stream");
    headers.set("X-Tutisella-Upload", "1");
    headers.set("X-Tutisella-Filename", Uri.encodeComponent(file.name));
    final response = await web.window
        .fetch(
          FileRules.uploadPath.toJS,
          web.RequestInit(
            method: "POST",
            headers: headers,
            body: file,
            credentials: "same-origin",
            mode: "same-origin",
            redirect: "error",
            cache: "no-store",
            signal: controller.signal,
          ),
        )
        .toDart;
    final data = jsonDecode((await response.text().toDart).toDart);
    if (!response.ok) {
      final message = data is Map ? data["error"]?.toString() : null;
      log.warning(
        message ?? "Dosya yüklenemedi: ${response.status}",
        sender: "UPLOAD",
      );
      return null;
    }
    if (data is! Map) return null;
    final url = data["url"];
    if (url is! String ||
        !RegExp(r"^/_tutisella/files/[a-f0-9]{32}$").hasMatch(url)) {
      return null;
    }
    return url;
  } catch (e) {
    log.warning("Dosya yüklenemedi: $e", sender: "UPLOAD");
    return null;
  } finally {
    timer?.cancel();
  }
}

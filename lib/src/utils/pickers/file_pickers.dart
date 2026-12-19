part of '../state/reactive_web.dart';

void Function()? _cancelActiveFilePicker;
Future<List<PickedFile>?> _selectPickerFiles({
  required bool multiple,
  required List<String> allowedExtensions,
  required int maxFiles,
  int? maxFileSize,
  bool imagesOnly = false,
}) async {
  if (_cancelActiveFilePicker != null ||
      maxFiles < 1 ||
      (maxFileSize != null && maxFileSize <= 0)) {
    return null;
  }
  final root = _getOverlayRoot();
  if (root == null) return null;
  final extensions = allowedExtensions.map((value) {
    return value.trim().toLowerCase().replaceFirst(RegExp(r"^\."), "");
  }).toSet();
  if (extensions.any((value) {
    return !RegExp(r"^[a-z0-9][a-z0-9_+-]{0,19}$").hasMatch(value);
  })) {
    return null;
  }
  final input = _pickerInput(type: "file");
  input.multiple = multiple;
  input.accept = imagesOnly
      ? "image/*"
      : extensions.map((value) => ".$value").join(",");
  input.style.setProperty("display", "none");
  final completer = Completer<List<PickedFile>?>();
  void cancel() {
    if (!completer.isCompleted) completer.complete(null);
  }

  _cancelActiveFilePicker = cancel;
  final changeListener = ((web.Event event) {
    if (completer.isCompleted) return;
    final files = input.files;
    if (files == null || files.length == 0 || files.length > maxFiles) {
      cancel();
      return;
    }
    final result = <PickedFile>[];
    for (int i = 0; i < files.length; i++) {
      final file = files.item(i);
      if (file == null) {
        cancel();
        return;
      }
      final picked = PickedFile(
        name: file.name,
        mimeType: file.type,
        size: file.size,
        reader: () async {
          final buffer = await file.arrayBuffer().toDart;
          return buffer.toDart.asUint8List();
        },
      );
      if ((extensions.isNotEmpty && !extensions.contains(picked.extension)) ||
          (maxFileSize != null && picked.size > maxFileSize) ||
          (imagesOnly && !picked.mimeType.startsWith("image/"))) {
        log.warning("Seçilen dosya kabul edilmiyor.", sender: "PICKER");
        cancel();
        return;
      }
      result.add(picked);
    }
    completer.complete(result);
  }).toJS;
  final cancelListener = ((web.Event event) {
    cancel();
  }).toJS;
  try {
    input.addEventListener("change", changeListener);
    input.addEventListener("cancel", cancelListener);
    final modal = _modals.isEmpty ? null : _modals.last;
    if (modal != null) {
      modal.host.appendChild(input);
      unawaited(
        modal.result.future.then<void>((_) {
          cancel();
        }),
      );
    } else {
      root.appendChild(input);
    }
    input.click();
    return await completer.future;
  } catch (e) {
    log.warning("Dosya seçilemedi: $e", sender: "PICKER");
    return null;
  } finally {
    input.removeEventListener("change", changeListener);
    input.removeEventListener("cancel", cancelListener);
    input.remove();
    if (identical(_cancelActiveFilePicker, cancel)) {
      _cancelActiveFilePicker = null;
    }
  }
}

/// [🇬🇧] Prompts the user to choose a single local file and returns a [PickedFile].
///
/// [🇹🇷] Kullanıcının tek bir yerel dosya seçmesini ister ve bir [PickedFile] döndürür.
///
/// [🇮🇳] उपयोगकर्ता से एक स्थानीय फ़ाइल चुनने के लिए कहता है और [PickedFile] लौटाता है।
///
/// Example:
/// ```dart
/// final file = await showFilePicker(allowedExtensions: ["pdf"]);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<PickedFile?> showFilePicker({
  List<String> allowedExtensions = const [],
  int? maxFileSize,
}) async {
  final result = await _selectPickerFiles(
    multiple: false,
    allowedExtensions: allowedExtensions,
    maxFiles: 1,
    maxFileSize: maxFileSize,
  );
  return result?.firstOrNull;
}

/// [🇬🇧] Prompts the user to choose multiple local files and returns a [PickedFile] list.
///
/// [🇹🇷] Kullanıcının birden fazla yerel dosya seçmesini ister ve [PickedFile] listesi döndürür.
///
/// [🇮🇳] उपयोगकर्ता से एकाधिक स्थानीय फ़ाइलें चुनने के लिए कहता है और [PickedFile] सूची लौटाता है।
///
/// Example:
/// ```dart
/// final files = await showFilesPicker(maxFiles: 5);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<List<PickedFile>?> showFilesPicker({
  List<String> allowedExtensions = const [],
  int? maxFileSize,
  int maxFiles = 20,
}) {
  return _selectPickerFiles(
    multiple: true,
    allowedExtensions: allowedExtensions,
    maxFiles: maxFiles,
    maxFileSize: maxFileSize,
  );
}

/// [🇬🇧] Prompts the user to select a single image file and returns a [PickedFile].
///
/// [🇹🇷] Kullanıcının tek bir görsel dosyası seçmesini ister ve bir [PickedFile] döndürür.
///
/// [🇮🇳] उपयोगकर्ता से एक छवि फ़ाइल चुनने के लिए कहता है और [PickedFile] लौटाता है।
///
/// Example:
/// ```dart
/// final image = await showImagePicker();
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<PickedFile?> showImagePicker({int? maxFileSize}) async {
  final result = await _selectPickerFiles(
    multiple: false,
    allowedExtensions: const [],
    maxFiles: 1,
    maxFileSize: maxFileSize,
    imagesOnly: true,
  );
  return result?.firstOrNull;
}

import 'package:ansicolor/ansicolor.dart';
import 'package:tutisella/src/utils/languages/print_en.dart';

enum PrintLang { trTR, enEN }

PrintLang _printLang = PrintLang.trTR;
PrintLang get currentPrintLang => _printLang;
void setPrintLang(PrintLang lang) {
  _printLang = lang;
}

String _translate(String message) {
  if (_printLang == PrintLang.trTR) {
    return message;
  }
  final translations = switch (_printLang) {
    PrintLang.trTR => const <String, String>{},
    PrintLang.enEN => printEN,
  };
  message = message.replaceAllMapped(
    RegExp(r'(\S+) renk değeri 0 ile (\d+) arasında olmalı\.'),
    (match) => "${match[1]} color value must be between 0 and ${match[2]}.",
  );
  message = message.replaceAllMapped(
    RegExp(r'Adım sayısı en az (\d+) olmalı\.'),
    (match) => "Step count must be at least ${match[1]}.",
  );
  message = message.replaceAllMapped(
    RegExp(r'(\S+) için (\d+) sayı gerekli\.'),
    (match) => "${match[1]} requires ${match[2]} numbers.",
  );
  message = message.replaceAllMapped(
    RegExp(r'(\S+) için desteklenmeyen değer\.'),
    (match) => "Unsupported value for ${match[1]}.",
  );
  for (final entry in translations.entries) {
    message = message.replaceAll(entry.key, entry.value);
  }
  return message;
}

void _print(
  String message,
  AnsiPen pen, {
  bool bold = false,
  String? sender,
  AnsiPen? penForSender,
  String level = 'LOG',
}) {
  message = _translate(message);
  String senderTitle = (sender ?? "").toUpperCase();
  if (senderTitle.isEmpty) {
    senderTitle = "SERVER";
  }
  if (const bool.fromEnvironment('dart.library.js_interop')) {
    print('[$level] [$senderTitle] $message');
    return;
  }
  String prefix = penForSender != null
      ? penForSender('\x1B[1m[$senderTitle] ')
      : '\x1B[1;90m[$senderTitle] \x1B[0m';
  print('$prefix${pen('${bold ? '\x1B[1m' : ''}$message')}');
}

void success(
  String message, {
  bool bg = false,
  bool bold = false,
  String? sender,
}) {
  _print(
    message,
    AnsiPen()..green(bg: bg),
    bold: bold,
    sender: sender,
    level: 'SUCCESS',
  );
}

void client(String message, {bool bg = false, bool bold = false}) {
  _print(
    message,
    AnsiPen()..blue(bg: bg),
    bold: bold,
    sender: "CLIENT",
    penForSender: AnsiPen()..blue(bg: bg),
  );
}

void error(
  String message, {
  bool bg = false,
  bool bold = false,
  String? sender,
}) {
  _print(
    message,
    AnsiPen()..red(bg: bg),
    bold: bold,
    sender: sender,
    level: 'ERROR',
  );
}

void warning(
  String message, {
  bool bg = false,
  bool bold = false,
  String? sender,
}) {
  _print(
    message,
    AnsiPen()..yellow(bg: bg),
    bold: bold,
    sender: sender,
    level: 'WARNING',
  );
}

void info(
  String message, {
  bool bg = false,
  bool bold = false,
  String? sender,
}) {
  _print(
    message,
    AnsiPen()..cyan(bg: bg),
    bold: bold,
    sender: sender,
    level: 'INFO',
  );
}

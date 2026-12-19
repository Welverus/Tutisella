import 'package:ansicolor/ansicolor.dart';
import 'package:tutisella/src/utils/languages/print_ar.dart';
import 'package:tutisella/src/utils/languages/print_az.dart';
import 'package:tutisella/src/utils/languages/print_de.dart';
import 'package:tutisella/src/utils/languages/print_en.dart';
import 'package:tutisella/src/utils/languages/print_fr.dart';
import 'package:tutisella/src/utils/languages/print_hi.dart';
import 'package:tutisella/src/utils/languages/print_ja.dart';
import 'package:tutisella/src/utils/languages/print_ko.dart';
import 'package:tutisella/src/utils/languages/print_pt.dart';
import 'package:tutisella/src/utils/languages/print_zh.dart';

/// [🇬🇧] Supported console and framework log languages passed to [Tutisella.init].
///
/// [🇹🇷] [Tutisella.init] içine verilen desteklenen sistem ve konsol günlük dilleridir.
///
/// [🇮🇳] [Tutisella.init] में दी जाने वाली समर्थित सिस्टम और कंसोल लॉग भाषाएँ हैं।
///
/// Example:
/// ```dart
/// Tutisella().init(pages, systemLanguage: PrintLang.enEN);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
enum PrintLang {
  trTR,
  enEN,
  deDE,
  frFR,
  zhCN,
  ptPT,
  arSA,
  hiIN,
  azAZ,
  koKR,
  jaJP,
}

const Map<PrintLang, Map<String, String>> _printMaps = {
  PrintLang.enEN: printEN,
  PrintLang.deDE: printDE,
  PrintLang.frFR: printFR,
  PrintLang.zhCN: printZH,
  PrintLang.ptPT: printPT,
  PrintLang.arSA: printAR,
  PrintLang.hiIN: printHI,
  PrintLang.azAZ: printAZ,
  PrintLang.koKR: printKO,
  PrintLang.jaJP: printJA,
};

final List<(RegExp, String)> _printPatterns = [
  (
    RegExp(r'(\S+) renk değeri 0 ile (\d+) arasında olmalı\.'),
    '__color_range__',
  ),
  (
    RegExp(r'Adım sayısı en az (\d+) olmalı\.'),
    '__min_steps__',
  ),
  (
    RegExp(r'(\S+) için (\d+) sayı gerekli\.'),
    '__numbers_required__',
  ),
  (
    RegExp(r'(\S+) için desteklenmeyen değer\.'),
    '__unsupported_value__',
  ),
];

PrintLang _printLang = PrintLang.trTR;
PrintLang get currentPrintLang => _printLang;
void setPrintLang(PrintLang lang) {
  _printLang = lang;
}

String _translate(String message) {
  final translations = _printMaps[_printLang];
  if (translations == null) {
    return message;
  }
  for (final (pattern, key) in _printPatterns) {
    final template = translations[key];
    if (template == null) continue;
    message = message.replaceAllMapped(pattern, (match) {
      var text = template;
      for (var i = 1; i <= match.groupCount; i++) {
        text = text.replaceAll('{$i}', match[i] ?? '');
      }
      return text;
    });
  }
  for (final entry in translations.entries) {
    if (entry.key.startsWith('__')) continue;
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

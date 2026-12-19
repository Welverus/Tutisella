part of '../attributes.dart';

/// [🇬🇧] Typed DOM `abort` event handler attribute.
///
/// [🇹🇷] DOM `abort` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `abort` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onAbort: HtmlOnAbort((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnAbort extends HtmlEventHandler {
  const HtmlOnAbort(super.callback) : super._();
}

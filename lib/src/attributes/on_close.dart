part of '../attributes.dart';

/// [🇬🇧] Typed DOM `close` event handler attribute.
///
/// [🇹🇷] DOM `close` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `close` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onClose: HtmlOnClose((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnClose extends HtmlEventHandler {
  const HtmlOnClose(super.callback) : super._();
}

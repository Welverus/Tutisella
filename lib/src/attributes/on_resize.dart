part of '../attributes.dart';

/// [🇬🇧] Typed DOM `resize` event handler attribute.
///
/// [🇹🇷] DOM `resize` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `resize` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onResize: HtmlOnResize((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnResize extends HtmlEventHandler {
  const HtmlOnResize(super.callback) : super._();
}

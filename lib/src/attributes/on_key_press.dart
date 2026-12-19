part of '../attributes.dart';

/// [🇬🇧] Typed DOM `key-press` event handler attribute.
///
/// [🇹🇷] DOM `key-press` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `key-press` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onKeyPress: HtmlOnKeyPress((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnKeyPress extends HtmlEventHandler {
  const HtmlOnKeyPress(super.callback) : super._();
}

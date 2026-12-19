part of '../attributes.dart';

/// [🇬🇧] Typed DOM `key-down` event handler attribute.
///
/// [🇹🇷] DOM `key-down` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `key-down` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onKeyDown: HtmlOnKeyDown((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnKeyDown extends HtmlEventHandler {
  const HtmlOnKeyDown(super.callback) : super._();
}

part of '../attributes.dart';

/// [🇬🇧] Typed DOM `key-up` event handler attribute.
///
/// [🇹🇷] DOM `key-up` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `key-up` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onKeyUp: HtmlOnKeyUp((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnKeyUp extends HtmlEventHandler {
  const HtmlOnKeyUp(super.callback) : super._();
}

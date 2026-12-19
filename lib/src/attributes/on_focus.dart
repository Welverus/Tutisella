part of '../attributes.dart';

/// [🇬🇧] Typed DOM `focus` event handler attribute.
///
/// [🇹🇷] DOM `focus` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `focus` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onFocus: HtmlOnFocus((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnFocus extends HtmlEventHandler {
  const HtmlOnFocus(super.callback) : super._();
}

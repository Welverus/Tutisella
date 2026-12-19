part of '../attributes.dart';

/// [🇬🇧] Typed DOM `blur` event handler attribute.
///
/// [🇹🇷] DOM `blur` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `blur` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onBlur: HtmlOnBlur((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnBlur extends HtmlEventHandler {
  const HtmlOnBlur(super.callback) : super._();
}

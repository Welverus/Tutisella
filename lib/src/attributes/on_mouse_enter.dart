part of '../attributes.dart';

/// [🇬🇧] Typed DOM `mouse-enter` event handler attribute.
///
/// [🇹🇷] DOM `mouse-enter` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `mouse-enter` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onMouseEnter: HtmlOnMouseEnter((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnMouseEnter extends HtmlEventHandler {
  const HtmlOnMouseEnter(super.callback) : super._();
}

part of '../attributes.dart';

/// [🇬🇧] Typed DOM `mouse-out` event handler attribute.
///
/// [🇹🇷] DOM `mouse-out` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `mouse-out` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onMouseOut: HtmlOnMouseOut((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnMouseOut extends HtmlEventHandler {
  const HtmlOnMouseOut(super.callback) : super._();
}

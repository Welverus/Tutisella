part of '../attributes.dart';

/// [🇬🇧] Typed DOM `mouse-move` event handler attribute.
///
/// [🇹🇷] DOM `mouse-move` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `mouse-move` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onMouseMove: HtmlOnMouseMove((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnMouseMove extends HtmlEventHandler {
  const HtmlOnMouseMove(super.callback) : super._();
}

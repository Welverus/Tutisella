part of '../attributes.dart';

/// [🇬🇧] Typed DOM `mouse-wheel` event handler attribute.
///
/// [🇹🇷] DOM `mouse-wheel` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `mouse-wheel` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onMouseWheel: HtmlOnMouseWheel((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnMouseWheel extends HtmlEventHandler {
  const HtmlOnMouseWheel(super.callback) : super._();
}

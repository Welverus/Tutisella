part of '../attributes.dart';

/// [🇬🇧] Typed DOM `mouse-up` event handler attribute.
///
/// [🇹🇷] DOM `mouse-up` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `mouse-up` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onMouseUp: HtmlOnMouseUp((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnMouseUp extends HtmlEventHandler {
  const HtmlOnMouseUp(super.callback) : super._();
}

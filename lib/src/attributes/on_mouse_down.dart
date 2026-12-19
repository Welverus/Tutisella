part of '../attributes.dart';

/// [🇬🇧] Typed DOM `mouse-down` event handler attribute.
///
/// [🇹🇷] DOM `mouse-down` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `mouse-down` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onMouseDown: HtmlOnMouseDown((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnMouseDown extends HtmlEventHandler {
  const HtmlOnMouseDown(super.callback) : super._();
}

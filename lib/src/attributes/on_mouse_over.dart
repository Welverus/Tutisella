part of '../attributes.dart';

/// [🇬🇧] Typed DOM `mouse-over` event handler attribute.
///
/// [🇹🇷] DOM `mouse-over` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `mouse-over` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onMouseOver: HtmlOnMouseOver((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnMouseOver extends HtmlEventHandler {
  const HtmlOnMouseOver(super.callback) : super._();
}

part of '../attributes.dart';

/// [🇬🇧] Typed DOM `mouse-leave` event handler attribute.
///
/// [🇹🇷] DOM `mouse-leave` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `mouse-leave` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onMouseLeave: HtmlOnMouseLeave((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnMouseLeave extends HtmlEventHandler {
  const HtmlOnMouseLeave(super.callback) : super._();
}

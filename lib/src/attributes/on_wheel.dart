part of '../attributes.dart';

/// [🇬🇧] Typed DOM `wheel` event handler attribute.
///
/// [🇹🇷] DOM `wheel` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `wheel` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onWheel: HtmlOnWheel((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnWheel extends HtmlEventHandler {
  const HtmlOnWheel(super.callback) : super._();
}

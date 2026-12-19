part of '../attributes.dart';

/// [🇬🇧] Typed DOM `pointer-up` event handler attribute.
///
/// [🇹🇷] DOM `pointer-up` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `pointer-up` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPointerUp: HtmlOnPointerUp((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPointerUp extends HtmlEventHandler {
  const HtmlOnPointerUp(super.callback) : super._();
}

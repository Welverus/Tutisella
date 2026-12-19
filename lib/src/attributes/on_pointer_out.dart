part of '../attributes.dart';

/// [🇬🇧] Typed DOM `pointer-out` event handler attribute.
///
/// [🇹🇷] DOM `pointer-out` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `pointer-out` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPointerOut: HtmlOnPointerOut((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPointerOut extends HtmlEventHandler {
  const HtmlOnPointerOut(super.callback) : super._();
}

part of '../attributes.dart';

/// [🇬🇧] Typed DOM `pointer-down` event handler attribute.
///
/// [🇹🇷] DOM `pointer-down` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `pointer-down` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPointerDown: HtmlOnPointerDown((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPointerDown extends HtmlEventHandler {
  const HtmlOnPointerDown(super.callback) : super._();
}

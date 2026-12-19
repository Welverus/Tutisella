part of '../attributes.dart';

/// [🇬🇧] Typed DOM `pointer-move` event handler attribute.
///
/// [🇹🇷] DOM `pointer-move` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `pointer-move` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPointerMove: HtmlOnPointerMove((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPointerMove extends HtmlEventHandler {
  const HtmlOnPointerMove(super.callback) : super._();
}

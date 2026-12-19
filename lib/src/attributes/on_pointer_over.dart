part of '../attributes.dart';

/// [🇬🇧] Typed DOM `pointer-over` event handler attribute.
///
/// [🇹🇷] DOM `pointer-over` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `pointer-over` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPointerOver: HtmlOnPointerOver((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPointerOver extends HtmlEventHandler {
  const HtmlOnPointerOver(super.callback) : super._();
}

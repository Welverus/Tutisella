part of '../attributes.dart';

/// [🇬🇧] Typed DOM `pointer-enter` event handler attribute.
///
/// [🇹🇷] DOM `pointer-enter` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `pointer-enter` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPointerEnter: HtmlOnPointerEnter((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPointerEnter extends HtmlEventHandler {
  const HtmlOnPointerEnter(super.callback) : super._();
}

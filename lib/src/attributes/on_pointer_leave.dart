part of '../attributes.dart';

/// [🇬🇧] Typed DOM `pointer-leave` event handler attribute.
///
/// [🇹🇷] DOM `pointer-leave` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `pointer-leave` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPointerLeave: HtmlOnPointerLeave((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPointerLeave extends HtmlEventHandler {
  const HtmlOnPointerLeave(super.callback) : super._();
}

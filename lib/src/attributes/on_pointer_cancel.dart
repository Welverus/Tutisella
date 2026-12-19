part of '../attributes.dart';

/// [🇬🇧] Typed DOM `pointer-cancel` event handler attribute.
///
/// [🇹🇷] DOM `pointer-cancel` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `pointer-cancel` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPointerCancel: HtmlOnPointerCancel((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPointerCancel extends HtmlEventHandler {
  const HtmlOnPointerCancel(super.callback) : super._();
}

part of '../attributes.dart';

/// [🇬🇧] Typed DOM `pointer-lock-change` event handler attribute.
///
/// [🇹🇷] DOM `pointer-lock-change` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `pointer-lock-change` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPointerLockChange: HtmlOnPointerLockChange((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPointerLockChange extends HtmlEventHandler {
  const HtmlOnPointerLockChange(super.callback) : super._();
}

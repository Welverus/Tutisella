part of '../attributes.dart';

/// [🇬🇧] Typed DOM `pointer-lock-error` event handler attribute.
///
/// [🇹🇷] DOM `pointer-lock-error` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `pointer-lock-error` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPointerLockError: HtmlOnPointerLockError((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPointerLockError extends HtmlEventHandler {
  const HtmlOnPointerLockError(super.callback) : super._();
}

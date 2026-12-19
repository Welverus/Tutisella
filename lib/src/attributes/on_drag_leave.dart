part of '../attributes.dart';

/// [🇬🇧] Typed DOM `drag-leave` event handler attribute.
///
/// [🇹🇷] DOM `drag-leave` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `drag-leave` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onDragLeave: HtmlOnDragLeave((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnDragLeave extends HtmlEventHandler {
  const HtmlOnDragLeave(super.callback) : super._();
}

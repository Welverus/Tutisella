part of '../attributes.dart';

/// [🇬🇧] Typed DOM `drag-end` event handler attribute.
///
/// [🇹🇷] DOM `drag-end` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `drag-end` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onDragEnd: HtmlOnDragEnd((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnDragEnd extends HtmlEventHandler {
  const HtmlOnDragEnd(super.callback) : super._();
}

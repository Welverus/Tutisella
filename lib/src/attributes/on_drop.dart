part of '../attributes.dart';

/// [🇬🇧] Typed DOM `drop` event handler attribute.
///
/// [🇹🇷] DOM `drop` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `drop` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onDrop: HtmlOnDrop((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnDrop extends HtmlEventHandler {
  const HtmlOnDrop(super.callback) : super._();
}

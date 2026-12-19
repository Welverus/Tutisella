part of '../attributes.dart';

/// [🇬🇧] Typed DOM `playing` event handler attribute.
///
/// [🇹🇷] DOM `playing` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `playing` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPlaying: HtmlOnPlaying((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPlaying extends HtmlEventHandler {
  const HtmlOnPlaying(super.callback) : super._();
}

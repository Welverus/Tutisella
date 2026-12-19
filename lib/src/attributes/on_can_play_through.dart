part of '../attributes.dart';

/// [🇬🇧] Typed DOM `can-play-through` event handler attribute.
///
/// [🇹🇷] DOM `can-play-through` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `can-play-through` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onCanPlayThrough: HtmlOnCanPlayThrough((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnCanPlayThrough extends HtmlEventHandler {
  const HtmlOnCanPlayThrough(super.callback) : super._();
}

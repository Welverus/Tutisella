part of '../attributes.dart';

/// [🇬🇧] Typed DOM `play` event handler attribute.
///
/// [🇹🇷] DOM `play` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `play` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPlay: HtmlOnPlay((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPlay extends HtmlEventHandler {
  const HtmlOnPlay(super.callback) : super._();
}

part of '../attributes.dart';

/// [🇬🇧] Typed DOM `can-play` event handler attribute.
///
/// [🇹🇷] DOM `can-play` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `can-play` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onCanPlay: HtmlOnCanPlay((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnCanPlay extends HtmlEventHandler {
  const HtmlOnCanPlay(super.callback) : super._();
}

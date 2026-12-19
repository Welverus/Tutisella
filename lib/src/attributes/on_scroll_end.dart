part of '../attributes.dart';

/// [🇬🇧] Typed DOM `scroll-end` event handler attribute.
///
/// [🇹🇷] DOM `scroll-end` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `scroll-end` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onScrollEnd: HtmlOnScrollEnd((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnScrollEnd extends HtmlEventHandler {
  const HtmlOnScrollEnd(super.callback) : super._();
}

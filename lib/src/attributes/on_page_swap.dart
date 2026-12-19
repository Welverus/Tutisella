part of '../attributes.dart';

/// [🇬🇧] Typed DOM `page-swap` event handler attribute.
///
/// [🇹🇷] DOM `page-swap` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `page-swap` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPageSwap: HtmlOnPageSwap((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPageSwap extends HtmlEventHandler {
  const HtmlOnPageSwap(super.callback) : super._();
}

part of '../attributes.dart';

/// [🇬🇧] Typed DOM `page-reveal` event handler attribute.
///
/// [🇹🇷] DOM `page-reveal` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `page-reveal` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPageReveal: HtmlOnPageReveal((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPageReveal extends HtmlEventHandler {
  const HtmlOnPageReveal(super.callback) : super._();
}

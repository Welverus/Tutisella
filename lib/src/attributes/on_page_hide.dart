part of '../attributes.dart';

/// [🇬🇧] Typed DOM `page-hide` event handler attribute.
///
/// [🇹🇷] DOM `page-hide` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `page-hide` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPageHide: HtmlOnPageHide((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPageHide extends HtmlEventHandler {
  const HtmlOnPageHide(super.callback) : super._();
}

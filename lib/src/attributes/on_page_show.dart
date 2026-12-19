part of '../attributes.dart';

/// [🇬🇧] Typed DOM `page-show` event handler attribute.
///
/// [🇹🇷] DOM `page-show` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `page-show` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPageShow: HtmlOnPageShow((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPageShow extends HtmlEventHandler {
  const HtmlOnPageShow(super.callback) : super._();
}

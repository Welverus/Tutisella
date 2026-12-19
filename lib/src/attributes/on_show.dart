part of '../attributes.dart';

/// [🇬🇧] Typed DOM `show` event handler attribute.
///
/// [🇹🇷] DOM `show` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `show` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onShow: HtmlOnShow((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnShow extends HtmlEventHandler {
  const HtmlOnShow(super.callback) : super._();
}

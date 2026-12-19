part of '../attributes.dart';

/// [🇬🇧] Typed DOM `after-print` event handler attribute.
///
/// [🇹🇷] DOM `after-print` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `after-print` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onAfterPrint: HtmlOnAfterPrint((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnAfterPrint extends HtmlEventHandler {
  const HtmlOnAfterPrint(super.callback) : super._();
}

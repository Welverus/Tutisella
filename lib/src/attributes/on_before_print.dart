part of '../attributes.dart';

/// [🇬🇧] Typed DOM `before-print` event handler attribute.
///
/// [🇹🇷] DOM `before-print` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `before-print` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onBeforePrint: HtmlOnBeforePrint((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnBeforePrint extends HtmlEventHandler {
  const HtmlOnBeforePrint(super.callback) : super._();
}

part of '../attributes.dart';

/// [🇬🇧] Typed DOM `rate-change` event handler attribute.
///
/// [🇹🇷] DOM `rate-change` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `rate-change` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onRateChange: HtmlOnRateChange((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnRateChange extends HtmlEventHandler {
  const HtmlOnRateChange(super.callback) : super._();
}

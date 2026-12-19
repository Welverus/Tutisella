part of '../attributes.dart';

/// [🇬🇧] Typed DOM `offline` event handler attribute.
///
/// [🇹🇷] DOM `offline` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `offline` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onOffline: HtmlOnOffline((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnOffline extends HtmlEventHandler {
  const HtmlOnOffline(super.callback) : super._();
}

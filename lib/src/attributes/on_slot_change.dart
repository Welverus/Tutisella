part of '../attributes.dart';

/// [🇬🇧] Typed DOM `slot-change` event handler attribute.
///
/// [🇹🇷] DOM `slot-change` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `slot-change` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onSlotChange: HtmlOnSlotChange((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnSlotChange extends HtmlEventHandler {
  const HtmlOnSlotChange(super.callback) : super._();
}

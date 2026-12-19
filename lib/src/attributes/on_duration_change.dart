part of '../attributes.dart';

/// [🇬🇧] Typed DOM `duration-change` event handler attribute.
///
/// [🇹🇷] DOM `duration-change` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `duration-change` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onDurationChange: HtmlOnDurationChange((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnDurationChange extends HtmlEventHandler {
  const HtmlOnDurationChange(super.callback) : super._();
}

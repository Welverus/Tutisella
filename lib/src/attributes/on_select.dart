part of '../attributes.dart';

/// [🇬🇧] Typed DOM `select` event handler attribute.
///
/// [🇹🇷] DOM `select` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `select` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onSelect: HtmlOnSelect((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnSelect extends HtmlEventHandler {
  const HtmlOnSelect(super.callback) : super._();
}

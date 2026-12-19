part of '../attributes.dart';

/// [🇬🇧] Typed DOM `form-change` event handler attribute.
///
/// [🇹🇷] DOM `form-change` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `form-change` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onFormChange: HtmlOnFormChange((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnFormChange extends HtmlEventHandler {
  const HtmlOnFormChange(super.callback) : super._();
}

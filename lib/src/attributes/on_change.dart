part of '../attributes.dart';

/// [🇬🇧] Typed DOM `change` event handler attribute.
///
/// [🇹🇷] DOM `change` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `change` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onChange: HtmlOnChange((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnChange extends HtmlEventHandler {
  const HtmlOnChange(super.callback) : super._();
}

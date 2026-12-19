part of '../attributes.dart';

/// [🇬🇧] Typed DOM `form-input` event handler attribute.
///
/// [🇹🇷] DOM `form-input` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `form-input` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onFormInput: HtmlOnFormInput((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnFormInput extends HtmlEventHandler {
  const HtmlOnFormInput(super.callback) : super._();
}

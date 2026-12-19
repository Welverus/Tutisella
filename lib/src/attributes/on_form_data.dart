part of '../attributes.dart';

/// [🇬🇧] Typed DOM `form-data` event handler attribute.
///
/// [🇹🇷] DOM `form-data` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `form-data` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onFormData: HtmlOnFormData((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnFormData extends HtmlEventHandler {
  const HtmlOnFormData(super.callback) : super._();
}

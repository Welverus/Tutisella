part of '../attributes.dart';

/// [🇬🇧] Typed DOM `cancel` event handler attribute.
///
/// [🇹🇷] DOM `cancel` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `cancel` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onCancel: HtmlOnCancel((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnCancel extends HtmlEventHandler {
  const HtmlOnCancel(super.callback) : super._();
}

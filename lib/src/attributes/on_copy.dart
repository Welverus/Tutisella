part of '../attributes.dart';

/// [🇬🇧] Typed DOM `copy` event handler attribute.
///
/// [🇹🇷] DOM `copy` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `copy` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onCopy: HtmlOnCopy((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnCopy extends HtmlEventHandler {
  const HtmlOnCopy(super.callback) : super._();
}

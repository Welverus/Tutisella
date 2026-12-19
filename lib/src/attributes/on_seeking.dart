part of '../attributes.dart';

/// [🇬🇧] Typed DOM `seeking` event handler attribute.
///
/// [🇹🇷] DOM `seeking` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `seeking` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onSeeking: HtmlOnSeeking((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnSeeking extends HtmlEventHandler {
  const HtmlOnSeeking(super.callback) : super._();
}

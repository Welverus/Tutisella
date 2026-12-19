part of '../attributes.dart';

/// [🇬🇧] Typed DOM `pause` event handler attribute.
///
/// [🇹🇷] DOM `pause` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `pause` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onPause: HtmlOnPause((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnPause extends HtmlEventHandler {
  const HtmlOnPause(super.callback) : super._();
}

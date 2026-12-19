part of '../attributes.dart';

/// [🇬🇧] Typed DOM `progress` event handler attribute.
///
/// [🇹🇷] DOM `progress` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `progress` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onProgress: HtmlOnProgress((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnProgress extends HtmlEventHandler {
  const HtmlOnProgress(super.callback) : super._();
}

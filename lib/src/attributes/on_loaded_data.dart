part of '../attributes.dart';

/// [🇬🇧] Typed DOM `loaded-data` event handler attribute.
///
/// [🇹🇷] DOM `loaded-data` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `loaded-data` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onLoadedData: HtmlOnLoadedData((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnLoadedData extends HtmlEventHandler {
  const HtmlOnLoadedData(super.callback) : super._();
}

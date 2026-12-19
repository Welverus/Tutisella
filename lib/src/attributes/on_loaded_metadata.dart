part of '../attributes.dart';

/// [🇬🇧] Typed DOM `loaded-metadata` event handler attribute.
///
/// [🇹🇷] DOM `loaded-metadata` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `loaded-metadata` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onLoadedMetadata: HtmlOnLoadedMetadata((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnLoadedMetadata extends HtmlEventHandler {
  const HtmlOnLoadedMetadata(super.callback) : super._();
}

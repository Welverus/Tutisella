part of '../attributes.dart';

/// [🇬🇧] Typed DOM `volume-change` event handler attribute.
///
/// [🇹🇷] DOM `volume-change` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `volume-change` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onVolumeChange: HtmlOnVolumeChange((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnVolumeChange extends HtmlEventHandler {
  const HtmlOnVolumeChange(super.callback) : super._();
}

part of '../attributes.dart';

/// [🇬🇧] Typed DOM `storage` event handler attribute.
///
/// [🇹🇷] DOM `storage` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `storage` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onStorage: HtmlOnStorage((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnStorage extends HtmlEventHandler {
  const HtmlOnStorage(super.callback) : super._();
}

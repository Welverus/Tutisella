part of '../attributes.dart';

/// [🇬🇧] Typed DOM `invalid` event handler attribute.
///
/// [🇹🇷] DOM `invalid` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `invalid` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onInvalid: HtmlOnInvalid((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnInvalid extends HtmlEventHandler {
  const HtmlOnInvalid(super.callback) : super._();
}

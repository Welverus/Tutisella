part of '../attributes.dart';

/// [🇬🇧] Typed DOM `drag` event handler attribute.
///
/// [🇹🇷] DOM `drag` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `drag` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onDrag: HtmlOnDrag((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnDrag extends HtmlEventHandler {
  const HtmlOnDrag(super.callback) : super._();
}

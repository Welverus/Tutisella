part of '../attributes.dart';

/// [🇬🇧] Typed DOM `redo` event handler attribute.
///
/// [🇹🇷] DOM `redo` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `redo` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onRedo: HtmlOnRedo((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnRedo extends HtmlEventHandler {
  const HtmlOnRedo(super.callback) : super._();
}

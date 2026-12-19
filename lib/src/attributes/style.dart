part of '../attributes.dart';

/// [🇬🇧] Typed wrapper converting a [Decoration] into an inline HTML `style` attribute.
///
/// [🇹🇷] Bir [Decoration] nesnesini satır içi HTML `style` niteliğine dönüştüren tipli sarmalayıcıdır.
///
/// [🇮🇳] [Decoration] को इनलाइन HTML `style` एट्रिब्यूट में बदलने वाला टाइप किया गया रैपर है।
///
/// Example:
/// ```dart
/// Attributes(style: HtmlStyle(Decoration(padding: .px(12))))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlStyle extends HtmlAttributeValue {
  HtmlStyle(this.decoration) : super._(decoration.toStyle());
  final Decoration decoration;
}

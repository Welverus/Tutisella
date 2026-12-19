part of '../attributes.dart';

/// [🇬🇧] Typed HTML `step` attribute value.
///
/// [🇹🇷] HTML `step` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `step` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(step: HtmlStep("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlStep extends HtmlAttributeValue {
  const HtmlStep(String super.value) : super._();
  static const any = HtmlStep("any");
  factory HtmlStep.number(num value) {
    if (!value.isFinite || value <= 0) {
      log.warning(
        'Adım değeri pozitif ve sonlu olmalı. 1 kullanılıyor.',
        sender: 'HTML',
      );
      return const HtmlStep('1');
    }
    return HtmlStep(_htmlNumber(value).toString());
  }
}

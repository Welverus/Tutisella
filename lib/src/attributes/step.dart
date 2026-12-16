part of '../attributes.dart';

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

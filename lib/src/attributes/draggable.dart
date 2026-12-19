part of '../attributes.dart';

/// [🇬🇧] Typed HTML `draggable` attribute value.
///
/// [🇹🇷] HTML `draggable` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `draggable` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(draggable: HtmlDraggable.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlDraggable extends HtmlAttributeValue {
  const HtmlDraggable._(super.value) : super._();
  static const falseValue = HtmlDraggable._("false");
  static const trueValue = HtmlDraggable._("true");
  factory HtmlDraggable.fromBool(bool value) => value ? trueValue : falseValue;
}

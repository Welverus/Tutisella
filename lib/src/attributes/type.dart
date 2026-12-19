part of '../attributes.dart';

/// [🇬🇧] Typed HTML `type` attribute value.
///
/// [🇹🇷] HTML `type` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `type` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(type: HtmlType("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlType extends HtmlAttributeValue {
  const HtmlType(String super.value) : super._();
  static const decimal = HtmlType("1");
  static const upperAlpha = HtmlType("A");
  static const upperRoman = HtmlType("I");
  static const lowerAlpha = HtmlType("a");
  static const json = HtmlType("application/json");
  static const button = HtmlType("button");
  static const checkbox = HtmlType("checkbox");
  static const color = HtmlType("color");
  static const date = HtmlType("date");
  static const datetime = HtmlType("datetime");
  static const datetimeLocal = HtmlType("datetime-local");
  static const email = HtmlType("email");
  static const file = HtmlType("file");
  static const hidden = HtmlType("hidden");
  static const lowerRoman = HtmlType("i");
  static const image = HtmlType("image");
  static const importmap = HtmlType("importmap");
  static const module = HtmlType("module");
  static const month = HtmlType("month");
  static const number = HtmlType("number");
  static const password = HtmlType("password");
  static const radio = HtmlType("radio");
  static const range = HtmlType("range");
  static const reset = HtmlType("reset");
  static const search = HtmlType("search");
  static const speculationrules = HtmlType("speculationrules");
  static const submit = HtmlType("submit");
  static const tel = HtmlType("tel");
  static const text = HtmlType("text");
  static const javaScript = HtmlType("text/javascript");
  static const time = HtmlType("time");
  static const url = HtmlType("url");
  static const week = HtmlType("week");
  factory HtmlType.mime(String value) => HtmlType(_htmlMime(value));
}

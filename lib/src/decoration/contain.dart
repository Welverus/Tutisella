part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `contain` style property.
///
/// [🇹🇷] `contain` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `contain` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(contain: Contain.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Contain extends PageDecorationValue {
  const Contain._(super.value) : super._();
  static const none = Contain._('none');
  static const strict = Contain._('strict');
  static const content = Contain._('content');
  static const size = Contain._('size');
  static const inlineSize = Contain._('inline-size');
  static const layout = Contain._('layout');
  static const style = Contain._('style');
  static const paint = Contain._('paint');
  static const inherit = Contain._('inherit');
  static const initial = Contain._('initial');
  static const unset = Contain._('unset');
  static const revert = Contain._('revert');
  static const revertLayer = Contain._('revert-layer');
}

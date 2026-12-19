part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `container` style property.
///
/// [🇹🇷] `container` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `container` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(container: Container.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Container extends PageDecorationValue {
  const Container._(super.value) : super._();
  static const none = Container._('none');
  static const normal = Container._('normal');
  static const size = Container._('size');
  static const inlineSize = Container._('inline-size');
  static const inherit = Container._('inherit');
  static const initial = Container._('initial');
  static const unset = Container._('unset');
  static const revert = Container._('revert');
  static const revertLayer = Container._('revert-layer');
}

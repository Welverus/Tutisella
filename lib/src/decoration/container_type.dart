part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `container-type` style property.
///
/// [🇹🇷] `container-type` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `container-type` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(containerType: ContainerType.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ContainerType extends PageDecorationValue {
  const ContainerType._(super.value) : super._();
  static const normal = ContainerType._('normal');
  static const size = ContainerType._('size');
  static const inlineSize = ContainerType._('inline-size');
  static const inherit = ContainerType._('inherit');
  static const initial = ContainerType._('initial');
  static const unset = ContainerType._('unset');
  static const revert = ContainerType._('revert');
  static const revertLayer = ContainerType._('revert-layer');
}

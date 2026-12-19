part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `baseline-source` style property.
///
/// [🇹🇷] `baseline-source` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `baseline-source` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(baselineSource: BaselineSource.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BaselineSource extends PageDecorationValue {
  const BaselineSource._(super.value) : super._();
  static const auto = BaselineSource._('auto');
  static const first = BaselineSource._('first');
  static const last = BaselineSource._('last');
  static const inherit = BaselineSource._('inherit');
  static const initial = BaselineSource._('initial');
  static const unset = BaselineSource._('unset');
  static const revert = BaselineSource._('revert');
  static const revertLayer = BaselineSource._('revert-layer');
}

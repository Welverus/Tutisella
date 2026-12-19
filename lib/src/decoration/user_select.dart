part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `user-select` style property.
///
/// [🇹🇷] `user-select` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `user-select` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(userSelect: UserSelect.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class UserSelect extends PageDecorationValue {
  const UserSelect._(super.value) : super._();
  static const auto = UserSelect._('auto');
  static const text = UserSelect._('text');
  static const none = UserSelect._('none');
  static const all = UserSelect._('all');
  static const inherit = UserSelect._('inherit');
  static const initial = UserSelect._('initial');
  static const unset = UserSelect._('unset');
  static const revert = UserSelect._('revert');
  static const revertLayer = UserSelect._('revert-layer');
}

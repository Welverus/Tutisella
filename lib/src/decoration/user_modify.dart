part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `user-modify` style property.
///
/// [🇹🇷] `user-modify` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `user-modify` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(userModify: UserModify.readOnly)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class UserModify extends PageDecorationValue {
  const UserModify._(super.value) : super._();
  static const readOnly = UserModify._('read-only');
  static const readWrite = UserModify._('read-write');
  static const readWritePlaintextOnly = UserModify._(
    'read-write-plaintext-only',
  );
  static const inherit = UserModify._('inherit');
  static const initial = UserModify._('initial');
  static const unset = UserModify._('unset');
  static const revert = UserModify._('revert');
  static const revertLayer = UserModify._('revert-layer');
}

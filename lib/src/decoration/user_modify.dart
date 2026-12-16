part of '../decoration.dart';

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

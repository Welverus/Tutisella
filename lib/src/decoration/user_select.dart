part of '../decoration.dart';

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

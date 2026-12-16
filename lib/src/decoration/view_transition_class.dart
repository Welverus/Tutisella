part of '../decoration.dart';

final class ViewTransitionClass extends PageDecorationValue {
  const ViewTransitionClass._(super.value) : super._();
  static const none = ViewTransitionClass._('none');
  static const inherit = ViewTransitionClass._('inherit');
  static const initial = ViewTransitionClass._('initial');
  static const unset = ViewTransitionClass._('unset');
  static const revert = ViewTransitionClass._('revert');
  static const revertLayer = ViewTransitionClass._('revert-layer');
}

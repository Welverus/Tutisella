part of '../decoration.dart';

final class ViewTransitionName extends PageDecorationValue {
  const ViewTransitionName._(super.value) : super._();
  static const none = ViewTransitionName._('none');
  static const matchElement = ViewTransitionName._('match-element');
  static const inherit = ViewTransitionName._('inherit');
  static const initial = ViewTransitionName._('initial');
  static const unset = ViewTransitionName._('unset');
  static const revert = ViewTransitionName._('revert');
  static const revertLayer = ViewTransitionName._('revert-layer');
}

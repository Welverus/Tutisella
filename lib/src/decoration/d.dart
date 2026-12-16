part of '../decoration.dart';

final class D extends PageDecorationValue {
  const D._(super.value) : super._();
  static const none = D._('none');
  static const inherit = D._('inherit');
  static const initial = D._('initial');
  static const unset = D._('unset');
  static const revert = D._('revert');
  static const revertLayer = D._('revert-layer');
}

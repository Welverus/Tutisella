part of '../decoration.dart';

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

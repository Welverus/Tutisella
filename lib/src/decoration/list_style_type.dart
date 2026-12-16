part of '../decoration.dart';

final class ListStyleType extends PageDecorationValue {
  const ListStyleType._(super.value) : super._();
  static const none = ListStyleType._('none');
  static const inherit = ListStyleType._('inherit');
  static const initial = ListStyleType._('initial');
  static const unset = ListStyleType._('unset');
  static const revert = ListStyleType._('revert');
  static const revertLayer = ListStyleType._('revert-layer');
}

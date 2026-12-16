part of '../decoration.dart';

final class ContainerType extends PageDecorationValue {
  const ContainerType._(super.value) : super._();
  static const normal = ContainerType._('normal');
  static const size = ContainerType._('size');
  static const inlineSize = ContainerType._('inline-size');
  static const inherit = ContainerType._('inherit');
  static const initial = ContainerType._('initial');
  static const unset = ContainerType._('unset');
  static const revert = ContainerType._('revert');
  static const revertLayer = ContainerType._('revert-layer');
}

part of '../decoration.dart';

final class ContainerName extends PageDecorationValue {
  const ContainerName._(super.value) : super._();
  static const none = ContainerName._('none');
  static const inherit = ContainerName._('inherit');
  static const initial = ContainerName._('initial');
  static const unset = ContainerName._('unset');
  static const revert = ContainerName._('revert');
  static const revertLayer = ContainerName._('revert-layer');
}

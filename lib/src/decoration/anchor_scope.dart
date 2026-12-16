part of '../decoration.dart';

final class AnchorScope extends PageDecorationValue {
  const AnchorScope._(super.value) : super._();
  static const none = AnchorScope._('none');
  static const all = AnchorScope._('all');
  static const inherit = AnchorScope._('inherit');
  static const initial = AnchorScope._('initial');
  static const unset = AnchorScope._('unset');
  static const revert = AnchorScope._('revert');
  static const revertLayer = AnchorScope._('revert-layer');
}

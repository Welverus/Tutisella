part of '../decoration.dart';

final class AnchorName extends PageDecorationValue {
  const AnchorName._(super.value) : super._();
  static const none = AnchorName._('none');
  static const inherit = AnchorName._('inherit');
  static const initial = AnchorName._('initial');
  static const unset = AnchorName._('unset');
  static const revert = AnchorName._('revert');
  static const revertLayer = AnchorName._('revert-layer');
}

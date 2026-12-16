part of '../decoration.dart';

final class MaskComposite extends PageDecorationValue {
  const MaskComposite._(super.value) : super._();
  static const add = MaskComposite._('add');
  static const subtract = MaskComposite._('subtract');
  static const intersect = MaskComposite._('intersect');
  static const exclude = MaskComposite._('exclude');
  static const inherit = MaskComposite._('inherit');
  static const initial = MaskComposite._('initial');
  static const unset = MaskComposite._('unset');
  static const revert = MaskComposite._('revert');
  static const revertLayer = MaskComposite._('revert-layer');
}

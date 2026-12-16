part of '../decoration.dart';

final class ContentVisibility extends PageDecorationValue {
  const ContentVisibility._(super.value) : super._();
  static const visible = ContentVisibility._('visible');
  static const auto = ContentVisibility._('auto');
  static const hidden = ContentVisibility._('hidden');
  static const inherit = ContentVisibility._('inherit');
  static const initial = ContentVisibility._('initial');
  static const unset = ContentVisibility._('unset');
  static const revert = ContentVisibility._('revert');
  static const revertLayer = ContentVisibility._('revert-layer');
}

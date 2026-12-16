part of '../decoration.dart';

final class GridTemplateAreas extends PageDecorationValue {
  const GridTemplateAreas._(super.value) : super._();
  static const none = GridTemplateAreas._('none');
  static const inherit = GridTemplateAreas._('inherit');
  static const initial = GridTemplateAreas._('initial');
  static const unset = GridTemplateAreas._('unset');
  static const revert = GridTemplateAreas._('revert');
  static const revertLayer = GridTemplateAreas._('revert-layer');
}

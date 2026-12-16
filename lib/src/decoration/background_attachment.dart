part of '../decoration.dart';

final class BackgroundAttachment extends PageDecorationValue {
  const BackgroundAttachment._(super.value) : super._();
  static const scroll = BackgroundAttachment._('scroll');
  static const fixed = BackgroundAttachment._('fixed');
  static const local = BackgroundAttachment._('local');
  static const inherit = BackgroundAttachment._('inherit');
  static const initial = BackgroundAttachment._('initial');
  static const unset = BackgroundAttachment._('unset');
  static const revert = BackgroundAttachment._('revert');
  static const revertLayer = BackgroundAttachment._('revert-layer');
}

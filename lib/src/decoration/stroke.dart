part of '../decoration.dart';

final class Stroke extends PageDecorationValue {
  const Stroke._(super.value) : super._();
  static const none = Stroke._('none');
  static const contextFill = Stroke._('context-fill');
  static const contextStroke = Stroke._('context-stroke');
  static const inherit = Stroke._('inherit');
  static const initial = Stroke._('initial');
  static const unset = Stroke._('unset');
  static const revert = Stroke._('revert');
  static const revertLayer = Stroke._('revert-layer');

  factory Stroke.url(String url) => Stroke._(_cssUrl(url));
}

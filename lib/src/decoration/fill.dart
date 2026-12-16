part of '../decoration.dart';

final class Fill extends PageDecorationValue {
  const Fill._(super.value) : super._();
  static const none = Fill._('none');
  static const contextFill = Fill._('context-fill');
  static const contextStroke = Fill._('context-stroke');
  static const inherit = Fill._('inherit');
  static const initial = Fill._('initial');
  static const unset = Fill._('unset');
  static const revert = Fill._('revert');
  static const revertLayer = Fill._('revert-layer');

  factory Fill.url(String url) => Fill._(_cssUrl(url));
}

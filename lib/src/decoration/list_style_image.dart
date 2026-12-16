part of '../decoration.dart';

final class ListStyleImage extends PageDecorationValue {
  const ListStyleImage._(super.value) : super._();
  static const none = ListStyleImage._('none');
  static const inherit = ListStyleImage._('inherit');
  static const initial = ListStyleImage._('initial');
  static const unset = ListStyleImage._('unset');
  static const revert = ListStyleImage._('revert');
  static const revertLayer = ListStyleImage._('revert-layer');

  factory ListStyleImage.url(String url) => ListStyleImage._(_cssUrl(url));
}

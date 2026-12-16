part of '../decoration.dart';

final class Content extends PageDecorationValue {
  const Content._(super.value) : super._();
  static const normal = Content._('normal');
  static const none = Content._('none');
  static const contents = Content._('contents');
  static const openQuote = Content._('open-quote');
  static const closeQuote = Content._('close-quote');
  static const noOpenQuote = Content._('no-open-quote');
  static const noCloseQuote = Content._('no-close-quote');
  static const inherit = Content._('inherit');
  static const initial = Content._('initial');
  static const unset = Content._('unset');
  static const revert = Content._('revert');
  static const revertLayer = Content._('revert-layer');

  factory Content.url(String url) => Content._(_cssUrl(url));
}

part of '../attributes.dart';

final class HtmlCrossOrigin extends HtmlAttributeValue {
  const HtmlCrossOrigin._(super.value) : super._();
  static const anonymous = HtmlCrossOrigin._("anonymous");
  static const useCredentials = HtmlCrossOrigin._("use-credentials");
}

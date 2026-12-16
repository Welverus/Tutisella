part of '../decoration.dart';

final class WebkitTextSecurity extends PageDecorationValue {
  const WebkitTextSecurity._(super.value) : super._();
  static const none = WebkitTextSecurity._('none');
  static const circle = WebkitTextSecurity._('circle');
  static const disc = WebkitTextSecurity._('disc');
  static const square = WebkitTextSecurity._('square');
  static const inherit = WebkitTextSecurity._('inherit');
  static const initial = WebkitTextSecurity._('initial');
  static const unset = WebkitTextSecurity._('unset');
  static const revert = WebkitTextSecurity._('revert');
  static const revertLayer = WebkitTextSecurity._('revert-layer');
}

part of '../decoration.dart';

final class TransitionProperty extends PageDecorationValue {
  const TransitionProperty._(super.value) : super._();
  static const none = TransitionProperty._('none');
  static const all = TransitionProperty._('all');
  static const inherit = TransitionProperty._('inherit');
  static const initial = TransitionProperty._('initial');
  static const unset = TransitionProperty._('unset');
  static const revert = TransitionProperty._('revert');
  static const revertLayer = TransitionProperty._('revert-layer');

  factory TransitionProperty.named(String name) {
    if (!RegExp(r'^[-_a-zA-Z][-_a-zA-Z0-9]*$').hasMatch(name) ||
        name == '-' ||
        name == '--') {
      log.warning(
        'Geçersiz CSS nitelik adı: $name. Geçiş atlandı.',
        sender: 'CSS',
      );
      return none;
    }
    final property = TransitionProperty._(name);
    return TransitionProperty._(_cssConcrete(property));
  }
}

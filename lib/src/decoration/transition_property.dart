part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `transition-property` style property.
///
/// [🇹🇷] `transition-property` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `transition-property` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(transitionProperty: TransitionProperty.named("custom"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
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

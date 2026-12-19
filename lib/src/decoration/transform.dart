part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `transform` style property.
///
/// [🇹🇷] `transform` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `transform` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(transform: Transform.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Transform extends PageDecorationValue {
  const Transform._(super.value) : super._();
  static const none = Transform._('none');
  static const inherit = Transform._('inherit');
  static const initial = Transform._('initial');
  static const unset = Transform._('unset');
  static const revert = Transform._('revert');
  static const revertLayer = Transform._('revert-layer');

  factory Transform.translateX(num value) =>
      Transform._('translateX(${_cssNumber(value)}px)');

  factory Transform.translateY(num value) =>
      Transform._('translateY(${_cssNumber(value)}px)');

  factory Transform.translateZ(num value) =>
      Transform._('translateZ(${_cssNumber(value)}px)');

  factory Transform.rotate(num value) =>
      Transform._('rotate(${_cssNumber(value)}deg)');

  factory Transform.rotateX(num value) =>
      Transform._('rotateX(${_cssNumber(value)}deg)');

  factory Transform.rotateY(num value) =>
      Transform._('rotateY(${_cssNumber(value)}deg)');

  factory Transform.rotateZ(num value) =>
      Transform._('rotateZ(${_cssNumber(value)}deg)');

  factory Transform.skewX(num value) =>
      Transform._('skewX(${_cssNumber(value)}deg)');

  factory Transform.skewY(num value) =>
      Transform._('skewY(${_cssNumber(value)}deg)');

  factory Transform.translate(num x, [num y = 0]) =>
      Transform._('translate(${_cssNumber(x)}px, ${_cssNumber(y)}px)');

  factory Transform.translatePercent(num x, [num y = 0]) =>
      Transform._('translate(${_cssNumber(x)}%, ${_cssNumber(y)}%)');

  factory Transform.translate3d(num x, num y, num z) => Transform._(
    'translate3d(${_cssNumber(x)}px, ${_cssNumber(y)}px, ${_cssNumber(z)}px)',
  );

  factory Transform.scale(num x, [num? y]) =>
      Transform._('scale(${_cssNumber(x)}, ${_cssNumber(y ?? x)})');

  factory Transform.scaleX(num value) =>
      Transform._('scaleX(${_cssNumber(value)})');

  factory Transform.scaleY(num value) =>
      Transform._('scaleY(${_cssNumber(value)})');

  factory Transform.scaleZ(num value) =>
      Transform._('scaleZ(${_cssNumber(value)})');

  factory Transform.scale3d(num x, num y, num z) => Transform._(
    'scale3d(${_cssNumber(x)}, ${_cssNumber(y)}, ${_cssNumber(z)})',
  );

  factory Transform.rotate3d(num x, num y, num z, num degrees) => Transform._(
    'rotate3d(${_cssNumber(x)}, ${_cssNumber(y)}, ${_cssNumber(z)}, ${_cssNumber(degrees)}deg)',
  );

  factory Transform.skew(num x, [num y = 0]) =>
      Transform._('skew(${_cssNumber(x)}deg, ${_cssNumber(y)}deg)');

  factory Transform.perspective(num distance) =>
      Transform._('perspective(${_cssNumber(distance, min: 0)}px)');

  factory Transform.combine(List<Transform> values) =>
      Transform._(_cssFilterList(values));

  factory Transform.matrix(List<num> values) =>
      Transform._(_cssMatrix(values, 6, 'matrix'));

  factory Transform.matrix3d(List<num> values) =>
      Transform._(_cssMatrix(values, 16, 'matrix3d'));
}

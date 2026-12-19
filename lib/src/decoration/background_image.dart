part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `background-image` style property.
///
/// [🇹🇷] `background-image` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `background-image` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(backgroundImage: BackgroundImage.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BackgroundImage extends PageDecorationValue {
  const BackgroundImage._(super.value, {this.opacity, this.filter}) : super._();

  final Opacity? opacity;
  final Filter? filter;
  static const none = BackgroundImage._('none');
  static const inherit = BackgroundImage._('inherit');
  static const initial = BackgroundImage._('initial');
  static const unset = BackgroundImage._('unset');
  static const revert = BackgroundImage._('revert');
  static const revertLayer = BackgroundImage._('revert-layer');

  factory BackgroundImage.url(String url, {Opacity? opacity, Filter? filter}) =>
      BackgroundImage._(_cssUrl(url), opacity: opacity, filter: filter);

  factory BackgroundImage.linearGradient(
    List<Color> colors, {
    num angle = 180,
    Opacity? opacity,
    Filter? filter,
  }) => BackgroundImage._(
    _cssGradient(colors, angle: angle),
    opacity: opacity,
    filter: filter,
  );

  factory BackgroundImage.radialGradient(
    List<Color> colors, {
    Opacity? opacity,
    Filter? filter,
  }) =>
      BackgroundImage._(_cssGradient(colors), opacity: opacity, filter: filter);

  BackgroundImage withOpacity(Opacity value) =>
      BackgroundImage._(this.value, opacity: value, filter: filter);

  BackgroundImage withFilter(Filter value) =>
      BackgroundImage._(this.value, opacity: opacity, filter: value);

  @override
  bool operator ==(Object other) =>
      other is BackgroundImage &&
      value == other.value &&
      opacity == other.opacity &&
      filter == other.filter;

  @override
  int get hashCode => Object.hash(runtimeType, value, opacity, filter);
}

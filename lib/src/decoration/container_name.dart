part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `container-name` style property.
///
/// [🇹🇷] `container-name` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `container-name` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(containerName: ContainerName.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ContainerName extends PageDecorationValue {
  const ContainerName._(super.value) : super._();
  static const none = ContainerName._('none');
  static const inherit = ContainerName._('inherit');
  static const initial = ContainerName._('initial');
  static const unset = ContainerName._('unset');
  static const revert = ContainerName._('revert');
  static const revertLayer = ContainerName._('revert-layer');
}

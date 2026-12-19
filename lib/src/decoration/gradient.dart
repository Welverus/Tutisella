part of '../decoration.dart';

/// [🇬🇧] Defines linear, radial, and conic CSS gradients for backgrounds and gradient text.
///
/// [🇹🇷] Arka planlar ve gradyan metinler için doğrusal, dairesel ve konik CSS gradyanları tanımlar.
///
/// [🇮🇳] बैकग्राउंड और ग्रेडिएंट टेक्स्ट के लिए लीनियर, रेडियल और कोनिक CSS ग्रेडिएंट परिभाषित करता है।
///
/// Example:
/// ```dart
/// Decoration(gradient: Gradient.linear([Colors.turquoise, Colors.white]))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Gradient extends PageDecorationValue {
  final num imageOpacity;
  const Gradient._(super.value, {this.imageOpacity = 0.5}) : super._();
  static const none = Gradient._('none');
  factory Gradient.linear(
    List<Color> colors, {
    num angle = 180,
    num imageOpacity = 0.5,
  }) => Gradient._(
    _cssGradient(colors, angle: angle),
    imageOpacity: imageOpacity,
  );
  factory Gradient.radial(List<Color> colors, {num imageOpacity = 0.5}) =>
      Gradient._(_cssGradient(colors), imageOpacity: imageOpacity);
  factory Gradient.conic(
    List<Color> colors, {
    num angle = 0,
    num imageOpacity = 0.5,
  }) {
    if (colors.length < 2) return none;
    final stops = colors.map(_cssFunctionColor).join(', ');
    return Gradient._(
      'conic-gradient(from ${_cssNumber(angle)}deg, $stops)',
      imageOpacity: imageOpacity,
    );
  }
  bool get isEnabled => value != 'none';
  Map<String, String> toStyles({String? tag, String? filter}) {
    if (!isEnabled) return {};
    final name = tag?.toLowerCase();
    if (name == 'img') {
      final imageFilter = _imageFilter();
      return {
        'filter':
            filter == null ||
                const {
                  'none',
                  'inherit',
                  'initial',
                  'unset',
                  'revert',
                  'revert-layer',
                }.contains(filter)
            ? imageFilter
            : '$filter $imageFilter',
      };
    }
    if (const {
      'h1',
      'h2',
      'h3',
      'h4',
      'h5',
      'h6',
      'p',
      'span',
      'a',
      'b',
      'strong',
      'i',
      'em',
      'u',
      's',
      'small',
      'label',
      'code',
      'pre',
      'mark',
      'blockquote',
      'q',
      'cite',
      'abbr',
      'sub',
      'sup',
      'del',
      'ins',
    }.contains(name)) {
      return {
        'background-image': value,
        '-webkit-background-clip': 'text',
        'background-clip': 'text',
        'color': 'transparent',
      };
    }
    return {'background-image': value};
  }

  String _imageFilter() {
    final opacity = _cssNumber(imageOpacity, min: 0, max: 1);
    final image =
        '''
<svg xmlns="http://www.w3.org/2000/svg" width="256" height="256">
  <foreignObject width="100%" height="100%">
    <div xmlns="http://www.w3.org/1999/xhtml" style="width:100%;height:100%;background:$value"></div>
  </foreignObject>
</svg>
''';
    final source = 'data:image/svg+xml,${Uri.encodeComponent(image)}';
    final svg =
        '''
<svg xmlns="http://www.w3.org/2000/svg">
  <filter id="gradient" x="0" y="0" width="1" height="1" filterUnits="objectBoundingBox" primitiveUnits="objectBoundingBox" color-interpolation-filters="sRGB">
    <feImage href="$source" x="0" y="0" width="1" height="1" preserveAspectRatio="none"/>
    <feComponentTransfer>
      <feFuncA type="linear" slope="$opacity"/>
    </feComponentTransfer>
    <feComposite in2="SourceGraphic" operator="atop"/>
  </filter>
</svg>
''';
    return 'url("data:image/svg+xml,${Uri.encodeComponent(svg)}#gradient")';
  }

  @override
  bool operator ==(Object other) =>
      other is Gradient &&
      value == other.value &&
      imageOpacity == other.imageOpacity;
  @override
  int get hashCode => Object.hash(value, imageOpacity);
}

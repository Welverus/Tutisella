part of '../decoration.dart';

final class ScrollBar {
  final bool visible;
  final Width? width;
  final Height? height;
  final Color? color;
  final Color? backgroundColor;
  final Color? hoverColor;
  final BorderRadius? borderRadius;
  const ScrollBar({
    this.visible = true,
    this.width,
    this.height,
    this.color,
    this.backgroundColor,
    this.hoverColor,
    this.borderRadius,
  });
  Map<String, String> toMap() {
    final thumb = color?.toCss() ?? 'var(--tutisella-secondary-text, #808080)';
    return {
      '--tutisella-scrollbar-display': visible ? 'block' : 'none',
      '--tutisella-scrollbar-width': width?.toCss() ?? '8px',
      '--tutisella-scrollbar-height': height?.toCss() ?? '8px',
      '--tutisella-scrollbar-color': thumb,
      '--tutisella-scrollbar-background':
          backgroundColor?.toCss() ?? 'transparent',
      '--tutisella-scrollbar-hover': hoverColor?.toCss() ?? thumb,
      '--tutisella-scrollbar-radius': borderRadius?.toCss() ?? '8px',
      '--tutisella-scrollbar-native-width': visible ? 'thin' : 'none',
      '--tutisella-scrollbar-webkit-width': visible ? 'auto' : 'none',
    };
  }

  String toRootCSS() {
    final styles = toMap().entries
        .map((e) => '${e.key}: ${e.value};')
        .join(' ');
    return ':root {$styles}${rules(':root')}';
  }

  static String rules([
    String selector = ':where([style*="--tutisella-scrollbar-display:"])',
  ]) =>
      """
$selector {
  scrollbar-width: var(--tutisella-scrollbar-native-width);
  scrollbar-color: var(--tutisella-scrollbar-color) var(--tutisella-scrollbar-background);
}
@supports selector(::-webkit-scrollbar) {
  $selector {
    scrollbar-width: var(--tutisella-scrollbar-webkit-width);
    scrollbar-color: auto;
  }
  $selector::-webkit-scrollbar {
    display: var(--tutisella-scrollbar-display);
    width: var(--tutisella-scrollbar-width);
    height: var(--tutisella-scrollbar-height);
  }
  $selector::-webkit-scrollbar-track {
    background: var(--tutisella-scrollbar-background);
    border-radius: var(--tutisella-scrollbar-radius);
  }
  $selector::-webkit-scrollbar-thumb {
    background: var(--tutisella-scrollbar-color);
    border-radius: var(--tutisella-scrollbar-radius);
  }
  $selector::-webkit-scrollbar-thumb:hover {
    background: var(--tutisella-scrollbar-hover);
  }
  $selector::-webkit-scrollbar-corner {
    background: var(--tutisella-scrollbar-background);
  }
}
""";
}

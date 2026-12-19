part of '../decoration.dart';

/// [🇬🇧] Configures custom scrollbar visibility, dimensions, colors, and corner radius.
///
/// [🇹🇷] Özel kaydırma çubuğu görünürlüğünü, boyutlarını, renklerini ve köşe yarıçapını ayarlar.
///
/// [🇮🇳] कस्टम स्क्रॉलबार दृश्यता, आकार, रंग और कोने की गोलाई कॉन्फ़िगर करता है।
///
/// Example:
/// ```dart
/// Decoration(scrollBar: ScrollBar(visible: false))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollBar {
  /// [🇬🇧] Shows or hides the scrollbar (`true` shows, `false` hides).
  ///
  /// [🇹🇷] Kaydırma çubuğunu gösterir veya gizler (`true` gösterir, `false` gizler).
  ///
  /// [🇮🇳] स्क्रॉलबार दिखाता या छिपाता है (`true` दिखाता है, `false` छिपाता है)।
  final bool visible;
  /// [🇬🇧] Width of the vertical scrollbar track and thumb.
  ///
  /// [🇹🇷] Dikey kaydırma çubuğunun genişliğidir.
  ///
  /// [🇮🇳] ऊर्ध्वाधर स्क्रॉलबार की चौड़ाई है।
  final Width? width;
  /// [🇬🇧] Height of the horizontal scrollbar track and thumb.
  ///
  /// [🇹🇷] Yatay kaydırma çubuğunun yüksekliğidir.
  ///
  /// [🇮🇳] क्षैतिज स्क्रॉलबार की ऊँचाई है।
  final Height? height;
  /// [🇬🇧] Default color of the draggable scrollbar thumb.
  ///
  /// [🇹🇷] Kaydırma çubuğu tutamacının varsayılan rengidir.
  ///
  /// [🇮🇳] स्क्रॉलबार थंब का डिफ़ॉल्ट रंग है।
  final Color? color;
  /// [🇬🇧] Background color of the scrollbar track.
  ///
  /// [🇹🇷] Kaydırma çubuğu yolunun arka plan rengidir.
  ///
  /// [🇮🇳] स्क्रॉलबार ट्रैक का बैकग्राउंड रंग है।
  final Color? backgroundColor;
  /// [🇬🇧] Scrollbar thumb color when hovered by the pointer.
  ///
  /// [🇹🇷] Fare üzerine geldiğinde kaydırma çubuğu tutamacının rengidir.
  ///
  /// [🇮🇳] होवर करने पर स्क्रॉलबार थंब का रंग है।
  final Color? hoverColor;
  /// [🇬🇧] Corner radius applied to the scrollbar thumb and track.
  ///
  /// [🇹🇷] Kaydırma çubuğu tutamacına uygulanan köşe yarıçapıdır.
  ///
  /// [🇮🇳] स्क्रॉलबार थंब पर लागू होने वाली कोने की गोलाई है।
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

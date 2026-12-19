import '../../decoration.dart';
import '../../blocks/block_builder.dart';
import '../core/block.dart';
import 'motion.dart';

/// [🇬🇧] Convenience builders that wrap [Block] elements with automatic CSS transition animations.
///
/// [🇹🇷] [Block] öğelerini otomatik CSS geçiş animasyonlarıyla saran yardımcı oluşturucular sunar.
///
/// [🇮🇳] [Block] तत्वों को स्वचालित CSS ट्रांज़िशन एनीमेशन के साथ लपेटने वाले बिल्डर प्रदान करता है।
///
/// Example:
/// ```dart
/// AnimatedBlocks.opacity(opacity: 0.8, content: .p("Fade"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class AnimatedBlocks {
  AnimatedBlocks._();
  static Block _build({
    String? id,
    required Block content,
    required Motion motion,
    Decoration? decoration,
    Map<String, String> styles = const {},
    Map<String, Object?> attributes = const {},
    List<String> properties = const [],
  }) {
    final base = decoration ?? const Decoration();
    return buildBlock(
      "div",
      id: id,
      contents: [content],
      decoration: base.copyWith(
        raw: {
          ...base.raw,
          ...styles,
          if (properties.isNotEmpty)
            "transition": motion.transition(properties),
        },
      ),
      raw: {"data-tutisella-motion": "1", ...attributes},
    );
  }

  static Block opacity({
    String? id,
    required double opacity,
    required Block content,
    Motion motion = const Motion(),
  }) {
    return _build(
      id: id,
      content: content,
      motion: motion,
      styles: {"opacity": "${opacity.clamp(0, 1)}"},
      properties: ["opacity"],
    );
  }

  static Block scale({
    String? id,
    required double scale,
    required Block content,
    Motion motion = const Motion(),
    String origin = "center",
  }) {
    return _build(
      id: id,
      content: content,
      motion: motion,
      styles: {"scale": "$scale", "transform-origin": origin},
      properties: ["scale"],
    );
  }

  static Block rotation({
    String? id,
    required double turns,
    required Block content,
    Motion motion = const Motion(),
    String origin = "center",
  }) {
    return _build(
      id: id,
      content: content,
      motion: motion,
      styles: {"rotate": "${turns}turn", "transform-origin": origin},
      properties: ["rotate"],
    );
  }

  static Block slide({
    String? id,
    double x = 0,
    double y = 0,
    required Block content,
    Motion motion = const Motion(),
  }) {
    return _build(
      id: id,
      content: content,
      motion: motion,
      styles: {"translate": "${x}px ${y}px"},
      properties: ["translate"],
    );
  }

  static Block padding({
    String? id,
    required double padding,
    double? top,
    double? right,
    double? bottom,
    double? left,
    required Block content,
    Motion motion = const Motion(),
  }) {
    return _build(
      id: id,
      content: content,
      motion: motion,
      styles: {
        "padding":
            "${top ?? padding}px "
            "${right ?? padding}px "
            "${bottom ?? padding}px "
            "${left ?? padding}px",
      },
      properties: ["padding"],
    );
  }

  static Block container({
    String? id,
    required Block content,
    required Decoration decoration,
    Motion motion = const Motion(),
    List<String> properties = const [
      "width",
      "height",
      "min-width",
      "min-height",
      "max-width",
      "max-height",
      "background-color",
      "color",
      "border-color",
      "border-width",
      "border-radius",
      "box-shadow",
      "padding",
      "margin",
      "opacity",
      "transform",
      "translate",
      "scale",
      "rotate",
    ],
  }) {
    return _build(
      id: id,
      content: content,
      decoration: decoration,
      motion: motion,
      properties: properties,
    );
  }

  static Block positioned({
    String? id,
    double? left,
    double? right,
    double? top,
    double? bottom,
    double? width,
    double? height,
    required Block content,
    Motion motion = const Motion(),
  }) {
    return _build(
      id: id,
      content: content,
      motion: motion,
      styles: {
        "position": "absolute",
        if (left != null) "left": "${left}px",
        if (right != null) "right": "${right}px",
        if (top != null) "top": "${top}px",
        if (bottom != null) "bottom": "${bottom}px",
        if (width != null) "width": "${width}px",
        if (height != null) "height": "${height}px",
      },
      properties: ["left", "right", "top", "bottom", "width", "height"],
    );
  }

  static Block align({
    String? id,
    double x = 0,
    double y = 0,
    required Block content,
    required Decoration decoration,
    Motion motion = const Motion(),
  }) {
    final horizontal = (x.clamp(-1, 1) + 1) * 50;
    final vertical = (y.clamp(-1, 1) + 1) * 50;
    return _build(
      id: id,
      decoration: decoration,
      motion: motion,
      styles: {"position": "relative"},
      content: _build(
        content: content,
        motion: motion,
        styles: {
          "position": "absolute",
          "left": "$horizontal%",
          "top": "$vertical%",
          "translate": "-$horizontal% -$vertical%",
        },
        properties: ["left", "top", "translate"],
      ),
    );
  }

  static Block switcher({
    String? id,
    required String switchKey,
    required Block content,
    Motion motion = const Motion(),
  }) {
    return _build(
      id: id,
      content: content,
      motion: motion,
      attributes: {
        "data-motion-switch": switchKey,
        "data-motion-duration": motion.duration.inMilliseconds,
        "data-motion-easing": motion.easing,
      },
    );
  }

  static Block size({
    String? id,
    required Block content,
    Motion motion = const Motion(),
    bool animateWidth = false,
  }) {
    return _build(
      id: id,
      content: content,
      motion: motion,
      styles: {"overflow": "clip", if (animateWidth) "width": "fit-content"},
      attributes: {
        "data-motion-size": animateWidth ? "both" : "height",
        "data-motion-duration": motion.duration.inMilliseconds,
        "data-motion-easing": motion.easing,
      },
    );
  }

  static Block crossFade({
    String? id,
    required bool showSecond,
    required Block first,
    required Block second,
    Motion motion = const Motion(),
  }) {
    Block layer(Block content, bool visible) {
      return _build(
        content: content,
        motion: motion,
        styles: {
          "grid-area": "1 / 1",
          "opacity": visible ? "1" : "0",
          "pointer-events": visible ? "auto" : "none",
        },
        attributes: {
          "aria-hidden": visible ? "false" : "true",
          "inert": !visible,
        },
        properties: ["opacity"],
      );
    }

    return buildBlock(
      "div",
      id: id,
      decoration: const Decoration(raw: {"display": "grid"}),
      contents: [layer(first, !showSecond), layer(second, showSecond)],
    );
  }
}

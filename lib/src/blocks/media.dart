import 'package:tutisella/tutisella.dart';

import 'block_builder.dart';

/// [🇬🇧] Media block builders for icons, images, video, audio, iframes, canvas, and inline SVG.
///
/// [🇹🇷] Simge, görsel, video, ses, iframe, canvas ve satır içi SVG medya blokları oluşturur.
///
/// [🇮🇳] आइकन, इमेज, वीडियो, ऑडियो, iframe, कैनवास और इनलाइन SVG मीडिया ब्लॉक बनाता है।
///
/// Example:
/// ```dart
/// Media.image("/assets/logo.svg", width: 64)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Media {
  static Block icon(
    IconData icon, {
    String? id,
    IconWeight weight = .regular,
    double size = 24,
    Color? color,
    String? label,
    Decoration? decoration,
    Attributes? attributes,
    EventCallback? onClick,
  }) {
    final base = decoration ?? const Decoration();
    return buildBlock(
      "svg",
      id: id,
      attributes: attributes,
      onClick: onClick,
      raw: {
        "xmlns": "http://www.w3.org/2000/svg",
        "viewBox": "0 0 256 256",
        "width": "$size",
        "height": "$size",
        "fill": "currentColor",
        "focusable": "false",
        "aria-hidden": label == null ? "true" : null,
        "role": label != null ? "img" : null,
        "aria-label": label,
      },
      decoration: base.copyWith(
        raw: {
          "vertical-align": "middle",
          ...base.raw,
          if (color != null) "color": color.toCss(),
        },
      ),
      contents: icon.toBlocks(weight),
    );
  }

  static Block image(
    String src, {
    String? id,
    String alt = "",
    int? width,
    int? height,
    bool? lazy,
    Decoration? decoration,
    Attributes? attributes,
    EventCallback? onClick,
  }) => buildBlock(
    "img",
    id: id,
    decoration: decoration,
    attributes: attributes,
    onClick: onClick,
    raw: {
      "src": src,
      "alt": alt,
      "width": width,
      "height": height,
      "loading": lazy == null ? null : (lazy ? "lazy" : "eager"),
    },
  );
  static Block video({
    String? src,
    String? id,
    String? poster,
    int? width,
    int? height,
    bool controls = true,
    bool? autoplay,
    bool? loop,
    bool? muted,
    bool? playsInline,
    String? preload,
    List<Block>? contents,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "video",
    id: id,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
    raw: {
      "src": src,
      "poster": poster,
      "width": width,
      "height": height,
      "controls": controls,
      "autoplay": autoplay,
      "loop": loop,
      "muted": muted,
      "playsinline": playsInline,
      "preload": preload,
    },
  );
  static Block audio({
    String? src,
    String? id,
    bool controls = true,
    bool? autoplay,
    bool? loop,
    bool? muted,
    String? preload,
    List<Block>? contents,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "audio",
    id: id,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
    raw: {
      "src": src,
      "controls": controls,
      "autoplay": autoplay,
      "loop": loop,
      "muted": muted,
      "preload": preload,
    },
  );
  static Block source(
    String src, {
    String? type,
    String? media,
    String? srcset,
    String? sizes,
    Attributes? attributes,
  }) => buildBlock(
    "source",
    attributes: attributes,
    raw: {
      "src": src,
      "type": type,
      "media": media,
      "srcset": srcset,
      "sizes": sizes,
    },
  );
  static Block track(
    String src, {
    String kind = "subtitles",
    String? lang,
    String? label,
    bool? isDefault,
    Attributes? attributes,
  }) => buildBlock(
    "track",
    attributes: attributes,
    raw: {
      "src": src,
      "kind": kind,
      "srclang": lang,
      "label": label,
      "default": isDefault,
    },
  );
  static Block picture({
    required List<Block> contents,
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "picture",
    id: id,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
  );
  static Block iframe(
    String src, {
    String? id,
    String? title,
    String? sandbox,
    String? allow,
    bool? allowFullscreen,
    bool? lazy,
    int? width,
    int? height,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "iframe",
    id: id,
    decoration: decoration,
    attributes: attributes,
    raw: {
      "src": src,
      "title": title,
      "sandbox": sandbox,
      "allow": allow,
      "allowfullscreen": allowFullscreen,
      "loading": lazy == null ? null : (lazy ? "lazy" : "eager"),
      "width": width,
      "height": height,
    },
  );
  static Block canvas({
    String? id,
    int? width,
    int? height,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "canvas",
    id: id,
    decoration: decoration,
    attributes: attributes,
    raw: {"width": width, "height": height},
  );
  static Block svg({
    required List<Block> contents,
    String? id,
    String? viewBox,
    int? width,
    int? height,
    String? fill,
    Decoration? decoration,
    Attributes? attributes,
  }) => buildBlock(
    "svg",
    id: id,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
    raw: {
      "xmlns": "http://www.w3.org/2000/svg",
      "viewBox": viewBox,
      "width": width,
      "height": height,
      "fill": fill,
    },
  );
  static Block svgPath(
    String data, {
    String? fill,
    String? stroke,
    num? strokeWidth,
    Attributes? attributes,
  }) => buildBlock(
    "path",
    attributes: attributes,
    raw: {
      "d": data,
      "fill": fill,
      "stroke": stroke,
      "stroke-width": strokeWidth,
    },
  );
}

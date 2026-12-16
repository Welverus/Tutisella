import 'package:tutisella/tutisella.dart';

import 'block_builder.dart';

class Media {
  static Block icon(
    IconData icon, {
    String? id,
    IconWeight weight = .regular,
    double size = 24,
    Color? color,
    String? label,
    Decoration? decoration,
    Attirbutes? attirbutes,
    EventCallback? onClick,
  }) {
    final base = decoration ?? const Decoration();
    return buildBlock(
      "svg",
      id: id,
      attirbutes: attirbutes,
      onClick: onClick,
      attributes: {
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
    Attirbutes? attirbutes,
    EventCallback? onClick,
  }) => buildBlock(
    "img",
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
    onClick: onClick,
    attributes: {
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
    Attirbutes? attirbutes,
  }) => buildBlock(
    "video",
    id: id,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
    attributes: {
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
    Attirbutes? attirbutes,
  }) => buildBlock(
    "audio",
    id: id,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
    attributes: {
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
    Attirbutes? attirbutes,
  }) => buildBlock(
    "source",
    attirbutes: attirbutes,
    attributes: {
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
    Attirbutes? attirbutes,
  }) => buildBlock(
    "track",
    attirbutes: attirbutes,
    attributes: {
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
    Attirbutes? attirbutes,
  }) => buildBlock(
    "picture",
    id: id,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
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
    Attirbutes? attirbutes,
  }) => buildBlock(
    "iframe",
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
    attributes: {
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
    Attirbutes? attirbutes,
  }) => buildBlock(
    "canvas",
    id: id,
    decoration: decoration,
    attirbutes: attirbutes,
    attributes: {"width": width, "height": height},
  );
  static Block svg({
    required List<Block> contents,
    String? id,
    String? viewBox,
    int? width,
    int? height,
    String? fill,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "svg",
    id: id,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
    attributes: {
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
    Attirbutes? attirbutes,
  }) => buildBlock(
    "path",
    attirbutes: attirbutes,
    attributes: {
      "d": data,
      "fill": fill,
      "stroke": stroke,
      "stroke-width": strokeWidth,
    },
  );
}

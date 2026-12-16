import 'package:tutisella/tutisella.dart';

import 'block_builder.dart';

class Navigation {
  static Block link(
    String href, {
    String? text,
    String? id,
    String? target,
    String? rel,
    String? download,
    List<Block>? contents,
    Decoration? decoration,
    Attirbutes? attirbutes,
    EventCallback? onClick,
    bool native = false,
  }) => buildBlock(
    "a",
    id: id,
    text: text ?? (contents == null ? href : null),
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
    onClick: onClick,
    attributes: {
      "href": href,
      "data-tutisella-navigate":
          !native &&
              onClick == null &&
              !(attirbutes?.events.containsKey("click") ?? false)
          ? "1"
          : null,
      "target": target,
      "rel": rel ?? (target == "_blank" ? "noopener noreferrer" : null),
      "download": download,
    },
  );
  static Block nav({
    required List<Block> contents,
    String? id,
    String? label,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => buildBlock(
    "nav",
    id: id,
    contents: contents,
    decoration: decoration,
    attirbutes: attirbutes,
    attributes: {"aria-label": label},
  );
  static Block download(
    String href, {
    required String text,
    String? fileName,
    String? id,
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) => link(
    href,
    id: id,
    text: text,
    download: fileName ?? "",
    decoration: decoration,
    attirbutes: attirbutes,
  );
}

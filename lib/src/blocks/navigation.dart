import 'package:tutisella/tutisella.dart';

import 'block_builder.dart';

/// [🇬🇧] Navigation block builders for links (`<a>`), nav regions (`<nav>`), and downloads.
///
/// [🇹🇷] Bağlantı (`<a>`), gezinme bölgesi (`<nav>`) ve indirme blokları oluşturur.
///
/// [🇮🇳] लिंक (`<a>`), नेविगेशन क्षेत्र (`<nav>`) और डाउनलोड ब्लॉक बनाता है।
///
/// Example:
/// ```dart
/// Navigation.link("/docs", text: "Docs")
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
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
    Attributes? attributes,
    EventCallback? onClick,
    bool native = false,
  }) => buildBlock(
    "a",
    id: id,
    text: text ?? (contents == null ? href : null),
    contents: contents,
    decoration: decoration,
    attributes: attributes,
    onClick: onClick,
    raw: {
      "href": href,
      "data-tutisella-navigate":
          !native &&
              onClick == null &&
              !(attributes?.events.containsKey("click") ?? false)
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
    Attributes? attributes,
  }) => buildBlock(
    "nav",
    id: id,
    contents: contents,
    decoration: decoration,
    attributes: attributes,
    raw: {"aria-label": label},
  );
  static Block download(
    String href, {
    required String text,
    String? fileName,
    String? id,
    Decoration? decoration,
    Attributes? attributes,
  }) => link(
    href,
    id: id,
    text: text,
    download: fileName ?? "",
    decoration: decoration,
    attributes: attributes,
  );
}

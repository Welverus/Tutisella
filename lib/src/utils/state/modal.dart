import 'dart:async';

import '../core/block.dart';
import '../../decoration.dart';
import '../../attributes.dart';
import 'reactive_server.dart'
    if (dart.library.js_interop) 'reactive_web.dart'
    as platform;
export 'reactive_server.dart'
    if (dart.library.js_interop) 'reactive_web.dart'
    show showModal, closeModal;

Block modalButton(
  String text, {
  Block? icon,
  Decoration? decoration,
  FutureOr<void> Function()? onTap,
  dynamic result,
}) {
  return Block(
    tag: "button",
    attributes: Attributes(raw: {"type": "button"}),
    decoration: Decoration(
      raw: {
        "display": "flex",
        "align-items": "center",
        "justify-content": "flex-start",
        "gap": "4px",
        "padding": "8px",
        "margin": "2px 8px",
        "min-height": "36px",
        "border-radius": "1020px",
        "background": "transparent",
        "color": "inherit",
        "border": "none",
        "box-shadow": "none",
        "text-align": "left",
        "font-weight": "normal",
        "flex-shrink": "0",
        "cursor": "pointer",
      },
    ).merge(decoration),
    contents: [
      ?icon,
      Block(tag: "span", text: text),
    ],
    onClick: (details) async {
      await platform.closeModal(result);
      if (onTap != null) await onTap();
    },
  );
}

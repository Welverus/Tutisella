import 'package:tutisella/tutisella.dart';

/// [🇬🇧] Layout block builders such as `row`, `column`, `stack`, `grid`, `wrap`, `center`, and `sizedBox`.
///
/// [🇹🇷] `row`, `column`, `stack`, `grid`, `wrap`, `center` ve `sizedBox` gibi düzen bloklarını oluşturur.
///
/// [🇮🇳] `row`, `column`, `stack`, `grid`, `wrap`, `center` और `sizedBox` जैसे लेआउट ब्लॉक बनाता है।
///
/// Example:
/// ```dart
/// Layout.column(contents: [.h1("Title"), .p("Body")])
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Layout {
  static Block row({
    required List<Block> contents,
    String? id,
    bool? scrollable,
    bool? isExpanded,
    String? className,
    String? dataName,
    Decoration? decoration,
    String? dir,
    Gap? gap,
    String? title,
    String? lang,
    JustifyContent? mainAlignment,
    AlignItems? crossAlignment,
  }) {
    String idData = id ?? "";
    Decoration dec = Decoration(
      display: Display.flex,
      gap: gap,
      flexDirection: FlexDirection.row,
      flexWrap: FlexWrap.nowrap,
      justifyContent: mainAlignment ?? JustifyContent.flexStart,
      alignItems: crossAlignment ?? AlignItems.center,
      overflowX: scrollable == true ? OverflowX.auto : null,
      overflowY: scrollable == true ? OverflowY.hidden : null,
    ).merge(decoration);
    if (isExpanded == true) {
      dec = dec.copyWith(
        flexGrow: FlexGrow.number(1),
        flexBasis: FlexBasis.px(0),
        flexShrink: FlexShrink.number(1),
        minWidth: MinWidth.px(0),
        minHeight: MinHeight.px(0),
      );
    }
    return Block(
      id: idData,
      tag: "div",
      contents: scrollable == true
          ? contents.map((element) {
              return element.copyWith(
                decoration: (element.decoration ?? Decoration()).copyWith(
                  flexShrink: FlexShrink.number(0),
                ),
              );
            }).toList()
          : contents,
      className: className,
      dataName: dataName,
      dir: dir,
      title: title,
      lang: lang,
      decoration: dec,
    );
  }

  static Block column({
    required List<Block> contents,
    String? id,
    bool? scrollable,
    bool? isExpanded,
    String? className,
    String? dataName,
    Decoration? decoration,
    String? dir,
    Gap? gap,
    String? title,
    String? lang,
    JustifyContent? mainAlignment,
    AlignItems? crossAlignment,
  }) {
    String idData = id ?? "";
    Decoration dec = Decoration(
      display: Display.flex,
      gap: gap,
      flexDirection: FlexDirection.column,
      flexWrap: FlexWrap.nowrap,
      justifyContent: mainAlignment ?? JustifyContent.flexStart,
      alignItems: crossAlignment ?? AlignItems.center,
      overflowX: scrollable == true ? OverflowX.hidden : null,
      overflowY: scrollable == true ? OverflowY.auto : null,
    ).merge(decoration);
    if (isExpanded == true) {
      dec = dec.copyWith(
        flexGrow: FlexGrow.number(1),
        flexBasis: FlexBasis.px(0),
        flexShrink: FlexShrink.number(1),
        minWidth: MinWidth.px(0),
        minHeight: MinHeight.px(0),
      );
    }
    return Block(
      id: idData,
      tag: "div",
      contents: scrollable == true
          ? contents.map((element) {
              return element.copyWith(
                decoration: (element.decoration ?? Decoration()).copyWith(
                  flexShrink: FlexShrink.number(0),
                ),
              );
            }).toList()
          : contents,
      className: className,
      dataName: dataName,
      dir: dir,
      title: title,
      lang: lang,
      decoration: dec,
    );
  }

  static Block stack({
    required List<Block> contents,
    String? id,
    bool? isExpanded,
    String? className,
    String? dataName,
    Decoration? decoration,
    String? dir,
    String? title,
    String? lang,
  }) {
    String idData = id ?? "";
    Decoration dec = Decoration(
      display: Display.grid,
      raw: {"position": "relative", "place-items": "start"},
    ).merge(decoration);
    if (isExpanded == true) {
      dec = dec.copyWith(
        flexGrow: FlexGrow.number(1),
        flexBasis: FlexBasis.px(0),
        flexShrink: FlexShrink.number(1),
        minWidth: MinWidth.px(0),
        minHeight: MinHeight.px(0),
      );
    }
    return Block(
      id: idData,
      tag: "div",
      contents: contents.map((element) {
        return element.copyWith(
          decoration: (element.decoration ?? Decoration()).copyWith(
            raw: {...?element.decoration?.raw, "grid-area": "1 / 1"},
          ),
        );
      }).toList(),
      className: className,
      dataName: dataName,
      dir: dir,
      title: title,
      lang: lang,
      decoration: dec,
    );
  }

  static Block positioned({
    required Block content,
    Decoration? decoration,
    num? top,
    num? bottom,
    num? left,
    num? right,
    num? width,
    num? height,
  }) {
    Decoration dec = (content.decoration ?? Decoration()).merge(decoration);
    return content.copyWith(
      decoration: dec.copyWith(
        raw: {
          ...dec.raw,
          "position": "absolute",
          if (top != null) "top": "${top}px",
          if (bottom != null) "bottom": "${bottom}px",
          if (left != null) "left": "${left}px",
          if (right != null) "right": "${right}px",
          if (width != null) "width": "${width}px",
          if (height != null) "height": "${height}px",
        },
      ),
    );
  }

  static Block wrap({
    required List<Block> contents,
    String? id,
    bool? isExpanded,
    String? className,
    String? dataName,
    Decoration? decoration,
    String? dir,
    Gap? gap,
    String? title,
    String? lang,
    JustifyContent? mainAlignment,
    AlignItems? crossAlignment,
  }) {
    String idData = id ?? "";
    Decoration dec = Decoration(
      display: Display.flex,
      flexDirection: FlexDirection.row,
      flexWrap: FlexWrap.wrap,
      gap: gap,
      justifyContent: mainAlignment ?? JustifyContent.flexStart,
      alignItems: crossAlignment ?? AlignItems.center,
    ).merge(decoration);
    if (isExpanded == true) {
      dec = dec.copyWith(
        flexGrow: FlexGrow.number(1),
        flexBasis: FlexBasis.px(0),
        flexShrink: FlexShrink.number(1),
        minWidth: MinWidth.px(0),
        minHeight: MinHeight.px(0),
      );
    }
    return Block(
      id: idData,
      tag: "div",
      contents: contents,
      className: className,
      dataName: dataName,
      dir: dir,
      title: title,
      lang: lang,
      decoration: dec,
    );
  }

  static Block grid({
    required List<Block> contents,
    required int columns,
    String? id,
    bool? isExpanded,
    String? className,
    String? dataName,
    Decoration? decoration,
    String? dir,
    Gap? gap,
    String? title,
    String? lang,
  }) {
    String idData = id ?? "";
    Decoration dec = Decoration(
      display: Display.grid,
      gap: gap,
      raw: {"grid-template-columns": "repeat($columns, minmax(0, 1fr))"},
    ).merge(decoration);
    if (isExpanded == true) {
      dec = dec.copyWith(
        flexGrow: FlexGrow.number(1),
        flexBasis: FlexBasis.px(0),
        flexShrink: FlexShrink.number(1),
        minWidth: MinWidth.px(0),
        minHeight: MinHeight.px(0),
      );
    }
    return Block(
      id: idData,
      tag: "div",
      contents: contents,
      className: className,
      dataName: dataName,
      dir: dir,
      title: title,
      lang: lang,
      decoration: dec,
    );
  }

  static Block center({
    required Block content,
    String? id,
    bool? isExpanded,
    String? className,
    String? dataName,
    Decoration? decoration,
    String? dir,
    String? title,
    String? lang,
  }) {
    String idData = id ?? "";
    Decoration dec = Decoration(
      display: Display.flex,
      justifyContent: JustifyContent.center,
      alignItems: AlignItems.center,
    ).merge(decoration);
    if (isExpanded == true) {
      dec = dec.copyWith(
        flexGrow: FlexGrow.number(1),
        flexBasis: FlexBasis.px(0),
        flexShrink: FlexShrink.number(1),
        minWidth: MinWidth.px(0),
        minHeight: MinHeight.px(0),
      );
    }
    return Block(
      id: idData,
      tag: "div",
      contents: [content],
      className: className,
      dataName: dataName,
      dir: dir,
      title: title,
      lang: lang,
      decoration: dec,
    );
  }

  static Block spacer({String? id, int flex = 1}) {
    String idData = id ?? "";
    return Block(
      id: idData,
      tag: "div",
      decoration: Decoration(
        flexGrow: FlexGrow.number(flex),
        flexBasis: FlexBasis.px(0),
        flexShrink: FlexShrink.number(1),
        minWidth: MinWidth.px(0),
        minHeight: MinHeight.px(0),
      ),
    );
  }

  static Block sizedBox({
    Block? content,
    String? id,
    num? width,
    num? height,
    String? className,
    String? dataName,
    Decoration? decoration,
    String? dir,
    String? title,
    String? lang,
  }) {
    String idData = id ?? "";
    Decoration dec = Decoration(
      flexShrink: FlexShrink.number(0),
      raw: {
        if (width != null) "width": "${width}px",
        if (height != null) "height": "${height}px",
      },
    ).merge(decoration);
    return Block(
      id: idData,
      tag: "div",
      contents: content != null ? [content] : [],
      className: className,
      dataName: dataName,
      dir: dir,
      title: title,
      lang: lang,
      decoration: dec,
    );
  }
}

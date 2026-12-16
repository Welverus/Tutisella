import '../attributes.dart';
import '../decoration.dart';
import '../utils/core/block.dart';

Block buildBlock(
  String tag, {
  String? id,
  String? text,
  List<Block>? contents,
  Decoration? decoration,
  Attirbutes? attirbutes,
  Map<String, Object?> attributes = const {},
  EventCallback? onClick,
  EventCallback? onInput,
  EventCallback? onChange,
  EventCallback? onSubmit,
  EventCallback? onReset,
}) {
  final values = Map<String, Object?>.of(attributes)
    ..removeWhere((key, value) => value == null);
  final attrs = (attirbutes ?? Attirbutes()).copyWith(
    raw: {...?attirbutes?.raw, ...values},
    onClick: onClick == null ? null : HtmlOnClick(onClick),
    onInput: onInput == null ? null : HtmlOnInput(onInput),
    onChange: onChange == null ? null : HtmlOnChange(onChange),
    onSubmit: onSubmit == null ? null : HtmlOnSubmit(onSubmit),
    onReset: onReset == null ? null : HtmlOnReset(onReset),
  );
  return Block(
    tag: tag,
    id: id ?? "",
    text: text,
    contents: contents,
    decoration: decoration,
    attirbutes: attrs,
  );
}

import 'dart:convert';

import 'package:tutisella/src/utils/core/highlight_text.dart';
import 'package:markdown/markdown.dart' as md;

import '../helpers/print.dart' as log;

import '../../attributes.dart';
import '../../decoration.dart' show Decoration;
import '../../blocks/button.dart';
import '../../blocks/form.dart';
import '../../blocks/input.dart';
import '../../blocks/layout.dart';
import '../../blocks/list_view.dart';
import '../../blocks/media.dart';
import '../../blocks/navigation.dart';
import '../../blocks/table.dart';
import '../../blocks/text.dart';
import '../animation/animated_blocks.dart';
import '../animation/game_surface.dart';

class Block {
  final String tag;
  final String _id;
  final Attirbutes? attirbutes;
  final String? text;
  final List<Block>? contents;
  final String? className;
  final Decoration? decoration;
  final String? title;
  final String? role;
  final String? tabindex;
  final String? lang;
  final String? dir;
  final String? dataName;
  final EventCallback? onClick;
  String get id {
    final values = attirbutes?.toMap();
    if (values != null && values.containsKey('id')) {
      final value = values['id'];
      return value == null || value is bool ? '' : value.toString();
    }
    return _id;
  }

  Map<String, EventCallback> get events => {
    'click': ?onClick,
    ...?attirbutes?.events,
  };
  Block({
    this._id = '',
    this.attirbutes,
    this.className,
    this.decoration,
    this.title,
    this.role,
    this.tabindex,
    this.lang,
    this.dir,
    this.dataName,
    required this.tag,
    this.contents,
    this.text,
    this.onClick,
  });
  String toHTML({String path = "0"}) {
    final htmlId = id.isEmpty ? "tutisella-auto-$path" : id;
    String textData = text ?? "";
    final attributeValues = <String, Object?>{
      if (_id.isNotEmpty) 'id': _id,
      'class': className,
      'title': title,
      'role': role,
      'tabindex': tabindex,
      'lang': lang,
      'dir': dir,
      'data-name': dataName,
      ...?attirbutes?.toMap(),
      'id': htmlId,
      'data-tutisella-id': path,
    };
    final explicitStyle = attributeValues.remove('style');
    final effectiveDecoration =
        decoration ??
        (attirbutes?.raw.containsKey('style') == true
            ? null
            : attirbutes?.style?.decoration);
    final styles = effectiveDecoration?.toMap(tag: tag) ?? <String, String>{};
    final value = text;
    if (value != null && RegExp(r'[\r\n\t]| {2,}|^ | $').hasMatch(value)) {
      styles.putIfAbsent("white-space", () => "pre-wrap");
    }
    final image = effectiveDecoration?.backgroundImage;
    final raw = effectiveDecoration?.raw ?? const <String, String>{};
    String backgroundRule = '';
    if (image != null &&
        effectiveDecoration?.gradient?.isEnabled != true &&
        (image.opacity != null || image.filter != null) &&
        !raw.containsKey('background-image') &&
        !raw.containsKey('background')) {
      if (styles['position'] == null || styles['position'] == 'static') {
        styles['position'] = 'relative';
      }
      styles['isolation'] = 'isolate';
      styles['background-image'] = 'none';
      final layer = <String, String>{
        'content': '""',
        'position': 'absolute',
        'inset': '0',
        'z-index': '-1',
        'pointer-events': 'none',
        'border-radius': 'inherit',
        'background-image': image.toCss(),
        'background-size': 'inherit',
        'background-position': 'inherit',
        'background-repeat': 'inherit',
        'background-attachment': 'inherit',
        'background-origin': 'inherit',
        'background-clip': 'inherit',
        'background-blend-mode': 'inherit',
        if (image.opacity != null) 'opacity': image.opacity!.toCss(),
        if (image.filter != null) 'filter': image.filter!.toCss(),
      };
      final escapedId = htmlId.runes
          .map((rune) => '\\${rune.toRadixString(16)} ')
          .join();
      final css = layer.entries
          .map((entry) => '${entry.key}: ${entry.value};')
          .join(' ');
      backgroundRule =
          '<style data-tutisella-style="$path">[id="$escapedId"]::before {$css}</style>';
    }
    final style = styles.entries
        .map((entry) => '${entry.key}: ${entry.value};')
        .join(' ');
    String content = "";
    for (int i = 0; i < (contents?.length ?? 0); i++) {
      content += contents![i].toHTML(path: "$path-$i");
    }
    final styleParts = <String>[
      if (explicitStyle is String &&
          explicitStyle.isNotEmpty &&
          (decoration != null || attirbutes?.raw.containsKey('style') == true))
        explicitStyle,
      if (style.isNotEmpty) style,
    ];
    if (styleParts.isNotEmpty) {
      attributeValues['style'] = styleParts
          .map((value) => value.trim().endsWith(';') ? value : '$value;')
          .join(' ');
    }
    final attrs = Attirbutes.render(attributeValues);
    final opening = '<$tag${attrs.isEmpty ? '' : ' $attrs'}>';
    if (const {
      'area',
      'base',
      'br',
      'col',
      'embed',
      'hr',
      'img',
      'input',
      'link',
      'meta',
      'param',
      'source',
      'track',
      'wbr',
    }.contains(tag.toLowerCase())) {
      if (textData.isNotEmpty || (contents?.isNotEmpty ?? false)) {
        log.warning(
          '<$tag> metin veya alt bileşen içeremez. İçerik atlandı.',
          sender: 'HTML',
        );
        return '$backgroundRule$opening';
      }
      return '$backgroundRule$opening';
    }
    final renderedText = HighlightText.render(
      textData,
      effectiveDecoration?.highlightLanguage,
      tag: tag,
    );
    return '$backgroundRule$opening$renderedText$content</$tag>';
  }

  Block copyWith({
    String? tag,
    String? id,
    Attirbutes? attirbutes,
    String? text,
    List<Block>? contents,
    String? className,
    Decoration? decoration,
    String? title,
    String? role,
    String? tabindex,
    String? lang,
    String? dir,
    String? dataName,
    EventCallback? onClick,
  }) {
    return Block(
      tag: tag ?? this.tag,
      id: id ?? _id,
      attirbutes: attirbutes ?? this.attirbutes,
      text: text ?? this.text,
      contents: contents ?? this.contents,
      className: className ?? this.className,
      decoration: decoration ?? this.decoration,
      title: title ?? this.title,
      role: role ?? this.role,
      tabindex: tabindex ?? this.tabindex,
      lang: lang ?? this.lang,
      dir: dir ?? this.dir,
      dataName: dataName ?? this.dataName,
      onClick: onClick ?? this.onClick,
    );
  }

  static Block markdown(
    String text, {
    Decoration? decoration,
    Attirbutes? attirbutes,
  }) {
    final document = md.Document(
      extensionSet: md.ExtensionSet.gitHubFlavored,
      encodeHtml: false,
    );
    final nodes = document.parseLines(const LineSplitter().convert(text));
    return Block(
      tag: "div",
      decoration: decoration,
      attirbutes: attirbutes,
      contents: nodes.map(_markdownBlock).toList(),
    );
  }

  static Block _markdownBlock(md.Node node) {
    if (node is md.Text) {
      return Block(tag: "span", text: node.text);
    }
    if (node is! md.Element) {
      return Block(tag: "span", text: node.textContent);
    }
    final tag = node.tag;
    final children = node.children ?? <md.Node>[];
    final attributes = <String, Object?>{};
    if (!const {
      "h1",
      "h2",
      "h3",
      "h4",
      "h5",
      "h6",
      "p",
      "strong",
      "em",
      "b",
      "i",
      "s",
      "del",
      "span",
      "blockquote",
      "ul",
      "ol",
      "li",
      "pre",
      "code",
      "a",
      "img",
      "br",
      "hr",
      "table",
      "thead",
      "tbody",
      "tr",
      "th",
      "td",
    }.contains(tag)) {
      return Block(tag: "span", text: node.textContent);
    }
    if (tag == "a") {
      attributes["href"] = _markdownUrl(node.attributes["href"]);
    }
    if (tag == "img") {
      final src = _markdownUrl(node.attributes["src"]);
      if (src == null) {
        return Block(tag: "span", text: node.attributes["alt"] ?? "");
      }
      attributes["src"] = src;
      attributes["alt"] = node.attributes["alt"] ?? "";
    }
    if (tag == "ol") {
      attributes["start"] = int.tryParse(node.attributes["start"] ?? "");
    }
    if (node.attributes.containsKey("title")) {
      attributes["title"] = node.attributes["title"];
    }
    final language = node.attributes["class"];
    return Block(
      tag: tag,
      attirbutes: Attirbutes(raw: attributes),
      decoration:
          tag == "code" && language != null && language.startsWith("language-")
          ? Decoration(highlightLanguage: language.substring(9))
          : null,
      text: children.length == 1 && children.first is md.Text
          ? children.first.textContent
          : null,
      contents: children.length == 1 && children.first is md.Text
          ? null
          : children.map(_markdownBlock).toList(),
    );
  }

  static String? _markdownUrl(String? value) {
    if (value == null || value.isEmpty) return null;
    if (RegExp(r'[\x00-\x20\x7F\\]').hasMatch(value)) return null;
    final uri = Uri.tryParse(value);
    if (uri == null) return null;
    if (!uri.hasScheme && !uri.hasAuthority) return value;
    if (uri.scheme == "http" || uri.scheme == "https") {
      if (uri.host.isNotEmpty) return value;
    }
    return null;
  }

  Map<String, dynamic> toMap() {
    return {
      "tag": tag,
      "id": id,
      "text": text,
      "contents": contents?.map((e) => e.toMap()).toList(),
      "className": className,
      "decoration": decoration?.toMap(),
      "attirbutes": attirbutes?.toMap(),
      "title": title,
      "role": role,
      "tabindex": tabindex,
      "lang": lang,
      "dir": dir,
      "dataName": dataName,
    }..removeWhere((key, value) => value == null);
  }

  String toJson() {
    return jsonEncode(toMap());
  }

  static const h1 = Text.h1;
  static const h2 = Text.h2;
  static const h3 = Text.h3;
  static const h4 = Text.h4;
  static const h5 = Text.h5;
  static const h6 = Text.h6;
  static const p = Text.p;
  static const span = Text.span;
  static const b = Text.b;
  static const strong = Text.strong;
  static const i = Text.i;
  static const em = Text.em;
  static const u = Text.u;
  static const s = Text.s;
  static const small = Text.small;
  static const mark = Text.mark;
  static const del = Text.del;
  static const ins = Text.ins;
  static const sub = Text.sub;
  static const sup = Text.sup;
  static const code = Text.code;
  static const pre = Text.pre;
  static const blockquote = Text.blockquote;
  static const q = Text.q;
  static const cite = Text.cite;
  static const abbr = Text.abbr;
  static const kbd = Text.kbd;
  static const samp = Text.samp;
  static const variable = Text.variable;
  static const dfn = Text.dfn;
  static const time = Text.time;
  static const address = Text.address;
  static const label = Text.label;
  static const a = Text.a;
  static const br = Text.br;
  static const wbr = Text.wbr;
  static const rich = Text.rich;
  static const row = Layout.row;
  static const column = Layout.column;
  static const stack = Layout.stack;
  static const positioned = Layout.positioned;
  static const wrap = Layout.wrap;
  static const grid = Layout.grid;
  static const center = Layout.center;
  static const spacer = Layout.spacer;
  static const sizedBox = Layout.sizedBox;
  static const button = Button.create;
  static const normal = Button.normal;
  static const submit = Button.submit;
  static const reset = Button.reset;
  static const icon = Media.icon;
  static const image = Media.image;
  static const video = Media.video;
  static const audio = Media.audio;
  static const source = Media.source;
  static const track = Media.track;
  static const picture = Media.picture;
  static const iframe = Media.iframe;
  static const canvas = Media.canvas;
  static const svg = Media.svg;
  static const svgPath = Media.svgPath;
  static const input = Input.create;
  static const inputText = Input.text;
  static const password = Input.password;
  static const email = Input.email;
  static const number = Input.number;
  static const checkbox = Input.checkbox;
  static const radio = Input.radio;
  static const range = Input.range;
  static const file = Input.file;
  static const date = Input.date;
  static const color = Input.color;
  static const hidden = Input.hidden;
  static const textarea = Input.textarea;
  static const select = Input.select;
  static const option = Input.option;
  static const optionGroup = Input.optionGroup;
  static const form = Form.create;
  static const fieldset = Form.fieldset;
  static const legend = Form.legend;
  static const formLabel = Form.label;
  static const output = Form.output;
  static const table = Table.create;
  static const tableHead = Table.head;
  static const tableBody = Table.body;
  static const tableFoot = Table.foot;
  static const tableRow = Table.row;
  static const tableCell = Table.cell;
  static const tableHeader = Table.header;
  static const link = Navigation.link;
  static const nav = Navigation.nav;
  static const download = Navigation.download;
  static const ordered = ListView.ordered;
  static const unordered = ListView.unordered;
  static const item = ListView.item;
  static const description = ListView.description;
  static const term = ListView.term;
  static const definition = ListView.definition;
  static const animatedOpacity = AnimatedBlocks.opacity;
  static const animatedScale = AnimatedBlocks.scale;
  static const animatedRotation = AnimatedBlocks.rotation;
  static const animatedSlide = AnimatedBlocks.slide;
  static const animatedPadding = AnimatedBlocks.padding;
  static const animatedContainer = AnimatedBlocks.container;
  static const animatedPositioned = AnimatedBlocks.positioned;
  static const animatedAlign = AnimatedBlocks.align;
  static const animatedSwitcher = AnimatedBlocks.switcher;
  static const animatedSize = AnimatedBlocks.size;
  static const animatedCrossFade = AnimatedBlocks.crossFade;
  static const gameSurface = GameBlock.surface;
}

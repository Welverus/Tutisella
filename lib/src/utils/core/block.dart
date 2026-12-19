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

/// [🇬🇧] Core UI building unit representing an HTML element with styles, attributes, and events.
///
/// [🇹🇷] Stil, nitelik ve olaylara sahip bir HTML öğesini temsil eden temel arayüz yapı taşıdır.
///
/// [🇮🇳] स्टाइल, एट्रिब्यूट और इवेंट्स के साथ एक HTML एलिमेंट को दर्शाने वाली मूल UI इकाई है।
///
/// Example:
/// ```dart
/// Block(tag: "div", text: "Hello")
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Block {
  /// [🇬🇧] HTML element tag name such as `"div"`, `"p"`, `"h1"`, or `"button"`.
  ///
  /// [🇹🇷] `"div"`, `"p"`, `"h1"` veya `"button"` gibi HTML öğe etiket adıdır.
  ///
  /// [🇮🇳] `"div"`, `"p"`, `"h1"` या `"button"` जैसा HTML एलिमेंट टैग नाम है।
  final String tag;
  final String _id;
  /// [🇬🇧] Typed HTML attributes, `data-*` / `aria-*` entries, and event callbacks for this block.
  ///
  /// [🇹🇷] Bu blok için tipli HTML nitelikleri, `data-*` / `aria-*` değerleri ve olay dinleyicileridir.
  ///
  /// [🇮🇳] इस ब्लॉक के लिए टाइप किए गए HTML एट्रिब्यूट, `data-*` / `aria-*` और इवेंट कॉलबैक हैं।
  final Attributes? attributes;
  /// [🇬🇧] Plain text rendered inside this block when [contents] is not provided.
  ///
  /// [🇹🇷] [contents] verilmediğinde bu bloğun içinde gösterilen düz metin içeriğidir.
  ///
  /// [🇮🇳] [contents] न दिए जाने पर इस ब्लॉक के अंदर दिखने वाला सादा टेक्स्ट है।
  final String? text;
  /// [🇬🇧] Nested child [Block] list rendered inside this element.
  ///
  /// [🇹🇷] Bu öğenin içinde çizilen alt [Block] öğeleri listesidir.
  ///
  /// [🇮🇳] इस एलिमेंट के अंदर रेंडर होने वाले नेस्टेड चाइल्ड [Block] की सूची है।
  final List<Block>? contents;
  /// [🇬🇧] CSS class string assigned to the HTML `class` attribute.
  ///
  /// [🇹🇷] HTML `class` niteliğine atanan CSS sınıf metnidir.
  ///
  /// [🇮🇳] HTML `class` एट्रिब्यूट को दिया जाने वाला CSS क्लास नाम है।
  final String? className;
  /// [🇬🇧] Visual CSS styles, layout rules, and code highlighting applied to this block.
  ///
  /// [🇹🇷] Bu bloğa uygulanan görsel CSS stilleri, düzen kuralları ve kod renklendirme ayarlarıdır.
  ///
  /// [🇮🇳] इस ब्लॉक पर लागू होने वाले CSS स्टाइल, लेआउट नियम और कोड हाइलाइटिंग सेटिंग्स हैं।
  final Decoration? decoration;
  /// [🇬🇧] Tooltip text assigned to the HTML `title` attribute.
  ///
  /// [🇹🇷] HTML `title` niteliğine atanan ipucu metnidir.
  ///
  /// [🇮🇳] HTML `title` एट्रिब्यूट के लिए टूलटिप टेक्स्ट है।
  final String? title;
  /// [🇬🇧] WAI-ARIA semantic `role` attribute describing the element's purpose.
  ///
  /// [🇹🇷] Öğenin amacını tanımlayan WAI-ARIA `role` erişilebilirlik niteliğidir.
  ///
  /// [🇮🇳] एलिमेंट की भूमिका बताने वाला WAI-ARIA `role` एट्रिब्यूट है।
  final String? role;
  /// [🇬🇧] Keyboard focus order string assigned to the HTML `tabindex` attribute.
  ///
  /// [🇹🇷] HTML `tabindex` niteliğine atanan klavye odak sırası değeridir.
  ///
  /// [🇮🇳] HTML `tabindex` एट्रिब्यूट के लिए कीबोर्ड फ़ोकस क्रम मान है।
  final String? tabindex;
  /// [🇬🇧] Language tag (such as `"tr"` or `"en"`) assigned to the HTML `lang` attribute.
  ///
  /// [🇹🇷] HTML `lang` niteliğine atanan dil etiketidir (`"tr"` veya `"en"` gibi).
  ///
  /// [🇮🇳] HTML `lang` एट्रिब्यूट के लिए भाषा कोड (`"tr"` या `"en"` जैसा) है।
  final String? lang;
  /// [🇬🇧] Text directionality (`"ltr"`, `"rtl"`, or `"auto"`) assigned to `dir`.
  ///
  /// [🇹🇷] `dir` niteliğine atanan metin yönüdür (`"ltr"`, `"rtl"` veya `"auto"`).
  ///
  /// [🇮🇳] `dir` एट्रिब्यूट के लिए टेक्स्ट दिशा (`"ltr"`, `"rtl"` या `"auto"`) है।
  final String? dir;
  /// [🇬🇧] Value assigned to the `data-name` attribute for identifying elements.
  ///
  /// [🇹🇷] Öğeleri tanımlamak için `data-name` niteliğine atanan değerdir.
  ///
  /// [🇮🇳] एलिमेंट की पहचान करने के लिए `data-name` एट्रिब्यूट को दिया जाने वाला मान है।
  final String? dataName;
  /// [🇬🇧] Shorthand click event callback attached directly to this block.
  ///
  /// [🇹🇷] Doğrudan bu bloğa bağlanan kısa yol tıklama olayı geri çağrısıdır.
  ///
  /// [🇮🇳] सीधे इस ब्लॉक से जुड़ा शॉर्टहैंड क्लिक इवेंट कॉलबैक है।
  final EventCallback? onClick;
  String get id {
    final values = attributes?.toMap();
    if (values != null && values.containsKey('id')) {
      final value = values['id'];
      return value == null || value is bool ? '' : value.toString();
    }
    return _id;
  }

  Map<String, EventCallback> get events => {
    'click': ?onClick,
    ...?attributes?.events,
  };
  Block({
    this._id = '',
    this.attributes,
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
  /// [🇬🇧] Renders this block and its children into an HTML string.
  ///
  /// [🇹🇷] Bu bloğu ve alt öğelerini HTML metnine dönüştürür.
  ///
  /// [🇮🇳] इस ब्लॉक और इसके चाइल्ड तत्वों को HTML स्ट्रिंग में बदलता है।
  ///
  /// Example:
  /// ```dart
  /// final html = Block.p("Hello").toHTML();
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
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
      ...?attributes?.toMap(),
      'id': htmlId,
      'data-tutisella-id': path,
    };
    final explicitStyle = attributeValues.remove('style');
    final effectiveDecoration =
        decoration ??
        (attributes?.raw.containsKey('style') == true
            ? null
            : attributes?.style?.decoration);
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
          (decoration != null || attributes?.raw.containsKey('style') == true))
        explicitStyle,
      if (style.isNotEmpty) style,
    ];
    if (styleParts.isNotEmpty) {
      attributeValues['style'] = styleParts
          .map((value) => value.trim().endsWith(';') ? value : '$value;')
          .join(' ');
    }
    final attrs = Attributes.render(attributeValues);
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

  /// [🇬🇧] Returns a copy of this block with the specified fields replaced.
  ///
  /// [🇹🇷] Belirtilen alanları güncellenmiş yeni bir [Block] kopyası döndürür.
  ///
  /// [🇮🇳] दिए गए फ़ील्ड बदलकर इस ब्लॉक की एक नई प्रति लौटाता है।
  ///
  /// Example:
  /// ```dart
  /// final updated = block.copyWith(text: "New text");
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  Block copyWith({
    String? tag,
    String? id,
    Attributes? attributes,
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
      attributes: attributes ?? this.attributes,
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

  /// [🇬🇧] Parses GitHub-flavored Markdown into a tree of styled Tutisella [Block] elements.
  ///
  /// [🇹🇷] GitHub biçimli Markdown metnini Tutisella [Block] öğeleri ağacına dönüştürür.
  ///
  /// [🇮🇳] GitHub-फ्लेवर्ड Markdown टेक्स्ट को Tutisella [Block] तत्वों में पार्स करता है।
  ///
  /// Example:
  /// ```dart
  /// Block.markdown("# Title\n\nParagraph text.")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static Block markdown(
    String text, {
    Decoration? decoration,
    Attributes? attributes,
  }) {
    final document = md.Document(
      extensionSet: md.ExtensionSet.gitHubFlavored,
      encodeHtml: false,
    );
    final nodes = document.parseLines(const LineSplitter().convert(text));
    return Block(
      tag: "div",
      decoration: decoration,
      attributes: attributes,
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
      attributes: Attributes(raw: attributes),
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
      "attributes": attributes?.toMap(),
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

  /// [🇬🇧] Creates an `<h1>` heading block (`Text.h1`).
  ///
  /// [🇹🇷] `<h1>` başlık bloğu oluşturur (`Text.h1`).
  ///
  /// [🇮🇳] `<h1>` शीर्षक ब्लॉक बनाता है (`Text.h1`)।
  ///
  /// Example:
  /// ```dart
  /// .h1("Main Title")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const h1 = Text.h1;
  /// [🇬🇧] Creates an `<h2>` heading block (`Text.h2`).
  ///
  /// [🇹🇷] `<h2>` alt başlık bloğu oluşturur (`Text.h2`).
  ///
  /// [🇮🇳] `<h2>` उप-शीर्षक ब्लॉक बनाता है (`Text.h2`)।
  ///
  /// Example:
  /// ```dart
  /// .h2("Section Title")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const h2 = Text.h2;
  /// [🇬🇧] Creates an `<h3>` heading block (`Text.h3`).
  ///
  /// [🇹🇷] `<h3>` başlık bloğu oluşturur (`Text.h3`).
  ///
  /// [🇮🇳] `<h3>` शीर्षक ब्लॉक बनाता है (`Text.h3`)।
  ///
  /// Example:
  /// ```dart
  /// .h3("Subsection")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const h3 = Text.h3;
  /// [🇬🇧] Creates an `<h4>` heading block (`Text.h4`).
  ///
  /// [🇹🇷] `<h4>` başlık bloğu oluşturur (`Text.h4`).
  ///
  /// [🇮🇳] `<h4>` शीर्षक ब्लॉक बनाता है (`Text.h4`)।
  ///
  /// Example:
  /// ```dart
  /// .h4("Heading 4")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const h4 = Text.h4;
  /// [🇬🇧] Creates an `<h5>` heading block (`Text.h5`).
  ///
  /// [🇹🇷] `<h5>` başlık bloğu oluşturur (`Text.h5`).
  ///
  /// [🇮🇳] `<h5>` शीर्षक ब्लॉक बनाता है (`Text.h5`)।
  ///
  /// Example:
  /// ```dart
  /// .h5("Heading 5")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const h5 = Text.h5;
  /// [🇬🇧] Creates an `<h6>` heading block (`Text.h6`).
  ///
  /// [🇹🇷] `<h6>` başlık bloğu oluşturur (`Text.h6`).
  ///
  /// [🇮🇳] `<h6>` शीर्षक ब्लॉक बनाता है (`Text.h6`)।
  ///
  /// Example:
  /// ```dart
  /// .h6("Heading 6")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const h6 = Text.h6;
  /// [🇬🇧] Creates a `<p>` paragraph text block (`Text.p`).
  ///
  /// [🇹🇷] `<p>` paragraf metin bloğu oluşturur (`Text.p`).
  ///
  /// [🇮🇳] `<p>` पैराग्राफ टेक्स्ट ब्लॉक बनाता है (`Text.p`)।
  ///
  /// Example:
  /// ```dart
  /// .p("Hello world")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const p = Text.p;
  /// [🇬🇧] Creates an inline `<span>` text block (`Text.span`).
  ///
  /// [🇹🇷] Satır içi `<span>` metin bloğu oluşturur (`Text.span`).
  ///
  /// [🇮🇳] इनलाइन `<span>` टेक्स्ट ब्लॉक बनाता है (`Text.span`)।
  ///
  /// Example:
  /// ```dart
  /// .span("Inline text")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const span = Text.span;
  /// [🇬🇧] Creates a bold `<b>` text block (`Text.b`).
  ///
  /// [🇹🇷] Kalın `<b>` metin bloğu oluşturur (`Text.b`).
  ///
  /// [🇮🇳] बोल्ड `<b>` टेक्स्ट ब्लॉक बनाता है (`Text.b`)।
  ///
  /// Example:
  /// ```dart
  /// .b("Bold")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const b = Text.b;
  /// [🇬🇧] Creates a strong emphasis `<strong>` text block (`Text.strong`).
  ///
  /// [🇹🇷] Güçlü vurgulu `<strong>` metin bloğu oluşturur (`Text.strong`).
  ///
  /// [🇮🇳] प्रबल जोर देने वाला `<strong>` टेक्स्ट ब्लॉक बनाता है (`Text.strong`)।
  ///
  /// Example:
  /// ```dart
  /// .strong("Important")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const strong = Text.strong;
  /// [🇬🇧] Creates an italic `<i>` text block (`Text.i`).
  ///
  /// [🇹🇷] Eğik `<i>` metin bloğu oluşturur (`Text.i`).
  ///
  /// [🇮🇳] इटैलिक `<i>` टेक्स्ट ब्लॉक बनाता है (`Text.i`)।
  ///
  /// Example:
  /// ```dart
  /// .i("Italic")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const i = Text.i;
  /// [🇬🇧] Creates an emphasized `<em>` text block (`Text.em`).
  ///
  /// [🇹🇷] Vurgulu `<em>` metin bloğu oluşturur (`Text.em`).
  ///
  /// [🇮🇳] जोर देने वाला `<em>` टेक्स्ट ब्लॉक बनाता है (`Text.em`)।
  ///
  /// Example:
  /// ```dart
  /// .em("Emphasis")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const em = Text.em;
  /// [🇬🇧] Creates an underlined `<u>` text block (`Text.u`).
  ///
  /// [🇹🇷] Altı çizili `<u>` metin bloğu oluşturur (`Text.u`).
  ///
  /// [🇮🇳] रेखांकित `<u>` टेक्स्ट ब्लॉक बनाता है (`Text.u`)।
  ///
  /// Example:
  /// ```dart
  /// .u("Underlined")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const u = Text.u;
  /// [🇬🇧] Creates a strikethrough `<s>` text block (`Text.s`).
  ///
  /// [🇹🇷] Üstü çizili `<s>` metin bloğu oluşturur (`Text.s`).
  ///
  /// [🇮🇳] स्ट्राइकथ्रू `<s>` टेक्स्ट ब्लॉक बनाता है (`Text.s`)।
  ///
  /// Example:
  /// ```dart
  /// .s("Old price")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const s = Text.s;
  /// [🇬🇧] Creates a `<small>` fine-print text block (`Text.small`).
  ///
  /// [🇹🇷] Küçük `<small>` metin bloğu oluşturur (`Text.small`).
  ///
  /// [🇮🇳] छोटा `<small>` टेक्स्ट ब्लॉक बनाता है (`Text.small`)।
  ///
  /// Example:
  /// ```dart
  /// .small("Footnote")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const small = Text.small;
  /// [🇬🇧] Creates a highlighted `<mark>` text block (`Text.mark`).
  ///
  /// [🇹🇷] Vurgulanmış `<mark>` metin bloğu oluşturur (`Text.mark`).
  ///
  /// [🇮🇳] हाइलाइट किया हुआ `<mark>` टेक्स्ट ब्लॉक बनाता है (`Text.mark`)।
  ///
  /// Example:
  /// ```dart
  /// .mark("Highlighted")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const mark = Text.mark;
  /// [🇬🇧] Creates a deleted `<del>` text block (`Text.del`).
  ///
  /// [🇹🇷] Silinmiş metin `<del>` bloğu oluşturur (`Text.del`).
  ///
  /// [🇮🇳] हटाया गया टेक्स्ट `<del>` ब्लॉक बनाता है (`Text.del`)।
  ///
  /// Example:
  /// ```dart
  /// .del("Removed")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const del = Text.del;
  /// [🇬🇧] Creates an inserted `<ins>` text block (`Text.ins`).
  ///
  /// [🇹🇷] Eklenmiş metin `<ins>` bloğu oluşturur (`Text.ins`).
  ///
  /// [🇮🇳] जोड़ा गया टेक्स्ट `<ins>` ब्लॉक बनाता है (`Text.ins`)।
  ///
  /// Example:
  /// ```dart
  /// .ins("Added")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const ins = Text.ins;
  /// [🇬🇧] Creates a subscript `<sub>` text block (`Text.sub`).
  ///
  /// [🇹🇷] Alt simge `<sub>` metin bloğu oluşturur (`Text.sub`).
  ///
  /// [🇮🇳] सबस्क्रिप्ट `<sub>` टेक्स्ट ब्लॉक बनाता है (`Text.sub`)।
  ///
  /// Example:
  /// ```dart
  /// .sub("2")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const sub = Text.sub;
  /// [🇬🇧] Creates a superscript `<sup>` text block (`Text.sup`).
  ///
  /// [🇹🇷] Üst simge `<sup>` metin bloğu oluşturur (`Text.sup`).
  ///
  /// [🇮🇳] सुपरस्क्रिप्ट `<sup>` टेक्स्ट ब्लॉक बनाता है (`Text.sup`)।
  ///
  /// Example:
  /// ```dart
  /// .sup("2")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const sup = Text.sup;
  /// [🇬🇧] Creates an inline `<code>` block (`Text.code`).
  ///
  /// [🇹🇷] Satır içi `<code>` kod bloğu oluşturur (`Text.code`).
  ///
  /// [🇮🇳] इनलाइन `<code>` कोड ब्लॉक बनाता है (`Text.code`)।
  ///
  /// Example:
  /// ```dart
  /// .code("dart run")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const code = Text.code;
  /// [🇬🇧] Creates a preformatted `<pre>` text block (`Text.pre`).
  ///
  /// [🇹🇷] Ön biçimli `<pre>` metin bloğu oluşturur (`Text.pre`).
  ///
  /// [🇮🇳] पूर्व-फ़ॉर्मेट किया गया `<pre>` ब्लॉक बनाता है (`Text.pre`)।
  ///
  /// Example:
  /// ```dart
  /// .pre("Line 1\nLine 2")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const pre = Text.pre;
  /// [🇬🇧] Creates a `<blockquote>` quote block (`Text.blockquote`).
  ///
  /// [🇹🇷] `<blockquote>` alıntı bloğu oluşturur (`Text.blockquote`).
  ///
  /// [🇮🇳] `<blockquote>` उद्धरण ब्लॉक बनाता है (`Text.blockquote`)।
  ///
  /// Example:
  /// ```dart
  /// .blockquote("Quoted text")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const blockquote = Text.blockquote;
  /// [🇬🇧] Creates an inline `<q>` quotation block (`Text.q`).
  ///
  /// [🇹🇷] Satır içi `<q>` alıntı bloğu oluşturur (`Text.q`).
  ///
  /// [🇮🇳] इनलाइन `<q>` उद्धरण ब्लॉक बनाता है (`Text.q`)।
  ///
  /// Example:
  /// ```dart
  /// .q("Short quote")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const q = Text.q;
  /// [🇬🇧] Creates a `<cite>` citation block (`Text.cite`).
  ///
  /// [🇹🇷] `<cite>` kaynakça bloğu oluşturur (`Text.cite`).
  ///
  /// [🇮🇳] `<cite>` संदर्भ ब्लॉक बनाता है (`Text.cite`)।
  ///
  /// Example:
  /// ```dart
  /// .cite("Tutisella Docs")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const cite = Text.cite;
  /// [🇬🇧] Creates an `<abbr>` abbreviation block (`Text.abbr`).
  ///
  /// [🇹🇷] `<abbr>` kısaltma bloğu oluşturur (`Text.abbr`).
  ///
  /// [🇮🇳] `<abbr>` संक्षिप्त रूप ब्लॉक बनाता है (`Text.abbr`)।
  ///
  /// Example:
  /// ```dart
  /// .abbr("HTML")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const abbr = Text.abbr;
  /// [🇬🇧] Creates a `<kbd>` keyboard input block (`Text.kbd`).
  ///
  /// [🇹🇷] `<kbd>` klavye tuşu bloğu oluşturur (`Text.kbd`).
  ///
  /// [🇮🇳] `<kbd>` कीबोर्ड इनपुट ब्लॉक बनाता है (`Text.kbd`)।
  ///
  /// Example:
  /// ```dart
  /// .kbd("Ctrl+C")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const kbd = Text.kbd;
  /// [🇬🇧] Creates a `<samp>` sample output block (`Text.samp`).
  ///
  /// [🇹🇷] `<samp>` örnek çıktı bloğu oluşturur (`Text.samp`).
  ///
  /// [🇮🇳] `<samp>` नमूना आउटपुट ब्लॉक बनाता है (`Text.samp`)।
  ///
  /// Example:
  /// ```dart
  /// .samp("OK")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const samp = Text.samp;
  /// [🇬🇧] Creates a `<var>` variable text block (`Text.variable`).
  ///
  /// [🇹🇷] `<var>` değişken metin bloğu oluşturur (`Text.variable`).
  ///
  /// [🇮🇳] `<var>` वेरिएबल टेक्स्ट ब्लॉक बनाता है (`Text.variable`)।
  ///
  /// Example:
  /// ```dart
  /// .variable("x")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const variable = Text.variable;
  /// [🇬🇧] Creates a `<dfn>` definition term block (`Text.dfn`).
  ///
  /// [🇹🇷] `<dfn>` tanım terimi bloğu oluşturur (`Text.dfn`).
  ///
  /// [🇮🇳] `<dfn>` परिभाषा शब्द ब्लॉक बनाता है (`Text.dfn`)।
  ///
  /// Example:
  /// ```dart
  /// .dfn("Block")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const dfn = Text.dfn;
  /// [🇬🇧] Creates a `<time>` date/time block (`Text.time`).
  ///
  /// [🇹🇷] `<time>` tarih/saat bloğu oluşturur (`Text.time`).
  ///
  /// [🇮🇳] `<time>` दिनांक/समय ब्लॉक बनाता है (`Text.time`)।
  ///
  /// Example:
  /// ```dart
  /// .time("2026-12-19")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const time = Text.time;
  /// [🇬🇧] Creates an `<address>` contact block (`Text.address`).
  ///
  /// [🇹🇷] `<address>` iletişim bilgisi bloğu oluşturur (`Text.address`).
  ///
  /// [🇮🇳] `<address>` संपर्क जानकारी ब्लॉक बनाता है (`Text.address`)।
  ///
  /// Example:
  /// ```dart
  /// .address("contact@welverus.com")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const address = Text.address;
  /// [🇬🇧] Creates a `<label>` text block (`Text.label`).
  ///
  /// [🇹🇷] `<label>` etiket bloğu oluşturur (`Text.label`).
  ///
  /// [🇮🇳] `<label>` लेबल ब्लॉक बनाता है (`Text.label`)।
  ///
  /// Example:
  /// ```dart
  /// .label("Username")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const label = Text.label;
  /// [🇬🇧] Creates a plain `<a>` text block (`Text.a`).
  ///
  /// [🇹🇷] Düz `<a>` bağlantı metni bloğu oluşturur (`Text.a`).
  ///
  /// [🇮🇳] सादा `<a>` टेक्स्ट ब्लॉक बनाता है (`Text.a`)।
  ///
  /// Example:
  /// ```dart
  /// .a("Read more")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const a = Text.a;
  /// [🇬🇧] Inserts a `<br>` line break (`Text.br`).
  ///
  /// [🇹🇷] `<br>` satır sonu ekler (`Text.br`).
  ///
  /// [🇮🇳] `<br>` लाइन ब्रेक जोड़ता है (`Text.br`)।
  ///
  /// Example:
  /// ```dart
  /// .br()
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const br = Text.br;
  /// [🇬🇧] Inserts a `<wbr>` word break opportunity (`Text.wbr`).
  ///
  /// [🇹🇷] `<wbr>` sözcük kırılma noktası ekler (`Text.wbr`).
  ///
  /// [🇮🇳] `<wbr>` शब्द विभाजन बिंदु जोड़ता है (`Text.wbr`)।
  ///
  /// Example:
  /// ```dart
  /// .wbr()
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const wbr = Text.wbr;
  /// [🇬🇧] Combines multiple inline text blocks inside a `<span>` (`Text.rich`).
  ///
  /// [🇹🇷] Birden çok satır içi metin bloğunu bir `<span>` içinde birleştirir (`Text.rich`).
  ///
  /// [🇮🇳] कई इनलाइन टेक्स्ट ब्लॉक को एक `<span>` में जोड़ता है (`Text.rich`)।
  ///
  /// Example:
  /// ```dart
  /// .rich(contents: [.span("Hello "), .strong("World")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const rich = Text.rich;
  /// [🇬🇧] Arranges child blocks horizontally in a flex row (`Layout.row`).
  ///
  /// [🇹🇷] Alt blokları yatay bir esnek satırda dizer (`Layout.row`).
  ///
  /// [🇮🇳] चाइल्ड ब्लॉक को क्षैतिज फ्लेक्स पंक्ति में व्यवस्थित करता है (`Layout.row`)।
  ///
  /// Example:
  /// ```dart
  /// .row(gap: .px(12), contents: [.p("A"), .p("B")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const row = Layout.row;
  /// [🇬🇧] Arranges child blocks vertically in a flex column (`Layout.column`).
  ///
  /// [🇹🇷] Alt blokları dikey bir esnek sütunda dizer (`Layout.column`).
  ///
  /// [🇮🇳] चाइल्ड ब्लॉक को ऊर्ध्वाधर फ्लेक्स कॉलम में व्यवस्थित करता है (`Layout.column`)।
  ///
  /// Example:
  /// ```dart
  /// .column(gap: .px(8), contents: [.h1("Title"), .p("Body")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const column = Layout.column;
  /// [🇬🇧] Overlays child blocks on top of each other in a grid stack (`Layout.stack`).
  ///
  /// [🇹🇷] Alt blokları üst üste bindiren bir yığın düzeni oluşturur (`Layout.stack`).
  ///
  /// [🇮🇳] चाइल्ड ब्लॉक को एक के ऊपर एक स्टैक लेआउट में रखता है (`Layout.stack`)।
  ///
  /// Example:
  /// ```dart
  /// .stack(contents: [.image("/bg.png"), .p("Overlay")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const stack = Layout.stack;
  /// [🇬🇧] Positions a child block using absolute coordinates inside a stack (`Layout.positioned`).
  ///
  /// [🇹🇷] Bir yığın içinde alt bloğu mutlak koordinatlarla konumlandırır (`Layout.positioned`).
  ///
  /// [🇮🇳] स्टैक के भीतर चाइल्ड ब्लॉक को पूर्ण निर्देशांक से रखता है (`Layout.positioned`)।
  ///
  /// Example:
  /// ```dart
  /// .positioned(top: 12, right: 12, content: .p("Badge"))
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const positioned = Layout.positioned;
  /// [🇬🇧] Wraps child blocks across multiple lines when space runs out (`Layout.wrap`).
  ///
  /// [🇹🇷] Alan dolduğunda alt blokları sonraki satıra sarar (`Layout.wrap`).
  ///
  /// [🇮🇳] जगह भरने पर चाइल्ड ब्लॉक को अगली पंक्ति में लपेटता है (`Layout.wrap`)।
  ///
  /// Example:
  /// ```dart
  /// .wrap(gap: .px(8), contents: [.p("Tag 1"), .p("Tag 2")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const wrap = Layout.wrap;
  /// [🇬🇧] Arranges child blocks into equal-width CSS grid columns (`Layout.grid`).
  ///
  /// [🇹🇷] Alt blokları eşit genişlikli CSS ızgara sütunlarına yerleştirir (`Layout.grid`).
  ///
  /// [🇮🇳] चाइल्ड ब्लॉक को समान चौड़ाई वाले CSS ग्रिड कॉलम में रखता है (`Layout.grid`)।
  ///
  /// Example:
  /// ```dart
  /// .grid(columns: 3, gap: .px(12), contents: [.p("1"), .p("2"), .p("3")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const grid = Layout.grid;
  /// [🇬🇧] Centers a single child block horizontally and vertically (`Layout.center`).
  ///
  /// [🇹🇷] Tek bir alt bloğu yatay ve dikey olarak ortalar (`Layout.center`).
  ///
  /// [🇮🇳] एक चाइल्ड ब्लॉक को क्षैतिज और लंबवत केंद्र में रखता है (`Layout.center`)।
  ///
  /// Example:
  /// ```dart
  /// .center(content: .p("Centered"))
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const center = Layout.center;
  /// [🇬🇧] Expands to fill remaining flexible space inside a row or column (`Layout.spacer`).
  ///
  /// [🇹🇷] Satır veya sütun içindeki kalan esnek boşluğu doldurur (`Layout.spacer`).
  ///
  /// [🇮🇳] पंक्ति या कॉलम के भीतर शेष स्थान भरता है (`Layout.spacer`)।
  ///
  /// Example:
  /// ```dart
  /// .row(contents: [.p("Left"), .spacer(), .p("Right")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const spacer = Layout.spacer;
  /// [🇬🇧] Creates a fixed-size box container or spacing gap (`Layout.sizedBox`).
  ///
  /// [🇹🇷] Sabit boyutlu bir kutu veya boşluk bloğu oluşturur (`Layout.sizedBox`).
  ///
  /// [🇮🇳] निश्चित आकार का बॉक्स या स्पेसिंग ब्लॉक बनाता है (`Layout.sizedBox`)।
  ///
  /// Example:
  /// ```dart
  /// .sizedBox(height: 24)
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const sizedBox = Layout.sizedBox;
  /// [🇬🇧] Creates a customizable HTML `<button>` block (`Button.create`).
  ///
  /// [🇹🇷] Özelleştirilebilir HTML `<button>` bloğu oluşturur (`Button.create`).
  ///
  /// [🇮🇳] कस्टमाइज़ करने योग्य HTML `<button>` ब्लॉक बनाता है (`Button.create`)।
  ///
  /// Example:
  /// ```dart
  /// .button(text: "Click me", onClick: (d) {})
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const button = Button.create;
  /// [🇬🇧] Creates a standard text `<button>` block (`Button.normal`).
  ///
  /// [🇹🇷] Standart metinli `<button>` bloğu oluşturur (`Button.normal`).
  ///
  /// [🇮🇳] मानक टेक्स्ट वाला `<button>` ब्लॉक बनाता है (`Button.normal`)।
  ///
  /// Example:
  /// ```dart
  /// .normal("Continue", onClick: (d) {})
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const normal = Button.normal;
  /// [🇬🇧] Creates a form submit `<button type="submit">` block (`Button.submit`).
  ///
  /// [🇹🇷] Form gönderen `<button type="submit">` bloğu oluşturur (`Button.submit`).
  ///
  /// [🇮🇳] फ़ॉर्म सबमिट करने वाला `<button type="submit">` ब्लॉक बनाता है (`Button.submit`)।
  ///
  /// Example:
  /// ```dart
  /// .submit("Save")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const submit = Button.submit;
  /// [🇬🇧] Creates a form reset `<button type="reset">` block (`Button.reset`).
  ///
  /// [🇹🇷] Formu sıfırlayan `<button type="reset">` bloğu oluşturur (`Button.reset`).
  ///
  /// [🇮🇳] फ़ॉर्म रीसेट करने वाला `<button type="reset">` ब्लॉक बनाता है (`Button.reset`)।
  ///
  /// Example:
  /// ```dart
  /// .reset("Clear")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const reset = Button.reset;
  /// [🇬🇧] Renders a Phosphor SVG icon from [Icons] (`Media.icon`).
  ///
  /// [🇹🇷] [Icons] içinden bir Phosphor SVG simgesi çizer (`Media.icon`).
  ///
  /// [🇮🇳] [Icons] से एक Phosphor SVG आइकन रेंडर करता है (`Media.icon`)।
  ///
  /// Example:
  /// ```dart
  /// .icon(Icons.house, size: 24)
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const icon = Media.icon;
  /// [🇬🇧] Creates an `<img>` image block (`Media.image`).
  ///
  /// [🇹🇷] `<img>` görsel bloğu oluşturur (`Media.image`).
  ///
  /// [🇮🇳] `<img>` छवि ब्लॉक बनाता है (`Media.image`)।
  ///
  /// Example:
  /// ```dart
  /// .image("/assets/logo.svg", alt: "Logo")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const image = Media.image;
  /// [🇬🇧] Creates an HTML `<video>` player block (`Media.video`).
  ///
  /// [🇹🇷] HTML `<video>` oynatıcı bloğu oluşturur (`Media.video`).
  ///
  /// [🇮🇳] HTML `<video>` प्लेयर ब्लॉक बनाता है (`Media.video`)।
  ///
  /// Example:
  /// ```dart
  /// .video(src: "/assets/clip.mp4")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const video = Media.video;
  /// [🇬🇧] Creates an HTML `<audio>` player block (`Media.audio`).
  ///
  /// [🇹🇷] HTML `<audio>` ses oynatıcı bloğu oluşturur (`Media.audio`).
  ///
  /// [🇮🇳] HTML `<audio>` ऑडियो प्लेयर ब्लॉक बनाता है (`Media.audio`)।
  ///
  /// Example:
  /// ```dart
  /// .audio(src: "/assets/sound.mp3")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const audio = Media.audio;
  /// [🇬🇧] Creates a `<source>` media source block (`Media.source`).
  ///
  /// [🇹🇷] `<source>` medya kaynağı bloğu oluşturur (`Media.source`).
  ///
  /// [🇮🇳] `<source>` मीडिया स्रोत ब्लॉक बनाता है (`Media.source`)।
  ///
  /// Example:
  /// ```dart
  /// .source("/assets/clip.webm", type: "video/webm")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const source = Media.source;
  /// [🇬🇧] Creates a `<track>` caption or subtitle block (`Media.track`).
  ///
  /// [🇹🇷] `<track>` altyazı bloğu oluşturur (`Media.track`).
  ///
  /// [🇮🇳] `<track>` उपशीर्षक ब्लॉक बनाता है (`Media.track`)।
  ///
  /// Example:
  /// ```dart
  /// .track("/assets/en.vtt", lang: "en")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const track = Media.track;
  /// [🇬🇧] Creates a `<picture>` responsive image container (`Media.picture`).
  ///
  /// [🇹🇷] `<picture>` duyarlı görsel kapsayıcısı oluşturur (`Media.picture`).
  ///
  /// [🇮🇳] `<picture>` उत्तरदायी छवि कंटेनर बनाता है (`Media.picture`)।
  ///
  /// Example:
  /// ```dart
  /// .picture(contents: [.image("/assets/hero.png")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const picture = Media.picture;
  /// [🇬🇧] Creates an `<iframe>` embedded frame block (`Media.iframe`).
  ///
  /// [🇹🇷] `<iframe>` gömülü çerçeve bloğu oluşturur (`Media.iframe`).
  ///
  /// [🇮🇳] `<iframe>` एम्बेडेड फ़्रेम ब्लॉक बनाता है (`Media.iframe`)।
  ///
  /// Example:
  /// ```dart
  /// .iframe("https://example.com", title: "Preview")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const iframe = Media.iframe;
  /// [🇬🇧] Creates a `<canvas>` drawing block (`Media.canvas`).
  ///
  /// [🇹🇷] `<canvas>` çizim alanı bloğu oluşturur (`Media.canvas`).
  ///
  /// [🇮🇳] `<canvas>` ड्राइंग क्षेत्र ब्लॉक बनाता है (`Media.canvas`)।
  ///
  /// Example:
  /// ```dart
  /// .canvas(id: "chart", width: 400, height: 200)
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const canvas = Media.canvas;
  /// [🇬🇧] Creates an inline `<svg>` vector container (`Media.svg`).
  ///
  /// [🇹🇷] Satır içi `<svg>` vektör kapsayıcısı oluşturur (`Media.svg`).
  ///
  /// [🇮🇳] इनलाइन `<svg>` वेक्टर कंटेनर बनाता है (`Media.svg`)।
  ///
  /// Example:
  /// ```dart
  /// .svg(viewBox: "0 0 24 24", contents: [.svgPath("M0 0h24v24H0z")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const svg = Media.svg;
  /// [🇬🇧] Creates an SVG `<path>` vector block (`Media.svgPath`).
  ///
  /// [🇹🇷] SVG `<path>` vektör yolu bloğu oluşturur (`Media.svgPath`).
  ///
  /// [🇮🇳] SVG `<path>` वेक्टर पथ ब्लॉक बनाता है (`Media.svgPath`)।
  ///
  /// Example:
  /// ```dart
  /// .svgPath("M4 4h16v16H4z", fill: "#ffffff")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const svgPath = Media.svgPath;
  /// [🇬🇧] Creates a generic HTML `<input>` block of the given type (`Input.create`).
  ///
  /// [🇹🇷] Belirtilen türde genel HTML `<input>` bloğu oluşturur (`Input.create`).
  ///
  /// [🇮🇳] दिए गए प्रकार का सामान्य HTML `<input>` ब्लॉक बनाता है (`Input.create`)।
  ///
  /// Example:
  /// ```dart
  /// .input("search", placeholder: "Search...")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const input = Input.create;
  /// [🇬🇧] Creates a single-line text `<input type="text">` block (`Input.text`).
  ///
  /// [🇹🇷] Tek satırlı metin `<input type="text">` bloğu oluşturur (`Input.text`).
  ///
  /// [🇮🇳] एकल-पंक्ति टेक्स्ट `<input type="text">` ब्लॉक बनाता है (`Input.text`)।
  ///
  /// Example:
  /// ```dart
  /// .inputText(placeholder: "Your name")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const inputText = Input.text;
  /// [🇬🇧] Creates a masked `<input type="password">` block (`Input.password`).
  ///
  /// [🇹🇷] Maskelenmiş parola `<input type="password">` bloğu oluşturur (`Input.password`).
  ///
  /// [🇮🇳] पासवर्ड `<input type="password">` ब्लॉक बनाता है (`Input.password`)।
  ///
  /// Example:
  /// ```dart
  /// .password(placeholder: "Password")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const password = Input.password;
  /// [🇬🇧] Creates an `<input type="email">` field (`Input.email`).
  ///
  /// [🇹🇷] E-posta `<input type="email">` alanı oluşturur (`Input.email`).
  ///
  /// [🇮🇳] ईमेल `<input type="email">` फ़ील्ड बनाता है (`Input.email`)।
  ///
  /// Example:
  /// ```dart
  /// .email(placeholder: "name@example.com")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const email = Input.email;
  /// [🇬🇧] Creates a numeric `<input type="number">` field (`Input.number`).
  ///
  /// [🇹🇷] Sayısal `<input type="number">` alanı oluşturur (`Input.number`).
  ///
  /// [🇮🇳] संख्यात्मक `<input type="number">` फ़ील्ड बनाता है (`Input.number`)।
  ///
  /// Example:
  /// ```dart
  /// .number(min: 1, max: 100)
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const number = Input.number;
  /// [🇬🇧] Creates a `<input type="checkbox">` toggle block (`Input.checkbox`).
  ///
  /// [🇹🇷] Onay kutusu `<input type="checkbox">` bloğu oluşturur (`Input.checkbox`).
  ///
  /// [🇮🇳] चेकबॉक्स `<input type="checkbox">` ब्लॉक बनाता है (`Input.checkbox`)।
  ///
  /// Example:
  /// ```dart
  /// .checkbox(checked: true)
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const checkbox = Input.checkbox;
  /// [🇬🇧] Creates a `<input type="radio">` option block (`Input.radio`).
  ///
  /// [🇹🇷] Seçenek düğmesi `<input type="radio">` bloğu oluşturur (`Input.radio`).
  ///
  /// [🇮🇳] रेडियो विकल्प `<input type="radio">` ब्लॉक बनाता है (`Input.radio`)।
  ///
  /// Example:
  /// ```dart
  /// .radio(name: "plan", value: "pro")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const radio = Input.radio;
  /// [🇬🇧] Creates a slider `<input type="range">` block (`Input.range`).
  ///
  /// [🇹🇷] Kaydırıcı `<input type="range">` bloğu oluşturur (`Input.range`).
  ///
  /// [🇮🇳] स्लाइडर `<input type="range">` ब्लॉक बनाता है (`Input.range`)।
  ///
  /// Example:
  /// ```dart
  /// .range(min: 0, max: 100, value: 50)
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const range = Input.range;
  /// [🇬🇧] Creates a file upload `<input type="file">` block (`Input.file`).
  ///
  /// [🇹🇷] Dosya seçim `<input type="file">` bloğu oluşturur (`Input.file`).
  ///
  /// [🇮🇳] फ़ाइल अपलोड `<input type="file">` ब्लॉक बनाता है (`Input.file`)।
  ///
  /// Example:
  /// ```dart
  /// .file(accept: ".png,.jpg")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const file = Input.file;
  /// [🇬🇧] Creates a `<input type="date">` picker field (`Input.date`).
  ///
  /// [🇹🇷] Tarih `<input type="date">` alanı oluşturur (`Input.date`).
  ///
  /// [🇮🇳] दिनांक `<input type="date">` फ़ील्ड बनाता है (`Input.date`)।
  ///
  /// Example:
  /// ```dart
  /// .date(name: "birthday")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const date = Input.date;
  /// [🇬🇧] Creates a `<input type="color">` picker field (`Input.color`).
  ///
  /// [🇹🇷] Renk `<input type="color">` alanı oluşturur (`Input.color`).
  ///
  /// [🇮🇳] रंग `<input type="color">` फ़ील्ड बनाता है (`Input.color`)।
  ///
  /// Example:
  /// ```dart
  /// .color(value: "#00d2d3")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const color = Input.color;
  /// [🇬🇧] Creates a `<input type="hidden">` form field (`Input.hidden`).
  ///
  /// [🇹🇷] Gizli `<input type="hidden">` form alanı oluşturur (`Input.hidden`).
  ///
  /// [🇮🇳] छुपा हुआ `<input type="hidden">` फ़ॉर्म फ़ील्ड बनाता है (`Input.hidden`)।
  ///
  /// Example:
  /// ```dart
  /// .hidden(name: "token", value: "abc")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const hidden = Input.hidden;
  /// [🇬🇧] Creates a multi-line `<textarea>` input block (`Input.textarea`).
  ///
  /// [🇹🇷] Çok satırlı `<textarea>` metin alanı bloğu oluşturur (`Input.textarea`).
  ///
  /// [🇮🇳] बहु-पंक्ति `<textarea>` इनपुट ब्लॉक बनाता है (`Input.textarea`)।
  ///
  /// Example:
  /// ```dart
  /// .textarea(rows: 4, placeholder: "Write message")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const textarea = Input.textarea;
  /// [🇬🇧] Creates a `<select>` dropdown block (`Input.select`).
  ///
  /// [🇹🇷] Açılır liste `<select>` bloğu oluşturur (`Input.select`).
  ///
  /// [🇮🇳] ड्रॉपडाउन `<select>` ब्लॉक बनाता है (`Input.select`)।
  ///
  /// Example:
  /// ```dart
  /// .select(contents: [.option("English", value: "en")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const select = Input.select;
  /// [🇬🇧] Creates an `<option>` item inside a `<select>` (`Input.option`).
  ///
  /// [🇹🇷] `<select>` içinde bir `<option>` seçeneği oluşturur (`Input.option`).
  ///
  /// [🇮🇳] `<select>` के भीतर एक `<option>` आइटम बनाता है (`Input.option`)।
  ///
  /// Example:
  /// ```dart
  /// .option("Turkish", value: "tr")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const option = Input.option;
  /// [🇬🇧] Groups related options inside a `<select>` (`Input.optionGroup`).
  ///
  /// [🇹🇷] `<select>` içinde ilgili seçenekleri gruplar (`Input.optionGroup`).
  ///
  /// [🇮🇳] `<select>` के अंदर संबंधित विकल्पों का समूह बनाता है (`Input.optionGroup`)।
  ///
  /// Example:
  /// ```dart
  /// .optionGroup(label: "Asia", contents: [.option("Japan", value: "ja")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const optionGroup = Input.optionGroup;
  /// [🇬🇧] Creates an HTML `<form>` container (`Form.create`).
  ///
  /// [🇹🇷] HTML `<form>` kapsayıcısı oluşturur (`Form.create`).
  ///
  /// [🇮🇳] HTML `<form>` कंटेनर बनाता है (`Form.create`)।
  ///
  /// Example:
  /// ```dart
  /// .form(contents: [.inputText(name: "user"), .submit("Send")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const form = Form.create;
  /// [🇬🇧] Creates a `<fieldset>` group inside a form (`Form.fieldset`).
  ///
  /// [🇹🇷] Form içinde `<fieldset>` grubu oluşturur (`Form.fieldset`).
  ///
  /// [🇮🇳] फ़ॉर्म के अंदर `<fieldset>` समूह बनाता है (`Form.fieldset`)।
  ///
  /// Example:
  /// ```dart
  /// .fieldset(contents: [.legend("Profile"), .inputText(name: "name")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const fieldset = Form.fieldset;
  /// [🇬🇧] Creates a `<legend>` caption for a `<fieldset>` (`Form.legend`).
  ///
  /// [🇹🇷] `<fieldset>` için `<legend>` başlığı oluşturur (`Form.legend`).
  ///
  /// [🇮🇳] `<fieldset>` के लिए `<legend>` शीर्षक बनाता है (`Form.legend`)।
  ///
  /// Example:
  /// ```dart
  /// .legend("Account Info")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const legend = Form.legend;
  /// [🇬🇧] Creates a `<label>` linked to a form input (`Form.label`).
  ///
  /// [🇹🇷] Form girişine bağlı `<label>` bloğu oluşturur (`Form.label`).
  ///
  /// [🇮🇳] फ़ॉर्म इनपुट से जुड़ा `<label>` ब्लॉक बनाता है (`Form.label`)।
  ///
  /// Example:
  /// ```dart
  /// .formLabel("Email", forId: "email-input")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const formLabel = Form.label;
  /// [🇬🇧] Creates an `<output>` result element (`Form.output`).
  ///
  /// [🇹🇷] `<output>` sonuç öğesi oluşturur (`Form.output`).
  ///
  /// [🇮🇳] `<output>` परिणाम तत्व बनाता है (`Form.output`)।
  ///
  /// Example:
  /// ```dart
  /// .output(value: "42")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const output = Form.output;
  /// [🇬🇧] Creates a `<table>` block with rows and optional headers (`Table.create`).
  ///
  /// [🇹🇷] Satırlar ve isteğe bağlı başlıklarla `<table>` bloğu oluşturur (`Table.create`).
  ///
  /// [🇮🇳] पंक्तियों और वैकल्पिक हेडर के साथ `<table>` ब्लॉक बनाता है (`Table.create`)।
  ///
  /// Example:
  /// ```dart
  /// .table(rows: [.tableRow(contents: [.tableCell(text: "A")])])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const table = Table.create;
  /// [🇬🇧] Creates a `<thead>` table header section (`Table.head`).
  ///
  /// [🇹🇷] `<thead>` tablo başlık bölümü oluşturur (`Table.head`).
  ///
  /// [🇮🇳] `<thead>` टेबल हेडर अनुभाग बनाता है (`Table.head`)।
  ///
  /// Example:
  /// ```dart
  /// .tableHead(contents: [.tableRow(contents: [.tableHeader(text: "Name")])])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const tableHead = Table.head;
  /// [🇬🇧] Creates a `<tbody>` table body section (`Table.body`).
  ///
  /// [🇹🇷] `<tbody>` tablo gövde bölümü oluşturur (`Table.body`).
  ///
  /// [🇮🇳] `<tbody>` टेबल बॉडी अनुभाग बनाता है (`Table.body`)।
  ///
  /// Example:
  /// ```dart
  /// .tableBody(contents: [.tableRow(contents: [.tableCell(text: "Row")])])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const tableBody = Table.body;
  /// [🇬🇧] Creates a `<tfoot>` table footer section (`Table.foot`).
  ///
  /// [🇹🇷] `<tfoot>` tablo alt bölümü oluşturur (`Table.foot`).
  ///
  /// [🇮🇳] `<tfoot>` टेबल फ़ुटर अनुभाग बनाता है (`Table.foot`)।
  ///
  /// Example:
  /// ```dart
  /// .tableFoot(contents: [.tableRow(contents: [.tableCell(text: "Total")])])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const tableFoot = Table.foot;
  /// [🇬🇧] Creates a `<tr>` table row block (`Table.row`).
  ///
  /// [🇹🇷] `<tr>` tablo satırı bloğu oluşturur (`Table.row`).
  ///
  /// [🇮🇳] `<tr>` टेबल पंक्ति ब्लॉक बनाता है (`Table.row`)।
  ///
  /// Example:
  /// ```dart
  /// .tableRow(contents: [.tableCell(text: "Value")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const tableRow = Table.row;
  /// [🇬🇧] Creates a `<td>` table data cell block (`Table.cell`).
  ///
  /// [🇹🇷] `<td>` tablo veri hücresi bloğu oluşturur (`Table.cell`).
  ///
  /// [🇮🇳] `<td>` टेबल डेटा सेल ब्लॉक बनाता है (`Table.cell`)।
  ///
  /// Example:
  /// ```dart
  /// .tableCell(text: "Item")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const tableCell = Table.cell;
  /// [🇬🇧] Creates a `<th>` table header cell block (`Table.header`).
  ///
  /// [🇹🇷] `<th>` tablo başlık hücresi bloğu oluşturur (`Table.header`).
  ///
  /// [🇮🇳] `<th>` टेबल हेडर सेल ब्लॉक बनाता है (`Table.header`)।
  ///
  /// Example:
  /// ```dart
  /// .tableHeader(text: "Column")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const tableHeader = Table.header;
  /// [🇬🇧] Creates an `<a>` navigation link supporting Tutisella SPA routing (`Navigation.link`).
  ///
  /// [🇹🇷] Tutisella sayfa geçişlerini destekleyen `<a>` bağlantısı oluşturur (`Navigation.link`).
  ///
  /// [🇮🇳] Tutisella नेविगेशन का समर्थन करने वाला `<a>` लिंक बनाता है (`Navigation.link`)।
  ///
  /// Example:
  /// ```dart
  /// .link("/docs", text: "Documentation")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const link = Navigation.link;
  /// [🇬🇧] Creates a `<nav>` landmark container (`Navigation.nav`).
  ///
  /// [🇹🇷] `<nav>` gezinme bölgesi kapsayıcısı oluşturur (`Navigation.nav`).
  ///
  /// [🇮🇳] `<nav>` नेविगेशन कंटेनर बनाता है (`Navigation.nav`)।
  ///
  /// Example:
  /// ```dart
  /// .nav(contents: [.link("/", text: "Home")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const nav = Navigation.nav;
  /// [🇬🇧] Creates an `<a download>` file download link (`Navigation.download`).
  ///
  /// [🇹🇷] `<a download>` dosya indirme bağlantısı oluşturur (`Navigation.download`).
  ///
  /// [🇮🇳] `<a download>` फ़ाइल डाउनलोड लिंक बनाता है (`Navigation.download`)।
  ///
  /// Example:
  /// ```dart
  /// .download("/assets/guide.pdf", text: "Download PDF")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const download = Navigation.download;
  /// [🇬🇧] Creates an `<ol>` ordered list block (`ListView.ordered`).
  ///
  /// [🇹🇷] `<ol>` numaralı liste bloğu oluşturur (`ListView.ordered`).
  ///
  /// [🇮🇳] `<ol>` क्रमबद्ध सूची ब्लॉक बनाता है (`ListView.ordered`)।
  ///
  /// Example:
  /// ```dart
  /// .ordered(contents: [.item(text: "Step 1")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const ordered = ListView.ordered;
  /// [🇬🇧] Creates a `<ul>` unordered list block (`ListView.unordered`).
  ///
  /// [🇹🇷] `<ul>` madde işaretli liste bloğu oluşturur (`ListView.unordered`).
  ///
  /// [🇮🇳] `<ul>` बुलेटेड सूची ब्लॉक बनाता है (`ListView.unordered`)।
  ///
  /// Example:
  /// ```dart
  /// .unordered(contents: [.item(text: "Item")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const unordered = ListView.unordered;
  /// [🇬🇧] Creates an `<li>` list item block (`ListView.item`).
  ///
  /// [🇹🇷] `<li>` liste öğesi bloğu oluşturur (`ListView.item`).
  ///
  /// [🇮🇳] `<li>` सूची आइटम ब्लॉक बनाता है (`ListView.item`)।
  ///
  /// Example:
  /// ```dart
  /// .item(text: "Entry")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const item = ListView.item;
  /// [🇬🇧] Creates a `<dl>` description list block (`ListView.description`).
  ///
  /// [🇹🇷] `<dl>` tanım listesi bloğu oluşturur (`ListView.description`).
  ///
  /// [🇮🇳] `<dl>` विवरण सूची ब्लॉक बनाता है (`ListView.description`)।
  ///
  /// Example:
  /// ```dart
  /// .description(contents: [.term("SDK"), .definition("Dart")])
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const description = ListView.description;
  /// [🇬🇧] Creates a `<dt>` definition term block (`ListView.term`).
  ///
  /// [🇹🇷] `<dt>` tanım terimi bloğu oluşturur (`ListView.term`).
  ///
  /// [🇮🇳] `<dt>` परिभाषा पद ब्लॉक बनाता है (`ListView.term`)।
  ///
  /// Example:
  /// ```dart
  /// .term("Framework")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const term = ListView.term;
  /// [🇬🇧] Creates a `<dd>` definition description block (`ListView.definition`).
  ///
  /// [🇹🇷] `<dd>` tanım açıklaması bloğu oluşturur (`ListView.definition`).
  ///
  /// [🇮🇳] `<dd>` परिभाषा विवरण ब्लॉक बनाता है (`ListView.definition`)।
  ///
  /// Example:
  /// ```dart
  /// .definition("Tutisella")
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const definition = ListView.definition;
  /// [🇬🇧] Animates opacity transitions of a child block (`AnimatedBlocks.opacity`).
  ///
  /// [🇹🇷] Alt bloğun opaklık geçişlerini canlandırır (`AnimatedBlocks.opacity`).
  ///
  /// [🇮🇳] चाइल्ड ब्लॉक की अपारदर्शिता संक्रमण को एनीमेट करता है (`AnimatedBlocks.opacity`)।
  ///
  /// Example:
  /// ```dart
  /// .animatedOpacity(opacity: 0.5, content: .p("Fade"))
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const animatedOpacity = AnimatedBlocks.opacity;
  /// [🇬🇧] Animates scale transitions of a child block (`AnimatedBlocks.scale`).
  ///
  /// [🇹🇷] Alt bloğun ölçek geçişlerini canlandırır (`AnimatedBlocks.scale`).
  ///
  /// [🇮🇳] चाइल्ड ब्लॉक के स्केल संक्रमण को एनीमेट करता है (`AnimatedBlocks.scale`)।
  ///
  /// Example:
  /// ```dart
  /// .animatedScale(scale: 1.1, content: .p("Zoom"))
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const animatedScale = AnimatedBlocks.scale;
  /// [🇬🇧] Animates rotation transitions of a child block (`AnimatedBlocks.rotation`).
  ///
  /// [🇹🇷] Alt bloğun döndürme geçişlerini canlandırır (`AnimatedBlocks.rotation`).
  ///
  /// [🇮🇳] चाइल्ड ब्लॉक के रोटेशन संक्रमण को एनीमेट करता है (`AnimatedBlocks.rotation`)।
  ///
  /// Example:
  /// ```dart
  /// .animatedRotation(turns: 0.25, content: .icon(Icons.star))
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const animatedRotation = AnimatedBlocks.rotation;
  /// [🇬🇧] Animates translation offset transitions of a child block (`AnimatedBlocks.slide`).
  ///
  /// [🇹🇷] Alt bloğun kaydırma konum geçişlerini canlandırır (`AnimatedBlocks.slide`).
  ///
  /// [🇮🇳] चाइल्ड ब्लॉक के स्लाइड ऑफ़सेट संक्रमण को एनीमेट करता है (`AnimatedBlocks.slide`)।
  ///
  /// Example:
  /// ```dart
  /// .animatedSlide(x: 20, content: .p("Slide"))
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const animatedSlide = AnimatedBlocks.slide;
  /// [🇬🇧] Animates inner padding changes around a child block (`AnimatedBlocks.padding`).
  ///
  /// [🇹🇷] Alt blok çevresindeki iç boşluk değişimlerini canlandırır (`AnimatedBlocks.padding`).
  ///
  /// [🇮🇳] चाइल्ड ब्लॉक के चारों ओर आंतरिक पैडिंग बदलाव को एनीमेट करता है (`AnimatedBlocks.padding`)।
  ///
  /// Example:
  /// ```dart
  /// .animatedPadding(padding: 16, content: .p("Padded"))
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const animatedPadding = AnimatedBlocks.padding;
  /// [🇬🇧] Animates container decoration changes around a child block (`AnimatedBlocks.container`).
  ///
  /// [🇹🇷] Alt blok çevresindeki kapsayıcı stil değişimlerini canlandırır (`AnimatedBlocks.container`).
  ///
  /// [🇮🇳] चाइल्ड ब्लॉक के चारों ओर कंटेनर स्टाइल बदलाव को एनीमेट करता है (`AnimatedBlocks.container`)।
  ///
  /// Example:
  /// ```dart
  /// .animatedContainer(content: .p("Box"), decoration: Decoration(padding: .px(16)))
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const animatedContainer = AnimatedBlocks.container;
  /// [🇬🇧] Animates absolute position changes inside a stack (`AnimatedBlocks.positioned`).
  ///
  /// [🇹🇷] Bir yığın içindeki mutlak konum değişimlerini canlandırır (`AnimatedBlocks.positioned`).
  ///
  /// [🇮🇳] स्टैक के भीतर पूर्ण स्थिति बदलाव को एनीमेट करता है (`AnimatedBlocks.positioned`)।
  ///
  /// Example:
  /// ```dart
  /// .animatedPositioned(top: 20, left: 20, content: .p("Moved"))
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const animatedPositioned = AnimatedBlocks.positioned;
  /// [🇬🇧] Animates alignment changes of a child block (`AnimatedBlocks.align`).
  ///
  /// [🇹🇷] Bir alt bloğun hizalama değişimlerini canlandırır (`AnimatedBlocks.align`).
  ///
  /// [🇮🇳] चाइल्ड ब्लॉक के संरेखण बदलाव को एनीमेट करता है (`AnimatedBlocks.align`)।
  ///
  /// Example:
  /// ```dart
  /// .animatedAlign(alignment: AlignItems.center, content: .p("Aligned"))
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const animatedAlign = AnimatedBlocks.align;
  /// [🇬🇧] Animates transitions when switching between child blocks (`AnimatedBlocks.switcher`).
  ///
  /// [🇹🇷] Alt bloklar arasında geçiş yaparken animasyon uygular (`AnimatedBlocks.switcher`).
  ///
  /// [🇮🇳] चाइल्ड ब्लॉक बदलते समय ट्रांज़िशन एनीमेट करता है (`AnimatedBlocks.switcher`)।
  ///
  /// Example:
  /// ```dart
  /// .animatedSwitcher(content: .p("Active"))
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const animatedSwitcher = AnimatedBlocks.switcher;
  /// [🇬🇧] Animates width and height transitions around a child block (`AnimatedBlocks.size`).
  ///
  /// [🇹🇷] Alt blok çevresindeki genişlik ve yükseklik değişimlerini canlandırır (`AnimatedBlocks.size`).
  ///
  /// [🇮🇳] चाइल्ड ब्लॉक की चौड़ाई और ऊँचाई के बदलाव को एनीमेट करता है (`AnimatedBlocks.size`)।
  ///
  /// Example:
  /// ```dart
  /// .animatedSize(width: 200, content: .p("Sized"))
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const animatedSize = AnimatedBlocks.size;
  /// [🇬🇧] Cross-fades smoothly between two child blocks (`AnimatedBlocks.crossFade`).
  ///
  /// [🇹🇷] İki alt blok arasında yumuşak geçiş animasyonu uygular (`AnimatedBlocks.crossFade`).
  ///
  /// [🇮🇳] दो चाइल्ड ब्लॉक के बीच क्रॉस-फ़ेड एनीमेशन करता है (`AnimatedBlocks.crossFade`)।
  ///
  /// Example:
  /// ```dart
  /// .animatedCrossFade(first: .p("One"), second: .p("Two"), showFirst: true)
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const animatedCrossFade = AnimatedBlocks.crossFade;
  /// [🇬🇧] Creates a `<canvas>` surface block ready for [startGame] (`GameBlock.surface`).
  ///
  /// [🇹🇷] [startGame] için hazır bir `<canvas>` oyun yüzeyi bloğu oluşturur (`GameBlock.surface`).
  ///
  /// [🇮🇳] [startGame] के लिए तैयार `<canvas>` गेम सतह ब्लॉक बनाता है (`GameBlock.surface`)।
  ///
  /// Example:
  /// ```dart
  /// .gameSurface(id: "game", width: 800, height: 600)
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const gameSurface = GameBlock.surface;
}

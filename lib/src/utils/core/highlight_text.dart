import 'dart:convert';

import 'package:highlighting/highlighting.dart';
import 'package:highlighting/languages/dart.dart';
import 'package:highlighting/languages/java.dart';
import 'package:highlighting/languages/kotlin.dart';
import 'package:highlighting/languages/json.dart';
import 'package:highlighting/languages/bash.dart';
import 'package:highlighting/languages/powershell.dart';
import 'package:highlighting/languages/javascript.dart';
import 'package:highlighting/languages/typescript.dart';
import 'package:highlighting/languages/python.dart';
import 'package:highlighting/languages/xml.dart';
import 'package:highlighting/languages/css.dart';
import 'package:highlighting/languages/sql.dart';
import 'package:highlighting/languages/yaml.dart';
import 'package:highlighting/languages/c.dart';
import 'package:highlighting/languages/cpp.dart';

class HighlightText {
  static final _languages = {
    "dart": dart,
    "java": java,
    "kotlin": kotlin,
    "json": json,
    "bash": bash,
    "powershell": powershell,
    "javascript": javascript,
    "typescript": typescript,
    "python": python,
    "xml": xml,
    "css": css,
    "sql": sql,
    "yaml": yaml,
    "c": c,
    "cpp": cpp,
  };
  static final Set<String> _registered = {};
  static const _aliases = {
    "ubuntu": "bash",
    "linux": "bash",
    "terminal": "bash",
    "sh": "bash",
    "ps": "powershell",
    "ps1": "powershell",
    "html": "xml",
    "js": "javascript",
    "ts": "typescript",
    "py": "python",
    "kt": "kotlin",
    "yml": "yaml",
    "c++": "cpp",
    "cvs": "csv",
  };
  static const _colors = {
    "keyword": "#C586C0",
    "string": "#CE9178",
    "number": "#B5CEA8",
    "literal": "#569CD6",
    "built_in": "#4EC9B0",
    "type": "#4EC9B0",
    "title": "#DCDCAA",
    "function": "#DCDCAA",
    "params": "#9CDCFE",
    "variable": "#9CDCFE",
    "property": "#9CDCFE",
    "attr": "#9CDCFE",
    "attribute": "#9CDCFE",
    "comment": "#6A9955",
    "meta": "#808080",
    "operator": "#D4D4D4",
    "punctuation": "#D4D4D4",
    "symbol": "#DCDCAA",
    "regexp": "#D16969",
    "tag": "#569CD6",
    "name": "#569CD6",
    "selector-tag": "#D7BA7D",
    "selector-class": "#D7BA7D",
    "selector-id": "#D7BA7D",
    "subst": "#D4D4D4",
  };
  static String render(String text, String? language, {required String tag}) {
    final escaped = _escape(text);
    if (language == null || text.isEmpty) return escaped;
    if (!const {
      "div",
      "span",
      "p",
      "pre",
      "code",
      "samp",
      "kbd",
      "h1",
      "h2",
      "h3",
      "h4",
      "h5",
      "h6",
      "strong",
      "b",
      "i",
      "em",
      "small",
      "a",
      "label",
      "td",
      "th",
      "li",
      "button",
    }.contains(tag.toLowerCase())) {
      return escaped;
    }
    final name = language.trim().toLowerCase();
    final lang = _aliases[name] ?? name;
    if (lang == "csv") return _wrap(_csv(text));
    final definition = _languages[lang];
    if (definition == null) return escaped;
    try {
      if (!_registered.contains(lang)) {
        highlight.registerLanguage(definition);
        _registered.add(lang);
      }
      final result = highlight.parse(text, languageId: definition.id);
      final nodes = result.nodes;
      if (nodes == null) return escaped;
      final original = StringBuffer();
      final html = nodes.map((node) => _renderNode(node, original)).join();
      if (original.toString() != text) return escaped;
      return _wrap(html);
    } catch (_) {
      return escaped;
    }
  }

  static String _renderNode(Node node, StringBuffer original) {
    final value = node.value ?? "";
    original.write(value);
    final content =
        _escape(value) +
        node.children.map((child) => _renderNode(child, original)).join();
    final name = node.className?.split(".").first;
    final color = _colors[name];
    return color == null ? content : _paint(content, color);
  }

  static String _csv(String text) {
    final pattern = RegExp(r'"(?:[^"]|"")*"|[^",\r\n]+|[",\r\n]');
    return text.splitMapJoin(
      pattern,
      onMatch: (match) {
        final value = match.group(0)!;
        final content = _escape(value);
        if (value == "," || value == "\n" || value == "\r") {
          return content;
        }
        if (double.tryParse(value.trim()) != null) {
          return _paint(content, "#B5CEA8");
        }
        if (value.startsWith('"')) {
          return _paint(content, "#CE9178");
        }
        return _paint(content, "#9CDCFE");
      },
      onNonMatch: _escape,
    );
  }

  static String _paint(String html, String color) {
    return '<span style="color:$color">$html</span>';
  }

  static String _wrap(String html) {
    return _paint(html, "#D4D4D4");
  }

  static String _escape(String value) {
    return const HtmlEscape().convert(value);
  }
}

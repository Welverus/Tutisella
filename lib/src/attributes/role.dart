part of '../attributes.dart';

/// [🇬🇧] Typed HTML `role` attribute value.
///
/// [🇹🇷] HTML `role` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `role` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(role: HtmlRole.alert)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlRole extends HtmlAttributeValue {
  const HtmlRole._(super.value) : super._();
  static const alert = HtmlRole._("alert");
  static const alertdialog = HtmlRole._("alertdialog");
  static const application = HtmlRole._("application");
  static const article = HtmlRole._("article");
  static const banner = HtmlRole._("banner");
  static const button = HtmlRole._("button");
  static const cell = HtmlRole._("cell");
  static const checkbox = HtmlRole._("checkbox");
  static const columnheader = HtmlRole._("columnheader");
  static const combobox = HtmlRole._("combobox");
  static const complementary = HtmlRole._("complementary");
  static const contentinfo = HtmlRole._("contentinfo");
  static const definition = HtmlRole._("definition");
  static const dialog = HtmlRole._("dialog");
  static const directory = HtmlRole._("directory");
  static const docAbstract = HtmlRole._("doc-abstract");
  static const docAcknowledgments = HtmlRole._("doc-acknowledgments");
  static const docAfterword = HtmlRole._("doc-afterword");
  static const docAppendix = HtmlRole._("doc-appendix");
  static const docBacklink = HtmlRole._("doc-backlink");
  static const docBiblioentry = HtmlRole._("doc-biblioentry");
  static const docBibliography = HtmlRole._("doc-bibliography");
  static const docBiblioref = HtmlRole._("doc-biblioref");
  static const docChapter = HtmlRole._("doc-chapter");
  static const docColophon = HtmlRole._("doc-colophon");
  static const docConclusion = HtmlRole._("doc-conclusion");
  static const docCover = HtmlRole._("doc-cover");
  static const docCredit = HtmlRole._("doc-credit");
  static const docCredits = HtmlRole._("doc-credits");
  static const docDedication = HtmlRole._("doc-dedication");
  static const docEndnote = HtmlRole._("doc-endnote");
  static const docEndnotes = HtmlRole._("doc-endnotes");
  static const docEpigraph = HtmlRole._("doc-epigraph");
  static const docEpilogue = HtmlRole._("doc-epilogue");
  static const docErrata = HtmlRole._("doc-errata");
  static const docExample = HtmlRole._("doc-example");
  static const docFootnote = HtmlRole._("doc-footnote");
  static const docForeword = HtmlRole._("doc-foreword");
  static const docGlossary = HtmlRole._("doc-glossary");
  static const docGlossref = HtmlRole._("doc-glossref");
  static const docIndex = HtmlRole._("doc-index");
  static const docIntroduction = HtmlRole._("doc-introduction");
  static const docNoteref = HtmlRole._("doc-noteref");
  static const docNotice = HtmlRole._("doc-notice");
  static const docPagebreak = HtmlRole._("doc-pagebreak");
  static const docPagelist = HtmlRole._("doc-pagelist");
  static const docPart = HtmlRole._("doc-part");
  static const docPreface = HtmlRole._("doc-preface");
  static const docPrologue = HtmlRole._("doc-prologue");
  static const docPullquote = HtmlRole._("doc-pullquote");
  static const docQna = HtmlRole._("doc-qna");
  static const docSubtitle = HtmlRole._("doc-subtitle");
  static const docTip = HtmlRole._("doc-tip");
  static const docToc = HtmlRole._("doc-toc");
  static const document = HtmlRole._("document");
  static const feed = HtmlRole._("feed");
  static const figure = HtmlRole._("figure");
  static const form = HtmlRole._("form");
  static const grid = HtmlRole._("grid");
  static const gridcell = HtmlRole._("gridcell");
  static const group = HtmlRole._("group");
  static const heading = HtmlRole._("heading");
  static const img = HtmlRole._("img");
  static const link = HtmlRole._("link");
  static const list = HtmlRole._("list");
  static const listbox = HtmlRole._("listbox");
  static const listitem = HtmlRole._("listitem");
  static const log = HtmlRole._("log");
  static const main = HtmlRole._("main");
  static const marquee = HtmlRole._("marquee");
  static const math = HtmlRole._("math");
  static const menu = HtmlRole._("menu");
  static const menubar = HtmlRole._("menubar");
  static const menuitem = HtmlRole._("menuitem");
  static const menuitemcheckbox = HtmlRole._("menuitemcheckbox");
  static const menuitemradio = HtmlRole._("menuitemradio");
  static const navigation = HtmlRole._("navigation");
  static const none = HtmlRole._("none");
  static const note = HtmlRole._("note");
  static const option = HtmlRole._("option");
  static const presentation = HtmlRole._("presentation");
  static const progressbar = HtmlRole._("progressbar");
  static const radio = HtmlRole._("radio");
  static const radiogroup = HtmlRole._("radiogroup");
  static const region = HtmlRole._("region");
  static const row = HtmlRole._("row");
  static const rowgroup = HtmlRole._("rowgroup");
  static const rowheader = HtmlRole._("rowheader");
  static const scrollbar = HtmlRole._("scrollbar");
  static const search = HtmlRole._("search");
  static const searchbox = HtmlRole._("searchbox");
  static const separator = HtmlRole._("separator");
  static const slider = HtmlRole._("slider");
  static const spinbutton = HtmlRole._("spinbutton");
  static const status = HtmlRole._("status");
  static const switchValue = HtmlRole._("switch");
  static const tab = HtmlRole._("tab");
  static const table = HtmlRole._("table");
  static const tablist = HtmlRole._("tablist");
  static const tabpanel = HtmlRole._("tabpanel");
  static const term = HtmlRole._("term");
  static const text = HtmlRole._("text");
  static const textbox = HtmlRole._("textbox");
  static const timer = HtmlRole._("timer");
  static const toolbar = HtmlRole._("toolbar");
  static const tooltip = HtmlRole._("tooltip");
  static const tree = HtmlRole._("tree");
  static const treegrid = HtmlRole._("treegrid");
  static const treeitem = HtmlRole._("treeitem");
  factory HtmlRole.combine(List<HtmlRole> values) =>
      HtmlRole._(values.map((value) => value.value.toString()).join(" "));
}

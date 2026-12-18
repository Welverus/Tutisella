import '../../decoration.dart';
import '../pickers/picker_options.dart';

class TutisellaTheme {
  final bool useDefaults;
  final Color? background;
  final Color? primary;
  final Color? onPrimary;
  final Color? surface;
  final Color? secondSurface;
  final Color? textColor;
  final Color? secondaryTextColor;
  final Color? borderColor;
  final FontFamily? fontFamily;
  final ColorScheme? colorScheme;
  final Decoration? body;
  final Decoration? text;
  final Decoration? h1;
  final Decoration? h2;
  final Decoration? h3;
  final Decoration? h4;
  final Decoration? h5;
  final Decoration? h6;
  final Decoration? paragraph;
  final Decoration? image;
  final Decoration? video;
  final Decoration? audio;
  final Decoration? button;
  final Decoration? input;
  final Decoration? checkbox;
  final Decoration? radio;
  final Decoration? range;
  final Decoration? select;
  final Decoration? textarea;
  final Decoration? form;
  final Decoration? label;
  final Decoration? table;
  final Decoration? tableHeader;
  final Decoration? tableRow;
  final Decoration? tableCell;
  final Decoration? link;
  final Decoration? navigation;
  final Decoration? list;
  final Decoration? listItem;
  final Decoration? dialog;
  final Decoration? modal;
  final Decoration? toast;
  final Decoration? popup;
  final Decoration? card;
  final Map<String, Decoration> cssRules;
  final PickerTheme pickerTheme;
  final PickerTexts pickerTexts;
  final PickerSettings pickerSettings;
  const TutisellaTheme({
    this.useDefaults = true,
    this.background,
    this.primary,
    this.onPrimary,
    this.surface,
    this.secondSurface,
    this.textColor,
    this.secondaryTextColor,
    this.borderColor,
    this.fontFamily,
    this.colorScheme,
    this.body,
    this.text,
    this.h1,
    this.h2,
    this.h3,
    this.h4,
    this.h5,
    this.h6,
    this.paragraph,
    this.image,
    this.video,
    this.audio,
    this.button,
    this.input,
    this.checkbox,
    this.radio,
    this.range,
    this.select,
    this.textarea,
    this.form,
    this.label,
    this.table,
    this.tableHeader,
    this.tableRow,
    this.tableCell,
    this.link,
    this.navigation,
    this.list,
    this.listItem,
    this.dialog,
    this.modal,
    this.toast,
    this.popup,
    this.card,
    this.cssRules = const {},
    this.pickerTheme = const PickerTheme(),
    this.pickerTexts = const PickerTexts(),
    this.pickerSettings = const PickerSettings(),
  });
  String toCSS() {
    final css = StringBuffer();
    final variables = <String, String>{
      "--tutisella-background":
          background?.toCss() ?? "light-dark(oklch(1 0 0), oklch(0.145 0 0))",
      "--tutisella-primary":
          primary?.toCss() ?? "light-dark(oklch(0.205 0 0), oklch(0.922 0 0))",
      "--tutisella-on-primary":
          onPrimary?.toCss() ??
          "light-dark(oklch(0.985 0 0), oklch(0.205 0 0))",
      "--tutisella-surface":
          surface?.toCss() ?? "light-dark(oklch(1 0 0), oklch(0.205 0 0))",
      "--tutisella-second-surface":
          secondSurface?.toCss() ??
          "light-dark(oklch(0.97 0 0), oklch(0.269 0 0))",
      "--tutisella-text":
          textColor?.toCss() ??
          "light-dark(oklch(0.145 0 0), oklch(0.985 0 0))",
      "--tutisella-secondary-text":
          secondaryTextColor?.toCss() ??
          "light-dark(oklch(0.556 0 0), oklch(0.708 0 0))",
      "--tutisella-border":
          borderColor?.toCss() ??
          "light-dark(oklch(0.922 0 0), oklch(1 0 0 / 10%))",
      "--tutisella-font":
          fontFamily?.toCss() ?? "'Geist Sans', system-ui, sans-serif",
      if (useDefaults || colorScheme != null)
        "color-scheme": colorScheme?.toCss() ?? "dark",
    };
    css.write(_rule(":root", variables));
    if (useDefaults) {
      css.write(_defaults);
    }
    final decorations = <String, Decoration?>{
      "body": body,
      "h1,h2,h3,h4,h5,h6,p,span,strong,b,i,em,u,s,small,mark,del,ins,sub,sup,pre,code,blockquote,q,cite,abbr,kbd,samp,var,dfn,time,address":
          text,
      "h1": h1,
      "h2": h2,
      "h3": h3,
      "h4": h4,
      "h5": h5,
      "h6": h6,
      "p": paragraph,
      "img": image,
      "video": video,
      "audio": audio,
      "button,input[type=button],input[type=submit],input[type=reset]": button,
      "input,textarea,select": input,
      "input[type=checkbox]": checkbox,
      "input[type=radio]": radio,
      "input[type=range]": range,
      "select": select,
      "textarea": textarea,
      "form": form,
      "label": label,
      "table": table,
      "th": tableHeader,
      "tr": tableRow,
      "td": tableCell,
      "a": link,
      "nav": navigation,
      "ul,ol,dl": list,
      "li": listItem,
      "dialog": dialog,
      ".tutisella-modal": modal,
      ".tutisella-toast": toast,
      ".tutisella-popup": popup,
      ".tutisella-card": card,
    };
    for (final entry in decorations.entries) {
      if (entry.value == null) continue;
      css.write(_rule(":where(${entry.key})", entry.value!.toMap()));
    }
    css.write(ScrollBar.rules());
    for (final entry in decorations.entries) {
      final decoration = entry.value;
      if (decoration == null) continue;
      final selector = ":where(${entry.key})";
      if (decoration.scrollBar != null) {
        css.write(ScrollBar.rules(selector));
      }
      css.write(_rule(selector, decoration.toMap()));
    }
    for (final entry in cssRules.entries) {
      if (entry.value.scrollBar != null) {
        css.write(ScrollBar.rules(":is(${entry.key})"));
      }
      css.write(_rule(entry.key, entry.value.toMap()));
    }
    return css.toString();
  }

  String toHTML() {
    final fonts = StringBuffer();
    if (useDefaults) {
      for (final weight in [400, 500, 600, 700]) {
        fonts.write("""
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: $weight;
  font-display: swap;
  src: url('/_tutisella/assets/fonts/poppins-latin-$weight-normal.woff2') format('woff2');
}
@font-face {
  font-family: 'Poppins';
  font-style: normal;
  font-weight: $weight;
  font-display: swap;
  src: url('/_tutisella/assets/fonts/poppins-latin-ext-$weight-normal.woff2') format('woff2');
  unicode-range: U+0100-024F,U+0259,U+1E00-1EFF,U+2020,U+20A0-20CF,U+2113,U+2C60-2C7F,U+A720-A7FF;
}
""");
      }
      fonts.write("""
@font-face {
  font-family: 'Geist Sans';
  font-style: normal;
  font-weight: 100 900;
  font-display: swap;
  src: url('/_tutisella/assets/fonts/geist-sans.woff2') format('woff2');
}
@font-face {
  font-family: 'Geist Mono';
  font-style: normal;
  font-weight: 100 900;
  font-display: swap;
  src: url('/_tutisella/assets/fonts/geist-mono.woff2') format('woff2');
}
""");
    }
    return '<style id="tutisella-theme">$fonts${toCSS()}</style>';
  }

  static String _rule(String selector, Map<String, String> styles) {
    if (styles.isEmpty) return "";
    final css = styles.entries.map((e) => "${e.key}:${e.value};").join();
    return "$selector{$css}\n";
  }

  static const String _defaults = """
:where(*) {
  box-sizing: border-box;
}
:where(html) {
  background: var(--tutisella-background);
  accent-color: var(--tutisella-primary);
  font-size: 16px;
  --tutisella-radius-sm: 4px;
  --tutisella-radius-md: 6px;
  --tutisella-radius-lg: 8px;
  --tutisella-radius-xl: 12px;
  --tutisella-ring: color-mix(in srgb, var(--tutisella-secondary-text) 65%, transparent);
  --tutisella-shadow-xs: 0 1px 2px 0 rgb(0 0 0 / 5%);
  --tutisella-shadow-sm: 0 1px 3px 0 rgb(0 0 0 / 10%), 0 1px 2px -1px rgb(0 0 0 / 10%);
  --tutisella-shadow-lg: 0 10px 15px -3px rgb(0 0 0 / 10%), 0 4px 6px -4px rgb(0 0 0 / 10%);
}
:where(body) {
  margin: 0;
  min-height: 100vh;
  background: var(--tutisella-background);
  color: var(--tutisella-text);
  font-family: var(--tutisella-font);
  font-size: 16px;
  line-height: 1.5;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
}
:where(dialog:focus, dialog:focus-visible) {
  outline: none;
}
:where(h1,h2,h3,h4,h5,h6) {
  margin: 0;
  font-weight: 600;
  line-height: 1.25;
  letter-spacing: -0.025em;
}
:where(h1) {
  font-size: 36px;
  font-weight: 800;
}
:where(h2) {
  font-size: 30px;
}
:where(h3) {
  font-size: 24px;
}
:where(h4) {
  font-size: 20px;
}
:where(h5) {
  font-size: 18px;
}
:where(h6) {
  font-size: 16px;
}
:where(p) {
  margin: 0;
  line-height: 1.75;
}
:where(strong,b) {
  font-weight: 600;
}
:where(small) {
  font-size: 14px;
  font-weight: 500;
  color: var(--tutisella-secondary-text);
}
:where(a) {
  color: var(--tutisella-primary);
  text-decoration: none;
  text-underline-offset: 4px;
  font-weight: 500;
}
:where(a:hover) {
  text-decoration: underline;
}
:where(img,video,canvas,iframe) {
  max-width: 100%;
}
:where(button,input[type=button],input[type=submit],input[type=reset]) {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  gap: 8px;
  min-height: 36px;
  padding: 8px 16px;
  border: 1px solid transparent;
  border-radius: var(--tutisella-radius-md);
  background: var(--tutisella-primary);
  color: var(--tutisella-on-primary);
  font-family: inherit;
  font-size: 14px;
  font-weight: 500;
  line-height: 20px;
  white-space: nowrap;
  cursor: pointer;
  outline: none;
  transition: color 150ms, background-color 150ms, border-color 150ms, box-shadow 150ms;
}
:where(button:hover,input[type=button]:hover,input[type=submit]:hover,input[type=reset]:hover) {
  background: color-mix(in srgb, var(--tutisella-primary) 90%, var(--tutisella-background));
}
:where(button:has(> svg)) {
  padding-inline: 12px;
}
:where(button > svg) {
  flex-shrink: 0;
  pointer-events: none;
}
:where(button > svg:not([width]):not([height])) {
  width: 16px;
  height: 16px;
}
:where(input,textarea,select) {
  font-family: inherit;
  font-size: 14px;
  line-height: 20px;
}
:where(input:not([type=checkbox],[type=radio],[type=range],[type=hidden],[type=button],[type=submit],[type=reset],[type=image],[type=color]),textarea,select) {
  min-width: 0;
  min-height: 36px;
  max-width: 100%;
  padding: 4px 12px;
  background: light-dark(transparent, color-mix(in srgb, var(--tutisella-border) 30%, transparent));
  color: var(--tutisella-text);
  border: 1px solid var(--tutisella-border);
  border-radius: var(--tutisella-radius-md);
  box-shadow: var(--tutisella-shadow-xs);
  outline: none;
  transition: color 150ms, border-color 150ms, box-shadow 150ms;
}
:where(input:not([type=checkbox],[type=radio],[type=range],[type=hidden],[type=button],[type=submit],[type=reset],[type=image],[type=color]),textarea) {
  width: 100%;
}
:where(input,textarea)::placeholder {
  color: var(--tutisella-secondary-text);
  opacity: 1;
}
:where(input,textarea)::selection {
  background: var(--tutisella-primary);
  color: var(--tutisella-on-primary);
}
:where(button,input,textarea,select,a,summary):focus-visible {
  outline: none;
  border-color: var(--tutisella-secondary-text);
  box-shadow: 0 0 0 3px var(--tutisella-ring);
}
:where(input,textarea,select)[aria-invalid="true"] {
  border-color: #ef4444;
}
:where(input,textarea,select)[aria-invalid="true"]:focus-visible {
  box-shadow: 0 0 0 3px rgb(239 68 68 / 20%);
}
:where(input[type=checkbox],input[type=radio]) {
  width: 16px;
  height: 16px;
  margin: 0;
  accent-color: var(--tutisella-primary);
  cursor: pointer;
  vertical-align: middle;
}
:where(input[type=range]) {
  accent-color: var(--tutisella-primary);
  cursor: pointer;
}
:where(input[type=color]) {
  width: 36px;
  height: 36px;
  padding: 3px;
  background: transparent;
  border: 1px solid var(--tutisella-border);
  border-radius: var(--tutisella-radius-md);
  cursor: pointer;
}
:where(input[type=file])::file-selector-button {
  height: 28px;
  padding: 0 8px 0 0;
  border: 0;
  background: transparent;
  color: var(--tutisella-text);
  font-family: inherit;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
}
:where(textarea) {
  min-height: 64px;
  padding: 8px 12px;
  resize: vertical;
}
:where(select) {
  min-height: 36px;
  cursor: pointer;
}
:where(option,optgroup) {
  background: var(--tutisella-surface);
  color: var(--tutisella-text);
}
:where(button,input,textarea,select):disabled {
  opacity: 0.5;
  cursor: not-allowed;
}
:where(label) {
  font-size: 14px;
  font-weight: 500;
  line-height: 1;
}
:where(table) {
  width: 100%;
  border-collapse: collapse;
  caption-side: bottom;
  text-align: left;
  font-size: 14px;
}
:where(tr) {
  border-bottom: 1px solid var(--tutisella-border);
  transition: background-color 150ms;
}
:where(th,td) {
  padding: 8px;
  text-align: left;
  vertical-align: middle;
}
:where(th) {
  height: 40px;
  background: transparent;
  color: var(--tutisella-text);
  font-weight: 500;
  white-space: nowrap;
}
:where(td) {
  white-space: nowrap;
}
:where(tbody tr:hover) {
  background: color-mix(in srgb, var(--tutisella-second-surface) 50%, transparent);
}
:where(tbody tr:last-child) {
  border-bottom: 0;
}
:where(tfoot) {
  border-top: 1px solid var(--tutisella-border);
  background: color-mix(in srgb, var(--tutisella-second-surface) 50%, transparent);
  font-weight: 500;
}
:where(caption) {
  margin-top: 16px;
  color: var(--tutisella-secondary-text);
  font-size: 14px;
}
:where(hr) {
  height: 1px;
  margin: 16px 0;
  border: 0;
  background: var(--tutisella-border);
}
:where(pre) {
  margin: 0;
  padding: 16px;
  overflow: auto;
  background: var(--tutisella-second-surface);
  border-radius: var(--tutisella-radius-lg);
  font-family: 'Geist Mono', monospace;
  font-size: 14px;
}
:where(code,kbd,samp) {
  font-family: 'Geist Mono', monospace;
  font-size: 14px;
}
:where(code) {
  padding: 3px 5px;
  background: var(--tutisella-second-surface);
  border-radius: var(--tutisella-radius-sm);
  font-weight: 600;
}
:where(pre code) {
  padding: 0;
  background: transparent;
  font-weight: 400;
}
:where(kbd) {
  padding: 2px 5px;
  background: var(--tutisella-second-surface);
  color: var(--tutisella-secondary-text);
  border-radius: var(--tutisella-radius-sm);
  font-size: 12px;
  font-weight: 500;
}
:where(blockquote) {
  margin: 24px 0 0;
  padding: 0 0 0 24px;
  border-left: 2px solid var(--tutisella-border);
  font-style: italic;
}
:where(fieldset,details) {
  min-width: 0;
  padding: 16px;
  border: 1px solid var(--tutisella-border);
  border-radius: var(--tutisella-radius-lg);
}
:where(summary) {
  cursor: pointer;
  font-size: 14px;
  font-weight: 500;
}
:where(progress,meter) {
  accent-color: var(--tutisella-primary);
}
:where(progress) {
  height: 8px;
  overflow: hidden;
  appearance: none;
  border: 0;
  border-radius: 9999px;
  background: var(--tutisella-second-surface);
}
:where(progress)::-webkit-progress-bar {
  background: var(--tutisella-second-surface);
  border-radius: 9999px;
}
:where(progress)::-webkit-progress-value {
  background: var(--tutisella-primary);
  border-radius: 9999px;
}
:where(progress)::-moz-progress-bar {
  background: var(--tutisella-primary);
  border-radius: 9999px;
}
:where(dialog,.tutisella-modal,.tutisella-toast,.tutisella-popup,.tutisella-card) {
  background: var(--tutisella-surface);
  color: var(--tutisella-text);
  border: 1px solid var(--tutisella-border);
}
:where(.tutisella-card) {
  padding: 24px;
  border-radius: var(--tutisella-radius-xl);
  box-shadow: var(--tutisella-shadow-sm);
}
:where(dialog,.tutisella-modal) {
  padding: 24px;
  border-radius: var(--tutisella-radius-lg);
  box-shadow: var(--tutisella-shadow-lg);
}
:where(.tutisella-popup) {
  padding: 16px;
  border-radius: var(--tutisella-radius-md);
  box-shadow: var(--tutisella-shadow-lg);
}
:where(.tutisella-toast) {
  padding: 16px;
  border-radius: var(--tutisella-radius-lg);
  box-shadow: var(--tutisella-shadow-lg);
  font-size: 14px;
}
:where(dialog)::backdrop {
  background: rgb(0 0 0 / 50%);
}
:where(*)::selection {
  background: var(--tutisella-primary);
  color: var(--tutisella-on-primary);
}
@media (max-width: 767px) {
  :where(input,textarea,select) {
    font-size: 16px;
  }
}
@media (prefers-reduced-motion: reduce) {
  :where(button,input,textarea,select,tr) {
    transition: none;
  }
}
""";
}

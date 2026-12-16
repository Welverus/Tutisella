part of '../state/reactive_web.dart';

int _pickerThemeId = 0;
String _pickerThemeCSS(String id) {
  final css = StringBuffer();
  final root = 'dialog[data-tutisella-picker="$id"]';
  String? px(double? value) {
    return value == null ? null : "${value}px";
  }

  void rule(String selector, Map<String, String?> values) {
    final entries = values.entries.where((e) => e.value != null);
    if (entries.isEmpty) return;
    final target = selector.startsWith("&")
        ? "$root${selector.substring(1)}"
        : "$root :is($selector)";
    css.write("$target{");
    for (final entry in entries) {
      css.write("${entry.key}:${entry.value} !important;");
    }
    css.write("}");
  }

  for (final theme in _pickerContext.themes) {
    rule("&", {
      "--tp-scrim": theme.scrimColor?.toCss(),
      "--tp-initial-scale": theme.initialScale?.toString(),
    });
    rule(".tutisella-picker", {
      "--tp-surface": theme.backgroundColor?.toCss(),
      "--tp-text": theme.textColor?.toCss(),
      "--tp-primary": theme.primaryColor?.toCss(),
      "--tp-on-primary": theme.onPrimaryColor?.toCss(),
      "--tp-container": theme.containerColor?.toCss(),
      "--tp-outline": theme.outlineColor?.toCss(),
      "--tp-error": theme.errorColor?.toCss(),
      "--tp-checker-light": theme.checkerLightColor?.toCss(),
      "--tp-checker-dark": theme.checkerDarkColor?.toCss(),
      "--tp-red-slider": theme.redSliderColor?.toCss(),
      "--tp-green-slider": theme.greenSliderColor?.toCss(),
      "--tp-blue-slider": theme.blueSliderColor?.toCss(),
      "--tp-alpha-slider": theme.alphaSliderColor?.toCss(),
      "--tp-hover": theme.hoverColor?.toCss(),
      "font-family": theme.fontFamily,
      "font-size": px(theme.fontSize),
      "padding": px(theme.padding),
    });
    rule(".tp-host", {
      "width": px(theme.width),
      "border-radius": px(theme.borderRadius),
    });
    rule(".tutisella-picker button", {
      "border-radius": px(theme.buttonBorderRadius),
      "min-height": px(theme.buttonHeight),
      "font-size": px(theme.buttonFontSize),
    });
    rule(".tp-title", {"font-size": px(theme.titleFontSize)});
    rule(".tp-headline", {"font-size": px(theme.headlineFontSize)});
    rule(".tp-label", {"font-size": px(theme.labelFontSize)});
    rule(".tp-error", {"font-size": px(theme.errorFontSize)});
    rule(
      ".tp-row, .tp-between, .tp-actions, .tp-list, .tp-grid, .tp-years, .tp-field",
      {"gap": px(theme.gap)},
    );
    rule(".tutisella-picker input:not([type=checkbox]):not([type=range])", {
      "background": theme.inputBackgroundColor?.toCss(),
      "border-radius": px(theme.inputBorderRadius),
      "border-width": px(theme.borderWidth),
      "padding": px(theme.inputPadding),
    });
    rule(".tutisella-picker .tp-day", {
      "border-radius": px(theme.dayBorderRadius),
      "height": px(theme.daySize),
      "min-height": px(theme.daySize),
    });
    rule(".tutisella-picker .tp-today", {
      "color": theme.todayColor?.toCss(),
      "border-color": theme.todayColor?.toCss(),
      "border-width": px(theme.borderWidth),
    });
    rule(".tutisella-picker .tp-in-range", {
      "background": theme.rangeColor?.toCss(),
    });
    rule(".tp-dial", {
      "background": theme.clockColor?.toCss(),
      "border-radius": px(theme.clockBorderRadius),
      "width": theme.clockSize == null
          ? null
          : "min(${theme.clockSize}px, 100%)",
    });
    rule(".tutisella-picker .tp-list button", {
      "border-radius": px(theme.listItemBorderRadius),
    });
    rule(".tutisella-picker .tp-swatch", {
      "border-radius": px(theme.swatchBorderRadius),
      "border-width": px(theme.borderWidth),
    });
    rule(".tp-color-preview", {
      "border-radius": px(theme.previewBorderRadius),
      "border-width": px(theme.borderWidth),
    });
    for (final entry in theme.styles.entries) {
      rule(entry.key, entry.value);
    }
  }
  return css.toString();
}

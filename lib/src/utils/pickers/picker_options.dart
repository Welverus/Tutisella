import '../../decoration.dart';

enum PickerDateFormat { yearMonthDay, dayMonthYear, monthDayYear }

class PickerSettings {
  final String? language;
  final PickerDateFormat? dateFormat;
  final bool? mondayFirst;
  final bool? use24HourFormat;
  final bool? dismissible;
  const PickerSettings({
    this.language,
    this.dateFormat,
    this.mondayFirst,
    this.use24HourFormat,
    this.dismissible,
  });
}

class PickerTexts {
  final String? title;
  final String? cancel;
  final String? confirm;
  final List<String>? months;
  final List<String>? weekdays;
  final Map<String, String> messages;
  const PickerTexts({
    this.title,
    this.cancel,
    this.confirm,
    this.months,
    this.weekdays,
    this.messages = const {},
  });
}

class PickerTheme {
  final Color? backgroundColor;
  final Color? textColor;
  final Color? primaryColor;
  final Color? onPrimaryColor;
  final Color? containerColor;
  final Color? outlineColor;
  final Color? errorColor;
  final Color? scrimColor;
  final Color? checkerLightColor;
  final Color? checkerDarkColor;
  final Color? redSliderColor;
  final Color? greenSliderColor;
  final Color? blueSliderColor;
  final Color? alphaSliderColor;
  final Color? hoverColor;
  final Color? todayColor;
  final Color? rangeColor;
  final Color? clockColor;
  final Color? inputBackgroundColor;
  final List<Color>? palette;
  final String? fontFamily;
  final double? fontSize;
  final double? titleFontSize;
  final double? headlineFontSize;
  final double? labelFontSize;
  final double? buttonFontSize;
  final double? errorFontSize;
  final double? borderRadius;
  final double? buttonBorderRadius;
  final double? inputBorderRadius;
  final double? dayBorderRadius;
  final double? clockBorderRadius;
  final double? swatchBorderRadius;
  final double? previewBorderRadius;
  final double? listItemBorderRadius;
  final double? borderWidth;
  final double? padding;
  final double? gap;
  final double? width;
  final double? buttonHeight;
  final double? daySize;
  final double? clockSize;
  final double? inputPadding;
  final double? initialScale;
  final Duration? animationDuration;
  final Map<String, Map<String, String>> styles;
  const PickerTheme({
    this.backgroundColor,
    this.textColor,
    this.primaryColor,
    this.onPrimaryColor,
    this.containerColor,
    this.outlineColor,
    this.errorColor,
    this.scrimColor,
    this.checkerLightColor,
    this.checkerDarkColor,
    this.redSliderColor,
    this.greenSliderColor,
    this.blueSliderColor,
    this.alphaSliderColor,
    this.hoverColor,
    this.todayColor,
    this.rangeColor,
    this.clockColor,
    this.inputBackgroundColor,
    this.palette,
    this.fontFamily,
    this.fontSize,
    this.titleFontSize,
    this.headlineFontSize,
    this.labelFontSize,
    this.buttonFontSize,
    this.errorFontSize,
    this.borderRadius,
    this.buttonBorderRadius,
    this.inputBorderRadius,
    this.dayBorderRadius,
    this.clockBorderRadius,
    this.swatchBorderRadius,
    this.previewBorderRadius,
    this.listItemBorderRadius,
    this.borderWidth,
    this.padding,
    this.gap,
    this.width,
    this.buttonHeight,
    this.daySize,
    this.clockSize,
    this.inputPadding,
    this.initialScale,
    this.animationDuration,
    this.styles = const {},
  });
}

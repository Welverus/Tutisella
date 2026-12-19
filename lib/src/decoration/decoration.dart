part of '../decoration.dart';

/// [🇬🇧] Declarative CSS style, responsive layout, border, gradient, and scrollbar configuration for blocks and pages.
///
/// [🇹🇷] Bloklar ve sayfalar için bildirimsel CSS stili, düzen, kenarlık, gradyan ve kaydırma çubuğu ayarlarıdır.
///
/// [🇮🇳] ब्लॉक और पेज के लिए CSS स्टाइल, लेआउट, बॉर्डर, ग्रेडिएंट और स्क्रॉलबार सेटिंग्स प्रदान करता है।
///
/// Example:
/// ```dart
/// Decoration(padding: .px(16), borderRadius: .px(8))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Decoration {
  /// [🇬🇧] Custom raw CSS property-to-value overrides merged into the final inline style.
  ///
  /// [🇹🇷] Nihai satır içi stile birleştirilen ham CSS özellik-değer haritasıdır.
  ///
  /// [🇮🇳] अंतिम इनलाइन स्टाइल में मर्ज किए जाने वाले कस्टम कच्चे CSS गुण-मान हैं।
  final Map<String, String> raw;
  /// [🇬🇧] Custom scrollbar visibility, size, and color configuration.
  ///
  /// [🇹🇷] Özel kaydırma çubuğu görünürlüğü, boyutu ve renk ayarlarıdır.
  ///
  /// [🇮🇳] कस्टम स्क्रॉलबार दृश्यता, आकार और रंग सेटिंग्स हैं।
  final ScrollBar? scrollBar;
  /// [🇬🇧] Sets the CSS `accent-color` style property.
  ///
  /// [🇹🇷] CSS `accent-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `accent-color` स्टाइल गुण सेट करता है।
  final AccentColor? accentColor;
  /// [🇬🇧] Sets the CSS `align-content` style property.
  ///
  /// [🇹🇷] CSS `align-content` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `align-content` स्टाइल गुण सेट करता है।
  final AlignContent? alignContent;
  /// [🇬🇧] Sets the CSS `align-items` style property.
  ///
  /// [🇹🇷] CSS `align-items` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `align-items` स्टाइल गुण सेट करता है।
  final AlignItems? alignItems;
  /// [🇬🇧] Sets the CSS `align-self` style property.
  ///
  /// [🇹🇷] CSS `align-self` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `align-self` स्टाइल गुण सेट करता है।
  final AlignSelf? alignSelf;
  /// [🇬🇧] Sets the CSS `alignment-baseline` style property.
  ///
  /// [🇹🇷] CSS `alignment-baseline` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `alignment-baseline` स्टाइल गुण सेट करता है।
  final AlignmentBaseline? alignmentBaseline;
  /// [🇬🇧] Sets the CSS `all` style property.
  ///
  /// [🇹🇷] CSS `all` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `all` स्टाइल गुण सेट करता है।
  final All? all;
  /// [🇬🇧] Syntax highlighting language name (such as `"dart"` or `"yaml"`) for text content.
  ///
  /// [🇹🇷] Metin içeriği için sözdizimi renklendirme dil adıdır (`"dart"` veya `"yaml"` gibi).
  ///
  /// [🇮🇳] टेक्स्ट सामग्री के लिए सिंटैक्स हाइलाइटिंग भाषा नाम (`"dart"` या `"yaml"`) है।
  final String? highlightLanguage;
  /// [🇬🇧] Sets the CSS `anchor-name` style property.
  ///
  /// [🇹🇷] CSS `anchor-name` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `anchor-name` स्टाइल गुण सेट करता है।
  final AnchorName? anchorName;
  /// [🇬🇧] Sets the CSS `anchor-scope` style property.
  ///
  /// [🇹🇷] CSS `anchor-scope` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `anchor-scope` स्टाइल गुण सेट करता है।
  final AnchorScope? anchorScope;
  /// [🇬🇧] Sets the CSS `animation` style property.
  ///
  /// [🇹🇷] CSS `animation` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `animation` स्टाइल गुण सेट करता है।
  final Animation? animation;
  /// [🇬🇧] Sets the CSS `animation-composition` style property.
  ///
  /// [🇹🇷] CSS `animation-composition` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `animation-composition` स्टाइल गुण सेट करता है।
  final AnimationComposition? animationComposition;
  /// [🇬🇧] Sets the CSS `animation-delay` style property.
  ///
  /// [🇹🇷] CSS `animation-delay` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `animation-delay` स्टाइल गुण सेट करता है।
  final AnimationDelay? animationDelay;
  /// [🇬🇧] Sets the CSS `animation-direction` style property.
  ///
  /// [🇹🇷] CSS `animation-direction` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `animation-direction` स्टाइल गुण सेट करता है।
  final AnimationDirection? animationDirection;
  /// [🇬🇧] Sets the CSS `animation-duration` style property.
  ///
  /// [🇹🇷] CSS `animation-duration` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `animation-duration` स्टाइल गुण सेट करता है।
  final AnimationDuration? animationDuration;
  /// [🇬🇧] Sets the CSS `animation-fill-mode` style property.
  ///
  /// [🇹🇷] CSS `animation-fill-mode` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `animation-fill-mode` स्टाइल गुण सेट करता है।
  final AnimationFillMode? animationFillMode;
  /// [🇬🇧] Sets the CSS `animation-iteration-count` style property.
  ///
  /// [🇹🇷] CSS `animation-iteration-count` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `animation-iteration-count` स्टाइल गुण सेट करता है।
  final AnimationIterationCount? animationIterationCount;
  /// [🇬🇧] Sets the CSS `animation-name` style property.
  ///
  /// [🇹🇷] CSS `animation-name` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `animation-name` स्टाइल गुण सेट करता है।
  final AnimationName? animationName;
  /// [🇬🇧] Sets the CSS `animation-play-state` style property.
  ///
  /// [🇹🇷] CSS `animation-play-state` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `animation-play-state` स्टाइल गुण सेट करता है।
  final AnimationPlayState? animationPlayState;
  /// [🇬🇧] Sets the CSS `animation-range` style property.
  ///
  /// [🇹🇷] CSS `animation-range` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `animation-range` स्टाइल गुण सेट करता है।
  final AnimationRange? animationRange;
  /// [🇬🇧] Sets the CSS `animation-range-end` style property.
  ///
  /// [🇹🇷] CSS `animation-range-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `animation-range-end` स्टाइल गुण सेट करता है।
  final AnimationRangeEnd? animationRangeEnd;
  /// [🇬🇧] Sets the CSS `animation-range-start` style property.
  ///
  /// [🇹🇷] CSS `animation-range-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `animation-range-start` स्टाइल गुण सेट करता है।
  final AnimationRangeStart? animationRangeStart;
  /// [🇬🇧] Sets the CSS `animation-timeline` style property.
  ///
  /// [🇹🇷] CSS `animation-timeline` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `animation-timeline` स्टाइल गुण सेट करता है।
  final AnimationTimeline? animationTimeline;
  /// [🇬🇧] Sets the CSS `animation-timing-function` style property.
  ///
  /// [🇹🇷] CSS `animation-timing-function` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `animation-timing-function` स्टाइल गुण सेट करता है।
  final AnimationTimingFunction? animationTimingFunction;
  /// [🇬🇧] Sets the CSS `appearance` style property.
  ///
  /// [🇹🇷] CSS `appearance` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `appearance` स्टाइल गुण सेट करता है।
  final Appearance? appearance;
  /// [🇬🇧] Sets the CSS `aspect-ratio` style property.
  ///
  /// [🇹🇷] CSS `aspect-ratio` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `aspect-ratio` स्टाइल गुण सेट करता है।
  final AspectRatio? aspectRatio;
  /// [🇬🇧] Sets the CSS `backdrop-filter` style property.
  ///
  /// [🇹🇷] CSS `backdrop-filter` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `backdrop-filter` स्टाइल गुण सेट करता है।
  final BackdropFilter? backdropFilter;
  /// [🇬🇧] Sets the CSS `backface-visibility` style property.
  ///
  /// [🇹🇷] CSS `backface-visibility` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `backface-visibility` स्टाइल गुण सेट करता है।
  final BackfaceVisibility? backfaceVisibility;
  /// [🇬🇧] Sets the CSS `background` style property.
  ///
  /// [🇹🇷] CSS `background` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `background` स्टाइल गुण सेट करता है।
  final Background? background;
  /// [🇬🇧] Sets the CSS `background-attachment` style property.
  ///
  /// [🇹🇷] CSS `background-attachment` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `background-attachment` स्टाइल गुण सेट करता है।
  final BackgroundAttachment? backgroundAttachment;
  /// [🇬🇧] Sets the CSS `background-blend-mode` style property.
  ///
  /// [🇹🇷] CSS `background-blend-mode` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `background-blend-mode` स्टाइल गुण सेट करता है।
  final BackgroundBlendMode? backgroundBlendMode;
  /// [🇬🇧] Sets the CSS `background-clip` style property.
  ///
  /// [🇹🇷] CSS `background-clip` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `background-clip` स्टाइल गुण सेट करता है।
  final BackgroundClip? backgroundClip;
  /// [🇬🇧] Sets the CSS `background-color` style property.
  ///
  /// [🇹🇷] CSS `background-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `background-color` स्टाइल गुण सेट करता है।
  final BackgroundColor? backgroundColor;
  /// [🇬🇧] Sets the CSS `background-image` style property.
  ///
  /// [🇹🇷] CSS `background-image` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `background-image` स्टाइल गुण सेट करता है।
  final BackgroundImage? backgroundImage;
  /// [🇬🇧] Sets the CSS `background-origin` style property.
  ///
  /// [🇹🇷] CSS `background-origin` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `background-origin` स्टाइल गुण सेट करता है।
  final BackgroundOrigin? backgroundOrigin;
  /// [🇬🇧] Sets the CSS `background-position` style property.
  ///
  /// [🇹🇷] CSS `background-position` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `background-position` स्टाइल गुण सेट करता है।
  final BackgroundPosition? backgroundPosition;
  /// [🇬🇧] Sets the CSS `background-position-x` style property.
  ///
  /// [🇹🇷] CSS `background-position-x` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `background-position-x` स्टाइल गुण सेट करता है।
  final BackgroundPositionX? backgroundPositionX;
  /// [🇬🇧] Sets the CSS `background-position-y` style property.
  ///
  /// [🇹🇷] CSS `background-position-y` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `background-position-y` स्टाइल गुण सेट करता है।
  final BackgroundPositionY? backgroundPositionY;
  /// [🇬🇧] Sets the CSS `background-repeat` style property.
  ///
  /// [🇹🇷] CSS `background-repeat` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `background-repeat` स्टाइल गुण सेट करता है।
  final BackgroundRepeat? backgroundRepeat;
  /// [🇬🇧] Sets the CSS `background-repeat-x` style property.
  ///
  /// [🇹🇷] CSS `background-repeat-x` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `background-repeat-x` स्टाइल गुण सेट करता है।
  final BackgroundRepeatX? backgroundRepeatX;
  /// [🇬🇧] Sets the CSS `background-repeat-y` style property.
  ///
  /// [🇹🇷] CSS `background-repeat-y` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `background-repeat-y` स्टाइल गुण सेट करता है।
  final BackgroundRepeatY? backgroundRepeatY;
  /// [🇬🇧] Sets the CSS `background-size` style property.
  ///
  /// [🇹🇷] CSS `background-size` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `background-size` स्टाइल गुण सेट करता है।
  final BackgroundSize? backgroundSize;
  /// [🇬🇧] Sets the CSS `baseline-shift` style property.
  ///
  /// [🇹🇷] CSS `baseline-shift` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `baseline-shift` स्टाइल गुण सेट करता है।
  final BaselineShift? baselineShift;
  /// [🇬🇧] Sets the CSS `baseline-source` style property.
  ///
  /// [🇹🇷] CSS `baseline-source` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `baseline-source` स्टाइल गुण सेट करता है।
  final BaselineSource? baselineSource;
  /// [🇬🇧] Sets the CSS `block-size` style property.
  ///
  /// [🇹🇷] CSS `block-size` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `block-size` स्टाइल गुण सेट करता है।
  final BlockSize? blockSize;
  /// [🇬🇧] Sets the CSS `border` style property.
  ///
  /// [🇹🇷] CSS `border` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border` स्टाइल गुण सेट करता है।
  final Border? border;
  /// [🇬🇧] Sets the CSS `border-block` style property.
  ///
  /// [🇹🇷] CSS `border-block` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-block` स्टाइल गुण सेट करता है।
  final BorderBlock? borderBlock;
  /// [🇬🇧] Sets the CSS `border-block-color` style property.
  ///
  /// [🇹🇷] CSS `border-block-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-block-color` स्टाइल गुण सेट करता है।
  final BorderBlockColor? borderBlockColor;
  /// [🇬🇧] Sets the CSS `border-block-end` style property.
  ///
  /// [🇹🇷] CSS `border-block-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-block-end` स्टाइल गुण सेट करता है।
  final BorderBlockEnd? borderBlockEnd;
  /// [🇬🇧] Sets the CSS `border-block-end-color` style property.
  ///
  /// [🇹🇷] CSS `border-block-end-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-block-end-color` स्टाइल गुण सेट करता है।
  final BorderBlockEndColor? borderBlockEndColor;
  /// [🇬🇧] Sets the CSS `border-block-end-style` style property.
  ///
  /// [🇹🇷] CSS `border-block-end-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-block-end-style` स्टाइल गुण सेट करता है।
  final BorderBlockEndStyle? borderBlockEndStyle;
  /// [🇬🇧] Sets the CSS `border-block-end-width` style property.
  ///
  /// [🇹🇷] CSS `border-block-end-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-block-end-width` स्टाइल गुण सेट करता है।
  final BorderBlockEndWidth? borderBlockEndWidth;
  /// [🇬🇧] Sets the CSS `border-block-start` style property.
  ///
  /// [🇹🇷] CSS `border-block-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-block-start` स्टाइल गुण सेट करता है।
  final BorderBlockStart? borderBlockStart;
  /// [🇬🇧] Sets the CSS `border-block-start-color` style property.
  ///
  /// [🇹🇷] CSS `border-block-start-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-block-start-color` स्टाइल गुण सेट करता है।
  final BorderBlockStartColor? borderBlockStartColor;
  /// [🇬🇧] Sets the CSS `border-block-start-style` style property.
  ///
  /// [🇹🇷] CSS `border-block-start-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-block-start-style` स्टाइल गुण सेट करता है।
  final BorderBlockStartStyle? borderBlockStartStyle;
  /// [🇬🇧] Sets the CSS `border-block-start-width` style property.
  ///
  /// [🇹🇷] CSS `border-block-start-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-block-start-width` स्टाइल गुण सेट करता है।
  final BorderBlockStartWidth? borderBlockStartWidth;
  /// [🇬🇧] Sets the CSS `border-block-style` style property.
  ///
  /// [🇹🇷] CSS `border-block-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-block-style` स्टाइल गुण सेट करता है।
  final BorderBlockStyle? borderBlockStyle;
  /// [🇬🇧] Sets the CSS `border-block-width` style property.
  ///
  /// [🇹🇷] CSS `border-block-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-block-width` स्टाइल गुण सेट करता है।
  final BorderBlockWidth? borderBlockWidth;
  /// [🇬🇧] Sets the CSS `border-bottom` style property.
  ///
  /// [🇹🇷] CSS `border-bottom` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-bottom` स्टाइल गुण सेट करता है।
  final BorderBottom? borderBottom;
  /// [🇬🇧] Sets the CSS `border-bottom-color` style property.
  ///
  /// [🇹🇷] CSS `border-bottom-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-bottom-color` स्टाइल गुण सेट करता है।
  final BorderBottomColor? borderBottomColor;
  /// [🇬🇧] Sets the CSS `border-bottom-left-radius` style property.
  ///
  /// [🇹🇷] CSS `border-bottom-left-radius` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-bottom-left-radius` स्टाइल गुण सेट करता है।
  final BorderBottomLeftRadius? borderBottomLeftRadius;
  /// [🇬🇧] Sets the CSS `border-bottom-right-radius` style property.
  ///
  /// [🇹🇷] CSS `border-bottom-right-radius` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-bottom-right-radius` स्टाइल गुण सेट करता है।
  final BorderBottomRightRadius? borderBottomRightRadius;
  /// [🇬🇧] Sets the CSS `border-bottom-style` style property.
  ///
  /// [🇹🇷] CSS `border-bottom-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-bottom-style` स्टाइल गुण सेट करता है।
  final BorderBottomStyle? borderBottomStyle;
  /// [🇬🇧] Sets the CSS `border-bottom-width` style property.
  ///
  /// [🇹🇷] CSS `border-bottom-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-bottom-width` स्टाइल गुण सेट करता है।
  final BorderBottomWidth? borderBottomWidth;
  /// [🇬🇧] Sets the CSS `border-collapse` style property.
  ///
  /// [🇹🇷] CSS `border-collapse` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-collapse` स्टाइल गुण सेट करता है।
  final BorderCollapse? borderCollapse;
  /// [🇬🇧] Sets the CSS `border-color` style property.
  ///
  /// [🇹🇷] CSS `border-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-color` स्टाइल गुण सेट करता है।
  final BorderColor? borderColor;
  /// [🇬🇧] Sets the CSS `border-end-end-radius` style property.
  ///
  /// [🇹🇷] CSS `border-end-end-radius` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-end-end-radius` स्टाइल गुण सेट करता है।
  final BorderEndEndRadius? borderEndEndRadius;
  /// [🇬🇧] Sets the CSS `border-end-start-radius` style property.
  ///
  /// [🇹🇷] CSS `border-end-start-radius` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-end-start-radius` स्टाइल गुण सेट करता है।
  final BorderEndStartRadius? borderEndStartRadius;
  /// [🇬🇧] Sets the CSS `border-image` style property.
  ///
  /// [🇹🇷] CSS `border-image` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-image` स्टाइल गुण सेट करता है।
  final BorderImage? borderImage;
  /// [🇬🇧] Sets the CSS `border-image-outset` style property.
  ///
  /// [🇹🇷] CSS `border-image-outset` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-image-outset` स्टाइल गुण सेट करता है।
  final BorderImageOutset? borderImageOutset;
  /// [🇬🇧] Sets the CSS `border-image-repeat` style property.
  ///
  /// [🇹🇷] CSS `border-image-repeat` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-image-repeat` स्टाइल गुण सेट करता है।
  final BorderImageRepeat? borderImageRepeat;
  /// [🇬🇧] Sets the CSS `border-image-slice` style property.
  ///
  /// [🇹🇷] CSS `border-image-slice` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-image-slice` स्टाइल गुण सेट करता है।
  final BorderImageSlice? borderImageSlice;
  /// [🇬🇧] Sets the CSS `border-image-source` style property.
  ///
  /// [🇹🇷] CSS `border-image-source` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-image-source` स्टाइल गुण सेट करता है।
  final BorderImageSource? borderImageSource;
  /// [🇬🇧] Sets the CSS `border-image-width` style property.
  ///
  /// [🇹🇷] CSS `border-image-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-image-width` स्टाइल गुण सेट करता है।
  final BorderImageWidth? borderImageWidth;
  /// [🇬🇧] Sets the CSS `border-inline` style property.
  ///
  /// [🇹🇷] CSS `border-inline` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-inline` स्टाइल गुण सेट करता है।
  final BorderInline? borderInline;
  /// [🇬🇧] Sets the CSS `border-inline-color` style property.
  ///
  /// [🇹🇷] CSS `border-inline-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-inline-color` स्टाइल गुण सेट करता है।
  final BorderInlineColor? borderInlineColor;
  /// [🇬🇧] Sets the CSS `border-inline-end` style property.
  ///
  /// [🇹🇷] CSS `border-inline-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-inline-end` स्टाइल गुण सेट करता है।
  final BorderInlineEnd? borderInlineEnd;
  /// [🇬🇧] Sets the CSS `border-inline-end-color` style property.
  ///
  /// [🇹🇷] CSS `border-inline-end-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-inline-end-color` स्टाइल गुण सेट करता है।
  final BorderInlineEndColor? borderInlineEndColor;
  /// [🇬🇧] Sets the CSS `border-inline-end-style` style property.
  ///
  /// [🇹🇷] CSS `border-inline-end-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-inline-end-style` स्टाइल गुण सेट करता है।
  final BorderInlineEndStyle? borderInlineEndStyle;
  /// [🇬🇧] Sets the CSS `border-inline-end-width` style property.
  ///
  /// [🇹🇷] CSS `border-inline-end-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-inline-end-width` स्टाइल गुण सेट करता है।
  final BorderInlineEndWidth? borderInlineEndWidth;
  /// [🇬🇧] Sets the CSS `border-inline-start` style property.
  ///
  /// [🇹🇷] CSS `border-inline-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-inline-start` स्टाइल गुण सेट करता है।
  final BorderInlineStart? borderInlineStart;
  /// [🇬🇧] Sets the CSS `border-inline-start-color` style property.
  ///
  /// [🇹🇷] CSS `border-inline-start-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-inline-start-color` स्टाइल गुण सेट करता है।
  final BorderInlineStartColor? borderInlineStartColor;
  /// [🇬🇧] Sets the CSS `border-inline-start-style` style property.
  ///
  /// [🇹🇷] CSS `border-inline-start-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-inline-start-style` स्टाइल गुण सेट करता है।
  final BorderInlineStartStyle? borderInlineStartStyle;
  /// [🇬🇧] Sets the CSS `border-inline-start-width` style property.
  ///
  /// [🇹🇷] CSS `border-inline-start-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-inline-start-width` स्टाइल गुण सेट करता है।
  final BorderInlineStartWidth? borderInlineStartWidth;
  /// [🇬🇧] Sets the CSS `border-inline-style` style property.
  ///
  /// [🇹🇷] CSS `border-inline-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-inline-style` स्टाइल गुण सेट करता है।
  final BorderInlineStyle? borderInlineStyle;
  /// [🇬🇧] Sets the CSS `border-inline-width` style property.
  ///
  /// [🇹🇷] CSS `border-inline-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-inline-width` स्टाइल गुण सेट करता है।
  final BorderInlineWidth? borderInlineWidth;
  /// [🇬🇧] Sets the CSS `border-left` style property.
  ///
  /// [🇹🇷] CSS `border-left` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-left` स्टाइल गुण सेट करता है।
  final BorderLeft? borderLeft;
  /// [🇬🇧] Sets the CSS `border-left-color` style property.
  ///
  /// [🇹🇷] CSS `border-left-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-left-color` स्टाइल गुण सेट करता है।
  final BorderLeftColor? borderLeftColor;
  /// [🇬🇧] Sets the CSS `border-left-style` style property.
  ///
  /// [🇹🇷] CSS `border-left-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-left-style` स्टाइल गुण सेट करता है।
  final BorderLeftStyle? borderLeftStyle;
  /// [🇬🇧] Sets the CSS `border-left-width` style property.
  ///
  /// [🇹🇷] CSS `border-left-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-left-width` स्टाइल गुण सेट करता है।
  final BorderLeftWidth? borderLeftWidth;
  /// [🇬🇧] Sets the CSS `border-radius` style property.
  ///
  /// [🇹🇷] CSS `border-radius` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-radius` स्टाइल गुण सेट करता है।
  final BorderRadius? borderRadius;
  /// [🇬🇧] Sets the CSS `border-right` style property.
  ///
  /// [🇹🇷] CSS `border-right` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-right` स्टाइल गुण सेट करता है।
  final BorderRight? borderRight;
  /// [🇬🇧] Sets the CSS `border-right-color` style property.
  ///
  /// [🇹🇷] CSS `border-right-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-right-color` स्टाइल गुण सेट करता है।
  final BorderRightColor? borderRightColor;
  /// [🇬🇧] Sets the CSS `border-right-style` style property.
  ///
  /// [🇹🇷] CSS `border-right-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-right-style` स्टाइल गुण सेट करता है।
  final BorderRightStyle? borderRightStyle;
  /// [🇬🇧] Sets the CSS `border-right-width` style property.
  ///
  /// [🇹🇷] CSS `border-right-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-right-width` स्टाइल गुण सेट करता है।
  final BorderRightWidth? borderRightWidth;
  /// [🇬🇧] Sets the CSS `border-spacing` style property.
  ///
  /// [🇹🇷] CSS `border-spacing` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-spacing` स्टाइल गुण सेट करता है।
  final BorderSpacing? borderSpacing;
  /// [🇬🇧] Sets the CSS `border-start-end-radius` style property.
  ///
  /// [🇹🇷] CSS `border-start-end-radius` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-start-end-radius` स्टाइल गुण सेट करता है।
  final BorderStartEndRadius? borderStartEndRadius;
  /// [🇬🇧] Sets the CSS `border-start-start-radius` style property.
  ///
  /// [🇹🇷] CSS `border-start-start-radius` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-start-start-radius` स्टाइल गुण सेट करता है।
  final BorderStartStartRadius? borderStartStartRadius;
  /// [🇬🇧] Sets the CSS `border-style` style property.
  ///
  /// [🇹🇷] CSS `border-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-style` स्टाइल गुण सेट करता है।
  final BorderStyle? borderStyle;
  /// [🇬🇧] Sets the CSS `border-top` style property.
  ///
  /// [🇹🇷] CSS `border-top` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-top` स्टाइल गुण सेट करता है।
  final BorderTop? borderTop;
  /// [🇬🇧] Sets the CSS `border-top-color` style property.
  ///
  /// [🇹🇷] CSS `border-top-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-top-color` स्टाइल गुण सेट करता है।
  final BorderTopColor? borderTopColor;
  /// [🇬🇧] Sets the CSS `border-top-left-radius` style property.
  ///
  /// [🇹🇷] CSS `border-top-left-radius` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-top-left-radius` स्टाइल गुण सेट करता है।
  final BorderTopLeftRadius? borderTopLeftRadius;
  /// [🇬🇧] Sets the CSS `border-top-right-radius` style property.
  ///
  /// [🇹🇷] CSS `border-top-right-radius` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-top-right-radius` स्टाइल गुण सेट करता है।
  final BorderTopRightRadius? borderTopRightRadius;
  /// [🇬🇧] Sets the CSS `border-top-style` style property.
  ///
  /// [🇹🇷] CSS `border-top-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-top-style` स्टाइल गुण सेट करता है।
  final BorderTopStyle? borderTopStyle;
  /// [🇬🇧] Sets the CSS `border-top-width` style property.
  ///
  /// [🇹🇷] CSS `border-top-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-top-width` स्टाइल गुण सेट करता है।
  final BorderTopWidth? borderTopWidth;
  /// [🇬🇧] Sets the CSS `border-width` style property.
  ///
  /// [🇹🇷] CSS `border-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `border-width` स्टाइल गुण सेट करता है।
  final BorderWidth? borderWidth;
  /// [🇬🇧] Sets the CSS `bottom` style property.
  ///
  /// [🇹🇷] CSS `bottom` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `bottom` स्टाइल गुण सेट करता है।
  final Bottom? bottom;
  /// [🇬🇧] Sets the CSS `box-align` style property.
  ///
  /// [🇹🇷] CSS `box-align` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `box-align` स्टाइल गुण सेट करता है।
  final BoxAlign? boxAlign;
  /// [🇬🇧] Sets the CSS `box-decoration-break` style property.
  ///
  /// [🇹🇷] CSS `box-decoration-break` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `box-decoration-break` स्टाइल गुण सेट करता है।
  final BoxDecorationBreak? boxDecorationBreak;
  /// [🇬🇧] Sets the CSS `box-direction` style property.
  ///
  /// [🇹🇷] CSS `box-direction` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `box-direction` स्टाइल गुण सेट करता है।
  final BoxDirection? boxDirection;
  /// [🇬🇧] Sets the CSS `box-flex` style property.
  ///
  /// [🇹🇷] CSS `box-flex` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `box-flex` स्टाइल गुण सेट करता है।
  final BoxFlex? boxFlex;
  /// [🇬🇧] Sets the CSS `box-flex-group` style property.
  ///
  /// [🇹🇷] CSS `box-flex-group` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `box-flex-group` स्टाइल गुण सेट करता है।
  final BoxFlexGroup? boxFlexGroup;
  /// [🇬🇧] Sets the CSS `box-lines` style property.
  ///
  /// [🇹🇷] CSS `box-lines` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `box-lines` स्टाइल गुण सेट करता है।
  final BoxLines? boxLines;
  /// [🇬🇧] Sets the CSS `box-ordinal-group` style property.
  ///
  /// [🇹🇷] CSS `box-ordinal-group` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `box-ordinal-group` स्टाइल गुण सेट करता है।
  final BoxOrdinalGroup? boxOrdinalGroup;
  /// [🇬🇧] Sets the CSS `box-orient` style property.
  ///
  /// [🇹🇷] CSS `box-orient` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `box-orient` स्टाइल गुण सेट करता है।
  final BoxOrient? boxOrient;
  /// [🇬🇧] Sets the CSS `box-pack` style property.
  ///
  /// [🇹🇷] CSS `box-pack` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `box-pack` स्टाइल गुण सेट करता है।
  final BoxPack? boxPack;
  /// [🇬🇧] Sets the CSS `box-shadow` style property.
  ///
  /// [🇹🇷] CSS `box-shadow` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `box-shadow` स्टाइल गुण सेट करता है।
  final BoxShadow? boxShadow;
  /// [🇬🇧] Sets the CSS `box-sizing` style property.
  ///
  /// [🇹🇷] CSS `box-sizing` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `box-sizing` स्टाइल गुण सेट करता है।
  final BoxSizing? boxSizing;
  /// [🇬🇧] Sets the CSS `break-after` style property.
  ///
  /// [🇹🇷] CSS `break-after` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `break-after` स्टाइल गुण सेट करता है।
  final BreakAfter? breakAfter;
  /// [🇬🇧] Sets the CSS `break-before` style property.
  ///
  /// [🇹🇷] CSS `break-before` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `break-before` स्टाइल गुण सेट करता है।
  final BreakBefore? breakBefore;
  /// [🇬🇧] Sets the CSS `break-inside` style property.
  ///
  /// [🇹🇷] CSS `break-inside` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `break-inside` स्टाइल गुण सेट करता है।
  final BreakInside? breakInside;
  /// [🇬🇧] Sets the CSS `caption-side` style property.
  ///
  /// [🇹🇷] CSS `caption-side` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `caption-side` स्टाइल गुण सेट करता है।
  final CaptionSide? captionSide;
  /// [🇬🇧] Sets the CSS `caret` style property.
  ///
  /// [🇹🇷] CSS `caret` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `caret` स्टाइल गुण सेट करता है।
  final Caret? caret;
  /// [🇬🇧] Sets the CSS `caret-animation` style property.
  ///
  /// [🇹🇷] CSS `caret-animation` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `caret-animation` स्टाइल गुण सेट करता है।
  final CaretAnimation? caretAnimation;
  /// [🇬🇧] Sets the CSS `caret-color` style property.
  ///
  /// [🇹🇷] CSS `caret-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `caret-color` स्टाइल गुण सेट करता है।
  final CaretColor? caretColor;
  /// [🇬🇧] Sets the CSS `caret-shape` style property.
  ///
  /// [🇹🇷] CSS `caret-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `caret-shape` स्टाइल गुण सेट करता है।
  final CaretShape? caretShape;
  /// [🇬🇧] Sets the CSS `clear` style property.
  ///
  /// [🇹🇷] CSS `clear` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `clear` स्टाइल गुण सेट करता है।
  final Clear? clear;
  /// [🇬🇧] Sets the CSS `clip` style property.
  ///
  /// [🇹🇷] CSS `clip` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `clip` स्टाइल गुण सेट करता है।
  final Clip? clip;
  /// [🇬🇧] Sets the CSS `clip-path` style property.
  ///
  /// [🇹🇷] CSS `clip-path` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `clip-path` स्टाइल गुण सेट करता है।
  final ClipPath? clipPath;
  /// [🇬🇧] Sets the CSS `clip-rule` style property.
  ///
  /// [🇹🇷] CSS `clip-rule` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `clip-rule` स्टाइल गुण सेट करता है।
  final ClipRule? clipRule;
  /// [🇬🇧] Sets the CSS `color` style property.
  ///
  /// [🇹🇷] CSS `color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `color` स्टाइल गुण सेट करता है।
  final Color? color;
  /// [🇬🇧] Sets the CSS `color-interpolation` style property.
  ///
  /// [🇹🇷] CSS `color-interpolation` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `color-interpolation` स्टाइल गुण सेट करता है।
  final ColorInterpolation? colorInterpolation;
  /// [🇬🇧] Sets the CSS `color-interpolation-filters` style property.
  ///
  /// [🇹🇷] CSS `color-interpolation-filters` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `color-interpolation-filters` स्टाइल गुण सेट करता है।
  final ColorInterpolationFilters? colorInterpolationFilters;
  /// [🇬🇧] Sets the CSS `color-scheme` style property.
  ///
  /// [🇹🇷] CSS `color-scheme` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `color-scheme` स्टाइल गुण सेट करता है।
  final ColorScheme? colorScheme;
  /// [🇬🇧] Sets the CSS `column-count` style property.
  ///
  /// [🇹🇷] CSS `column-count` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `column-count` स्टाइल गुण सेट करता है।
  final ColumnCount? columnCount;
  /// [🇬🇧] Sets the CSS `column-fill` style property.
  ///
  /// [🇹🇷] CSS `column-fill` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `column-fill` स्टाइल गुण सेट करता है।
  final ColumnFill? columnFill;
  /// [🇬🇧] Sets the CSS `column-gap` style property.
  ///
  /// [🇹🇷] CSS `column-gap` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `column-gap` स्टाइल गुण सेट करता है।
  final ColumnGap? columnGap;
  /// [🇬🇧] Sets the CSS `column-height` style property.
  ///
  /// [🇹🇷] CSS `column-height` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `column-height` स्टाइल गुण सेट करता है।
  final ColumnHeight? columnHeight;
  /// [🇬🇧] Sets the CSS `column-rule` style property.
  ///
  /// [🇹🇷] CSS `column-rule` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `column-rule` स्टाइल गुण सेट करता है।
  final ColumnRule? columnRule;
  /// [🇬🇧] Sets the CSS `column-rule-color` style property.
  ///
  /// [🇹🇷] CSS `column-rule-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `column-rule-color` स्टाइल गुण सेट करता है।
  final ColumnRuleColor? columnRuleColor;
  /// [🇬🇧] Sets the CSS `column-rule-style` style property.
  ///
  /// [🇹🇷] CSS `column-rule-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `column-rule-style` स्टाइल गुण सेट करता है।
  final ColumnRuleStyle? columnRuleStyle;
  /// [🇬🇧] Sets the CSS `column-rule-width` style property.
  ///
  /// [🇹🇷] CSS `column-rule-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `column-rule-width` स्टाइल गुण सेट करता है।
  final ColumnRuleWidth? columnRuleWidth;
  /// [🇬🇧] Sets the CSS `column-span` style property.
  ///
  /// [🇹🇷] CSS `column-span` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `column-span` स्टाइल गुण सेट करता है।
  final ColumnSpan? columnSpan;
  /// [🇬🇧] Sets the CSS `column-width` style property.
  ///
  /// [🇹🇷] CSS `column-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `column-width` स्टाइल गुण सेट करता है।
  final ColumnWidth? columnWidth;
  /// [🇬🇧] Sets the CSS `column-wrap` style property.
  ///
  /// [🇹🇷] CSS `column-wrap` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `column-wrap` स्टाइल गुण सेट करता है।
  final ColumnWrap? columnWrap;
  /// [🇬🇧] Sets the CSS `columns` style property.
  ///
  /// [🇹🇷] CSS `columns` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `columns` स्टाइल गुण सेट करता है।
  final Columns? columns;
  /// [🇬🇧] Sets the CSS `contain` style property.
  ///
  /// [🇹🇷] CSS `contain` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `contain` स्टाइल गुण सेट करता है।
  final Contain? contain;
  /// [🇬🇧] Sets the CSS `contain-intrinsic-block-size` style property.
  ///
  /// [🇹🇷] CSS `contain-intrinsic-block-size` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `contain-intrinsic-block-size` स्टाइल गुण सेट करता है।
  final ContainIntrinsicBlockSize? containIntrinsicBlockSize;
  /// [🇬🇧] Sets the CSS `contain-intrinsic-height` style property.
  ///
  /// [🇹🇷] CSS `contain-intrinsic-height` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `contain-intrinsic-height` स्टाइल गुण सेट करता है।
  final ContainIntrinsicHeight? containIntrinsicHeight;
  /// [🇬🇧] Sets the CSS `contain-intrinsic-inline-size` style property.
  ///
  /// [🇹🇷] CSS `contain-intrinsic-inline-size` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `contain-intrinsic-inline-size` स्टाइल गुण सेट करता है।
  final ContainIntrinsicInlineSize? containIntrinsicInlineSize;
  /// [🇬🇧] Sets the CSS `contain-intrinsic-size` style property.
  ///
  /// [🇹🇷] CSS `contain-intrinsic-size` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `contain-intrinsic-size` स्टाइल गुण सेट करता है।
  final ContainIntrinsicSize? containIntrinsicSize;
  /// [🇬🇧] Sets the CSS `contain-intrinsic-width` style property.
  ///
  /// [🇹🇷] CSS `contain-intrinsic-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `contain-intrinsic-width` स्टाइल गुण सेट करता है।
  final ContainIntrinsicWidth? containIntrinsicWidth;
  /// [🇬🇧] Sets the CSS `container` style property.
  ///
  /// [🇹🇷] CSS `container` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `container` स्टाइल गुण सेट करता है।
  final Container? container;
  /// [🇬🇧] Sets the CSS `container-name` style property.
  ///
  /// [🇹🇷] CSS `container-name` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `container-name` स्टाइल गुण सेट करता है।
  final ContainerName? containerName;
  /// [🇬🇧] Sets the CSS `container-type` style property.
  ///
  /// [🇹🇷] CSS `container-type` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `container-type` स्टाइल गुण सेट करता है।
  final ContainerType? containerType;
  /// [🇬🇧] Sets the CSS `content` style property.
  ///
  /// [🇹🇷] CSS `content` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `content` स्टाइल गुण सेट करता है।
  final Content? content;
  /// [🇬🇧] Sets the CSS `content-visibility` style property.
  ///
  /// [🇹🇷] CSS `content-visibility` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `content-visibility` स्टाइल गुण सेट करता है।
  final ContentVisibility? contentVisibility;
  /// [🇬🇧] Sets the CSS `corner-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-shape` स्टाइल गुण सेट करता है।
  final CornerShape? cornerShape;
  /// [🇬🇧] Sets the CSS `corner-block-end-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-block-end-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-block-end-shape` स्टाइल गुण सेट करता है।
  final CornerBlockEndShape? cornerBlockEndShape;
  /// [🇬🇧] Sets the CSS `corner-block-start-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-block-start-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-block-start-shape` स्टाइल गुण सेट करता है।
  final CornerBlockStartShape? cornerBlockStartShape;
  /// [🇬🇧] Sets the CSS `corner-bottom-left-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-bottom-left-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-bottom-left-shape` स्टाइल गुण सेट करता है।
  final CornerBottomLeftShape? cornerBottomLeftShape;
  /// [🇬🇧] Sets the CSS `corner-bottom-right-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-bottom-right-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-bottom-right-shape` स्टाइल गुण सेट करता है।
  final CornerBottomRightShape? cornerBottomRightShape;
  /// [🇬🇧] Sets the CSS `corner-bottom-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-bottom-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-bottom-shape` स्टाइल गुण सेट करता है।
  final CornerBottomShape? cornerBottomShape;
  /// [🇬🇧] Sets the CSS `corner-end-end-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-end-end-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-end-end-shape` स्टाइल गुण सेट करता है।
  final CornerEndEndShape? cornerEndEndShape;
  /// [🇬🇧] Sets the CSS `corner-end-start-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-end-start-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-end-start-shape` स्टाइल गुण सेट करता है।
  final CornerEndStartShape? cornerEndStartShape;
  /// [🇬🇧] Sets the CSS `corner-inline-end-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-inline-end-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-inline-end-shape` स्टाइल गुण सेट करता है।
  final CornerInlineEndShape? cornerInlineEndShape;
  /// [🇬🇧] Sets the CSS `corner-inline-start-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-inline-start-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-inline-start-shape` स्टाइल गुण सेट करता है।
  final CornerInlineStartShape? cornerInlineStartShape;
  /// [🇬🇧] Sets the CSS `corner-left-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-left-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-left-shape` स्टाइल गुण सेट करता है।
  final CornerLeftShape? cornerLeftShape;
  /// [🇬🇧] Sets the CSS `corner-right-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-right-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-right-shape` स्टाइल गुण सेट करता है।
  final CornerRightShape? cornerRightShape;
  /// [🇬🇧] Sets the CSS `corner-start-end-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-start-end-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-start-end-shape` स्टाइल गुण सेट करता है।
  final CornerStartEndShape? cornerStartEndShape;
  /// [🇬🇧] Sets the CSS `corner-start-start-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-start-start-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-start-start-shape` स्टाइल गुण सेट करता है।
  final CornerStartStartShape? cornerStartStartShape;
  /// [🇬🇧] Sets the CSS `corner-top-left-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-top-left-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-top-left-shape` स्टाइल गुण सेट करता है।
  final CornerTopLeftShape? cornerTopLeftShape;
  /// [🇬🇧] Sets the CSS `corner-top-right-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-top-right-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-top-right-shape` स्टाइल गुण सेट करता है।
  final CornerTopRightShape? cornerTopRightShape;
  /// [🇬🇧] Sets the CSS `corner-top-shape` style property.
  ///
  /// [🇹🇷] CSS `corner-top-shape` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `corner-top-shape` स्टाइल गुण सेट करता है।
  final CornerTopShape? cornerTopShape;
  /// [🇬🇧] Sets the CSS `counter-increment` style property.
  ///
  /// [🇹🇷] CSS `counter-increment` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `counter-increment` स्टाइल गुण सेट करता है।
  final CounterIncrement? counterIncrement;
  /// [🇬🇧] Sets the CSS `counter-reset` style property.
  ///
  /// [🇹🇷] CSS `counter-reset` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `counter-reset` स्टाइल गुण सेट करता है।
  final CounterReset? counterReset;
  /// [🇬🇧] Sets the CSS `counter-set` style property.
  ///
  /// [🇹🇷] CSS `counter-set` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `counter-set` स्टाइल गुण सेट करता है।
  final CounterSet? counterSet;
  /// [🇬🇧] Sets the CSS `cursor` style property.
  ///
  /// [🇹🇷] CSS `cursor` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `cursor` स्टाइल गुण सेट करता है।
  final Cursor? cursor;
  /// [🇬🇧] Sets the CSS `cx` style property.
  ///
  /// [🇹🇷] CSS `cx` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `cx` स्टाइल गुण सेट करता है।
  final Cx? cx;
  /// [🇬🇧] Sets the CSS `cy` style property.
  ///
  /// [🇹🇷] CSS `cy` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `cy` स्टाइल गुण सेट करता है।
  final Cy? cy;
  /// [🇬🇧] Sets the CSS `d` style property.
  ///
  /// [🇹🇷] CSS `d` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `d` स्टाइल गुण सेट करता है।
  final D? d;
  /// [🇬🇧] Sets the CSS `direction` style property.
  ///
  /// [🇹🇷] CSS `direction` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `direction` स्टाइल गुण सेट करता है।
  final Direction? direction;
  /// [🇬🇧] Sets the CSS `display` style property.
  ///
  /// [🇹🇷] CSS `display` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `display` स्टाइल गुण सेट करता है।
  final Display? display;
  /// [🇬🇧] Sets the CSS `dominant-baseline` style property.
  ///
  /// [🇹🇷] CSS `dominant-baseline` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `dominant-baseline` स्टाइल गुण सेट करता है।
  final DominantBaseline? dominantBaseline;
  /// [🇬🇧] Sets the CSS `dynamic-range-limit` style property.
  ///
  /// [🇹🇷] CSS `dynamic-range-limit` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `dynamic-range-limit` स्टाइल गुण सेट करता है।
  final DynamicRangeLimit? dynamicRangeLimit;
  /// [🇬🇧] Sets the CSS `empty-cells` style property.
  ///
  /// [🇹🇷] CSS `empty-cells` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `empty-cells` स्टाइल गुण सेट करता है।
  final EmptyCells? emptyCells;
  /// [🇬🇧] Sets the CSS `field-sizing` style property.
  ///
  /// [🇹🇷] CSS `field-sizing` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `field-sizing` स्टाइल गुण सेट करता है।
  final FieldSizing? fieldSizing;
  /// [🇬🇧] Sets the CSS `fill` style property.
  ///
  /// [🇹🇷] CSS `fill` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `fill` स्टाइल गुण सेट करता है।
  final Fill? fill;
  /// [🇬🇧] Sets the CSS `fill-opacity` style property.
  ///
  /// [🇹🇷] CSS `fill-opacity` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `fill-opacity` स्टाइल गुण सेट करता है।
  final FillOpacity? fillOpacity;
  /// [🇬🇧] Sets the CSS `fill-rule` style property.
  ///
  /// [🇹🇷] CSS `fill-rule` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `fill-rule` स्टाइल गुण सेट करता है।
  final FillRule? fillRule;
  /// [🇬🇧] Sets the CSS `filter` style property.
  ///
  /// [🇹🇷] CSS `filter` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `filter` स्टाइल गुण सेट करता है।
  final Filter? filter;
  /// [🇬🇧] Sets the CSS `flex` style property.
  ///
  /// [🇹🇷] CSS `flex` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `flex` स्टाइल गुण सेट करता है।
  final Flex? flex;
  /// [🇬🇧] Sets the CSS `flex-basis` style property.
  ///
  /// [🇹🇷] CSS `flex-basis` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `flex-basis` स्टाइल गुण सेट करता है।
  final FlexBasis? flexBasis;
  /// [🇬🇧] Sets the CSS `flex-direction` style property.
  ///
  /// [🇹🇷] CSS `flex-direction` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `flex-direction` स्टाइल गुण सेट करता है।
  final FlexDirection? flexDirection;
  /// [🇬🇧] Sets the CSS `flex-flow` style property.
  ///
  /// [🇹🇷] CSS `flex-flow` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `flex-flow` स्टाइल गुण सेट करता है।
  final FlexFlow? flexFlow;
  /// [🇬🇧] Sets the CSS `flex-grow` style property.
  ///
  /// [🇹🇷] CSS `flex-grow` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `flex-grow` स्टाइल गुण सेट करता है।
  final FlexGrow? flexGrow;
  /// [🇬🇧] Sets the CSS `flex-shrink` style property.
  ///
  /// [🇹🇷] CSS `flex-shrink` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `flex-shrink` स्टाइल गुण सेट करता है।
  final FlexShrink? flexShrink;
  /// [🇬🇧] Sets the CSS `flex-wrap` style property.
  ///
  /// [🇹🇷] CSS `flex-wrap` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `flex-wrap` स्टाइल गुण सेट करता है।
  final FlexWrap? flexWrap;
  /// [🇬🇧] Sets the CSS `float` style property.
  ///
  /// [🇹🇷] CSS `float` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `float` स्टाइल गुण सेट करता है।
  final Float? float;
  /// [🇬🇧] Sets the CSS `flood-color` style property.
  ///
  /// [🇹🇷] CSS `flood-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `flood-color` स्टाइल गुण सेट करता है।
  final FloodColor? floodColor;
  /// [🇬🇧] Sets the CSS `flood-opacity` style property.
  ///
  /// [🇹🇷] CSS `flood-opacity` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `flood-opacity` स्टाइल गुण सेट करता है।
  final FloodOpacity? floodOpacity;
  /// [🇬🇧] Sets the CSS `font` style property.
  ///
  /// [🇹🇷] CSS `font` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font` स्टाइल गुण सेट करता है।
  final Font? font;
  /// [🇬🇧] Sets the CSS `font-family` style property.
  ///
  /// [🇹🇷] CSS `font-family` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-family` स्टाइल गुण सेट करता है।
  final FontFamily? fontFamily;
  /// [🇬🇧] Sets the CSS `font-feature-settings` style property.
  ///
  /// [🇹🇷] CSS `font-feature-settings` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-feature-settings` स्टाइल गुण सेट करता है।
  final FontFeatureSettings? fontFeatureSettings;
  /// [🇬🇧] Sets the CSS `font-kerning` style property.
  ///
  /// [🇹🇷] CSS `font-kerning` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-kerning` स्टाइल गुण सेट करता है।
  final FontKerning? fontKerning;
  /// [🇬🇧] Sets the CSS `font-language-override` style property.
  ///
  /// [🇹🇷] CSS `font-language-override` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-language-override` स्टाइल गुण सेट करता है।
  final FontLanguageOverride? fontLanguageOverride;
  /// [🇬🇧] Sets the CSS `font-optical-sizing` style property.
  ///
  /// [🇹🇷] CSS `font-optical-sizing` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-optical-sizing` स्टाइल गुण सेट करता है।
  final FontOpticalSizing? fontOpticalSizing;
  /// [🇬🇧] Sets the CSS `font-palette` style property.
  ///
  /// [🇹🇷] CSS `font-palette` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-palette` स्टाइल गुण सेट करता है।
  final FontPalette? fontPalette;
  /// [🇬🇧] Sets the CSS `font-size` style property.
  ///
  /// [🇹🇷] CSS `font-size` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-size` स्टाइल गुण सेट करता है।
  final FontSize? fontSize;
  /// [🇬🇧] Sets the CSS `font-size-adjust` style property.
  ///
  /// [🇹🇷] CSS `font-size-adjust` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-size-adjust` स्टाइल गुण सेट करता है।
  final FontSizeAdjust? fontSizeAdjust;
  /// [🇬🇧] Sets the CSS `font-smooth` style property.
  ///
  /// [🇹🇷] CSS `font-smooth` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-smooth` स्टाइल गुण सेट करता है।
  final FontSmooth? fontSmooth;
  /// [🇬🇧] Sets the CSS `font-stretch` style property.
  ///
  /// [🇹🇷] CSS `font-stretch` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-stretch` स्टाइल गुण सेट करता है।
  final FontStretch? fontStretch;
  /// [🇬🇧] Sets the CSS `font-style` style property.
  ///
  /// [🇹🇷] CSS `font-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-style` स्टाइल गुण सेट करता है।
  final FontStyle? fontStyle;
  /// [🇬🇧] Sets the CSS `font-synthesis` style property.
  ///
  /// [🇹🇷] CSS `font-synthesis` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-synthesis` स्टाइल गुण सेट करता है।
  final FontSynthesis? fontSynthesis;
  /// [🇬🇧] Sets the CSS `font-synthesis-position` style property.
  ///
  /// [🇹🇷] CSS `font-synthesis-position` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-synthesis-position` स्टाइल गुण सेट करता है।
  final FontSynthesisPosition? fontSynthesisPosition;
  /// [🇬🇧] Sets the CSS `font-synthesis-small-caps` style property.
  ///
  /// [🇹🇷] CSS `font-synthesis-small-caps` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-synthesis-small-caps` स्टाइल गुण सेट करता है।
  final FontSynthesisSmallCaps? fontSynthesisSmallCaps;
  /// [🇬🇧] Sets the CSS `font-synthesis-style` style property.
  ///
  /// [🇹🇷] CSS `font-synthesis-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-synthesis-style` स्टाइल गुण सेट करता है।
  final FontSynthesisStyle? fontSynthesisStyle;
  /// [🇬🇧] Sets the CSS `font-synthesis-weight` style property.
  ///
  /// [🇹🇷] CSS `font-synthesis-weight` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-synthesis-weight` स्टाइल गुण सेट करता है।
  final FontSynthesisWeight? fontSynthesisWeight;
  /// [🇬🇧] Sets the CSS `font-variant` style property.
  ///
  /// [🇹🇷] CSS `font-variant` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-variant` स्टाइल गुण सेट करता है।
  final FontVariant? fontVariant;
  /// [🇬🇧] Sets the CSS `font-variant-alternates` style property.
  ///
  /// [🇹🇷] CSS `font-variant-alternates` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-variant-alternates` स्टाइल गुण सेट करता है।
  final FontVariantAlternates? fontVariantAlternates;
  /// [🇬🇧] Sets the CSS `font-variant-caps` style property.
  ///
  /// [🇹🇷] CSS `font-variant-caps` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-variant-caps` स्टाइल गुण सेट करता है।
  final FontVariantCaps? fontVariantCaps;
  /// [🇬🇧] Sets the CSS `font-variant-east-asian` style property.
  ///
  /// [🇹🇷] CSS `font-variant-east-asian` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-variant-east-asian` स्टाइल गुण सेट करता है।
  final FontVariantEastAsian? fontVariantEastAsian;
  /// [🇬🇧] Sets the CSS `font-variant-emoji` style property.
  ///
  /// [🇹🇷] CSS `font-variant-emoji` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-variant-emoji` स्टाइल गुण सेट करता है।
  final FontVariantEmoji? fontVariantEmoji;
  /// [🇬🇧] Sets the CSS `font-variant-ligatures` style property.
  ///
  /// [🇹🇷] CSS `font-variant-ligatures` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-variant-ligatures` स्टाइल गुण सेट करता है।
  final FontVariantLigatures? fontVariantLigatures;
  /// [🇬🇧] Sets the CSS `font-variant-numeric` style property.
  ///
  /// [🇹🇷] CSS `font-variant-numeric` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-variant-numeric` स्टाइल गुण सेट करता है।
  final FontVariantNumeric? fontVariantNumeric;
  /// [🇬🇧] Sets the CSS `font-variant-position` style property.
  ///
  /// [🇹🇷] CSS `font-variant-position` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-variant-position` स्टाइल गुण सेट करता है।
  final FontVariantPosition? fontVariantPosition;
  /// [🇬🇧] Sets the CSS `font-variation-settings` style property.
  ///
  /// [🇹🇷] CSS `font-variation-settings` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-variation-settings` स्टाइल गुण सेट करता है।
  final FontVariationSettings? fontVariationSettings;
  /// [🇬🇧] Sets the CSS `font-weight` style property.
  ///
  /// [🇹🇷] CSS `font-weight` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-weight` स्टाइल गुण सेट करता है।
  final FontWeight? fontWeight;
  /// [🇬🇧] Sets the CSS `font-width` style property.
  ///
  /// [🇹🇷] CSS `font-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `font-width` स्टाइल गुण सेट करता है।
  final FontWidth? fontWidth;
  /// [🇬🇧] Sets the CSS `forced-color-adjust` style property.
  ///
  /// [🇹🇷] CSS `forced-color-adjust` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `forced-color-adjust` स्टाइल गुण सेट करता है।
  final ForcedColorAdjust? forcedColorAdjust;
  /// [🇬🇧] Sets the CSS `gap` style property.
  ///
  /// [🇹🇷] CSS `gap` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `gap` स्टाइल गुण सेट करता है।
  final Gap? gap;
  /// [🇬🇧] Sets the CSS `grid` style property.
  ///
  /// [🇹🇷] CSS `grid` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid` स्टाइल गुण सेट करता है।
  final Grid? grid;
  /// [🇬🇧] Sets the CSS `grid-area` style property.
  ///
  /// [🇹🇷] CSS `grid-area` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid-area` स्टाइल गुण सेट करता है।
  final GridArea? gridArea;
  /// [🇬🇧] Sets the CSS `grid-auto-columns` style property.
  ///
  /// [🇹🇷] CSS `grid-auto-columns` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid-auto-columns` स्टाइल गुण सेट करता है।
  final GridAutoColumns? gridAutoColumns;
  /// [🇬🇧] Sets the CSS `grid-auto-flow` style property.
  ///
  /// [🇹🇷] CSS `grid-auto-flow` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid-auto-flow` स्टाइल गुण सेट करता है।
  final GridAutoFlow? gridAutoFlow;
  /// [🇬🇧] Sets the CSS `grid-auto-rows` style property.
  ///
  /// [🇹🇷] CSS `grid-auto-rows` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid-auto-rows` स्टाइल गुण सेट करता है।
  final GridAutoRows? gridAutoRows;
  /// [🇬🇧] Sets the CSS `grid-column` style property.
  ///
  /// [🇹🇷] CSS `grid-column` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid-column` स्टाइल गुण सेट करता है।
  final GridColumn? gridColumn;
  /// [🇬🇧] Sets the CSS `grid-column-end` style property.
  ///
  /// [🇹🇷] CSS `grid-column-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid-column-end` स्टाइल गुण सेट करता है।
  final GridColumnEnd? gridColumnEnd;
  /// [🇬🇧] Sets the CSS `grid-column-start` style property.
  ///
  /// [🇹🇷] CSS `grid-column-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid-column-start` स्टाइल गुण सेट करता है।
  final GridColumnStart? gridColumnStart;
  /// [🇬🇧] Sets the CSS `grid-row` style property.
  ///
  /// [🇹🇷] CSS `grid-row` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid-row` स्टाइल गुण सेट करता है।
  final GridRow? gridRow;
  /// [🇬🇧] Sets the CSS `grid-row-end` style property.
  ///
  /// [🇹🇷] CSS `grid-row-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid-row-end` स्टाइल गुण सेट करता है।
  final GridRowEnd? gridRowEnd;
  /// [🇬🇧] Sets the CSS `grid-row-start` style property.
  ///
  /// [🇹🇷] CSS `grid-row-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid-row-start` स्टाइल गुण सेट करता है।
  final GridRowStart? gridRowStart;
  /// [🇬🇧] Sets the CSS `grid-template` style property.
  ///
  /// [🇹🇷] CSS `grid-template` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid-template` स्टाइल गुण सेट करता है।
  final GridTemplate? gridTemplate;
  /// [🇬🇧] Sets the CSS `grid-template-areas` style property.
  ///
  /// [🇹🇷] CSS `grid-template-areas` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid-template-areas` स्टाइल गुण सेट करता है।
  final GridTemplateAreas? gridTemplateAreas;
  /// [🇬🇧] Sets the CSS `grid-template-columns` style property.
  ///
  /// [🇹🇷] CSS `grid-template-columns` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid-template-columns` स्टाइल गुण सेट करता है।
  final GridTemplateColumns? gridTemplateColumns;
  /// [🇬🇧] Sets the CSS `grid-template-rows` style property.
  ///
  /// [🇹🇷] CSS `grid-template-rows` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `grid-template-rows` स्टाइल गुण सेट करता है।
  final GridTemplateRows? gridTemplateRows;
  /// [🇬🇧] Sets the CSS `hanging-punctuation` style property.
  ///
  /// [🇹🇷] CSS `hanging-punctuation` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `hanging-punctuation` स्टाइल गुण सेट करता है।
  final HangingPunctuation? hangingPunctuation;
  /// [🇬🇧] Sets the CSS `height` style property.
  ///
  /// [🇹🇷] CSS `height` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `height` स्टाइल गुण सेट करता है।
  final Height? height;
  /// [🇬🇧] Sets the CSS `hyphenate-character` style property.
  ///
  /// [🇹🇷] CSS `hyphenate-character` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `hyphenate-character` स्टाइल गुण सेट करता है।
  final HyphenateCharacter? hyphenateCharacter;
  /// [🇬🇧] Sets the CSS `hyphenate-limit-chars` style property.
  ///
  /// [🇹🇷] CSS `hyphenate-limit-chars` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `hyphenate-limit-chars` स्टाइल गुण सेट करता है।
  final HyphenateLimitChars? hyphenateLimitChars;
  /// [🇬🇧] Sets the CSS `hyphenate-limit-lines` style property.
  ///
  /// [🇹🇷] CSS `hyphenate-limit-lines` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `hyphenate-limit-lines` स्टाइल गुण सेट करता है।
  final HyphenateLimitLines? hyphenateLimitLines;
  /// [🇬🇧] Sets the CSS `hyphens` style property.
  ///
  /// [🇹🇷] CSS `hyphens` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `hyphens` स्टाइल गुण सेट करता है।
  final Hyphens? hyphens;
  /// [🇬🇧] Sets the CSS `image-orientation` style property.
  ///
  /// [🇹🇷] CSS `image-orientation` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `image-orientation` स्टाइल गुण सेट करता है।
  final ImageOrientation? imageOrientation;
  /// [🇬🇧] Sets the CSS `image-rendering` style property.
  ///
  /// [🇹🇷] CSS `image-rendering` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `image-rendering` स्टाइल गुण सेट करता है।
  final ImageRendering? imageRendering;
  /// [🇬🇧] Sets the CSS `image-resolution` style property.
  ///
  /// [🇹🇷] CSS `image-resolution` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `image-resolution` स्टाइल गुण सेट करता है।
  final ImageResolution? imageResolution;
  /// [🇬🇧] Sets the CSS `initial-letter` style property.
  ///
  /// [🇹🇷] CSS `initial-letter` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `initial-letter` स्टाइल गुण सेट करता है।
  final InitialLetter? initialLetter;
  /// [🇬🇧] Sets the CSS `inline-size` style property.
  ///
  /// [🇹🇷] CSS `inline-size` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `inline-size` स्टाइल गुण सेट करता है।
  final InlineSize? inlineSize;
  /// [🇬🇧] Sets the CSS `inset` style property.
  ///
  /// [🇹🇷] CSS `inset` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `inset` स्टाइल गुण सेट करता है।
  final Inset? inset;
  /// [🇬🇧] Sets the CSS `inset-block` style property.
  ///
  /// [🇹🇷] CSS `inset-block` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `inset-block` स्टाइल गुण सेट करता है।
  final InsetBlock? insetBlock;
  /// [🇬🇧] Sets the CSS `inset-block-end` style property.
  ///
  /// [🇹🇷] CSS `inset-block-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `inset-block-end` स्टाइल गुण सेट करता है।
  final InsetBlockEnd? insetBlockEnd;
  /// [🇬🇧] Sets the CSS `inset-block-start` style property.
  ///
  /// [🇹🇷] CSS `inset-block-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `inset-block-start` स्टाइल गुण सेट करता है।
  final InsetBlockStart? insetBlockStart;
  /// [🇬🇧] Sets the CSS `inset-inline` style property.
  ///
  /// [🇹🇷] CSS `inset-inline` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `inset-inline` स्टाइल गुण सेट करता है।
  final InsetInline? insetInline;
  /// [🇬🇧] Sets the CSS `inset-inline-end` style property.
  ///
  /// [🇹🇷] CSS `inset-inline-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `inset-inline-end` स्टाइल गुण सेट करता है।
  final InsetInlineEnd? insetInlineEnd;
  /// [🇬🇧] Sets the CSS `inset-inline-start` style property.
  ///
  /// [🇹🇷] CSS `inset-inline-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `inset-inline-start` स्टाइल गुण सेट करता है।
  final InsetInlineStart? insetInlineStart;
  /// [🇬🇧] Sets the CSS `interactivity` style property.
  ///
  /// [🇹🇷] CSS `interactivity` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `interactivity` स्टाइल गुण सेट करता है।
  final Interactivity? interactivity;
  /// [🇬🇧] Sets the CSS `interest-delay` style property.
  ///
  /// [🇹🇷] CSS `interest-delay` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `interest-delay` स्टाइल गुण सेट करता है।
  final InterestDelay? interestDelay;
  /// [🇬🇧] Sets the CSS `interest-delay-end` style property.
  ///
  /// [🇹🇷] CSS `interest-delay-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `interest-delay-end` स्टाइल गुण सेट करता है।
  final InterestDelayEnd? interestDelayEnd;
  /// [🇬🇧] Sets the CSS `interest-delay-start` style property.
  ///
  /// [🇹🇷] CSS `interest-delay-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `interest-delay-start` स्टाइल गुण सेट करता है।
  final InterestDelayStart? interestDelayStart;
  /// [🇬🇧] Sets the CSS `interpolate-size` style property.
  ///
  /// [🇹🇷] CSS `interpolate-size` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `interpolate-size` स्टाइल गुण सेट करता है।
  final InterpolateSize? interpolateSize;
  /// [🇬🇧] Sets the CSS `isolation` style property.
  ///
  /// [🇹🇷] CSS `isolation` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `isolation` स्टाइल गुण सेट करता है।
  final Isolation? isolation;
  /// [🇬🇧] Sets the CSS `justify-content` style property.
  ///
  /// [🇹🇷] CSS `justify-content` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `justify-content` स्टाइल गुण सेट करता है।
  final JustifyContent? justifyContent;
  /// [🇬🇧] Sets the CSS `justify-items` style property.
  ///
  /// [🇹🇷] CSS `justify-items` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `justify-items` स्टाइल गुण सेट करता है।
  final JustifyItems? justifyItems;
  /// [🇬🇧] Sets the CSS `justify-self` style property.
  ///
  /// [🇹🇷] CSS `justify-self` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `justify-self` स्टाइल गुण सेट करता है।
  final JustifySelf? justifySelf;
  /// [🇬🇧] Sets the CSS `left` style property.
  ///
  /// [🇹🇷] CSS `left` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `left` स्टाइल गुण सेट करता है।
  final Left? left;
  /// [🇬🇧] Sets the CSS `letter-spacing` style property.
  ///
  /// [🇹🇷] CSS `letter-spacing` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `letter-spacing` स्टाइल गुण सेट करता है।
  final LetterSpacing? letterSpacing;
  /// [🇬🇧] Sets the CSS `lighting-color` style property.
  ///
  /// [🇹🇷] CSS `lighting-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `lighting-color` स्टाइल गुण सेट करता है।
  final LightingColor? lightingColor;
  /// [🇬🇧] Sets the CSS `line-break` style property.
  ///
  /// [🇹🇷] CSS `line-break` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `line-break` स्टाइल गुण सेट करता है।
  final LineBreak? lineBreak;
  /// [🇬🇧] Sets the CSS `line-clamp` style property.
  ///
  /// [🇹🇷] CSS `line-clamp` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `line-clamp` स्टाइल गुण सेट करता है।
  final LineClamp? lineClamp;
  /// [🇬🇧] Sets the CSS `line-height` style property.
  ///
  /// [🇹🇷] CSS `line-height` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `line-height` स्टाइल गुण सेट करता है।
  final LineHeight? lineHeight;
  /// [🇬🇧] Sets the CSS `line-height-step` style property.
  ///
  /// [🇹🇷] CSS `line-height-step` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `line-height-step` स्टाइल गुण सेट करता है।
  final LineHeightStep? lineHeightStep;
  /// [🇬🇧] Sets the CSS `list-style` style property.
  ///
  /// [🇹🇷] CSS `list-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `list-style` स्टाइल गुण सेट करता है।
  final ListStyle? listStyle;
  /// [🇬🇧] Sets the CSS `list-style-image` style property.
  ///
  /// [🇹🇷] CSS `list-style-image` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `list-style-image` स्टाइल गुण सेट करता है।
  final ListStyleImage? listStyleImage;
  /// [🇬🇧] Sets the CSS `list-style-position` style property.
  ///
  /// [🇹🇷] CSS `list-style-position` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `list-style-position` स्टाइल गुण सेट करता है।
  final ListStylePosition? listStylePosition;
  /// [🇬🇧] Sets the CSS `list-style-type` style property.
  ///
  /// [🇹🇷] CSS `list-style-type` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `list-style-type` स्टाइल गुण सेट करता है।
  final ListStyleType? listStyleType;
  /// [🇬🇧] Sets the CSS `margin` style property.
  ///
  /// [🇹🇷] CSS `margin` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `margin` स्टाइल गुण सेट करता है।
  final Margin? margin;
  /// [🇬🇧] Sets the CSS `margin-block` style property.
  ///
  /// [🇹🇷] CSS `margin-block` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `margin-block` स्टाइल गुण सेट करता है।
  final MarginBlock? marginBlock;
  /// [🇬🇧] Sets the CSS `margin-block-end` style property.
  ///
  /// [🇹🇷] CSS `margin-block-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `margin-block-end` स्टाइल गुण सेट करता है।
  final MarginBlockEnd? marginBlockEnd;
  /// [🇬🇧] Sets the CSS `margin-block-start` style property.
  ///
  /// [🇹🇷] CSS `margin-block-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `margin-block-start` स्टाइल गुण सेट करता है।
  final MarginBlockStart? marginBlockStart;
  /// [🇬🇧] Sets the CSS `margin-bottom` style property.
  ///
  /// [🇹🇷] CSS `margin-bottom` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `margin-bottom` स्टाइल गुण सेट करता है।
  final MarginBottom? marginBottom;
  /// [🇬🇧] Sets the CSS `margin-inline` style property.
  ///
  /// [🇹🇷] CSS `margin-inline` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `margin-inline` स्टाइल गुण सेट करता है।
  final MarginInline? marginInline;
  /// [🇬🇧] Sets the CSS `margin-inline-end` style property.
  ///
  /// [🇹🇷] CSS `margin-inline-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `margin-inline-end` स्टाइल गुण सेट करता है।
  final MarginInlineEnd? marginInlineEnd;
  /// [🇬🇧] Sets the CSS `margin-inline-start` style property.
  ///
  /// [🇹🇷] CSS `margin-inline-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `margin-inline-start` स्टाइल गुण सेट करता है।
  final MarginInlineStart? marginInlineStart;
  /// [🇬🇧] Sets the CSS `margin-left` style property.
  ///
  /// [🇹🇷] CSS `margin-left` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `margin-left` स्टाइल गुण सेट करता है।
  final MarginLeft? marginLeft;
  /// [🇬🇧] Sets the CSS `margin-right` style property.
  ///
  /// [🇹🇷] CSS `margin-right` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `margin-right` स्टाइल गुण सेट करता है।
  final MarginRight? marginRight;
  /// [🇬🇧] Sets the CSS `margin-top` style property.
  ///
  /// [🇹🇷] CSS `margin-top` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `margin-top` स्टाइल गुण सेट करता है।
  final MarginTop? marginTop;
  /// [🇬🇧] Sets the CSS `margin-trim` style property.
  ///
  /// [🇹🇷] CSS `margin-trim` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `margin-trim` स्टाइल गुण सेट करता है।
  final MarginTrim? marginTrim;
  /// [🇬🇧] Sets the CSS `marker` style property.
  ///
  /// [🇹🇷] CSS `marker` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `marker` स्टाइल गुण सेट करता है।
  final Marker? marker;
  /// [🇬🇧] Sets the CSS `marker-end` style property.
  ///
  /// [🇹🇷] CSS `marker-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `marker-end` स्टाइल गुण सेट करता है।
  final MarkerEnd? markerEnd;
  /// [🇬🇧] Sets the CSS `marker-mid` style property.
  ///
  /// [🇹🇷] CSS `marker-mid` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `marker-mid` स्टाइल गुण सेट करता है।
  final MarkerMid? markerMid;
  /// [🇬🇧] Sets the CSS `marker-start` style property.
  ///
  /// [🇹🇷] CSS `marker-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `marker-start` स्टाइल गुण सेट करता है।
  final MarkerStart? markerStart;
  /// [🇬🇧] Sets the CSS `mask` style property.
  ///
  /// [🇹🇷] CSS `mask` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask` स्टाइल गुण सेट करता है।
  final Mask? mask;
  /// [🇬🇧] Sets the CSS `mask-border` style property.
  ///
  /// [🇹🇷] CSS `mask-border` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-border` स्टाइल गुण सेट करता है।
  final MaskBorder? maskBorder;
  /// [🇬🇧] Sets the CSS `mask-border-mode` style property.
  ///
  /// [🇹🇷] CSS `mask-border-mode` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-border-mode` स्टाइल गुण सेट करता है।
  final MaskBorderMode? maskBorderMode;
  /// [🇬🇧] Sets the CSS `mask-border-outset` style property.
  ///
  /// [🇹🇷] CSS `mask-border-outset` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-border-outset` स्टाइल गुण सेट करता है।
  final MaskBorderOutset? maskBorderOutset;
  /// [🇬🇧] Sets the CSS `mask-border-repeat` style property.
  ///
  /// [🇹🇷] CSS `mask-border-repeat` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-border-repeat` स्टाइल गुण सेट करता है।
  final MaskBorderRepeat? maskBorderRepeat;
  /// [🇬🇧] Sets the CSS `mask-border-slice` style property.
  ///
  /// [🇹🇷] CSS `mask-border-slice` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-border-slice` स्टाइल गुण सेट करता है।
  final MaskBorderSlice? maskBorderSlice;
  /// [🇬🇧] Sets the CSS `mask-border-source` style property.
  ///
  /// [🇹🇷] CSS `mask-border-source` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-border-source` स्टाइल गुण सेट करता है।
  final MaskBorderSource? maskBorderSource;
  /// [🇬🇧] Sets the CSS `mask-border-width` style property.
  ///
  /// [🇹🇷] CSS `mask-border-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-border-width` स्टाइल गुण सेट करता है।
  final MaskBorderWidth? maskBorderWidth;
  /// [🇬🇧] Sets the CSS `mask-clip` style property.
  ///
  /// [🇹🇷] CSS `mask-clip` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-clip` स्टाइल गुण सेट करता है।
  final MaskClip? maskClip;
  /// [🇬🇧] Sets the CSS `mask-composite` style property.
  ///
  /// [🇹🇷] CSS `mask-composite` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-composite` स्टाइल गुण सेट करता है।
  final MaskComposite? maskComposite;
  /// [🇬🇧] Sets the CSS `mask-image` style property.
  ///
  /// [🇹🇷] CSS `mask-image` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-image` स्टाइल गुण सेट करता है।
  final MaskImage? maskImage;
  /// [🇬🇧] Sets the CSS `mask-mode` style property.
  ///
  /// [🇹🇷] CSS `mask-mode` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-mode` स्टाइल गुण सेट करता है।
  final MaskMode? maskMode;
  /// [🇬🇧] Sets the CSS `mask-origin` style property.
  ///
  /// [🇹🇷] CSS `mask-origin` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-origin` स्टाइल गुण सेट करता है।
  final MaskOrigin? maskOrigin;
  /// [🇬🇧] Sets the CSS `mask-position` style property.
  ///
  /// [🇹🇷] CSS `mask-position` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-position` स्टाइल गुण सेट करता है।
  final MaskPosition? maskPosition;
  /// [🇬🇧] Sets the CSS `mask-repeat` style property.
  ///
  /// [🇹🇷] CSS `mask-repeat` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-repeat` स्टाइल गुण सेट करता है।
  final MaskRepeat? maskRepeat;
  /// [🇬🇧] Sets the CSS `mask-size` style property.
  ///
  /// [🇹🇷] CSS `mask-size` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-size` स्टाइल गुण सेट करता है।
  final MaskSize? maskSize;
  /// [🇬🇧] Sets the CSS `mask-type` style property.
  ///
  /// [🇹🇷] CSS `mask-type` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mask-type` स्टाइल गुण सेट करता है।
  final MaskType? maskType;
  /// [🇬🇧] Sets the CSS `math-depth` style property.
  ///
  /// [🇹🇷] CSS `math-depth` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `math-depth` स्टाइल गुण सेट करता है।
  final MathDepth? mathDepth;
  /// [🇬🇧] Sets the CSS `math-shift` style property.
  ///
  /// [🇹🇷] CSS `math-shift` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `math-shift` स्टाइल गुण सेट करता है।
  final MathShift? mathShift;
  /// [🇬🇧] Sets the CSS `math-style` style property.
  ///
  /// [🇹🇷] CSS `math-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `math-style` स्टाइल गुण सेट करता है।
  final MathStyle? mathStyle;
  /// [🇬🇧] Sets the CSS `max-block-size` style property.
  ///
  /// [🇹🇷] CSS `max-block-size` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `max-block-size` स्टाइल गुण सेट करता है।
  final MaxBlockSize? maxBlockSize;
  /// [🇬🇧] Sets the CSS `max-height` style property.
  ///
  /// [🇹🇷] CSS `max-height` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `max-height` स्टाइल गुण सेट करता है।
  final MaxHeight? maxHeight;
  /// [🇬🇧] Sets the CSS `max-inline-size` style property.
  ///
  /// [🇹🇷] CSS `max-inline-size` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `max-inline-size` स्टाइल गुण सेट करता है।
  final MaxInlineSize? maxInlineSize;
  /// [🇬🇧] Sets the CSS `max-width` style property.
  ///
  /// [🇹🇷] CSS `max-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `max-width` स्टाइल गुण सेट करता है।
  final MaxWidth? maxWidth;
  /// [🇬🇧] Sets the CSS `min-block-size` style property.
  ///
  /// [🇹🇷] CSS `min-block-size` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `min-block-size` स्टाइल गुण सेट करता है।
  final MinBlockSize? minBlockSize;
  /// [🇬🇧] Sets the CSS `min-height` style property.
  ///
  /// [🇹🇷] CSS `min-height` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `min-height` स्टाइल गुण सेट करता है।
  final MinHeight? minHeight;
  /// [🇬🇧] Sets the CSS `min-inline-size` style property.
  ///
  /// [🇹🇷] CSS `min-inline-size` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `min-inline-size` स्टाइल गुण सेट करता है।
  final MinInlineSize? minInlineSize;
  /// [🇬🇧] Sets the CSS `min-width` style property.
  ///
  /// [🇹🇷] CSS `min-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `min-width` स्टाइल गुण सेट करता है।
  final MinWidth? minWidth;
  /// [🇬🇧] Sets the CSS `mix-blend-mode` style property.
  ///
  /// [🇹🇷] CSS `mix-blend-mode` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `mix-blend-mode` स्टाइल गुण सेट करता है।
  final MixBlendMode? mixBlendMode;
  /// [🇬🇧] Sets the CSS `object-fit` style property.
  ///
  /// [🇹🇷] CSS `object-fit` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `object-fit` स्टाइल गुण सेट करता है।
  final ObjectFit? objectFit;
  /// [🇬🇧] Sets the CSS `object-position` style property.
  ///
  /// [🇹🇷] CSS `object-position` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `object-position` स्टाइल गुण सेट करता है।
  final ObjectPosition? objectPosition;
  /// [🇬🇧] Sets the CSS `object-view-box` style property.
  ///
  /// [🇹🇷] CSS `object-view-box` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `object-view-box` स्टाइल गुण सेट करता है।
  final ObjectViewBox? objectViewBox;
  /// [🇬🇧] Sets the CSS `offset` style property.
  ///
  /// [🇹🇷] CSS `offset` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `offset` स्टाइल गुण सेट करता है।
  final Offset? offset;
  /// [🇬🇧] Sets the CSS `offset-anchor` style property.
  ///
  /// [🇹🇷] CSS `offset-anchor` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `offset-anchor` स्टाइल गुण सेट करता है।
  final OffsetAnchor? offsetAnchor;
  /// [🇬🇧] Sets the CSS `offset-distance` style property.
  ///
  /// [🇹🇷] CSS `offset-distance` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `offset-distance` स्टाइल गुण सेट करता है।
  final OffsetDistance? offsetDistance;
  /// [🇬🇧] Sets the CSS `offset-path` style property.
  ///
  /// [🇹🇷] CSS `offset-path` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `offset-path` स्टाइल गुण सेट करता है।
  final OffsetPath? offsetPath;
  /// [🇬🇧] Sets the CSS `offset-position` style property.
  ///
  /// [🇹🇷] CSS `offset-position` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `offset-position` स्टाइल गुण सेट करता है।
  final OffsetPosition? offsetPosition;
  /// [🇬🇧] Sets the CSS `offset-rotate` style property.
  ///
  /// [🇹🇷] CSS `offset-rotate` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `offset-rotate` स्टाइल गुण सेट करता है।
  final OffsetRotate? offsetRotate;
  /// [🇬🇧] Sets the CSS `opacity` style property.
  ///
  /// [🇹🇷] CSS `opacity` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `opacity` स्टाइल गुण सेट करता है।
  final Opacity? opacity;
  /// [🇬🇧] Sets the CSS `order` style property.
  ///
  /// [🇹🇷] CSS `order` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `order` स्टाइल गुण सेट करता है।
  final Order? order;
  /// [🇬🇧] Sets the CSS `orphans` style property.
  ///
  /// [🇹🇷] CSS `orphans` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `orphans` स्टाइल गुण सेट करता है।
  final Orphans? orphans;
  /// [🇬🇧] Sets the CSS `outline` style property.
  ///
  /// [🇹🇷] CSS `outline` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `outline` स्टाइल गुण सेट करता है।
  final Outline? outline;
  /// [🇬🇧] Sets the CSS `outline-color` style property.
  ///
  /// [🇹🇷] CSS `outline-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `outline-color` स्टाइल गुण सेट करता है।
  final OutlineColor? outlineColor;
  /// [🇬🇧] Sets the CSS `outline-offset` style property.
  ///
  /// [🇹🇷] CSS `outline-offset` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `outline-offset` स्टाइल गुण सेट करता है।
  final OutlineOffset? outlineOffset;
  /// [🇬🇧] Sets the CSS `outline-style` style property.
  ///
  /// [🇹🇷] CSS `outline-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `outline-style` स्टाइल गुण सेट करता है।
  final OutlineStyle? outlineStyle;
  /// [🇬🇧] Sets the CSS `outline-width` style property.
  ///
  /// [🇹🇷] CSS `outline-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `outline-width` स्टाइल गुण सेट करता है।
  final OutlineWidth? outlineWidth;
  /// [🇬🇧] Sets the CSS `overflow` style property.
  ///
  /// [🇹🇷] CSS `overflow` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `overflow` स्टाइल गुण सेट करता है।
  final Overflow? overflow;
  /// [🇬🇧] Sets the CSS `overflow-anchor` style property.
  ///
  /// [🇹🇷] CSS `overflow-anchor` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `overflow-anchor` स्टाइल गुण सेट करता है।
  final OverflowAnchor? overflowAnchor;
  /// [🇬🇧] Sets the CSS `overflow-block` style property.
  ///
  /// [🇹🇷] CSS `overflow-block` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `overflow-block` स्टाइल गुण सेट करता है।
  final OverflowBlock? overflowBlock;
  /// [🇬🇧] Sets the CSS `overflow-clip-margin` style property.
  ///
  /// [🇹🇷] CSS `overflow-clip-margin` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `overflow-clip-margin` स्टाइल गुण सेट करता है।
  final OverflowClipMargin? overflowClipMargin;
  /// [🇬🇧] Sets the CSS `overflow-inline` style property.
  ///
  /// [🇹🇷] CSS `overflow-inline` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `overflow-inline` स्टाइल गुण सेट करता है।
  final OverflowInline? overflowInline;
  /// [🇬🇧] Sets the CSS `overflow-wrap` style property.
  ///
  /// [🇹🇷] CSS `overflow-wrap` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `overflow-wrap` स्टाइल गुण सेट करता है।
  final OverflowWrap? overflowWrap;
  /// [🇬🇧] Sets the CSS `overflow-x` style property.
  ///
  /// [🇹🇷] CSS `overflow-x` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `overflow-x` स्टाइल गुण सेट करता है।
  final OverflowX? overflowX;
  /// [🇬🇧] Sets the CSS `overflow-y` style property.
  ///
  /// [🇹🇷] CSS `overflow-y` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `overflow-y` स्टाइल गुण सेट करता है।
  final OverflowY? overflowY;
  /// [🇬🇧] Sets the CSS `overlay` style property.
  ///
  /// [🇹🇷] CSS `overlay` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `overlay` स्टाइल गुण सेट करता है।
  final Overlay? overlay;
  /// [🇬🇧] Sets the CSS `overscroll-behavior` style property.
  ///
  /// [🇹🇷] CSS `overscroll-behavior` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `overscroll-behavior` स्टाइल गुण सेट करता है।
  final OverscrollBehavior? overscrollBehavior;
  /// [🇬🇧] Sets the CSS `overscroll-behavior-block` style property.
  ///
  /// [🇹🇷] CSS `overscroll-behavior-block` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `overscroll-behavior-block` स्टाइल गुण सेट करता है।
  final OverscrollBehaviorBlock? overscrollBehaviorBlock;
  /// [🇬🇧] Sets the CSS `overscroll-behavior-inline` style property.
  ///
  /// [🇹🇷] CSS `overscroll-behavior-inline` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `overscroll-behavior-inline` स्टाइल गुण सेट करता है।
  final OverscrollBehaviorInline? overscrollBehaviorInline;
  /// [🇬🇧] Sets the CSS `overscroll-behavior-x` style property.
  ///
  /// [🇹🇷] CSS `overscroll-behavior-x` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `overscroll-behavior-x` स्टाइल गुण सेट करता है।
  final OverscrollBehaviorX? overscrollBehaviorX;
  /// [🇬🇧] Sets the CSS `overscroll-behavior-y` style property.
  ///
  /// [🇹🇷] CSS `overscroll-behavior-y` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `overscroll-behavior-y` स्टाइल गुण सेट करता है।
  final OverscrollBehaviorY? overscrollBehaviorY;
  /// [🇬🇧] Sets the CSS `padding` style property.
  ///
  /// [🇹🇷] CSS `padding` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `padding` स्टाइल गुण सेट करता है।
  final Padding? padding;
  /// [🇬🇧] Sets the CSS `padding-block` style property.
  ///
  /// [🇹🇷] CSS `padding-block` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `padding-block` स्टाइल गुण सेट करता है।
  final PaddingBlock? paddingBlock;
  /// [🇬🇧] Sets the CSS `padding-block-end` style property.
  ///
  /// [🇹🇷] CSS `padding-block-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `padding-block-end` स्टाइल गुण सेट करता है।
  final PaddingBlockEnd? paddingBlockEnd;
  /// [🇬🇧] Sets the CSS `padding-block-start` style property.
  ///
  /// [🇹🇷] CSS `padding-block-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `padding-block-start` स्टाइल गुण सेट करता है।
  final PaddingBlockStart? paddingBlockStart;
  /// [🇬🇧] Sets the CSS `padding-bottom` style property.
  ///
  /// [🇹🇷] CSS `padding-bottom` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `padding-bottom` स्टाइल गुण सेट करता है।
  final PaddingBottom? paddingBottom;
  /// [🇬🇧] Sets the CSS `padding-inline` style property.
  ///
  /// [🇹🇷] CSS `padding-inline` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `padding-inline` स्टाइल गुण सेट करता है।
  final PaddingInline? paddingInline;
  /// [🇬🇧] Sets the CSS `padding-inline-end` style property.
  ///
  /// [🇹🇷] CSS `padding-inline-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `padding-inline-end` स्टाइल गुण सेट करता है।
  final PaddingInlineEnd? paddingInlineEnd;
  /// [🇬🇧] Sets the CSS `padding-inline-start` style property.
  ///
  /// [🇹🇷] CSS `padding-inline-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `padding-inline-start` स्टाइल गुण सेट करता है।
  final PaddingInlineStart? paddingInlineStart;
  /// [🇬🇧] Sets the CSS `padding-left` style property.
  ///
  /// [🇹🇷] CSS `padding-left` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `padding-left` स्टाइल गुण सेट करता है।
  final PaddingLeft? paddingLeft;
  /// [🇬🇧] Sets the CSS `padding-right` style property.
  ///
  /// [🇹🇷] CSS `padding-right` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `padding-right` स्टाइल गुण सेट करता है।
  final PaddingRight? paddingRight;
  /// [🇬🇧] Sets the CSS `padding-top` style property.
  ///
  /// [🇹🇷] CSS `padding-top` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `padding-top` स्टाइल गुण सेट करता है।
  final PaddingTop? paddingTop;
  /// [🇬🇧] Sets the CSS `page` style property.
  ///
  /// [🇹🇷] CSS `page` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `page` स्टाइल गुण सेट करता है।
  final PageDecoration? page;
  /// [🇬🇧] Sets the CSS `page-break-after` style property.
  ///
  /// [🇹🇷] CSS `page-break-after` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `page-break-after` स्टाइल गुण सेट करता है।
  final PageBreakAfter? pageBreakAfter;
  /// [🇬🇧] Sets the CSS `page-break-before` style property.
  ///
  /// [🇹🇷] CSS `page-break-before` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `page-break-before` स्टाइल गुण सेट करता है।
  final PageBreakBefore? pageBreakBefore;
  /// [🇬🇧] Sets the CSS `page-break-inside` style property.
  ///
  /// [🇹🇷] CSS `page-break-inside` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `page-break-inside` स्टाइल गुण सेट करता है।
  final PageBreakInside? pageBreakInside;
  /// [🇬🇧] Sets the CSS `paint-order` style property.
  ///
  /// [🇹🇷] CSS `paint-order` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `paint-order` स्टाइल गुण सेट करता है।
  final PaintOrder? paintOrder;
  /// [🇬🇧] Sets the CSS `path-length` style property.
  ///
  /// [🇹🇷] CSS `path-length` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `path-length` स्टाइल गुण सेट करता है।
  final PathLength? pathLength;
  /// [🇬🇧] Sets the CSS `perspective` style property.
  ///
  /// [🇹🇷] CSS `perspective` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `perspective` स्टाइल गुण सेट करता है।
  final Perspective? perspective;
  /// [🇬🇧] Sets the CSS `perspective-origin` style property.
  ///
  /// [🇹🇷] CSS `perspective-origin` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `perspective-origin` स्टाइल गुण सेट करता है।
  final PerspectiveOrigin? perspectiveOrigin;
  /// [🇬🇧] Sets the CSS `place-content` style property.
  ///
  /// [🇹🇷] CSS `place-content` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `place-content` स्टाइल गुण सेट करता है।
  final PlaceContent? placeContent;
  /// [🇬🇧] Sets the CSS `place-items` style property.
  ///
  /// [🇹🇷] CSS `place-items` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `place-items` स्टाइल गुण सेट करता है।
  final PlaceItems? placeItems;
  /// [🇬🇧] Sets the CSS `place-self` style property.
  ///
  /// [🇹🇷] CSS `place-self` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `place-self` स्टाइल गुण सेट करता है।
  final PlaceSelf? placeSelf;
  /// [🇬🇧] Sets the CSS `pointer-events` style property.
  ///
  /// [🇹🇷] CSS `pointer-events` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `pointer-events` स्टाइल गुण सेट करता है।
  final PointerEvents? pointerEvents;
  /// [🇬🇧] Sets the CSS `position` style property.
  ///
  /// [🇹🇷] CSS `position` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `position` स्टाइल गुण सेट करता है।
  final Position? position;
  /// [🇬🇧] Sets the CSS `position-anchor` style property.
  ///
  /// [🇹🇷] CSS `position-anchor` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `position-anchor` स्टाइल गुण सेट करता है।
  final PositionAnchor? positionAnchor;
  /// [🇬🇧] Sets the CSS `position-area` style property.
  ///
  /// [🇹🇷] CSS `position-area` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `position-area` स्टाइल गुण सेट करता है।
  final PositionArea? positionArea;
  /// [🇬🇧] Sets the CSS `position-try` style property.
  ///
  /// [🇹🇷] CSS `position-try` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `position-try` स्टाइल गुण सेट करता है।
  final PositionTry? positionTry;
  /// [🇬🇧] Sets the CSS `position-try-fallbacks` style property.
  ///
  /// [🇹🇷] CSS `position-try-fallbacks` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `position-try-fallbacks` स्टाइल गुण सेट करता है।
  final PositionTryFallbacks? positionTryFallbacks;
  /// [🇬🇧] Sets the CSS `position-try-order` style property.
  ///
  /// [🇹🇷] CSS `position-try-order` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `position-try-order` स्टाइल गुण सेट करता है।
  final PositionTryOrder? positionTryOrder;
  /// [🇬🇧] Sets the CSS `position-visibility` style property.
  ///
  /// [🇹🇷] CSS `position-visibility` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `position-visibility` स्टाइल गुण सेट करता है।
  final PositionVisibility? positionVisibility;
  /// [🇬🇧] Sets the CSS `print-color-adjust` style property.
  ///
  /// [🇹🇷] CSS `print-color-adjust` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `print-color-adjust` स्टाइल गुण सेट करता है।
  final PrintColorAdjust? printColorAdjust;
  /// [🇬🇧] Sets the CSS `quotes` style property.
  ///
  /// [🇹🇷] CSS `quotes` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `quotes` स्टाइल गुण सेट करता है।
  final Quotes? quotes;
  /// [🇬🇧] Sets the CSS `r` style property.
  ///
  /// [🇹🇷] CSS `r` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `r` स्टाइल गुण सेट करता है।
  final R? r;
  /// [🇬🇧] Sets the CSS `reading-flow` style property.
  ///
  /// [🇹🇷] CSS `reading-flow` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `reading-flow` स्टाइल गुण सेट करता है।
  final ReadingFlow? readingFlow;
  /// [🇬🇧] Sets the CSS `reading-order` style property.
  ///
  /// [🇹🇷] CSS `reading-order` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `reading-order` स्टाइल गुण सेट करता है।
  final ReadingOrder? readingOrder;
  /// [🇬🇧] Sets the CSS `resize` style property.
  ///
  /// [🇹🇷] CSS `resize` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `resize` स्टाइल गुण सेट करता है।
  final Resize? resize;
  /// [🇬🇧] Sets the CSS `right` style property.
  ///
  /// [🇹🇷] CSS `right` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `right` स्टाइल गुण सेट करता है।
  final Right? right;
  /// [🇬🇧] Sets the CSS `rotate` style property.
  ///
  /// [🇹🇷] CSS `rotate` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `rotate` स्टाइल गुण सेट करता है।
  final Rotate? rotate;
  /// [🇬🇧] Sets the CSS `row-gap` style property.
  ///
  /// [🇹🇷] CSS `row-gap` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `row-gap` स्टाइल गुण सेट करता है।
  final RowGap? rowGap;
  /// [🇬🇧] Sets the CSS `ruby-align` style property.
  ///
  /// [🇹🇷] CSS `ruby-align` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `ruby-align` स्टाइल गुण सेट करता है।
  final RubyAlign? rubyAlign;
  /// [🇬🇧] Sets the CSS `ruby-overhang` style property.
  ///
  /// [🇹🇷] CSS `ruby-overhang` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `ruby-overhang` स्टाइल गुण सेट करता है।
  final RubyOverhang? rubyOverhang;
  /// [🇬🇧] Sets the CSS `ruby-position` style property.
  ///
  /// [🇹🇷] CSS `ruby-position` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `ruby-position` स्टाइल गुण सेट करता है।
  final RubyPosition? rubyPosition;
  /// [🇬🇧] Sets the CSS `rx` style property.
  ///
  /// [🇹🇷] CSS `rx` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `rx` स्टाइल गुण सेट करता है।
  final Rx? rx;
  /// [🇬🇧] Sets the CSS `ry` style property.
  ///
  /// [🇹🇷] CSS `ry` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `ry` स्टाइल गुण सेट करता है।
  final Ry? ry;
  /// [🇬🇧] Sets the CSS `gradient` style property.
  ///
  /// [🇹🇷] CSS `gradient` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `gradient` स्टाइल गुण सेट करता है।
  final Gradient? gradient;
  /// [🇬🇧] Sets the CSS `scale` style property.
  ///
  /// [🇹🇷] CSS `scale` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scale` स्टाइल गुण सेट करता है।
  final Scale? scale;
  /// [🇬🇧] Sets the CSS `scroll-behavior` style property.
  ///
  /// [🇹🇷] CSS `scroll-behavior` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-behavior` स्टाइल गुण सेट करता है।
  final ScrollBehavior? scrollBehavior;
  /// [🇬🇧] Sets the CSS `scroll-initial-target` style property.
  ///
  /// [🇹🇷] CSS `scroll-initial-target` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-initial-target` स्टाइल गुण सेट करता है।
  final ScrollInitialTarget? scrollInitialTarget;
  /// [🇬🇧] Sets the CSS `scroll-margin` style property.
  ///
  /// [🇹🇷] CSS `scroll-margin` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-margin` स्टाइल गुण सेट करता है।
  final ScrollMargin? scrollMargin;
  /// [🇬🇧] Sets the CSS `scroll-margin-block` style property.
  ///
  /// [🇹🇷] CSS `scroll-margin-block` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-margin-block` स्टाइल गुण सेट करता है।
  final ScrollMarginBlock? scrollMarginBlock;
  /// [🇬🇧] Sets the CSS `scroll-margin-block-end` style property.
  ///
  /// [🇹🇷] CSS `scroll-margin-block-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-margin-block-end` स्टाइल गुण सेट करता है।
  final ScrollMarginBlockEnd? scrollMarginBlockEnd;
  /// [🇬🇧] Sets the CSS `scroll-margin-block-start` style property.
  ///
  /// [🇹🇷] CSS `scroll-margin-block-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-margin-block-start` स्टाइल गुण सेट करता है।
  final ScrollMarginBlockStart? scrollMarginBlockStart;
  /// [🇬🇧] Sets the CSS `scroll-margin-bottom` style property.
  ///
  /// [🇹🇷] CSS `scroll-margin-bottom` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-margin-bottom` स्टाइल गुण सेट करता है।
  final ScrollMarginBottom? scrollMarginBottom;
  /// [🇬🇧] Sets the CSS `scroll-margin-inline` style property.
  ///
  /// [🇹🇷] CSS `scroll-margin-inline` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-margin-inline` स्टाइल गुण सेट करता है।
  final ScrollMarginInline? scrollMarginInline;
  /// [🇬🇧] Sets the CSS `scroll-margin-inline-end` style property.
  ///
  /// [🇹🇷] CSS `scroll-margin-inline-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-margin-inline-end` स्टाइल गुण सेट करता है।
  final ScrollMarginInlineEnd? scrollMarginInlineEnd;
  /// [🇬🇧] Sets the CSS `scroll-margin-inline-start` style property.
  ///
  /// [🇹🇷] CSS `scroll-margin-inline-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-margin-inline-start` स्टाइल गुण सेट करता है।
  final ScrollMarginInlineStart? scrollMarginInlineStart;
  /// [🇬🇧] Sets the CSS `scroll-margin-left` style property.
  ///
  /// [🇹🇷] CSS `scroll-margin-left` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-margin-left` स्टाइल गुण सेट करता है।
  final ScrollMarginLeft? scrollMarginLeft;
  /// [🇬🇧] Sets the CSS `scroll-margin-right` style property.
  ///
  /// [🇹🇷] CSS `scroll-margin-right` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-margin-right` स्टाइल गुण सेट करता है।
  final ScrollMarginRight? scrollMarginRight;
  /// [🇬🇧] Sets the CSS `scroll-margin-top` style property.
  ///
  /// [🇹🇷] CSS `scroll-margin-top` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-margin-top` स्टाइल गुण सेट करता है।
  final ScrollMarginTop? scrollMarginTop;
  /// [🇬🇧] Sets the CSS `scroll-marker-group` style property.
  ///
  /// [🇹🇷] CSS `scroll-marker-group` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-marker-group` स्टाइल गुण सेट करता है।
  final ScrollMarkerGroup? scrollMarkerGroup;
  /// [🇬🇧] Sets the CSS `scroll-padding` style property.
  ///
  /// [🇹🇷] CSS `scroll-padding` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-padding` स्टाइल गुण सेट करता है।
  final ScrollPadding? scrollPadding;
  /// [🇬🇧] Sets the CSS `scroll-padding-block` style property.
  ///
  /// [🇹🇷] CSS `scroll-padding-block` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-padding-block` स्टाइल गुण सेट करता है।
  final ScrollPaddingBlock? scrollPaddingBlock;
  /// [🇬🇧] Sets the CSS `scroll-padding-block-end` style property.
  ///
  /// [🇹🇷] CSS `scroll-padding-block-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-padding-block-end` स्टाइल गुण सेट करता है।
  final ScrollPaddingBlockEnd? scrollPaddingBlockEnd;
  /// [🇬🇧] Sets the CSS `scroll-padding-block-start` style property.
  ///
  /// [🇹🇷] CSS `scroll-padding-block-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-padding-block-start` स्टाइल गुण सेट करता है।
  final ScrollPaddingBlockStart? scrollPaddingBlockStart;
  /// [🇬🇧] Sets the CSS `scroll-padding-bottom` style property.
  ///
  /// [🇹🇷] CSS `scroll-padding-bottom` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-padding-bottom` स्टाइल गुण सेट करता है।
  final ScrollPaddingBottom? scrollPaddingBottom;
  /// [🇬🇧] Sets the CSS `scroll-padding-inline` style property.
  ///
  /// [🇹🇷] CSS `scroll-padding-inline` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-padding-inline` स्टाइल गुण सेट करता है।
  final ScrollPaddingInline? scrollPaddingInline;
  /// [🇬🇧] Sets the CSS `scroll-padding-inline-end` style property.
  ///
  /// [🇹🇷] CSS `scroll-padding-inline-end` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-padding-inline-end` स्टाइल गुण सेट करता है।
  final ScrollPaddingInlineEnd? scrollPaddingInlineEnd;
  /// [🇬🇧] Sets the CSS `scroll-padding-inline-start` style property.
  ///
  /// [🇹🇷] CSS `scroll-padding-inline-start` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-padding-inline-start` स्टाइल गुण सेट करता है।
  final ScrollPaddingInlineStart? scrollPaddingInlineStart;
  /// [🇬🇧] Sets the CSS `scroll-padding-left` style property.
  ///
  /// [🇹🇷] CSS `scroll-padding-left` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-padding-left` स्टाइल गुण सेट करता है।
  final ScrollPaddingLeft? scrollPaddingLeft;
  /// [🇬🇧] Sets the CSS `scroll-padding-right` style property.
  ///
  /// [🇹🇷] CSS `scroll-padding-right` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-padding-right` स्टाइल गुण सेट करता है।
  final ScrollPaddingRight? scrollPaddingRight;
  /// [🇬🇧] Sets the CSS `scroll-padding-top` style property.
  ///
  /// [🇹🇷] CSS `scroll-padding-top` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-padding-top` स्टाइल गुण सेट करता है।
  final ScrollPaddingTop? scrollPaddingTop;
  /// [🇬🇧] Sets the CSS `scroll-snap-align` style property.
  ///
  /// [🇹🇷] CSS `scroll-snap-align` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-snap-align` स्टाइल गुण सेट करता है।
  final ScrollSnapAlign? scrollSnapAlign;
  /// [🇬🇧] Sets the CSS `scroll-snap-stop` style property.
  ///
  /// [🇹🇷] CSS `scroll-snap-stop` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-snap-stop` स्टाइल गुण सेट करता है।
  final ScrollSnapStop? scrollSnapStop;
  /// [🇬🇧] Sets the CSS `scroll-snap-type` style property.
  ///
  /// [🇹🇷] CSS `scroll-snap-type` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-snap-type` स्टाइल गुण सेट करता है।
  final ScrollSnapType? scrollSnapType;
  /// [🇬🇧] Sets the CSS `scroll-target-group` style property.
  ///
  /// [🇹🇷] CSS `scroll-target-group` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-target-group` स्टाइल गुण सेट करता है।
  final ScrollTargetGroup? scrollTargetGroup;
  /// [🇬🇧] Sets the CSS `scroll-timeline` style property.
  ///
  /// [🇹🇷] CSS `scroll-timeline` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-timeline` स्टाइल गुण सेट करता है।
  final ScrollTimeline? scrollTimeline;
  /// [🇬🇧] Sets the CSS `scroll-timeline-axis` style property.
  ///
  /// [🇹🇷] CSS `scroll-timeline-axis` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-timeline-axis` स्टाइल गुण सेट करता है।
  final ScrollTimelineAxis? scrollTimelineAxis;
  /// [🇬🇧] Sets the CSS `scroll-timeline-name` style property.
  ///
  /// [🇹🇷] CSS `scroll-timeline-name` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scroll-timeline-name` स्टाइल गुण सेट करता है।
  final ScrollTimelineName? scrollTimelineName;
  /// [🇬🇧] Sets the CSS `scrollbar-color` style property.
  ///
  /// [🇹🇷] CSS `scrollbar-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scrollbar-color` स्टाइल गुण सेट करता है।
  final ScrollbarColor? scrollbarColor;
  /// [🇬🇧] Sets the CSS `scrollbar-gutter` style property.
  ///
  /// [🇹🇷] CSS `scrollbar-gutter` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scrollbar-gutter` स्टाइल गुण सेट करता है।
  final ScrollbarGutter? scrollbarGutter;
  /// [🇬🇧] Sets the CSS `scrollbar-width` style property.
  ///
  /// [🇹🇷] CSS `scrollbar-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `scrollbar-width` स्टाइल गुण सेट करता है।
  final ScrollbarWidth? scrollbarWidth;
  /// [🇬🇧] Sets the CSS `shape-image-threshold` style property.
  ///
  /// [🇹🇷] CSS `shape-image-threshold` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `shape-image-threshold` स्टाइल गुण सेट करता है।
  final ShapeImageThreshold? shapeImageThreshold;
  /// [🇬🇧] Sets the CSS `shape-margin` style property.
  ///
  /// [🇹🇷] CSS `shape-margin` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `shape-margin` स्टाइल गुण सेट करता है।
  final ShapeMargin? shapeMargin;
  /// [🇬🇧] Sets the CSS `shape-outside` style property.
  ///
  /// [🇹🇷] CSS `shape-outside` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `shape-outside` स्टाइल गुण सेट करता है।
  final ShapeOutside? shapeOutside;
  /// [🇬🇧] Sets the CSS `shape-rendering` style property.
  ///
  /// [🇹🇷] CSS `shape-rendering` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `shape-rendering` स्टाइल गुण सेट करता है।
  final ShapeRendering? shapeRendering;
  /// [🇬🇧] Sets the CSS `speak-as` style property.
  ///
  /// [🇹🇷] CSS `speak-as` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `speak-as` स्टाइल गुण सेट करता है।
  final SpeakAs? speakAs;
  /// [🇬🇧] Sets the CSS `stop-color` style property.
  ///
  /// [🇹🇷] CSS `stop-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `stop-color` स्टाइल गुण सेट करता है।
  final StopColor? stopColor;
  /// [🇬🇧] Sets the CSS `stop-opacity` style property.
  ///
  /// [🇹🇷] CSS `stop-opacity` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `stop-opacity` स्टाइल गुण सेट करता है।
  final StopOpacity? stopOpacity;
  /// [🇬🇧] Sets the CSS `stroke` style property.
  ///
  /// [🇹🇷] CSS `stroke` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `stroke` स्टाइल गुण सेट करता है।
  final Stroke? stroke;
  /// [🇬🇧] Sets the CSS `stroke-dasharray` style property.
  ///
  /// [🇹🇷] CSS `stroke-dasharray` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `stroke-dasharray` स्टाइल गुण सेट करता है।
  final StrokeDasharray? strokeDasharray;
  /// [🇬🇧] Sets the CSS `stroke-dashoffset` style property.
  ///
  /// [🇹🇷] CSS `stroke-dashoffset` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `stroke-dashoffset` स्टाइल गुण सेट करता है।
  final StrokeDashoffset? strokeDashoffset;
  /// [🇬🇧] Sets the CSS `stroke-linecap` style property.
  ///
  /// [🇹🇷] CSS `stroke-linecap` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `stroke-linecap` स्टाइल गुण सेट करता है।
  final StrokeLinecap? strokeLinecap;
  /// [🇬🇧] Sets the CSS `stroke-linejoin` style property.
  ///
  /// [🇹🇷] CSS `stroke-linejoin` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `stroke-linejoin` स्टाइल गुण सेट करता है।
  final StrokeLinejoin? strokeLinejoin;
  /// [🇬🇧] Sets the CSS `stroke-miterlimit` style property.
  ///
  /// [🇹🇷] CSS `stroke-miterlimit` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `stroke-miterlimit` स्टाइल गुण सेट करता है।
  final StrokeMiterlimit? strokeMiterlimit;
  /// [🇬🇧] Sets the CSS `stroke-opacity` style property.
  ///
  /// [🇹🇷] CSS `stroke-opacity` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `stroke-opacity` स्टाइल गुण सेट करता है।
  final StrokeOpacity? strokeOpacity;
  /// [🇬🇧] Sets the CSS `stroke-width` style property.
  ///
  /// [🇹🇷] CSS `stroke-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `stroke-width` स्टाइल गुण सेट करता है।
  final StrokeWidth? strokeWidth;
  /// [🇬🇧] Sets the CSS `tab-size` style property.
  ///
  /// [🇹🇷] CSS `tab-size` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `tab-size` स्टाइल गुण सेट करता है।
  final TabSize? tabSize;
  /// [🇬🇧] Sets the CSS `table-layout` style property.
  ///
  /// [🇹🇷] CSS `table-layout` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `table-layout` स्टाइल गुण सेट करता है।
  final TableLayout? tableLayout;
  /// [🇬🇧] Sets the CSS `text-align` style property.
  ///
  /// [🇹🇷] CSS `text-align` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-align` स्टाइल गुण सेट करता है।
  final TextAlign? textAlign;
  /// [🇬🇧] Sets the CSS `text-align-last` style property.
  ///
  /// [🇹🇷] CSS `text-align-last` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-align-last` स्टाइल गुण सेट करता है।
  final TextAlignLast? textAlignLast;
  /// [🇬🇧] Sets the CSS `text-anchor` style property.
  ///
  /// [🇹🇷] CSS `text-anchor` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-anchor` स्टाइल गुण सेट करता है।
  final TextAnchor? textAnchor;
  /// [🇬🇧] Sets the CSS `text-autospace` style property.
  ///
  /// [🇹🇷] CSS `text-autospace` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-autospace` स्टाइल गुण सेट करता है।
  final TextAutospace? textAutospace;
  /// [🇬🇧] Sets the CSS `text-box` style property.
  ///
  /// [🇹🇷] CSS `text-box` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-box` स्टाइल गुण सेट करता है।
  final TextBox? textBox;
  /// [🇬🇧] Sets the CSS `text-box-edge` style property.
  ///
  /// [🇹🇷] CSS `text-box-edge` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-box-edge` स्टाइल गुण सेट करता है।
  final TextBoxEdge? textBoxEdge;
  /// [🇬🇧] Sets the CSS `text-box-trim` style property.
  ///
  /// [🇹🇷] CSS `text-box-trim` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-box-trim` स्टाइल गुण सेट करता है।
  final TextBoxTrim? textBoxTrim;
  /// [🇬🇧] Sets the CSS `text-combine-upright` style property.
  ///
  /// [🇹🇷] CSS `text-combine-upright` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-combine-upright` स्टाइल गुण सेट करता है।
  final TextCombineUpright? textCombineUpright;
  /// [🇬🇧] Sets the CSS `text-decoration` style property.
  ///
  /// [🇹🇷] CSS `text-decoration` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-decoration` स्टाइल गुण सेट करता है।
  final TextDecoration? textDecoration;
  /// [🇬🇧] Sets the CSS `text-decoration-color` style property.
  ///
  /// [🇹🇷] CSS `text-decoration-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-decoration-color` स्टाइल गुण सेट करता है।
  final TextDecorationColor? textDecorationColor;
  /// [🇬🇧] Sets the CSS `text-decoration-inset` style property.
  ///
  /// [🇹🇷] CSS `text-decoration-inset` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-decoration-inset` स्टाइल गुण सेट करता है।
  final TextDecorationInset? textDecorationInset;
  /// [🇬🇧] Sets the CSS `text-decoration-line` style property.
  ///
  /// [🇹🇷] CSS `text-decoration-line` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-decoration-line` स्टाइल गुण सेट करता है।
  final TextDecorationLine? textDecorationLine;
  /// [🇬🇧] Sets the CSS `text-decoration-skip` style property.
  ///
  /// [🇹🇷] CSS `text-decoration-skip` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-decoration-skip` स्टाइल गुण सेट करता है।
  final TextDecorationSkip? textDecorationSkip;
  /// [🇬🇧] Sets the CSS `text-decoration-skip-ink` style property.
  ///
  /// [🇹🇷] CSS `text-decoration-skip-ink` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-decoration-skip-ink` स्टाइल गुण सेट करता है।
  final TextDecorationSkipInk? textDecorationSkipInk;
  /// [🇬🇧] Sets the CSS `text-decoration-style` style property.
  ///
  /// [🇹🇷] CSS `text-decoration-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-decoration-style` स्टाइल गुण सेट करता है।
  final TextDecorationStyle? textDecorationStyle;
  /// [🇬🇧] Sets the CSS `text-decoration-thickness` style property.
  ///
  /// [🇹🇷] CSS `text-decoration-thickness` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-decoration-thickness` स्टाइल गुण सेट करता है।
  final TextDecorationThickness? textDecorationThickness;
  /// [🇬🇧] Sets the CSS `text-emphasis` style property.
  ///
  /// [🇹🇷] CSS `text-emphasis` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-emphasis` स्टाइल गुण सेट करता है।
  final TextEmphasis? textEmphasis;
  /// [🇬🇧] Sets the CSS `text-emphasis-color` style property.
  ///
  /// [🇹🇷] CSS `text-emphasis-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-emphasis-color` स्टाइल गुण सेट करता है।
  final TextEmphasisColor? textEmphasisColor;
  /// [🇬🇧] Sets the CSS `text-emphasis-position` style property.
  ///
  /// [🇹🇷] CSS `text-emphasis-position` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-emphasis-position` स्टाइल गुण सेट करता है।
  final TextEmphasisPosition? textEmphasisPosition;
  /// [🇬🇧] Sets the CSS `text-emphasis-style` style property.
  ///
  /// [🇹🇷] CSS `text-emphasis-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-emphasis-style` स्टाइल गुण सेट करता है।
  final TextEmphasisStyle? textEmphasisStyle;
  /// [🇬🇧] Sets the CSS `text-indent` style property.
  ///
  /// [🇹🇷] CSS `text-indent` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-indent` स्टाइल गुण सेट करता है।
  final TextIndent? textIndent;
  /// [🇬🇧] Sets the CSS `text-justify` style property.
  ///
  /// [🇹🇷] CSS `text-justify` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-justify` स्टाइल गुण सेट करता है।
  final TextJustify? textJustify;
  /// [🇬🇧] Sets the CSS `text-orientation` style property.
  ///
  /// [🇹🇷] CSS `text-orientation` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-orientation` स्टाइल गुण सेट करता है।
  final TextOrientation? textOrientation;
  /// [🇬🇧] Sets the CSS `text-overflow` style property.
  ///
  /// [🇹🇷] CSS `text-overflow` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-overflow` स्टाइल गुण सेट करता है।
  final TextOverflow? textOverflow;
  /// [🇬🇧] Sets the CSS `text-rendering` style property.
  ///
  /// [🇹🇷] CSS `text-rendering` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-rendering` स्टाइल गुण सेट करता है।
  final TextRendering? textRendering;
  /// [🇬🇧] Sets the CSS `text-shadow` style property.
  ///
  /// [🇹🇷] CSS `text-shadow` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-shadow` स्टाइल गुण सेट करता है।
  final TextShadow? textShadow;
  /// [🇬🇧] Sets the CSS `text-size-adjust` style property.
  ///
  /// [🇹🇷] CSS `text-size-adjust` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-size-adjust` स्टाइल गुण सेट करता है।
  final TextSizeAdjust? textSizeAdjust;
  /// [🇬🇧] Sets the CSS `text-spacing-trim` style property.
  ///
  /// [🇹🇷] CSS `text-spacing-trim` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-spacing-trim` स्टाइल गुण सेट करता है।
  final TextSpacingTrim? textSpacingTrim;
  /// [🇬🇧] Sets the CSS `text-transform` style property.
  ///
  /// [🇹🇷] CSS `text-transform` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-transform` स्टाइल गुण सेट करता है।
  final TextTransform? textTransform;
  /// [🇬🇧] Sets the CSS `text-underline-offset` style property.
  ///
  /// [🇹🇷] CSS `text-underline-offset` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-underline-offset` स्टाइल गुण सेट करता है।
  final TextUnderlineOffset? textUnderlineOffset;
  /// [🇬🇧] Sets the CSS `text-underline-position` style property.
  ///
  /// [🇹🇷] CSS `text-underline-position` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-underline-position` स्टाइल गुण सेट करता है।
  final TextUnderlinePosition? textUnderlinePosition;
  /// [🇬🇧] Sets the CSS `text-wrap` style property.
  ///
  /// [🇹🇷] CSS `text-wrap` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-wrap` स्टाइल गुण सेट करता है।
  final TextWrap? textWrap;
  /// [🇬🇧] Sets the CSS `text-wrap-mode` style property.
  ///
  /// [🇹🇷] CSS `text-wrap-mode` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-wrap-mode` स्टाइल गुण सेट करता है।
  final TextWrapMode? textWrapMode;
  /// [🇬🇧] Sets the CSS `text-wrap-style` style property.
  ///
  /// [🇹🇷] CSS `text-wrap-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `text-wrap-style` स्टाइल गुण सेट करता है।
  final TextWrapStyle? textWrapStyle;
  /// [🇬🇧] Sets the CSS `timeline-scope` style property.
  ///
  /// [🇹🇷] CSS `timeline-scope` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `timeline-scope` स्टाइल गुण सेट करता है।
  final TimelineScope? timelineScope;
  /// [🇬🇧] Sets the CSS `top` style property.
  ///
  /// [🇹🇷] CSS `top` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `top` स्टाइल गुण सेट करता है।
  final Top? top;
  /// [🇬🇧] Sets the CSS `touch-action` style property.
  ///
  /// [🇹🇷] CSS `touch-action` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `touch-action` स्टाइल गुण सेट करता है।
  final TouchAction? touchAction;
  /// [🇬🇧] Sets the CSS `transform` style property.
  ///
  /// [🇹🇷] CSS `transform` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `transform` स्टाइल गुण सेट करता है।
  final Transform? transform;
  /// [🇬🇧] Sets the CSS `transform-box` style property.
  ///
  /// [🇹🇷] CSS `transform-box` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `transform-box` स्टाइल गुण सेट करता है।
  final TransformBox? transformBox;
  /// [🇬🇧] Sets the CSS `transform-origin` style property.
  ///
  /// [🇹🇷] CSS `transform-origin` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `transform-origin` स्टाइल गुण सेट करता है।
  final TransformOrigin? transformOrigin;
  /// [🇬🇧] Sets the CSS `transform-style` style property.
  ///
  /// [🇹🇷] CSS `transform-style` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `transform-style` स्टाइल गुण सेट करता है।
  final TransformStyle? transformStyle;
  /// [🇬🇧] Sets the CSS `transition` style property.
  ///
  /// [🇹🇷] CSS `transition` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `transition` स्टाइल गुण सेट करता है।
  final Transition? transition;
  /// [🇬🇧] Sets the CSS `transition-behavior` style property.
  ///
  /// [🇹🇷] CSS `transition-behavior` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `transition-behavior` स्टाइल गुण सेट करता है।
  final TransitionBehavior? transitionBehavior;
  /// [🇬🇧] Sets the CSS `transition-delay` style property.
  ///
  /// [🇹🇷] CSS `transition-delay` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `transition-delay` स्टाइल गुण सेट करता है।
  final TransitionDelay? transitionDelay;
  /// [🇬🇧] Sets the CSS `transition-duration` style property.
  ///
  /// [🇹🇷] CSS `transition-duration` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `transition-duration` स्टाइल गुण सेट करता है।
  final TransitionDuration? transitionDuration;
  /// [🇬🇧] Sets the CSS `transition-property` style property.
  ///
  /// [🇹🇷] CSS `transition-property` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `transition-property` स्टाइल गुण सेट करता है।
  final TransitionProperty? transitionProperty;
  /// [🇬🇧] Sets the CSS `transition-timing-function` style property.
  ///
  /// [🇹🇷] CSS `transition-timing-function` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `transition-timing-function` स्टाइल गुण सेट करता है।
  final TransitionTimingFunction? transitionTimingFunction;
  /// [🇬🇧] Sets the CSS `translate` style property.
  ///
  /// [🇹🇷] CSS `translate` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `translate` स्टाइल गुण सेट करता है।
  final Translate? translate;
  /// [🇬🇧] Sets the CSS `unicode-bidi` style property.
  ///
  /// [🇹🇷] CSS `unicode-bidi` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `unicode-bidi` स्टाइल गुण सेट करता है।
  final UnicodeBidi? unicodeBidi;
  /// [🇬🇧] Sets the CSS `user-modify` style property.
  ///
  /// [🇹🇷] CSS `user-modify` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `user-modify` स्टाइल गुण सेट करता है।
  final UserModify? userModify;
  /// [🇬🇧] Sets the CSS `user-select` style property.
  ///
  /// [🇹🇷] CSS `user-select` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `user-select` स्टाइल गुण सेट करता है।
  final UserSelect? userSelect;
  /// [🇬🇧] Sets the CSS `vector-effect` style property.
  ///
  /// [🇹🇷] CSS `vector-effect` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `vector-effect` स्टाइल गुण सेट करता है।
  final VectorEffect? vectorEffect;
  /// [🇬🇧] Sets the CSS `vertical-align` style property.
  ///
  /// [🇹🇷] CSS `vertical-align` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `vertical-align` स्टाइल गुण सेट करता है।
  final VerticalAlign? verticalAlign;
  /// [🇬🇧] Sets the CSS `view-timeline` style property.
  ///
  /// [🇹🇷] CSS `view-timeline` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `view-timeline` स्टाइल गुण सेट करता है।
  final ViewTimeline? viewTimeline;
  /// [🇬🇧] Sets the CSS `view-timeline-axis` style property.
  ///
  /// [🇹🇷] CSS `view-timeline-axis` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `view-timeline-axis` स्टाइल गुण सेट करता है।
  final ViewTimelineAxis? viewTimelineAxis;
  /// [🇬🇧] Sets the CSS `view-timeline-inset` style property.
  ///
  /// [🇹🇷] CSS `view-timeline-inset` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `view-timeline-inset` स्टाइल गुण सेट करता है।
  final ViewTimelineInset? viewTimelineInset;
  /// [🇬🇧] Sets the CSS `view-timeline-name` style property.
  ///
  /// [🇹🇷] CSS `view-timeline-name` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `view-timeline-name` स्टाइल गुण सेट करता है।
  final ViewTimelineName? viewTimelineName;
  /// [🇬🇧] Sets the CSS `view-transition-class` style property.
  ///
  /// [🇹🇷] CSS `view-transition-class` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `view-transition-class` स्टाइल गुण सेट करता है।
  final ViewTransitionClass? viewTransitionClass;
  /// [🇬🇧] Sets the CSS `view-transition-name` style property.
  ///
  /// [🇹🇷] CSS `view-transition-name` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `view-transition-name` स्टाइल गुण सेट करता है।
  final ViewTransitionName? viewTransitionName;
  /// [🇬🇧] Sets the CSS `visibility` style property.
  ///
  /// [🇹🇷] CSS `visibility` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `visibility` स्टाइल गुण सेट करता है।
  final Visibility? visibility;
  /// [🇬🇧] Sets the CSS `white-space` style property.
  ///
  /// [🇹🇷] CSS `white-space` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `white-space` स्टाइल गुण सेट करता है।
  final WhiteSpace? whiteSpace;
  /// [🇬🇧] Sets the CSS `white-space-collapse` style property.
  ///
  /// [🇹🇷] CSS `white-space-collapse` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `white-space-collapse` स्टाइल गुण सेट करता है।
  final WhiteSpaceCollapse? whiteSpaceCollapse;
  /// [🇬🇧] Sets the CSS `widows` style property.
  ///
  /// [🇹🇷] CSS `widows` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `widows` स्टाइल गुण सेट करता है।
  final Widows? widows;
  /// [🇬🇧] Sets the CSS `width` style property.
  ///
  /// [🇹🇷] CSS `width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `width` स्टाइल गुण सेट करता है।
  final Width? width;
  /// [🇬🇧] Sets the CSS `will-change` style property.
  ///
  /// [🇹🇷] CSS `will-change` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `will-change` स्टाइल गुण सेट करता है।
  final WillChange? willChange;
  /// [🇬🇧] Sets the CSS `word-break` style property.
  ///
  /// [🇹🇷] CSS `word-break` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `word-break` स्टाइल गुण सेट करता है।
  final WordBreak? wordBreak;
  /// [🇬🇧] Sets the CSS `word-spacing` style property.
  ///
  /// [🇹🇷] CSS `word-spacing` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `word-spacing` स्टाइल गुण सेट करता है।
  final WordSpacing? wordSpacing;
  /// [🇬🇧] Sets the CSS `word-wrap` style property.
  ///
  /// [🇹🇷] CSS `word-wrap` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `word-wrap` स्टाइल गुण सेट करता है।
  final WordWrap? wordWrap;
  /// [🇬🇧] Sets the CSS `wrap-inside` style property.
  ///
  /// [🇹🇷] CSS `wrap-inside` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `wrap-inside` स्टाइल गुण सेट करता है।
  final WrapInside? wrapInside;
  /// [🇬🇧] Sets the CSS `writing-mode` style property.
  ///
  /// [🇹🇷] CSS `writing-mode` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `writing-mode` स्टाइल गुण सेट करता है।
  final WritingMode? writingMode;
  /// [🇬🇧] Sets the CSS `x` style property.
  ///
  /// [🇹🇷] CSS `x` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `x` स्टाइल गुण सेट करता है।
  final X? x;
  /// [🇬🇧] Sets the CSS `y` style property.
  ///
  /// [🇹🇷] CSS `y` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `y` स्टाइल गुण सेट करता है।
  final Y? y;
  /// [🇬🇧] Sets the CSS `z-index` style property.
  ///
  /// [🇹🇷] CSS `z-index` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `z-index` स्टाइल गुण सेट करता है।
  final ZIndex? zIndex;
  /// [🇬🇧] Sets the CSS `zoom` style property.
  ///
  /// [🇹🇷] CSS `zoom` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `zoom` स्टाइल गुण सेट करता है।
  final Zoom? zoom;
  /// [🇬🇧] Sets the CSS `webkit-box-reflect` style property.
  ///
  /// [🇹🇷] CSS `webkit-box-reflect` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-box-reflect` स्टाइल गुण सेट करता है।
  final WebkitBoxReflect? webkitBoxReflect;
  /// [🇬🇧] Sets the CSS `webkit-border-before` style property.
  ///
  /// [🇹🇷] CSS `webkit-border-before` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-border-before` स्टाइल गुण सेट करता है।
  final WebkitBorderBefore? webkitBorderBefore;
  /// [🇬🇧] Sets the CSS `webkit-line-clamp` style property.
  ///
  /// [🇹🇷] CSS `webkit-line-clamp` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-line-clamp` स्टाइल गुण सेट करता है।
  final WebkitLineClamp? webkitLineClamp;
  /// [🇬🇧] Sets the CSS `webkit-mask-box-image` style property.
  ///
  /// [🇹🇷] CSS `webkit-mask-box-image` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-mask-box-image` स्टाइल गुण सेट करता है।
  final WebkitMaskBoxImage? webkitMaskBoxImage;
  /// [🇬🇧] Sets the CSS `webkit-mask-composite` style property.
  ///
  /// [🇹🇷] CSS `webkit-mask-composite` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-mask-composite` स्टाइल गुण सेट करता है।
  final WebkitMaskComposite? webkitMaskComposite;
  /// [🇬🇧] Sets the CSS `webkit-mask-position-x` style property.
  ///
  /// [🇹🇷] CSS `webkit-mask-position-x` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-mask-position-x` स्टाइल गुण सेट करता है।
  final WebkitMaskPositionX? webkitMaskPositionX;
  /// [🇬🇧] Sets the CSS `webkit-mask-position-y` style property.
  ///
  /// [🇹🇷] CSS `webkit-mask-position-y` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-mask-position-y` स्टाइल गुण सेट करता है।
  final WebkitMaskPositionY? webkitMaskPositionY;
  /// [🇬🇧] Sets the CSS `webkit-mask-repeat-x` style property.
  ///
  /// [🇹🇷] CSS `webkit-mask-repeat-x` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-mask-repeat-x` स्टाइल गुण सेट करता है।
  final WebkitMaskRepeatX? webkitMaskRepeatX;
  /// [🇬🇧] Sets the CSS `webkit-mask-repeat-y` style property.
  ///
  /// [🇹🇷] CSS `webkit-mask-repeat-y` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-mask-repeat-y` स्टाइल गुण सेट करता है।
  final WebkitMaskRepeatY? webkitMaskRepeatY;
  /// [🇬🇧] Sets the CSS `webkit-tap-highlight-color` style property.
  ///
  /// [🇹🇷] CSS `webkit-tap-highlight-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-tap-highlight-color` स्टाइल गुण सेट करता है।
  final WebkitTapHighlightColor? webkitTapHighlightColor;
  /// [🇬🇧] Sets the CSS `webkit-text-fill-color` style property.
  ///
  /// [🇹🇷] CSS `webkit-text-fill-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-text-fill-color` स्टाइल गुण सेट करता है।
  final WebkitTextFillColor? webkitTextFillColor;
  /// [🇬🇧] Sets the CSS `webkit-text-security` style property.
  ///
  /// [🇹🇷] CSS `webkit-text-security` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-text-security` स्टाइल गुण सेट करता है।
  final WebkitTextSecurity? webkitTextSecurity;
  /// [🇬🇧] Sets the CSS `webkit-text-stroke` style property.
  ///
  /// [🇹🇷] CSS `webkit-text-stroke` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-text-stroke` स्टाइल गुण सेट करता है।
  final WebkitTextStroke? webkitTextStroke;
  /// [🇬🇧] Sets the CSS `webkit-text-stroke-color` style property.
  ///
  /// [🇹🇷] CSS `webkit-text-stroke-color` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-text-stroke-color` स्टाइल गुण सेट करता है।
  final WebkitTextStrokeColor? webkitTextStrokeColor;
  /// [🇬🇧] Sets the CSS `webkit-text-stroke-width` style property.
  ///
  /// [🇹🇷] CSS `webkit-text-stroke-width` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-text-stroke-width` स्टाइल गुण सेट करता है।
  final WebkitTextStrokeWidth? webkitTextStrokeWidth;
  /// [🇬🇧] Sets the CSS `webkit-touch-callout` style property.
  ///
  /// [🇹🇷] CSS `webkit-touch-callout` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-touch-callout` स्टाइल गुण सेट करता है।
  final WebkitTouchCallout? webkitTouchCallout;
  /// [🇬🇧] Sets the CSS `webkit-appearance` style property.
  ///
  /// [🇹🇷] CSS `webkit-appearance` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-appearance` स्टाइल गुण सेट करता है।
  final WebkitAppearance? webkitAppearance;
  /// [🇬🇧] Sets the CSS `webkit-backdrop-filter` style property.
  ///
  /// [🇹🇷] CSS `webkit-backdrop-filter` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-backdrop-filter` स्टाइल गुण सेट करता है।
  final WebkitBackdropFilter? webkitBackdropFilter;
  /// [🇬🇧] Sets the CSS `webkit-user-select` style property.
  ///
  /// [🇹🇷] CSS `webkit-user-select` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-user-select` स्टाइल गुण सेट करता है।
  final WebkitUserSelect? webkitUserSelect;
  /// [🇬🇧] Sets the CSS `webkit-font-smoothing` style property.
  ///
  /// [🇹🇷] CSS `webkit-font-smoothing` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `webkit-font-smoothing` स्टाइल गुण सेट करता है।
  final WebkitFontSmoothing? webkitFontSmoothing;
  /// [🇬🇧] Sets the CSS `moz-float-edge` style property.
  ///
  /// [🇹🇷] CSS `moz-float-edge` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `moz-float-edge` स्टाइल गुण सेट करता है।
  final MozFloatEdge? mozFloatEdge;
  /// [🇬🇧] Sets the CSS `moz-force-broken-image-icon` style property.
  ///
  /// [🇹🇷] CSS `moz-force-broken-image-icon` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `moz-force-broken-image-icon` स्टाइल गुण सेट करता है।
  final MozForceBrokenImageIcon? mozForceBrokenImageIcon;
  /// [🇬🇧] Sets the CSS `moz-orient` style property.
  ///
  /// [🇹🇷] CSS `moz-orient` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `moz-orient` स्टाइल गुण सेट करता है।
  final MozOrient? mozOrient;
  /// [🇬🇧] Sets the CSS `moz-user-focus` style property.
  ///
  /// [🇹🇷] CSS `moz-user-focus` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `moz-user-focus` स्टाइल गुण सेट करता है।
  final MozUserFocus? mozUserFocus;
  /// [🇬🇧] Sets the CSS `moz-user-input` style property.
  ///
  /// [🇹🇷] CSS `moz-user-input` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `moz-user-input` स्टाइल गुण सेट करता है।
  final MozUserInput? mozUserInput;
  /// [🇬🇧] Sets the CSS `moz-osx-font-smoothing` style property.
  ///
  /// [🇹🇷] CSS `moz-osx-font-smoothing` stil özelliğini ayarlar.
  ///
  /// [🇮🇳] CSS `moz-osx-font-smoothing` स्टाइल गुण सेट करता है।
  final MozOsxFontSmoothing? mozOsxFontSmoothing;
  const Decoration({
    this.raw = const {},
    this.accentColor,
    this.alignContent,
    this.alignItems,
    this.alignSelf,
    this.alignmentBaseline,
    this.all,
    this.anchorName,
    this.anchorScope,
    this.animation,
    this.animationComposition,
    this.animationDelay,
    this.animationDirection,
    this.animationDuration,
    this.animationFillMode,
    this.animationIterationCount,
    this.animationName,
    this.animationPlayState,
    this.animationRange,
    this.animationRangeEnd,
    this.animationRangeStart,
    this.animationTimeline,
    this.animationTimingFunction,
    this.appearance,
    this.aspectRatio,
    this.backdropFilter,
    this.backfaceVisibility,
    this.background,
    this.backgroundAttachment,
    this.backgroundBlendMode,
    this.backgroundClip,
    this.backgroundColor,
    this.backgroundImage,
    this.backgroundOrigin,
    this.backgroundPosition,
    this.backgroundPositionX,
    this.backgroundPositionY,
    this.backgroundRepeat,
    this.backgroundRepeatX,
    this.backgroundRepeatY,
    this.backgroundSize,
    this.baselineShift,
    this.baselineSource,
    this.blockSize,
    this.border,
    this.borderBlock,
    this.borderBlockColor,
    this.borderBlockEnd,
    this.borderBlockEndColor,
    this.borderBlockEndStyle,
    this.borderBlockEndWidth,
    this.borderBlockStart,
    this.borderBlockStartColor,
    this.borderBlockStartStyle,
    this.borderBlockStartWidth,
    this.borderBlockStyle,
    this.borderBlockWidth,
    this.borderBottom,
    this.borderBottomColor,
    this.borderBottomLeftRadius,
    this.borderBottomRightRadius,
    this.borderBottomStyle,
    this.borderBottomWidth,
    this.borderCollapse,
    this.borderColor,
    this.borderEndEndRadius,
    this.borderEndStartRadius,
    this.borderImage,
    this.borderImageOutset,
    this.borderImageRepeat,
    this.borderImageSlice,
    this.borderImageSource,
    this.borderImageWidth,
    this.borderInline,
    this.borderInlineColor,
    this.borderInlineEnd,
    this.borderInlineEndColor,
    this.borderInlineEndStyle,
    this.borderInlineEndWidth,
    this.borderInlineStart,
    this.borderInlineStartColor,
    this.borderInlineStartStyle,
    this.borderInlineStartWidth,
    this.borderInlineStyle,
    this.borderInlineWidth,
    this.borderLeft,
    this.borderLeftColor,
    this.borderLeftStyle,
    this.borderLeftWidth,
    this.borderRadius,
    this.borderRight,
    this.borderRightColor,
    this.borderRightStyle,
    this.borderRightWidth,
    this.borderSpacing,
    this.borderStartEndRadius,
    this.borderStartStartRadius,
    this.borderStyle,
    this.borderTop,
    this.borderTopColor,
    this.borderTopLeftRadius,
    this.borderTopRightRadius,
    this.borderTopStyle,
    this.borderTopWidth,
    this.borderWidth,
    this.bottom,
    this.boxAlign,
    this.boxDecorationBreak,
    this.boxDirection,
    this.boxFlex,
    this.boxFlexGroup,
    this.boxLines,
    this.boxOrdinalGroup,
    this.boxOrient,
    this.boxPack,
    this.boxShadow,
    this.boxSizing,
    this.breakAfter,
    this.breakBefore,
    this.breakInside,
    this.captionSide,
    this.caret,
    this.caretAnimation,
    this.caretColor,
    this.caretShape,
    this.clear,
    this.clip,
    this.clipPath,
    this.clipRule,
    this.color,
    this.colorInterpolation,
    this.colorInterpolationFilters,
    this.colorScheme,
    this.columnCount,
    this.columnFill,
    this.columnGap,
    this.columnHeight,
    this.columnRule,
    this.columnRuleColor,
    this.columnRuleStyle,
    this.columnRuleWidth,
    this.columnSpan,
    this.columnWidth,
    this.columnWrap,
    this.columns,
    this.contain,
    this.containIntrinsicBlockSize,
    this.containIntrinsicHeight,
    this.containIntrinsicInlineSize,
    this.containIntrinsicSize,
    this.containIntrinsicWidth,
    this.container,
    this.containerName,
    this.containerType,
    this.content,
    this.contentVisibility,
    this.cornerShape,
    this.cornerBlockEndShape,
    this.cornerBlockStartShape,
    this.cornerBottomLeftShape,
    this.cornerBottomRightShape,
    this.cornerBottomShape,
    this.cornerEndEndShape,
    this.cornerEndStartShape,
    this.cornerInlineEndShape,
    this.cornerInlineStartShape,
    this.cornerLeftShape,
    this.cornerRightShape,
    this.cornerStartEndShape,
    this.cornerStartStartShape,
    this.cornerTopLeftShape,
    this.cornerTopRightShape,
    this.cornerTopShape,
    this.counterIncrement,
    this.counterReset,
    this.counterSet,
    this.cursor,
    this.cx,
    this.cy,
    this.d,
    this.direction,
    this.display,
    this.dominantBaseline,
    this.dynamicRangeLimit,
    this.emptyCells,
    this.fieldSizing,
    this.fill,
    this.fillOpacity,
    this.fillRule,
    this.filter,
    this.flex,
    this.flexBasis,
    this.flexDirection,
    this.flexFlow,
    this.flexGrow,
    this.flexShrink,
    this.flexWrap,
    this.float,
    this.floodColor,
    this.floodOpacity,
    this.font,
    this.fontFamily,
    this.fontFeatureSettings,
    this.fontKerning,
    this.fontLanguageOverride,
    this.fontOpticalSizing,
    this.fontPalette,
    this.fontSize,
    this.fontSizeAdjust,
    this.fontSmooth,
    this.fontStretch,
    this.fontStyle,
    this.fontSynthesis,
    this.fontSynthesisPosition,
    this.fontSynthesisSmallCaps,
    this.fontSynthesisStyle,
    this.fontSynthesisWeight,
    this.fontVariant,
    this.fontVariantAlternates,
    this.fontVariantCaps,
    this.fontVariantEastAsian,
    this.fontVariantEmoji,
    this.fontVariantLigatures,
    this.fontVariantNumeric,
    this.fontVariantPosition,
    this.fontVariationSettings,
    this.fontWeight,
    this.fontWidth,
    this.forcedColorAdjust,
    this.gap,
    this.grid,
    this.gridArea,
    this.gridAutoColumns,
    this.gridAutoFlow,
    this.gridAutoRows,
    this.gridColumn,
    this.gridColumnEnd,
    this.gridColumnStart,
    this.gridRow,
    this.gridRowEnd,
    this.gridRowStart,
    this.gridTemplate,
    this.gridTemplateAreas,
    this.gridTemplateColumns,
    this.gridTemplateRows,
    this.hangingPunctuation,
    this.height,
    this.hyphenateCharacter,
    this.hyphenateLimitChars,
    this.hyphenateLimitLines,
    this.hyphens,
    this.imageOrientation,
    this.imageRendering,
    this.imageResolution,
    this.initialLetter,
    this.inlineSize,
    this.inset,
    this.insetBlock,
    this.insetBlockEnd,
    this.insetBlockStart,
    this.insetInline,
    this.insetInlineEnd,
    this.insetInlineStart,
    this.interactivity,
    this.interestDelay,
    this.interestDelayEnd,
    this.interestDelayStart,
    this.interpolateSize,
    this.isolation,
    this.justifyContent,
    this.justifyItems,
    this.justifySelf,
    this.left,
    this.letterSpacing,
    this.lightingColor,
    this.lineBreak,
    this.lineClamp,
    this.lineHeight,
    this.lineHeightStep,
    this.listStyle,
    this.listStyleImage,
    this.listStylePosition,
    this.listStyleType,
    this.margin,
    this.marginBlock,
    this.marginBlockEnd,
    this.marginBlockStart,
    this.marginBottom,
    this.marginInline,
    this.marginInlineEnd,
    this.marginInlineStart,
    this.marginLeft,
    this.marginRight,
    this.marginTop,
    this.marginTrim,
    this.marker,
    this.markerEnd,
    this.markerMid,
    this.markerStart,
    this.mask,
    this.maskBorder,
    this.maskBorderMode,
    this.maskBorderOutset,
    this.maskBorderRepeat,
    this.maskBorderSlice,
    this.maskBorderSource,
    this.maskBorderWidth,
    this.maskClip,
    this.maskComposite,
    this.maskImage,
    this.maskMode,
    this.maskOrigin,
    this.maskPosition,
    this.maskRepeat,
    this.maskSize,
    this.maskType,
    this.mathDepth,
    this.mathShift,
    this.mathStyle,
    this.maxBlockSize,
    this.maxHeight,
    this.maxInlineSize,
    this.maxWidth,
    this.minBlockSize,
    this.minHeight,
    this.minInlineSize,
    this.minWidth,
    this.mixBlendMode,
    this.objectFit,
    this.objectPosition,
    this.objectViewBox,
    this.offset,
    this.offsetAnchor,
    this.offsetDistance,
    this.offsetPath,
    this.offsetPosition,
    this.offsetRotate,
    this.opacity,
    this.order,
    this.orphans,
    this.outline,
    this.outlineColor,
    this.outlineOffset,
    this.outlineStyle,
    this.outlineWidth,
    this.overflow,
    this.overflowAnchor,
    this.overflowBlock,
    this.overflowClipMargin,
    this.overflowInline,
    this.overflowWrap,
    this.overflowX,
    this.overflowY,
    this.overlay,
    this.overscrollBehavior,
    this.overscrollBehaviorBlock,
    this.overscrollBehaviorInline,
    this.overscrollBehaviorX,
    this.overscrollBehaviorY,
    this.padding,
    this.paddingBlock,
    this.paddingBlockEnd,
    this.paddingBlockStart,
    this.paddingBottom,
    this.paddingInline,
    this.paddingInlineEnd,
    this.paddingInlineStart,
    this.paddingLeft,
    this.paddingRight,
    this.paddingTop,
    this.page,
    this.pageBreakAfter,
    this.pageBreakBefore,
    this.pageBreakInside,
    this.paintOrder,
    this.pathLength,
    this.perspective,
    this.perspectiveOrigin,
    this.placeContent,
    this.placeItems,
    this.placeSelf,
    this.pointerEvents,
    this.position,
    this.positionAnchor,
    this.positionArea,
    this.positionTry,
    this.positionTryFallbacks,
    this.positionTryOrder,
    this.positionVisibility,
    this.printColorAdjust,
    this.quotes,
    this.r,
    this.readingFlow,
    this.readingOrder,
    this.resize,
    this.right,
    this.rotate,
    this.rowGap,
    this.rubyAlign,
    this.rubyOverhang,
    this.rubyPosition,
    this.rx,
    this.ry,
    this.scale,
    this.scrollBehavior,
    this.scrollInitialTarget,
    this.scrollMargin,
    this.scrollMarginBlock,
    this.scrollMarginBlockEnd,
    this.scrollMarginBlockStart,
    this.scrollMarginBottom,
    this.scrollMarginInline,
    this.scrollMarginInlineEnd,
    this.scrollMarginInlineStart,
    this.scrollMarginLeft,
    this.scrollMarginRight,
    this.scrollMarginTop,
    this.scrollMarkerGroup,
    this.scrollPadding,
    this.scrollPaddingBlock,
    this.scrollPaddingBlockEnd,
    this.scrollPaddingBlockStart,
    this.scrollPaddingBottom,
    this.scrollPaddingInline,
    this.scrollPaddingInlineEnd,
    this.scrollPaddingInlineStart,
    this.scrollPaddingLeft,
    this.scrollPaddingRight,
    this.scrollPaddingTop,
    this.scrollSnapAlign,
    this.scrollSnapStop,
    this.scrollSnapType,
    this.scrollTargetGroup,
    this.scrollTimeline,
    this.scrollTimelineAxis,
    this.scrollTimelineName,
    this.scrollbarColor,
    this.scrollbarGutter,
    this.scrollbarWidth,
    this.shapeImageThreshold,
    this.shapeMargin,
    this.shapeOutside,
    this.shapeRendering,
    this.speakAs,
    this.stopColor,
    this.stopOpacity,
    this.stroke,
    this.strokeDasharray,
    this.strokeDashoffset,
    this.strokeLinecap,
    this.strokeLinejoin,
    this.strokeMiterlimit,
    this.strokeOpacity,
    this.strokeWidth,
    this.tabSize,
    this.tableLayout,
    this.textAlign,
    this.textAlignLast,
    this.textAnchor,
    this.textAutospace,
    this.textBox,
    this.textBoxEdge,
    this.textBoxTrim,
    this.textCombineUpright,
    this.textDecoration,
    this.textDecorationColor,
    this.textDecorationInset,
    this.textDecorationLine,
    this.textDecorationSkip,
    this.textDecorationSkipInk,
    this.textDecorationStyle,
    this.textDecorationThickness,
    this.textEmphasis,
    this.textEmphasisColor,
    this.textEmphasisPosition,
    this.textEmphasisStyle,
    this.textIndent,
    this.textJustify,
    this.textOrientation,
    this.textOverflow,
    this.textRendering,
    this.textShadow,
    this.textSizeAdjust,
    this.textSpacingTrim,
    this.textTransform,
    this.textUnderlineOffset,
    this.textUnderlinePosition,
    this.textWrap,
    this.textWrapMode,
    this.textWrapStyle,
    this.timelineScope,
    this.top,
    this.touchAction,
    this.transform,
    this.transformBox,
    this.transformOrigin,
    this.transformStyle,
    this.transition,
    this.transitionBehavior,
    this.transitionDelay,
    this.transitionDuration,
    this.transitionProperty,
    this.transitionTimingFunction,
    this.translate,
    this.unicodeBidi,
    this.userModify,
    this.userSelect,
    this.vectorEffect,
    this.verticalAlign,
    this.viewTimeline,
    this.viewTimelineAxis,
    this.viewTimelineInset,
    this.viewTimelineName,
    this.viewTransitionClass,
    this.viewTransitionName,
    this.visibility,
    this.whiteSpace,
    this.whiteSpaceCollapse,
    this.widows,
    this.width,
    this.willChange,
    this.wordBreak,
    this.wordSpacing,
    this.wordWrap,
    this.wrapInside,
    this.writingMode,
    this.x,
    this.y,
    this.zIndex,
    this.zoom,
    this.webkitBoxReflect,
    this.webkitBorderBefore,
    this.webkitLineClamp,
    this.webkitMaskBoxImage,
    this.webkitMaskComposite,
    this.webkitMaskPositionX,
    this.webkitMaskPositionY,
    this.webkitMaskRepeatX,
    this.webkitMaskRepeatY,
    this.webkitTapHighlightColor,
    this.webkitTextFillColor,
    this.webkitTextSecurity,
    this.webkitTextStroke,
    this.webkitTextStrokeColor,
    this.webkitTextStrokeWidth,
    this.webkitTouchCallout,
    this.webkitAppearance,
    this.webkitBackdropFilter,
    this.webkitUserSelect,
    this.webkitFontSmoothing,
    this.mozFloatEdge,
    this.mozForceBrokenImageIcon,
    this.mozOrient,
    this.mozUserFocus,
    this.mozUserInput,
    this.mozOsxFontSmoothing,
    this.gradient,
    this.scrollBar,
    this.highlightLanguage,
  });
  Map<String, String> toMap({String? tag}) {
    final styles = <String, PageDecorationValue?>{
      "accent-color": accentColor,
      "align-content": alignContent,
      "align-items": alignItems,
      "align-self": alignSelf,
      "alignment-baseline": alignmentBaseline,
      "all": all,
      "anchor-name": anchorName,
      "anchor-scope": anchorScope,
      "animation": animation,
      "animation-composition": animationComposition,
      "animation-delay": animationDelay,
      "animation-direction": animationDirection,
      "animation-duration": animationDuration,
      "animation-fill-mode": animationFillMode,
      "animation-iteration-count": animationIterationCount,
      "animation-name": animationName,
      "animation-play-state": animationPlayState,
      "animation-range": animationRange,
      "animation-range-end": animationRangeEnd,
      "animation-range-start": animationRangeStart,
      "animation-timeline": animationTimeline,
      "animation-timing-function": animationTimingFunction,
      "appearance": appearance,
      "aspect-ratio": aspectRatio,
      "backdrop-filter": backdropFilter,
      "backface-visibility": backfaceVisibility,
      "background": background,
      "background-attachment": backgroundAttachment,
      "background-blend-mode": backgroundBlendMode,
      "background-clip": backgroundClip,
      "background-color": backgroundColor,
      "background-image": backgroundImage,
      "background-origin": backgroundOrigin,
      "background-position": backgroundPosition,
      "background-position-x": backgroundPositionX,
      "background-position-y": backgroundPositionY,
      "background-repeat": backgroundRepeat,
      "background-repeat-x": backgroundRepeatX,
      "background-repeat-y": backgroundRepeatY,
      "background-size": backgroundSize,
      "baseline-shift": baselineShift,
      "baseline-source": baselineSource,
      "block-size": blockSize,
      "border": border,
      "border-block": borderBlock,
      "border-block-color": borderBlockColor,
      "border-block-end": borderBlockEnd,
      "border-block-end-color": borderBlockEndColor,
      "border-block-end-style": borderBlockEndStyle,
      "border-block-end-width": borderBlockEndWidth,
      "border-block-start": borderBlockStart,
      "border-block-start-color": borderBlockStartColor,
      "border-block-start-style": borderBlockStartStyle,
      "border-block-start-width": borderBlockStartWidth,
      "border-block-style": borderBlockStyle,
      "border-block-width": borderBlockWidth,
      "border-bottom": borderBottom,
      "border-bottom-color": borderBottomColor,
      "border-bottom-left-radius": borderBottomLeftRadius,
      "border-bottom-right-radius": borderBottomRightRadius,
      "border-bottom-style": borderBottomStyle,
      "border-bottom-width": borderBottomWidth,
      "border-collapse": borderCollapse,
      "border-color": borderColor,
      "border-end-end-radius": borderEndEndRadius,
      "border-end-start-radius": borderEndStartRadius,
      "border-image": borderImage,
      "border-image-outset": borderImageOutset,
      "border-image-repeat": borderImageRepeat,
      "border-image-slice": borderImageSlice,
      "border-image-source": borderImageSource,
      "border-image-width": borderImageWidth,
      "border-inline": borderInline,
      "border-inline-color": borderInlineColor,
      "border-inline-end": borderInlineEnd,
      "border-inline-end-color": borderInlineEndColor,
      "border-inline-end-style": borderInlineEndStyle,
      "border-inline-end-width": borderInlineEndWidth,
      "border-inline-start": borderInlineStart,
      "border-inline-start-color": borderInlineStartColor,
      "border-inline-start-style": borderInlineStartStyle,
      "border-inline-start-width": borderInlineStartWidth,
      "border-inline-style": borderInlineStyle,
      "border-inline-width": borderInlineWidth,
      "border-left": borderLeft,
      "border-left-color": borderLeftColor,
      "border-left-style": borderLeftStyle,
      "border-left-width": borderLeftWidth,
      "border-radius": borderRadius,
      "border-right": borderRight,
      "border-right-color": borderRightColor,
      "border-right-style": borderRightStyle,
      "border-right-width": borderRightWidth,
      "border-spacing": borderSpacing,
      "border-start-end-radius": borderStartEndRadius,
      "border-start-start-radius": borderStartStartRadius,
      "border-style": borderStyle,
      "border-top": borderTop,
      "border-top-color": borderTopColor,
      "border-top-left-radius": borderTopLeftRadius,
      "border-top-right-radius": borderTopRightRadius,
      "border-top-style": borderTopStyle,
      "border-top-width": borderTopWidth,
      "border-width": borderWidth,
      "bottom": bottom,
      "box-align": boxAlign,
      "box-decoration-break": boxDecorationBreak,
      "box-direction": boxDirection,
      "box-flex": boxFlex,
      "box-flex-group": boxFlexGroup,
      "box-lines": boxLines,
      "box-ordinal-group": boxOrdinalGroup,
      "box-orient": boxOrient,
      "box-pack": boxPack,
      "box-shadow": boxShadow,
      "box-sizing": boxSizing,
      "break-after": breakAfter,
      "break-before": breakBefore,
      "break-inside": breakInside,
      "caption-side": captionSide,
      "caret": caret,
      "caret-animation": caretAnimation,
      "caret-color": caretColor,
      "caret-shape": caretShape,
      "clear": clear,
      "clip": clip,
      "clip-path": clipPath,
      "clip-rule": clipRule,
      "color": color,
      "color-interpolation": colorInterpolation,
      "color-interpolation-filters": colorInterpolationFilters,
      "color-scheme": colorScheme,
      "column-count": columnCount,
      "column-fill": columnFill,
      "column-gap": columnGap,
      "column-height": columnHeight,
      "column-rule": columnRule,
      "column-rule-color": columnRuleColor,
      "column-rule-style": columnRuleStyle,
      "column-rule-width": columnRuleWidth,
      "column-span": columnSpan,
      "column-width": columnWidth,
      "column-wrap": columnWrap,
      "columns": columns,
      "contain": contain,
      "contain-intrinsic-block-size": containIntrinsicBlockSize,
      "contain-intrinsic-height": containIntrinsicHeight,
      "contain-intrinsic-inline-size": containIntrinsicInlineSize,
      "contain-intrinsic-size": containIntrinsicSize,
      "contain-intrinsic-width": containIntrinsicWidth,
      "container": container,
      "container-name": containerName,
      "container-type": containerType,
      "content": content,
      "content-visibility": contentVisibility,
      "corner-shape": cornerShape,
      "corner-block-end-shape": cornerBlockEndShape,
      "corner-block-start-shape": cornerBlockStartShape,
      "corner-bottom-left-shape": cornerBottomLeftShape,
      "corner-bottom-right-shape": cornerBottomRightShape,
      "corner-bottom-shape": cornerBottomShape,
      "corner-end-end-shape": cornerEndEndShape,
      "corner-end-start-shape": cornerEndStartShape,
      "corner-inline-end-shape": cornerInlineEndShape,
      "corner-inline-start-shape": cornerInlineStartShape,
      "corner-left-shape": cornerLeftShape,
      "corner-right-shape": cornerRightShape,
      "corner-start-end-shape": cornerStartEndShape,
      "corner-start-start-shape": cornerStartStartShape,
      "corner-top-left-shape": cornerTopLeftShape,
      "corner-top-right-shape": cornerTopRightShape,
      "corner-top-shape": cornerTopShape,
      "counter-increment": counterIncrement,
      "counter-reset": counterReset,
      "counter-set": counterSet,
      "cursor": cursor,
      "cx": cx,
      "cy": cy,
      "d": d,
      "direction": direction,
      "display": display,
      "dominant-baseline": dominantBaseline,
      "dynamic-range-limit": dynamicRangeLimit,
      "empty-cells": emptyCells,
      "field-sizing": fieldSizing,
      "fill": fill,
      "fill-opacity": fillOpacity,
      "fill-rule": fillRule,
      "filter": filter,
      "flex": flex,
      "flex-basis": flexBasis,
      "flex-direction": flexDirection,
      "flex-flow": flexFlow,
      "flex-grow": flexGrow,
      "flex-shrink": flexShrink,
      "flex-wrap": flexWrap,
      "float": float,
      "flood-color": floodColor,
      "flood-opacity": floodOpacity,
      "font": font,
      "font-family": fontFamily,
      "font-feature-settings": fontFeatureSettings,
      "font-kerning": fontKerning,
      "font-language-override": fontLanguageOverride,
      "font-optical-sizing": fontOpticalSizing,
      "font-palette": fontPalette,
      "font-size": fontSize,
      "font-size-adjust": fontSizeAdjust,
      "font-smooth": fontSmooth,
      "font-stretch": fontStretch,
      "font-style": fontStyle,
      "font-synthesis": fontSynthesis,
      "font-synthesis-position": fontSynthesisPosition,
      "font-synthesis-small-caps": fontSynthesisSmallCaps,
      "font-synthesis-style": fontSynthesisStyle,
      "font-synthesis-weight": fontSynthesisWeight,
      "font-variant": fontVariant,
      "font-variant-alternates": fontVariantAlternates,
      "font-variant-caps": fontVariantCaps,
      "font-variant-east-asian": fontVariantEastAsian,
      "font-variant-emoji": fontVariantEmoji,
      "font-variant-ligatures": fontVariantLigatures,
      "font-variant-numeric": fontVariantNumeric,
      "font-variant-position": fontVariantPosition,
      "font-variation-settings": fontVariationSettings,
      "font-weight": fontWeight,
      "font-width": fontWidth,
      "forced-color-adjust": forcedColorAdjust,
      "gap": gap,
      "grid": grid,
      "grid-area": gridArea,
      "grid-auto-columns": gridAutoColumns,
      "grid-auto-flow": gridAutoFlow,
      "grid-auto-rows": gridAutoRows,
      "grid-column": gridColumn,
      "grid-column-end": gridColumnEnd,
      "grid-column-start": gridColumnStart,
      "grid-row": gridRow,
      "grid-row-end": gridRowEnd,
      "grid-row-start": gridRowStart,
      "grid-template": gridTemplate,
      "grid-template-areas": gridTemplateAreas,
      "grid-template-columns": gridTemplateColumns,
      "grid-template-rows": gridTemplateRows,
      "hanging-punctuation": hangingPunctuation,
      "height": height,
      "hyphenate-character": hyphenateCharacter,
      "hyphenate-limit-chars": hyphenateLimitChars,
      "hyphenate-limit-lines": hyphenateLimitLines,
      "hyphens": hyphens,
      "image-orientation": imageOrientation,
      "image-rendering": imageRendering,
      "image-resolution": imageResolution,
      "initial-letter": initialLetter,
      "inline-size": inlineSize,
      "inset": inset,
      "inset-block": insetBlock,
      "inset-block-end": insetBlockEnd,
      "inset-block-start": insetBlockStart,
      "inset-inline": insetInline,
      "inset-inline-end": insetInlineEnd,
      "inset-inline-start": insetInlineStart,
      "interactivity": interactivity,
      "interest-delay": interestDelay,
      "interest-delay-end": interestDelayEnd,
      "interest-delay-start": interestDelayStart,
      "interpolate-size": interpolateSize,
      "isolation": isolation,
      "justify-content": justifyContent,
      "justify-items": justifyItems,
      "justify-self": justifySelf,
      "left": left,
      "letter-spacing": letterSpacing,
      "lighting-color": lightingColor,
      "line-break": lineBreak,
      "line-clamp": lineClamp,
      "line-height": lineHeight,
      "line-height-step": lineHeightStep,
      "list-style": listStyle,
      "list-style-image": listStyleImage,
      "list-style-position": listStylePosition,
      "list-style-type": listStyleType,
      "margin": margin,
      "margin-block": marginBlock,
      "margin-block-end": marginBlockEnd,
      "margin-block-start": marginBlockStart,
      "margin-bottom": marginBottom,
      "margin-inline": marginInline,
      "margin-inline-end": marginInlineEnd,
      "margin-inline-start": marginInlineStart,
      "margin-left": marginLeft,
      "margin-right": marginRight,
      "margin-top": marginTop,
      "margin-trim": marginTrim,
      "marker": marker,
      "marker-end": markerEnd,
      "marker-mid": markerMid,
      "marker-start": markerStart,
      "mask": mask,
      "mask-border": maskBorder,
      "mask-border-mode": maskBorderMode,
      "mask-border-outset": maskBorderOutset,
      "mask-border-repeat": maskBorderRepeat,
      "mask-border-slice": maskBorderSlice,
      "mask-border-source": maskBorderSource,
      "mask-border-width": maskBorderWidth,
      "mask-clip": maskClip,
      "mask-composite": maskComposite,
      "mask-image": maskImage,
      "mask-mode": maskMode,
      "mask-origin": maskOrigin,
      "mask-position": maskPosition,
      "mask-repeat": maskRepeat,
      "mask-size": maskSize,
      "mask-type": maskType,
      "math-depth": mathDepth,
      "math-shift": mathShift,
      "math-style": mathStyle,
      "max-block-size": maxBlockSize,
      "max-height": maxHeight,
      "max-inline-size": maxInlineSize,
      "max-width": maxWidth,
      "min-block-size": minBlockSize,
      "min-height": minHeight,
      "min-inline-size": minInlineSize,
      "min-width": minWidth,
      "mix-blend-mode": mixBlendMode,
      "object-fit": objectFit,
      "object-position": objectPosition,
      "object-view-box": objectViewBox,
      "offset": offset,
      "offset-anchor": offsetAnchor,
      "offset-distance": offsetDistance,
      "offset-path": offsetPath,
      "offset-position": offsetPosition,
      "offset-rotate": offsetRotate,
      "opacity": opacity,
      "order": order,
      "orphans": orphans,
      "outline": outline,
      "outline-color": outlineColor,
      "outline-offset": outlineOffset,
      "outline-style": outlineStyle,
      "outline-width": outlineWidth,
      "overflow": overflow,
      "overflow-anchor": overflowAnchor,
      "overflow-block": overflowBlock,
      "overflow-clip-margin": overflowClipMargin,
      "overflow-inline": overflowInline,
      "overflow-wrap": overflowWrap,
      "overflow-x": overflowX,
      "overflow-y": overflowY,
      "overlay": overlay,
      "overscroll-behavior": overscrollBehavior,
      "overscroll-behavior-block": overscrollBehaviorBlock,
      "overscroll-behavior-inline": overscrollBehaviorInline,
      "overscroll-behavior-x": overscrollBehaviorX,
      "overscroll-behavior-y": overscrollBehaviorY,
      "padding": padding,
      "padding-block": paddingBlock,
      "padding-block-end": paddingBlockEnd,
      "padding-block-start": paddingBlockStart,
      "padding-bottom": paddingBottom,
      "padding-inline": paddingInline,
      "padding-inline-end": paddingInlineEnd,
      "padding-inline-start": paddingInlineStart,
      "padding-left": paddingLeft,
      "padding-right": paddingRight,
      "padding-top": paddingTop,
      "page": page,
      "page-break-after": pageBreakAfter,
      "page-break-before": pageBreakBefore,
      "page-break-inside": pageBreakInside,
      "paint-order": paintOrder,
      "path-length": pathLength,
      "perspective": perspective,
      "perspective-origin": perspectiveOrigin,
      "place-content": placeContent,
      "place-items": placeItems,
      "place-self": placeSelf,
      "pointer-events": pointerEvents,
      "position": position,
      "position-anchor": positionAnchor,
      "position-area": positionArea,
      "position-try": positionTry,
      "position-try-fallbacks": positionTryFallbacks,
      "position-try-order": positionTryOrder,
      "position-visibility": positionVisibility,
      "print-color-adjust": printColorAdjust,
      "quotes": quotes,
      "r": r,
      "reading-flow": readingFlow,
      "reading-order": readingOrder,
      "resize": resize,
      "right": right,
      "rotate": rotate,
      "row-gap": rowGap,
      "ruby-align": rubyAlign,
      "ruby-overhang": rubyOverhang,
      "ruby-position": rubyPosition,
      "rx": rx,
      "ry": ry,
      "scale": scale,
      "scroll-behavior": scrollBehavior,
      "scroll-initial-target": scrollInitialTarget,
      "scroll-margin": scrollMargin,
      "scroll-margin-block": scrollMarginBlock,
      "scroll-margin-block-end": scrollMarginBlockEnd,
      "scroll-margin-block-start": scrollMarginBlockStart,
      "scroll-margin-bottom": scrollMarginBottom,
      "scroll-margin-inline": scrollMarginInline,
      "scroll-margin-inline-end": scrollMarginInlineEnd,
      "scroll-margin-inline-start": scrollMarginInlineStart,
      "scroll-margin-left": scrollMarginLeft,
      "scroll-margin-right": scrollMarginRight,
      "scroll-margin-top": scrollMarginTop,
      "scroll-marker-group": scrollMarkerGroup,
      "scroll-padding": scrollPadding,
      "scroll-padding-block": scrollPaddingBlock,
      "scroll-padding-block-end": scrollPaddingBlockEnd,
      "scroll-padding-block-start": scrollPaddingBlockStart,
      "scroll-padding-bottom": scrollPaddingBottom,
      "scroll-padding-inline": scrollPaddingInline,
      "scroll-padding-inline-end": scrollPaddingInlineEnd,
      "scroll-padding-inline-start": scrollPaddingInlineStart,
      "scroll-padding-left": scrollPaddingLeft,
      "scroll-padding-right": scrollPaddingRight,
      "scroll-padding-top": scrollPaddingTop,
      "scroll-snap-align": scrollSnapAlign,
      "scroll-snap-stop": scrollSnapStop,
      "scroll-snap-type": scrollSnapType,
      "scroll-target-group": scrollTargetGroup,
      "scroll-timeline": scrollTimeline,
      "scroll-timeline-axis": scrollTimelineAxis,
      "scroll-timeline-name": scrollTimelineName,
      "scrollbar-color": scrollbarColor,
      "scrollbar-gutter": scrollbarGutter,
      "scrollbar-width": scrollbarWidth,
      "shape-image-threshold": shapeImageThreshold,
      "shape-margin": shapeMargin,
      "shape-outside": shapeOutside,
      "shape-rendering": shapeRendering,
      "speak-as": speakAs,
      "stop-color": stopColor,
      "stop-opacity": stopOpacity,
      "stroke": stroke,
      "stroke-dasharray": strokeDasharray,
      "stroke-dashoffset": strokeDashoffset,
      "stroke-linecap": strokeLinecap,
      "stroke-linejoin": strokeLinejoin,
      "stroke-miterlimit": strokeMiterlimit,
      "stroke-opacity": strokeOpacity,
      "stroke-width": strokeWidth,
      "tab-size": tabSize,
      "table-layout": tableLayout,
      "text-align": textAlign,
      "text-align-last": textAlignLast,
      "text-anchor": textAnchor,
      "text-autospace": textAutospace,
      "text-box": textBox,
      "text-box-edge": textBoxEdge,
      "text-box-trim": textBoxTrim,
      "text-combine-upright": textCombineUpright,
      "text-decoration": textDecoration,
      "text-decoration-color": textDecorationColor,
      "text-decoration-inset": textDecorationInset,
      "text-decoration-line": textDecorationLine,
      "text-decoration-skip": textDecorationSkip,
      "text-decoration-skip-ink": textDecorationSkipInk,
      "text-decoration-style": textDecorationStyle,
      "text-decoration-thickness": textDecorationThickness,
      "text-emphasis": textEmphasis,
      "text-emphasis-color": textEmphasisColor,
      "text-emphasis-position": textEmphasisPosition,
      "text-emphasis-style": textEmphasisStyle,
      "text-indent": textIndent,
      "text-justify": textJustify,
      "text-orientation": textOrientation,
      "text-overflow": textOverflow,
      "text-rendering": textRendering,
      "text-shadow": textShadow,
      "text-size-adjust": textSizeAdjust,
      "text-spacing-trim": textSpacingTrim,
      "text-transform": textTransform,
      "text-underline-offset": textUnderlineOffset,
      "text-underline-position": textUnderlinePosition,
      "text-wrap": textWrap,
      "text-wrap-mode": textWrapMode,
      "text-wrap-style": textWrapStyle,
      "timeline-scope": timelineScope,
      "top": top,
      "touch-action": touchAction,
      "transform": transform,
      "transform-box": transformBox,
      "transform-origin": transformOrigin,
      "transform-style": transformStyle,
      "transition": transition,
      "transition-behavior": transitionBehavior,
      "transition-delay": transitionDelay,
      "transition-duration": transitionDuration,
      "transition-property": transitionProperty,
      "transition-timing-function": transitionTimingFunction,
      "translate": translate,
      "unicode-bidi": unicodeBidi,
      "user-modify": userModify,
      "user-select": userSelect,
      "vector-effect": vectorEffect,
      "vertical-align": verticalAlign,
      "view-timeline": viewTimeline,
      "view-timeline-axis": viewTimelineAxis,
      "view-timeline-inset": viewTimelineInset,
      "view-timeline-name": viewTimelineName,
      "view-transition-class": viewTransitionClass,
      "view-transition-name": viewTransitionName,
      "visibility": visibility,
      "white-space": whiteSpace,
      "white-space-collapse": whiteSpaceCollapse,
      "widows": widows,
      "width": width,
      "will-change": willChange,
      "word-break": wordBreak,
      "word-spacing": wordSpacing,
      "word-wrap": wordWrap,
      "wrap-inside": wrapInside,
      "writing-mode": writingMode,
      "x": x,
      "y": y,
      "z-index": zIndex,
      "zoom": zoom,
      "-webkit-box-reflect": webkitBoxReflect,
      "-webkit-border-before": webkitBorderBefore,
      "-webkit-line-clamp": webkitLineClamp,
      "-webkit-mask-box-image": webkitMaskBoxImage,
      "-webkit-mask-composite": webkitMaskComposite,
      "-webkit-mask-position-x": webkitMaskPositionX,
      "-webkit-mask-position-y": webkitMaskPositionY,
      "-webkit-mask-repeat-x": webkitMaskRepeatX,
      "-webkit-mask-repeat-y": webkitMaskRepeatY,
      "-webkit-tap-highlight-color": webkitTapHighlightColor,
      "-webkit-text-fill-color": webkitTextFillColor,
      "-webkit-text-security": webkitTextSecurity,
      "-webkit-text-stroke": webkitTextStroke,
      "-webkit-text-stroke-color": webkitTextStrokeColor,
      "-webkit-text-stroke-width": webkitTextStrokeWidth,
      "-webkit-touch-callout": webkitTouchCallout,
      "-webkit-appearance": webkitAppearance,
      "-webkit-backdrop-filter": webkitBackdropFilter,
      "-webkit-user-select": webkitUserSelect,
      "-webkit-font-smoothing": webkitFontSmoothing,
      "-moz-float-edge": mozFloatEdge,
      "-moz-force-broken-image-icon": mozForceBrokenImageIcon,
      "-moz-orient": mozOrient,
      "-moz-user-focus": mozUserFocus,
      "-moz-user-input": mozUserInput,
      "-moz-osx-font-smoothing": mozOsxFontSmoothing,
    };
    final values = <String, String>{
      for (final entry in styles.entries)
        if (entry.value != null) entry.key: entry.value!.toCss(),
      ...?scrollBar?.toMap(),
      ...?gradient?.toStyles(tag: tag, filter: filter?.toCss()),
      ...raw,
    };
    return values;
  }

  String toStyle() =>
      toMap().entries.map((entry) => '${entry.key}: ${entry.value};').join(' ');

  Decoration copyWith({
    Map<String, String>? raw,
    ScrollBar? scrollBar,
    String? highlightLanguage,
    AccentColor? accentColor,
    AlignContent? alignContent,
    AlignItems? alignItems,
    AlignSelf? alignSelf,
    AlignmentBaseline? alignmentBaseline,
    All? all,
    AnchorName? anchorName,
    AnchorScope? anchorScope,
    Animation? animation,
    AnimationComposition? animationComposition,
    AnimationDelay? animationDelay,
    AnimationDirection? animationDirection,
    AnimationDuration? animationDuration,
    AnimationFillMode? animationFillMode,
    AnimationIterationCount? animationIterationCount,
    AnimationName? animationName,
    AnimationPlayState? animationPlayState,
    AnimationRange? animationRange,
    AnimationRangeEnd? animationRangeEnd,
    AnimationRangeStart? animationRangeStart,
    AnimationTimeline? animationTimeline,
    AnimationTimingFunction? animationTimingFunction,
    Appearance? appearance,
    AspectRatio? aspectRatio,
    BackdropFilter? backdropFilter,
    BackfaceVisibility? backfaceVisibility,
    Background? background,
    BackgroundAttachment? backgroundAttachment,
    BackgroundBlendMode? backgroundBlendMode,
    BackgroundClip? backgroundClip,
    BackgroundColor? backgroundColor,
    BackgroundImage? backgroundImage,
    BackgroundOrigin? backgroundOrigin,
    BackgroundPosition? backgroundPosition,
    BackgroundPositionX? backgroundPositionX,
    BackgroundPositionY? backgroundPositionY,
    BackgroundRepeat? backgroundRepeat,
    BackgroundRepeatX? backgroundRepeatX,
    BackgroundRepeatY? backgroundRepeatY,
    BackgroundSize? backgroundSize,
    BaselineShift? baselineShift,
    BaselineSource? baselineSource,
    BlockSize? blockSize,
    Border? border,
    BorderBlock? borderBlock,
    BorderBlockColor? borderBlockColor,
    BorderBlockEnd? borderBlockEnd,
    BorderBlockEndColor? borderBlockEndColor,
    BorderBlockEndStyle? borderBlockEndStyle,
    BorderBlockEndWidth? borderBlockEndWidth,
    BorderBlockStart? borderBlockStart,
    BorderBlockStartColor? borderBlockStartColor,
    BorderBlockStartStyle? borderBlockStartStyle,
    BorderBlockStartWidth? borderBlockStartWidth,
    BorderBlockStyle? borderBlockStyle,
    BorderBlockWidth? borderBlockWidth,
    BorderBottom? borderBottom,
    BorderBottomColor? borderBottomColor,
    BorderBottomLeftRadius? borderBottomLeftRadius,
    BorderBottomRightRadius? borderBottomRightRadius,
    BorderBottomStyle? borderBottomStyle,
    BorderBottomWidth? borderBottomWidth,
    BorderCollapse? borderCollapse,
    BorderColor? borderColor,
    BorderEndEndRadius? borderEndEndRadius,
    BorderEndStartRadius? borderEndStartRadius,
    BorderImage? borderImage,
    BorderImageOutset? borderImageOutset,
    BorderImageRepeat? borderImageRepeat,
    BorderImageSlice? borderImageSlice,
    BorderImageSource? borderImageSource,
    BorderImageWidth? borderImageWidth,
    BorderInline? borderInline,
    BorderInlineColor? borderInlineColor,
    BorderInlineEnd? borderInlineEnd,
    BorderInlineEndColor? borderInlineEndColor,
    BorderInlineEndStyle? borderInlineEndStyle,
    BorderInlineEndWidth? borderInlineEndWidth,
    BorderInlineStart? borderInlineStart,
    BorderInlineStartColor? borderInlineStartColor,
    BorderInlineStartStyle? borderInlineStartStyle,
    BorderInlineStartWidth? borderInlineStartWidth,
    BorderInlineStyle? borderInlineStyle,
    BorderInlineWidth? borderInlineWidth,
    BorderLeft? borderLeft,
    BorderLeftColor? borderLeftColor,
    BorderLeftStyle? borderLeftStyle,
    BorderLeftWidth? borderLeftWidth,
    BorderRadius? borderRadius,
    BorderRight? borderRight,
    BorderRightColor? borderRightColor,
    BorderRightStyle? borderRightStyle,
    BorderRightWidth? borderRightWidth,
    BorderSpacing? borderSpacing,
    BorderStartEndRadius? borderStartEndRadius,
    BorderStartStartRadius? borderStartStartRadius,
    BorderStyle? borderStyle,
    BorderTop? borderTop,
    BorderTopColor? borderTopColor,
    BorderTopLeftRadius? borderTopLeftRadius,
    BorderTopRightRadius? borderTopRightRadius,
    BorderTopStyle? borderTopStyle,
    BorderTopWidth? borderTopWidth,
    BorderWidth? borderWidth,
    Bottom? bottom,
    BoxAlign? boxAlign,
    BoxDecorationBreak? boxDecorationBreak,
    BoxDirection? boxDirection,
    BoxFlex? boxFlex,
    BoxFlexGroup? boxFlexGroup,
    BoxLines? boxLines,
    BoxOrdinalGroup? boxOrdinalGroup,
    BoxOrient? boxOrient,
    BoxPack? boxPack,
    BoxShadow? boxShadow,
    BoxSizing? boxSizing,
    BreakAfter? breakAfter,
    BreakBefore? breakBefore,
    BreakInside? breakInside,
    CaptionSide? captionSide,
    Caret? caret,
    CaretAnimation? caretAnimation,
    CaretColor? caretColor,
    CaretShape? caretShape,
    Clear? clear,
    Clip? clip,
    ClipPath? clipPath,
    ClipRule? clipRule,
    Color? color,
    ColorInterpolation? colorInterpolation,
    ColorInterpolationFilters? colorInterpolationFilters,
    ColorScheme? colorScheme,
    ColumnCount? columnCount,
    ColumnFill? columnFill,
    ColumnGap? columnGap,
    ColumnHeight? columnHeight,
    ColumnRule? columnRule,
    ColumnRuleColor? columnRuleColor,
    ColumnRuleStyle? columnRuleStyle,
    ColumnRuleWidth? columnRuleWidth,
    ColumnSpan? columnSpan,
    ColumnWidth? columnWidth,
    ColumnWrap? columnWrap,
    Columns? columns,
    Contain? contain,
    ContainIntrinsicBlockSize? containIntrinsicBlockSize,
    ContainIntrinsicHeight? containIntrinsicHeight,
    ContainIntrinsicInlineSize? containIntrinsicInlineSize,
    ContainIntrinsicSize? containIntrinsicSize,
    ContainIntrinsicWidth? containIntrinsicWidth,
    Container? container,
    ContainerName? containerName,
    ContainerType? containerType,
    Content? content,
    ContentVisibility? contentVisibility,
    CornerShape? cornerShape,
    CornerBlockEndShape? cornerBlockEndShape,
    CornerBlockStartShape? cornerBlockStartShape,
    CornerBottomLeftShape? cornerBottomLeftShape,
    CornerBottomRightShape? cornerBottomRightShape,
    CornerBottomShape? cornerBottomShape,
    CornerEndEndShape? cornerEndEndShape,
    CornerEndStartShape? cornerEndStartShape,
    CornerInlineEndShape? cornerInlineEndShape,
    CornerInlineStartShape? cornerInlineStartShape,
    CornerLeftShape? cornerLeftShape,
    CornerRightShape? cornerRightShape,
    CornerStartEndShape? cornerStartEndShape,
    CornerStartStartShape? cornerStartStartShape,
    CornerTopLeftShape? cornerTopLeftShape,
    CornerTopRightShape? cornerTopRightShape,
    CornerTopShape? cornerTopShape,
    CounterIncrement? counterIncrement,
    CounterReset? counterReset,
    CounterSet? counterSet,
    Cursor? cursor,
    Cx? cx,
    Cy? cy,
    D? d,
    Direction? direction,
    Display? display,
    DominantBaseline? dominantBaseline,
    DynamicRangeLimit? dynamicRangeLimit,
    EmptyCells? emptyCells,
    FieldSizing? fieldSizing,
    Fill? fill,
    FillOpacity? fillOpacity,
    FillRule? fillRule,
    Filter? filter,
    Flex? flex,
    FlexBasis? flexBasis,
    FlexDirection? flexDirection,
    FlexFlow? flexFlow,
    FlexGrow? flexGrow,
    FlexShrink? flexShrink,
    FlexWrap? flexWrap,
    Float? float,
    FloodColor? floodColor,
    FloodOpacity? floodOpacity,
    Font? font,
    FontFamily? fontFamily,
    FontFeatureSettings? fontFeatureSettings,
    FontKerning? fontKerning,
    FontLanguageOverride? fontLanguageOverride,
    FontOpticalSizing? fontOpticalSizing,
    FontPalette? fontPalette,
    FontSize? fontSize,
    FontSizeAdjust? fontSizeAdjust,
    FontSmooth? fontSmooth,
    FontStretch? fontStretch,
    FontStyle? fontStyle,
    FontSynthesis? fontSynthesis,
    FontSynthesisPosition? fontSynthesisPosition,
    FontSynthesisSmallCaps? fontSynthesisSmallCaps,
    FontSynthesisStyle? fontSynthesisStyle,
    FontSynthesisWeight? fontSynthesisWeight,
    FontVariant? fontVariant,
    FontVariantAlternates? fontVariantAlternates,
    FontVariantCaps? fontVariantCaps,
    FontVariantEastAsian? fontVariantEastAsian,
    FontVariantEmoji? fontVariantEmoji,
    FontVariantLigatures? fontVariantLigatures,
    FontVariantNumeric? fontVariantNumeric,
    FontVariantPosition? fontVariantPosition,
    FontVariationSettings? fontVariationSettings,
    FontWeight? fontWeight,
    FontWidth? fontWidth,
    ForcedColorAdjust? forcedColorAdjust,
    Gap? gap,
    Grid? grid,
    GridArea? gridArea,
    GridAutoColumns? gridAutoColumns,
    GridAutoFlow? gridAutoFlow,
    GridAutoRows? gridAutoRows,
    GridColumn? gridColumn,
    GridColumnEnd? gridColumnEnd,
    GridColumnStart? gridColumnStart,
    GridRow? gridRow,
    GridRowEnd? gridRowEnd,
    GridRowStart? gridRowStart,
    GridTemplate? gridTemplate,
    GridTemplateAreas? gridTemplateAreas,
    GridTemplateColumns? gridTemplateColumns,
    GridTemplateRows? gridTemplateRows,
    HangingPunctuation? hangingPunctuation,
    Height? height,
    HyphenateCharacter? hyphenateCharacter,
    HyphenateLimitChars? hyphenateLimitChars,
    HyphenateLimitLines? hyphenateLimitLines,
    Hyphens? hyphens,
    ImageOrientation? imageOrientation,
    ImageRendering? imageRendering,
    ImageResolution? imageResolution,
    InitialLetter? initialLetter,
    InlineSize? inlineSize,
    Inset? inset,
    InsetBlock? insetBlock,
    InsetBlockEnd? insetBlockEnd,
    InsetBlockStart? insetBlockStart,
    InsetInline? insetInline,
    InsetInlineEnd? insetInlineEnd,
    InsetInlineStart? insetInlineStart,
    Interactivity? interactivity,
    InterestDelay? interestDelay,
    InterestDelayEnd? interestDelayEnd,
    InterestDelayStart? interestDelayStart,
    InterpolateSize? interpolateSize,
    Isolation? isolation,
    JustifyContent? justifyContent,
    JustifyItems? justifyItems,
    JustifySelf? justifySelf,
    Left? left,
    LetterSpacing? letterSpacing,
    LightingColor? lightingColor,
    LineBreak? lineBreak,
    LineClamp? lineClamp,
    LineHeight? lineHeight,
    LineHeightStep? lineHeightStep,
    ListStyle? listStyle,
    ListStyleImage? listStyleImage,
    ListStylePosition? listStylePosition,
    ListStyleType? listStyleType,
    Margin? margin,
    MarginBlock? marginBlock,
    MarginBlockEnd? marginBlockEnd,
    MarginBlockStart? marginBlockStart,
    MarginBottom? marginBottom,
    MarginInline? marginInline,
    MarginInlineEnd? marginInlineEnd,
    MarginInlineStart? marginInlineStart,
    MarginLeft? marginLeft,
    MarginRight? marginRight,
    MarginTop? marginTop,
    MarginTrim? marginTrim,
    Marker? marker,
    MarkerEnd? markerEnd,
    MarkerMid? markerMid,
    MarkerStart? markerStart,
    Mask? mask,
    MaskBorder? maskBorder,
    MaskBorderMode? maskBorderMode,
    MaskBorderOutset? maskBorderOutset,
    MaskBorderRepeat? maskBorderRepeat,
    MaskBorderSlice? maskBorderSlice,
    MaskBorderSource? maskBorderSource,
    MaskBorderWidth? maskBorderWidth,
    MaskClip? maskClip,
    MaskComposite? maskComposite,
    MaskImage? maskImage,
    MaskMode? maskMode,
    MaskOrigin? maskOrigin,
    MaskPosition? maskPosition,
    MaskRepeat? maskRepeat,
    MaskSize? maskSize,
    MaskType? maskType,
    MathDepth? mathDepth,
    MathShift? mathShift,
    MathStyle? mathStyle,
    MaxBlockSize? maxBlockSize,
    MaxHeight? maxHeight,
    MaxInlineSize? maxInlineSize,
    MaxWidth? maxWidth,
    MinBlockSize? minBlockSize,
    MinHeight? minHeight,
    MinInlineSize? minInlineSize,
    MinWidth? minWidth,
    MixBlendMode? mixBlendMode,
    ObjectFit? objectFit,
    ObjectPosition? objectPosition,
    ObjectViewBox? objectViewBox,
    Offset? offset,
    OffsetAnchor? offsetAnchor,
    OffsetDistance? offsetDistance,
    OffsetPath? offsetPath,
    OffsetPosition? offsetPosition,
    OffsetRotate? offsetRotate,
    Opacity? opacity,
    Order? order,
    Orphans? orphans,
    Outline? outline,
    OutlineColor? outlineColor,
    OutlineOffset? outlineOffset,
    OutlineStyle? outlineStyle,
    OutlineWidth? outlineWidth,
    Overflow? overflow,
    OverflowAnchor? overflowAnchor,
    OverflowBlock? overflowBlock,
    OverflowClipMargin? overflowClipMargin,
    OverflowInline? overflowInline,
    OverflowWrap? overflowWrap,
    OverflowX? overflowX,
    OverflowY? overflowY,
    Overlay? overlay,
    OverscrollBehavior? overscrollBehavior,
    OverscrollBehaviorBlock? overscrollBehaviorBlock,
    OverscrollBehaviorInline? overscrollBehaviorInline,
    OverscrollBehaviorX? overscrollBehaviorX,
    OverscrollBehaviorY? overscrollBehaviorY,
    Padding? padding,
    PaddingBlock? paddingBlock,
    PaddingBlockEnd? paddingBlockEnd,
    PaddingBlockStart? paddingBlockStart,
    PaddingBottom? paddingBottom,
    PaddingInline? paddingInline,
    PaddingInlineEnd? paddingInlineEnd,
    PaddingInlineStart? paddingInlineStart,
    PaddingLeft? paddingLeft,
    PaddingRight? paddingRight,
    PaddingTop? paddingTop,
    PageDecoration? page,
    PageBreakAfter? pageBreakAfter,
    PageBreakBefore? pageBreakBefore,
    PageBreakInside? pageBreakInside,
    PaintOrder? paintOrder,
    PathLength? pathLength,
    Perspective? perspective,
    PerspectiveOrigin? perspectiveOrigin,
    PlaceContent? placeContent,
    PlaceItems? placeItems,
    PlaceSelf? placeSelf,
    PointerEvents? pointerEvents,
    Position? position,
    PositionAnchor? positionAnchor,
    PositionArea? positionArea,
    PositionTry? positionTry,
    PositionTryFallbacks? positionTryFallbacks,
    PositionTryOrder? positionTryOrder,
    PositionVisibility? positionVisibility,
    PrintColorAdjust? printColorAdjust,
    Quotes? quotes,
    R? r,
    ReadingFlow? readingFlow,
    ReadingOrder? readingOrder,
    Resize? resize,
    Right? right,
    Rotate? rotate,
    RowGap? rowGap,
    RubyAlign? rubyAlign,
    RubyOverhang? rubyOverhang,
    RubyPosition? rubyPosition,
    Rx? rx,
    Ry? ry,
    Scale? scale,
    ScrollBehavior? scrollBehavior,
    ScrollInitialTarget? scrollInitialTarget,
    ScrollMargin? scrollMargin,
    ScrollMarginBlock? scrollMarginBlock,
    ScrollMarginBlockEnd? scrollMarginBlockEnd,
    ScrollMarginBlockStart? scrollMarginBlockStart,
    ScrollMarginBottom? scrollMarginBottom,
    ScrollMarginInline? scrollMarginInline,
    ScrollMarginInlineEnd? scrollMarginInlineEnd,
    ScrollMarginInlineStart? scrollMarginInlineStart,
    ScrollMarginLeft? scrollMarginLeft,
    ScrollMarginRight? scrollMarginRight,
    ScrollMarginTop? scrollMarginTop,
    ScrollMarkerGroup? scrollMarkerGroup,
    ScrollPadding? scrollPadding,
    ScrollPaddingBlock? scrollPaddingBlock,
    ScrollPaddingBlockEnd? scrollPaddingBlockEnd,
    ScrollPaddingBlockStart? scrollPaddingBlockStart,
    ScrollPaddingBottom? scrollPaddingBottom,
    ScrollPaddingInline? scrollPaddingInline,
    ScrollPaddingInlineEnd? scrollPaddingInlineEnd,
    ScrollPaddingInlineStart? scrollPaddingInlineStart,
    ScrollPaddingLeft? scrollPaddingLeft,
    ScrollPaddingRight? scrollPaddingRight,
    ScrollPaddingTop? scrollPaddingTop,
    ScrollSnapAlign? scrollSnapAlign,
    ScrollSnapStop? scrollSnapStop,
    ScrollSnapType? scrollSnapType,
    ScrollTargetGroup? scrollTargetGroup,
    ScrollTimeline? scrollTimeline,
    ScrollTimelineAxis? scrollTimelineAxis,
    ScrollTimelineName? scrollTimelineName,
    ScrollbarColor? scrollbarColor,
    ScrollbarGutter? scrollbarGutter,
    ScrollbarWidth? scrollbarWidth,
    ShapeImageThreshold? shapeImageThreshold,
    ShapeMargin? shapeMargin,
    ShapeOutside? shapeOutside,
    ShapeRendering? shapeRendering,
    SpeakAs? speakAs,
    StopColor? stopColor,
    StopOpacity? stopOpacity,
    Stroke? stroke,
    StrokeDasharray? strokeDasharray,
    StrokeDashoffset? strokeDashoffset,
    StrokeLinecap? strokeLinecap,
    StrokeLinejoin? strokeLinejoin,
    StrokeMiterlimit? strokeMiterlimit,
    StrokeOpacity? strokeOpacity,
    StrokeWidth? strokeWidth,
    TabSize? tabSize,
    TableLayout? tableLayout,
    TextAlign? textAlign,
    TextAlignLast? textAlignLast,
    TextAnchor? textAnchor,
    TextAutospace? textAutospace,
    TextBox? textBox,
    TextBoxEdge? textBoxEdge,
    TextBoxTrim? textBoxTrim,
    TextCombineUpright? textCombineUpright,
    TextDecoration? textDecoration,
    TextDecorationColor? textDecorationColor,
    TextDecorationInset? textDecorationInset,
    TextDecorationLine? textDecorationLine,
    TextDecorationSkip? textDecorationSkip,
    TextDecorationSkipInk? textDecorationSkipInk,
    TextDecorationStyle? textDecorationStyle,
    TextDecorationThickness? textDecorationThickness,
    TextEmphasis? textEmphasis,
    TextEmphasisColor? textEmphasisColor,
    TextEmphasisPosition? textEmphasisPosition,
    TextEmphasisStyle? textEmphasisStyle,
    TextIndent? textIndent,
    TextJustify? textJustify,
    TextOrientation? textOrientation,
    TextOverflow? textOverflow,
    TextRendering? textRendering,
    TextShadow? textShadow,
    TextSizeAdjust? textSizeAdjust,
    TextSpacingTrim? textSpacingTrim,
    TextTransform? textTransform,
    TextUnderlineOffset? textUnderlineOffset,
    TextUnderlinePosition? textUnderlinePosition,
    TextWrap? textWrap,
    TextWrapMode? textWrapMode,
    TextWrapStyle? textWrapStyle,
    TimelineScope? timelineScope,
    Top? top,
    TouchAction? touchAction,
    Transform? transform,
    TransformBox? transformBox,
    TransformOrigin? transformOrigin,
    TransformStyle? transformStyle,
    Transition? transition,
    TransitionBehavior? transitionBehavior,
    TransitionDelay? transitionDelay,
    TransitionDuration? transitionDuration,
    TransitionProperty? transitionProperty,
    TransitionTimingFunction? transitionTimingFunction,
    Translate? translate,
    UnicodeBidi? unicodeBidi,
    UserModify? userModify,
    UserSelect? userSelect,
    VectorEffect? vectorEffect,
    VerticalAlign? verticalAlign,
    ViewTimeline? viewTimeline,
    ViewTimelineAxis? viewTimelineAxis,
    ViewTimelineInset? viewTimelineInset,
    ViewTimelineName? viewTimelineName,
    ViewTransitionClass? viewTransitionClass,
    ViewTransitionName? viewTransitionName,
    Visibility? visibility,
    WhiteSpace? whiteSpace,
    WhiteSpaceCollapse? whiteSpaceCollapse,
    Widows? widows,
    Width? width,
    WillChange? willChange,
    WordBreak? wordBreak,
    WordSpacing? wordSpacing,
    WordWrap? wordWrap,
    WrapInside? wrapInside,
    WritingMode? writingMode,
    X? x,
    Y? y,
    ZIndex? zIndex,
    Zoom? zoom,
    WebkitBoxReflect? webkitBoxReflect,
    WebkitBorderBefore? webkitBorderBefore,
    WebkitLineClamp? webkitLineClamp,
    WebkitMaskBoxImage? webkitMaskBoxImage,
    WebkitMaskComposite? webkitMaskComposite,
    WebkitMaskPositionX? webkitMaskPositionX,
    WebkitMaskPositionY? webkitMaskPositionY,
    WebkitMaskRepeatX? webkitMaskRepeatX,
    WebkitMaskRepeatY? webkitMaskRepeatY,
    WebkitTapHighlightColor? webkitTapHighlightColor,
    WebkitTextFillColor? webkitTextFillColor,
    WebkitTextSecurity? webkitTextSecurity,
    WebkitTextStroke? webkitTextStroke,
    WebkitTextStrokeColor? webkitTextStrokeColor,
    WebkitTextStrokeWidth? webkitTextStrokeWidth,
    WebkitTouchCallout? webkitTouchCallout,
    WebkitAppearance? webkitAppearance,
    WebkitBackdropFilter? webkitBackdropFilter,
    WebkitUserSelect? webkitUserSelect,
    WebkitFontSmoothing? webkitFontSmoothing,
    MozFloatEdge? mozFloatEdge,
    MozForceBrokenImageIcon? mozForceBrokenImageIcon,
    MozOrient? mozOrient,
    MozUserFocus? mozUserFocus,
    MozUserInput? mozUserInput,
    MozOsxFontSmoothing? mozOsxFontSmoothing,
  }) {
    return Decoration(
      raw: raw ?? this.raw,
      scrollBar: scrollBar ?? this.scrollBar,
      highlightLanguage: highlightLanguage ?? this.highlightLanguage,
      accentColor: accentColor ?? this.accentColor,
      alignContent: alignContent ?? this.alignContent,
      alignItems: alignItems ?? this.alignItems,
      alignSelf: alignSelf ?? this.alignSelf,
      alignmentBaseline: alignmentBaseline ?? this.alignmentBaseline,
      all: all ?? this.all,
      anchorName: anchorName ?? this.anchorName,
      anchorScope: anchorScope ?? this.anchorScope,
      animation: animation ?? this.animation,
      animationComposition: animationComposition ?? this.animationComposition,
      animationDelay: animationDelay ?? this.animationDelay,
      animationDirection: animationDirection ?? this.animationDirection,
      animationDuration: animationDuration ?? this.animationDuration,
      animationFillMode: animationFillMode ?? this.animationFillMode,
      animationIterationCount:
          animationIterationCount ?? this.animationIterationCount,
      animationName: animationName ?? this.animationName,
      animationPlayState: animationPlayState ?? this.animationPlayState,
      animationRange: animationRange ?? this.animationRange,
      animationRangeEnd: animationRangeEnd ?? this.animationRangeEnd,
      animationRangeStart: animationRangeStart ?? this.animationRangeStart,
      animationTimeline: animationTimeline ?? this.animationTimeline,
      animationTimingFunction:
          animationTimingFunction ?? this.animationTimingFunction,
      appearance: appearance ?? this.appearance,
      aspectRatio: aspectRatio ?? this.aspectRatio,
      backdropFilter: backdropFilter ?? this.backdropFilter,
      backfaceVisibility: backfaceVisibility ?? this.backfaceVisibility,
      background: background ?? this.background,
      backgroundAttachment: backgroundAttachment ?? this.backgroundAttachment,
      backgroundBlendMode: backgroundBlendMode ?? this.backgroundBlendMode,
      backgroundClip: backgroundClip ?? this.backgroundClip,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      backgroundImage: backgroundImage ?? this.backgroundImage,
      backgroundOrigin: backgroundOrigin ?? this.backgroundOrigin,
      backgroundPosition: backgroundPosition ?? this.backgroundPosition,
      backgroundPositionX: backgroundPositionX ?? this.backgroundPositionX,
      backgroundPositionY: backgroundPositionY ?? this.backgroundPositionY,
      backgroundRepeat: backgroundRepeat ?? this.backgroundRepeat,
      backgroundRepeatX: backgroundRepeatX ?? this.backgroundRepeatX,
      backgroundRepeatY: backgroundRepeatY ?? this.backgroundRepeatY,
      backgroundSize: backgroundSize ?? this.backgroundSize,
      baselineShift: baselineShift ?? this.baselineShift,
      baselineSource: baselineSource ?? this.baselineSource,
      blockSize: blockSize ?? this.blockSize,
      border: border ?? this.border,
      borderBlock: borderBlock ?? this.borderBlock,
      borderBlockColor: borderBlockColor ?? this.borderBlockColor,
      borderBlockEnd: borderBlockEnd ?? this.borderBlockEnd,
      borderBlockEndColor: borderBlockEndColor ?? this.borderBlockEndColor,
      borderBlockEndStyle: borderBlockEndStyle ?? this.borderBlockEndStyle,
      borderBlockEndWidth: borderBlockEndWidth ?? this.borderBlockEndWidth,
      borderBlockStart: borderBlockStart ?? this.borderBlockStart,
      borderBlockStartColor:
          borderBlockStartColor ?? this.borderBlockStartColor,
      borderBlockStartStyle:
          borderBlockStartStyle ?? this.borderBlockStartStyle,
      borderBlockStartWidth:
          borderBlockStartWidth ?? this.borderBlockStartWidth,
      borderBlockStyle: borderBlockStyle ?? this.borderBlockStyle,
      borderBlockWidth: borderBlockWidth ?? this.borderBlockWidth,
      borderBottom: borderBottom ?? this.borderBottom,
      borderBottomColor: borderBottomColor ?? this.borderBottomColor,
      borderBottomLeftRadius:
          borderBottomLeftRadius ?? this.borderBottomLeftRadius,
      borderBottomRightRadius:
          borderBottomRightRadius ?? this.borderBottomRightRadius,
      borderBottomStyle: borderBottomStyle ?? this.borderBottomStyle,
      borderBottomWidth: borderBottomWidth ?? this.borderBottomWidth,
      borderCollapse: borderCollapse ?? this.borderCollapse,
      borderColor: borderColor ?? this.borderColor,
      borderEndEndRadius: borderEndEndRadius ?? this.borderEndEndRadius,
      borderEndStartRadius: borderEndStartRadius ?? this.borderEndStartRadius,
      borderImage: borderImage ?? this.borderImage,
      borderImageOutset: borderImageOutset ?? this.borderImageOutset,
      borderImageRepeat: borderImageRepeat ?? this.borderImageRepeat,
      borderImageSlice: borderImageSlice ?? this.borderImageSlice,
      borderImageSource: borderImageSource ?? this.borderImageSource,
      borderImageWidth: borderImageWidth ?? this.borderImageWidth,
      borderInline: borderInline ?? this.borderInline,
      borderInlineColor: borderInlineColor ?? this.borderInlineColor,
      borderInlineEnd: borderInlineEnd ?? this.borderInlineEnd,
      borderInlineEndColor: borderInlineEndColor ?? this.borderInlineEndColor,
      borderInlineEndStyle: borderInlineEndStyle ?? this.borderInlineEndStyle,
      borderInlineEndWidth: borderInlineEndWidth ?? this.borderInlineEndWidth,
      borderInlineStart: borderInlineStart ?? this.borderInlineStart,
      borderInlineStartColor:
          borderInlineStartColor ?? this.borderInlineStartColor,
      borderInlineStartStyle:
          borderInlineStartStyle ?? this.borderInlineStartStyle,
      borderInlineStartWidth:
          borderInlineStartWidth ?? this.borderInlineStartWidth,
      borderInlineStyle: borderInlineStyle ?? this.borderInlineStyle,
      borderInlineWidth: borderInlineWidth ?? this.borderInlineWidth,
      borderLeft: borderLeft ?? this.borderLeft,
      borderLeftColor: borderLeftColor ?? this.borderLeftColor,
      borderLeftStyle: borderLeftStyle ?? this.borderLeftStyle,
      borderLeftWidth: borderLeftWidth ?? this.borderLeftWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      borderRight: borderRight ?? this.borderRight,
      borderRightColor: borderRightColor ?? this.borderRightColor,
      borderRightStyle: borderRightStyle ?? this.borderRightStyle,
      borderRightWidth: borderRightWidth ?? this.borderRightWidth,
      borderSpacing: borderSpacing ?? this.borderSpacing,
      borderStartEndRadius: borderStartEndRadius ?? this.borderStartEndRadius,
      borderStartStartRadius:
          borderStartStartRadius ?? this.borderStartStartRadius,
      borderStyle: borderStyle ?? this.borderStyle,
      borderTop: borderTop ?? this.borderTop,
      borderTopColor: borderTopColor ?? this.borderTopColor,
      borderTopLeftRadius: borderTopLeftRadius ?? this.borderTopLeftRadius,
      borderTopRightRadius: borderTopRightRadius ?? this.borderTopRightRadius,
      borderTopStyle: borderTopStyle ?? this.borderTopStyle,
      borderTopWidth: borderTopWidth ?? this.borderTopWidth,
      borderWidth: borderWidth ?? this.borderWidth,
      bottom: bottom ?? this.bottom,
      boxAlign: boxAlign ?? this.boxAlign,
      boxDecorationBreak: boxDecorationBreak ?? this.boxDecorationBreak,
      boxDirection: boxDirection ?? this.boxDirection,
      boxFlex: boxFlex ?? this.boxFlex,
      boxFlexGroup: boxFlexGroup ?? this.boxFlexGroup,
      boxLines: boxLines ?? this.boxLines,
      boxOrdinalGroup: boxOrdinalGroup ?? this.boxOrdinalGroup,
      boxOrient: boxOrient ?? this.boxOrient,
      boxPack: boxPack ?? this.boxPack,
      boxShadow: boxShadow ?? this.boxShadow,
      boxSizing: boxSizing ?? this.boxSizing,
      breakAfter: breakAfter ?? this.breakAfter,
      breakBefore: breakBefore ?? this.breakBefore,
      breakInside: breakInside ?? this.breakInside,
      captionSide: captionSide ?? this.captionSide,
      caret: caret ?? this.caret,
      caretAnimation: caretAnimation ?? this.caretAnimation,
      caretColor: caretColor ?? this.caretColor,
      caretShape: caretShape ?? this.caretShape,
      clear: clear ?? this.clear,
      clip: clip ?? this.clip,
      clipPath: clipPath ?? this.clipPath,
      clipRule: clipRule ?? this.clipRule,
      color: color ?? this.color,
      colorInterpolation: colorInterpolation ?? this.colorInterpolation,
      colorInterpolationFilters:
          colorInterpolationFilters ?? this.colorInterpolationFilters,
      colorScheme: colorScheme ?? this.colorScheme,
      columnCount: columnCount ?? this.columnCount,
      columnFill: columnFill ?? this.columnFill,
      columnGap: columnGap ?? this.columnGap,
      columnHeight: columnHeight ?? this.columnHeight,
      columnRule: columnRule ?? this.columnRule,
      columnRuleColor: columnRuleColor ?? this.columnRuleColor,
      columnRuleStyle: columnRuleStyle ?? this.columnRuleStyle,
      columnRuleWidth: columnRuleWidth ?? this.columnRuleWidth,
      columnSpan: columnSpan ?? this.columnSpan,
      columnWidth: columnWidth ?? this.columnWidth,
      columnWrap: columnWrap ?? this.columnWrap,
      columns: columns ?? this.columns,
      contain: contain ?? this.contain,
      containIntrinsicBlockSize:
          containIntrinsicBlockSize ?? this.containIntrinsicBlockSize,
      containIntrinsicHeight:
          containIntrinsicHeight ?? this.containIntrinsicHeight,
      containIntrinsicInlineSize:
          containIntrinsicInlineSize ?? this.containIntrinsicInlineSize,
      containIntrinsicSize: containIntrinsicSize ?? this.containIntrinsicSize,
      containIntrinsicWidth:
          containIntrinsicWidth ?? this.containIntrinsicWidth,
      container: container ?? this.container,
      containerName: containerName ?? this.containerName,
      containerType: containerType ?? this.containerType,
      content: content ?? this.content,
      contentVisibility: contentVisibility ?? this.contentVisibility,
      cornerShape: cornerShape ?? this.cornerShape,
      cornerBlockEndShape: cornerBlockEndShape ?? this.cornerBlockEndShape,
      cornerBlockStartShape:
          cornerBlockStartShape ?? this.cornerBlockStartShape,
      cornerBottomLeftShape:
          cornerBottomLeftShape ?? this.cornerBottomLeftShape,
      cornerBottomRightShape:
          cornerBottomRightShape ?? this.cornerBottomRightShape,
      cornerBottomShape: cornerBottomShape ?? this.cornerBottomShape,
      cornerEndEndShape: cornerEndEndShape ?? this.cornerEndEndShape,
      cornerEndStartShape: cornerEndStartShape ?? this.cornerEndStartShape,
      cornerInlineEndShape: cornerInlineEndShape ?? this.cornerInlineEndShape,
      cornerInlineStartShape:
          cornerInlineStartShape ?? this.cornerInlineStartShape,
      cornerLeftShape: cornerLeftShape ?? this.cornerLeftShape,
      cornerRightShape: cornerRightShape ?? this.cornerRightShape,
      cornerStartEndShape: cornerStartEndShape ?? this.cornerStartEndShape,
      cornerStartStartShape:
          cornerStartStartShape ?? this.cornerStartStartShape,
      cornerTopLeftShape: cornerTopLeftShape ?? this.cornerTopLeftShape,
      cornerTopRightShape: cornerTopRightShape ?? this.cornerTopRightShape,
      cornerTopShape: cornerTopShape ?? this.cornerTopShape,
      counterIncrement: counterIncrement ?? this.counterIncrement,
      counterReset: counterReset ?? this.counterReset,
      counterSet: counterSet ?? this.counterSet,
      cursor: cursor ?? this.cursor,
      cx: cx ?? this.cx,
      cy: cy ?? this.cy,
      d: d ?? this.d,
      direction: direction ?? this.direction,
      display: display ?? this.display,
      dominantBaseline: dominantBaseline ?? this.dominantBaseline,
      dynamicRangeLimit: dynamicRangeLimit ?? this.dynamicRangeLimit,
      emptyCells: emptyCells ?? this.emptyCells,
      fieldSizing: fieldSizing ?? this.fieldSizing,
      fill: fill ?? this.fill,
      fillOpacity: fillOpacity ?? this.fillOpacity,
      fillRule: fillRule ?? this.fillRule,
      filter: filter ?? this.filter,
      flex: flex ?? this.flex,
      flexBasis: flexBasis ?? this.flexBasis,
      flexDirection: flexDirection ?? this.flexDirection,
      flexFlow: flexFlow ?? this.flexFlow,
      flexGrow: flexGrow ?? this.flexGrow,
      flexShrink: flexShrink ?? this.flexShrink,
      flexWrap: flexWrap ?? this.flexWrap,
      float: float ?? this.float,
      floodColor: floodColor ?? this.floodColor,
      floodOpacity: floodOpacity ?? this.floodOpacity,
      font: font ?? this.font,
      fontFamily: fontFamily ?? this.fontFamily,
      fontFeatureSettings: fontFeatureSettings ?? this.fontFeatureSettings,
      fontKerning: fontKerning ?? this.fontKerning,
      fontLanguageOverride: fontLanguageOverride ?? this.fontLanguageOverride,
      fontOpticalSizing: fontOpticalSizing ?? this.fontOpticalSizing,
      fontPalette: fontPalette ?? this.fontPalette,
      fontSize: fontSize ?? this.fontSize,
      fontSizeAdjust: fontSizeAdjust ?? this.fontSizeAdjust,
      fontSmooth: fontSmooth ?? this.fontSmooth,
      fontStretch: fontStretch ?? this.fontStretch,
      fontStyle: fontStyle ?? this.fontStyle,
      fontSynthesis: fontSynthesis ?? this.fontSynthesis,
      fontSynthesisPosition:
          fontSynthesisPosition ?? this.fontSynthesisPosition,
      fontSynthesisSmallCaps:
          fontSynthesisSmallCaps ?? this.fontSynthesisSmallCaps,
      fontSynthesisStyle: fontSynthesisStyle ?? this.fontSynthesisStyle,
      fontSynthesisWeight: fontSynthesisWeight ?? this.fontSynthesisWeight,
      fontVariant: fontVariant ?? this.fontVariant,
      fontVariantAlternates:
          fontVariantAlternates ?? this.fontVariantAlternates,
      fontVariantCaps: fontVariantCaps ?? this.fontVariantCaps,
      fontVariantEastAsian: fontVariantEastAsian ?? this.fontVariantEastAsian,
      fontVariantEmoji: fontVariantEmoji ?? this.fontVariantEmoji,
      fontVariantLigatures: fontVariantLigatures ?? this.fontVariantLigatures,
      fontVariantNumeric: fontVariantNumeric ?? this.fontVariantNumeric,
      fontVariantPosition: fontVariantPosition ?? this.fontVariantPosition,
      fontVariationSettings:
          fontVariationSettings ?? this.fontVariationSettings,
      fontWeight: fontWeight ?? this.fontWeight,
      fontWidth: fontWidth ?? this.fontWidth,
      forcedColorAdjust: forcedColorAdjust ?? this.forcedColorAdjust,
      gap: gap ?? this.gap,
      grid: grid ?? this.grid,
      gridArea: gridArea ?? this.gridArea,
      gridAutoColumns: gridAutoColumns ?? this.gridAutoColumns,
      gridAutoFlow: gridAutoFlow ?? this.gridAutoFlow,
      gridAutoRows: gridAutoRows ?? this.gridAutoRows,
      gridColumn: gridColumn ?? this.gridColumn,
      gridColumnEnd: gridColumnEnd ?? this.gridColumnEnd,
      gridColumnStart: gridColumnStart ?? this.gridColumnStart,
      gridRow: gridRow ?? this.gridRow,
      gridRowEnd: gridRowEnd ?? this.gridRowEnd,
      gridRowStart: gridRowStart ?? this.gridRowStart,
      gridTemplate: gridTemplate ?? this.gridTemplate,
      gridTemplateAreas: gridTemplateAreas ?? this.gridTemplateAreas,
      gridTemplateColumns: gridTemplateColumns ?? this.gridTemplateColumns,
      gridTemplateRows: gridTemplateRows ?? this.gridTemplateRows,
      hangingPunctuation: hangingPunctuation ?? this.hangingPunctuation,
      height: height ?? this.height,
      hyphenateCharacter: hyphenateCharacter ?? this.hyphenateCharacter,
      hyphenateLimitChars: hyphenateLimitChars ?? this.hyphenateLimitChars,
      hyphenateLimitLines: hyphenateLimitLines ?? this.hyphenateLimitLines,
      hyphens: hyphens ?? this.hyphens,
      imageOrientation: imageOrientation ?? this.imageOrientation,
      imageRendering: imageRendering ?? this.imageRendering,
      imageResolution: imageResolution ?? this.imageResolution,
      initialLetter: initialLetter ?? this.initialLetter,
      inlineSize: inlineSize ?? this.inlineSize,
      inset: inset ?? this.inset,
      insetBlock: insetBlock ?? this.insetBlock,
      insetBlockEnd: insetBlockEnd ?? this.insetBlockEnd,
      insetBlockStart: insetBlockStart ?? this.insetBlockStart,
      insetInline: insetInline ?? this.insetInline,
      insetInlineEnd: insetInlineEnd ?? this.insetInlineEnd,
      insetInlineStart: insetInlineStart ?? this.insetInlineStart,
      interactivity: interactivity ?? this.interactivity,
      interestDelay: interestDelay ?? this.interestDelay,
      interestDelayEnd: interestDelayEnd ?? this.interestDelayEnd,
      interestDelayStart: interestDelayStart ?? this.interestDelayStart,
      interpolateSize: interpolateSize ?? this.interpolateSize,
      isolation: isolation ?? this.isolation,
      justifyContent: justifyContent ?? this.justifyContent,
      justifyItems: justifyItems ?? this.justifyItems,
      justifySelf: justifySelf ?? this.justifySelf,
      left: left ?? this.left,
      letterSpacing: letterSpacing ?? this.letterSpacing,
      lightingColor: lightingColor ?? this.lightingColor,
      lineBreak: lineBreak ?? this.lineBreak,
      lineClamp: lineClamp ?? this.lineClamp,
      lineHeight: lineHeight ?? this.lineHeight,
      lineHeightStep: lineHeightStep ?? this.lineHeightStep,
      listStyle: listStyle ?? this.listStyle,
      listStyleImage: listStyleImage ?? this.listStyleImage,
      listStylePosition: listStylePosition ?? this.listStylePosition,
      listStyleType: listStyleType ?? this.listStyleType,
      margin: margin ?? this.margin,
      marginBlock: marginBlock ?? this.marginBlock,
      marginBlockEnd: marginBlockEnd ?? this.marginBlockEnd,
      marginBlockStart: marginBlockStart ?? this.marginBlockStart,
      marginBottom: marginBottom ?? this.marginBottom,
      marginInline: marginInline ?? this.marginInline,
      marginInlineEnd: marginInlineEnd ?? this.marginInlineEnd,
      marginInlineStart: marginInlineStart ?? this.marginInlineStart,
      marginLeft: marginLeft ?? this.marginLeft,
      marginRight: marginRight ?? this.marginRight,
      marginTop: marginTop ?? this.marginTop,
      marginTrim: marginTrim ?? this.marginTrim,
      marker: marker ?? this.marker,
      markerEnd: markerEnd ?? this.markerEnd,
      markerMid: markerMid ?? this.markerMid,
      markerStart: markerStart ?? this.markerStart,
      mask: mask ?? this.mask,
      maskBorder: maskBorder ?? this.maskBorder,
      maskBorderMode: maskBorderMode ?? this.maskBorderMode,
      maskBorderOutset: maskBorderOutset ?? this.maskBorderOutset,
      maskBorderRepeat: maskBorderRepeat ?? this.maskBorderRepeat,
      maskBorderSlice: maskBorderSlice ?? this.maskBorderSlice,
      maskBorderSource: maskBorderSource ?? this.maskBorderSource,
      maskBorderWidth: maskBorderWidth ?? this.maskBorderWidth,
      maskClip: maskClip ?? this.maskClip,
      maskComposite: maskComposite ?? this.maskComposite,
      maskImage: maskImage ?? this.maskImage,
      maskMode: maskMode ?? this.maskMode,
      maskOrigin: maskOrigin ?? this.maskOrigin,
      maskPosition: maskPosition ?? this.maskPosition,
      maskRepeat: maskRepeat ?? this.maskRepeat,
      maskSize: maskSize ?? this.maskSize,
      maskType: maskType ?? this.maskType,
      mathDepth: mathDepth ?? this.mathDepth,
      mathShift: mathShift ?? this.mathShift,
      mathStyle: mathStyle ?? this.mathStyle,
      maxBlockSize: maxBlockSize ?? this.maxBlockSize,
      maxHeight: maxHeight ?? this.maxHeight,
      maxInlineSize: maxInlineSize ?? this.maxInlineSize,
      maxWidth: maxWidth ?? this.maxWidth,
      minBlockSize: minBlockSize ?? this.minBlockSize,
      minHeight: minHeight ?? this.minHeight,
      minInlineSize: minInlineSize ?? this.minInlineSize,
      minWidth: minWidth ?? this.minWidth,
      mixBlendMode: mixBlendMode ?? this.mixBlendMode,
      objectFit: objectFit ?? this.objectFit,
      objectPosition: objectPosition ?? this.objectPosition,
      objectViewBox: objectViewBox ?? this.objectViewBox,
      offset: offset ?? this.offset,
      offsetAnchor: offsetAnchor ?? this.offsetAnchor,
      offsetDistance: offsetDistance ?? this.offsetDistance,
      offsetPath: offsetPath ?? this.offsetPath,
      offsetPosition: offsetPosition ?? this.offsetPosition,
      offsetRotate: offsetRotate ?? this.offsetRotate,
      opacity: opacity ?? this.opacity,
      order: order ?? this.order,
      orphans: orphans ?? this.orphans,
      outline: outline ?? this.outline,
      outlineColor: outlineColor ?? this.outlineColor,
      outlineOffset: outlineOffset ?? this.outlineOffset,
      outlineStyle: outlineStyle ?? this.outlineStyle,
      outlineWidth: outlineWidth ?? this.outlineWidth,
      overflow: overflow ?? this.overflow,
      overflowAnchor: overflowAnchor ?? this.overflowAnchor,
      overflowBlock: overflowBlock ?? this.overflowBlock,
      overflowClipMargin: overflowClipMargin ?? this.overflowClipMargin,
      overflowInline: overflowInline ?? this.overflowInline,
      overflowWrap: overflowWrap ?? this.overflowWrap,
      overflowX: overflowX ?? this.overflowX,
      overflowY: overflowY ?? this.overflowY,
      overlay: overlay ?? this.overlay,
      overscrollBehavior: overscrollBehavior ?? this.overscrollBehavior,
      overscrollBehaviorBlock:
          overscrollBehaviorBlock ?? this.overscrollBehaviorBlock,
      overscrollBehaviorInline:
          overscrollBehaviorInline ?? this.overscrollBehaviorInline,
      overscrollBehaviorX: overscrollBehaviorX ?? this.overscrollBehaviorX,
      overscrollBehaviorY: overscrollBehaviorY ?? this.overscrollBehaviorY,
      padding: padding ?? this.padding,
      paddingBlock: paddingBlock ?? this.paddingBlock,
      paddingBlockEnd: paddingBlockEnd ?? this.paddingBlockEnd,
      paddingBlockStart: paddingBlockStart ?? this.paddingBlockStart,
      paddingBottom: paddingBottom ?? this.paddingBottom,
      paddingInline: paddingInline ?? this.paddingInline,
      paddingInlineEnd: paddingInlineEnd ?? this.paddingInlineEnd,
      paddingInlineStart: paddingInlineStart ?? this.paddingInlineStart,
      paddingLeft: paddingLeft ?? this.paddingLeft,
      paddingRight: paddingRight ?? this.paddingRight,
      paddingTop: paddingTop ?? this.paddingTop,
      page: page ?? this.page,
      pageBreakAfter: pageBreakAfter ?? this.pageBreakAfter,
      pageBreakBefore: pageBreakBefore ?? this.pageBreakBefore,
      pageBreakInside: pageBreakInside ?? this.pageBreakInside,
      paintOrder: paintOrder ?? this.paintOrder,
      pathLength: pathLength ?? this.pathLength,
      perspective: perspective ?? this.perspective,
      perspectiveOrigin: perspectiveOrigin ?? this.perspectiveOrigin,
      placeContent: placeContent ?? this.placeContent,
      placeItems: placeItems ?? this.placeItems,
      placeSelf: placeSelf ?? this.placeSelf,
      pointerEvents: pointerEvents ?? this.pointerEvents,
      position: position ?? this.position,
      positionAnchor: positionAnchor ?? this.positionAnchor,
      positionArea: positionArea ?? this.positionArea,
      positionTry: positionTry ?? this.positionTry,
      positionTryFallbacks: positionTryFallbacks ?? this.positionTryFallbacks,
      positionTryOrder: positionTryOrder ?? this.positionTryOrder,
      positionVisibility: positionVisibility ?? this.positionVisibility,
      printColorAdjust: printColorAdjust ?? this.printColorAdjust,
      quotes: quotes ?? this.quotes,
      r: r ?? this.r,
      readingFlow: readingFlow ?? this.readingFlow,
      readingOrder: readingOrder ?? this.readingOrder,
      resize: resize ?? this.resize,
      right: right ?? this.right,
      rotate: rotate ?? this.rotate,
      rowGap: rowGap ?? this.rowGap,
      rubyAlign: rubyAlign ?? this.rubyAlign,
      rubyOverhang: rubyOverhang ?? this.rubyOverhang,
      rubyPosition: rubyPosition ?? this.rubyPosition,
      rx: rx ?? this.rx,
      ry: ry ?? this.ry,
      scale: scale ?? this.scale,
      scrollBehavior: scrollBehavior ?? this.scrollBehavior,
      scrollInitialTarget: scrollInitialTarget ?? this.scrollInitialTarget,
      scrollMargin: scrollMargin ?? this.scrollMargin,
      scrollMarginBlock: scrollMarginBlock ?? this.scrollMarginBlock,
      scrollMarginBlockEnd: scrollMarginBlockEnd ?? this.scrollMarginBlockEnd,
      scrollMarginBlockStart:
          scrollMarginBlockStart ?? this.scrollMarginBlockStart,
      scrollMarginBottom: scrollMarginBottom ?? this.scrollMarginBottom,
      scrollMarginInline: scrollMarginInline ?? this.scrollMarginInline,
      scrollMarginInlineEnd:
          scrollMarginInlineEnd ?? this.scrollMarginInlineEnd,
      scrollMarginInlineStart:
          scrollMarginInlineStart ?? this.scrollMarginInlineStart,
      scrollMarginLeft: scrollMarginLeft ?? this.scrollMarginLeft,
      scrollMarginRight: scrollMarginRight ?? this.scrollMarginRight,
      scrollMarginTop: scrollMarginTop ?? this.scrollMarginTop,
      scrollMarkerGroup: scrollMarkerGroup ?? this.scrollMarkerGroup,
      scrollPadding: scrollPadding ?? this.scrollPadding,
      scrollPaddingBlock: scrollPaddingBlock ?? this.scrollPaddingBlock,
      scrollPaddingBlockEnd:
          scrollPaddingBlockEnd ?? this.scrollPaddingBlockEnd,
      scrollPaddingBlockStart:
          scrollPaddingBlockStart ?? this.scrollPaddingBlockStart,
      scrollPaddingBottom: scrollPaddingBottom ?? this.scrollPaddingBottom,
      scrollPaddingInline: scrollPaddingInline ?? this.scrollPaddingInline,
      scrollPaddingInlineEnd:
          scrollPaddingInlineEnd ?? this.scrollPaddingInlineEnd,
      scrollPaddingInlineStart:
          scrollPaddingInlineStart ?? this.scrollPaddingInlineStart,
      scrollPaddingLeft: scrollPaddingLeft ?? this.scrollPaddingLeft,
      scrollPaddingRight: scrollPaddingRight ?? this.scrollPaddingRight,
      scrollPaddingTop: scrollPaddingTop ?? this.scrollPaddingTop,
      scrollSnapAlign: scrollSnapAlign ?? this.scrollSnapAlign,
      scrollSnapStop: scrollSnapStop ?? this.scrollSnapStop,
      scrollSnapType: scrollSnapType ?? this.scrollSnapType,
      scrollTargetGroup: scrollTargetGroup ?? this.scrollTargetGroup,
      scrollTimeline: scrollTimeline ?? this.scrollTimeline,
      scrollTimelineAxis: scrollTimelineAxis ?? this.scrollTimelineAxis,
      scrollTimelineName: scrollTimelineName ?? this.scrollTimelineName,
      scrollbarColor: scrollbarColor ?? this.scrollbarColor,
      scrollbarGutter: scrollbarGutter ?? this.scrollbarGutter,
      scrollbarWidth: scrollbarWidth ?? this.scrollbarWidth,
      shapeImageThreshold: shapeImageThreshold ?? this.shapeImageThreshold,
      shapeMargin: shapeMargin ?? this.shapeMargin,
      shapeOutside: shapeOutside ?? this.shapeOutside,
      shapeRendering: shapeRendering ?? this.shapeRendering,
      speakAs: speakAs ?? this.speakAs,
      stopColor: stopColor ?? this.stopColor,
      stopOpacity: stopOpacity ?? this.stopOpacity,
      stroke: stroke ?? this.stroke,
      strokeDasharray: strokeDasharray ?? this.strokeDasharray,
      strokeDashoffset: strokeDashoffset ?? this.strokeDashoffset,
      strokeLinecap: strokeLinecap ?? this.strokeLinecap,
      strokeLinejoin: strokeLinejoin ?? this.strokeLinejoin,
      strokeMiterlimit: strokeMiterlimit ?? this.strokeMiterlimit,
      strokeOpacity: strokeOpacity ?? this.strokeOpacity,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      tabSize: tabSize ?? this.tabSize,
      tableLayout: tableLayout ?? this.tableLayout,
      textAlign: textAlign ?? this.textAlign,
      textAlignLast: textAlignLast ?? this.textAlignLast,
      textAnchor: textAnchor ?? this.textAnchor,
      textAutospace: textAutospace ?? this.textAutospace,
      textBox: textBox ?? this.textBox,
      textBoxEdge: textBoxEdge ?? this.textBoxEdge,
      textBoxTrim: textBoxTrim ?? this.textBoxTrim,
      textCombineUpright: textCombineUpright ?? this.textCombineUpright,
      textDecoration: textDecoration ?? this.textDecoration,
      textDecorationColor: textDecorationColor ?? this.textDecorationColor,
      textDecorationInset: textDecorationInset ?? this.textDecorationInset,
      textDecorationLine: textDecorationLine ?? this.textDecorationLine,
      textDecorationSkip: textDecorationSkip ?? this.textDecorationSkip,
      textDecorationSkipInk:
          textDecorationSkipInk ?? this.textDecorationSkipInk,
      textDecorationStyle: textDecorationStyle ?? this.textDecorationStyle,
      textDecorationThickness:
          textDecorationThickness ?? this.textDecorationThickness,
      textEmphasis: textEmphasis ?? this.textEmphasis,
      textEmphasisColor: textEmphasisColor ?? this.textEmphasisColor,
      textEmphasisPosition: textEmphasisPosition ?? this.textEmphasisPosition,
      textEmphasisStyle: textEmphasisStyle ?? this.textEmphasisStyle,
      textIndent: textIndent ?? this.textIndent,
      textJustify: textJustify ?? this.textJustify,
      textOrientation: textOrientation ?? this.textOrientation,
      textOverflow: textOverflow ?? this.textOverflow,
      textRendering: textRendering ?? this.textRendering,
      textShadow: textShadow ?? this.textShadow,
      textSizeAdjust: textSizeAdjust ?? this.textSizeAdjust,
      textSpacingTrim: textSpacingTrim ?? this.textSpacingTrim,
      textTransform: textTransform ?? this.textTransform,
      textUnderlineOffset: textUnderlineOffset ?? this.textUnderlineOffset,
      textUnderlinePosition:
          textUnderlinePosition ?? this.textUnderlinePosition,
      textWrap: textWrap ?? this.textWrap,
      textWrapMode: textWrapMode ?? this.textWrapMode,
      textWrapStyle: textWrapStyle ?? this.textWrapStyle,
      timelineScope: timelineScope ?? this.timelineScope,
      top: top ?? this.top,
      touchAction: touchAction ?? this.touchAction,
      transform: transform ?? this.transform,
      transformBox: transformBox ?? this.transformBox,
      transformOrigin: transformOrigin ?? this.transformOrigin,
      transformStyle: transformStyle ?? this.transformStyle,
      transition: transition ?? this.transition,
      transitionBehavior: transitionBehavior ?? this.transitionBehavior,
      transitionDelay: transitionDelay ?? this.transitionDelay,
      transitionDuration: transitionDuration ?? this.transitionDuration,
      transitionProperty: transitionProperty ?? this.transitionProperty,
      transitionTimingFunction:
          transitionTimingFunction ?? this.transitionTimingFunction,
      translate: translate ?? this.translate,
      unicodeBidi: unicodeBidi ?? this.unicodeBidi,
      userModify: userModify ?? this.userModify,
      userSelect: userSelect ?? this.userSelect,
      vectorEffect: vectorEffect ?? this.vectorEffect,
      verticalAlign: verticalAlign ?? this.verticalAlign,
      viewTimeline: viewTimeline ?? this.viewTimeline,
      viewTimelineAxis: viewTimelineAxis ?? this.viewTimelineAxis,
      viewTimelineInset: viewTimelineInset ?? this.viewTimelineInset,
      viewTimelineName: viewTimelineName ?? this.viewTimelineName,
      viewTransitionClass: viewTransitionClass ?? this.viewTransitionClass,
      viewTransitionName: viewTransitionName ?? this.viewTransitionName,
      visibility: visibility ?? this.visibility,
      whiteSpace: whiteSpace ?? this.whiteSpace,
      whiteSpaceCollapse: whiteSpaceCollapse ?? this.whiteSpaceCollapse,
      widows: widows ?? this.widows,
      width: width ?? this.width,
      willChange: willChange ?? this.willChange,
      wordBreak: wordBreak ?? this.wordBreak,
      wordSpacing: wordSpacing ?? this.wordSpacing,
      wordWrap: wordWrap ?? this.wordWrap,
      wrapInside: wrapInside ?? this.wrapInside,
      writingMode: writingMode ?? this.writingMode,
      x: x ?? this.x,
      y: y ?? this.y,
      zIndex: zIndex ?? this.zIndex,
      zoom: zoom ?? this.zoom,
      webkitBoxReflect: webkitBoxReflect ?? this.webkitBoxReflect,
      webkitBorderBefore: webkitBorderBefore ?? this.webkitBorderBefore,
      webkitLineClamp: webkitLineClamp ?? this.webkitLineClamp,
      webkitMaskBoxImage: webkitMaskBoxImage ?? this.webkitMaskBoxImage,
      webkitMaskComposite: webkitMaskComposite ?? this.webkitMaskComposite,
      webkitMaskPositionX: webkitMaskPositionX ?? this.webkitMaskPositionX,
      webkitMaskPositionY: webkitMaskPositionY ?? this.webkitMaskPositionY,
      webkitMaskRepeatX: webkitMaskRepeatX ?? this.webkitMaskRepeatX,
      webkitMaskRepeatY: webkitMaskRepeatY ?? this.webkitMaskRepeatY,
      webkitTapHighlightColor:
          webkitTapHighlightColor ?? this.webkitTapHighlightColor,
      webkitTextFillColor: webkitTextFillColor ?? this.webkitTextFillColor,
      webkitTextSecurity: webkitTextSecurity ?? this.webkitTextSecurity,
      webkitTextStroke: webkitTextStroke ?? this.webkitTextStroke,
      webkitTextStrokeColor:
          webkitTextStrokeColor ?? this.webkitTextStrokeColor,
      webkitTextStrokeWidth:
          webkitTextStrokeWidth ?? this.webkitTextStrokeWidth,
      webkitTouchCallout: webkitTouchCallout ?? this.webkitTouchCallout,
      webkitAppearance: webkitAppearance ?? this.webkitAppearance,
      webkitBackdropFilter: webkitBackdropFilter ?? this.webkitBackdropFilter,
      webkitUserSelect: webkitUserSelect ?? this.webkitUserSelect,
      webkitFontSmoothing: webkitFontSmoothing ?? this.webkitFontSmoothing,
      mozFloatEdge: mozFloatEdge ?? this.mozFloatEdge,
      mozForceBrokenImageIcon:
          mozForceBrokenImageIcon ?? this.mozForceBrokenImageIcon,
      mozOrient: mozOrient ?? this.mozOrient,
      mozUserFocus: mozUserFocus ?? this.mozUserFocus,
      mozUserInput: mozUserInput ?? this.mozUserInput,
      mozOsxFontSmoothing: mozOsxFontSmoothing ?? this.mozOsxFontSmoothing,
    );
  }

  Decoration merge(Decoration? other) {
    if (other == null) return this;
    final keys = other.toMap().keys.toSet();
    final mergedRaw = {...raw};
    mergedRaw.removeWhere((key, value) => keys.contains(key));
    mergedRaw.addAll(other.raw);
    return copyWith(
      raw: mergedRaw,
      scrollBar: other.scrollBar,
      highlightLanguage: other.highlightLanguage,
      accentColor: other.accentColor,
      alignContent: other.alignContent,
      alignItems: other.alignItems,
      alignSelf: other.alignSelf,
      alignmentBaseline: other.alignmentBaseline,
      all: other.all,
      anchorName: other.anchorName,
      anchorScope: other.anchorScope,
      animation: other.animation,
      animationComposition: other.animationComposition,
      animationDelay: other.animationDelay,
      animationDirection: other.animationDirection,
      animationDuration: other.animationDuration,
      animationFillMode: other.animationFillMode,
      animationIterationCount: other.animationIterationCount,
      animationName: other.animationName,
      animationPlayState: other.animationPlayState,
      animationRange: other.animationRange,
      animationRangeEnd: other.animationRangeEnd,
      animationRangeStart: other.animationRangeStart,
      animationTimeline: other.animationTimeline,
      animationTimingFunction: other.animationTimingFunction,
      appearance: other.appearance,
      aspectRatio: other.aspectRatio,
      backdropFilter: other.backdropFilter,
      backfaceVisibility: other.backfaceVisibility,
      background: other.background,
      backgroundAttachment: other.backgroundAttachment,
      backgroundBlendMode: other.backgroundBlendMode,
      backgroundClip: other.backgroundClip,
      backgroundColor: other.backgroundColor,
      backgroundImage: other.backgroundImage,
      backgroundOrigin: other.backgroundOrigin,
      backgroundPosition: other.backgroundPosition,
      backgroundPositionX: other.backgroundPositionX,
      backgroundPositionY: other.backgroundPositionY,
      backgroundRepeat: other.backgroundRepeat,
      backgroundRepeatX: other.backgroundRepeatX,
      backgroundRepeatY: other.backgroundRepeatY,
      backgroundSize: other.backgroundSize,
      baselineShift: other.baselineShift,
      baselineSource: other.baselineSource,
      blockSize: other.blockSize,
      border: other.border,
      borderBlock: other.borderBlock,
      borderBlockColor: other.borderBlockColor,
      borderBlockEnd: other.borderBlockEnd,
      borderBlockEndColor: other.borderBlockEndColor,
      borderBlockEndStyle: other.borderBlockEndStyle,
      borderBlockEndWidth: other.borderBlockEndWidth,
      borderBlockStart: other.borderBlockStart,
      borderBlockStartColor: other.borderBlockStartColor,
      borderBlockStartStyle: other.borderBlockStartStyle,
      borderBlockStartWidth: other.borderBlockStartWidth,
      borderBlockStyle: other.borderBlockStyle,
      borderBlockWidth: other.borderBlockWidth,
      borderBottom: other.borderBottom,
      borderBottomColor: other.borderBottomColor,
      borderBottomLeftRadius: other.borderBottomLeftRadius,
      borderBottomRightRadius: other.borderBottomRightRadius,
      borderBottomStyle: other.borderBottomStyle,
      borderBottomWidth: other.borderBottomWidth,
      borderCollapse: other.borderCollapse,
      borderColor: other.borderColor,
      borderEndEndRadius: other.borderEndEndRadius,
      borderEndStartRadius: other.borderEndStartRadius,
      borderImage: other.borderImage,
      borderImageOutset: other.borderImageOutset,
      borderImageRepeat: other.borderImageRepeat,
      borderImageSlice: other.borderImageSlice,
      borderImageSource: other.borderImageSource,
      borderImageWidth: other.borderImageWidth,
      borderInline: other.borderInline,
      borderInlineColor: other.borderInlineColor,
      borderInlineEnd: other.borderInlineEnd,
      borderInlineEndColor: other.borderInlineEndColor,
      borderInlineEndStyle: other.borderInlineEndStyle,
      borderInlineEndWidth: other.borderInlineEndWidth,
      borderInlineStart: other.borderInlineStart,
      borderInlineStartColor: other.borderInlineStartColor,
      borderInlineStartStyle: other.borderInlineStartStyle,
      borderInlineStartWidth: other.borderInlineStartWidth,
      borderInlineStyle: other.borderInlineStyle,
      borderInlineWidth: other.borderInlineWidth,
      borderLeft: other.borderLeft,
      borderLeftColor: other.borderLeftColor,
      borderLeftStyle: other.borderLeftStyle,
      borderLeftWidth: other.borderLeftWidth,
      borderRadius: other.borderRadius,
      borderRight: other.borderRight,
      borderRightColor: other.borderRightColor,
      borderRightStyle: other.borderRightStyle,
      borderRightWidth: other.borderRightWidth,
      borderSpacing: other.borderSpacing,
      borderStartEndRadius: other.borderStartEndRadius,
      borderStartStartRadius: other.borderStartStartRadius,
      borderStyle: other.borderStyle,
      borderTop: other.borderTop,
      borderTopColor: other.borderTopColor,
      borderTopLeftRadius: other.borderTopLeftRadius,
      borderTopRightRadius: other.borderTopRightRadius,
      borderTopStyle: other.borderTopStyle,
      borderTopWidth: other.borderTopWidth,
      borderWidth: other.borderWidth,
      bottom: other.bottom,
      boxAlign: other.boxAlign,
      boxDecorationBreak: other.boxDecorationBreak,
      boxDirection: other.boxDirection,
      boxFlex: other.boxFlex,
      boxFlexGroup: other.boxFlexGroup,
      boxLines: other.boxLines,
      boxOrdinalGroup: other.boxOrdinalGroup,
      boxOrient: other.boxOrient,
      boxPack: other.boxPack,
      boxShadow: other.boxShadow,
      boxSizing: other.boxSizing,
      breakAfter: other.breakAfter,
      breakBefore: other.breakBefore,
      breakInside: other.breakInside,
      captionSide: other.captionSide,
      caret: other.caret,
      caretAnimation: other.caretAnimation,
      caretColor: other.caretColor,
      caretShape: other.caretShape,
      clear: other.clear,
      clip: other.clip,
      clipPath: other.clipPath,
      clipRule: other.clipRule,
      color: other.color,
      colorInterpolation: other.colorInterpolation,
      colorInterpolationFilters: other.colorInterpolationFilters,
      colorScheme: other.colorScheme,
      columnCount: other.columnCount,
      columnFill: other.columnFill,
      columnGap: other.columnGap,
      columnHeight: other.columnHeight,
      columnRule: other.columnRule,
      columnRuleColor: other.columnRuleColor,
      columnRuleStyle: other.columnRuleStyle,
      columnRuleWidth: other.columnRuleWidth,
      columnSpan: other.columnSpan,
      columnWidth: other.columnWidth,
      columnWrap: other.columnWrap,
      columns: other.columns,
      contain: other.contain,
      containIntrinsicBlockSize: other.containIntrinsicBlockSize,
      containIntrinsicHeight: other.containIntrinsicHeight,
      containIntrinsicInlineSize: other.containIntrinsicInlineSize,
      containIntrinsicSize: other.containIntrinsicSize,
      containIntrinsicWidth: other.containIntrinsicWidth,
      container: other.container,
      containerName: other.containerName,
      containerType: other.containerType,
      content: other.content,
      contentVisibility: other.contentVisibility,
      cornerShape: other.cornerShape,
      cornerBlockEndShape: other.cornerBlockEndShape,
      cornerBlockStartShape: other.cornerBlockStartShape,
      cornerBottomLeftShape: other.cornerBottomLeftShape,
      cornerBottomRightShape: other.cornerBottomRightShape,
      cornerBottomShape: other.cornerBottomShape,
      cornerEndEndShape: other.cornerEndEndShape,
      cornerEndStartShape: other.cornerEndStartShape,
      cornerInlineEndShape: other.cornerInlineEndShape,
      cornerInlineStartShape: other.cornerInlineStartShape,
      cornerLeftShape: other.cornerLeftShape,
      cornerRightShape: other.cornerRightShape,
      cornerStartEndShape: other.cornerStartEndShape,
      cornerStartStartShape: other.cornerStartStartShape,
      cornerTopLeftShape: other.cornerTopLeftShape,
      cornerTopRightShape: other.cornerTopRightShape,
      cornerTopShape: other.cornerTopShape,
      counterIncrement: other.counterIncrement,
      counterReset: other.counterReset,
      counterSet: other.counterSet,
      cursor: other.cursor,
      cx: other.cx,
      cy: other.cy,
      d: other.d,
      direction: other.direction,
      display: other.display,
      dominantBaseline: other.dominantBaseline,
      dynamicRangeLimit: other.dynamicRangeLimit,
      emptyCells: other.emptyCells,
      fieldSizing: other.fieldSizing,
      fill: other.fill,
      fillOpacity: other.fillOpacity,
      fillRule: other.fillRule,
      filter: other.filter,
      flex: other.flex,
      flexBasis: other.flexBasis,
      flexDirection: other.flexDirection,
      flexFlow: other.flexFlow,
      flexGrow: other.flexGrow,
      flexShrink: other.flexShrink,
      flexWrap: other.flexWrap,
      float: other.float,
      floodColor: other.floodColor,
      floodOpacity: other.floodOpacity,
      font: other.font,
      fontFamily: other.fontFamily,
      fontFeatureSettings: other.fontFeatureSettings,
      fontKerning: other.fontKerning,
      fontLanguageOverride: other.fontLanguageOverride,
      fontOpticalSizing: other.fontOpticalSizing,
      fontPalette: other.fontPalette,
      fontSize: other.fontSize,
      fontSizeAdjust: other.fontSizeAdjust,
      fontSmooth: other.fontSmooth,
      fontStretch: other.fontStretch,
      fontStyle: other.fontStyle,
      fontSynthesis: other.fontSynthesis,
      fontSynthesisPosition: other.fontSynthesisPosition,
      fontSynthesisSmallCaps: other.fontSynthesisSmallCaps,
      fontSynthesisStyle: other.fontSynthesisStyle,
      fontSynthesisWeight: other.fontSynthesisWeight,
      fontVariant: other.fontVariant,
      fontVariantAlternates: other.fontVariantAlternates,
      fontVariantCaps: other.fontVariantCaps,
      fontVariantEastAsian: other.fontVariantEastAsian,
      fontVariantEmoji: other.fontVariantEmoji,
      fontVariantLigatures: other.fontVariantLigatures,
      fontVariantNumeric: other.fontVariantNumeric,
      fontVariantPosition: other.fontVariantPosition,
      fontVariationSettings: other.fontVariationSettings,
      fontWeight: other.fontWeight,
      fontWidth: other.fontWidth,
      forcedColorAdjust: other.forcedColorAdjust,
      gap: other.gap,
      grid: other.grid,
      gridArea: other.gridArea,
      gridAutoColumns: other.gridAutoColumns,
      gridAutoFlow: other.gridAutoFlow,
      gridAutoRows: other.gridAutoRows,
      gridColumn: other.gridColumn,
      gridColumnEnd: other.gridColumnEnd,
      gridColumnStart: other.gridColumnStart,
      gridRow: other.gridRow,
      gridRowEnd: other.gridRowEnd,
      gridRowStart: other.gridRowStart,
      gridTemplate: other.gridTemplate,
      gridTemplateAreas: other.gridTemplateAreas,
      gridTemplateColumns: other.gridTemplateColumns,
      gridTemplateRows: other.gridTemplateRows,
      hangingPunctuation: other.hangingPunctuation,
      height: other.height,
      hyphenateCharacter: other.hyphenateCharacter,
      hyphenateLimitChars: other.hyphenateLimitChars,
      hyphenateLimitLines: other.hyphenateLimitLines,
      hyphens: other.hyphens,
      imageOrientation: other.imageOrientation,
      imageRendering: other.imageRendering,
      imageResolution: other.imageResolution,
      initialLetter: other.initialLetter,
      inlineSize: other.inlineSize,
      inset: other.inset,
      insetBlock: other.insetBlock,
      insetBlockEnd: other.insetBlockEnd,
      insetBlockStart: other.insetBlockStart,
      insetInline: other.insetInline,
      insetInlineEnd: other.insetInlineEnd,
      insetInlineStart: other.insetInlineStart,
      interactivity: other.interactivity,
      interestDelay: other.interestDelay,
      interestDelayEnd: other.interestDelayEnd,
      interestDelayStart: other.interestDelayStart,
      interpolateSize: other.interpolateSize,
      isolation: other.isolation,
      justifyContent: other.justifyContent,
      justifyItems: other.justifyItems,
      justifySelf: other.justifySelf,
      left: other.left,
      letterSpacing: other.letterSpacing,
      lightingColor: other.lightingColor,
      lineBreak: other.lineBreak,
      lineClamp: other.lineClamp,
      lineHeight: other.lineHeight,
      lineHeightStep: other.lineHeightStep,
      listStyle: other.listStyle,
      listStyleImage: other.listStyleImage,
      listStylePosition: other.listStylePosition,
      listStyleType: other.listStyleType,
      margin: other.margin,
      marginBlock: other.marginBlock,
      marginBlockEnd: other.marginBlockEnd,
      marginBlockStart: other.marginBlockStart,
      marginBottom: other.marginBottom,
      marginInline: other.marginInline,
      marginInlineEnd: other.marginInlineEnd,
      marginInlineStart: other.marginInlineStart,
      marginLeft: other.marginLeft,
      marginRight: other.marginRight,
      marginTop: other.marginTop,
      marginTrim: other.marginTrim,
      marker: other.marker,
      markerEnd: other.markerEnd,
      markerMid: other.markerMid,
      markerStart: other.markerStart,
      mask: other.mask,
      maskBorder: other.maskBorder,
      maskBorderMode: other.maskBorderMode,
      maskBorderOutset: other.maskBorderOutset,
      maskBorderRepeat: other.maskBorderRepeat,
      maskBorderSlice: other.maskBorderSlice,
      maskBorderSource: other.maskBorderSource,
      maskBorderWidth: other.maskBorderWidth,
      maskClip: other.maskClip,
      maskComposite: other.maskComposite,
      maskImage: other.maskImage,
      maskMode: other.maskMode,
      maskOrigin: other.maskOrigin,
      maskPosition: other.maskPosition,
      maskRepeat: other.maskRepeat,
      maskSize: other.maskSize,
      maskType: other.maskType,
      mathDepth: other.mathDepth,
      mathShift: other.mathShift,
      mathStyle: other.mathStyle,
      maxBlockSize: other.maxBlockSize,
      maxHeight: other.maxHeight,
      maxInlineSize: other.maxInlineSize,
      maxWidth: other.maxWidth,
      minBlockSize: other.minBlockSize,
      minHeight: other.minHeight,
      minInlineSize: other.minInlineSize,
      minWidth: other.minWidth,
      mixBlendMode: other.mixBlendMode,
      objectFit: other.objectFit,
      objectPosition: other.objectPosition,
      objectViewBox: other.objectViewBox,
      offset: other.offset,
      offsetAnchor: other.offsetAnchor,
      offsetDistance: other.offsetDistance,
      offsetPath: other.offsetPath,
      offsetPosition: other.offsetPosition,
      offsetRotate: other.offsetRotate,
      opacity: other.opacity,
      order: other.order,
      orphans: other.orphans,
      outline: other.outline,
      outlineColor: other.outlineColor,
      outlineOffset: other.outlineOffset,
      outlineStyle: other.outlineStyle,
      outlineWidth: other.outlineWidth,
      overflow: other.overflow,
      overflowAnchor: other.overflowAnchor,
      overflowBlock: other.overflowBlock,
      overflowClipMargin: other.overflowClipMargin,
      overflowInline: other.overflowInline,
      overflowWrap: other.overflowWrap,
      overflowX: other.overflowX,
      overflowY: other.overflowY,
      overlay: other.overlay,
      overscrollBehavior: other.overscrollBehavior,
      overscrollBehaviorBlock: other.overscrollBehaviorBlock,
      overscrollBehaviorInline: other.overscrollBehaviorInline,
      overscrollBehaviorX: other.overscrollBehaviorX,
      overscrollBehaviorY: other.overscrollBehaviorY,
      padding: other.padding,
      paddingBlock: other.paddingBlock,
      paddingBlockEnd: other.paddingBlockEnd,
      paddingBlockStart: other.paddingBlockStart,
      paddingBottom: other.paddingBottom,
      paddingInline: other.paddingInline,
      paddingInlineEnd: other.paddingInlineEnd,
      paddingInlineStart: other.paddingInlineStart,
      paddingLeft: other.paddingLeft,
      paddingRight: other.paddingRight,
      paddingTop: other.paddingTop,
      page: other.page,
      pageBreakAfter: other.pageBreakAfter,
      pageBreakBefore: other.pageBreakBefore,
      pageBreakInside: other.pageBreakInside,
      paintOrder: other.paintOrder,
      pathLength: other.pathLength,
      perspective: other.perspective,
      perspectiveOrigin: other.perspectiveOrigin,
      placeContent: other.placeContent,
      placeItems: other.placeItems,
      placeSelf: other.placeSelf,
      pointerEvents: other.pointerEvents,
      position: other.position,
      positionAnchor: other.positionAnchor,
      positionArea: other.positionArea,
      positionTry: other.positionTry,
      positionTryFallbacks: other.positionTryFallbacks,
      positionTryOrder: other.positionTryOrder,
      positionVisibility: other.positionVisibility,
      printColorAdjust: other.printColorAdjust,
      quotes: other.quotes,
      r: other.r,
      readingFlow: other.readingFlow,
      readingOrder: other.readingOrder,
      resize: other.resize,
      right: other.right,
      rotate: other.rotate,
      rowGap: other.rowGap,
      rubyAlign: other.rubyAlign,
      rubyOverhang: other.rubyOverhang,
      rubyPosition: other.rubyPosition,
      rx: other.rx,
      ry: other.ry,
      scale: other.scale,
      scrollBehavior: other.scrollBehavior,
      scrollInitialTarget: other.scrollInitialTarget,
      scrollMargin: other.scrollMargin,
      scrollMarginBlock: other.scrollMarginBlock,
      scrollMarginBlockEnd: other.scrollMarginBlockEnd,
      scrollMarginBlockStart: other.scrollMarginBlockStart,
      scrollMarginBottom: other.scrollMarginBottom,
      scrollMarginInline: other.scrollMarginInline,
      scrollMarginInlineEnd: other.scrollMarginInlineEnd,
      scrollMarginInlineStart: other.scrollMarginInlineStart,
      scrollMarginLeft: other.scrollMarginLeft,
      scrollMarginRight: other.scrollMarginRight,
      scrollMarginTop: other.scrollMarginTop,
      scrollMarkerGroup: other.scrollMarkerGroup,
      scrollPadding: other.scrollPadding,
      scrollPaddingBlock: other.scrollPaddingBlock,
      scrollPaddingBlockEnd: other.scrollPaddingBlockEnd,
      scrollPaddingBlockStart: other.scrollPaddingBlockStart,
      scrollPaddingBottom: other.scrollPaddingBottom,
      scrollPaddingInline: other.scrollPaddingInline,
      scrollPaddingInlineEnd: other.scrollPaddingInlineEnd,
      scrollPaddingInlineStart: other.scrollPaddingInlineStart,
      scrollPaddingLeft: other.scrollPaddingLeft,
      scrollPaddingRight: other.scrollPaddingRight,
      scrollPaddingTop: other.scrollPaddingTop,
      scrollSnapAlign: other.scrollSnapAlign,
      scrollSnapStop: other.scrollSnapStop,
      scrollSnapType: other.scrollSnapType,
      scrollTargetGroup: other.scrollTargetGroup,
      scrollTimeline: other.scrollTimeline,
      scrollTimelineAxis: other.scrollTimelineAxis,
      scrollTimelineName: other.scrollTimelineName,
      scrollbarColor: other.scrollbarColor,
      scrollbarGutter: other.scrollbarGutter,
      scrollbarWidth: other.scrollbarWidth,
      shapeImageThreshold: other.shapeImageThreshold,
      shapeMargin: other.shapeMargin,
      shapeOutside: other.shapeOutside,
      shapeRendering: other.shapeRendering,
      speakAs: other.speakAs,
      stopColor: other.stopColor,
      stopOpacity: other.stopOpacity,
      stroke: other.stroke,
      strokeDasharray: other.strokeDasharray,
      strokeDashoffset: other.strokeDashoffset,
      strokeLinecap: other.strokeLinecap,
      strokeLinejoin: other.strokeLinejoin,
      strokeMiterlimit: other.strokeMiterlimit,
      strokeOpacity: other.strokeOpacity,
      strokeWidth: other.strokeWidth,
      tabSize: other.tabSize,
      tableLayout: other.tableLayout,
      textAlign: other.textAlign,
      textAlignLast: other.textAlignLast,
      textAnchor: other.textAnchor,
      textAutospace: other.textAutospace,
      textBox: other.textBox,
      textBoxEdge: other.textBoxEdge,
      textBoxTrim: other.textBoxTrim,
      textCombineUpright: other.textCombineUpright,
      textDecoration: other.textDecoration,
      textDecorationColor: other.textDecorationColor,
      textDecorationInset: other.textDecorationInset,
      textDecorationLine: other.textDecorationLine,
      textDecorationSkip: other.textDecorationSkip,
      textDecorationSkipInk: other.textDecorationSkipInk,
      textDecorationStyle: other.textDecorationStyle,
      textDecorationThickness: other.textDecorationThickness,
      textEmphasis: other.textEmphasis,
      textEmphasisColor: other.textEmphasisColor,
      textEmphasisPosition: other.textEmphasisPosition,
      textEmphasisStyle: other.textEmphasisStyle,
      textIndent: other.textIndent,
      textJustify: other.textJustify,
      textOrientation: other.textOrientation,
      textOverflow: other.textOverflow,
      textRendering: other.textRendering,
      textShadow: other.textShadow,
      textSizeAdjust: other.textSizeAdjust,
      textSpacingTrim: other.textSpacingTrim,
      textTransform: other.textTransform,
      textUnderlineOffset: other.textUnderlineOffset,
      textUnderlinePosition: other.textUnderlinePosition,
      textWrap: other.textWrap,
      textWrapMode: other.textWrapMode,
      textWrapStyle: other.textWrapStyle,
      timelineScope: other.timelineScope,
      top: other.top,
      touchAction: other.touchAction,
      transform: other.transform,
      transformBox: other.transformBox,
      transformOrigin: other.transformOrigin,
      transformStyle: other.transformStyle,
      transition: other.transition,
      transitionBehavior: other.transitionBehavior,
      transitionDelay: other.transitionDelay,
      transitionDuration: other.transitionDuration,
      transitionProperty: other.transitionProperty,
      transitionTimingFunction: other.transitionTimingFunction,
      translate: other.translate,
      unicodeBidi: other.unicodeBidi,
      userModify: other.userModify,
      userSelect: other.userSelect,
      vectorEffect: other.vectorEffect,
      verticalAlign: other.verticalAlign,
      viewTimeline: other.viewTimeline,
      viewTimelineAxis: other.viewTimelineAxis,
      viewTimelineInset: other.viewTimelineInset,
      viewTimelineName: other.viewTimelineName,
      viewTransitionClass: other.viewTransitionClass,
      viewTransitionName: other.viewTransitionName,
      visibility: other.visibility,
      whiteSpace: other.whiteSpace,
      whiteSpaceCollapse: other.whiteSpaceCollapse,
      widows: other.widows,
      width: other.width,
      willChange: other.willChange,
      wordBreak: other.wordBreak,
      wordSpacing: other.wordSpacing,
      wordWrap: other.wordWrap,
      wrapInside: other.wrapInside,
      writingMode: other.writingMode,
      x: other.x,
      y: other.y,
      zIndex: other.zIndex,
      zoom: other.zoom,
      webkitBoxReflect: other.webkitBoxReflect,
      webkitBorderBefore: other.webkitBorderBefore,
      webkitLineClamp: other.webkitLineClamp,
      webkitMaskBoxImage: other.webkitMaskBoxImage,
      webkitMaskComposite: other.webkitMaskComposite,
      webkitMaskPositionX: other.webkitMaskPositionX,
      webkitMaskPositionY: other.webkitMaskPositionY,
      webkitMaskRepeatX: other.webkitMaskRepeatX,
      webkitMaskRepeatY: other.webkitMaskRepeatY,
      webkitTapHighlightColor: other.webkitTapHighlightColor,
      webkitTextFillColor: other.webkitTextFillColor,
      webkitTextSecurity: other.webkitTextSecurity,
      webkitTextStroke: other.webkitTextStroke,
      webkitTextStrokeColor: other.webkitTextStrokeColor,
      webkitTextStrokeWidth: other.webkitTextStrokeWidth,
      webkitTouchCallout: other.webkitTouchCallout,
      webkitAppearance: other.webkitAppearance,
      webkitBackdropFilter: other.webkitBackdropFilter,
      webkitUserSelect: other.webkitUserSelect,
      webkitFontSmoothing: other.webkitFontSmoothing,
      mozFloatEdge: other.mozFloatEdge,
      mozForceBrokenImageIcon: other.mozForceBrokenImageIcon,
      mozOrient: other.mozOrient,
      mozUserFocus: other.mozUserFocus,
      mozUserInput: other.mozUserInput,
      mozOsxFontSmoothing: other.mozOsxFontSmoothing,
    );
  }
}

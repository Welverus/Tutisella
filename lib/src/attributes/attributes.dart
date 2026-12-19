part of '../attributes.dart';

/// [🇬🇧] Holds typed HTML attributes, `data-*` / `aria-*` maps, and DOM event callbacks for a [Block].
///
/// [🇹🇷] Bir [Block] için tipli HTML niteliklerini, `data-*` / `aria-*` haritalarını ve olayları tutar.
///
/// [🇮🇳] [Block] के लिए टाइप किए गए HTML एट्रिब्यूट, `data-*` / `aria-*` और DOM इवेंट्स रखता है।
///
/// Example:
/// ```dart
/// Attributes(id: .value("main"), onClick: HtmlOnClick((d) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Attributes {
  /// [🇬🇧] Custom raw HTML attribute overrides merged onto the element.
  ///
  /// [🇹🇷] Öğeye birleştirilen ham HTML nitelik haritasıdır.
  ///
  /// [🇮🇳] एलिमेंट पर मर्ज किए जाने वाले कस्टम कच्चे HTML एट्रिब्यूट हैं।
  final Map<String, Object?> raw;
  /// [🇬🇧] Custom `data-*` attribute map attached to the HTML element.
  ///
  /// [🇹🇷] HTML öğesine eklenen özel `data-*` nitelik haritasıdır.
  ///
  /// [🇮🇳] HTML एलिमेंट से जुड़े कस्टम `data-*` एट्रिब्यूट का मैप है।
  final Map<String, HtmlDataValue> dataAttributes;
  /// [🇬🇧] Custom `aria-*` accessibility attribute map attached to the HTML element.
  ///
  /// [🇹🇷] HTML öğesine eklenen özel `aria-*` erişilebilirlik nitelik haritasıdır.
  ///
  /// [🇮🇳] HTML एलिमेंट से जुड़े कस्टम `aria-*` एक्सेसिबिलिटी एट्रिब्यूट का मैप है।
  final Map<String, HtmlAriaValue> ariaAttributes;
  /// [🇬🇧] Sets the HTML `abbr` attribute.
  ///
  /// [🇹🇷] HTML `abbr` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `abbr` एट्रिब्यूट सेट करता है।
  final HtmlAbbr? abbr;
  /// [🇬🇧] Sets the HTML `accept` attribute.
  ///
  /// [🇹🇷] HTML `accept` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `accept` एट्रिब्यूट सेट करता है।
  final HtmlAccept? accept;
  /// [🇬🇧] Sets the HTML `acceptcharset` attribute.
  ///
  /// [🇹🇷] HTML `acceptcharset` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `acceptcharset` एट्रिब्यूट सेट करता है।
  final HtmlAcceptCharset? acceptCharset;
  /// [🇬🇧] Sets the HTML `accesskey` attribute.
  ///
  /// [🇹🇷] HTML `accesskey` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `accesskey` एट्रिब्यूट सेट करता है।
  final HtmlAccessKey? accessKey;
  /// [🇬🇧] Sets the HTML `action` attribute.
  ///
  /// [🇹🇷] HTML `action` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `action` एट्रिब्यूट सेट करता है।
  final HtmlAction? action;
  /// [🇬🇧] Sets the HTML `align` attribute.
  ///
  /// [🇹🇷] HTML `align` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `align` एट्रिब्यूट सेट करता है।
  final HtmlAlign? align;
  /// [🇬🇧] Sets the HTML `alink` attribute.
  ///
  /// [🇹🇷] HTML `alink` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `alink` एट्रिब्यूट सेट करता है।
  final HtmlAlink? alink;
  /// [🇬🇧] Sets the HTML `allow` attribute.
  ///
  /// [🇹🇷] HTML `allow` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `allow` एट्रिब्यूट सेट करता है।
  final HtmlAllow? allow;
  /// [🇬🇧] Sets the HTML `allowfullscreen` attribute.
  ///
  /// [🇹🇷] HTML `allowfullscreen` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `allowfullscreen` एट्रिब्यूट सेट करता है।
  final HtmlAllowFullscreen? allowFullscreen;
  /// [🇬🇧] Sets the HTML `allowpaymentrequest` attribute.
  ///
  /// [🇹🇷] HTML `allowpaymentrequest` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `allowpaymentrequest` एट्रिब्यूट सेट करता है।
  final HtmlAllowPaymentRequest? allowPaymentRequest;
  /// [🇬🇧] Sets the HTML `alpha` attribute.
  ///
  /// [🇹🇷] HTML `alpha` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `alpha` एट्रिब्यूट सेट करता है।
  final HtmlAlpha? alpha;
  /// [🇬🇧] Sets the HTML `alt` attribute.
  ///
  /// [🇹🇷] HTML `alt` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `alt` एट्रिब्यूट सेट करता है।
  final HtmlAlt? alt;
  /// [🇬🇧] Sets the HTML `archive` attribute.
  ///
  /// [🇹🇷] HTML `archive` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `archive` एट्रिब्यूट सेट करता है।
  final HtmlArchive? archive;
  /// [🇬🇧] Sets the `aria-activedescendant` accessibility attribute.
  ///
  /// [🇹🇷] `aria-activedescendant` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-activedescendant` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaActiveDescendant? ariaActiveDescendant;
  /// [🇬🇧] Sets the `aria-atomic` accessibility attribute.
  ///
  /// [🇹🇷] `aria-atomic` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-atomic` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaAtomic? ariaAtomic;
  /// [🇬🇧] Sets the `aria-autocomplete` accessibility attribute.
  ///
  /// [🇹🇷] `aria-autocomplete` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-autocomplete` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaAutoComplete? ariaAutoComplete;
  /// [🇬🇧] Sets the `aria-braillelabel` accessibility attribute.
  ///
  /// [🇹🇷] `aria-braillelabel` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-braillelabel` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaBrailleLabel? ariaBrailleLabel;
  /// [🇬🇧] Sets the `aria-brailleroledescription` accessibility attribute.
  ///
  /// [🇹🇷] `aria-brailleroledescription` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-brailleroledescription` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaBrailleRoleDescription? ariaBrailleRoleDescription;
  /// [🇬🇧] Sets the `aria-busy` accessibility attribute.
  ///
  /// [🇹🇷] `aria-busy` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-busy` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaBusy? ariaBusy;
  /// [🇬🇧] Sets the `aria-checked` accessibility attribute.
  ///
  /// [🇹🇷] `aria-checked` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-checked` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaChecked? ariaChecked;
  /// [🇬🇧] Sets the `aria-colcount` accessibility attribute.
  ///
  /// [🇹🇷] `aria-colcount` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-colcount` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaColCount? ariaColCount;
  /// [🇬🇧] Sets the `aria-colindex` accessibility attribute.
  ///
  /// [🇹🇷] `aria-colindex` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-colindex` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaColIndex? ariaColIndex;
  /// [🇬🇧] Sets the `aria-colindextext` accessibility attribute.
  ///
  /// [🇹🇷] `aria-colindextext` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-colindextext` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaColIndexText? ariaColIndexText;
  /// [🇬🇧] Sets the `aria-colspan` accessibility attribute.
  ///
  /// [🇹🇷] `aria-colspan` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-colspan` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaColSpan? ariaColSpan;
  /// [🇬🇧] Sets the `aria-controls` accessibility attribute.
  ///
  /// [🇹🇷] `aria-controls` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-controls` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaControls? ariaControls;
  /// [🇬🇧] Sets the `aria-current` accessibility attribute.
  ///
  /// [🇹🇷] `aria-current` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-current` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaCurrent? ariaCurrent;
  /// [🇬🇧] Sets the `aria-describedby` accessibility attribute.
  ///
  /// [🇹🇷] `aria-describedby` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-describedby` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaDescribedBy? ariaDescribedBy;
  /// [🇬🇧] Sets the `aria-description` accessibility attribute.
  ///
  /// [🇹🇷] `aria-description` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-description` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaDescription? ariaDescription;
  /// [🇬🇧] Sets the `aria-details` accessibility attribute.
  ///
  /// [🇹🇷] `aria-details` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-details` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaDetails? ariaDetails;
  /// [🇬🇧] Sets the `aria-disabled` accessibility attribute.
  ///
  /// [🇹🇷] `aria-disabled` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-disabled` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaDisabled? ariaDisabled;
  /// [🇬🇧] Sets the `aria-dropeffect` accessibility attribute.
  ///
  /// [🇹🇷] `aria-dropeffect` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-dropeffect` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaDropeffect? ariaDropeffect;
  /// [🇬🇧] Sets the `aria-errormessage` accessibility attribute.
  ///
  /// [🇹🇷] `aria-errormessage` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-errormessage` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaErrorMessage? ariaErrorMessage;
  /// [🇬🇧] Sets the `aria-expanded` accessibility attribute.
  ///
  /// [🇹🇷] `aria-expanded` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-expanded` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaExpanded? ariaExpanded;
  /// [🇬🇧] Sets the `aria-flowto` accessibility attribute.
  ///
  /// [🇹🇷] `aria-flowto` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-flowto` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaFlowTo? ariaFlowTo;
  /// [🇬🇧] Sets the `aria-grabbed` accessibility attribute.
  ///
  /// [🇹🇷] `aria-grabbed` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-grabbed` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaGrabbed? ariaGrabbed;
  /// [🇬🇧] Sets the `aria-haspopup` accessibility attribute.
  ///
  /// [🇹🇷] `aria-haspopup` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-haspopup` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaHasPopup? ariaHasPopup;
  /// [🇬🇧] Sets the `aria-hidden` accessibility attribute.
  ///
  /// [🇹🇷] `aria-hidden` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-hidden` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaHidden? ariaHidden;
  /// [🇬🇧] Sets the `aria-invalid` accessibility attribute.
  ///
  /// [🇹🇷] `aria-invalid` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-invalid` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaInvalid? ariaInvalid;
  /// [🇬🇧] Sets the `aria-keyshortcuts` accessibility attribute.
  ///
  /// [🇹🇷] `aria-keyshortcuts` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-keyshortcuts` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaKeyShortcuts? ariaKeyShortcuts;
  /// [🇬🇧] Sets the `aria-label` accessibility attribute.
  ///
  /// [🇹🇷] `aria-label` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-label` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaLabel? ariaLabel;
  /// [🇬🇧] Sets the `aria-labelledby` accessibility attribute.
  ///
  /// [🇹🇷] `aria-labelledby` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-labelledby` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaLabelledBy? ariaLabelledBy;
  /// [🇬🇧] Sets the `aria-level` accessibility attribute.
  ///
  /// [🇹🇷] `aria-level` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-level` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaLevel? ariaLevel;
  /// [🇬🇧] Sets the `aria-live` accessibility attribute.
  ///
  /// [🇹🇷] `aria-live` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-live` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaLive? ariaLive;
  /// [🇬🇧] Sets the `aria-modal` accessibility attribute.
  ///
  /// [🇹🇷] `aria-modal` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-modal` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaModal? ariaModal;
  /// [🇬🇧] Sets the `aria-multiline` accessibility attribute.
  ///
  /// [🇹🇷] `aria-multiline` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-multiline` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaMultiLine? ariaMultiLine;
  /// [🇬🇧] Sets the `aria-multiselectable` accessibility attribute.
  ///
  /// [🇹🇷] `aria-multiselectable` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-multiselectable` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaMultiSelectable? ariaMultiSelectable;
  /// [🇬🇧] Sets the `aria-orientation` accessibility attribute.
  ///
  /// [🇹🇷] `aria-orientation` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-orientation` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaOrientation? ariaOrientation;
  /// [🇬🇧] Sets the `aria-owns` accessibility attribute.
  ///
  /// [🇹🇷] `aria-owns` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-owns` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaOwns? ariaOwns;
  /// [🇬🇧] Sets the `aria-placeholder` accessibility attribute.
  ///
  /// [🇹🇷] `aria-placeholder` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-placeholder` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaPlaceholder? ariaPlaceholder;
  /// [🇬🇧] Sets the `aria-posinset` accessibility attribute.
  ///
  /// [🇹🇷] `aria-posinset` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-posinset` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaPosInSet? ariaPosInSet;
  /// [🇬🇧] Sets the `aria-pressed` accessibility attribute.
  ///
  /// [🇹🇷] `aria-pressed` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-pressed` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaPressed? ariaPressed;
  /// [🇬🇧] Sets the `aria-readonly` accessibility attribute.
  ///
  /// [🇹🇷] `aria-readonly` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-readonly` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaReadOnly? ariaReadOnly;
  /// [🇬🇧] Sets the `aria-relevant` accessibility attribute.
  ///
  /// [🇹🇷] `aria-relevant` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-relevant` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaRelevant? ariaRelevant;
  /// [🇬🇧] Sets the `aria-required` accessibility attribute.
  ///
  /// [🇹🇷] `aria-required` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-required` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaRequired? ariaRequired;
  /// [🇬🇧] Sets the `aria-roledescription` accessibility attribute.
  ///
  /// [🇹🇷] `aria-roledescription` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-roledescription` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaRoleDescription? ariaRoleDescription;
  /// [🇬🇧] Sets the `aria-rowcount` accessibility attribute.
  ///
  /// [🇹🇷] `aria-rowcount` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-rowcount` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaRowCount? ariaRowCount;
  /// [🇬🇧] Sets the `aria-rowindex` accessibility attribute.
  ///
  /// [🇹🇷] `aria-rowindex` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-rowindex` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaRowIndex? ariaRowIndex;
  /// [🇬🇧] Sets the `aria-rowindextext` accessibility attribute.
  ///
  /// [🇹🇷] `aria-rowindextext` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-rowindextext` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaRowIndexText? ariaRowIndexText;
  /// [🇬🇧] Sets the `aria-rowspan` accessibility attribute.
  ///
  /// [🇹🇷] `aria-rowspan` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-rowspan` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaRowSpan? ariaRowSpan;
  /// [🇬🇧] Sets the `aria-selected` accessibility attribute.
  ///
  /// [🇹🇷] `aria-selected` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-selected` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaSelected? ariaSelected;
  /// [🇬🇧] Sets the `aria-setsize` accessibility attribute.
  ///
  /// [🇹🇷] `aria-setsize` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-setsize` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaSetSize? ariaSetSize;
  /// [🇬🇧] Sets the `aria-sort` accessibility attribute.
  ///
  /// [🇹🇷] `aria-sort` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-sort` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaSort? ariaSort;
  /// [🇬🇧] Sets the `aria-valuemax` accessibility attribute.
  ///
  /// [🇹🇷] `aria-valuemax` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-valuemax` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaValueMax? ariaValueMax;
  /// [🇬🇧] Sets the `aria-valuemin` accessibility attribute.
  ///
  /// [🇹🇷] `aria-valuemin` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-valuemin` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaValueMin? ariaValueMin;
  /// [🇬🇧] Sets the `aria-valuenow` accessibility attribute.
  ///
  /// [🇹🇷] `aria-valuenow` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-valuenow` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaValueNow? ariaValueNow;
  /// [🇬🇧] Sets the `aria-valuetext` accessibility attribute.
  ///
  /// [🇹🇷] `aria-valuetext` erişilebilirlik niteliğini ayarlar.
  ///
  /// [🇮🇳] `aria-valuetext` एक्सेसिबिलिटी एट्रिब्यूट सेट करता है।
  final HtmlAriaValueText? ariaValueText;
  /// [🇬🇧] Sets the HTML `asvalue` attribute.
  ///
  /// [🇹🇷] HTML `asvalue` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `asvalue` एट्रिब्यूट सेट करता है।
  final HtmlAs? asValue;
  /// [🇬🇧] Sets the HTML `async` attribute.
  ///
  /// [🇹🇷] HTML `async` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `async` एट्रिब्यूट सेट करता है।
  final HtmlAsync? async;
  /// [🇬🇧] Sets the HTML `autocapitalize` attribute.
  ///
  /// [🇹🇷] HTML `autocapitalize` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `autocapitalize` एट्रिब्यूट सेट करता है।
  final HtmlAutoCapitalize? autoCapitalize;
  /// [🇬🇧] Sets the HTML `autocomplete` attribute.
  ///
  /// [🇹🇷] HTML `autocomplete` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `autocomplete` एट्रिब्यूट सेट करता है।
  final HtmlAutoComplete? autoComplete;
  /// [🇬🇧] Sets the HTML `autocorrect` attribute.
  ///
  /// [🇹🇷] HTML `autocorrect` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `autocorrect` एट्रिब्यूट सेट करता है।
  final HtmlAutoCorrect? autoCorrect;
  /// [🇬🇧] Sets the HTML `autofocus` attribute.
  ///
  /// [🇹🇷] HTML `autofocus` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `autofocus` एट्रिब्यूट सेट करता है।
  final HtmlAutoFocus? autoFocus;
  /// [🇬🇧] Sets the HTML `autoplay` attribute.
  ///
  /// [🇹🇷] HTML `autoplay` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `autoplay` एट्रिब्यूट सेट करता है।
  final HtmlAutoPlay? autoPlay;
  /// [🇬🇧] Sets the HTML `axis` attribute.
  ///
  /// [🇹🇷] HTML `axis` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `axis` एट्रिब्यूट सेट करता है।
  final HtmlAxis? axis;
  /// [🇬🇧] Sets the HTML `background` attribute.
  ///
  /// [🇹🇷] HTML `background` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `background` एट्रिब्यूट सेट करता है।
  final HtmlBackground? background;
  /// [🇬🇧] Sets the HTML `bgcolor` attribute.
  ///
  /// [🇹🇷] HTML `bgcolor` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `bgcolor` एट्रिब्यूट सेट करता है।
  final HtmlBgColor? bgColor;
  /// [🇬🇧] Sets the HTML `blocking` attribute.
  ///
  /// [🇹🇷] HTML `blocking` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `blocking` एट्रिब्यूट सेट करता है।
  final HtmlBlocking? blocking;
  /// [🇬🇧] Sets the HTML `border` attribute.
  ///
  /// [🇹🇷] HTML `border` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `border` एट्रिब्यूट सेट करता है।
  final HtmlBorder? border;
  /// [🇬🇧] Sets the HTML `bottommargin` attribute.
  ///
  /// [🇹🇷] HTML `bottommargin` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `bottommargin` एट्रिब्यूट सेट करता है।
  final HtmlBottomMargin? bottomMargin;
  /// [🇬🇧] Sets the HTML `capture` attribute.
  ///
  /// [🇹🇷] HTML `capture` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `capture` एट्रिब्यूट सेट करता है।
  final HtmlCapture? capture;
  /// [🇬🇧] Sets the HTML `charset` attribute.
  ///
  /// [🇹🇷] HTML `charset` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `charset` एट्रिब्यूट सेट करता है।
  final HtmlCharSet? charSet;
  /// [🇬🇧] Sets the HTML `checked` attribute.
  ///
  /// [🇹🇷] HTML `checked` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `checked` एट्रिब्यूट सेट करता है।
  final HtmlChecked? checked;
  /// [🇬🇧] Sets the HTML `cite` attribute.
  ///
  /// [🇹🇷] HTML `cite` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `cite` एट्रिब्यूट सेट करता है।
  final HtmlCite? cite;
  /// [🇬🇧] Sets the HTML `classname` attribute.
  ///
  /// [🇹🇷] HTML `classname` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `classname` एट्रिब्यूट सेट करता है।
  final HtmlClass? className;
  /// [🇬🇧] Sets the HTML `classid` attribute.
  ///
  /// [🇹🇷] HTML `classid` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `classid` एट्रिब्यूट सेट करता है।
  final HtmlClassId? classId;
  /// [🇬🇧] Sets the HTML `clear` attribute.
  ///
  /// [🇹🇷] HTML `clear` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `clear` एट्रिब्यूट सेट करता है।
  final HtmlClear? clear;
  /// [🇬🇧] Sets the HTML `closedby` attribute.
  ///
  /// [🇹🇷] HTML `closedby` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `closedby` एट्रिब्यूट सेट करता है।
  final HtmlClosedBy? closedBy;
  /// [🇬🇧] Sets the HTML `codebase` attribute.
  ///
  /// [🇹🇷] HTML `codebase` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `codebase` एट्रिब्यूट सेट करता है।
  final HtmlCodebase? codebase;
  /// [🇬🇧] Sets the HTML `codetype` attribute.
  ///
  /// [🇹🇷] HTML `codetype` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `codetype` एट्रिब्यूट सेट करता है।
  final HtmlCodetype? codetype;
  /// [🇬🇧] Sets the HTML `color` attribute.
  ///
  /// [🇹🇷] HTML `color` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `color` एट्रिब्यूट सेट करता है।
  final HtmlColor? color;
  /// [🇬🇧] Sets the HTML `colorspace` attribute.
  ///
  /// [🇹🇷] HTML `colorspace` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `colorspace` एट्रिब्यूट सेट करता है।
  final HtmlColorSpace? colorSpace;
  /// [🇬🇧] Sets the HTML `cols` attribute.
  ///
  /// [🇹🇷] HTML `cols` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `cols` एट्रिब्यूट सेट करता है।
  final HtmlCols? cols;
  /// [🇬🇧] Sets the HTML `colspan` attribute.
  ///
  /// [🇹🇷] HTML `colspan` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `colspan` एट्रिब्यूट सेट करता है।
  final HtmlColSpan? colSpan;
  /// [🇬🇧] Sets the HTML `command` attribute.
  ///
  /// [🇹🇷] HTML `command` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `command` एट्रिब्यूट सेट करता है।
  final HtmlCommand? command;
  /// [🇬🇧] Sets the HTML `commandfor` attribute.
  ///
  /// [🇹🇷] HTML `commandfor` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `commandfor` एट्रिब्यूट सेट करता है।
  final HtmlCommandFor? commandFor;
  /// [🇬🇧] Sets the HTML `compact` attribute.
  ///
  /// [🇹🇷] HTML `compact` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `compact` एट्रिब्यूट सेट करता है।
  final HtmlCompact? compact;
  /// [🇬🇧] Sets the HTML `content` attribute.
  ///
  /// [🇹🇷] HTML `content` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `content` एट्रिब्यूट सेट करता है।
  final HtmlContent? content;
  /// [🇬🇧] Sets the HTML `contenteditable` attribute.
  ///
  /// [🇹🇷] HTML `contenteditable` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `contenteditable` एट्रिब्यूट सेट करता है।
  final HtmlContentEditable? contentEditable;
  /// [🇬🇧] Sets the HTML `contextmenu` attribute.
  ///
  /// [🇹🇷] HTML `contextmenu` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `contextmenu` एट्रिब्यूट सेट करता है।
  final HtmlContextMenu? contextMenu;
  /// [🇬🇧] Sets the HTML `controls` attribute.
  ///
  /// [🇹🇷] HTML `controls` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `controls` एट्रिब्यूट सेट करता है।
  final HtmlControls? controls;
  /// [🇬🇧] Sets the HTML `controlslist` attribute.
  ///
  /// [🇹🇷] HTML `controlslist` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `controlslist` एट्रिब्यूट सेट करता है।
  final HtmlControlsList? controlsList;
  /// [🇬🇧] Sets the HTML `coords` attribute.
  ///
  /// [🇹🇷] HTML `coords` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `coords` एट्रिब्यूट सेट करता है।
  final HtmlCoords? coords;
  /// [🇬🇧] Sets the HTML `crossorigin` attribute.
  ///
  /// [🇹🇷] HTML `crossorigin` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `crossorigin` एट्रिब्यूट सेट करता है।
  final HtmlCrossOrigin? crossOrigin;
  /// [🇬🇧] Sets the HTML `csp` attribute.
  ///
  /// [🇹🇷] HTML `csp` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `csp` एट्रिब्यूट सेट करता है।
  final HtmlCsp? csp;
  /// [🇬🇧] Sets the HTML `customelementregistry` attribute.
  ///
  /// [🇹🇷] HTML `customelementregistry` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `customelementregistry` एट्रिब्यूट सेट करता है।
  final HtmlCustomElementRegistry? customElementRegistry;
  /// [🇬🇧] Sets the HTML `data` attribute.
  ///
  /// [🇹🇷] HTML `data` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `data` एट्रिब्यूट सेट करता है।
  final HtmlData? data;
  /// [🇬🇧] Sets the HTML `datetime` attribute.
  ///
  /// [🇹🇷] HTML `datetime` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `datetime` एट्रिब्यूट सेट करता है।
  final HtmlDateTime? dateTime;
  /// [🇬🇧] Sets the HTML `declare` attribute.
  ///
  /// [🇹🇷] HTML `declare` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `declare` एट्रिब्यूट सेट करता है।
  final HtmlDeclare? declare;
  /// [🇬🇧] Sets the HTML `decoding` attribute.
  ///
  /// [🇹🇷] HTML `decoding` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `decoding` एट्रिब्यूट सेट करता है।
  final HtmlDecoding? decoding;
  /// [🇬🇧] Sets the HTML `defaultvalue` attribute.
  ///
  /// [🇹🇷] HTML `defaultvalue` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `defaultvalue` एट्रिब्यूट सेट करता है।
  final HtmlDefault? defaultValue;
  /// [🇬🇧] Sets the HTML `defer` attribute.
  ///
  /// [🇹🇷] HTML `defer` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `defer` एट्रिब्यूट सेट करता है।
  final HtmlDefer? defer;
  /// [🇬🇧] Sets the HTML `dir` attribute.
  ///
  /// [🇹🇷] HTML `dir` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `dir` एट्रिब्यूट सेट करता है।
  final HtmlDir? dir;
  /// [🇬🇧] Sets the HTML `dirname` attribute.
  ///
  /// [🇹🇷] HTML `dirname` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `dirname` एट्रिब्यूट सेट करता है।
  final HtmlDirName? dirName;
  /// [🇬🇧] Sets the HTML `disabled` attribute.
  ///
  /// [🇹🇷] HTML `disabled` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `disabled` एट्रिब्यूट सेट करता है।
  final HtmlDisabled? disabled;
  /// [🇬🇧] Sets the HTML `disablepictureinpicture` attribute.
  ///
  /// [🇹🇷] HTML `disablepictureinpicture` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `disablepictureinpicture` एट्रिब्यूट सेट करता है।
  final HtmlDisablePictureInPicture? disablePictureInPicture;
  /// [🇬🇧] Sets the HTML `disableremoteplayback` attribute.
  ///
  /// [🇹🇷] HTML `disableremoteplayback` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `disableremoteplayback` एट्रिब्यूट सेट करता है।
  final HtmlDisableRemotePlayback? disableRemotePlayback;
  /// [🇬🇧] Sets the HTML `download` attribute.
  ///
  /// [🇹🇷] HTML `download` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `download` एट्रिब्यूट सेट करता है।
  final HtmlDownload? download;
  /// [🇬🇧] Sets the HTML `draggable` attribute.
  ///
  /// [🇹🇷] HTML `draggable` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `draggable` एट्रिब्यूट सेट करता है।
  final HtmlDraggable? draggable;
  /// [🇬🇧] Sets the HTML `dropzone` attribute.
  ///
  /// [🇹🇷] HTML `dropzone` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `dropzone` एट्रिब्यूट सेट करता है।
  final HtmlDropZone? dropZone;
  /// [🇬🇧] Sets the HTML `enctype` attribute.
  ///
  /// [🇹🇷] HTML `enctype` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `enctype` एट्रिब्यूट सेट करता है।
  final HtmlEncType? encType;
  /// [🇬🇧] Sets the HTML `enterkeyhint` attribute.
  ///
  /// [🇹🇷] HTML `enterkeyhint` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `enterkeyhint` एट्रिब्यूट सेट करता है।
  final HtmlEnterKeyHint? enterKeyHint;
  /// [🇬🇧] Sets the HTML `exportparts` attribute.
  ///
  /// [🇹🇷] HTML `exportparts` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `exportparts` एट्रिब्यूट सेट करता है।
  final HtmlExportParts? exportParts;
  /// [🇬🇧] Sets the HTML `fetchpriority` attribute.
  ///
  /// [🇹🇷] HTML `fetchpriority` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `fetchpriority` एट्रिब्यूट सेट करता है।
  final HtmlFetchPriority? fetchPriority;
  /// [🇬🇧] Sets the HTML `htmlfor` attribute.
  ///
  /// [🇹🇷] HTML `htmlfor` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `htmlfor` एट्रिब्यूट सेट करता है।
  final HtmlFor? htmlFor;
  /// [🇬🇧] Sets the HTML `form` attribute.
  ///
  /// [🇹🇷] HTML `form` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `form` एट्रिब्यूट सेट करता है।
  final HtmlForm? form;
  /// [🇬🇧] Sets the HTML `formaction` attribute.
  ///
  /// [🇹🇷] HTML `formaction` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `formaction` एट्रिब्यूट सेट करता है।
  final HtmlFormAction? formAction;
  /// [🇬🇧] Sets the HTML `formenctype` attribute.
  ///
  /// [🇹🇷] HTML `formenctype` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `formenctype` एट्रिब्यूट सेट करता है।
  final HtmlFormEncType? formEncType;
  /// [🇬🇧] Sets the HTML `formmethod` attribute.
  ///
  /// [🇹🇷] HTML `formmethod` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `formmethod` एट्रिब्यूट सेट करता है।
  final HtmlFormMethod? formMethod;
  /// [🇬🇧] Sets the HTML `formnovalidate` attribute.
  ///
  /// [🇹🇷] HTML `formnovalidate` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `formnovalidate` एट्रिब्यूट सेट करता है।
  final HtmlFormNoValidate? formNoValidate;
  /// [🇬🇧] Sets the HTML `formtarget` attribute.
  ///
  /// [🇹🇷] HTML `formtarget` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `formtarget` एट्रिब्यूट सेट करता है।
  final HtmlFormTarget? formTarget;
  /// [🇬🇧] Sets the HTML `headers` attribute.
  ///
  /// [🇹🇷] HTML `headers` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `headers` एट्रिब्यूट सेट करता है।
  final HtmlHeaders? headers;
  /// [🇬🇧] Sets the HTML `headingoffset` attribute.
  ///
  /// [🇹🇷] HTML `headingoffset` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `headingoffset` एट्रिब्यूट सेट करता है।
  final HtmlHeadingOffset? headingOffset;
  /// [🇬🇧] Sets the HTML `headingreset` attribute.
  ///
  /// [🇹🇷] HTML `headingreset` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `headingreset` एट्रिब्यूट सेट करता है।
  final HtmlHeadingReset? headingReset;
  /// [🇬🇧] Sets the HTML `height` attribute.
  ///
  /// [🇹🇷] HTML `height` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `height` एट्रिब्यूट सेट करता है।
  final HtmlHeight? height;
  /// [🇬🇧] Sets the HTML `hidden` attribute.
  ///
  /// [🇹🇷] HTML `hidden` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `hidden` एट्रिब्यूट सेट करता है।
  final HtmlHidden? hidden;
  /// [🇬🇧] Sets the HTML `high` attribute.
  ///
  /// [🇹🇷] HTML `high` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `high` एट्रिब्यूट सेट करता है।
  final HtmlHigh? high;
  /// [🇬🇧] Sets the HTML `href` attribute.
  ///
  /// [🇹🇷] HTML `href` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `href` एट्रिब्यूट सेट करता है।
  final HtmlHref? href;
  /// [🇬🇧] Sets the HTML `hreflang` attribute.
  ///
  /// [🇹🇷] HTML `hreflang` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `hreflang` एट्रिब्यूट सेट करता है।
  final HtmlHrefLang? hrefLang;
  /// [🇬🇧] Sets the HTML `httpequiv` attribute.
  ///
  /// [🇹🇷] HTML `httpequiv` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `httpequiv` एट्रिब्यूट सेट करता है।
  final HtmlHttpEquiv? httpEquiv;
  /// [🇬🇧] Sets the HTML `id` attribute.
  ///
  /// [🇹🇷] HTML `id` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `id` एट्रिब्यूट सेट करता है।
  final HtmlId? id;
  /// [🇬🇧] Sets the HTML `imagesizes` attribute.
  ///
  /// [🇹🇷] HTML `imagesizes` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `imagesizes` एट्रिब्यूट सेट करता है।
  final HtmlImageSizes? imageSizes;
  /// [🇬🇧] Sets the HTML `imagesrcset` attribute.
  ///
  /// [🇹🇷] HTML `imagesrcset` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `imagesrcset` एट्रिब्यूट सेट करता है।
  final HtmlImageSrcset? imageSrcset;
  /// [🇬🇧] Sets the HTML `importance` attribute.
  ///
  /// [🇹🇷] HTML `importance` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `importance` एट्रिब्यूट सेट करता है।
  final HtmlImportance? importance;
  /// [🇬🇧] Sets the HTML `inert` attribute.
  ///
  /// [🇹🇷] HTML `inert` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `inert` एट्रिब्यूट सेट करता है।
  final HtmlInert? inert;
  /// [🇬🇧] Sets the HTML `inputmode` attribute.
  ///
  /// [🇹🇷] HTML `inputmode` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `inputmode` एट्रिब्यूट सेट करता है।
  final HtmlInputMode? inputMode;
  /// [🇬🇧] Sets the HTML `integrity` attribute.
  ///
  /// [🇹🇷] HTML `integrity` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `integrity` एट्रिब्यूट सेट करता है।
  final HtmlIntegrity? integrity;
  /// [🇬🇧] Sets the HTML `intrinsicsize` attribute.
  ///
  /// [🇹🇷] HTML `intrinsicsize` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `intrinsicsize` एट्रिब्यूट सेट करता है।
  final HtmlIntrinsicSize? intrinsicSize;
  /// [🇬🇧] Sets the HTML `isvalue` attribute.
  ///
  /// [🇹🇷] HTML `isvalue` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `isvalue` एट्रिब्यूट सेट करता है।
  final HtmlIs? isValue;
  /// [🇬🇧] Sets the HTML `ismap` attribute.
  ///
  /// [🇹🇷] HTML `ismap` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `ismap` एट्रिब्यूट सेट करता है।
  final HtmlIsMap? isMap;
  /// [🇬🇧] Sets the HTML `itemid` attribute.
  ///
  /// [🇹🇷] HTML `itemid` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `itemid` एट्रिब्यूट सेट करता है।
  final HtmlItemId? itemId;
  /// [🇬🇧] Sets the HTML `itemprop` attribute.
  ///
  /// [🇹🇷] HTML `itemprop` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `itemprop` एट्रिब्यूट सेट करता है।
  final HtmlItemProp? itemProp;
  /// [🇬🇧] Sets the HTML `itemref` attribute.
  ///
  /// [🇹🇷] HTML `itemref` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `itemref` एट्रिब्यूट सेट करता है।
  final HtmlItemRef? itemRef;
  /// [🇬🇧] Sets the HTML `itemscope` attribute.
  ///
  /// [🇹🇷] HTML `itemscope` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `itemscope` एट्रिब्यूट सेट करता है।
  final HtmlItemScope? itemScope;
  /// [🇬🇧] Sets the HTML `itemtype` attribute.
  ///
  /// [🇹🇷] HTML `itemtype` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `itemtype` एट्रिब्यूट सेट करता है।
  final HtmlItemType? itemType;
  /// [🇬🇧] Sets the HTML `kind` attribute.
  ///
  /// [🇹🇷] HTML `kind` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `kind` एट्रिब्यूट सेट करता है।
  final HtmlKind? kind;
  /// [🇬🇧] Sets the HTML `label` attribute.
  ///
  /// [🇹🇷] HTML `label` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `label` एट्रिब्यूट सेट करता है।
  final HtmlLabel? label;
  /// [🇬🇧] Sets the HTML `lang` attribute.
  ///
  /// [🇹🇷] HTML `lang` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `lang` एट्रिब्यूट सेट करता है।
  final HtmlLang? lang;
  /// [🇬🇧] Sets the HTML `leftmargin` attribute.
  ///
  /// [🇹🇷] HTML `leftmargin` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `leftmargin` एट्रिब्यूट सेट करता है।
  final HtmlLeftMargin? leftMargin;
  /// [🇬🇧] Sets the HTML `link` attribute.
  ///
  /// [🇹🇷] HTML `link` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `link` एट्रिब्यूट सेट करता है।
  final HtmlLink? link;
  /// [🇬🇧] Sets the HTML `list` attribute.
  ///
  /// [🇹🇷] HTML `list` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `list` एट्रिब्यूट सेट करता है।
  final HtmlList? list;
  /// [🇬🇧] Sets the HTML `loading` attribute.
  ///
  /// [🇹🇷] HTML `loading` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `loading` एट्रिब्यूट सेट करता है।
  final HtmlLoading? loading;
  /// [🇬🇧] Sets the HTML `loop` attribute.
  ///
  /// [🇹🇷] HTML `loop` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `loop` एट्रिब्यूट सेट करता है।
  final HtmlLoop? loop;
  /// [🇬🇧] Sets the HTML `low` attribute.
  ///
  /// [🇹🇷] HTML `low` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `low` एट्रिब्यूट सेट करता है।
  final HtmlLow? low;
  /// [🇬🇧] Sets the HTML `manifest` attribute.
  ///
  /// [🇹🇷] HTML `manifest` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `manifest` एट्रिब्यूट सेट करता है।
  final HtmlManifest? manifest;
  /// [🇬🇧] Sets the HTML `max` attribute.
  ///
  /// [🇹🇷] HTML `max` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `max` एट्रिब्यूट सेट करता है।
  final HtmlMax? max;
  /// [🇬🇧] Sets the HTML `maxlength` attribute.
  ///
  /// [🇹🇷] HTML `maxlength` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `maxlength` एट्रिब्यूट सेट करता है।
  final HtmlMaxLength? maxLength;
  /// [🇬🇧] Sets the HTML `media` attribute.
  ///
  /// [🇹🇷] HTML `media` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `media` एट्रिब्यूट सेट करता है।
  final HtmlMedia? media;
  /// [🇬🇧] Sets the HTML `mediagroup` attribute.
  ///
  /// [🇹🇷] HTML `mediagroup` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `mediagroup` एट्रिब्यूट सेट करता है।
  final HtmlMediaGroup? mediaGroup;
  /// [🇬🇧] Sets the HTML `method` attribute.
  ///
  /// [🇹🇷] HTML `method` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `method` एट्रिब्यूट सेट करता है।
  final HtmlMethod? method;
  /// [🇬🇧] Sets the HTML `min` attribute.
  ///
  /// [🇹🇷] HTML `min` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `min` एट्रिब्यूट सेट करता है।
  final HtmlMin? min;
  /// [🇬🇧] Sets the HTML `minlength` attribute.
  ///
  /// [🇹🇷] HTML `minlength` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `minlength` एट्रिब्यूट सेट करता है।
  final HtmlMinLength? minLength;
  /// [🇬🇧] Sets the HTML `mozopaque` attribute.
  ///
  /// [🇹🇷] HTML `mozopaque` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `mozopaque` एट्रिब्यूट सेट करता है।
  final HtmlMozOpaque? mozOpaque;
  /// [🇬🇧] Sets the HTML `multiple` attribute.
  ///
  /// [🇹🇷] HTML `multiple` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `multiple` एट्रिब्यूट सेट करता है।
  final HtmlMultiple? multiple;
  /// [🇬🇧] Sets the HTML `muted` attribute.
  ///
  /// [🇹🇷] HTML `muted` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `muted` एट्रिब्यूट सेट करता है।
  final HtmlMuted? muted;
  /// [🇬🇧] Sets the HTML `name` attribute.
  ///
  /// [🇹🇷] HTML `name` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `name` एट्रिब्यूट सेट करता है।
  final HtmlName? name;
  /// [🇬🇧] Sets the HTML `nomodule` attribute.
  ///
  /// [🇹🇷] HTML `nomodule` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `nomodule` एट्रिब्यूट सेट करता है।
  final HtmlNoModule? noModule;
  /// [🇬🇧] Sets the HTML `nonce` attribute.
  ///
  /// [🇹🇷] HTML `nonce` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `nonce` एट्रिब्यूट सेट करता है।
  final HtmlNonce? nonce;
  /// [🇬🇧] Sets the HTML `noshade` attribute.
  ///
  /// [🇹🇷] HTML `noshade` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `noshade` एट्रिब्यूट सेट करता है।
  final HtmlNoShade? noShade;
  /// [🇬🇧] Sets the HTML `novalidate` attribute.
  ///
  /// [🇹🇷] HTML `novalidate` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `novalidate` एट्रिब्यूट सेट करता है।
  final HtmlNoValidate? noValidate;
  /// [🇬🇧] Sets the HTML `nowrap` attribute.
  ///
  /// [🇹🇷] HTML `nowrap` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `nowrap` एट्रिब्यूट सेट करता है।
  final HtmlNoWrap? noWrap;
  /// [🇬🇧] Attaches a DOM `abort` event callback.
  ///
  /// [🇹🇷] DOM `abort` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `abort` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnAbort? onAbort;
  /// [🇬🇧] Attaches a DOM `afterprint` event callback.
  ///
  /// [🇹🇷] DOM `afterprint` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `afterprint` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnAfterPrint? onAfterPrint;
  /// [🇬🇧] Attaches a DOM `auxclick` event callback.
  ///
  /// [🇹🇷] DOM `auxclick` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `auxclick` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnAuxClick? onAuxClick;
  /// [🇬🇧] Attaches a DOM `beforeinput` event callback.
  ///
  /// [🇹🇷] DOM `beforeinput` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `beforeinput` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnBeforeInput? onBeforeInput;
  /// [🇬🇧] Attaches a DOM `beforematch` event callback.
  ///
  /// [🇹🇷] DOM `beforematch` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `beforematch` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnBeforeMatch? onBeforeMatch;
  /// [🇬🇧] Attaches a DOM `beforeprint` event callback.
  ///
  /// [🇹🇷] DOM `beforeprint` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `beforeprint` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnBeforePrint? onBeforePrint;
  /// [🇬🇧] Attaches a DOM `beforetoggle` event callback.
  ///
  /// [🇹🇷] DOM `beforetoggle` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `beforetoggle` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnBeforeToggle? onBeforeToggle;
  /// [🇬🇧] Attaches a DOM `beforeunload` event callback.
  ///
  /// [🇹🇷] DOM `beforeunload` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `beforeunload` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnBeforeUnload? onBeforeUnload;
  /// [🇬🇧] Attaches a DOM `blur` event callback.
  ///
  /// [🇹🇷] DOM `blur` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `blur` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnBlur? onBlur;
  /// [🇬🇧] Attaches a DOM `cancel` event callback.
  ///
  /// [🇹🇷] DOM `cancel` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `cancel` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnCancel? onCancel;
  /// [🇬🇧] Attaches a DOM `canplay` event callback.
  ///
  /// [🇹🇷] DOM `canplay` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `canplay` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnCanPlay? onCanPlay;
  /// [🇬🇧] Attaches a DOM `canplaythrough` event callback.
  ///
  /// [🇹🇷] DOM `canplaythrough` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `canplaythrough` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnCanPlayThrough? onCanPlayThrough;
  /// [🇬🇧] Attaches a DOM `change` event callback.
  ///
  /// [🇹🇷] DOM `change` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `change` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnChange? onChange;
  /// [🇬🇧] Attaches a DOM `click` event callback.
  ///
  /// [🇹🇷] DOM `click` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `click` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnClick? onClick;
  /// [🇬🇧] Attaches a DOM `close` event callback.
  ///
  /// [🇹🇷] DOM `close` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `close` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnClose? onClose;
  /// [🇬🇧] Attaches a DOM `command` event callback.
  ///
  /// [🇹🇷] DOM `command` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `command` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnCommand? onCommand;
  /// [🇬🇧] Attaches a DOM `contextlost` event callback.
  ///
  /// [🇹🇷] DOM `contextlost` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `contextlost` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnContextLost? onContextLost;
  /// [🇬🇧] Attaches a DOM `contextmenu` event callback.
  ///
  /// [🇹🇷] DOM `contextmenu` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `contextmenu` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnContextMenu? onContextMenu;
  /// [🇬🇧] Attaches a DOM `contextrestored` event callback.
  ///
  /// [🇹🇷] DOM `contextrestored` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `contextrestored` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnContextRestored? onContextRestored;
  /// [🇬🇧] Attaches a DOM `copy` event callback.
  ///
  /// [🇹🇷] DOM `copy` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `copy` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnCopy? onCopy;
  /// [🇬🇧] Attaches a DOM `cuechange` event callback.
  ///
  /// [🇹🇷] DOM `cuechange` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `cuechange` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnCueChange? onCueChange;
  /// [🇬🇧] Attaches a DOM `cut` event callback.
  ///
  /// [🇹🇷] DOM `cut` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `cut` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnCut? onCut;
  /// [🇬🇧] Attaches a DOM `dblclick` event callback.
  ///
  /// [🇹🇷] DOM `dblclick` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `dblclick` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnDblClick? onDblClick;
  /// [🇬🇧] Attaches a DOM `drag` event callback.
  ///
  /// [🇹🇷] DOM `drag` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `drag` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnDrag? onDrag;
  /// [🇬🇧] Attaches a DOM `dragend` event callback.
  ///
  /// [🇹🇷] DOM `dragend` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `dragend` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnDragEnd? onDragEnd;
  /// [🇬🇧] Attaches a DOM `dragenter` event callback.
  ///
  /// [🇹🇷] DOM `dragenter` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `dragenter` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnDragEnter? onDragEnter;
  /// [🇬🇧] Attaches a DOM `dragleave` event callback.
  ///
  /// [🇹🇷] DOM `dragleave` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `dragleave` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnDragLeave? onDragLeave;
  /// [🇬🇧] Attaches a DOM `dragover` event callback.
  ///
  /// [🇹🇷] DOM `dragover` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `dragover` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnDragOver? onDragOver;
  /// [🇬🇧] Attaches a DOM `dragstart` event callback.
  ///
  /// [🇹🇷] DOM `dragstart` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `dragstart` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnDragStart? onDragStart;
  /// [🇬🇧] Attaches a DOM `drop` event callback.
  ///
  /// [🇹🇷] DOM `drop` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `drop` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnDrop? onDrop;
  /// [🇬🇧] Attaches a DOM `durationchange` event callback.
  ///
  /// [🇹🇷] DOM `durationchange` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `durationchange` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnDurationChange? onDurationChange;
  /// [🇬🇧] Attaches a DOM `emptied` event callback.
  ///
  /// [🇹🇷] DOM `emptied` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `emptied` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnEmptied? onEmptied;
  /// [🇬🇧] Attaches a DOM `ended` event callback.
  ///
  /// [🇹🇷] DOM `ended` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `ended` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnEnded? onEnded;
  /// [🇬🇧] Attaches a DOM `error` event callback.
  ///
  /// [🇹🇷] DOM `error` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `error` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnError? onError;
  /// [🇬🇧] Attaches a DOM `focus` event callback.
  ///
  /// [🇹🇷] DOM `focus` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `focus` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnFocus? onFocus;
  /// [🇬🇧] Attaches a DOM `formchange` event callback.
  ///
  /// [🇹🇷] DOM `formchange` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `formchange` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnFormChange? onFormChange;
  /// [🇬🇧] Attaches a DOM `formdata` event callback.
  ///
  /// [🇹🇷] DOM `formdata` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `formdata` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnFormData? onFormData;
  /// [🇬🇧] Attaches a DOM `forminput` event callback.
  ///
  /// [🇹🇷] DOM `forminput` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `forminput` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnFormInput? onFormInput;
  /// [🇬🇧] Attaches a DOM `hashchange` event callback.
  ///
  /// [🇹🇷] DOM `hashchange` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `hashchange` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnHashChange? onHashChange;
  /// [🇬🇧] Attaches a DOM `input` event callback.
  ///
  /// [🇹🇷] DOM `input` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `input` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnInput? onInput;
  /// [🇬🇧] Attaches a DOM `invalid` event callback.
  ///
  /// [🇹🇷] DOM `invalid` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `invalid` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnInvalid? onInvalid;
  /// [🇬🇧] Attaches a DOM `keydown` event callback.
  ///
  /// [🇹🇷] DOM `keydown` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `keydown` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnKeyDown? onKeyDown;
  /// [🇬🇧] Attaches a DOM `keypress` event callback.
  ///
  /// [🇹🇷] DOM `keypress` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `keypress` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnKeyPress? onKeyPress;
  /// [🇬🇧] Attaches a DOM `keyup` event callback.
  ///
  /// [🇹🇷] DOM `keyup` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `keyup` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnKeyUp? onKeyUp;
  /// [🇬🇧] Attaches a DOM `languagechange` event callback.
  ///
  /// [🇹🇷] DOM `languagechange` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `languagechange` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnLanguageChange? onLanguageChange;
  /// [🇬🇧] Attaches a DOM `load` event callback.
  ///
  /// [🇹🇷] DOM `load` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `load` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnLoad? onLoad;
  /// [🇬🇧] Attaches a DOM `loadeddata` event callback.
  ///
  /// [🇹🇷] DOM `loadeddata` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `loadeddata` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnLoadedData? onLoadedData;
  /// [🇬🇧] Attaches a DOM `loadedmetadata` event callback.
  ///
  /// [🇹🇷] DOM `loadedmetadata` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `loadedmetadata` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnLoadedMetadata? onLoadedMetadata;
  /// [🇬🇧] Attaches a DOM `loadstart` event callback.
  ///
  /// [🇹🇷] DOM `loadstart` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `loadstart` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnLoadStart? onLoadStart;
  /// [🇬🇧] Attaches a DOM `message` event callback.
  ///
  /// [🇹🇷] DOM `message` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `message` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnMessage? onMessage;
  /// [🇬🇧] Attaches a DOM `messageerror` event callback.
  ///
  /// [🇹🇷] DOM `messageerror` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `messageerror` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnMessageError? onMessageError;
  /// [🇬🇧] Attaches a DOM `mousedown` event callback.
  ///
  /// [🇹🇷] DOM `mousedown` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `mousedown` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnMouseDown? onMouseDown;
  /// [🇬🇧] Attaches a DOM `mouseenter` event callback.
  ///
  /// [🇹🇷] DOM `mouseenter` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `mouseenter` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnMouseEnter? onMouseEnter;
  /// [🇬🇧] Attaches a DOM `mouseleave` event callback.
  ///
  /// [🇹🇷] DOM `mouseleave` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `mouseleave` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnMouseLeave? onMouseLeave;
  /// [🇬🇧] Attaches a DOM `mousemove` event callback.
  ///
  /// [🇹🇷] DOM `mousemove` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `mousemove` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnMouseMove? onMouseMove;
  /// [🇬🇧] Attaches a DOM `mouseout` event callback.
  ///
  /// [🇹🇷] DOM `mouseout` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `mouseout` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnMouseOut? onMouseOut;
  /// [🇬🇧] Attaches a DOM `mouseover` event callback.
  ///
  /// [🇹🇷] DOM `mouseover` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `mouseover` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnMouseOver? onMouseOver;
  /// [🇬🇧] Attaches a DOM `mouseup` event callback.
  ///
  /// [🇹🇷] DOM `mouseup` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `mouseup` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnMouseUp? onMouseUp;
  /// [🇬🇧] Attaches a DOM `mousewheel` event callback.
  ///
  /// [🇹🇷] DOM `mousewheel` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `mousewheel` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnMouseWheel? onMouseWheel;
  /// [🇬🇧] Attaches a DOM `offline` event callback.
  ///
  /// [🇹🇷] DOM `offline` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `offline` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnOffline? onOffline;
  /// [🇬🇧] Attaches a DOM `online` event callback.
  ///
  /// [🇹🇷] DOM `online` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `online` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnOnline? onOnline;
  /// [🇬🇧] Attaches a DOM `pagehide` event callback.
  ///
  /// [🇹🇷] DOM `pagehide` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pagehide` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPageHide? onPageHide;
  /// [🇬🇧] Attaches a DOM `pagereveal` event callback.
  ///
  /// [🇹🇷] DOM `pagereveal` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pagereveal` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPageReveal? onPageReveal;
  /// [🇬🇧] Attaches a DOM `pageshow` event callback.
  ///
  /// [🇹🇷] DOM `pageshow` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pageshow` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPageShow? onPageShow;
  /// [🇬🇧] Attaches a DOM `pageswap` event callback.
  ///
  /// [🇹🇷] DOM `pageswap` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pageswap` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPageSwap? onPageSwap;
  /// [🇬🇧] Attaches a DOM `paste` event callback.
  ///
  /// [🇹🇷] DOM `paste` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `paste` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPaste? onPaste;
  /// [🇬🇧] Attaches a DOM `pause` event callback.
  ///
  /// [🇹🇷] DOM `pause` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pause` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPause? onPause;
  /// [🇬🇧] Attaches a DOM `play` event callback.
  ///
  /// [🇹🇷] DOM `play` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `play` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPlay? onPlay;
  /// [🇬🇧] Attaches a DOM `playing` event callback.
  ///
  /// [🇹🇷] DOM `playing` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `playing` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPlaying? onPlaying;
  /// [🇬🇧] Attaches a DOM `pointercancel` event callback.
  ///
  /// [🇹🇷] DOM `pointercancel` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pointercancel` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPointerCancel? onPointerCancel;
  /// [🇬🇧] Attaches a DOM `pointerdown` event callback.
  ///
  /// [🇹🇷] DOM `pointerdown` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pointerdown` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPointerDown? onPointerDown;
  /// [🇬🇧] Attaches a DOM `pointerenter` event callback.
  ///
  /// [🇹🇷] DOM `pointerenter` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pointerenter` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPointerEnter? onPointerEnter;
  /// [🇬🇧] Attaches a DOM `pointerleave` event callback.
  ///
  /// [🇹🇷] DOM `pointerleave` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pointerleave` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPointerLeave? onPointerLeave;
  /// [🇬🇧] Attaches a DOM `pointerlockchange` event callback.
  ///
  /// [🇹🇷] DOM `pointerlockchange` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pointerlockchange` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPointerLockChange? onPointerLockChange;
  /// [🇬🇧] Attaches a DOM `pointerlockerror` event callback.
  ///
  /// [🇹🇷] DOM `pointerlockerror` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pointerlockerror` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPointerLockError? onPointerLockError;
  /// [🇬🇧] Attaches a DOM `pointermove` event callback.
  ///
  /// [🇹🇷] DOM `pointermove` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pointermove` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPointerMove? onPointerMove;
  /// [🇬🇧] Attaches a DOM `pointerout` event callback.
  ///
  /// [🇹🇷] DOM `pointerout` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pointerout` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPointerOut? onPointerOut;
  /// [🇬🇧] Attaches a DOM `pointerover` event callback.
  ///
  /// [🇹🇷] DOM `pointerover` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pointerover` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPointerOver? onPointerOver;
  /// [🇬🇧] Attaches a DOM `pointerup` event callback.
  ///
  /// [🇹🇷] DOM `pointerup` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `pointerup` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPointerUp? onPointerUp;
  /// [🇬🇧] Attaches a DOM `popstate` event callback.
  ///
  /// [🇹🇷] DOM `popstate` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `popstate` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnPopState? onPopState;
  /// [🇬🇧] Attaches a DOM `progress` event callback.
  ///
  /// [🇹🇷] DOM `progress` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `progress` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnProgress? onProgress;
  /// [🇬🇧] Attaches a DOM `ratechange` event callback.
  ///
  /// [🇹🇷] DOM `ratechange` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `ratechange` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnRateChange? onRateChange;
  /// [🇬🇧] Attaches a DOM `readystatechange` event callback.
  ///
  /// [🇹🇷] DOM `readystatechange` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `readystatechange` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnReadyStateChange? onReadyStateChange;
  /// [🇬🇧] Attaches a DOM `redo` event callback.
  ///
  /// [🇹🇷] DOM `redo` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `redo` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnRedo? onRedo;
  /// [🇬🇧] Attaches a DOM `rejectionhandled` event callback.
  ///
  /// [🇹🇷] DOM `rejectionhandled` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `rejectionhandled` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnRejectionHandled? onRejectionHandled;
  /// [🇬🇧] Attaches a DOM `reset` event callback.
  ///
  /// [🇹🇷] DOM `reset` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `reset` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnReset? onReset;
  /// [🇬🇧] Attaches a DOM `resize` event callback.
  ///
  /// [🇹🇷] DOM `resize` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `resize` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnResize? onResize;
  /// [🇬🇧] Attaches a DOM `scroll` event callback.
  ///
  /// [🇹🇷] DOM `scroll` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `scroll` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnScroll? onScroll;
  /// [🇬🇧] Attaches a DOM `scrollend` event callback.
  ///
  /// [🇹🇷] DOM `scrollend` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `scrollend` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnScrollEnd? onScrollEnd;
  /// [🇬🇧] Attaches a DOM `securitypolicyviolation` event callback.
  ///
  /// [🇹🇷] DOM `securitypolicyviolation` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `securitypolicyviolation` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnSecurityPolicyViolation? onSecurityPolicyViolation;
  /// [🇬🇧] Attaches a DOM `seeked` event callback.
  ///
  /// [🇹🇷] DOM `seeked` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `seeked` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnSeeked? onSeeked;
  /// [🇬🇧] Attaches a DOM `seeking` event callback.
  ///
  /// [🇹🇷] DOM `seeking` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `seeking` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnSeeking? onSeeking;
  /// [🇬🇧] Attaches a DOM `select` event callback.
  ///
  /// [🇹🇷] DOM `select` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `select` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnSelect? onSelect;
  /// [🇬🇧] Attaches a DOM `show` event callback.
  ///
  /// [🇹🇷] DOM `show` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `show` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnShow? onShow;
  /// [🇬🇧] Attaches a DOM `slotchange` event callback.
  ///
  /// [🇹🇷] DOM `slotchange` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `slotchange` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnSlotChange? onSlotChange;
  /// [🇬🇧] Attaches a DOM `stalled` event callback.
  ///
  /// [🇹🇷] DOM `stalled` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `stalled` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnStalled? onStalled;
  /// [🇬🇧] Attaches a DOM `storage` event callback.
  ///
  /// [🇹🇷] DOM `storage` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `storage` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnStorage? onStorage;
  /// [🇬🇧] Attaches a DOM `submit` event callback.
  ///
  /// [🇹🇷] DOM `submit` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `submit` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnSubmit? onSubmit;
  /// [🇬🇧] Attaches a DOM `suspend` event callback.
  ///
  /// [🇹🇷] DOM `suspend` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `suspend` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnSuspend? onSuspend;
  /// [🇬🇧] Attaches a DOM `timeupdate` event callback.
  ///
  /// [🇹🇷] DOM `timeupdate` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `timeupdate` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnTimeUpdate? onTimeUpdate;
  /// [🇬🇧] Attaches a DOM `toggle` event callback.
  ///
  /// [🇹🇷] DOM `toggle` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `toggle` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnToggle? onToggle;
  /// [🇬🇧] Attaches a DOM `undo` event callback.
  ///
  /// [🇹🇷] DOM `undo` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `undo` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnUndo? onUndo;
  /// [🇬🇧] Attaches a DOM `unhandledrejection` event callback.
  ///
  /// [🇹🇷] DOM `unhandledrejection` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `unhandledrejection` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnUnhandledRejection? onUnhandledRejection;
  /// [🇬🇧] Attaches a DOM `unload` event callback.
  ///
  /// [🇹🇷] DOM `unload` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `unload` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnUnload? onUnload;
  /// [🇬🇧] Attaches a DOM `volumechange` event callback.
  ///
  /// [🇹🇷] DOM `volumechange` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `volumechange` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnVolumeChange? onVolumeChange;
  /// [🇬🇧] Attaches a DOM `waiting` event callback.
  ///
  /// [🇹🇷] DOM `waiting` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `waiting` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnWaiting? onWaiting;
  /// [🇬🇧] Attaches a DOM `wheel` event callback.
  ///
  /// [🇹🇷] DOM `wheel` olay dinleyicisini bağlar.
  ///
  /// [🇮🇳] DOM `wheel` इवेंट कॉलबैक जोड़ता है।
  final HtmlOnWheel? onWheel;
  /// [🇬🇧] Sets the HTML `open` attribute.
  ///
  /// [🇹🇷] HTML `open` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `open` एट्रिब्यूट सेट करता है।
  final HtmlOpen? open;
  /// [🇬🇧] Sets the HTML `optimum` attribute.
  ///
  /// [🇹🇷] HTML `optimum` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `optimum` एट्रिब्यूट सेट करता है।
  final HtmlOptimum? optimum;
  /// [🇬🇧] Sets the HTML `part` attribute.
  ///
  /// [🇹🇷] HTML `part` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `part` एट्रिब्यूट सेट करता है।
  final HtmlPart? part;
  /// [🇬🇧] Sets the HTML `pattern` attribute.
  ///
  /// [🇹🇷] HTML `pattern` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `pattern` एट्रिब्यूट सेट करता है।
  final HtmlPattern? pattern;
  /// [🇬🇧] Sets the HTML `ping` attribute.
  ///
  /// [🇹🇷] HTML `ping` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `ping` एट्रिब्यूट सेट करता है।
  final HtmlPing? ping;
  /// [🇬🇧] Sets the HTML `placeholder` attribute.
  ///
  /// [🇹🇷] HTML `placeholder` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `placeholder` एट्रिब्यूट सेट करता है।
  final HtmlPlaceholder? placeholder;
  /// [🇬🇧] Sets the HTML `playsinline` attribute.
  ///
  /// [🇹🇷] HTML `playsinline` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `playsinline` एट्रिब्यूट सेट करता है।
  final HtmlPlaysInline? playsInline;
  /// [🇬🇧] Sets the HTML `popover` attribute.
  ///
  /// [🇹🇷] HTML `popover` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `popover` एट्रिब्यूट सेट करता है।
  final HtmlPopover? popover;
  /// [🇬🇧] Sets the HTML `popovertarget` attribute.
  ///
  /// [🇹🇷] HTML `popovertarget` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `popovertarget` एट्रिब्यूट सेट करता है।
  final HtmlPopoverTarget? popoverTarget;
  /// [🇬🇧] Sets the HTML `popovertargetaction` attribute.
  ///
  /// [🇹🇷] HTML `popovertargetaction` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `popovertargetaction` एट्रिब्यूट सेट करता है।
  final HtmlPopoverTargetAction? popoverTargetAction;
  /// [🇬🇧] Sets the HTML `poster` attribute.
  ///
  /// [🇹🇷] HTML `poster` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `poster` एट्रिब्यूट सेट करता है।
  final HtmlPoster? poster;
  /// [🇬🇧] Sets the HTML `preload` attribute.
  ///
  /// [🇹🇷] HTML `preload` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `preload` एट्रिब्यूट सेट करता है।
  final HtmlPreload? preload;
  /// [🇬🇧] Sets the HTML `profile` attribute.
  ///
  /// [🇹🇷] HTML `profile` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `profile` एट्रिब्यूट सेट करता है।
  final HtmlProfile? profile;
  /// [🇬🇧] Sets the HTML `readonly` attribute.
  ///
  /// [🇹🇷] HTML `readonly` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `readonly` एट्रिब्यूट सेट करता है।
  final HtmlReadOnly? readOnly;
  /// [🇬🇧] Sets the HTML `referrerpolicy` attribute.
  ///
  /// [🇹🇷] HTML `referrerpolicy` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `referrerpolicy` एट्रिब्यूट सेट करता है।
  final HtmlReferrerPolicy? referrerPolicy;
  /// [🇬🇧] Sets the HTML `rel` attribute.
  ///
  /// [🇹🇷] HTML `rel` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `rel` एट्रिब्यूट सेट करता है।
  final HtmlRel? rel;
  /// [🇬🇧] Sets the HTML `required` attribute.
  ///
  /// [🇹🇷] HTML `required` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `required` एट्रिब्यूट सेट करता है।
  final HtmlRequired? required;
  /// [🇬🇧] Sets the HTML `reversed` attribute.
  ///
  /// [🇹🇷] HTML `reversed` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `reversed` एट्रिब्यूट सेट करता है।
  final HtmlReversed? reversed;
  /// [🇬🇧] Sets the HTML `rightmargin` attribute.
  ///
  /// [🇹🇷] HTML `rightmargin` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `rightmargin` एट्रिब्यूट सेट करता है।
  final HtmlRightMargin? rightMargin;
  /// [🇬🇧] Sets the HTML `role` attribute.
  ///
  /// [🇹🇷] HTML `role` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `role` एट्रिब्यूट सेट करता है।
  final HtmlRole? role;
  /// [🇬🇧] Sets the HTML `rows` attribute.
  ///
  /// [🇹🇷] HTML `rows` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `rows` एट्रिब्यूट सेट करता है।
  final HtmlRows? rows;
  /// [🇬🇧] Sets the HTML `rowspan` attribute.
  ///
  /// [🇹🇷] HTML `rowspan` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `rowspan` एट्रिब्यूट सेट करता है।
  final HtmlRowSpan? rowSpan;
  /// [🇬🇧] Sets the HTML `sandbox` attribute.
  ///
  /// [🇹🇷] HTML `sandbox` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `sandbox` एट्रिब्यूट सेट करता है।
  final HtmlSandbox? sandbox;
  /// [🇬🇧] Sets the HTML `scheme` attribute.
  ///
  /// [🇹🇷] HTML `scheme` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `scheme` एट्रिब्यूट सेट करता है।
  final HtmlScheme? scheme;
  /// [🇬🇧] Sets the HTML `scope` attribute.
  ///
  /// [🇹🇷] HTML `scope` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `scope` एट्रिब्यूट सेट करता है।
  final HtmlScope? scope;
  /// [🇬🇧] Sets the HTML `scoped` attribute.
  ///
  /// [🇹🇷] HTML `scoped` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `scoped` एट्रिब्यूट सेट करता है।
  final HtmlScoped? scoped;
  /// [🇬🇧] Sets the HTML `seamless` attribute.
  ///
  /// [🇹🇷] HTML `seamless` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `seamless` एट्रिब्यूट सेट करता है।
  final HtmlSeamless? seamless;
  /// [🇬🇧] Sets the HTML `selected` attribute.
  ///
  /// [🇹🇷] HTML `selected` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `selected` एट्रिब्यूट सेट करता है।
  final HtmlSelected? selected;
  /// [🇬🇧] Sets the HTML `shadowrootclonable` attribute.
  ///
  /// [🇹🇷] HTML `shadowrootclonable` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `shadowrootclonable` एट्रिब्यूट सेट करता है।
  final HtmlShadowRootClonable? shadowRootClonable;
  /// [🇬🇧] Sets the HTML `shadowrootcustomelementregistry` attribute.
  ///
  /// [🇹🇷] HTML `shadowrootcustomelementregistry` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `shadowrootcustomelementregistry` एट्रिब्यूट सेट करता है।
  final HtmlShadowRootCustomElementRegistry? shadowRootCustomElementRegistry;
  /// [🇬🇧] Sets the HTML `shadowrootdelegatesfocus` attribute.
  ///
  /// [🇹🇷] HTML `shadowrootdelegatesfocus` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `shadowrootdelegatesfocus` एट्रिब्यूट सेट करता है।
  final HtmlShadowRootDelegatesFocus? shadowRootDelegatesFocus;
  /// [🇬🇧] Sets the HTML `shadowrootmode` attribute.
  ///
  /// [🇹🇷] HTML `shadowrootmode` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `shadowrootmode` एट्रिब्यूट सेट करता है।
  final HtmlShadowRootMode? shadowRootMode;
  /// [🇬🇧] Sets the HTML `shadowrootserializable` attribute.
  ///
  /// [🇹🇷] HTML `shadowrootserializable` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `shadowrootserializable` एट्रिब्यूट सेट करता है।
  final HtmlShadowRootSerializable? shadowRootSerializable;
  /// [🇬🇧] Sets the HTML `shadowrootslotassignment` attribute.
  ///
  /// [🇹🇷] HTML `shadowrootslotassignment` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `shadowrootslotassignment` एट्रिब्यूट सेट करता है।
  final HtmlShadowRootSlotAssignment? shadowRootSlotAssignment;
  /// [🇬🇧] Sets the HTML `shape` attribute.
  ///
  /// [🇹🇷] HTML `shape` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `shape` एट्रिब्यूट सेट करता है।
  final HtmlShape? shape;
  /// [🇬🇧] Sets the HTML `size` attribute.
  ///
  /// [🇹🇷] HTML `size` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `size` एट्रिब्यूट सेट करता है।
  final HtmlSize? size;
  /// [🇬🇧] Sets the HTML `sizes` attribute.
  ///
  /// [🇹🇷] HTML `sizes` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `sizes` एट्रिब्यूट सेट करता है।
  final HtmlSizes? sizes;
  /// [🇬🇧] Sets the HTML `slot` attribute.
  ///
  /// [🇹🇷] HTML `slot` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `slot` एट्रिब्यूट सेट करता है।
  final HtmlSlot? slot;
  /// [🇬🇧] Sets the HTML `sorted` attribute.
  ///
  /// [🇹🇷] HTML `sorted` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `sorted` एट्रिब्यूट सेट करता है।
  final HtmlSorted? sorted;
  /// [🇬🇧] Sets the HTML `span` attribute.
  ///
  /// [🇹🇷] HTML `span` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `span` एट्रिब्यूट सेट करता है।
  final HtmlSpan? span;
  /// [🇬🇧] Sets the HTML `spellcheck` attribute.
  ///
  /// [🇹🇷] HTML `spellcheck` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `spellcheck` एट्रिब्यूट सेट करता है।
  final HtmlSpellcheck? spellcheck;
  /// [🇬🇧] Sets the HTML `src` attribute.
  ///
  /// [🇹🇷] HTML `src` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `src` एट्रिब्यूट सेट करता है।
  final HtmlSrc? src;
  /// [🇬🇧] Sets the HTML `srcdoc` attribute.
  ///
  /// [🇹🇷] HTML `srcdoc` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `srcdoc` एट्रिब्यूट सेट करता है।
  final HtmlSrcDoc? srcDoc;
  /// [🇬🇧] Sets the HTML `srclang` attribute.
  ///
  /// [🇹🇷] HTML `srclang` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `srclang` एट्रिब्यूट सेट करता है।
  final HtmlSrcLang? srcLang;
  /// [🇬🇧] Sets the HTML `srcset` attribute.
  ///
  /// [🇹🇷] HTML `srcset` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `srcset` एट्रिब्यूट सेट करता है।
  final HtmlSrcSet? srcSet;
  /// [🇬🇧] Sets the HTML `standby` attribute.
  ///
  /// [🇹🇷] HTML `standby` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `standby` एट्रिब्यूट सेट करता है।
  final HtmlStandby? standby;
  /// [🇬🇧] Sets the HTML `start` attribute.
  ///
  /// [🇹🇷] HTML `start` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `start` एट्रिब्यूट सेट करता है।
  final HtmlStart? start;
  /// [🇬🇧] Sets the HTML `step` attribute.
  ///
  /// [🇹🇷] HTML `step` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `step` एट्रिब्यूट सेट करता है।
  final HtmlStep? step;
  /// [🇬🇧] Sets the HTML `style` attribute.
  ///
  /// [🇹🇷] HTML `style` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `style` एट्रिब्यूट सेट करता है।
  final HtmlStyle? style;
  /// [🇬🇧] Sets the HTML `switchvalue` attribute.
  ///
  /// [🇹🇷] HTML `switchvalue` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `switchvalue` एट्रिब्यूट सेट करता है।
  final HtmlSwitch? switchValue;
  /// [🇬🇧] Sets the HTML `tabindex` attribute.
  ///
  /// [🇹🇷] HTML `tabindex` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `tabindex` एट्रिब्यूट सेट करता है।
  final HtmlTabIndex? tabIndex;
  /// [🇬🇧] Sets the HTML `target` attribute.
  ///
  /// [🇹🇷] HTML `target` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `target` एट्रिब्यूट सेट करता है।
  final HtmlTarget? target;
  /// [🇬🇧] Sets the HTML `text` attribute.
  ///
  /// [🇹🇷] HTML `text` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `text` एट्रिब्यूट सेट करता है।
  final HtmlText? text;
  /// [🇬🇧] Sets the HTML `title` attribute.
  ///
  /// [🇹🇷] HTML `title` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `title` एट्रिब्यूट सेट करता है।
  final HtmlTitle? title;
  /// [🇬🇧] Sets the HTML `topmargin` attribute.
  ///
  /// [🇹🇷] HTML `topmargin` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `topmargin` एट्रिब्यूट सेट करता है।
  final HtmlTopMargin? topMargin;
  /// [🇬🇧] Sets the HTML `translate` attribute.
  ///
  /// [🇹🇷] HTML `translate` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `translate` एट्रिब्यूट सेट करता है।
  final HtmlTranslate? translate;
  /// [🇬🇧] Sets the HTML `type` attribute.
  ///
  /// [🇹🇷] HTML `type` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `type` एट्रिब्यूट सेट करता है।
  final HtmlType? type;
  /// [🇬🇧] Sets the HTML `typemustmatch` attribute.
  ///
  /// [🇹🇷] HTML `typemustmatch` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `typemustmatch` एट्रिब्यूट सेट करता है।
  final HtmlTypeMustMatch? typeMustMatch;
  /// [🇬🇧] Sets the HTML `usemap` attribute.
  ///
  /// [🇹🇷] HTML `usemap` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `usemap` एट्रिब्यूट सेट करता है।
  final HtmlUseMap? useMap;
  /// [🇬🇧] Sets the HTML `value` attribute.
  ///
  /// [🇹🇷] HTML `value` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `value` एट्रिब्यूट सेट करता है।
  final HtmlValue? value;
  /// [🇬🇧] Sets the HTML `valuetype` attribute.
  ///
  /// [🇹🇷] HTML `valuetype` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `valuetype` एट्रिब्यूट सेट करता है।
  final HtmlValueType? valueType;
  /// [🇬🇧] Sets the HTML `version` attribute.
  ///
  /// [🇹🇷] HTML `version` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `version` एट्रिब्यूट सेट करता है।
  final HtmlVersion? version;
  /// [🇬🇧] Sets the HTML `virtualkeyboardpolicy` attribute.
  ///
  /// [🇹🇷] HTML `virtualkeyboardpolicy` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `virtualkeyboardpolicy` एट्रिब्यूट सेट करता है।
  final HtmlVirtualKeyboardPolicy? virtualKeyboardPolicy;
  /// [🇬🇧] Sets the HTML `vlink` attribute.
  ///
  /// [🇹🇷] HTML `vlink` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `vlink` एट्रिब्यूट सेट करता है।
  final HtmlVlink? vlink;
  /// [🇬🇧] Sets the HTML `width` attribute.
  ///
  /// [🇹🇷] HTML `width` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `width` एट्रिब्यूट सेट करता है।
  final HtmlWidth? width;
  /// [🇬🇧] Sets the HTML `wrap` attribute.
  ///
  /// [🇹🇷] HTML `wrap` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `wrap` एट्रिब्यूट सेट करता है।
  final HtmlWrap? wrap;
  /// [🇬🇧] Sets the HTML `writingsuggestions` attribute.
  ///
  /// [🇹🇷] HTML `writingsuggestions` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `writingsuggestions` एट्रिब्यूट सेट करता है।
  final HtmlWritingSuggestions? writingSuggestions;
  /// [🇬🇧] Sets the HTML `xmlns` attribute.
  ///
  /// [🇹🇷] HTML `xmlns` niteliğini ayarlar.
  ///
  /// [🇮🇳] HTML `xmlns` एट्रिब्यूट सेट करता है।
  final HtmlXmlns? xmlns;

  const Attributes({
    this.raw = const {},
    this.dataAttributes = const {},
    this.ariaAttributes = const {},
    this.abbr,
    this.accept,
    this.acceptCharset,
    this.accessKey,
    this.action,
    this.align,
    this.alink,
    this.allow,
    this.allowFullscreen,
    this.allowPaymentRequest,
    this.alpha,
    this.alt,
    this.archive,
    this.ariaActiveDescendant,
    this.ariaAtomic,
    this.ariaAutoComplete,
    this.ariaBrailleLabel,
    this.ariaBrailleRoleDescription,
    this.ariaBusy,
    this.ariaChecked,
    this.ariaColCount,
    this.ariaColIndex,
    this.ariaColIndexText,
    this.ariaColSpan,
    this.ariaControls,
    this.ariaCurrent,
    this.ariaDescribedBy,
    this.ariaDescription,
    this.ariaDetails,
    this.ariaDisabled,
    this.ariaDropeffect,
    this.ariaErrorMessage,
    this.ariaExpanded,
    this.ariaFlowTo,
    this.ariaGrabbed,
    this.ariaHasPopup,
    this.ariaHidden,
    this.ariaInvalid,
    this.ariaKeyShortcuts,
    this.ariaLabel,
    this.ariaLabelledBy,
    this.ariaLevel,
    this.ariaLive,
    this.ariaModal,
    this.ariaMultiLine,
    this.ariaMultiSelectable,
    this.ariaOrientation,
    this.ariaOwns,
    this.ariaPlaceholder,
    this.ariaPosInSet,
    this.ariaPressed,
    this.ariaReadOnly,
    this.ariaRelevant,
    this.ariaRequired,
    this.ariaRoleDescription,
    this.ariaRowCount,
    this.ariaRowIndex,
    this.ariaRowIndexText,
    this.ariaRowSpan,
    this.ariaSelected,
    this.ariaSetSize,
    this.ariaSort,
    this.ariaValueMax,
    this.ariaValueMin,
    this.ariaValueNow,
    this.ariaValueText,
    this.asValue,
    this.async,
    this.autoCapitalize,
    this.autoComplete,
    this.autoCorrect,
    this.autoFocus,
    this.autoPlay,
    this.axis,
    this.background,
    this.bgColor,
    this.blocking,
    this.border,
    this.bottomMargin,
    this.capture,
    this.charSet,
    this.checked,
    this.cite,
    this.className,
    this.classId,
    this.clear,
    this.closedBy,
    this.codebase,
    this.codetype,
    this.color,
    this.colorSpace,
    this.cols,
    this.colSpan,
    this.command,
    this.commandFor,
    this.compact,
    this.content,
    this.contentEditable,
    this.contextMenu,
    this.controls,
    this.controlsList,
    this.coords,
    this.crossOrigin,
    this.csp,
    this.customElementRegistry,
    this.data,
    this.dateTime,
    this.declare,
    this.decoding,
    this.defaultValue,
    this.defer,
    this.dir,
    this.dirName,
    this.disabled,
    this.disablePictureInPicture,
    this.disableRemotePlayback,
    this.download,
    this.draggable,
    this.dropZone,
    this.encType,
    this.enterKeyHint,
    this.exportParts,
    this.fetchPriority,
    this.htmlFor,
    this.form,
    this.formAction,
    this.formEncType,
    this.formMethod,
    this.formNoValidate,
    this.formTarget,
    this.headers,
    this.headingOffset,
    this.headingReset,
    this.height,
    this.hidden,
    this.high,
    this.href,
    this.hrefLang,
    this.httpEquiv,
    this.id,
    this.imageSizes,
    this.imageSrcset,
    this.importance,
    this.inert,
    this.inputMode,
    this.integrity,
    this.intrinsicSize,
    this.isValue,
    this.isMap,
    this.itemId,
    this.itemProp,
    this.itemRef,
    this.itemScope,
    this.itemType,
    this.kind,
    this.label,
    this.lang,
    this.leftMargin,
    this.link,
    this.list,
    this.loading,
    this.loop,
    this.low,
    this.manifest,
    this.max,
    this.maxLength,
    this.media,
    this.mediaGroup,
    this.method,
    this.min,
    this.minLength,
    this.mozOpaque,
    this.multiple,
    this.muted,
    this.name,
    this.noModule,
    this.nonce,
    this.noShade,
    this.noValidate,
    this.noWrap,
    this.onAbort,
    this.onAfterPrint,
    this.onAuxClick,
    this.onBeforeInput,
    this.onBeforeMatch,
    this.onBeforePrint,
    this.onBeforeToggle,
    this.onBeforeUnload,
    this.onBlur,
    this.onCancel,
    this.onCanPlay,
    this.onCanPlayThrough,
    this.onChange,
    this.onClick,
    this.onClose,
    this.onCommand,
    this.onContextLost,
    this.onContextMenu,
    this.onContextRestored,
    this.onCopy,
    this.onCueChange,
    this.onCut,
    this.onDblClick,
    this.onDrag,
    this.onDragEnd,
    this.onDragEnter,
    this.onDragLeave,
    this.onDragOver,
    this.onDragStart,
    this.onDrop,
    this.onDurationChange,
    this.onEmptied,
    this.onEnded,
    this.onError,
    this.onFocus,
    this.onFormChange,
    this.onFormData,
    this.onFormInput,
    this.onHashChange,
    this.onInput,
    this.onInvalid,
    this.onKeyDown,
    this.onKeyPress,
    this.onKeyUp,
    this.onLanguageChange,
    this.onLoad,
    this.onLoadedData,
    this.onLoadedMetadata,
    this.onLoadStart,
    this.onMessage,
    this.onMessageError,
    this.onMouseDown,
    this.onMouseEnter,
    this.onMouseLeave,
    this.onMouseMove,
    this.onMouseOut,
    this.onMouseOver,
    this.onMouseUp,
    this.onMouseWheel,
    this.onOffline,
    this.onOnline,
    this.onPageHide,
    this.onPageReveal,
    this.onPageShow,
    this.onPageSwap,
    this.onPaste,
    this.onPause,
    this.onPlay,
    this.onPlaying,
    this.onPointerCancel,
    this.onPointerDown,
    this.onPointerEnter,
    this.onPointerLeave,
    this.onPointerLockChange,
    this.onPointerLockError,
    this.onPointerMove,
    this.onPointerOut,
    this.onPointerOver,
    this.onPointerUp,
    this.onPopState,
    this.onProgress,
    this.onRateChange,
    this.onReadyStateChange,
    this.onRedo,
    this.onRejectionHandled,
    this.onReset,
    this.onResize,
    this.onScroll,
    this.onScrollEnd,
    this.onSecurityPolicyViolation,
    this.onSeeked,
    this.onSeeking,
    this.onSelect,
    this.onShow,
    this.onSlotChange,
    this.onStalled,
    this.onStorage,
    this.onSubmit,
    this.onSuspend,
    this.onTimeUpdate,
    this.onToggle,
    this.onUndo,
    this.onUnhandledRejection,
    this.onUnload,
    this.onVolumeChange,
    this.onWaiting,
    this.onWheel,
    this.open,
    this.optimum,
    this.part,
    this.pattern,
    this.ping,
    this.placeholder,
    this.playsInline,
    this.popover,
    this.popoverTarget,
    this.popoverTargetAction,
    this.poster,
    this.preload,
    this.profile,
    this.readOnly,
    this.referrerPolicy,
    this.rel,
    this.required,
    this.reversed,
    this.rightMargin,
    this.role,
    this.rows,
    this.rowSpan,
    this.sandbox,
    this.scheme,
    this.scope,
    this.scoped,
    this.seamless,
    this.selected,
    this.shadowRootClonable,
    this.shadowRootCustomElementRegistry,
    this.shadowRootDelegatesFocus,
    this.shadowRootMode,
    this.shadowRootSerializable,
    this.shadowRootSlotAssignment,
    this.shape,
    this.size,
    this.sizes,
    this.slot,
    this.sorted,
    this.span,
    this.spellcheck,
    this.src,
    this.srcDoc,
    this.srcLang,
    this.srcSet,
    this.standby,
    this.start,
    this.step,
    this.style,
    this.switchValue,
    this.tabIndex,
    this.target,
    this.text,
    this.title,
    this.topMargin,
    this.translate,
    this.type,
    this.typeMustMatch,
    this.useMap,
    this.value,
    this.valueType,
    this.version,
    this.virtualKeyboardPolicy,
    this.vlink,
    this.width,
    this.wrap,
    this.writingSuggestions,
    this.xmlns,
  });

  Map<String, Object?> toMap() {
    final values = <String, Object?>{
      if (abbr != null) "abbr": abbr!.value,
      if (accept != null) "accept": accept!.value,
      if (acceptCharset != null) "accept-charset": acceptCharset!.value,
      if (accessKey != null) "accesskey": accessKey!.value,
      if (action != null) "action": action!.value,
      if (align != null) "align": align!.value,
      if (alink != null) "alink": alink!.value,
      if (allow != null) "allow": allow!.value,
      if (allowFullscreen != null) "allowfullscreen": allowFullscreen!.value,
      if (allowPaymentRequest != null)
        "allowpaymentrequest": allowPaymentRequest!.value,
      if (alpha != null) "alpha": alpha!.value,
      if (alt != null) "alt": alt!.value,
      if (archive != null) "archive": archive!.value,
      if (ariaActiveDescendant != null)
        "aria-activedescendant": ariaActiveDescendant!.value,
      if (ariaAtomic != null) "aria-atomic": ariaAtomic!.value,
      if (ariaAutoComplete != null)
        "aria-autocomplete": ariaAutoComplete!.value,
      if (ariaBrailleLabel != null)
        "aria-braillelabel": ariaBrailleLabel!.value,
      if (ariaBrailleRoleDescription != null)
        "aria-brailleroledescription": ariaBrailleRoleDescription!.value,
      if (ariaBusy != null) "aria-busy": ariaBusy!.value,
      if (ariaChecked != null) "aria-checked": ariaChecked!.value,
      if (ariaColCount != null) "aria-colcount": ariaColCount!.value,
      if (ariaColIndex != null) "aria-colindex": ariaColIndex!.value,
      if (ariaColIndexText != null)
        "aria-colindextext": ariaColIndexText!.value,
      if (ariaColSpan != null) "aria-colspan": ariaColSpan!.value,
      if (ariaControls != null) "aria-controls": ariaControls!.value,
      if (ariaCurrent != null) "aria-current": ariaCurrent!.value,
      if (ariaDescribedBy != null) "aria-describedby": ariaDescribedBy!.value,
      if (ariaDescription != null) "aria-description": ariaDescription!.value,
      if (ariaDetails != null) "aria-details": ariaDetails!.value,
      if (ariaDisabled != null) "aria-disabled": ariaDisabled!.value,
      if (ariaDropeffect != null) "aria-dropeffect": ariaDropeffect!.value,
      if (ariaErrorMessage != null)
        "aria-errormessage": ariaErrorMessage!.value,
      if (ariaExpanded != null) "aria-expanded": ariaExpanded!.value,
      if (ariaFlowTo != null) "aria-flowto": ariaFlowTo!.value,
      if (ariaGrabbed != null) "aria-grabbed": ariaGrabbed!.value,
      if (ariaHasPopup != null) "aria-haspopup": ariaHasPopup!.value,
      if (ariaHidden != null) "aria-hidden": ariaHidden!.value,
      if (ariaInvalid != null) "aria-invalid": ariaInvalid!.value,
      if (ariaKeyShortcuts != null)
        "aria-keyshortcuts": ariaKeyShortcuts!.value,
      if (ariaLabel != null) "aria-label": ariaLabel!.value,
      if (ariaLabelledBy != null) "aria-labelledby": ariaLabelledBy!.value,
      if (ariaLevel != null) "aria-level": ariaLevel!.value,
      if (ariaLive != null) "aria-live": ariaLive!.value,
      if (ariaModal != null) "aria-modal": ariaModal!.value,
      if (ariaMultiLine != null) "aria-multiline": ariaMultiLine!.value,
      if (ariaMultiSelectable != null)
        "aria-multiselectable": ariaMultiSelectable!.value,
      if (ariaOrientation != null) "aria-orientation": ariaOrientation!.value,
      if (ariaOwns != null) "aria-owns": ariaOwns!.value,
      if (ariaPlaceholder != null) "aria-placeholder": ariaPlaceholder!.value,
      if (ariaPosInSet != null) "aria-posinset": ariaPosInSet!.value,
      if (ariaPressed != null) "aria-pressed": ariaPressed!.value,
      if (ariaReadOnly != null) "aria-readonly": ariaReadOnly!.value,
      if (ariaRelevant != null) "aria-relevant": ariaRelevant!.value,
      if (ariaRequired != null) "aria-required": ariaRequired!.value,
      if (ariaRoleDescription != null)
        "aria-roledescription": ariaRoleDescription!.value,
      if (ariaRowCount != null) "aria-rowcount": ariaRowCount!.value,
      if (ariaRowIndex != null) "aria-rowindex": ariaRowIndex!.value,
      if (ariaRowIndexText != null)
        "aria-rowindextext": ariaRowIndexText!.value,
      if (ariaRowSpan != null) "aria-rowspan": ariaRowSpan!.value,
      if (ariaSelected != null) "aria-selected": ariaSelected!.value,
      if (ariaSetSize != null) "aria-setsize": ariaSetSize!.value,
      if (ariaSort != null) "aria-sort": ariaSort!.value,
      if (ariaValueMax != null) "aria-valuemax": ariaValueMax!.value,
      if (ariaValueMin != null) "aria-valuemin": ariaValueMin!.value,
      if (ariaValueNow != null) "aria-valuenow": ariaValueNow!.value,
      if (ariaValueText != null) "aria-valuetext": ariaValueText!.value,
      if (asValue != null) "as": asValue!.value,
      if (async != null) "async": async!.value,
      if (autoCapitalize != null) "autocapitalize": autoCapitalize!.value,
      if (autoComplete != null) "autocomplete": autoComplete!.value,
      if (autoCorrect != null) "autocorrect": autoCorrect!.value,
      if (autoFocus != null) "autofocus": autoFocus!.value,
      if (autoPlay != null) "autoplay": autoPlay!.value,
      if (axis != null) "axis": axis!.value,
      if (background != null) "background": background!.value,
      if (bgColor != null) "bgcolor": bgColor!.value,
      if (blocking != null) "blocking": blocking!.value,
      if (border != null) "border": border!.value,
      if (bottomMargin != null) "bottommargin": bottomMargin!.value,
      if (capture != null) "capture": capture!.value,
      if (charSet != null) "charset": charSet!.value,
      if (checked != null) "checked": checked!.value,
      if (cite != null) "cite": cite!.value,
      if (className != null) "class": className!.value,
      if (classId != null) "classid": classId!.value,
      if (clear != null) "clear": clear!.value,
      if (closedBy != null) "closedby": closedBy!.value,
      if (codebase != null) "codebase": codebase!.value,
      if (codetype != null) "codetype": codetype!.value,
      if (color != null) "color": color!.value,
      if (colorSpace != null) "colorspace": colorSpace!.value,
      if (cols != null) "cols": cols!.value,
      if (colSpan != null) "colspan": colSpan!.value,
      if (command != null) "command": command!.value,
      if (commandFor != null) "commandfor": commandFor!.value,
      if (compact != null) "compact": compact!.value,
      if (content != null) "content": content!.value,
      if (contentEditable != null) "contenteditable": contentEditable!.value,
      if (contextMenu != null) "contextmenu": contextMenu!.value,
      if (controls != null) "controls": controls!.value,
      if (controlsList != null) "controlslist": controlsList!.value,
      if (coords != null) "coords": coords!.value,
      if (crossOrigin != null) "crossorigin": crossOrigin!.value,
      if (csp != null) "csp": csp!.value,
      if (customElementRegistry != null)
        "customelementregistry": customElementRegistry!.value,
      if (data != null) "data": data!.value,
      if (dateTime != null) "datetime": dateTime!.value,
      if (declare != null) "declare": declare!.value,
      if (decoding != null) "decoding": decoding!.value,
      if (defaultValue != null) "default": defaultValue!.value,
      if (defer != null) "defer": defer!.value,
      if (dir != null) "dir": dir!.value,
      if (dirName != null) "dirname": dirName!.value,
      if (disabled != null) "disabled": disabled!.value,
      if (disablePictureInPicture != null)
        "disablepictureinpicture": disablePictureInPicture!.value,
      if (disableRemotePlayback != null)
        "disableremoteplayback": disableRemotePlayback!.value,
      if (download != null) "download": download!.value,
      if (draggable != null) "draggable": draggable!.value,
      if (dropZone != null) "dropzone": dropZone!.value,
      if (encType != null) "enctype": encType!.value,
      if (enterKeyHint != null) "enterkeyhint": enterKeyHint!.value,
      if (exportParts != null) "exportparts": exportParts!.value,
      if (fetchPriority != null) "fetchpriority": fetchPriority!.value,
      if (htmlFor != null) "for": htmlFor!.value,
      if (form != null) "form": form!.value,
      if (formAction != null) "formaction": formAction!.value,
      if (formEncType != null) "formenctype": formEncType!.value,
      if (formMethod != null) "formmethod": formMethod!.value,
      if (formNoValidate != null) "formnovalidate": formNoValidate!.value,
      if (formTarget != null) "formtarget": formTarget!.value,
      if (headers != null) "headers": headers!.value,
      if (headingOffset != null) "headingoffset": headingOffset!.value,
      if (headingReset != null) "headingreset": headingReset!.value,
      if (height != null) "height": height!.value,
      if (hidden != null) "hidden": hidden!.value,
      if (high != null) "high": high!.value,
      if (href != null) "href": href!.value,
      if (hrefLang != null) "hreflang": hrefLang!.value,
      if (httpEquiv != null) "http-equiv": httpEquiv!.value,
      if (id != null) "id": id!.value,
      if (imageSizes != null) "imagesizes": imageSizes!.value,
      if (imageSrcset != null) "imagesrcset": imageSrcset!.value,
      if (importance != null) "importance": importance!.value,
      if (inert != null) "inert": inert!.value,
      if (inputMode != null) "inputmode": inputMode!.value,
      if (integrity != null) "integrity": integrity!.value,
      if (intrinsicSize != null) "intrinsicsize": intrinsicSize!.value,
      if (isValue != null) "is": isValue!.value,
      if (isMap != null) "ismap": isMap!.value,
      if (itemId != null) "itemid": itemId!.value,
      if (itemProp != null) "itemprop": itemProp!.value,
      if (itemRef != null) "itemref": itemRef!.value,
      if (itemScope != null) "itemscope": itemScope!.value,
      if (itemType != null) "itemtype": itemType!.value,
      if (kind != null) "kind": kind!.value,
      if (label != null) "label": label!.value,
      if (lang != null) "lang": lang!.value,
      if (leftMargin != null) "leftmargin": leftMargin!.value,
      if (link != null) "link": link!.value,
      if (list != null) "list": list!.value,
      if (loading != null) "loading": loading!.value,
      if (loop != null) "loop": loop!.value,
      if (low != null) "low": low!.value,
      if (manifest != null) "manifest": manifest!.value,
      if (max != null) "max": max!.value,
      if (maxLength != null) "maxlength": maxLength!.value,
      if (media != null) "media": media!.value,
      if (mediaGroup != null) "mediagroup": mediaGroup!.value,
      if (method != null) "method": method!.value,
      if (min != null) "min": min!.value,
      if (minLength != null) "minlength": minLength!.value,
      if (mozOpaque != null) "moz-opaque": mozOpaque!.value,
      if (multiple != null) "multiple": multiple!.value,
      if (muted != null) "muted": muted!.value,
      if (name != null) "name": name!.value,
      if (noModule != null) "nomodule": noModule!.value,
      if (nonce != null) "nonce": nonce!.value,
      if (noShade != null) "noshade": noShade!.value,
      if (noValidate != null) "novalidate": noValidate!.value,
      if (noWrap != null) "nowrap": noWrap!.value,
      if (open != null) "open": open!.value,
      if (optimum != null) "optimum": optimum!.value,
      if (part != null) "part": part!.value,
      if (pattern != null) "pattern": pattern!.value,
      if (ping != null) "ping": ping!.value,
      if (placeholder != null) "placeholder": placeholder!.value,
      if (playsInline != null) "playsinline": playsInline!.value,
      if (popover != null) "popover": popover!.value,
      if (popoverTarget != null) "popovertarget": popoverTarget!.value,
      if (popoverTargetAction != null)
        "popovertargetaction": popoverTargetAction!.value,
      if (poster != null) "poster": poster!.value,
      if (preload != null) "preload": preload!.value,
      if (profile != null) "profile": profile!.value,
      if (readOnly != null) "readonly": readOnly!.value,
      if (referrerPolicy != null) "referrerpolicy": referrerPolicy!.value,
      if (rel != null) "rel": rel!.value,
      if (required != null) "required": required!.value,
      if (reversed != null) "reversed": reversed!.value,
      if (rightMargin != null) "rightmargin": rightMargin!.value,
      if (role != null) "role": role!.value,
      if (rows != null) "rows": rows!.value,
      if (rowSpan != null) "rowspan": rowSpan!.value,
      if (sandbox != null) "sandbox": sandbox!.value,
      if (scheme != null) "scheme": scheme!.value,
      if (scope != null) "scope": scope!.value,
      if (scoped != null) "scoped": scoped!.value,
      if (seamless != null) "seamless": seamless!.value,
      if (selected != null) "selected": selected!.value,
      if (shadowRootClonable != null)
        "shadowrootclonable": shadowRootClonable!.value,
      if (shadowRootCustomElementRegistry != null)
        "shadowrootcustomelementregistry":
            shadowRootCustomElementRegistry!.value,
      if (shadowRootDelegatesFocus != null)
        "shadowrootdelegatesfocus": shadowRootDelegatesFocus!.value,
      if (shadowRootMode != null) "shadowrootmode": shadowRootMode!.value,
      if (shadowRootSerializable != null)
        "shadowrootserializable": shadowRootSerializable!.value,
      if (shadowRootSlotAssignment != null)
        "shadowrootslotassignment": shadowRootSlotAssignment!.value,
      if (shape != null) "shape": shape!.value,
      if (size != null) "size": size!.value,
      if (sizes != null) "sizes": sizes!.value,
      if (slot != null) "slot": slot!.value,
      if (sorted != null) "sorted": sorted!.value,
      if (span != null) "span": span!.value,
      if (spellcheck != null) "spellcheck": spellcheck!.value,
      if (src != null) "src": src!.value,
      if (srcDoc != null) "srcdoc": srcDoc!.value,
      if (srcLang != null) "srclang": srcLang!.value,
      if (srcSet != null) "srcset": srcSet!.value,
      if (standby != null) "standby": standby!.value,
      if (start != null) "start": start!.value,
      if (step != null) "step": step!.value,
      if (style != null) "style": style!.value,
      if (switchValue != null) "switch": switchValue!.value,
      if (tabIndex != null) "tabindex": tabIndex!.value,
      if (target != null) "target": target!.value,
      if (text != null) "text": text!.value,
      if (title != null) "title": title!.value,
      if (topMargin != null) "topmargin": topMargin!.value,
      if (translate != null) "translate": translate!.value,
      if (type != null) "type": type!.value,
      if (typeMustMatch != null) "typemustmatch": typeMustMatch!.value,
      if (useMap != null) "usemap": useMap!.value,
      if (value != null) "value": value!.value,
      if (valueType != null) "valuetype": valueType!.value,
      if (version != null) "version": version!.value,
      if (virtualKeyboardPolicy != null)
        "virtualkeyboardpolicy": virtualKeyboardPolicy!.value,
      if (vlink != null) "vlink": vlink!.value,
      if (width != null) "width": width!.value,
      if (wrap != null) "wrap": wrap!.value,
      if (writingSuggestions != null)
        "writingsuggestions": writingSuggestions!.value,
      if (xmlns != null) "xmlns": xmlns!.value,
    };
    for (final entry in dataAttributes.entries) {
      final name = _htmlPrefixedName("data", entry.key);
      if (name.isEmpty) continue;
      values[name] = entry.value.value;
    }
    for (final entry in ariaAttributes.entries) {
      final name = _htmlPrefixedName("aria", entry.key);
      if (name.isEmpty) continue;
      values[name] = entry.value.value;
    }
    for (final entry in raw.entries) {
      final name = _htmlAttributeName(entry.key);
      if (name.isEmpty) continue;
      values[name] = _htmlRawValue(name, entry.value);
    }
    return values;
  }

  Map<String, EventCallback> get events => {
    if (onAbort != null) "abort": onAbort!.callback,
    if (onAfterPrint != null) "afterprint": onAfterPrint!.callback,
    if (onAuxClick != null) "auxclick": onAuxClick!.callback,
    if (onBeforeInput != null) "beforeinput": onBeforeInput!.callback,
    if (onBeforeMatch != null) "beforematch": onBeforeMatch!.callback,
    if (onBeforePrint != null) "beforeprint": onBeforePrint!.callback,
    if (onBeforeToggle != null) "beforetoggle": onBeforeToggle!.callback,
    if (onBeforeUnload != null) "beforeunload": onBeforeUnload!.callback,
    if (onBlur != null) "blur": onBlur!.callback,
    if (onCancel != null) "cancel": onCancel!.callback,
    if (onCanPlay != null) "canplay": onCanPlay!.callback,
    if (onCanPlayThrough != null) "canplaythrough": onCanPlayThrough!.callback,
    if (onChange != null) "change": onChange!.callback,
    if (onClick != null) "click": onClick!.callback,
    if (onClose != null) "close": onClose!.callback,
    if (onCommand != null) "command": onCommand!.callback,
    if (onContextLost != null) "contextlost": onContextLost!.callback,
    if (onContextMenu != null) "contextmenu": onContextMenu!.callback,
    if (onContextRestored != null)
      "contextrestored": onContextRestored!.callback,
    if (onCopy != null) "copy": onCopy!.callback,
    if (onCueChange != null) "cuechange": onCueChange!.callback,
    if (onCut != null) "cut": onCut!.callback,
    if (onDblClick != null) "dblclick": onDblClick!.callback,
    if (onDrag != null) "drag": onDrag!.callback,
    if (onDragEnd != null) "dragend": onDragEnd!.callback,
    if (onDragEnter != null) "dragenter": onDragEnter!.callback,
    if (onDragLeave != null) "dragleave": onDragLeave!.callback,
    if (onDragOver != null) "dragover": onDragOver!.callback,
    if (onDragStart != null) "dragstart": onDragStart!.callback,
    if (onDrop != null) "drop": onDrop!.callback,
    if (onDurationChange != null) "durationchange": onDurationChange!.callback,
    if (onEmptied != null) "emptied": onEmptied!.callback,
    if (onEnded != null) "ended": onEnded!.callback,
    if (onError != null) "error": onError!.callback,
    if (onFocus != null) "focus": onFocus!.callback,
    if (onFormChange != null) "formchange": onFormChange!.callback,
    if (onFormData != null) "formdata": onFormData!.callback,
    if (onFormInput != null) "forminput": onFormInput!.callback,
    if (onHashChange != null) "hashchange": onHashChange!.callback,
    if (onInput != null) "input": onInput!.callback,
    if (onInvalid != null) "invalid": onInvalid!.callback,
    if (onKeyDown != null) "keydown": onKeyDown!.callback,
    if (onKeyPress != null) "keypress": onKeyPress!.callback,
    if (onKeyUp != null) "keyup": onKeyUp!.callback,
    if (onLanguageChange != null) "languagechange": onLanguageChange!.callback,
    if (onLoad != null) "load": onLoad!.callback,
    if (onLoadedData != null) "loadeddata": onLoadedData!.callback,
    if (onLoadedMetadata != null) "loadedmetadata": onLoadedMetadata!.callback,
    if (onLoadStart != null) "loadstart": onLoadStart!.callback,
    if (onMessage != null) "message": onMessage!.callback,
    if (onMessageError != null) "messageerror": onMessageError!.callback,
    if (onMouseDown != null) "mousedown": onMouseDown!.callback,
    if (onMouseEnter != null) "mouseenter": onMouseEnter!.callback,
    if (onMouseLeave != null) "mouseleave": onMouseLeave!.callback,
    if (onMouseMove != null) "mousemove": onMouseMove!.callback,
    if (onMouseOut != null) "mouseout": onMouseOut!.callback,
    if (onMouseOver != null) "mouseover": onMouseOver!.callback,
    if (onMouseUp != null) "mouseup": onMouseUp!.callback,
    if (onMouseWheel != null) "mousewheel": onMouseWheel!.callback,
    if (onOffline != null) "offline": onOffline!.callback,
    if (onOnline != null) "online": onOnline!.callback,
    if (onPageHide != null) "pagehide": onPageHide!.callback,
    if (onPageReveal != null) "pagereveal": onPageReveal!.callback,
    if (onPageShow != null) "pageshow": onPageShow!.callback,
    if (onPageSwap != null) "pageswap": onPageSwap!.callback,
    if (onPaste != null) "paste": onPaste!.callback,
    if (onPause != null) "pause": onPause!.callback,
    if (onPlay != null) "play": onPlay!.callback,
    if (onPlaying != null) "playing": onPlaying!.callback,
    if (onPointerCancel != null) "pointercancel": onPointerCancel!.callback,
    if (onPointerDown != null) "pointerdown": onPointerDown!.callback,
    if (onPointerEnter != null) "pointerenter": onPointerEnter!.callback,
    if (onPointerLeave != null) "pointerleave": onPointerLeave!.callback,
    if (onPointerLockChange != null)
      "pointerlockchange": onPointerLockChange!.callback,
    if (onPointerLockError != null)
      "pointerlockerror": onPointerLockError!.callback,
    if (onPointerMove != null) "pointermove": onPointerMove!.callback,
    if (onPointerOut != null) "pointerout": onPointerOut!.callback,
    if (onPointerOver != null) "pointerover": onPointerOver!.callback,
    if (onPointerUp != null) "pointerup": onPointerUp!.callback,
    if (onPopState != null) "popstate": onPopState!.callback,
    if (onProgress != null) "progress": onProgress!.callback,
    if (onRateChange != null) "ratechange": onRateChange!.callback,
    if (onReadyStateChange != null)
      "readystatechange": onReadyStateChange!.callback,
    if (onRedo != null) "redo": onRedo!.callback,
    if (onRejectionHandled != null)
      "rejectionhandled": onRejectionHandled!.callback,
    if (onReset != null) "reset": onReset!.callback,
    if (onResize != null) "resize": onResize!.callback,
    if (onScroll != null) "scroll": onScroll!.callback,
    if (onScrollEnd != null) "scrollend": onScrollEnd!.callback,
    if (onSecurityPolicyViolation != null)
      "securitypolicyviolation": onSecurityPolicyViolation!.callback,
    if (onSeeked != null) "seeked": onSeeked!.callback,
    if (onSeeking != null) "seeking": onSeeking!.callback,
    if (onSelect != null) "select": onSelect!.callback,
    if (onShow != null) "show": onShow!.callback,
    if (onSlotChange != null) "slotchange": onSlotChange!.callback,
    if (onStalled != null) "stalled": onStalled!.callback,
    if (onStorage != null) "storage": onStorage!.callback,
    if (onSubmit != null) "submit": onSubmit!.callback,
    if (onSuspend != null) "suspend": onSuspend!.callback,
    if (onTimeUpdate != null) "timeupdate": onTimeUpdate!.callback,
    if (onToggle != null) "toggle": onToggle!.callback,
    if (onUndo != null) "undo": onUndo!.callback,
    if (onUnhandledRejection != null)
      "unhandledrejection": onUnhandledRejection!.callback,
    if (onUnload != null) "unload": onUnload!.callback,
    if (onVolumeChange != null) "volumechange": onVolumeChange!.callback,
    if (onWaiting != null) "waiting": onWaiting!.callback,
    if (onWheel != null) "wheel": onWheel!.callback,
  };

  String toHTML() => render(toMap());

  static String render(Map<String, Object?> values) =>
      _htmlRenderAttributes(values);

  String toJson() => jsonEncode(toMap());

  Attributes copyWith({
    Map<String, Object?>? raw,
    Map<String, HtmlDataValue>? dataAttributes,
    Map<String, HtmlAriaValue>? ariaAttributes,
    HtmlAbbr? abbr,
    HtmlAccept? accept,
    HtmlAcceptCharset? acceptCharset,
    HtmlAccessKey? accessKey,
    HtmlAction? action,
    HtmlAlign? align,
    HtmlAlink? alink,
    HtmlAllow? allow,
    HtmlAllowFullscreen? allowFullscreen,
    HtmlAllowPaymentRequest? allowPaymentRequest,
    HtmlAlpha? alpha,
    HtmlAlt? alt,
    HtmlArchive? archive,
    HtmlAriaActiveDescendant? ariaActiveDescendant,
    HtmlAriaAtomic? ariaAtomic,
    HtmlAriaAutoComplete? ariaAutoComplete,
    HtmlAriaBrailleLabel? ariaBrailleLabel,
    HtmlAriaBrailleRoleDescription? ariaBrailleRoleDescription,
    HtmlAriaBusy? ariaBusy,
    HtmlAriaChecked? ariaChecked,
    HtmlAriaColCount? ariaColCount,
    HtmlAriaColIndex? ariaColIndex,
    HtmlAriaColIndexText? ariaColIndexText,
    HtmlAriaColSpan? ariaColSpan,
    HtmlAriaControls? ariaControls,
    HtmlAriaCurrent? ariaCurrent,
    HtmlAriaDescribedBy? ariaDescribedBy,
    HtmlAriaDescription? ariaDescription,
    HtmlAriaDetails? ariaDetails,
    HtmlAriaDisabled? ariaDisabled,
    HtmlAriaDropeffect? ariaDropeffect,
    HtmlAriaErrorMessage? ariaErrorMessage,
    HtmlAriaExpanded? ariaExpanded,
    HtmlAriaFlowTo? ariaFlowTo,
    HtmlAriaGrabbed? ariaGrabbed,
    HtmlAriaHasPopup? ariaHasPopup,
    HtmlAriaHidden? ariaHidden,
    HtmlAriaInvalid? ariaInvalid,
    HtmlAriaKeyShortcuts? ariaKeyShortcuts,
    HtmlAriaLabel? ariaLabel,
    HtmlAriaLabelledBy? ariaLabelledBy,
    HtmlAriaLevel? ariaLevel,
    HtmlAriaLive? ariaLive,
    HtmlAriaModal? ariaModal,
    HtmlAriaMultiLine? ariaMultiLine,
    HtmlAriaMultiSelectable? ariaMultiSelectable,
    HtmlAriaOrientation? ariaOrientation,
    HtmlAriaOwns? ariaOwns,
    HtmlAriaPlaceholder? ariaPlaceholder,
    HtmlAriaPosInSet? ariaPosInSet,
    HtmlAriaPressed? ariaPressed,
    HtmlAriaReadOnly? ariaReadOnly,
    HtmlAriaRelevant? ariaRelevant,
    HtmlAriaRequired? ariaRequired,
    HtmlAriaRoleDescription? ariaRoleDescription,
    HtmlAriaRowCount? ariaRowCount,
    HtmlAriaRowIndex? ariaRowIndex,
    HtmlAriaRowIndexText? ariaRowIndexText,
    HtmlAriaRowSpan? ariaRowSpan,
    HtmlAriaSelected? ariaSelected,
    HtmlAriaSetSize? ariaSetSize,
    HtmlAriaSort? ariaSort,
    HtmlAriaValueMax? ariaValueMax,
    HtmlAriaValueMin? ariaValueMin,
    HtmlAriaValueNow? ariaValueNow,
    HtmlAriaValueText? ariaValueText,
    HtmlAs? asValue,
    HtmlAsync? async,
    HtmlAutoCapitalize? autoCapitalize,
    HtmlAutoComplete? autoComplete,
    HtmlAutoCorrect? autoCorrect,
    HtmlAutoFocus? autoFocus,
    HtmlAutoPlay? autoPlay,
    HtmlAxis? axis,
    HtmlBackground? background,
    HtmlBgColor? bgColor,
    HtmlBlocking? blocking,
    HtmlBorder? border,
    HtmlBottomMargin? bottomMargin,
    HtmlCapture? capture,
    HtmlCharSet? charSet,
    HtmlChecked? checked,
    HtmlCite? cite,
    HtmlClass? className,
    HtmlClassId? classId,
    HtmlClear? clear,
    HtmlClosedBy? closedBy,
    HtmlCodebase? codebase,
    HtmlCodetype? codetype,
    HtmlColor? color,
    HtmlColorSpace? colorSpace,
    HtmlCols? cols,
    HtmlColSpan? colSpan,
    HtmlCommand? command,
    HtmlCommandFor? commandFor,
    HtmlCompact? compact,
    HtmlContent? content,
    HtmlContentEditable? contentEditable,
    HtmlContextMenu? contextMenu,
    HtmlControls? controls,
    HtmlControlsList? controlsList,
    HtmlCoords? coords,
    HtmlCrossOrigin? crossOrigin,
    HtmlCsp? csp,
    HtmlCustomElementRegistry? customElementRegistry,
    HtmlData? data,
    HtmlDateTime? dateTime,
    HtmlDeclare? declare,
    HtmlDecoding? decoding,
    HtmlDefault? defaultValue,
    HtmlDefer? defer,
    HtmlDir? dir,
    HtmlDirName? dirName,
    HtmlDisabled? disabled,
    HtmlDisablePictureInPicture? disablePictureInPicture,
    HtmlDisableRemotePlayback? disableRemotePlayback,
    HtmlDownload? download,
    HtmlDraggable? draggable,
    HtmlDropZone? dropZone,
    HtmlEncType? encType,
    HtmlEnterKeyHint? enterKeyHint,
    HtmlExportParts? exportParts,
    HtmlFetchPriority? fetchPriority,
    HtmlFor? htmlFor,
    HtmlForm? form,
    HtmlFormAction? formAction,
    HtmlFormEncType? formEncType,
    HtmlFormMethod? formMethod,
    HtmlFormNoValidate? formNoValidate,
    HtmlFormTarget? formTarget,
    HtmlHeaders? headers,
    HtmlHeadingOffset? headingOffset,
    HtmlHeadingReset? headingReset,
    HtmlHeight? height,
    HtmlHidden? hidden,
    HtmlHigh? high,
    HtmlHref? href,
    HtmlHrefLang? hrefLang,
    HtmlHttpEquiv? httpEquiv,
    HtmlId? id,
    HtmlImageSizes? imageSizes,
    HtmlImageSrcset? imageSrcset,
    HtmlImportance? importance,
    HtmlInert? inert,
    HtmlInputMode? inputMode,
    HtmlIntegrity? integrity,
    HtmlIntrinsicSize? intrinsicSize,
    HtmlIs? isValue,
    HtmlIsMap? isMap,
    HtmlItemId? itemId,
    HtmlItemProp? itemProp,
    HtmlItemRef? itemRef,
    HtmlItemScope? itemScope,
    HtmlItemType? itemType,
    HtmlKind? kind,
    HtmlLabel? label,
    HtmlLang? lang,
    HtmlLeftMargin? leftMargin,
    HtmlLink? link,
    HtmlList? list,
    HtmlLoading? loading,
    HtmlLoop? loop,
    HtmlLow? low,
    HtmlManifest? manifest,
    HtmlMax? max,
    HtmlMaxLength? maxLength,
    HtmlMedia? media,
    HtmlMediaGroup? mediaGroup,
    HtmlMethod? method,
    HtmlMin? min,
    HtmlMinLength? minLength,
    HtmlMozOpaque? mozOpaque,
    HtmlMultiple? multiple,
    HtmlMuted? muted,
    HtmlName? name,
    HtmlNoModule? noModule,
    HtmlNonce? nonce,
    HtmlNoShade? noShade,
    HtmlNoValidate? noValidate,
    HtmlNoWrap? noWrap,
    HtmlOnAbort? onAbort,
    HtmlOnAfterPrint? onAfterPrint,
    HtmlOnAuxClick? onAuxClick,
    HtmlOnBeforeInput? onBeforeInput,
    HtmlOnBeforeMatch? onBeforeMatch,
    HtmlOnBeforePrint? onBeforePrint,
    HtmlOnBeforeToggle? onBeforeToggle,
    HtmlOnBeforeUnload? onBeforeUnload,
    HtmlOnBlur? onBlur,
    HtmlOnCancel? onCancel,
    HtmlOnCanPlay? onCanPlay,
    HtmlOnCanPlayThrough? onCanPlayThrough,
    HtmlOnChange? onChange,
    HtmlOnClick? onClick,
    HtmlOnClose? onClose,
    HtmlOnCommand? onCommand,
    HtmlOnContextLost? onContextLost,
    HtmlOnContextMenu? onContextMenu,
    HtmlOnContextRestored? onContextRestored,
    HtmlOnCopy? onCopy,
    HtmlOnCueChange? onCueChange,
    HtmlOnCut? onCut,
    HtmlOnDblClick? onDblClick,
    HtmlOnDrag? onDrag,
    HtmlOnDragEnd? onDragEnd,
    HtmlOnDragEnter? onDragEnter,
    HtmlOnDragLeave? onDragLeave,
    HtmlOnDragOver? onDragOver,
    HtmlOnDragStart? onDragStart,
    HtmlOnDrop? onDrop,
    HtmlOnDurationChange? onDurationChange,
    HtmlOnEmptied? onEmptied,
    HtmlOnEnded? onEnded,
    HtmlOnError? onError,
    HtmlOnFocus? onFocus,
    HtmlOnFormChange? onFormChange,
    HtmlOnFormData? onFormData,
    HtmlOnFormInput? onFormInput,
    HtmlOnHashChange? onHashChange,
    HtmlOnInput? onInput,
    HtmlOnInvalid? onInvalid,
    HtmlOnKeyDown? onKeyDown,
    HtmlOnKeyPress? onKeyPress,
    HtmlOnKeyUp? onKeyUp,
    HtmlOnLanguageChange? onLanguageChange,
    HtmlOnLoad? onLoad,
    HtmlOnLoadedData? onLoadedData,
    HtmlOnLoadedMetadata? onLoadedMetadata,
    HtmlOnLoadStart? onLoadStart,
    HtmlOnMessage? onMessage,
    HtmlOnMessageError? onMessageError,
    HtmlOnMouseDown? onMouseDown,
    HtmlOnMouseEnter? onMouseEnter,
    HtmlOnMouseLeave? onMouseLeave,
    HtmlOnMouseMove? onMouseMove,
    HtmlOnMouseOut? onMouseOut,
    HtmlOnMouseOver? onMouseOver,
    HtmlOnMouseUp? onMouseUp,
    HtmlOnMouseWheel? onMouseWheel,
    HtmlOnOffline? onOffline,
    HtmlOnOnline? onOnline,
    HtmlOnPageHide? onPageHide,
    HtmlOnPageReveal? onPageReveal,
    HtmlOnPageShow? onPageShow,
    HtmlOnPageSwap? onPageSwap,
    HtmlOnPaste? onPaste,
    HtmlOnPause? onPause,
    HtmlOnPlay? onPlay,
    HtmlOnPlaying? onPlaying,
    HtmlOnPointerCancel? onPointerCancel,
    HtmlOnPointerDown? onPointerDown,
    HtmlOnPointerEnter? onPointerEnter,
    HtmlOnPointerLeave? onPointerLeave,
    HtmlOnPointerLockChange? onPointerLockChange,
    HtmlOnPointerLockError? onPointerLockError,
    HtmlOnPointerMove? onPointerMove,
    HtmlOnPointerOut? onPointerOut,
    HtmlOnPointerOver? onPointerOver,
    HtmlOnPointerUp? onPointerUp,
    HtmlOnPopState? onPopState,
    HtmlOnProgress? onProgress,
    HtmlOnRateChange? onRateChange,
    HtmlOnReadyStateChange? onReadyStateChange,
    HtmlOnRedo? onRedo,
    HtmlOnRejectionHandled? onRejectionHandled,
    HtmlOnReset? onReset,
    HtmlOnResize? onResize,
    HtmlOnScroll? onScroll,
    HtmlOnScrollEnd? onScrollEnd,
    HtmlOnSecurityPolicyViolation? onSecurityPolicyViolation,
    HtmlOnSeeked? onSeeked,
    HtmlOnSeeking? onSeeking,
    HtmlOnSelect? onSelect,
    HtmlOnShow? onShow,
    HtmlOnSlotChange? onSlotChange,
    HtmlOnStalled? onStalled,
    HtmlOnStorage? onStorage,
    HtmlOnSubmit? onSubmit,
    HtmlOnSuspend? onSuspend,
    HtmlOnTimeUpdate? onTimeUpdate,
    HtmlOnToggle? onToggle,
    HtmlOnUndo? onUndo,
    HtmlOnUnhandledRejection? onUnhandledRejection,
    HtmlOnUnload? onUnload,
    HtmlOnVolumeChange? onVolumeChange,
    HtmlOnWaiting? onWaiting,
    HtmlOnWheel? onWheel,
    HtmlOpen? open,
    HtmlOptimum? optimum,
    HtmlPart? part,
    HtmlPattern? pattern,
    HtmlPing? ping,
    HtmlPlaceholder? placeholder,
    HtmlPlaysInline? playsInline,
    HtmlPopover? popover,
    HtmlPopoverTarget? popoverTarget,
    HtmlPopoverTargetAction? popoverTargetAction,
    HtmlPoster? poster,
    HtmlPreload? preload,
    HtmlProfile? profile,
    HtmlReadOnly? readOnly,
    HtmlReferrerPolicy? referrerPolicy,
    HtmlRel? rel,
    HtmlRequired? required,
    HtmlReversed? reversed,
    HtmlRightMargin? rightMargin,
    HtmlRole? role,
    HtmlRows? rows,
    HtmlRowSpan? rowSpan,
    HtmlSandbox? sandbox,
    HtmlScheme? scheme,
    HtmlScope? scope,
    HtmlScoped? scoped,
    HtmlSeamless? seamless,
    HtmlSelected? selected,
    HtmlShadowRootClonable? shadowRootClonable,
    HtmlShadowRootCustomElementRegistry? shadowRootCustomElementRegistry,
    HtmlShadowRootDelegatesFocus? shadowRootDelegatesFocus,
    HtmlShadowRootMode? shadowRootMode,
    HtmlShadowRootSerializable? shadowRootSerializable,
    HtmlShadowRootSlotAssignment? shadowRootSlotAssignment,
    HtmlShape? shape,
    HtmlSize? size,
    HtmlSizes? sizes,
    HtmlSlot? slot,
    HtmlSorted? sorted,
    HtmlSpan? span,
    HtmlSpellcheck? spellcheck,
    HtmlSrc? src,
    HtmlSrcDoc? srcDoc,
    HtmlSrcLang? srcLang,
    HtmlSrcSet? srcSet,
    HtmlStandby? standby,
    HtmlStart? start,
    HtmlStep? step,
    HtmlStyle? style,
    HtmlSwitch? switchValue,
    HtmlTabIndex? tabIndex,
    HtmlTarget? target,
    HtmlText? text,
    HtmlTitle? title,
    HtmlTopMargin? topMargin,
    HtmlTranslate? translate,
    HtmlType? type,
    HtmlTypeMustMatch? typeMustMatch,
    HtmlUseMap? useMap,
    HtmlValue? value,
    HtmlValueType? valueType,
    HtmlVersion? version,
    HtmlVirtualKeyboardPolicy? virtualKeyboardPolicy,
    HtmlVlink? vlink,
    HtmlWidth? width,
    HtmlWrap? wrap,
    HtmlWritingSuggestions? writingSuggestions,
    HtmlXmlns? xmlns,
  }) => Attributes(
    raw: raw ?? this.raw,
    dataAttributes: dataAttributes ?? this.dataAttributes,
    ariaAttributes: ariaAttributes ?? this.ariaAttributes,
    abbr: abbr ?? this.abbr,
    accept: accept ?? this.accept,
    acceptCharset: acceptCharset ?? this.acceptCharset,
    accessKey: accessKey ?? this.accessKey,
    action: action ?? this.action,
    align: align ?? this.align,
    alink: alink ?? this.alink,
    allow: allow ?? this.allow,
    allowFullscreen: allowFullscreen ?? this.allowFullscreen,
    allowPaymentRequest: allowPaymentRequest ?? this.allowPaymentRequest,
    alpha: alpha ?? this.alpha,
    alt: alt ?? this.alt,
    archive: archive ?? this.archive,
    ariaActiveDescendant: ariaActiveDescendant ?? this.ariaActiveDescendant,
    ariaAtomic: ariaAtomic ?? this.ariaAtomic,
    ariaAutoComplete: ariaAutoComplete ?? this.ariaAutoComplete,
    ariaBrailleLabel: ariaBrailleLabel ?? this.ariaBrailleLabel,
    ariaBrailleRoleDescription:
        ariaBrailleRoleDescription ?? this.ariaBrailleRoleDescription,
    ariaBusy: ariaBusy ?? this.ariaBusy,
    ariaChecked: ariaChecked ?? this.ariaChecked,
    ariaColCount: ariaColCount ?? this.ariaColCount,
    ariaColIndex: ariaColIndex ?? this.ariaColIndex,
    ariaColIndexText: ariaColIndexText ?? this.ariaColIndexText,
    ariaColSpan: ariaColSpan ?? this.ariaColSpan,
    ariaControls: ariaControls ?? this.ariaControls,
    ariaCurrent: ariaCurrent ?? this.ariaCurrent,
    ariaDescribedBy: ariaDescribedBy ?? this.ariaDescribedBy,
    ariaDescription: ariaDescription ?? this.ariaDescription,
    ariaDetails: ariaDetails ?? this.ariaDetails,
    ariaDisabled: ariaDisabled ?? this.ariaDisabled,
    ariaDropeffect: ariaDropeffect ?? this.ariaDropeffect,
    ariaErrorMessage: ariaErrorMessage ?? this.ariaErrorMessage,
    ariaExpanded: ariaExpanded ?? this.ariaExpanded,
    ariaFlowTo: ariaFlowTo ?? this.ariaFlowTo,
    ariaGrabbed: ariaGrabbed ?? this.ariaGrabbed,
    ariaHasPopup: ariaHasPopup ?? this.ariaHasPopup,
    ariaHidden: ariaHidden ?? this.ariaHidden,
    ariaInvalid: ariaInvalid ?? this.ariaInvalid,
    ariaKeyShortcuts: ariaKeyShortcuts ?? this.ariaKeyShortcuts,
    ariaLabel: ariaLabel ?? this.ariaLabel,
    ariaLabelledBy: ariaLabelledBy ?? this.ariaLabelledBy,
    ariaLevel: ariaLevel ?? this.ariaLevel,
    ariaLive: ariaLive ?? this.ariaLive,
    ariaModal: ariaModal ?? this.ariaModal,
    ariaMultiLine: ariaMultiLine ?? this.ariaMultiLine,
    ariaMultiSelectable: ariaMultiSelectable ?? this.ariaMultiSelectable,
    ariaOrientation: ariaOrientation ?? this.ariaOrientation,
    ariaOwns: ariaOwns ?? this.ariaOwns,
    ariaPlaceholder: ariaPlaceholder ?? this.ariaPlaceholder,
    ariaPosInSet: ariaPosInSet ?? this.ariaPosInSet,
    ariaPressed: ariaPressed ?? this.ariaPressed,
    ariaReadOnly: ariaReadOnly ?? this.ariaReadOnly,
    ariaRelevant: ariaRelevant ?? this.ariaRelevant,
    ariaRequired: ariaRequired ?? this.ariaRequired,
    ariaRoleDescription: ariaRoleDescription ?? this.ariaRoleDescription,
    ariaRowCount: ariaRowCount ?? this.ariaRowCount,
    ariaRowIndex: ariaRowIndex ?? this.ariaRowIndex,
    ariaRowIndexText: ariaRowIndexText ?? this.ariaRowIndexText,
    ariaRowSpan: ariaRowSpan ?? this.ariaRowSpan,
    ariaSelected: ariaSelected ?? this.ariaSelected,
    ariaSetSize: ariaSetSize ?? this.ariaSetSize,
    ariaSort: ariaSort ?? this.ariaSort,
    ariaValueMax: ariaValueMax ?? this.ariaValueMax,
    ariaValueMin: ariaValueMin ?? this.ariaValueMin,
    ariaValueNow: ariaValueNow ?? this.ariaValueNow,
    ariaValueText: ariaValueText ?? this.ariaValueText,
    asValue: asValue ?? this.asValue,
    async: async ?? this.async,
    autoCapitalize: autoCapitalize ?? this.autoCapitalize,
    autoComplete: autoComplete ?? this.autoComplete,
    autoCorrect: autoCorrect ?? this.autoCorrect,
    autoFocus: autoFocus ?? this.autoFocus,
    autoPlay: autoPlay ?? this.autoPlay,
    axis: axis ?? this.axis,
    background: background ?? this.background,
    bgColor: bgColor ?? this.bgColor,
    blocking: blocking ?? this.blocking,
    border: border ?? this.border,
    bottomMargin: bottomMargin ?? this.bottomMargin,
    capture: capture ?? this.capture,
    charSet: charSet ?? this.charSet,
    checked: checked ?? this.checked,
    cite: cite ?? this.cite,
    className: className ?? this.className,
    classId: classId ?? this.classId,
    clear: clear ?? this.clear,
    closedBy: closedBy ?? this.closedBy,
    codebase: codebase ?? this.codebase,
    codetype: codetype ?? this.codetype,
    color: color ?? this.color,
    colorSpace: colorSpace ?? this.colorSpace,
    cols: cols ?? this.cols,
    colSpan: colSpan ?? this.colSpan,
    command: command ?? this.command,
    commandFor: commandFor ?? this.commandFor,
    compact: compact ?? this.compact,
    content: content ?? this.content,
    contentEditable: contentEditable ?? this.contentEditable,
    contextMenu: contextMenu ?? this.contextMenu,
    controls: controls ?? this.controls,
    controlsList: controlsList ?? this.controlsList,
    coords: coords ?? this.coords,
    crossOrigin: crossOrigin ?? this.crossOrigin,
    csp: csp ?? this.csp,
    customElementRegistry: customElementRegistry ?? this.customElementRegistry,
    data: data ?? this.data,
    dateTime: dateTime ?? this.dateTime,
    declare: declare ?? this.declare,
    decoding: decoding ?? this.decoding,
    defaultValue: defaultValue ?? this.defaultValue,
    defer: defer ?? this.defer,
    dir: dir ?? this.dir,
    dirName: dirName ?? this.dirName,
    disabled: disabled ?? this.disabled,
    disablePictureInPicture:
        disablePictureInPicture ?? this.disablePictureInPicture,
    disableRemotePlayback: disableRemotePlayback ?? this.disableRemotePlayback,
    download: download ?? this.download,
    draggable: draggable ?? this.draggable,
    dropZone: dropZone ?? this.dropZone,
    encType: encType ?? this.encType,
    enterKeyHint: enterKeyHint ?? this.enterKeyHint,
    exportParts: exportParts ?? this.exportParts,
    fetchPriority: fetchPriority ?? this.fetchPriority,
    htmlFor: htmlFor ?? this.htmlFor,
    form: form ?? this.form,
    formAction: formAction ?? this.formAction,
    formEncType: formEncType ?? this.formEncType,
    formMethod: formMethod ?? this.formMethod,
    formNoValidate: formNoValidate ?? this.formNoValidate,
    formTarget: formTarget ?? this.formTarget,
    headers: headers ?? this.headers,
    headingOffset: headingOffset ?? this.headingOffset,
    headingReset: headingReset ?? this.headingReset,
    height: height ?? this.height,
    hidden: hidden ?? this.hidden,
    high: high ?? this.high,
    href: href ?? this.href,
    hrefLang: hrefLang ?? this.hrefLang,
    httpEquiv: httpEquiv ?? this.httpEquiv,
    id: id ?? this.id,
    imageSizes: imageSizes ?? this.imageSizes,
    imageSrcset: imageSrcset ?? this.imageSrcset,
    importance: importance ?? this.importance,
    inert: inert ?? this.inert,
    inputMode: inputMode ?? this.inputMode,
    integrity: integrity ?? this.integrity,
    intrinsicSize: intrinsicSize ?? this.intrinsicSize,
    isValue: isValue ?? this.isValue,
    isMap: isMap ?? this.isMap,
    itemId: itemId ?? this.itemId,
    itemProp: itemProp ?? this.itemProp,
    itemRef: itemRef ?? this.itemRef,
    itemScope: itemScope ?? this.itemScope,
    itemType: itemType ?? this.itemType,
    kind: kind ?? this.kind,
    label: label ?? this.label,
    lang: lang ?? this.lang,
    leftMargin: leftMargin ?? this.leftMargin,
    link: link ?? this.link,
    list: list ?? this.list,
    loading: loading ?? this.loading,
    loop: loop ?? this.loop,
    low: low ?? this.low,
    manifest: manifest ?? this.manifest,
    max: max ?? this.max,
    maxLength: maxLength ?? this.maxLength,
    media: media ?? this.media,
    mediaGroup: mediaGroup ?? this.mediaGroup,
    method: method ?? this.method,
    min: min ?? this.min,
    minLength: minLength ?? this.minLength,
    mozOpaque: mozOpaque ?? this.mozOpaque,
    multiple: multiple ?? this.multiple,
    muted: muted ?? this.muted,
    name: name ?? this.name,
    noModule: noModule ?? this.noModule,
    nonce: nonce ?? this.nonce,
    noShade: noShade ?? this.noShade,
    noValidate: noValidate ?? this.noValidate,
    noWrap: noWrap ?? this.noWrap,
    onAbort: onAbort ?? this.onAbort,
    onAfterPrint: onAfterPrint ?? this.onAfterPrint,
    onAuxClick: onAuxClick ?? this.onAuxClick,
    onBeforeInput: onBeforeInput ?? this.onBeforeInput,
    onBeforeMatch: onBeforeMatch ?? this.onBeforeMatch,
    onBeforePrint: onBeforePrint ?? this.onBeforePrint,
    onBeforeToggle: onBeforeToggle ?? this.onBeforeToggle,
    onBeforeUnload: onBeforeUnload ?? this.onBeforeUnload,
    onBlur: onBlur ?? this.onBlur,
    onCancel: onCancel ?? this.onCancel,
    onCanPlay: onCanPlay ?? this.onCanPlay,
    onCanPlayThrough: onCanPlayThrough ?? this.onCanPlayThrough,
    onChange: onChange ?? this.onChange,
    onClick: onClick ?? this.onClick,
    onClose: onClose ?? this.onClose,
    onCommand: onCommand ?? this.onCommand,
    onContextLost: onContextLost ?? this.onContextLost,
    onContextMenu: onContextMenu ?? this.onContextMenu,
    onContextRestored: onContextRestored ?? this.onContextRestored,
    onCopy: onCopy ?? this.onCopy,
    onCueChange: onCueChange ?? this.onCueChange,
    onCut: onCut ?? this.onCut,
    onDblClick: onDblClick ?? this.onDblClick,
    onDrag: onDrag ?? this.onDrag,
    onDragEnd: onDragEnd ?? this.onDragEnd,
    onDragEnter: onDragEnter ?? this.onDragEnter,
    onDragLeave: onDragLeave ?? this.onDragLeave,
    onDragOver: onDragOver ?? this.onDragOver,
    onDragStart: onDragStart ?? this.onDragStart,
    onDrop: onDrop ?? this.onDrop,
    onDurationChange: onDurationChange ?? this.onDurationChange,
    onEmptied: onEmptied ?? this.onEmptied,
    onEnded: onEnded ?? this.onEnded,
    onError: onError ?? this.onError,
    onFocus: onFocus ?? this.onFocus,
    onFormChange: onFormChange ?? this.onFormChange,
    onFormData: onFormData ?? this.onFormData,
    onFormInput: onFormInput ?? this.onFormInput,
    onHashChange: onHashChange ?? this.onHashChange,
    onInput: onInput ?? this.onInput,
    onInvalid: onInvalid ?? this.onInvalid,
    onKeyDown: onKeyDown ?? this.onKeyDown,
    onKeyPress: onKeyPress ?? this.onKeyPress,
    onKeyUp: onKeyUp ?? this.onKeyUp,
    onLanguageChange: onLanguageChange ?? this.onLanguageChange,
    onLoad: onLoad ?? this.onLoad,
    onLoadedData: onLoadedData ?? this.onLoadedData,
    onLoadedMetadata: onLoadedMetadata ?? this.onLoadedMetadata,
    onLoadStart: onLoadStart ?? this.onLoadStart,
    onMessage: onMessage ?? this.onMessage,
    onMessageError: onMessageError ?? this.onMessageError,
    onMouseDown: onMouseDown ?? this.onMouseDown,
    onMouseEnter: onMouseEnter ?? this.onMouseEnter,
    onMouseLeave: onMouseLeave ?? this.onMouseLeave,
    onMouseMove: onMouseMove ?? this.onMouseMove,
    onMouseOut: onMouseOut ?? this.onMouseOut,
    onMouseOver: onMouseOver ?? this.onMouseOver,
    onMouseUp: onMouseUp ?? this.onMouseUp,
    onMouseWheel: onMouseWheel ?? this.onMouseWheel,
    onOffline: onOffline ?? this.onOffline,
    onOnline: onOnline ?? this.onOnline,
    onPageHide: onPageHide ?? this.onPageHide,
    onPageReveal: onPageReveal ?? this.onPageReveal,
    onPageShow: onPageShow ?? this.onPageShow,
    onPageSwap: onPageSwap ?? this.onPageSwap,
    onPaste: onPaste ?? this.onPaste,
    onPause: onPause ?? this.onPause,
    onPlay: onPlay ?? this.onPlay,
    onPlaying: onPlaying ?? this.onPlaying,
    onPointerCancel: onPointerCancel ?? this.onPointerCancel,
    onPointerDown: onPointerDown ?? this.onPointerDown,
    onPointerEnter: onPointerEnter ?? this.onPointerEnter,
    onPointerLeave: onPointerLeave ?? this.onPointerLeave,
    onPointerLockChange: onPointerLockChange ?? this.onPointerLockChange,
    onPointerLockError: onPointerLockError ?? this.onPointerLockError,
    onPointerMove: onPointerMove ?? this.onPointerMove,
    onPointerOut: onPointerOut ?? this.onPointerOut,
    onPointerOver: onPointerOver ?? this.onPointerOver,
    onPointerUp: onPointerUp ?? this.onPointerUp,
    onPopState: onPopState ?? this.onPopState,
    onProgress: onProgress ?? this.onProgress,
    onRateChange: onRateChange ?? this.onRateChange,
    onReadyStateChange: onReadyStateChange ?? this.onReadyStateChange,
    onRedo: onRedo ?? this.onRedo,
    onRejectionHandled: onRejectionHandled ?? this.onRejectionHandled,
    onReset: onReset ?? this.onReset,
    onResize: onResize ?? this.onResize,
    onScroll: onScroll ?? this.onScroll,
    onScrollEnd: onScrollEnd ?? this.onScrollEnd,
    onSecurityPolicyViolation:
        onSecurityPolicyViolation ?? this.onSecurityPolicyViolation,
    onSeeked: onSeeked ?? this.onSeeked,
    onSeeking: onSeeking ?? this.onSeeking,
    onSelect: onSelect ?? this.onSelect,
    onShow: onShow ?? this.onShow,
    onSlotChange: onSlotChange ?? this.onSlotChange,
    onStalled: onStalled ?? this.onStalled,
    onStorage: onStorage ?? this.onStorage,
    onSubmit: onSubmit ?? this.onSubmit,
    onSuspend: onSuspend ?? this.onSuspend,
    onTimeUpdate: onTimeUpdate ?? this.onTimeUpdate,
    onToggle: onToggle ?? this.onToggle,
    onUndo: onUndo ?? this.onUndo,
    onUnhandledRejection: onUnhandledRejection ?? this.onUnhandledRejection,
    onUnload: onUnload ?? this.onUnload,
    onVolumeChange: onVolumeChange ?? this.onVolumeChange,
    onWaiting: onWaiting ?? this.onWaiting,
    onWheel: onWheel ?? this.onWheel,
    open: open ?? this.open,
    optimum: optimum ?? this.optimum,
    part: part ?? this.part,
    pattern: pattern ?? this.pattern,
    ping: ping ?? this.ping,
    placeholder: placeholder ?? this.placeholder,
    playsInline: playsInline ?? this.playsInline,
    popover: popover ?? this.popover,
    popoverTarget: popoverTarget ?? this.popoverTarget,
    popoverTargetAction: popoverTargetAction ?? this.popoverTargetAction,
    poster: poster ?? this.poster,
    preload: preload ?? this.preload,
    profile: profile ?? this.profile,
    readOnly: readOnly ?? this.readOnly,
    referrerPolicy: referrerPolicy ?? this.referrerPolicy,
    rel: rel ?? this.rel,
    required: required ?? this.required,
    reversed: reversed ?? this.reversed,
    rightMargin: rightMargin ?? this.rightMargin,
    role: role ?? this.role,
    rows: rows ?? this.rows,
    rowSpan: rowSpan ?? this.rowSpan,
    sandbox: sandbox ?? this.sandbox,
    scheme: scheme ?? this.scheme,
    scope: scope ?? this.scope,
    scoped: scoped ?? this.scoped,
    seamless: seamless ?? this.seamless,
    selected: selected ?? this.selected,
    shadowRootClonable: shadowRootClonable ?? this.shadowRootClonable,
    shadowRootCustomElementRegistry:
        shadowRootCustomElementRegistry ?? this.shadowRootCustomElementRegistry,
    shadowRootDelegatesFocus:
        shadowRootDelegatesFocus ?? this.shadowRootDelegatesFocus,
    shadowRootMode: shadowRootMode ?? this.shadowRootMode,
    shadowRootSerializable:
        shadowRootSerializable ?? this.shadowRootSerializable,
    shadowRootSlotAssignment:
        shadowRootSlotAssignment ?? this.shadowRootSlotAssignment,
    shape: shape ?? this.shape,
    size: size ?? this.size,
    sizes: sizes ?? this.sizes,
    slot: slot ?? this.slot,
    sorted: sorted ?? this.sorted,
    span: span ?? this.span,
    spellcheck: spellcheck ?? this.spellcheck,
    src: src ?? this.src,
    srcDoc: srcDoc ?? this.srcDoc,
    srcLang: srcLang ?? this.srcLang,
    srcSet: srcSet ?? this.srcSet,
    standby: standby ?? this.standby,
    start: start ?? this.start,
    step: step ?? this.step,
    style: style ?? this.style,
    switchValue: switchValue ?? this.switchValue,
    tabIndex: tabIndex ?? this.tabIndex,
    target: target ?? this.target,
    text: text ?? this.text,
    title: title ?? this.title,
    topMargin: topMargin ?? this.topMargin,
    translate: translate ?? this.translate,
    type: type ?? this.type,
    typeMustMatch: typeMustMatch ?? this.typeMustMatch,
    useMap: useMap ?? this.useMap,
    value: value ?? this.value,
    valueType: valueType ?? this.valueType,
    version: version ?? this.version,
    virtualKeyboardPolicy: virtualKeyboardPolicy ?? this.virtualKeyboardPolicy,
    vlink: vlink ?? this.vlink,
    width: width ?? this.width,
    wrap: wrap ?? this.wrap,
    writingSuggestions: writingSuggestions ?? this.writingSuggestions,
    xmlns: xmlns ?? this.xmlns,
  );
}

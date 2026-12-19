part of '../attributes.dart';

/// [🇬🇧] Typed HTML `auto-complete` attribute value.
///
/// [🇹🇷] HTML `auto-complete` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `auto-complete` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(autoComplete: HtmlAutoComplete("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAutoComplete extends HtmlAttributeValue {
  const HtmlAutoComplete(String super.value) : super._();
  static const additionalName = HtmlAutoComplete("additional-name");
  static const addressLevel1 = HtmlAutoComplete("address-level1");
  static const addressLevel2 = HtmlAutoComplete("address-level2");
  static const addressLevel3 = HtmlAutoComplete("address-level3");
  static const addressLevel4 = HtmlAutoComplete("address-level4");
  static const addressLine1 = HtmlAutoComplete("address-line1");
  static const addressLine2 = HtmlAutoComplete("address-line2");
  static const addressLine3 = HtmlAutoComplete("address-line3");
  static const bday = HtmlAutoComplete("bday");
  static const bdayDay = HtmlAutoComplete("bday-day");
  static const bdayMonth = HtmlAutoComplete("bday-month");
  static const bdayYear = HtmlAutoComplete("bday-year");
  static const billing = HtmlAutoComplete("billing");
  static const ccAdditionalName = HtmlAutoComplete("cc-additional-name");
  static const ccCsc = HtmlAutoComplete("cc-csc");
  static const ccExp = HtmlAutoComplete("cc-exp");
  static const ccExpMonth = HtmlAutoComplete("cc-exp-month");
  static const ccExpYear = HtmlAutoComplete("cc-exp-year");
  static const ccFamilyName = HtmlAutoComplete("cc-family-name");
  static const ccGivenName = HtmlAutoComplete("cc-given-name");
  static const ccName = HtmlAutoComplete("cc-name");
  static const ccNumber = HtmlAutoComplete("cc-number");
  static const ccType = HtmlAutoComplete("cc-type");
  static const country = HtmlAutoComplete("country");
  static const countryName = HtmlAutoComplete("country-name");
  static const currentPassword = HtmlAutoComplete("current-password");
  static const email = HtmlAutoComplete("email");
  static const familyName = HtmlAutoComplete("family-name");
  static const fax = HtmlAutoComplete("fax");
  static const givenName = HtmlAutoComplete("given-name");
  static const home = HtmlAutoComplete("home");
  static const honorificPrefix = HtmlAutoComplete("honorific-prefix");
  static const honorificSuffix = HtmlAutoComplete("honorific-suffix");
  static const impp = HtmlAutoComplete("impp");
  static const language = HtmlAutoComplete("language");
  static const mobile = HtmlAutoComplete("mobile");
  static const name = HtmlAutoComplete("name");
  static const newPassword = HtmlAutoComplete("new-password");
  static const nickname = HtmlAutoComplete("nickname");
  static const off = HtmlAutoComplete("off");
  static const on = HtmlAutoComplete("on");
  static const organization = HtmlAutoComplete("organization");
  static const organizationTitle = HtmlAutoComplete("organization-title");
  static const pager = HtmlAutoComplete("pager");
  static const photo = HtmlAutoComplete("photo");
  static const postalCode = HtmlAutoComplete("postal-code");
  static const sex = HtmlAutoComplete("sex");
  static const shipping = HtmlAutoComplete("shipping");
  static const streetAddress = HtmlAutoComplete("street-address");
  static const tel = HtmlAutoComplete("tel");
  static const telAreaCode = HtmlAutoComplete("tel-area-code");
  static const telCountryCode = HtmlAutoComplete("tel-country-code");
  static const telExtension = HtmlAutoComplete("tel-extension");
  static const telLocal = HtmlAutoComplete("tel-local");
  static const telLocalPrefix = HtmlAutoComplete("tel-local-prefix");
  static const telLocalSuffix = HtmlAutoComplete("tel-local-suffix");
  static const telNational = HtmlAutoComplete("tel-national");
  static const transactionAmount = HtmlAutoComplete("transaction-amount");
  static const transactionCurrency = HtmlAutoComplete("transaction-currency");
  static const url = HtmlAutoComplete("url");
  static const username = HtmlAutoComplete("username");
  static const work = HtmlAutoComplete("work");
  factory HtmlAutoComplete.combine(List<HtmlAutoComplete> values) =>
      HtmlAutoComplete(values.map((value) => value.value.toString()).join(" "));
  factory HtmlAutoComplete.tokens(List<String> values) =>
      HtmlAutoComplete(_htmlTokens(values));
  factory HtmlAutoComplete.section(String name) =>
      HtmlAutoComplete("section-${_htmlToken(name)}");
}

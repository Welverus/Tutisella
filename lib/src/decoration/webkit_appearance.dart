part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-appearance` style property.
///
/// [🇹🇷] `webkit-appearance` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-appearance` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitAppearance: WebkitAppearance.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitAppearance extends PageDecorationValue {
  const WebkitAppearance._(super.value) : super._();
  static const none = WebkitAppearance._('none');
  static const button = WebkitAppearance._('button');
  static const buttonBevel = WebkitAppearance._('button-bevel');
  static const capsLockIndicator = WebkitAppearance._('caps-lock-indicator');
  static const caret = WebkitAppearance._('caret');
  static const checkbox = WebkitAppearance._('checkbox');
  static const defaultButton = WebkitAppearance._('default-button');
  static const innerSpinButton = WebkitAppearance._('inner-spin-button');
  static const listbox = WebkitAppearance._('listbox');
  static const listitem = WebkitAppearance._('listitem');
  static const mediaControlsBackground = WebkitAppearance._(
    'media-controls-background',
  );
  static const mediaControlsFullscreenBackground = WebkitAppearance._(
    'media-controls-fullscreen-background',
  );
  static const mediaCurrentTimeDisplay = WebkitAppearance._(
    'media-current-time-display',
  );
  static const mediaEnterFullscreenButton = WebkitAppearance._(
    'media-enter-fullscreen-button',
  );
  static const mediaExitFullscreenButton = WebkitAppearance._(
    'media-exit-fullscreen-button',
  );
  static const mediaFullscreenButton = WebkitAppearance._(
    'media-fullscreen-button',
  );
  static const mediaMuteButton = WebkitAppearance._('media-mute-button');
  static const mediaOverlayPlayButton = WebkitAppearance._(
    'media-overlay-play-button',
  );
  static const mediaPlayButton = WebkitAppearance._('media-play-button');
  static const mediaSeekBackButton = WebkitAppearance._(
    'media-seek-back-button',
  );
  static const mediaSeekForwardButton = WebkitAppearance._(
    'media-seek-forward-button',
  );
  static const mediaSlider = WebkitAppearance._('media-slider');
  static const mediaSliderthumb = WebkitAppearance._('media-sliderthumb');
  static const mediaTimeRemainingDisplay = WebkitAppearance._(
    'media-time-remaining-display',
  );
  static const mediaToggleClosedCaptionsButton = WebkitAppearance._(
    'media-toggle-closed-captions-button',
  );
  static const mediaVolumeSlider = WebkitAppearance._('media-volume-slider');
  static const mediaVolumeSliderContainer = WebkitAppearance._(
    'media-volume-slider-container',
  );
  static const mediaVolumeSliderthumb = WebkitAppearance._(
    'media-volume-sliderthumb',
  );
  static const menulist = WebkitAppearance._('menulist');
  static const menulistButton = WebkitAppearance._('menulist-button');
  static const menulistText = WebkitAppearance._('menulist-text');
  static const menulistTextfield = WebkitAppearance._('menulist-textfield');
  static const meter = WebkitAppearance._('meter');
  static const progressBar = WebkitAppearance._('progress-bar');
  static const progressBarValue = WebkitAppearance._('progress-bar-value');
  static const pushButton = WebkitAppearance._('push-button');
  static const radio = WebkitAppearance._('radio');
  static const scrollbarbuttonDown = WebkitAppearance._('scrollbarbutton-down');
  static const scrollbarbuttonLeft = WebkitAppearance._('scrollbarbutton-left');
  static const scrollbarbuttonRight = WebkitAppearance._(
    'scrollbarbutton-right',
  );
  static const scrollbarbuttonUp = WebkitAppearance._('scrollbarbutton-up');
  static const scrollbargripperHorizontal = WebkitAppearance._(
    'scrollbargripper-horizontal',
  );
  static const scrollbargripperVertical = WebkitAppearance._(
    'scrollbargripper-vertical',
  );
  static const scrollbarthumbHorizontal = WebkitAppearance._(
    'scrollbarthumb-horizontal',
  );
  static const scrollbarthumbVertical = WebkitAppearance._(
    'scrollbarthumb-vertical',
  );
  static const scrollbartrackHorizontal = WebkitAppearance._(
    'scrollbartrack-horizontal',
  );
  static const scrollbartrackVertical = WebkitAppearance._(
    'scrollbartrack-vertical',
  );
  static const searchfield = WebkitAppearance._('searchfield');
  static const searchfieldCancelButton = WebkitAppearance._(
    'searchfield-cancel-button',
  );
  static const searchfieldDecoration = WebkitAppearance._(
    'searchfield-decoration',
  );
  static const searchfieldResultsButton = WebkitAppearance._(
    'searchfield-results-button',
  );
  static const searchfieldResultsDecoration = WebkitAppearance._(
    'searchfield-results-decoration',
  );
  static const sliderHorizontal = WebkitAppearance._('slider-horizontal');
  static const sliderVertical = WebkitAppearance._('slider-vertical');
  static const sliderthumbHorizontal = WebkitAppearance._(
    'sliderthumb-horizontal',
  );
  static const sliderthumbVertical = WebkitAppearance._('sliderthumb-vertical');
  static const squareButton = WebkitAppearance._('square-button');
  static const textarea = WebkitAppearance._('textarea');
  static const textfield = WebkitAppearance._('textfield');
  static const inherit = WebkitAppearance._('inherit');
  static const initial = WebkitAppearance._('initial');
  static const unset = WebkitAppearance._('unset');
  static const revert = WebkitAppearance._('revert');
  static const revertLayer = WebkitAppearance._('revert-layer');
}

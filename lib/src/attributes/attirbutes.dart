part of '../attributes.dart';

class Attirbutes {
  final Map<String, Object?> raw;
  final Map<String, HtmlDataValue> dataAttributes;
  final Map<String, HtmlAriaValue> ariaAttributes;
  final HtmlAbbr? abbr;
  final HtmlAccept? accept;
  final HtmlAcceptCharset? acceptCharset;
  final HtmlAccessKey? accessKey;
  final HtmlAction? action;
  final HtmlAlign? align;
  final HtmlAlink? alink;
  final HtmlAllow? allow;
  final HtmlAllowFullscreen? allowFullscreen;
  final HtmlAllowPaymentRequest? allowPaymentRequest;
  final HtmlAlpha? alpha;
  final HtmlAlt? alt;
  final HtmlArchive? archive;
  final HtmlAriaActiveDescendant? ariaActiveDescendant;
  final HtmlAriaAtomic? ariaAtomic;
  final HtmlAriaAutoComplete? ariaAutoComplete;
  final HtmlAriaBrailleLabel? ariaBrailleLabel;
  final HtmlAriaBrailleRoleDescription? ariaBrailleRoleDescription;
  final HtmlAriaBusy? ariaBusy;
  final HtmlAriaChecked? ariaChecked;
  final HtmlAriaColCount? ariaColCount;
  final HtmlAriaColIndex? ariaColIndex;
  final HtmlAriaColIndexText? ariaColIndexText;
  final HtmlAriaColSpan? ariaColSpan;
  final HtmlAriaControls? ariaControls;
  final HtmlAriaCurrent? ariaCurrent;
  final HtmlAriaDescribedBy? ariaDescribedBy;
  final HtmlAriaDescription? ariaDescription;
  final HtmlAriaDetails? ariaDetails;
  final HtmlAriaDisabled? ariaDisabled;
  final HtmlAriaDropeffect? ariaDropeffect;
  final HtmlAriaErrorMessage? ariaErrorMessage;
  final HtmlAriaExpanded? ariaExpanded;
  final HtmlAriaFlowTo? ariaFlowTo;
  final HtmlAriaGrabbed? ariaGrabbed;
  final HtmlAriaHasPopup? ariaHasPopup;
  final HtmlAriaHidden? ariaHidden;
  final HtmlAriaInvalid? ariaInvalid;
  final HtmlAriaKeyShortcuts? ariaKeyShortcuts;
  final HtmlAriaLabel? ariaLabel;
  final HtmlAriaLabelledBy? ariaLabelledBy;
  final HtmlAriaLevel? ariaLevel;
  final HtmlAriaLive? ariaLive;
  final HtmlAriaModal? ariaModal;
  final HtmlAriaMultiLine? ariaMultiLine;
  final HtmlAriaMultiSelectable? ariaMultiSelectable;
  final HtmlAriaOrientation? ariaOrientation;
  final HtmlAriaOwns? ariaOwns;
  final HtmlAriaPlaceholder? ariaPlaceholder;
  final HtmlAriaPosInSet? ariaPosInSet;
  final HtmlAriaPressed? ariaPressed;
  final HtmlAriaReadOnly? ariaReadOnly;
  final HtmlAriaRelevant? ariaRelevant;
  final HtmlAriaRequired? ariaRequired;
  final HtmlAriaRoleDescription? ariaRoleDescription;
  final HtmlAriaRowCount? ariaRowCount;
  final HtmlAriaRowIndex? ariaRowIndex;
  final HtmlAriaRowIndexText? ariaRowIndexText;
  final HtmlAriaRowSpan? ariaRowSpan;
  final HtmlAriaSelected? ariaSelected;
  final HtmlAriaSetSize? ariaSetSize;
  final HtmlAriaSort? ariaSort;
  final HtmlAriaValueMax? ariaValueMax;
  final HtmlAriaValueMin? ariaValueMin;
  final HtmlAriaValueNow? ariaValueNow;
  final HtmlAriaValueText? ariaValueText;
  final HtmlAs? asValue;
  final HtmlAsync? async;
  final HtmlAutoCapitalize? autoCapitalize;
  final HtmlAutoComplete? autoComplete;
  final HtmlAutoCorrect? autoCorrect;
  final HtmlAutoFocus? autoFocus;
  final HtmlAutoPlay? autoPlay;
  final HtmlAxis? axis;
  final HtmlBackground? background;
  final HtmlBgColor? bgColor;
  final HtmlBlocking? blocking;
  final HtmlBorder? border;
  final HtmlBottomMargin? bottomMargin;
  final HtmlCapture? capture;
  final HtmlCharSet? charSet;
  final HtmlChecked? checked;
  final HtmlCite? cite;
  final HtmlClass? className;
  final HtmlClassId? classId;
  final HtmlClear? clear;
  final HtmlClosedBy? closedBy;
  final HtmlCodebase? codebase;
  final HtmlCodetype? codetype;
  final HtmlColor? color;
  final HtmlColorSpace? colorSpace;
  final HtmlCols? cols;
  final HtmlColSpan? colSpan;
  final HtmlCommand? command;
  final HtmlCommandFor? commandFor;
  final HtmlCompact? compact;
  final HtmlContent? content;
  final HtmlContentEditable? contentEditable;
  final HtmlContextMenu? contextMenu;
  final HtmlControls? controls;
  final HtmlControlsList? controlsList;
  final HtmlCoords? coords;
  final HtmlCrossOrigin? crossOrigin;
  final HtmlCsp? csp;
  final HtmlCustomElementRegistry? customElementRegistry;
  final HtmlData? data;
  final HtmlDateTime? dateTime;
  final HtmlDeclare? declare;
  final HtmlDecoding? decoding;
  final HtmlDefault? defaultValue;
  final HtmlDefer? defer;
  final HtmlDir? dir;
  final HtmlDirName? dirName;
  final HtmlDisabled? disabled;
  final HtmlDisablePictureInPicture? disablePictureInPicture;
  final HtmlDisableRemotePlayback? disableRemotePlayback;
  final HtmlDownload? download;
  final HtmlDraggable? draggable;
  final HtmlDropZone? dropZone;
  final HtmlEncType? encType;
  final HtmlEnterKeyHint? enterKeyHint;
  final HtmlExportParts? exportParts;
  final HtmlFetchPriority? fetchPriority;
  final HtmlFor? htmlFor;
  final HtmlForm? form;
  final HtmlFormAction? formAction;
  final HtmlFormEncType? formEncType;
  final HtmlFormMethod? formMethod;
  final HtmlFormNoValidate? formNoValidate;
  final HtmlFormTarget? formTarget;
  final HtmlHeaders? headers;
  final HtmlHeadingOffset? headingOffset;
  final HtmlHeadingReset? headingReset;
  final HtmlHeight? height;
  final HtmlHidden? hidden;
  final HtmlHigh? high;
  final HtmlHref? href;
  final HtmlHrefLang? hrefLang;
  final HtmlHttpEquiv? httpEquiv;
  final HtmlId? id;
  final HtmlImageSizes? imageSizes;
  final HtmlImageSrcset? imageSrcset;
  final HtmlImportance? importance;
  final HtmlInert? inert;
  final HtmlInputMode? inputMode;
  final HtmlIntegrity? integrity;
  final HtmlIntrinsicSize? intrinsicSize;
  final HtmlIs? isValue;
  final HtmlIsMap? isMap;
  final HtmlItemId? itemId;
  final HtmlItemProp? itemProp;
  final HtmlItemRef? itemRef;
  final HtmlItemScope? itemScope;
  final HtmlItemType? itemType;
  final HtmlKind? kind;
  final HtmlLabel? label;
  final HtmlLang? lang;
  final HtmlLeftMargin? leftMargin;
  final HtmlLink? link;
  final HtmlList? list;
  final HtmlLoading? loading;
  final HtmlLoop? loop;
  final HtmlLow? low;
  final HtmlManifest? manifest;
  final HtmlMax? max;
  final HtmlMaxLength? maxLength;
  final HtmlMedia? media;
  final HtmlMediaGroup? mediaGroup;
  final HtmlMethod? method;
  final HtmlMin? min;
  final HtmlMinLength? minLength;
  final HtmlMozOpaque? mozOpaque;
  final HtmlMultiple? multiple;
  final HtmlMuted? muted;
  final HtmlName? name;
  final HtmlNoModule? noModule;
  final HtmlNonce? nonce;
  final HtmlNoShade? noShade;
  final HtmlNoValidate? noValidate;
  final HtmlNoWrap? noWrap;
  final HtmlOnAbort? onAbort;
  final HtmlOnAfterPrint? onAfterPrint;
  final HtmlOnAuxClick? onAuxClick;
  final HtmlOnBeforeInput? onBeforeInput;
  final HtmlOnBeforeMatch? onBeforeMatch;
  final HtmlOnBeforePrint? onBeforePrint;
  final HtmlOnBeforeToggle? onBeforeToggle;
  final HtmlOnBeforeUnload? onBeforeUnload;
  final HtmlOnBlur? onBlur;
  final HtmlOnCancel? onCancel;
  final HtmlOnCanPlay? onCanPlay;
  final HtmlOnCanPlayThrough? onCanPlayThrough;
  final HtmlOnChange? onChange;
  final HtmlOnClick? onClick;
  final HtmlOnClose? onClose;
  final HtmlOnCommand? onCommand;
  final HtmlOnContextLost? onContextLost;
  final HtmlOnContextMenu? onContextMenu;
  final HtmlOnContextRestored? onContextRestored;
  final HtmlOnCopy? onCopy;
  final HtmlOnCueChange? onCueChange;
  final HtmlOnCut? onCut;
  final HtmlOnDblClick? onDblClick;
  final HtmlOnDrag? onDrag;
  final HtmlOnDragEnd? onDragEnd;
  final HtmlOnDragEnter? onDragEnter;
  final HtmlOnDragLeave? onDragLeave;
  final HtmlOnDragOver? onDragOver;
  final HtmlOnDragStart? onDragStart;
  final HtmlOnDrop? onDrop;
  final HtmlOnDurationChange? onDurationChange;
  final HtmlOnEmptied? onEmptied;
  final HtmlOnEnded? onEnded;
  final HtmlOnError? onError;
  final HtmlOnFocus? onFocus;
  final HtmlOnFormChange? onFormChange;
  final HtmlOnFormData? onFormData;
  final HtmlOnFormInput? onFormInput;
  final HtmlOnHashChange? onHashChange;
  final HtmlOnInput? onInput;
  final HtmlOnInvalid? onInvalid;
  final HtmlOnKeyDown? onKeyDown;
  final HtmlOnKeyPress? onKeyPress;
  final HtmlOnKeyUp? onKeyUp;
  final HtmlOnLanguageChange? onLanguageChange;
  final HtmlOnLoad? onLoad;
  final HtmlOnLoadedData? onLoadedData;
  final HtmlOnLoadedMetadata? onLoadedMetadata;
  final HtmlOnLoadStart? onLoadStart;
  final HtmlOnMessage? onMessage;
  final HtmlOnMessageError? onMessageError;
  final HtmlOnMouseDown? onMouseDown;
  final HtmlOnMouseEnter? onMouseEnter;
  final HtmlOnMouseLeave? onMouseLeave;
  final HtmlOnMouseMove? onMouseMove;
  final HtmlOnMouseOut? onMouseOut;
  final HtmlOnMouseOver? onMouseOver;
  final HtmlOnMouseUp? onMouseUp;
  final HtmlOnMouseWheel? onMouseWheel;
  final HtmlOnOffline? onOffline;
  final HtmlOnOnline? onOnline;
  final HtmlOnPageHide? onPageHide;
  final HtmlOnPageReveal? onPageReveal;
  final HtmlOnPageShow? onPageShow;
  final HtmlOnPageSwap? onPageSwap;
  final HtmlOnPaste? onPaste;
  final HtmlOnPause? onPause;
  final HtmlOnPlay? onPlay;
  final HtmlOnPlaying? onPlaying;
  final HtmlOnPointerCancel? onPointerCancel;
  final HtmlOnPointerDown? onPointerDown;
  final HtmlOnPointerEnter? onPointerEnter;
  final HtmlOnPointerLeave? onPointerLeave;
  final HtmlOnPointerLockChange? onPointerLockChange;
  final HtmlOnPointerLockError? onPointerLockError;
  final HtmlOnPointerMove? onPointerMove;
  final HtmlOnPointerOut? onPointerOut;
  final HtmlOnPointerOver? onPointerOver;
  final HtmlOnPointerUp? onPointerUp;
  final HtmlOnPopState? onPopState;
  final HtmlOnProgress? onProgress;
  final HtmlOnRateChange? onRateChange;
  final HtmlOnReadyStateChange? onReadyStateChange;
  final HtmlOnRedo? onRedo;
  final HtmlOnRejectionHandled? onRejectionHandled;
  final HtmlOnReset? onReset;
  final HtmlOnResize? onResize;
  final HtmlOnScroll? onScroll;
  final HtmlOnScrollEnd? onScrollEnd;
  final HtmlOnSecurityPolicyViolation? onSecurityPolicyViolation;
  final HtmlOnSeeked? onSeeked;
  final HtmlOnSeeking? onSeeking;
  final HtmlOnSelect? onSelect;
  final HtmlOnShow? onShow;
  final HtmlOnSlotChange? onSlotChange;
  final HtmlOnStalled? onStalled;
  final HtmlOnStorage? onStorage;
  final HtmlOnSubmit? onSubmit;
  final HtmlOnSuspend? onSuspend;
  final HtmlOnTimeUpdate? onTimeUpdate;
  final HtmlOnToggle? onToggle;
  final HtmlOnUndo? onUndo;
  final HtmlOnUnhandledRejection? onUnhandledRejection;
  final HtmlOnUnload? onUnload;
  final HtmlOnVolumeChange? onVolumeChange;
  final HtmlOnWaiting? onWaiting;
  final HtmlOnWheel? onWheel;
  final HtmlOpen? open;
  final HtmlOptimum? optimum;
  final HtmlPart? part;
  final HtmlPattern? pattern;
  final HtmlPing? ping;
  final HtmlPlaceholder? placeholder;
  final HtmlPlaysInline? playsInline;
  final HtmlPopover? popover;
  final HtmlPopoverTarget? popoverTarget;
  final HtmlPopoverTargetAction? popoverTargetAction;
  final HtmlPoster? poster;
  final HtmlPreload? preload;
  final HtmlProfile? profile;
  final HtmlReadOnly? readOnly;
  final HtmlReferrerPolicy? referrerPolicy;
  final HtmlRel? rel;
  final HtmlRequired? required;
  final HtmlReversed? reversed;
  final HtmlRightMargin? rightMargin;
  final HtmlRole? role;
  final HtmlRows? rows;
  final HtmlRowSpan? rowSpan;
  final HtmlSandbox? sandbox;
  final HtmlScheme? scheme;
  final HtmlScope? scope;
  final HtmlScoped? scoped;
  final HtmlSeamless? seamless;
  final HtmlSelected? selected;
  final HtmlShadowRootClonable? shadowRootClonable;
  final HtmlShadowRootCustomElementRegistry? shadowRootCustomElementRegistry;
  final HtmlShadowRootDelegatesFocus? shadowRootDelegatesFocus;
  final HtmlShadowRootMode? shadowRootMode;
  final HtmlShadowRootSerializable? shadowRootSerializable;
  final HtmlShadowRootSlotAssignment? shadowRootSlotAssignment;
  final HtmlShape? shape;
  final HtmlSize? size;
  final HtmlSizes? sizes;
  final HtmlSlot? slot;
  final HtmlSorted? sorted;
  final HtmlSpan? span;
  final HtmlSpellcheck? spellcheck;
  final HtmlSrc? src;
  final HtmlSrcDoc? srcDoc;
  final HtmlSrcLang? srcLang;
  final HtmlSrcSet? srcSet;
  final HtmlStandby? standby;
  final HtmlStart? start;
  final HtmlStep? step;
  final HtmlStyle? style;
  final HtmlSwitch? switchValue;
  final HtmlTabIndex? tabIndex;
  final HtmlTarget? target;
  final HtmlText? text;
  final HtmlTitle? title;
  final HtmlTopMargin? topMargin;
  final HtmlTranslate? translate;
  final HtmlType? type;
  final HtmlTypeMustMatch? typeMustMatch;
  final HtmlUseMap? useMap;
  final HtmlValue? value;
  final HtmlValueType? valueType;
  final HtmlVersion? version;
  final HtmlVirtualKeyboardPolicy? virtualKeyboardPolicy;
  final HtmlVlink? vlink;
  final HtmlWidth? width;
  final HtmlWrap? wrap;
  final HtmlWritingSuggestions? writingSuggestions;
  final HtmlXmlns? xmlns;

  const Attirbutes({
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

  Attirbutes copyWith({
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
  }) => Attirbutes(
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

typedef Attributes = Attirbutes;

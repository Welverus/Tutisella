library;

export 'src/utils/build/server_exports.dart'
    if (dart.library.js_interop) 'src/utils/build/empty.dart';
export 'src/utils/build/empty.dart'
    if (dart.library.io) 'src/services/initialize.dart';
export 'src/utils/assets/local_asset.dart'
    if (dart.library.js_interop) 'src/utils/assets/local_asset_web.dart';
export 'src/utils/state/reactive_server.dart'
    if (dart.library.js_interop) 'src/utils/state/reactive_web.dart'
    show setState;
export 'src/utils/network/client_server.dart'
    if (dart.library.js_interop) 'src/utils/network/client_web.dart';
export 'src/utils/storage/tutisella_db_server.dart'
    if (dart.library.js_interop) 'src/utils/storage/tutisella_db_web.dart';
export 'src/utils/network/file_picker_server.dart'
    if (dart.library.js_interop) 'src/utils/network/file_picker_web.dart';
export 'src/utils/navigator/navigator_server.dart'
    if (dart.library.js_interop) 'src/utils/state/reactive_web.dart'
    show Navigator;
export 'src/utils/pickers/pickers_server.dart'
    if (dart.library.js_interop) 'src/utils/state/reactive_web.dart'
    show
        showColorPicker,
        showDatePicker,
        showDateRangePicker,
        showDateTimePicker,
        showTimePicker,
        showDurationPicker,
        showNumberPicker,
        showItemPicker,
        showMultiItemPicker,
        showFilePicker,
        showFilesPicker,
        showImagePicker;
export 'src/utils/session/session_server.dart'
    if (dart.library.js_interop) 'src/utils/session/session_web.dart'
    show Session;
export 'src/utils/icons/icon.dart' show IconData, IconWeight, Icons;
export 'src/utils/animation/animation_server.dart'
    if (dart.library.js_interop) 'src/utils/state/reactive_web.dart'
    show
        animate,
        stopAnimation,
        stopAllAnimations,
        startGame,
        getGame,
        stopGame,
        stopAllGames;
export 'src/clipboard/clipboard_server.dart'
    if (dart.library.js_interop) 'src/clipboard/clipboard_web.dart';
export 'src/utils/lang/lang_server.dart'
    if (dart.library.js_interop) 'src/utils/state/reactive_web.dart'
    show Lang;
export 'src/utils/helpers/print.dart' show PrintLang;
export 'src/utils/pickers/picker_options.dart';
export 'src/utils/pickers/picker_types.dart';
export 'src/decoration.dart';
export 'src/attributes.dart';
export 'src/utils/core/page.dart';
export 'src/utils/state/state.dart';
export 'src/utils/core/block.dart';
export 'src/utils/assets/assets.dart';
export 'src/blocks/layout.dart';
export 'src/utils/assets/import.dart';
export 'src/blocks/text.dart';
export 'src/blocks/media.dart';
export 'src/blocks/button.dart';
export 'src/blocks/input.dart';
export 'src/blocks/form.dart';
export 'src/blocks/table.dart';
export 'src/blocks/navigation.dart';
export 'src/blocks/list_view.dart';
export 'src/utils/core/theme.dart';
export 'src/utils/network/transfer.dart';
export 'src/utils/core/seo.dart';
export 'src/utils/state/toast.dart';
export 'src/utils/state/modal.dart';
export 'src/utils/state/dialog.dart';
export 'src/utils/core/page_info.dart';
export 'src/utils/animation/motion.dart';
export 'src/utils/animation/animated_blocks.dart';
export 'src/utils/animation/animation_types.dart';
export 'src/utils/animation/physics.dart';
export 'src/utils/animation/particles.dart';
export 'src/utils/animation/game_types.dart';
export 'src/utils/animation/game_surface.dart';

// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"


static GDProjectStrings* GDProjectStrings_instance;


void GDProjectStrings_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDProjectStrings_instance = GDProjectStrings_new();
}

void GDProjectStrings_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDProjectStrings", nullptr);
    java_register_method("GDProjectStrings", "<new>", (void*) GDProjectStrings_new);
}

static void GDProjectStrings_initFields(GDProjectStrings* this) {
    this->GAME = "game";
    this->GD_VERSION = "gdVersion";
    this->MAJOR = "major";
    this->MINOR = "minor";
    this->BUILD = "build";
    this->REVISION = "revision";
    this->PROPERTIES = "properties";
    this->NAME = "name";
    this->VERSION = "version";
    this->WINDOW_WIDTH = "windowWidth";
    this->WINDOW_HEIGHT = "windowHeight";
    this->MAX_FPS = "maxFPS";
    this->MIN_FPS = "minFPS";
    this->VERTICAL_SYNC = "verticalSync";
    this->SCALE_MODE = "scaleMode";
    this->ADAPT_GAME_RESOLUTION_AT_RUNTIME = "adaptGameResolutionAtRuntime";
    this->SIZE_ON_STARTUP_MODE = "sizeOnStartupMode";
    this->PROJECT_UUID = "projectUuid";
    this->AUTHOR = "author";
    this->PACKAGE_NAME = "packageName";
    this->ORIENTATION = "orientation";
    this->FOLDER_PROJECT = "folderProject";
    this->LATEST_COMPILATION_DIRECTORY = "latestCompilationDirectory";
    this->PLATFORM_SPECIFIC_ASSETS = "platformSpecificAssets";
    this->LOADING_SCREEN = "loadingScreen";
    this->USE_EXTERNAL_SOURCE_FILES = "useExternalSourceFiles";
    this->USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER = "useDeprecatedZeroAsDefaultZOrder";
    this->EXTENSION_PROPERTIES = "extensionProperties";
    this->AD_MOB_APP_ID = "adMobAppId";
    this->CURRENT_PLATFORM = "currentPlatform";
    this->PLATFORMS = "platforms";
    this->OBJECT_GROUPS = "objectsGroups";
    this->RESOURCES = "resources";
    this->OBJECTS = "objects";
    this->VARIABLES = "variables";
    this->LAYOUTS = "layouts";
    this->EXTERNAL_EVENTS = "externalEvents";
    this->EVENTS_FUNCTIONS_EXTENSIONS = "eventsFunctionsExtensions";
    this->EXTERNAL_LAYOUTS = "externalLayouts";
    this->EXTERNAL_SOURCE_FILES = "externalSourceFiles";
    this->ACTIONS = "actions";
    this->TYPE = "type";
    this->VALUE = "value";
    this->PARAMETERS = "parameters";
    this->PLAY_SOUND = "PlaySound";
    this->PLAY_SOUND_CANAL = "PlaySoundCanal";
    this->DEFAULT = "default";
    this->TAGS = "tags";
    this->EFFECTS = "effects";
    this->BEHAVIORS = "behaviors";
    this->COLOR = "color";
    this->R = "r";
    this->G = "g";
    this->G_V = "v";
    this->B = "b";
    this->TEXT_R = "textR";
    this->TEXT_G = "textG";
    this->TEXT_B = "textB";
    this->COLOR_R = "colorR";
    this->COLOR_G = "colorG";
    this->COLOR_B = "colorB";
    this->COMMENT = "comment";
    this->COMMENT2 = "comment2";
    this->TITLE = "title";
    this->MANGLED_NAME = "mangledName";
    this->GRID = "grid";
    this->GRID_ALPHA = "gridAlpha";
    this->GRID_COLOR = "gridColor";
    this->GRID_HEIGHT = "gridHeight";
    this->GRID_OFFSET_X = "gridOffsetX";
    this->GRID_OFFSET_Y = "gridOffsetY";
    this->GRID_TYPE = "gridType";
    this->GRID_WIDTH = "gridWidth";
    this->SNAP = "snap";
    this->WINDOW_MASK = "windowMask";
    this->ZOOM_FACTOR = "zoomFactor";
    this->STANDARD_SORT_METHOD = "standardSortMethod";
    this->STOP_SOUNDS_ON_STARTUP = "stopSoundsOnStartup";
    this->DISABLE_INPUT_WHEN_NOT_FOCUSED = "disableInputWhenNotFocused";
    this->EDITOR_SETTINGS = "uiSettings";
    this->EVENTS = "events";
    this->INSTANCES = "instances";
    this->LAYERS = "layers";
    this->VISIBILITY = "visibility";
    this->IS_LIGHTING_LAYER = "isLightingLayer";
    this->FOLLOW_BASE_LAYER_CAMERA = "followBaseLayerCamera";
    this->AMBIENT_LIGHT_COLOR_R = "ambientLightColorR";
    this->AMBIENT_LIGHT_COLOR_G = "ambientLightColorG";
    this->AMBIENT_LIGHT_COLOR_B = "ambientLightColorB";
    this->CAMERAS = "cameras";
    this->DEFAULT_SIZE = "defaultSize";
    this->DEFAULT_VIEWPORT = "defaultViewport";
    this->WIDTH = "width";
    this->HEIGHT = "height";
    this->VIEWPORT_LEFT = "viewportLeft";
    this->VIEWPORT_TOP = "viewportTop";
    this->VIEWPORT_RIGHT = "viewportRight";
    this->VIEWPORT_BOTTOM = "viewportBottom";
    this->BEHAVIORS_SHARED_DATA = "behaviorsSharedData";
    this->X = "x";
    this->Y = "y";
    this->ANGLE = "angle";
    this->Z_ORDER = "zOrder";
    this->LAYER = "layer";
    this->CUSTOM_SIZE = "customSize";
    this->PERSISTED_UUID = "persistentUuid";
    this->INITIAL_VARIABLE = "initialVariables";
    this->NUMBER_PROPERTIES = "numberProperties";
    this->STRING_PROPERTIES = "stringProperties";
    this->CHILDREN = "children";
    this->ITERABLE_VARIABLE_NAME = "iterableVariableName";
    this->VALUE_ITERATOR_VARIABLE_NAME = "valueIteratorVariableName";
    this->KEY_ITERATOR_VARIABLE_NAME = "keyIteratorVariableName";
    this->CONDITIIONS = "conditions";
    this->SOURCE = "source";
    this->CREATION_TIME = "creationTime";
    this->REPEAT_EXPRESSION = "repeatExpression";
    this->TARGET = "target";
    this->INCLUDE = "include";
    this->INCLUDE_CONFIG = "includeConfig";
    this->EVENTS_GROUP = "eventsGroup";
    this->INFINITE_LOOP_WARNING = "infiniteLoopWarning";
    this->WHILE_CONDITIONS = "whileConditions";
    this->EFFECT_TYPE = "effectType";
    this->DOUBLE_PARAMETERS = "doubleParameters";
    this->STRING_PARAMETERS = "stringParameters";
    this->BOOLEAN_PARAMETERS = "booleanParameters";
    this->ASSOCIATED_LAYOUT = "associatedLayout";
    this->RESOURCE_FOLDERS = "resourceFolders";
    this->METADATA = "metadata";
    this->ORIGIN = "origin";
    this->IDENTIFIER = "identifier";
    this->USER_ADDED = "userAdded";
    this->FILE = "file";
    this->DISABLE_PRELOAD = "disablePreload";
    this->PRELOAD_AS_MUSIC = "preloadAsMusic";
    this->PRELOAD_AS_SOUND = "preloadAsSound";
    this->ALWAYS_LOADED = "alwaysLoaded";
    this->SMOOTHED = "smoothed";
    this->TEXTURE = "texture";
    this->ANIMATIONS = "animations";
    this->USE_MULTIPLE_DIRECTIONS = "useMultipleDirections";
    this->CONTENT = "content";
    this->TILEMAP_JSON_FILE = "tilemapJsonFile";
    this->TILESET_JSON_FILE = "tilesetJsonFile";
    this->TILEMAP_ATLAS_IMAGE = "tilemapAtlasImage";
    this->DISPLAY_MODE = "displayMode";
    this->LAYER_INDEX = "layerIndex";
    this->LEVEL_INDEX = "levelIndex";
    this->ANIMATION_SPEED_SCALE = "animationSpeedScale";
    this->ANIMATION_FPS = "animationFps";
    this->DIRECTIONS = "directions";
    this->LOOPING = "looping";
    this->TIME_BETWEEN_FRAMES = "timeBetweenFrames";
    this->HAS_CUSTOM_COLLISION_MASK = "hasCustomCollisionMask";
    this->IMAGE = "image";
    this->POINTS = "points";
    this->ORIGIN_POINTS = "originPoint";
    this->CENTER_POINTS = "centerPoint";
    this->CUSTOM_COLLISION_MASK = "customCollisionMask";
    this->SPRITE = "Sprite";
    this->SPRITES = "sprites";
    this->AUTOMATIC = "automatic";
}

void GDProjectStrings_init(GDProjectStrings* this) {
    GDProjectStrings_register();
    GDProjectStrings_staticInit();
    GDProjectStrings_initFields(this);
}

GDProjectStrings* GDProjectStrings_new(void) {
    GDProjectStrings* this = java_object_alloc(sizeof(GDProjectStrings), "GDProjectStrings");
    GDProjectStrings_init(this);
    return this;
}


GDProjectStrings* GDProjectStrings_getInstance(void) {
    GDProjectStrings_staticInit();
        return (GDProjectStrings_staticInit(), GDProjectStrings_instance);
}


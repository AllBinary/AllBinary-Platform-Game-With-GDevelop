// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const GDProjectStrings = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDProjectStrings";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    GAME: ?*String = null,
    GD_VERSION: ?*String = null,
    MAJOR: ?*String = null,
    MINOR: ?*String = null,
    BUILD: ?*String = null,
    REVISION: ?*String = null,
    PROPERTIES: ?*String = null,
    NAME: ?*String = null,
    VERSION: ?*String = null,
    WINDOW_WIDTH: ?*String = null,
    WINDOW_HEIGHT: ?*String = null,
    MAX_FPS: ?*String = null,
    MIN_FPS: ?*String = null,
    VERTICAL_SYNC: ?*String = null,
    SCALE_MODE: ?*String = null,
    ADAPT_GAME_RESOLUTION_AT_RUNTIME: ?*String = null,
    SIZE_ON_STARTUP_MODE: ?*String = null,
    PROJECT_UUID: ?*String = null,
    AUTHOR: ?*String = null,
    PACKAGE_NAME: ?*String = null,
    ORIENTATION: ?*String = null,
    FOLDER_PROJECT: ?*String = null,
    LATEST_COMPILATION_DIRECTORY: ?*String = null,
    PLATFORM_SPECIFIC_ASSETS: ?*String = null,
    LOADING_SCREEN: ?*String = null,
    USE_EXTERNAL_SOURCE_FILES: ?*String = null,
    USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER: ?*String = null,
    EXTENSION_PROPERTIES: ?*String = null,
    AD_MOB_APP_ID: ?*String = null,
    CURRENT_PLATFORM: ?*String = null,
    PLATFORMS: ?*String = null,
    OBJECT_GROUPS: ?*String = null,
    RESOURCES: ?*String = null,
    OBJECTS: ?*String = null,
    VARIABLES: ?*String = null,
    LAYOUTS: ?*String = null,
    EXTERNAL_EVENTS: ?*String = null,
    EVENTS_FUNCTIONS_EXTENSIONS: ?*String = null,
    EXTERNAL_LAYOUTS: ?*String = null,
    EXTERNAL_SOURCE_FILES: ?*String = null,
    ACTIONS: ?*String = null,
    TYPE: ?*String = null,
    VALUE: ?*String = null,
    PARAMETERS: ?*String = null,
    PLAY_SOUND: ?*String = null,
    PLAY_SOUND_CANAL: ?*String = null,
    DEFAULT: ?*String = null,
    TAGS: ?*String = null,
    EFFECTS: ?*String = null,
    BEHAVIORS: ?*String = null,
    COLOR: ?*String = null,
    R: ?*String = null,
    G: ?*String = null,
    G_V: ?*String = null,
    B: ?*String = null,
    TEXT_R: ?*String = null,
    TEXT_G: ?*String = null,
    TEXT_B: ?*String = null,
    COLOR_R: ?*String = null,
    COLOR_G: ?*String = null,
    COLOR_B: ?*String = null,
    COMMENT: ?*String = null,
    COMMENT2: ?*String = null,
    TITLE: ?*String = null,
    MANGLED_NAME: ?*String = null,
    GRID: ?*String = null,
    GRID_ALPHA: ?*String = null,
    GRID_COLOR: ?*String = null,
    GRID_HEIGHT: ?*String = null,
    GRID_OFFSET_X: ?*String = null,
    GRID_OFFSET_Y: ?*String = null,
    GRID_TYPE: ?*String = null,
    GRID_WIDTH: ?*String = null,
    SNAP: ?*String = null,
    WINDOW_MASK: ?*String = null,
    ZOOM_FACTOR: ?*String = null,
    STANDARD_SORT_METHOD: ?*String = null,
    STOP_SOUNDS_ON_STARTUP: ?*String = null,
    DISABLE_INPUT_WHEN_NOT_FOCUSED: ?*String = null,
    EDITOR_SETTINGS: ?*String = null,
    EVENTS: ?*String = null,
    INSTANCES: ?*String = null,
    LAYERS: ?*String = null,
    VISIBILITY: ?*String = null,
    IS_LIGHTING_LAYER: ?*String = null,
    FOLLOW_BASE_LAYER_CAMERA: ?*String = null,
    AMBIENT_LIGHT_COLOR_R: ?*String = null,
    AMBIENT_LIGHT_COLOR_G: ?*String = null,
    AMBIENT_LIGHT_COLOR_B: ?*String = null,
    CAMERAS: ?*String = null,
    DEFAULT_SIZE: ?*String = null,
    DEFAULT_VIEWPORT: ?*String = null,
    WIDTH: ?*String = null,
    HEIGHT: ?*String = null,
    VIEWPORT_LEFT: ?*String = null,
    VIEWPORT_TOP: ?*String = null,
    VIEWPORT_RIGHT: ?*String = null,
    VIEWPORT_BOTTOM: ?*String = null,
    BEHAVIORS_SHARED_DATA: ?*String = null,
    X: ?*String = null,
    Y: ?*String = null,
    ANGLE: ?*String = null,
    Z_ORDER: ?*String = null,
    LAYER: ?*String = null,
    CUSTOM_SIZE: ?*String = null,
    PERSISTED_UUID: ?*String = null,
    INITIAL_VARIABLE: ?*String = null,
    NUMBER_PROPERTIES: ?*String = null,
    STRING_PROPERTIES: ?*String = null,
    CHILDREN: ?*String = null,
    ITERABLE_VARIABLE_NAME: ?*String = null,
    VALUE_ITERATOR_VARIABLE_NAME: ?*String = null,
    KEY_ITERATOR_VARIABLE_NAME: ?*String = null,
    CONDITIIONS: ?*String = null,
    SOURCE: ?*String = null,
    CREATION_TIME: ?*String = null,
    REPEAT_EXPRESSION: ?*String = null,
    TARGET: ?*String = null,
    INCLUDE: ?*String = null,
    INCLUDE_CONFIG: ?*String = null,
    EVENTS_GROUP: ?*String = null,
    INFINITE_LOOP_WARNING: ?*String = null,
    WHILE_CONDITIONS: ?*String = null,
    EFFECT_TYPE: ?*String = null,
    DOUBLE_PARAMETERS: ?*String = null,
    STRING_PARAMETERS: ?*String = null,
    BOOLEAN_PARAMETERS: ?*String = null,
    ASSOCIATED_LAYOUT: ?*String = null,
    RESOURCE_FOLDERS: ?*String = null,
    METADATA: ?*String = null,
    ORIGIN: ?*String = null,
    IDENTIFIER: ?*String = null,
    USER_ADDED: ?*String = null,
    FILE: ?*String = null,
    DISABLE_PRELOAD: ?*String = null,
    PRELOAD_AS_MUSIC: ?*String = null,
    PRELOAD_AS_SOUND: ?*String = null,
    ALWAYS_LOADED: ?*String = null,
    SMOOTHED: ?*String = null,
    TEXTURE: ?*String = null,
    ANIMATIONS: ?*String = null,
    USE_MULTIPLE_DIRECTIONS: ?*String = null,
    CONTENT: ?*String = null,
    TILEMAP_JSON_FILE: ?*String = null,
    TILESET_JSON_FILE: ?*String = null,
    TILEMAP_ATLAS_IMAGE: ?*String = null,
    DISPLAY_MODE: ?*String = null,
    LAYER_INDEX: ?*String = null,
    LEVEL_INDEX: ?*String = null,
    ANIMATION_SPEED_SCALE: ?*String = null,
    ANIMATION_FPS: ?*String = null,
    DIRECTIONS: ?*String = null,
    LOOPING: ?*String = null,
    TIME_BETWEEN_FRAMES: ?*String = null,
    HAS_CUSTOM_COLLISION_MASK: ?*String = null,
    IMAGE: ?*String = null,
    POINTS: ?*String = null,
    ORIGIN_POINTS: ?*String = null,
    CENTER_POINTS: ?*String = null,
    CUSTOM_COLLISION_MASK: ?*String = null,
    SPRITE: ?*String = null,
    SPRITES: ?*String = null,
    AUTOMATIC: ?*String = null,
    var instance: ?*GDProjectStrings = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDProjectStrings.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.GAME = String.literal("game");
        this.GD_VERSION = String.literal("gdVersion");
        this.MAJOR = String.literal("major");
        this.MINOR = String.literal("minor");
        this.BUILD = String.literal("build");
        this.REVISION = String.literal("revision");
        this.PROPERTIES = String.literal("properties");
        this.NAME = String.literal("name");
        this.VERSION = String.literal("version");
        this.WINDOW_WIDTH = String.literal("windowWidth");
        this.WINDOW_HEIGHT = String.literal("windowHeight");
        this.MAX_FPS = String.literal("maxFPS");
        this.MIN_FPS = String.literal("minFPS");
        this.VERTICAL_SYNC = String.literal("verticalSync");
        this.SCALE_MODE = String.literal("scaleMode");
        this.ADAPT_GAME_RESOLUTION_AT_RUNTIME = String.literal("adaptGameResolutionAtRuntime");
        this.SIZE_ON_STARTUP_MODE = String.literal("sizeOnStartupMode");
        this.PROJECT_UUID = String.literal("projectUuid");
        this.AUTHOR = String.literal("author");
        this.PACKAGE_NAME = String.literal("packageName");
        this.ORIENTATION = String.literal("orientation");
        this.FOLDER_PROJECT = String.literal("folderProject");
        this.LATEST_COMPILATION_DIRECTORY = String.literal("latestCompilationDirectory");
        this.PLATFORM_SPECIFIC_ASSETS = String.literal("platformSpecificAssets");
        this.LOADING_SCREEN = String.literal("loadingScreen");
        this.USE_EXTERNAL_SOURCE_FILES = String.literal("useExternalSourceFiles");
        this.USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER = String.literal("useDeprecatedZeroAsDefaultZOrder");
        this.EXTENSION_PROPERTIES = String.literal("extensionProperties");
        this.AD_MOB_APP_ID = String.literal("adMobAppId");
        this.CURRENT_PLATFORM = String.literal("currentPlatform");
        this.PLATFORMS = String.literal("platforms");
        this.OBJECT_GROUPS = String.literal("objectsGroups");
        this.RESOURCES = String.literal("resources");
        this.OBJECTS = String.literal("objects");
        this.VARIABLES = String.literal("variables");
        this.LAYOUTS = String.literal("layouts");
        this.EXTERNAL_EVENTS = String.literal("externalEvents");
        this.EVENTS_FUNCTIONS_EXTENSIONS = String.literal("eventsFunctionsExtensions");
        this.EXTERNAL_LAYOUTS = String.literal("externalLayouts");
        this.EXTERNAL_SOURCE_FILES = String.literal("externalSourceFiles");
        this.ACTIONS = String.literal("actions");
        this.TYPE = String.literal("type");
        this.VALUE = String.literal("value");
        this.PARAMETERS = String.literal("parameters");
        this.PLAY_SOUND = String.literal("PlaySound");
        this.PLAY_SOUND_CANAL = String.literal("PlaySoundCanal");
        this.DEFAULT = String.literal("default");
        this.TAGS = String.literal("tags");
        this.EFFECTS = String.literal("effects");
        this.BEHAVIORS = String.literal("behaviors");
        this.COLOR = String.literal("color");
        this.R = String.literal("r");
        this.G = String.literal("g");
        this.G_V = String.literal("v");
        this.B = String.literal("b");
        this.TEXT_R = String.literal("textR");
        this.TEXT_G = String.literal("textG");
        this.TEXT_B = String.literal("textB");
        this.COLOR_R = String.literal("colorR");
        this.COLOR_G = String.literal("colorG");
        this.COLOR_B = String.literal("colorB");
        this.COMMENT = String.literal("comment");
        this.COMMENT2 = String.literal("comment2");
        this.TITLE = String.literal("title");
        this.MANGLED_NAME = String.literal("mangledName");
        this.GRID = String.literal("grid");
        this.GRID_ALPHA = String.literal("gridAlpha");
        this.GRID_COLOR = String.literal("gridColor");
        this.GRID_HEIGHT = String.literal("gridHeight");
        this.GRID_OFFSET_X = String.literal("gridOffsetX");
        this.GRID_OFFSET_Y = String.literal("gridOffsetY");
        this.GRID_TYPE = String.literal("gridType");
        this.GRID_WIDTH = String.literal("gridWidth");
        this.SNAP = String.literal("snap");
        this.WINDOW_MASK = String.literal("windowMask");
        this.ZOOM_FACTOR = String.literal("zoomFactor");
        this.STANDARD_SORT_METHOD = String.literal("standardSortMethod");
        this.STOP_SOUNDS_ON_STARTUP = String.literal("stopSoundsOnStartup");
        this.DISABLE_INPUT_WHEN_NOT_FOCUSED = String.literal("disableInputWhenNotFocused");
        this.EDITOR_SETTINGS = String.literal("uiSettings");
        this.EVENTS = String.literal("events");
        this.INSTANCES = String.literal("instances");
        this.LAYERS = String.literal("layers");
        this.VISIBILITY = String.literal("visibility");
        this.IS_LIGHTING_LAYER = String.literal("isLightingLayer");
        this.FOLLOW_BASE_LAYER_CAMERA = String.literal("followBaseLayerCamera");
        this.AMBIENT_LIGHT_COLOR_R = String.literal("ambientLightColorR");
        this.AMBIENT_LIGHT_COLOR_G = String.literal("ambientLightColorG");
        this.AMBIENT_LIGHT_COLOR_B = String.literal("ambientLightColorB");
        this.CAMERAS = String.literal("cameras");
        this.DEFAULT_SIZE = String.literal("defaultSize");
        this.DEFAULT_VIEWPORT = String.literal("defaultViewport");
        this.WIDTH = String.literal("width");
        this.HEIGHT = String.literal("height");
        this.VIEWPORT_LEFT = String.literal("viewportLeft");
        this.VIEWPORT_TOP = String.literal("viewportTop");
        this.VIEWPORT_RIGHT = String.literal("viewportRight");
        this.VIEWPORT_BOTTOM = String.literal("viewportBottom");
        this.BEHAVIORS_SHARED_DATA = String.literal("behaviorsSharedData");
        this.X = String.literal("x");
        this.Y = String.literal("y");
        this.ANGLE = String.literal("angle");
        this.Z_ORDER = String.literal("zOrder");
        this.LAYER = String.literal("layer");
        this.CUSTOM_SIZE = String.literal("customSize");
        this.PERSISTED_UUID = String.literal("persistentUuid");
        this.INITIAL_VARIABLE = String.literal("initialVariables");
        this.NUMBER_PROPERTIES = String.literal("numberProperties");
        this.STRING_PROPERTIES = String.literal("stringProperties");
        this.CHILDREN = String.literal("children");
        this.ITERABLE_VARIABLE_NAME = String.literal("iterableVariableName");
        this.VALUE_ITERATOR_VARIABLE_NAME = String.literal("valueIteratorVariableName");
        this.KEY_ITERATOR_VARIABLE_NAME = String.literal("keyIteratorVariableName");
        this.CONDITIIONS = String.literal("conditions");
        this.SOURCE = String.literal("source");
        this.CREATION_TIME = String.literal("creationTime");
        this.REPEAT_EXPRESSION = String.literal("repeatExpression");
        this.TARGET = String.literal("target");
        this.INCLUDE = String.literal("include");
        this.INCLUDE_CONFIG = String.literal("includeConfig");
        this.EVENTS_GROUP = String.literal("eventsGroup");
        this.INFINITE_LOOP_WARNING = String.literal("infiniteLoopWarning");
        this.WHILE_CONDITIONS = String.literal("whileConditions");
        this.EFFECT_TYPE = String.literal("effectType");
        this.DOUBLE_PARAMETERS = String.literal("doubleParameters");
        this.STRING_PARAMETERS = String.literal("stringParameters");
        this.BOOLEAN_PARAMETERS = String.literal("booleanParameters");
        this.ASSOCIATED_LAYOUT = String.literal("associatedLayout");
        this.RESOURCE_FOLDERS = String.literal("resourceFolders");
        this.METADATA = String.literal("metadata");
        this.ORIGIN = String.literal("origin");
        this.IDENTIFIER = String.literal("identifier");
        this.USER_ADDED = String.literal("userAdded");
        this.FILE = String.literal("file");
        this.DISABLE_PRELOAD = String.literal("disablePreload");
        this.PRELOAD_AS_MUSIC = String.literal("preloadAsMusic");
        this.PRELOAD_AS_SOUND = String.literal("preloadAsSound");
        this.ALWAYS_LOADED = String.literal("alwaysLoaded");
        this.SMOOTHED = String.literal("smoothed");
        this.TEXTURE = String.literal("texture");
        this.ANIMATIONS = String.literal("animations");
        this.USE_MULTIPLE_DIRECTIONS = String.literal("useMultipleDirections");
        this.CONTENT = String.literal("content");
        this.TILEMAP_JSON_FILE = String.literal("tilemapJsonFile");
        this.TILESET_JSON_FILE = String.literal("tilesetJsonFile");
        this.TILEMAP_ATLAS_IMAGE = String.literal("tilemapAtlasImage");
        this.DISPLAY_MODE = String.literal("displayMode");
        this.LAYER_INDEX = String.literal("layerIndex");
        this.LEVEL_INDEX = String.literal("levelIndex");
        this.ANIMATION_SPEED_SCALE = String.literal("animationSpeedScale");
        this.ANIMATION_FPS = String.literal("animationFps");
        this.DIRECTIONS = String.literal("directions");
        this.LOOPING = String.literal("looping");
        this.TIME_BETWEEN_FRAMES = String.literal("timeBetweenFrames");
        this.HAS_CUSTOM_COLLISION_MASK = String.literal("hasCustomCollisionMask");
        this.IMAGE = String.literal("image");
        this.POINTS = String.literal("points");
        this.ORIGIN_POINTS = String.literal("originPoint");
        this.CENTER_POINTS = String.literal("centerPoint");
        this.CUSTOM_COLLISION_MASK = String.literal("customCollisionMask");
        this.SPRITE = String.literal("Sprite");
        this.SPRITES = String.literal("sprites");
        this.AUTOMATIC = String.literal("automatic");
    }

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn getInstance() ?*GDProjectStrings {
        Self.jclinit();
        return Inheritance.upcast(?*GDProjectStrings, Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.instance));
    }
};


/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

@global export class GDProjectStrings extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDProjectStrings";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDProjectStrings.jclinitDone) return;
        const jsaved = JThrowable.take(); GDProjectStrings.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDProjectStrings.jclinitDone = true;
        GDProjectStrings.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDProjectStrings | null = null;
    static get instance(): GDProjectStrings | null {
        GDProjectStrings.jclinit();
        return GDProjectStrings.jv_instance;
    }
    static set instance(value: GDProjectStrings | null) {
        GDProjectStrings.jclinit();
        GDProjectStrings.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDProjectStrings.jv_instance = new GDProjectStrings().jinit_GDProjectStrings_0();
    }
    GAME: string | null = null;
    GD_VERSION: string | null = null;
    MAJOR: string | null = null;
    MINOR: string | null = null;
    BUILD: string | null = null;
    REVISION: string | null = null;
    PROPERTIES: string | null = null;
    NAME: string | null = null;
    VERSION: string | null = null;
    WINDOW_WIDTH: string | null = null;
    WINDOW_HEIGHT: string | null = null;
    MAX_FPS: string | null = null;
    MIN_FPS: string | null = null;
    VERTICAL_SYNC: string | null = null;
    SCALE_MODE: string | null = null;
    ADAPT_GAME_RESOLUTION_AT_RUNTIME: string | null = null;
    SIZE_ON_STARTUP_MODE: string | null = null;
    PROJECT_UUID: string | null = null;
    AUTHOR: string | null = null;
    PACKAGE_NAME: string | null = null;
    ORIENTATION: string | null = null;
    FOLDER_PROJECT: string | null = null;
    LATEST_COMPILATION_DIRECTORY: string | null = null;
    PLATFORM_SPECIFIC_ASSETS: string | null = null;
    LOADING_SCREEN: string | null = null;
    USE_EXTERNAL_SOURCE_FILES: string | null = null;
    USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER: string | null = null;
    EXTENSION_PROPERTIES: string | null = null;
    AD_MOB_APP_ID: string | null = null;
    CURRENT_PLATFORM: string | null = null;
    PLATFORMS: string | null = null;
    OBJECT_GROUPS: string | null = null;
    RESOURCES: string | null = null;
    OBJECTS: string | null = null;
    VARIABLES: string | null = null;
    LAYOUTS: string | null = null;
    EXTERNAL_EVENTS: string | null = null;
    EVENTS_FUNCTIONS_EXTENSIONS: string | null = null;
    EXTERNAL_LAYOUTS: string | null = null;
    EXTERNAL_SOURCE_FILES: string | null = null;
    ACTIONS: string | null = null;
    TYPE: string | null = null;
    VALUE: string | null = null;
    PARAMETERS: string | null = null;
    PLAY_SOUND: string | null = null;
    PLAY_SOUND_CANAL: string | null = null;
    DEFAULT: string | null = null;
    TAGS: string | null = null;
    EFFECTS: string | null = null;
    BEHAVIORS: string | null = null;
    COLOR: string | null = null;
    R: string | null = null;
    G: string | null = null;
    G_V: string | null = null;
    B: string | null = null;
    TEXT_R: string | null = null;
    TEXT_G: string | null = null;
    TEXT_B: string | null = null;
    COLOR_R: string | null = null;
    COLOR_G: string | null = null;
    COLOR_B: string | null = null;
    COMMENT: string | null = null;
    COMMENT2: string | null = null;
    TITLE: string | null = null;
    MANGLED_NAME: string | null = null;
    GRID: string | null = null;
    GRID_ALPHA: string | null = null;
    GRID_COLOR: string | null = null;
    GRID_HEIGHT: string | null = null;
    GRID_OFFSET_X: string | null = null;
    GRID_OFFSET_Y: string | null = null;
    GRID_TYPE: string | null = null;
    GRID_WIDTH: string | null = null;
    SNAP: string | null = null;
    WINDOW_MASK: string | null = null;
    ZOOM_FACTOR: string | null = null;
    STANDARD_SORT_METHOD: string | null = null;
    STOP_SOUNDS_ON_STARTUP: string | null = null;
    DISABLE_INPUT_WHEN_NOT_FOCUSED: string | null = null;
    EDITOR_SETTINGS: string | null = null;
    EVENTS: string | null = null;
    INSTANCES: string | null = null;
    LAYERS: string | null = null;
    VISIBILITY: string | null = null;
    IS_LIGHTING_LAYER: string | null = null;
    FOLLOW_BASE_LAYER_CAMERA: string | null = null;
    AMBIENT_LIGHT_COLOR_R: string | null = null;
    AMBIENT_LIGHT_COLOR_G: string | null = null;
    AMBIENT_LIGHT_COLOR_B: string | null = null;
    CAMERAS: string | null = null;
    DEFAULT_SIZE: string | null = null;
    DEFAULT_VIEWPORT: string | null = null;
    WIDTH: string | null = null;
    HEIGHT: string | null = null;
    VIEWPORT_LEFT: string | null = null;
    VIEWPORT_TOP: string | null = null;
    VIEWPORT_RIGHT: string | null = null;
    VIEWPORT_BOTTOM: string | null = null;
    BEHAVIORS_SHARED_DATA: string | null = null;
    X: string | null = null;
    Y: string | null = null;
    ANGLE: string | null = null;
    Z_ORDER: string | null = null;
    LAYER: string | null = null;
    CUSTOM_SIZE: string | null = null;
    PERSISTED_UUID: string | null = null;
    INITIAL_VARIABLE: string | null = null;
    NUMBER_PROPERTIES: string | null = null;
    STRING_PROPERTIES: string | null = null;
    CHILDREN: string | null = null;
    ITERABLE_VARIABLE_NAME: string | null = null;
    VALUE_ITERATOR_VARIABLE_NAME: string | null = null;
    KEY_ITERATOR_VARIABLE_NAME: string | null = null;
    CONDITIIONS: string | null = null;
    SOURCE: string | null = null;
    CREATION_TIME: string | null = null;
    REPEAT_EXPRESSION: string | null = null;
    TARGET: string | null = null;
    INCLUDE: string | null = null;
    INCLUDE_CONFIG: string | null = null;
    EVENTS_GROUP: string | null = null;
    INFINITE_LOOP_WARNING: string | null = null;
    WHILE_CONDITIONS: string | null = null;
    EFFECT_TYPE: string | null = null;
    DOUBLE_PARAMETERS: string | null = null;
    STRING_PARAMETERS: string | null = null;
    BOOLEAN_PARAMETERS: string | null = null;
    ASSOCIATED_LAYOUT: string | null = null;
    RESOURCE_FOLDERS: string | null = null;
    METADATA: string | null = null;
    ORIGIN: string | null = null;
    IDENTIFIER: string | null = null;
    USER_ADDED: string | null = null;
    FILE: string | null = null;
    DISABLE_PRELOAD: string | null = null;
    PRELOAD_AS_MUSIC: string | null = null;
    PRELOAD_AS_SOUND: string | null = null;
    ALWAYS_LOADED: string | null = null;
    SMOOTHED: string | null = null;
    TEXTURE: string | null = null;
    ANIMATIONS: string | null = null;
    USE_MULTIPLE_DIRECTIONS: string | null = null;
    CONTENT: string | null = null;
    TILEMAP_JSON_FILE: string | null = null;
    TILESET_JSON_FILE: string | null = null;
    TILEMAP_ATLAS_IMAGE: string | null = null;
    DISPLAY_MODE: string | null = null;
    LAYER_INDEX: string | null = null;
    LEVEL_INDEX: string | null = null;
    ANIMATION_SPEED_SCALE: string | null = null;
    ANIMATION_FPS: string | null = null;
    DIRECTIONS: string | null = null;
    LOOPING: string | null = null;
    TIME_BETWEEN_FRAMES: string | null = null;
    HAS_CUSTOM_COLLISION_MASK: string | null = null;
    IMAGE: string | null = null;
    POINTS: string | null = null;
    ORIGIN_POINTS: string | null = null;
    CENTER_POINTS: string | null = null;
    CUSTOM_COLLISION_MASK: string | null = null;
    SPRITE: string | null = null;
    SPRITES: string | null = null;
    AUTOMATIC: string | null = null;

    jfields_GDProjectStrings(): void {
    this.GAME = "game";
    this.GD_VERSION = "gdVersion";
    this.MAJOR = "major";
    this.MINOR = "minor";
    this.BUILD = "build";
    this.REVISION = "revision";
    this.PROPERTIES = "properties";
    this.NAME = "name";
    this.VERSION = "version";
    this.WINDOW_WIDTH = "windowWidth";
    this.WINDOW_HEIGHT = "windowHeight";
    this.MAX_FPS = "maxFPS";
    this.MIN_FPS = "minFPS";
    this.VERTICAL_SYNC = "verticalSync";
    this.SCALE_MODE = "scaleMode";
    this.ADAPT_GAME_RESOLUTION_AT_RUNTIME = "adaptGameResolutionAtRuntime";
    this.SIZE_ON_STARTUP_MODE = "sizeOnStartupMode";
    this.PROJECT_UUID = "projectUuid";
    this.AUTHOR = "author";
    this.PACKAGE_NAME = "packageName";
    this.ORIENTATION = "orientation";
    this.FOLDER_PROJECT = "folderProject";
    this.LATEST_COMPILATION_DIRECTORY = "latestCompilationDirectory";
    this.PLATFORM_SPECIFIC_ASSETS = "platformSpecificAssets";
    this.LOADING_SCREEN = "loadingScreen";
    this.USE_EXTERNAL_SOURCE_FILES = "useExternalSourceFiles";
    this.USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER = "useDeprecatedZeroAsDefaultZOrder";
    this.EXTENSION_PROPERTIES = "extensionProperties";
    this.AD_MOB_APP_ID = "adMobAppId";
    this.CURRENT_PLATFORM = "currentPlatform";
    this.PLATFORMS = "platforms";
    this.OBJECT_GROUPS = "objectsGroups";
    this.RESOURCES = "resources";
    this.OBJECTS = "objects";
    this.VARIABLES = "variables";
    this.LAYOUTS = "layouts";
    this.EXTERNAL_EVENTS = "externalEvents";
    this.EVENTS_FUNCTIONS_EXTENSIONS = "eventsFunctionsExtensions";
    this.EXTERNAL_LAYOUTS = "externalLayouts";
    this.EXTERNAL_SOURCE_FILES = "externalSourceFiles";
    this.ACTIONS = "actions";
    this.TYPE = "type";
    this.VALUE = "value";
    this.PARAMETERS = "parameters";
    this.PLAY_SOUND = "PlaySound";
    this.PLAY_SOUND_CANAL = "PlaySoundCanal";
    this.DEFAULT = "default";
    this.TAGS = "tags";
    this.EFFECTS = "effects";
    this.BEHAVIORS = "behaviors";
    this.COLOR = "color";
    this.R = "r";
    this.G = "g";
    this.G_V = "v";
    this.B = "b";
    this.TEXT_R = "textR";
    this.TEXT_G = "textG";
    this.TEXT_B = "textB";
    this.COLOR_R = "colorR";
    this.COLOR_G = "colorG";
    this.COLOR_B = "colorB";
    this.COMMENT = "comment";
    this.COMMENT2 = "comment2";
    this.TITLE = "title";
    this.MANGLED_NAME = "mangledName";
    this.GRID = "grid";
    this.GRID_ALPHA = "gridAlpha";
    this.GRID_COLOR = "gridColor";
    this.GRID_HEIGHT = "gridHeight";
    this.GRID_OFFSET_X = "gridOffsetX";
    this.GRID_OFFSET_Y = "gridOffsetY";
    this.GRID_TYPE = "gridType";
    this.GRID_WIDTH = "gridWidth";
    this.SNAP = "snap";
    this.WINDOW_MASK = "windowMask";
    this.ZOOM_FACTOR = "zoomFactor";
    this.STANDARD_SORT_METHOD = "standardSortMethod";
    this.STOP_SOUNDS_ON_STARTUP = "stopSoundsOnStartup";
    this.DISABLE_INPUT_WHEN_NOT_FOCUSED = "disableInputWhenNotFocused";
    this.EDITOR_SETTINGS = "uiSettings";
    this.EVENTS = "events";
    this.INSTANCES = "instances";
    this.LAYERS = "layers";
    this.VISIBILITY = "visibility";
    this.IS_LIGHTING_LAYER = "isLightingLayer";
    this.FOLLOW_BASE_LAYER_CAMERA = "followBaseLayerCamera";
    this.AMBIENT_LIGHT_COLOR_R = "ambientLightColorR";
    this.AMBIENT_LIGHT_COLOR_G = "ambientLightColorG";
    this.AMBIENT_LIGHT_COLOR_B = "ambientLightColorB";
    this.CAMERAS = "cameras";
    this.DEFAULT_SIZE = "defaultSize";
    this.DEFAULT_VIEWPORT = "defaultViewport";
    this.WIDTH = "width";
    this.HEIGHT = "height";
    this.VIEWPORT_LEFT = "viewportLeft";
    this.VIEWPORT_TOP = "viewportTop";
    this.VIEWPORT_RIGHT = "viewportRight";
    this.VIEWPORT_BOTTOM = "viewportBottom";
    this.BEHAVIORS_SHARED_DATA = "behaviorsSharedData";
    this.X = "x";
    this.Y = "y";
    this.ANGLE = "angle";
    this.Z_ORDER = "zOrder";
    this.LAYER = "layer";
    this.CUSTOM_SIZE = "customSize";
    this.PERSISTED_UUID = "persistentUuid";
    this.INITIAL_VARIABLE = "initialVariables";
    this.NUMBER_PROPERTIES = "numberProperties";
    this.STRING_PROPERTIES = "stringProperties";
    this.CHILDREN = "children";
    this.ITERABLE_VARIABLE_NAME = "iterableVariableName";
    this.VALUE_ITERATOR_VARIABLE_NAME = "valueIteratorVariableName";
    this.KEY_ITERATOR_VARIABLE_NAME = "keyIteratorVariableName";
    this.CONDITIIONS = "conditions";
    this.SOURCE = "source";
    this.CREATION_TIME = "creationTime";
    this.REPEAT_EXPRESSION = "repeatExpression";
    this.TARGET = "target";
    this.INCLUDE = "include";
    this.INCLUDE_CONFIG = "includeConfig";
    this.EVENTS_GROUP = "eventsGroup";
    this.INFINITE_LOOP_WARNING = "infiniteLoopWarning";
    this.WHILE_CONDITIONS = "whileConditions";
    this.EFFECT_TYPE = "effectType";
    this.DOUBLE_PARAMETERS = "doubleParameters";
    this.STRING_PARAMETERS = "stringParameters";
    this.BOOLEAN_PARAMETERS = "booleanParameters";
    this.ASSOCIATED_LAYOUT = "associatedLayout";
    this.RESOURCE_FOLDERS = "resourceFolders";
    this.METADATA = "metadata";
    this.ORIGIN = "origin";
    this.IDENTIFIER = "identifier";
    this.USER_ADDED = "userAdded";
    this.FILE = "file";
    this.DISABLE_PRELOAD = "disablePreload";
    this.PRELOAD_AS_MUSIC = "preloadAsMusic";
    this.PRELOAD_AS_SOUND = "preloadAsSound";
    this.ALWAYS_LOADED = "alwaysLoaded";
    this.SMOOTHED = "smoothed";
    this.TEXTURE = "texture";
    this.ANIMATIONS = "animations";
    this.USE_MULTIPLE_DIRECTIONS = "useMultipleDirections";
    this.CONTENT = "content";
    this.TILEMAP_JSON_FILE = "tilemapJsonFile";
    this.TILESET_JSON_FILE = "tilesetJsonFile";
    this.TILEMAP_ATLAS_IMAGE = "tilemapAtlasImage";
    this.DISPLAY_MODE = "displayMode";
    this.LAYER_INDEX = "layerIndex";
    this.LEVEL_INDEX = "levelIndex";
    this.ANIMATION_SPEED_SCALE = "animationSpeedScale";
    this.ANIMATION_FPS = "animationFps";
    this.DIRECTIONS = "directions";
    this.LOOPING = "looping";
    this.TIME_BETWEEN_FRAMES = "timeBetweenFrames";
    this.HAS_CUSTOM_COLLISION_MASK = "hasCustomCollisionMask";
    this.IMAGE = "image";
    this.POINTS = "points";
    this.ORIGIN_POINTS = "originPoint";
    this.CENTER_POINTS = "centerPoint";
    this.CUSTOM_COLLISION_MASK = "customCollisionMask";
    this.SPRITE = "Sprite";
    this.SPRITES = "sprites";
    this.AUTOMATIC = "automatic";
    }

    jinit_GDProjectStrings_0(): GDProjectStrings {
        super.jinit_JObject_0();
        this.jfields_GDProjectStrings();
        return this;
    }
    

    static getInstance(): GDProjectStrings | null {
        return GDProjectStrings.instance;
    }
}


// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const GDProjectStrings = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDProjectStrings";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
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
    pub var instance: ?*GDProjectStrings = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDProjectStrings.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.gdevelop.json.GDProjectStrings");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.gdevelop.json.GDProjectStrings");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        JavaRc.store(&this.GAME, String.literal("game"));
        JavaRc.store(&this.GD_VERSION, String.literal("gdVersion"));
        JavaRc.store(&this.MAJOR, String.literal("major"));
        JavaRc.store(&this.MINOR, String.literal("minor"));
        JavaRc.store(&this.BUILD, String.literal("build"));
        JavaRc.store(&this.REVISION, String.literal("revision"));
        JavaRc.store(&this.PROPERTIES, String.literal("properties"));
        JavaRc.store(&this.NAME, String.literal("name"));
        JavaRc.store(&this.VERSION, String.literal("version"));
        JavaRc.store(&this.WINDOW_WIDTH, String.literal("windowWidth"));
        JavaRc.store(&this.WINDOW_HEIGHT, String.literal("windowHeight"));
        JavaRc.store(&this.MAX_FPS, String.literal("maxFPS"));
        JavaRc.store(&this.MIN_FPS, String.literal("minFPS"));
        JavaRc.store(&this.VERTICAL_SYNC, String.literal("verticalSync"));
        JavaRc.store(&this.SCALE_MODE, String.literal("scaleMode"));
        JavaRc.store(&this.ADAPT_GAME_RESOLUTION_AT_RUNTIME, String.literal("adaptGameResolutionAtRuntime"));
        JavaRc.store(&this.SIZE_ON_STARTUP_MODE, String.literal("sizeOnStartupMode"));
        JavaRc.store(&this.PROJECT_UUID, String.literal("projectUuid"));
        JavaRc.store(&this.AUTHOR, String.literal("author"));
        JavaRc.store(&this.PACKAGE_NAME, String.literal("packageName"));
        JavaRc.store(&this.ORIENTATION, String.literal("orientation"));
        JavaRc.store(&this.FOLDER_PROJECT, String.literal("folderProject"));
        JavaRc.store(&this.LATEST_COMPILATION_DIRECTORY, String.literal("latestCompilationDirectory"));
        JavaRc.store(&this.PLATFORM_SPECIFIC_ASSETS, String.literal("platformSpecificAssets"));
        JavaRc.store(&this.LOADING_SCREEN, String.literal("loadingScreen"));
        JavaRc.store(&this.USE_EXTERNAL_SOURCE_FILES, String.literal("useExternalSourceFiles"));
        JavaRc.store(&this.USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER, String.literal("useDeprecatedZeroAsDefaultZOrder"));
        JavaRc.store(&this.EXTENSION_PROPERTIES, String.literal("extensionProperties"));
        JavaRc.store(&this.AD_MOB_APP_ID, String.literal("adMobAppId"));
        JavaRc.store(&this.CURRENT_PLATFORM, String.literal("currentPlatform"));
        JavaRc.store(&this.PLATFORMS, String.literal("platforms"));
        JavaRc.store(&this.OBJECT_GROUPS, String.literal("objectsGroups"));
        JavaRc.store(&this.RESOURCES, String.literal("resources"));
        JavaRc.store(&this.OBJECTS, String.literal("objects"));
        JavaRc.store(&this.VARIABLES, String.literal("variables"));
        JavaRc.store(&this.LAYOUTS, String.literal("layouts"));
        JavaRc.store(&this.EXTERNAL_EVENTS, String.literal("externalEvents"));
        JavaRc.store(&this.EVENTS_FUNCTIONS_EXTENSIONS, String.literal("eventsFunctionsExtensions"));
        JavaRc.store(&this.EXTERNAL_LAYOUTS, String.literal("externalLayouts"));
        JavaRc.store(&this.EXTERNAL_SOURCE_FILES, String.literal("externalSourceFiles"));
        JavaRc.store(&this.ACTIONS, String.literal("actions"));
        JavaRc.store(&this.TYPE, String.literal("type"));
        JavaRc.store(&this.VALUE, String.literal("value"));
        JavaRc.store(&this.PARAMETERS, String.literal("parameters"));
        JavaRc.store(&this.PLAY_SOUND, String.literal("PlaySound"));
        JavaRc.store(&this.PLAY_SOUND_CANAL, String.literal("PlaySoundCanal"));
        JavaRc.store(&this.DEFAULT, String.literal("default"));
        JavaRc.store(&this.TAGS, String.literal("tags"));
        JavaRc.store(&this.EFFECTS, String.literal("effects"));
        JavaRc.store(&this.BEHAVIORS, String.literal("behaviors"));
        JavaRc.store(&this.COLOR, String.literal("color"));
        JavaRc.store(&this.R, String.literal("r"));
        JavaRc.store(&this.G, String.literal("g"));
        JavaRc.store(&this.G_V, String.literal("v"));
        JavaRc.store(&this.B, String.literal("b"));
        JavaRc.store(&this.TEXT_R, String.literal("textR"));
        JavaRc.store(&this.TEXT_G, String.literal("textG"));
        JavaRc.store(&this.TEXT_B, String.literal("textB"));
        JavaRc.store(&this.COLOR_R, String.literal("colorR"));
        JavaRc.store(&this.COLOR_G, String.literal("colorG"));
        JavaRc.store(&this.COLOR_B, String.literal("colorB"));
        JavaRc.store(&this.COMMENT, String.literal("comment"));
        JavaRc.store(&this.COMMENT2, String.literal("comment2"));
        JavaRc.store(&this.TITLE, String.literal("title"));
        JavaRc.store(&this.MANGLED_NAME, String.literal("mangledName"));
        JavaRc.store(&this.GRID, String.literal("grid"));
        JavaRc.store(&this.GRID_ALPHA, String.literal("gridAlpha"));
        JavaRc.store(&this.GRID_COLOR, String.literal("gridColor"));
        JavaRc.store(&this.GRID_HEIGHT, String.literal("gridHeight"));
        JavaRc.store(&this.GRID_OFFSET_X, String.literal("gridOffsetX"));
        JavaRc.store(&this.GRID_OFFSET_Y, String.literal("gridOffsetY"));
        JavaRc.store(&this.GRID_TYPE, String.literal("gridType"));
        JavaRc.store(&this.GRID_WIDTH, String.literal("gridWidth"));
        JavaRc.store(&this.SNAP, String.literal("snap"));
        JavaRc.store(&this.WINDOW_MASK, String.literal("windowMask"));
        JavaRc.store(&this.ZOOM_FACTOR, String.literal("zoomFactor"));
        JavaRc.store(&this.STANDARD_SORT_METHOD, String.literal("standardSortMethod"));
        JavaRc.store(&this.STOP_SOUNDS_ON_STARTUP, String.literal("stopSoundsOnStartup"));
        JavaRc.store(&this.DISABLE_INPUT_WHEN_NOT_FOCUSED, String.literal("disableInputWhenNotFocused"));
        JavaRc.store(&this.EDITOR_SETTINGS, String.literal("uiSettings"));
        JavaRc.store(&this.EVENTS, String.literal("events"));
        JavaRc.store(&this.INSTANCES, String.literal("instances"));
        JavaRc.store(&this.LAYERS, String.literal("layers"));
        JavaRc.store(&this.VISIBILITY, String.literal("visibility"));
        JavaRc.store(&this.IS_LIGHTING_LAYER, String.literal("isLightingLayer"));
        JavaRc.store(&this.FOLLOW_BASE_LAYER_CAMERA, String.literal("followBaseLayerCamera"));
        JavaRc.store(&this.AMBIENT_LIGHT_COLOR_R, String.literal("ambientLightColorR"));
        JavaRc.store(&this.AMBIENT_LIGHT_COLOR_G, String.literal("ambientLightColorG"));
        JavaRc.store(&this.AMBIENT_LIGHT_COLOR_B, String.literal("ambientLightColorB"));
        JavaRc.store(&this.CAMERAS, String.literal("cameras"));
        JavaRc.store(&this.DEFAULT_SIZE, String.literal("defaultSize"));
        JavaRc.store(&this.DEFAULT_VIEWPORT, String.literal("defaultViewport"));
        JavaRc.store(&this.WIDTH, String.literal("width"));
        JavaRc.store(&this.HEIGHT, String.literal("height"));
        JavaRc.store(&this.VIEWPORT_LEFT, String.literal("viewportLeft"));
        JavaRc.store(&this.VIEWPORT_TOP, String.literal("viewportTop"));
        JavaRc.store(&this.VIEWPORT_RIGHT, String.literal("viewportRight"));
        JavaRc.store(&this.VIEWPORT_BOTTOM, String.literal("viewportBottom"));
        JavaRc.store(&this.BEHAVIORS_SHARED_DATA, String.literal("behaviorsSharedData"));
        JavaRc.store(&this.X, String.literal("x"));
        JavaRc.store(&this.Y, String.literal("y"));
        JavaRc.store(&this.ANGLE, String.literal("angle"));
        JavaRc.store(&this.Z_ORDER, String.literal("zOrder"));
        JavaRc.store(&this.LAYER, String.literal("layer"));
        JavaRc.store(&this.CUSTOM_SIZE, String.literal("customSize"));
        JavaRc.store(&this.PERSISTED_UUID, String.literal("persistentUuid"));
        JavaRc.store(&this.INITIAL_VARIABLE, String.literal("initialVariables"));
        JavaRc.store(&this.NUMBER_PROPERTIES, String.literal("numberProperties"));
        JavaRc.store(&this.STRING_PROPERTIES, String.literal("stringProperties"));
        JavaRc.store(&this.CHILDREN, String.literal("children"));
        JavaRc.store(&this.ITERABLE_VARIABLE_NAME, String.literal("iterableVariableName"));
        JavaRc.store(&this.VALUE_ITERATOR_VARIABLE_NAME, String.literal("valueIteratorVariableName"));
        JavaRc.store(&this.KEY_ITERATOR_VARIABLE_NAME, String.literal("keyIteratorVariableName"));
        JavaRc.store(&this.CONDITIIONS, String.literal("conditions"));
        JavaRc.store(&this.SOURCE, String.literal("source"));
        JavaRc.store(&this.CREATION_TIME, String.literal("creationTime"));
        JavaRc.store(&this.REPEAT_EXPRESSION, String.literal("repeatExpression"));
        JavaRc.store(&this.TARGET, String.literal("target"));
        JavaRc.store(&this.INCLUDE, String.literal("include"));
        JavaRc.store(&this.INCLUDE_CONFIG, String.literal("includeConfig"));
        JavaRc.store(&this.EVENTS_GROUP, String.literal("eventsGroup"));
        JavaRc.store(&this.INFINITE_LOOP_WARNING, String.literal("infiniteLoopWarning"));
        JavaRc.store(&this.WHILE_CONDITIONS, String.literal("whileConditions"));
        JavaRc.store(&this.EFFECT_TYPE, String.literal("effectType"));
        JavaRc.store(&this.DOUBLE_PARAMETERS, String.literal("doubleParameters"));
        JavaRc.store(&this.STRING_PARAMETERS, String.literal("stringParameters"));
        JavaRc.store(&this.BOOLEAN_PARAMETERS, String.literal("booleanParameters"));
        JavaRc.store(&this.ASSOCIATED_LAYOUT, String.literal("associatedLayout"));
        JavaRc.store(&this.RESOURCE_FOLDERS, String.literal("resourceFolders"));
        JavaRc.store(&this.METADATA, String.literal("metadata"));
        JavaRc.store(&this.ORIGIN, String.literal("origin"));
        JavaRc.store(&this.IDENTIFIER, String.literal("identifier"));
        JavaRc.store(&this.USER_ADDED, String.literal("userAdded"));
        JavaRc.store(&this.FILE, String.literal("file"));
        JavaRc.store(&this.DISABLE_PRELOAD, String.literal("disablePreload"));
        JavaRc.store(&this.PRELOAD_AS_MUSIC, String.literal("preloadAsMusic"));
        JavaRc.store(&this.PRELOAD_AS_SOUND, String.literal("preloadAsSound"));
        JavaRc.store(&this.ALWAYS_LOADED, String.literal("alwaysLoaded"));
        JavaRc.store(&this.SMOOTHED, String.literal("smoothed"));
        JavaRc.store(&this.TEXTURE, String.literal("texture"));
        JavaRc.store(&this.ANIMATIONS, String.literal("animations"));
        JavaRc.store(&this.USE_MULTIPLE_DIRECTIONS, String.literal("useMultipleDirections"));
        JavaRc.store(&this.CONTENT, String.literal("content"));
        JavaRc.store(&this.TILEMAP_JSON_FILE, String.literal("tilemapJsonFile"));
        JavaRc.store(&this.TILESET_JSON_FILE, String.literal("tilesetJsonFile"));
        JavaRc.store(&this.TILEMAP_ATLAS_IMAGE, String.literal("tilemapAtlasImage"));
        JavaRc.store(&this.DISPLAY_MODE, String.literal("displayMode"));
        JavaRc.store(&this.LAYER_INDEX, String.literal("layerIndex"));
        JavaRc.store(&this.LEVEL_INDEX, String.literal("levelIndex"));
        JavaRc.store(&this.ANIMATION_SPEED_SCALE, String.literal("animationSpeedScale"));
        JavaRc.store(&this.ANIMATION_FPS, String.literal("animationFps"));
        JavaRc.store(&this.DIRECTIONS, String.literal("directions"));
        JavaRc.store(&this.LOOPING, String.literal("looping"));
        JavaRc.store(&this.TIME_BETWEEN_FRAMES, String.literal("timeBetweenFrames"));
        JavaRc.store(&this.HAS_CUSTOM_COLLISION_MASK, String.literal("hasCustomCollisionMask"));
        JavaRc.store(&this.IMAGE, String.literal("image"));
        JavaRc.store(&this.POINTS, String.literal("points"));
        JavaRc.store(&this.ORIGIN_POINTS, String.literal("originPoint"));
        JavaRc.store(&this.CENTER_POINTS, String.literal("centerPoint"));
        JavaRc.store(&this.CUSTOM_COLLISION_MASK, String.literal("customCollisionMask"));
        JavaRc.store(&this.SPRITE, String.literal("Sprite"));
        JavaRc.store(&this.SPRITES, String.literal("sprites"));
        JavaRc.store(&this.AUTOMATIC, String.literal("automatic"));
    }

    pub fn create() *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn getInstance() ?*GDProjectStrings {
        if (Self.jclinit()) return Inheritance.none(?*GDProjectStrings);
        return Inheritance.upcast(?*GDProjectStrings, Inheritance.upcast(?*GDProjectStrings, JavaRc.rd(GDProjectStrings.instance)));
    }
};


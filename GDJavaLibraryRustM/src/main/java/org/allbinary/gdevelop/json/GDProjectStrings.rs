// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDProjectStrings {
    pub GAME: String,
    pub GD_VERSION: String,
    pub MAJOR: String,
    pub MINOR: String,
    pub BUILD: String,
    pub REVISION: String,
    pub PROPERTIES: String,
    pub NAME: String,
    pub VERSION: String,
    pub WINDOW_WIDTH: String,
    pub WINDOW_HEIGHT: String,
    pub MAX_FPS: String,
    pub MIN_FPS: String,
    pub VERTICAL_SYNC: String,
    pub SCALE_MODE: String,
    pub ADAPT_GAME_RESOLUTION_AT_RUNTIME: String,
    pub SIZE_ON_STARTUP_MODE: String,
    pub PROJECT_UUID: String,
    pub AUTHOR: String,
    pub PACKAGE_NAME: String,
    pub ORIENTATION: String,
    pub FOLDER_PROJECT: String,
    pub LATEST_COMPILATION_DIRECTORY: String,
    pub PLATFORM_SPECIFIC_ASSETS: String,
    pub LOADING_SCREEN: String,
    pub USE_EXTERNAL_SOURCE_FILES: String,
    pub USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER: String,
    pub EXTENSION_PROPERTIES: String,
    pub AD_MOB_APP_ID: String,
    pub CURRENT_PLATFORM: String,
    pub PLATFORMS: String,
    pub OBJECT_GROUPS: String,
    pub RESOURCES: String,
    pub OBJECTS: String,
    pub VARIABLES: String,
    pub LAYOUTS: String,
    pub EXTERNAL_EVENTS: String,
    pub EVENTS_FUNCTIONS_EXTENSIONS: String,
    pub EXTERNAL_LAYOUTS: String,
    pub EXTERNAL_SOURCE_FILES: String,
    pub ACTIONS: String,
    pub TYPE: String,
    pub VALUE: String,
    pub PARAMETERS: String,
    pub PLAY_SOUND: String,
    pub PLAY_SOUND_CANAL: String,
    pub DEFAULT: String,
    pub TAGS: String,
    pub EFFECTS: String,
    pub BEHAVIORS: String,
    pub COLOR: String,
    pub R: String,
    pub G: String,
    pub G_V: String,
    pub B: String,
    pub TEXT_R: String,
    pub TEXT_G: String,
    pub TEXT_B: String,
    pub COLOR_R: String,
    pub COLOR_G: String,
    pub COLOR_B: String,
    pub COMMENT: String,
    pub COMMENT2: String,
    pub TITLE: String,
    pub MANGLED_NAME: String,
    pub GRID: String,
    pub GRID_ALPHA: String,
    pub GRID_COLOR: String,
    pub GRID_HEIGHT: String,
    pub GRID_OFFSET_X: String,
    pub GRID_OFFSET_Y: String,
    pub GRID_TYPE: String,
    pub GRID_WIDTH: String,
    pub SNAP: String,
    pub WINDOW_MASK: String,
    pub ZOOM_FACTOR: String,
    pub STANDARD_SORT_METHOD: String,
    pub STOP_SOUNDS_ON_STARTUP: String,
    pub DISABLE_INPUT_WHEN_NOT_FOCUSED: String,
    pub EDITOR_SETTINGS: String,
    pub EVENTS: String,
    pub INSTANCES: String,
    pub LAYERS: String,
    pub VISIBILITY: String,
    pub IS_LIGHTING_LAYER: String,
    pub FOLLOW_BASE_LAYER_CAMERA: String,
    pub AMBIENT_LIGHT_COLOR_R: String,
    pub AMBIENT_LIGHT_COLOR_G: String,
    pub AMBIENT_LIGHT_COLOR_B: String,
    pub CAMERAS: String,
    pub DEFAULT_SIZE: String,
    pub DEFAULT_VIEWPORT: String,
    pub WIDTH: String,
    pub HEIGHT: String,
    pub VIEWPORT_LEFT: String,
    pub VIEWPORT_TOP: String,
    pub VIEWPORT_RIGHT: String,
    pub VIEWPORT_BOTTOM: String,
    pub BEHAVIORS_SHARED_DATA: String,
    pub X: String,
    pub Y: String,
    pub ANGLE: String,
    pub Z_ORDER: String,
    pub LAYER: String,
    pub CUSTOM_SIZE: String,
    pub PERSISTED_UUID: String,
    pub INITIAL_VARIABLE: String,
    pub NUMBER_PROPERTIES: String,
    pub STRING_PROPERTIES: String,
    pub CHILDREN: String,
    pub ITERABLE_VARIABLE_NAME: String,
    pub VALUE_ITERATOR_VARIABLE_NAME: String,
    pub KEY_ITERATOR_VARIABLE_NAME: String,
    pub CONDITIIONS: String,
    pub SOURCE: String,
    pub CREATION_TIME: String,
    pub REPEAT_EXPRESSION: String,
    pub TARGET: String,
    pub INCLUDE: String,
    pub INCLUDE_CONFIG: String,
    pub EVENTS_GROUP: String,
    pub INFINITE_LOOP_WARNING: String,
    pub WHILE_CONDITIONS: String,
    pub EFFECT_TYPE: String,
    pub DOUBLE_PARAMETERS: String,
    pub STRING_PARAMETERS: String,
    pub BOOLEAN_PARAMETERS: String,
    pub ASSOCIATED_LAYOUT: String,
    pub RESOURCE_FOLDERS: String,
    pub METADATA: String,
    pub ORIGIN: String,
    pub IDENTIFIER: String,
    pub USER_ADDED: String,
    pub FILE: String,
    pub DISABLE_PRELOAD: String,
    pub PRELOAD_AS_MUSIC: String,
    pub PRELOAD_AS_SOUND: String,
    pub ALWAYS_LOADED: String,
    pub SMOOTHED: String,
    pub TEXTURE: String,
    pub ANIMATIONS: String,
    pub USE_MULTIPLE_DIRECTIONS: String,
    pub CONTENT: String,
    pub TILEMAP_JSON_FILE: String,
    pub TILESET_JSON_FILE: String,
    pub TILEMAP_ATLAS_IMAGE: String,
    pub DISPLAY_MODE: String,
    pub LAYER_INDEX: String,
    pub LEVEL_INDEX: String,
    pub ANIMATION_SPEED_SCALE: String,
    pub ANIMATION_FPS: String,
    pub DIRECTIONS: String,
    pub LOOPING: String,
    pub TIME_BETWEEN_FRAMES: String,
    pub HAS_CUSTOM_COLLISION_MASK: String,
    pub IMAGE: String,
    pub POINTS: String,
    pub ORIGIN_POINTS: String,
    pub CENTER_POINTS: String,
    pub CUSTOM_COLLISION_MASK: String,
    pub SPRITE: String,
    pub SPRITES: String,
    pub AUTOMATIC: String,
}

pub static GDProjectStrings_instance: crate::JavaStatic<Option<Rc<RefCell<GDProjectStrings>>>> = crate::JavaStatic::new(|| GDProjectStrings::new());

impl GDProjectStrings {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            GAME: String::new(),
            GD_VERSION: String::new(),
            MAJOR: String::new(),
            MINOR: String::new(),
            BUILD: String::new(),
            REVISION: String::new(),
            PROPERTIES: String::new(),
            NAME: String::new(),
            VERSION: String::new(),
            WINDOW_WIDTH: String::new(),
            WINDOW_HEIGHT: String::new(),
            MAX_FPS: String::new(),
            MIN_FPS: String::new(),
            VERTICAL_SYNC: String::new(),
            SCALE_MODE: String::new(),
            ADAPT_GAME_RESOLUTION_AT_RUNTIME: String::new(),
            SIZE_ON_STARTUP_MODE: String::new(),
            PROJECT_UUID: String::new(),
            AUTHOR: String::new(),
            PACKAGE_NAME: String::new(),
            ORIENTATION: String::new(),
            FOLDER_PROJECT: String::new(),
            LATEST_COMPILATION_DIRECTORY: String::new(),
            PLATFORM_SPECIFIC_ASSETS: String::new(),
            LOADING_SCREEN: String::new(),
            USE_EXTERNAL_SOURCE_FILES: String::new(),
            USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER: String::new(),
            EXTENSION_PROPERTIES: String::new(),
            AD_MOB_APP_ID: String::new(),
            CURRENT_PLATFORM: String::new(),
            PLATFORMS: String::new(),
            OBJECT_GROUPS: String::new(),
            RESOURCES: String::new(),
            OBJECTS: String::new(),
            VARIABLES: String::new(),
            LAYOUTS: String::new(),
            EXTERNAL_EVENTS: String::new(),
            EVENTS_FUNCTIONS_EXTENSIONS: String::new(),
            EXTERNAL_LAYOUTS: String::new(),
            EXTERNAL_SOURCE_FILES: String::new(),
            ACTIONS: String::new(),
            TYPE: String::new(),
            VALUE: String::new(),
            PARAMETERS: String::new(),
            PLAY_SOUND: String::new(),
            PLAY_SOUND_CANAL: String::new(),
            DEFAULT: String::new(),
            TAGS: String::new(),
            EFFECTS: String::new(),
            BEHAVIORS: String::new(),
            COLOR: String::new(),
            R: String::new(),
            G: String::new(),
            G_V: String::new(),
            B: String::new(),
            TEXT_R: String::new(),
            TEXT_G: String::new(),
            TEXT_B: String::new(),
            COLOR_R: String::new(),
            COLOR_G: String::new(),
            COLOR_B: String::new(),
            COMMENT: String::new(),
            COMMENT2: String::new(),
            TITLE: String::new(),
            MANGLED_NAME: String::new(),
            GRID: String::new(),
            GRID_ALPHA: String::new(),
            GRID_COLOR: String::new(),
            GRID_HEIGHT: String::new(),
            GRID_OFFSET_X: String::new(),
            GRID_OFFSET_Y: String::new(),
            GRID_TYPE: String::new(),
            GRID_WIDTH: String::new(),
            SNAP: String::new(),
            WINDOW_MASK: String::new(),
            ZOOM_FACTOR: String::new(),
            STANDARD_SORT_METHOD: String::new(),
            STOP_SOUNDS_ON_STARTUP: String::new(),
            DISABLE_INPUT_WHEN_NOT_FOCUSED: String::new(),
            EDITOR_SETTINGS: String::new(),
            EVENTS: String::new(),
            INSTANCES: String::new(),
            LAYERS: String::new(),
            VISIBILITY: String::new(),
            IS_LIGHTING_LAYER: String::new(),
            FOLLOW_BASE_LAYER_CAMERA: String::new(),
            AMBIENT_LIGHT_COLOR_R: String::new(),
            AMBIENT_LIGHT_COLOR_G: String::new(),
            AMBIENT_LIGHT_COLOR_B: String::new(),
            CAMERAS: String::new(),
            DEFAULT_SIZE: String::new(),
            DEFAULT_VIEWPORT: String::new(),
            WIDTH: String::new(),
            HEIGHT: String::new(),
            VIEWPORT_LEFT: String::new(),
            VIEWPORT_TOP: String::new(),
            VIEWPORT_RIGHT: String::new(),
            VIEWPORT_BOTTOM: String::new(),
            BEHAVIORS_SHARED_DATA: String::new(),
            X: String::new(),
            Y: String::new(),
            ANGLE: String::new(),
            Z_ORDER: String::new(),
            LAYER: String::new(),
            CUSTOM_SIZE: String::new(),
            PERSISTED_UUID: String::new(),
            INITIAL_VARIABLE: String::new(),
            NUMBER_PROPERTIES: String::new(),
            STRING_PROPERTIES: String::new(),
            CHILDREN: String::new(),
            ITERABLE_VARIABLE_NAME: String::new(),
            VALUE_ITERATOR_VARIABLE_NAME: String::new(),
            KEY_ITERATOR_VARIABLE_NAME: String::new(),
            CONDITIIONS: String::new(),
            SOURCE: String::new(),
            CREATION_TIME: String::new(),
            REPEAT_EXPRESSION: String::new(),
            TARGET: String::new(),
            INCLUDE: String::new(),
            INCLUDE_CONFIG: String::new(),
            EVENTS_GROUP: String::new(),
            INFINITE_LOOP_WARNING: String::new(),
            WHILE_CONDITIONS: String::new(),
            EFFECT_TYPE: String::new(),
            DOUBLE_PARAMETERS: String::new(),
            STRING_PARAMETERS: String::new(),
            BOOLEAN_PARAMETERS: String::new(),
            ASSOCIATED_LAYOUT: String::new(),
            RESOURCE_FOLDERS: String::new(),
            METADATA: String::new(),
            ORIGIN: String::new(),
            IDENTIFIER: String::new(),
            USER_ADDED: String::new(),
            FILE: String::new(),
            DISABLE_PRELOAD: String::new(),
            PRELOAD_AS_MUSIC: String::new(),
            PRELOAD_AS_SOUND: String::new(),
            ALWAYS_LOADED: String::new(),
            SMOOTHED: String::new(),
            TEXTURE: String::new(),
            ANIMATIONS: String::new(),
            USE_MULTIPLE_DIRECTIONS: String::new(),
            CONTENT: String::new(),
            TILEMAP_JSON_FILE: String::new(),
            TILESET_JSON_FILE: String::new(),
            TILEMAP_ATLAS_IMAGE: String::new(),
            DISPLAY_MODE: String::new(),
            LAYER_INDEX: String::new(),
            LEVEL_INDEX: String::new(),
            ANIMATION_SPEED_SCALE: String::new(),
            ANIMATION_FPS: String::new(),
            DIRECTIONS: String::new(),
            LOOPING: String::new(),
            TIME_BETWEEN_FRAMES: String::new(),
            HAS_CUSTOM_COLLISION_MASK: String::new(),
            IMAGE: String::new(),
            POINTS: String::new(),
            ORIGIN_POINTS: String::new(),
            CENTER_POINTS: String::new(),
            CUSTOM_COLLISION_MASK: String::new(),
            SPRITE: String::new(),
            SPRITES: String::new(),
            AUTOMATIC: String::new(),
        };
        this.GAME = String::from("game");
        this.GD_VERSION = String::from("gdVersion");
        this.MAJOR = String::from("major");
        this.MINOR = String::from("minor");
        this.BUILD = String::from("build");
        this.REVISION = String::from("revision");
        this.PROPERTIES = String::from("properties");
        this.NAME = String::from("name");
        this.VERSION = String::from("version");
        this.WINDOW_WIDTH = String::from("windowWidth");
        this.WINDOW_HEIGHT = String::from("windowHeight");
        this.MAX_FPS = String::from("maxFPS");
        this.MIN_FPS = String::from("minFPS");
        this.VERTICAL_SYNC = String::from("verticalSync");
        this.SCALE_MODE = String::from("scaleMode");
        this.ADAPT_GAME_RESOLUTION_AT_RUNTIME = String::from("adaptGameResolutionAtRuntime");
        this.SIZE_ON_STARTUP_MODE = String::from("sizeOnStartupMode");
        this.PROJECT_UUID = String::from("projectUuid");
        this.AUTHOR = String::from("author");
        this.PACKAGE_NAME = String::from("packageName");
        this.ORIENTATION = String::from("orientation");
        this.FOLDER_PROJECT = String::from("folderProject");
        this.LATEST_COMPILATION_DIRECTORY = String::from("latestCompilationDirectory");
        this.PLATFORM_SPECIFIC_ASSETS = String::from("platformSpecificAssets");
        this.LOADING_SCREEN = String::from("loadingScreen");
        this.USE_EXTERNAL_SOURCE_FILES = String::from("useExternalSourceFiles");
        this.USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER = String::from("useDeprecatedZeroAsDefaultZOrder");
        this.EXTENSION_PROPERTIES = String::from("extensionProperties");
        this.AD_MOB_APP_ID = String::from("adMobAppId");
        this.CURRENT_PLATFORM = String::from("currentPlatform");
        this.PLATFORMS = String::from("platforms");
        this.OBJECT_GROUPS = String::from("objectsGroups");
        this.RESOURCES = String::from("resources");
        this.OBJECTS = String::from("objects");
        this.VARIABLES = String::from("variables");
        this.LAYOUTS = String::from("layouts");
        this.EXTERNAL_EVENTS = String::from("externalEvents");
        this.EVENTS_FUNCTIONS_EXTENSIONS = String::from("eventsFunctionsExtensions");
        this.EXTERNAL_LAYOUTS = String::from("externalLayouts");
        this.EXTERNAL_SOURCE_FILES = String::from("externalSourceFiles");
        this.ACTIONS = String::from("actions");
        this.TYPE = String::from("type");
        this.VALUE = String::from("value");
        this.PARAMETERS = String::from("parameters");
        this.PLAY_SOUND = String::from("PlaySound");
        this.PLAY_SOUND_CANAL = String::from("PlaySoundCanal");
        this.DEFAULT = String::from("default");
        this.TAGS = String::from("tags");
        this.EFFECTS = String::from("effects");
        this.BEHAVIORS = String::from("behaviors");
        this.COLOR = String::from("color");
        this.R = String::from("r");
        this.G = String::from("g");
        this.G_V = String::from("v");
        this.B = String::from("b");
        this.TEXT_R = String::from("textR");
        this.TEXT_G = String::from("textG");
        this.TEXT_B = String::from("textB");
        this.COLOR_R = String::from("colorR");
        this.COLOR_G = String::from("colorG");
        this.COLOR_B = String::from("colorB");
        this.COMMENT = String::from("comment");
        this.COMMENT2 = String::from("comment2");
        this.TITLE = String::from("title");
        this.MANGLED_NAME = String::from("mangledName");
        this.GRID = String::from("grid");
        this.GRID_ALPHA = String::from("gridAlpha");
        this.GRID_COLOR = String::from("gridColor");
        this.GRID_HEIGHT = String::from("gridHeight");
        this.GRID_OFFSET_X = String::from("gridOffsetX");
        this.GRID_OFFSET_Y = String::from("gridOffsetY");
        this.GRID_TYPE = String::from("gridType");
        this.GRID_WIDTH = String::from("gridWidth");
        this.SNAP = String::from("snap");
        this.WINDOW_MASK = String::from("windowMask");
        this.ZOOM_FACTOR = String::from("zoomFactor");
        this.STANDARD_SORT_METHOD = String::from("standardSortMethod");
        this.STOP_SOUNDS_ON_STARTUP = String::from("stopSoundsOnStartup");
        this.DISABLE_INPUT_WHEN_NOT_FOCUSED = String::from("disableInputWhenNotFocused");
        this.EDITOR_SETTINGS = String::from("uiSettings");
        this.EVENTS = String::from("events");
        this.INSTANCES = String::from("instances");
        this.LAYERS = String::from("layers");
        this.VISIBILITY = String::from("visibility");
        this.IS_LIGHTING_LAYER = String::from("isLightingLayer");
        this.FOLLOW_BASE_LAYER_CAMERA = String::from("followBaseLayerCamera");
        this.AMBIENT_LIGHT_COLOR_R = String::from("ambientLightColorR");
        this.AMBIENT_LIGHT_COLOR_G = String::from("ambientLightColorG");
        this.AMBIENT_LIGHT_COLOR_B = String::from("ambientLightColorB");
        this.CAMERAS = String::from("cameras");
        this.DEFAULT_SIZE = String::from("defaultSize");
        this.DEFAULT_VIEWPORT = String::from("defaultViewport");
        this.WIDTH = String::from("width");
        this.HEIGHT = String::from("height");
        this.VIEWPORT_LEFT = String::from("viewportLeft");
        this.VIEWPORT_TOP = String::from("viewportTop");
        this.VIEWPORT_RIGHT = String::from("viewportRight");
        this.VIEWPORT_BOTTOM = String::from("viewportBottom");
        this.BEHAVIORS_SHARED_DATA = String::from("behaviorsSharedData");
        this.X = String::from("x");
        this.Y = String::from("y");
        this.ANGLE = String::from("angle");
        this.Z_ORDER = String::from("zOrder");
        this.LAYER = String::from("layer");
        this.CUSTOM_SIZE = String::from("customSize");
        this.PERSISTED_UUID = String::from("persistentUuid");
        this.INITIAL_VARIABLE = String::from("initialVariables");
        this.NUMBER_PROPERTIES = String::from("numberProperties");
        this.STRING_PROPERTIES = String::from("stringProperties");
        this.CHILDREN = String::from("children");
        this.ITERABLE_VARIABLE_NAME = String::from("iterableVariableName");
        this.VALUE_ITERATOR_VARIABLE_NAME = String::from("valueIteratorVariableName");
        this.KEY_ITERATOR_VARIABLE_NAME = String::from("keyIteratorVariableName");
        this.CONDITIIONS = String::from("conditions");
        this.SOURCE = String::from("source");
        this.CREATION_TIME = String::from("creationTime");
        this.REPEAT_EXPRESSION = String::from("repeatExpression");
        this.TARGET = String::from("target");
        this.INCLUDE = String::from("include");
        this.INCLUDE_CONFIG = String::from("includeConfig");
        this.EVENTS_GROUP = String::from("eventsGroup");
        this.INFINITE_LOOP_WARNING = String::from("infiniteLoopWarning");
        this.WHILE_CONDITIONS = String::from("whileConditions");
        this.EFFECT_TYPE = String::from("effectType");
        this.DOUBLE_PARAMETERS = String::from("doubleParameters");
        this.STRING_PARAMETERS = String::from("stringParameters");
        this.BOOLEAN_PARAMETERS = String::from("booleanParameters");
        this.ASSOCIATED_LAYOUT = String::from("associatedLayout");
        this.RESOURCE_FOLDERS = String::from("resourceFolders");
        this.METADATA = String::from("metadata");
        this.ORIGIN = String::from("origin");
        this.IDENTIFIER = String::from("identifier");
        this.USER_ADDED = String::from("userAdded");
        this.FILE = String::from("file");
        this.DISABLE_PRELOAD = String::from("disablePreload");
        this.PRELOAD_AS_MUSIC = String::from("preloadAsMusic");
        this.PRELOAD_AS_SOUND = String::from("preloadAsSound");
        this.ALWAYS_LOADED = String::from("alwaysLoaded");
        this.SMOOTHED = String::from("smoothed");
        this.TEXTURE = String::from("texture");
        this.ANIMATIONS = String::from("animations");
        this.USE_MULTIPLE_DIRECTIONS = String::from("useMultipleDirections");
        this.CONTENT = String::from("content");
        this.TILEMAP_JSON_FILE = String::from("tilemapJsonFile");
        this.TILESET_JSON_FILE = String::from("tilesetJsonFile");
        this.TILEMAP_ATLAS_IMAGE = String::from("tilemapAtlasImage");
        this.DISPLAY_MODE = String::from("displayMode");
        this.LAYER_INDEX = String::from("layerIndex");
        this.LEVEL_INDEX = String::from("levelIndex");
        this.ANIMATION_SPEED_SCALE = String::from("animationSpeedScale");
        this.ANIMATION_FPS = String::from("animationFps");
        this.DIRECTIONS = String::from("directions");
        this.LOOPING = String::from("looping");
        this.TIME_BETWEEN_FRAMES = String::from("timeBetweenFrames");
        this.HAS_CUSTOM_COLLISION_MASK = String::from("hasCustomCollisionMask");
        this.IMAGE = String::from("image");
        this.POINTS = String::from("points");
        this.ORIGIN_POINTS = String::from("originPoint");
        this.CENTER_POINTS = String::from("centerPoint");
        this.CUSTOM_COLLISION_MASK = String::from("customCollisionMask");
        this.SPRITE = String::from("Sprite");
        this.SPRITES = String::from("sprites");
        this.AUTOMATIC = String::from("automatic");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDProjectStrings>>> {
        return GDProjectStrings_instance.with(Clone::clone).clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            GAME: String::new(),
            GD_VERSION: String::new(),
            MAJOR: String::new(),
            MINOR: String::new(),
            BUILD: String::new(),
            REVISION: String::new(),
            PROPERTIES: String::new(),
            NAME: String::new(),
            VERSION: String::new(),
            WINDOW_WIDTH: String::new(),
            WINDOW_HEIGHT: String::new(),
            MAX_FPS: String::new(),
            MIN_FPS: String::new(),
            VERTICAL_SYNC: String::new(),
            SCALE_MODE: String::new(),
            ADAPT_GAME_RESOLUTION_AT_RUNTIME: String::new(),
            SIZE_ON_STARTUP_MODE: String::new(),
            PROJECT_UUID: String::new(),
            AUTHOR: String::new(),
            PACKAGE_NAME: String::new(),
            ORIENTATION: String::new(),
            FOLDER_PROJECT: String::new(),
            LATEST_COMPILATION_DIRECTORY: String::new(),
            PLATFORM_SPECIFIC_ASSETS: String::new(),
            LOADING_SCREEN: String::new(),
            USE_EXTERNAL_SOURCE_FILES: String::new(),
            USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER: String::new(),
            EXTENSION_PROPERTIES: String::new(),
            AD_MOB_APP_ID: String::new(),
            CURRENT_PLATFORM: String::new(),
            PLATFORMS: String::new(),
            OBJECT_GROUPS: String::new(),
            RESOURCES: String::new(),
            OBJECTS: String::new(),
            VARIABLES: String::new(),
            LAYOUTS: String::new(),
            EXTERNAL_EVENTS: String::new(),
            EVENTS_FUNCTIONS_EXTENSIONS: String::new(),
            EXTERNAL_LAYOUTS: String::new(),
            EXTERNAL_SOURCE_FILES: String::new(),
            ACTIONS: String::new(),
            TYPE: String::new(),
            VALUE: String::new(),
            PARAMETERS: String::new(),
            PLAY_SOUND: String::new(),
            PLAY_SOUND_CANAL: String::new(),
            DEFAULT: String::new(),
            TAGS: String::new(),
            EFFECTS: String::new(),
            BEHAVIORS: String::new(),
            COLOR: String::new(),
            R: String::new(),
            G: String::new(),
            G_V: String::new(),
            B: String::new(),
            TEXT_R: String::new(),
            TEXT_G: String::new(),
            TEXT_B: String::new(),
            COLOR_R: String::new(),
            COLOR_G: String::new(),
            COLOR_B: String::new(),
            COMMENT: String::new(),
            COMMENT2: String::new(),
            TITLE: String::new(),
            MANGLED_NAME: String::new(),
            GRID: String::new(),
            GRID_ALPHA: String::new(),
            GRID_COLOR: String::new(),
            GRID_HEIGHT: String::new(),
            GRID_OFFSET_X: String::new(),
            GRID_OFFSET_Y: String::new(),
            GRID_TYPE: String::new(),
            GRID_WIDTH: String::new(),
            SNAP: String::new(),
            WINDOW_MASK: String::new(),
            ZOOM_FACTOR: String::new(),
            STANDARD_SORT_METHOD: String::new(),
            STOP_SOUNDS_ON_STARTUP: String::new(),
            DISABLE_INPUT_WHEN_NOT_FOCUSED: String::new(),
            EDITOR_SETTINGS: String::new(),
            EVENTS: String::new(),
            INSTANCES: String::new(),
            LAYERS: String::new(),
            VISIBILITY: String::new(),
            IS_LIGHTING_LAYER: String::new(),
            FOLLOW_BASE_LAYER_CAMERA: String::new(),
            AMBIENT_LIGHT_COLOR_R: String::new(),
            AMBIENT_LIGHT_COLOR_G: String::new(),
            AMBIENT_LIGHT_COLOR_B: String::new(),
            CAMERAS: String::new(),
            DEFAULT_SIZE: String::new(),
            DEFAULT_VIEWPORT: String::new(),
            WIDTH: String::new(),
            HEIGHT: String::new(),
            VIEWPORT_LEFT: String::new(),
            VIEWPORT_TOP: String::new(),
            VIEWPORT_RIGHT: String::new(),
            VIEWPORT_BOTTOM: String::new(),
            BEHAVIORS_SHARED_DATA: String::new(),
            X: String::new(),
            Y: String::new(),
            ANGLE: String::new(),
            Z_ORDER: String::new(),
            LAYER: String::new(),
            CUSTOM_SIZE: String::new(),
            PERSISTED_UUID: String::new(),
            INITIAL_VARIABLE: String::new(),
            NUMBER_PROPERTIES: String::new(),
            STRING_PROPERTIES: String::new(),
            CHILDREN: String::new(),
            ITERABLE_VARIABLE_NAME: String::new(),
            VALUE_ITERATOR_VARIABLE_NAME: String::new(),
            KEY_ITERATOR_VARIABLE_NAME: String::new(),
            CONDITIIONS: String::new(),
            SOURCE: String::new(),
            CREATION_TIME: String::new(),
            REPEAT_EXPRESSION: String::new(),
            TARGET: String::new(),
            INCLUDE: String::new(),
            INCLUDE_CONFIG: String::new(),
            EVENTS_GROUP: String::new(),
            INFINITE_LOOP_WARNING: String::new(),
            WHILE_CONDITIONS: String::new(),
            EFFECT_TYPE: String::new(),
            DOUBLE_PARAMETERS: String::new(),
            STRING_PARAMETERS: String::new(),
            BOOLEAN_PARAMETERS: String::new(),
            ASSOCIATED_LAYOUT: String::new(),
            RESOURCE_FOLDERS: String::new(),
            METADATA: String::new(),
            ORIGIN: String::new(),
            IDENTIFIER: String::new(),
            USER_ADDED: String::new(),
            FILE: String::new(),
            DISABLE_PRELOAD: String::new(),
            PRELOAD_AS_MUSIC: String::new(),
            PRELOAD_AS_SOUND: String::new(),
            ALWAYS_LOADED: String::new(),
            SMOOTHED: String::new(),
            TEXTURE: String::new(),
            ANIMATIONS: String::new(),
            USE_MULTIPLE_DIRECTIONS: String::new(),
            CONTENT: String::new(),
            TILEMAP_JSON_FILE: String::new(),
            TILESET_JSON_FILE: String::new(),
            TILEMAP_ATLAS_IMAGE: String::new(),
            DISPLAY_MODE: String::new(),
            LAYER_INDEX: String::new(),
            LEVEL_INDEX: String::new(),
            ANIMATION_SPEED_SCALE: String::new(),
            ANIMATION_FPS: String::new(),
            DIRECTIONS: String::new(),
            LOOPING: String::new(),
            TIME_BETWEEN_FRAMES: String::new(),
            HAS_CUSTOM_COLLISION_MASK: String::new(),
            IMAGE: String::new(),
            POINTS: String::new(),
            ORIGIN_POINTS: String::new(),
            CENTER_POINTS: String::new(),
            CUSTOM_COLLISION_MASK: String::new(),
            SPRITE: String::new(),
            SPRITES: String::new(),
            AUTOMATIC: String::new(),
        }
    }
}


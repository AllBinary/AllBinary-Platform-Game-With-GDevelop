#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

mutable struct GDProjectStrings <: JObject
    GAME::Any
    GD_VERSION::Any
    MAJOR::Any
    MINOR::Any
    BUILD::Any
    REVISION::Any
    PROPERTIES::Any
    NAME::Any
    VERSION::Any
    WINDOW_WIDTH::Any
    WINDOW_HEIGHT::Any
    MAX_FPS::Any
    MIN_FPS::Any
    VERTICAL_SYNC::Any
    SCALE_MODE::Any
    ADAPT_GAME_RESOLUTION_AT_RUNTIME::Any
    SIZE_ON_STARTUP_MODE::Any
    PROJECT_UUID::Any
    AUTHOR::Any
    PACKAGE_NAME::Any
    ORIENTATION::Any
    FOLDER_PROJECT::Any
    LATEST_COMPILATION_DIRECTORY::Any
    PLATFORM_SPECIFIC_ASSETS::Any
    LOADING_SCREEN::Any
    USE_EXTERNAL_SOURCE_FILES::Any
    USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER::Any
    EXTENSION_PROPERTIES::Any
    AD_MOB_APP_ID::Any
    CURRENT_PLATFORM::Any
    PLATFORMS::Any
    OBJECT_GROUPS::Any
    RESOURCES::Any
    OBJECTS::Any
    VARIABLES::Any
    LAYOUTS::Any
    EXTERNAL_EVENTS::Any
    EVENTS_FUNCTIONS_EXTENSIONS::Any
    EXTERNAL_LAYOUTS::Any
    EXTERNAL_SOURCE_FILES::Any
    ACTIONS::Any
    TYPE::Any
    VALUE::Any
    PARAMETERS::Any
    PLAY_SOUND::Any
    PLAY_SOUND_CANAL::Any
    DEFAULT::Any
    TAGS::Any
    EFFECTS::Any
    BEHAVIORS::Any
    COLOR::Any
    R::Any
    G::Any
    G_V::Any
    B::Any
    TEXT_R::Any
    TEXT_G::Any
    TEXT_B::Any
    COLOR_R::Any
    COLOR_G::Any
    COLOR_B::Any
    COMMENT::Any
    COMMENT2::Any
    TITLE::Any
    MANGLED_NAME::Any
    GRID::Any
    GRID_ALPHA::Any
    GRID_COLOR::Any
    GRID_HEIGHT::Any
    GRID_OFFSET_X::Any
    GRID_OFFSET_Y::Any
    GRID_TYPE::Any
    GRID_WIDTH::Any
    SNAP::Any
    WINDOW_MASK::Any
    ZOOM_FACTOR::Any
    STANDARD_SORT_METHOD::Any
    STOP_SOUNDS_ON_STARTUP::Any
    DISABLE_INPUT_WHEN_NOT_FOCUSED::Any
    EDITOR_SETTINGS::Any
    EVENTS::Any
    INSTANCES::Any
    LAYERS::Any
    VISIBILITY::Any
    IS_LIGHTING_LAYER::Any
    FOLLOW_BASE_LAYER_CAMERA::Any
    AMBIENT_LIGHT_COLOR_R::Any
    AMBIENT_LIGHT_COLOR_G::Any
    AMBIENT_LIGHT_COLOR_B::Any
    CAMERAS::Any
    DEFAULT_SIZE::Any
    DEFAULT_VIEWPORT::Any
    WIDTH::Any
    HEIGHT::Any
    VIEWPORT_LEFT::Any
    VIEWPORT_TOP::Any
    VIEWPORT_RIGHT::Any
    VIEWPORT_BOTTOM::Any
    BEHAVIORS_SHARED_DATA::Any
    X::Any
    Y::Any
    ANGLE::Any
    Z_ORDER::Any
    LAYER::Any
    CUSTOM_SIZE::Any
    PERSISTED_UUID::Any
    INITIAL_VARIABLE::Any
    NUMBER_PROPERTIES::Any
    STRING_PROPERTIES::Any
    CHILDREN::Any
    ITERABLE_VARIABLE_NAME::Any
    VALUE_ITERATOR_VARIABLE_NAME::Any
    KEY_ITERATOR_VARIABLE_NAME::Any
    CONDITIIONS::Any
    SOURCE::Any
    CREATION_TIME::Any
    REPEAT_EXPRESSION::Any
    TARGET::Any
    INCLUDE::Any
    INCLUDE_CONFIG::Any
    EVENTS_GROUP::Any
    INFINITE_LOOP_WARNING::Any
    WHILE_CONDITIONS::Any
    EFFECT_TYPE::Any
    DOUBLE_PARAMETERS::Any
    STRING_PARAMETERS::Any
    BOOLEAN_PARAMETERS::Any
    ASSOCIATED_LAYOUT::Any
    RESOURCE_FOLDERS::Any
    METADATA::Any
    ORIGIN::Any
    IDENTIFIER::Any
    USER_ADDED::Any
    FILE::Any
    DISABLE_PRELOAD::Any
    PRELOAD_AS_MUSIC::Any
    PRELOAD_AS_SOUND::Any
    ALWAYS_LOADED::Any
    SMOOTHED::Any
    TEXTURE::Any
    ANIMATIONS::Any
    USE_MULTIPLE_DIRECTIONS::Any
    CONTENT::Any
    TILEMAP_JSON_FILE::Any
    TILESET_JSON_FILE::Any
    TILEMAP_ATLAS_IMAGE::Any
    DISPLAY_MODE::Any
    LAYER_INDEX::Any
    LEVEL_INDEX::Any
    ANIMATION_SPEED_SCALE::Any
    ANIMATION_FPS::Any
    DIRECTIONS::Any
    LOOPING::Any
    TIME_BETWEEN_FRAMES::Any
    HAS_CUSTOM_COLLISION_MASK::Any
    IMAGE::Any
    POINTS::Any
    ORIGIN_POINTS::Any
    CENTER_POINTS::Any
    CUSTOM_COLLISION_MASK::Any
    SPRITE::Any
    SPRITES::Any
    AUTOMATIC::Any
    GDProjectStrings() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const GDProjectStrings_instanceValue = Ref{Any}(nothing)
const GDProjectStrings_instanceSet = Ref(false)
function staticGet_instance(::Type{GDProjectStrings})
    if !GDProjectStrings_instanceSet[]
        GDProjectStrings_instanceSet[] = true
        GDProjectStrings_instanceValue[] = AllBinary.newGDProjectStrings()
    end
    GDProjectStrings_instanceValue[]
end
function staticSet_instance(::Type{GDProjectStrings}, value)
    GDProjectStrings_instanceSet[] = true
    GDProjectStrings_instanceValue[] = value
end

function initFieldsGDProjectStrings(this::GDProjectStrings)
    this.GAME = "game"
    this.GD_VERSION = "gdVersion"
    this.MAJOR = "major"
    this.MINOR = "minor"
    this.BUILD = "build"
    this.REVISION = "revision"
    this.PROPERTIES = "properties"
    this.NAME = "name"
    this.VERSION = "version"
    this.WINDOW_WIDTH = "windowWidth"
    this.WINDOW_HEIGHT = "windowHeight"
    this.MAX_FPS = "maxFPS"
    this.MIN_FPS = "minFPS"
    this.VERTICAL_SYNC = "verticalSync"
    this.SCALE_MODE = "scaleMode"
    this.ADAPT_GAME_RESOLUTION_AT_RUNTIME = "adaptGameResolutionAtRuntime"
    this.SIZE_ON_STARTUP_MODE = "sizeOnStartupMode"
    this.PROJECT_UUID = "projectUuid"
    this.AUTHOR = "author"
    this.PACKAGE_NAME = "packageName"
    this.ORIENTATION = "orientation"
    this.FOLDER_PROJECT = "folderProject"
    this.LATEST_COMPILATION_DIRECTORY = "latestCompilationDirectory"
    this.PLATFORM_SPECIFIC_ASSETS = "platformSpecificAssets"
    this.LOADING_SCREEN = "loadingScreen"
    this.USE_EXTERNAL_SOURCE_FILES = "useExternalSourceFiles"
    this.USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER = "useDeprecatedZeroAsDefaultZOrder"
    this.EXTENSION_PROPERTIES = "extensionProperties"
    this.AD_MOB_APP_ID = "adMobAppId"
    this.CURRENT_PLATFORM = "currentPlatform"
    this.PLATFORMS = "platforms"
    this.OBJECT_GROUPS = "objectsGroups"
    this.RESOURCES = "resources"
    this.OBJECTS = "objects"
    this.VARIABLES = "variables"
    this.LAYOUTS = "layouts"
    this.EXTERNAL_EVENTS = "externalEvents"
    this.EVENTS_FUNCTIONS_EXTENSIONS = "eventsFunctionsExtensions"
    this.EXTERNAL_LAYOUTS = "externalLayouts"
    this.EXTERNAL_SOURCE_FILES = "externalSourceFiles"
    this.ACTIONS = "actions"
    this.TYPE = "type"
    this.VALUE = "value"
    this.PARAMETERS = "parameters"
    this.PLAY_SOUND = "PlaySound"
    this.PLAY_SOUND_CANAL = "PlaySoundCanal"
    this.DEFAULT = "default"
    this.TAGS = "tags"
    this.EFFECTS = "effects"
    this.BEHAVIORS = "behaviors"
    this.COLOR = "color"
    this.R = "r"
    this.G = "g"
    this.G_V = "v"
    this.B = "b"
    this.TEXT_R = "textR"
    this.TEXT_G = "textG"
    this.TEXT_B = "textB"
    this.COLOR_R = "colorR"
    this.COLOR_G = "colorG"
    this.COLOR_B = "colorB"
    this.COMMENT = "comment"
    this.COMMENT2 = "comment2"
    this.TITLE = "title"
    this.MANGLED_NAME = "mangledName"
    this.GRID = "grid"
    this.GRID_ALPHA = "gridAlpha"
    this.GRID_COLOR = "gridColor"
    this.GRID_HEIGHT = "gridHeight"
    this.GRID_OFFSET_X = "gridOffsetX"
    this.GRID_OFFSET_Y = "gridOffsetY"
    this.GRID_TYPE = "gridType"
    this.GRID_WIDTH = "gridWidth"
    this.SNAP = "snap"
    this.WINDOW_MASK = "windowMask"
    this.ZOOM_FACTOR = "zoomFactor"
    this.STANDARD_SORT_METHOD = "standardSortMethod"
    this.STOP_SOUNDS_ON_STARTUP = "stopSoundsOnStartup"
    this.DISABLE_INPUT_WHEN_NOT_FOCUSED = "disableInputWhenNotFocused"
    this.EDITOR_SETTINGS = "uiSettings"
    this.EVENTS = "events"
    this.INSTANCES = "instances"
    this.LAYERS = "layers"
    this.VISIBILITY = "visibility"
    this.IS_LIGHTING_LAYER = "isLightingLayer"
    this.FOLLOW_BASE_LAYER_CAMERA = "followBaseLayerCamera"
    this.AMBIENT_LIGHT_COLOR_R = "ambientLightColorR"
    this.AMBIENT_LIGHT_COLOR_G = "ambientLightColorG"
    this.AMBIENT_LIGHT_COLOR_B = "ambientLightColorB"
    this.CAMERAS = "cameras"
    this.DEFAULT_SIZE = "defaultSize"
    this.DEFAULT_VIEWPORT = "defaultViewport"
    this.WIDTH = "width"
    this.HEIGHT = "height"
    this.VIEWPORT_LEFT = "viewportLeft"
    this.VIEWPORT_TOP = "viewportTop"
    this.VIEWPORT_RIGHT = "viewportRight"
    this.VIEWPORT_BOTTOM = "viewportBottom"
    this.BEHAVIORS_SHARED_DATA = "behaviorsSharedData"
    this.X = "x"
    this.Y = "y"
    this.ANGLE = "angle"
    this.Z_ORDER = "zOrder"
    this.LAYER = "layer"
    this.CUSTOM_SIZE = "customSize"
    this.PERSISTED_UUID = "persistentUuid"
    this.INITIAL_VARIABLE = "initialVariables"
    this.NUMBER_PROPERTIES = "numberProperties"
    this.STRING_PROPERTIES = "stringProperties"
    this.CHILDREN = "children"
    this.ITERABLE_VARIABLE_NAME = "iterableVariableName"
    this.VALUE_ITERATOR_VARIABLE_NAME = "valueIteratorVariableName"
    this.KEY_ITERATOR_VARIABLE_NAME = "keyIteratorVariableName"
    this.CONDITIIONS = "conditions"
    this.SOURCE = "source"
    this.CREATION_TIME = "creationTime"
    this.REPEAT_EXPRESSION = "repeatExpression"
    this.TARGET = "target"
    this.INCLUDE = "include"
    this.INCLUDE_CONFIG = "includeConfig"
    this.EVENTS_GROUP = "eventsGroup"
    this.INFINITE_LOOP_WARNING = "infiniteLoopWarning"
    this.WHILE_CONDITIONS = "whileConditions"
    this.EFFECT_TYPE = "effectType"
    this.DOUBLE_PARAMETERS = "doubleParameters"
    this.STRING_PARAMETERS = "stringParameters"
    this.BOOLEAN_PARAMETERS = "booleanParameters"
    this.ASSOCIATED_LAYOUT = "associatedLayout"
    this.RESOURCE_FOLDERS = "resourceFolders"
    this.METADATA = "metadata"
    this.ORIGIN = "origin"
    this.IDENTIFIER = "identifier"
    this.USER_ADDED = "userAdded"
    this.FILE = "file"
    this.DISABLE_PRELOAD = "disablePreload"
    this.PRELOAD_AS_MUSIC = "preloadAsMusic"
    this.PRELOAD_AS_SOUND = "preloadAsSound"
    this.ALWAYS_LOADED = "alwaysLoaded"
    this.SMOOTHED = "smoothed"
    this.TEXTURE = "texture"
    this.ANIMATIONS = "animations"
    this.USE_MULTIPLE_DIRECTIONS = "useMultipleDirections"
    this.CONTENT = "content"
    this.TILEMAP_JSON_FILE = "tilemapJsonFile"
    this.TILESET_JSON_FILE = "tilesetJsonFile"
    this.TILEMAP_ATLAS_IMAGE = "tilemapAtlasImage"
    this.DISPLAY_MODE = "displayMode"
    this.LAYER_INDEX = "layerIndex"
    this.LEVEL_INDEX = "levelIndex"
    this.ANIMATION_SPEED_SCALE = "animationSpeedScale"
    this.ANIMATION_FPS = "animationFps"
    this.DIRECTIONS = "directions"
    this.LOOPING = "looping"
    this.TIME_BETWEEN_FRAMES = "timeBetweenFrames"
    this.HAS_CUSTOM_COLLISION_MASK = "hasCustomCollisionMask"
    this.IMAGE = "image"
    this.POINTS = "points"
    this.ORIGIN_POINTS = "originPoint"
    this.CENTER_POINTS = "centerPoint"
    this.CUSTOM_COLLISION_MASK = "customCollisionMask"
    this.SPRITE = "Sprite"
    this.SPRITES = "sprites"
    this.AUTOMATIC = "automatic"
    nothing
end

function initGDProjectStrings(this::GDProjectStrings)
    initFieldsGDProjectStrings(this)
end

function newGDProjectStrings()
    this = GDProjectStrings()
    initGDProjectStrings(this)
    this
end


function getInstance(::Type{GDProjectStrings})
        return staticGet_instance(GDProjectStrings)
end


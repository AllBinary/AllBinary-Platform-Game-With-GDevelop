-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDProjectStrings = {}
package.loaded["org.allbinary.gdevelop.json.GDProjectStrings"] = GDProjectStrings

require("java.lang.String")
local function java_lazy(name)
    local module
    return setmetatable({}, {__jmodule = name,
        __index = function(_, key) module = module or require(name) return module[key] end,
        __newindex = function(_, key, value) module = module or require(name) module[key] = value end})
end
local function java_real(class)
    local metatable = type(class) == "table" and getmetatable(class)
    if metatable and rawget(metatable, "__jmodule") then return require(metatable.__jmodule) end
    return class
end


local function java_idiv(a, b)
    local q = a / b
    if q < 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_int(value)
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value < 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

-- class table GDProjectStrings is declared before the requires
GDProjectStrings.__index = GDProjectStrings
GDProjectStrings.className = "GDProjectStrings"
GDProjectStrings.javaClassName = "org.allbinary.gdevelop.json.GDProjectStrings"

function GDProjectStrings:_init_fields()
    self.GAME = "game"
    self.GD_VERSION = "gdVersion"
    self.MAJOR = "major"
    self.MINOR = "minor"
    self.BUILD = "build"
    self.REVISION = "revision"
    self.PROPERTIES = "properties"
    self.NAME = "name"
    self.VERSION = "version"
    self.WINDOW_WIDTH = "windowWidth"
    self.WINDOW_HEIGHT = "windowHeight"
    self.MAX_FPS = "maxFPS"
    self.MIN_FPS = "minFPS"
    self.VERTICAL_SYNC = "verticalSync"
    self.SCALE_MODE = "scaleMode"
    self.ADAPT_GAME_RESOLUTION_AT_RUNTIME = "adaptGameResolutionAtRuntime"
    self.SIZE_ON_STARTUP_MODE = "sizeOnStartupMode"
    self.PROJECT_UUID = "projectUuid"
    self.AUTHOR = "author"
    self.PACKAGE_NAME = "packageName"
    self.ORIENTATION = "orientation"
    self.FOLDER_PROJECT = "folderProject"
    self.LATEST_COMPILATION_DIRECTORY = "latestCompilationDirectory"
    self.PLATFORM_SPECIFIC_ASSETS = "platformSpecificAssets"
    self.LOADING_SCREEN = "loadingScreen"
    self.USE_EXTERNAL_SOURCE_FILES = "useExternalSourceFiles"
    self.USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER = "useDeprecatedZeroAsDefaultZOrder"
    self.EXTENSION_PROPERTIES = "extensionProperties"
    self.AD_MOB_APP_ID = "adMobAppId"
    self.CURRENT_PLATFORM = "currentPlatform"
    self.PLATFORMS = "platforms"
    self.OBJECT_GROUPS = "objectsGroups"
    self.RESOURCES = "resources"
    self.OBJECTS = "objects"
    self.VARIABLES = "variables"
    self.LAYOUTS = "layouts"
    self.EXTERNAL_EVENTS = "externalEvents"
    self.EVENTS_FUNCTIONS_EXTENSIONS = "eventsFunctionsExtensions"
    self.EXTERNAL_LAYOUTS = "externalLayouts"
    self.EXTERNAL_SOURCE_FILES = "externalSourceFiles"
    self.ACTIONS = "actions"
    self.TYPE = "type"
    self.VALUE = "value"
    self.PARAMETERS = "parameters"
    self.PLAY_SOUND = "PlaySound"
    self.PLAY_SOUND_CANAL = "PlaySoundCanal"
    self.DEFAULT = "default"
    self.TAGS = "tags"
    self.EFFECTS = "effects"
    self.BEHAVIORS = "behaviors"
    self.COLOR = "color"
    self.R = "r"
    self.G = "g"
    self.G_V = "v"
    self.B = "b"
    self.TEXT_R = "textR"
    self.TEXT_G = "textG"
    self.TEXT_B = "textB"
    self.COLOR_R = "colorR"
    self.COLOR_G = "colorG"
    self.COLOR_B = "colorB"
    self.COMMENT = "comment"
    self.COMMENT2 = "comment2"
    self.TITLE = "title"
    self.MANGLED_NAME = "mangledName"
    self.GRID = "grid"
    self.GRID_ALPHA = "gridAlpha"
    self.GRID_COLOR = "gridColor"
    self.GRID_HEIGHT = "gridHeight"
    self.GRID_OFFSET_X = "gridOffsetX"
    self.GRID_OFFSET_Y = "gridOffsetY"
    self.GRID_TYPE = "gridType"
    self.GRID_WIDTH = "gridWidth"
    self.SNAP = "snap"
    self.WINDOW_MASK = "windowMask"
    self.ZOOM_FACTOR = "zoomFactor"
    self.STANDARD_SORT_METHOD = "standardSortMethod"
    self.STOP_SOUNDS_ON_STARTUP = "stopSoundsOnStartup"
    self.DISABLE_INPUT_WHEN_NOT_FOCUSED = "disableInputWhenNotFocused"
    self.EDITOR_SETTINGS = "uiSettings"
    self.EVENTS = "events"
    self.INSTANCES = "instances"
    self.LAYERS = "layers"
    self.VISIBILITY = "visibility"
    self.IS_LIGHTING_LAYER = "isLightingLayer"
    self.FOLLOW_BASE_LAYER_CAMERA = "followBaseLayerCamera"
    self.AMBIENT_LIGHT_COLOR_R = "ambientLightColorR"
    self.AMBIENT_LIGHT_COLOR_G = "ambientLightColorG"
    self.AMBIENT_LIGHT_COLOR_B = "ambientLightColorB"
    self.CAMERAS = "cameras"
    self.DEFAULT_SIZE = "defaultSize"
    self.DEFAULT_VIEWPORT = "defaultViewport"
    self.WIDTH = "width"
    self.HEIGHT = "height"
    self.VIEWPORT_LEFT = "viewportLeft"
    self.VIEWPORT_TOP = "viewportTop"
    self.VIEWPORT_RIGHT = "viewportRight"
    self.VIEWPORT_BOTTOM = "viewportBottom"
    self.BEHAVIORS_SHARED_DATA = "behaviorsSharedData"
    self.X = "x"
    self.Y = "y"
    self.ANGLE = "angle"
    self.Z_ORDER = "zOrder"
    self.LAYER = "layer"
    self.CUSTOM_SIZE = "customSize"
    self.PERSISTED_UUID = "persistentUuid"
    self.INITIAL_VARIABLE = "initialVariables"
    self.NUMBER_PROPERTIES = "numberProperties"
    self.STRING_PROPERTIES = "stringProperties"
    self.CHILDREN = "children"
    self.ITERABLE_VARIABLE_NAME = "iterableVariableName"
    self.VALUE_ITERATOR_VARIABLE_NAME = "valueIteratorVariableName"
    self.KEY_ITERATOR_VARIABLE_NAME = "keyIteratorVariableName"
    self.CONDITIIONS = "conditions"
    self.SOURCE = "source"
    self.CREATION_TIME = "creationTime"
    self.REPEAT_EXPRESSION = "repeatExpression"
    self.TARGET = "target"
    self.INCLUDE = "include"
    self.INCLUDE_CONFIG = "includeConfig"
    self.EVENTS_GROUP = "eventsGroup"
    self.INFINITE_LOOP_WARNING = "infiniteLoopWarning"
    self.WHILE_CONDITIONS = "whileConditions"
    self.EFFECT_TYPE = "effectType"
    self.DOUBLE_PARAMETERS = "doubleParameters"
    self.STRING_PARAMETERS = "stringParameters"
    self.BOOLEAN_PARAMETERS = "booleanParameters"
    self.ASSOCIATED_LAYOUT = "associatedLayout"
    self.RESOURCE_FOLDERS = "resourceFolders"
    self.METADATA = "metadata"
    self.ORIGIN = "origin"
    self.IDENTIFIER = "identifier"
    self.USER_ADDED = "userAdded"
    self.FILE = "file"
    self.DISABLE_PRELOAD = "disablePreload"
    self.PRELOAD_AS_MUSIC = "preloadAsMusic"
    self.PRELOAD_AS_SOUND = "preloadAsSound"
    self.ALWAYS_LOADED = "alwaysLoaded"
    self.SMOOTHED = "smoothed"
    self.TEXTURE = "texture"
    self.ANIMATIONS = "animations"
    self.USE_MULTIPLE_DIRECTIONS = "useMultipleDirections"
    self.CONTENT = "content"
    self.TILEMAP_JSON_FILE = "tilemapJsonFile"
    self.TILESET_JSON_FILE = "tilesetJsonFile"
    self.TILEMAP_ATLAS_IMAGE = "tilemapAtlasImage"
    self.DISPLAY_MODE = "displayMode"
    self.LAYER_INDEX = "layerIndex"
    self.LEVEL_INDEX = "levelIndex"
    self.ANIMATION_SPEED_SCALE = "animationSpeedScale"
    self.ANIMATION_FPS = "animationFps"
    self.DIRECTIONS = "directions"
    self.LOOPING = "looping"
    self.TIME_BETWEEN_FRAMES = "timeBetweenFrames"
    self.HAS_CUSTOM_COLLISION_MASK = "hasCustomCollisionMask"
    self.IMAGE = "image"
    self.POINTS = "points"
    self.ORIGIN_POINTS = "originPoint"
    self.CENTER_POINTS = "centerPoint"
    self.CUSTOM_COLLISION_MASK = "customCollisionMask"
    self.SPRITE = "Sprite"
    self.SPRITES = "sprites"
    self.AUTOMATIC = "automatic"
end

function GDProjectStrings._jinit(self)
    GDProjectStrings._init_fields(self)
    return self
end

function GDProjectStrings.new()
    return GDProjectStrings._jinit(setmetatable({}, GDProjectStrings))
end


function GDProjectStrings.getInstance()
        return GDProjectStrings.instance_f
end

GDProjectStrings.instance_f = GDProjectStrings.new()

return GDProjectStrings


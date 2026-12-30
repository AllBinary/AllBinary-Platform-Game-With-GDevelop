/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDProjectStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDProjectStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDProjectStrings;
    private static function get_instance() : GDProjectStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDProjectStrings
    #else
    private static final instance : GDProjectStrings = new GDProjectStrings()
    #end
    ;
    public static function getInstance() : GDProjectStrings {
        return GDProjectStrings.instance;
    }

    public final GAME : String = "game";
    public final GD_VERSION : String = "gdVersion";
    public final MAJOR : String = "major";
    public final MINOR : String = "minor";
    public final BUILD : String = "build";
    public final REVISION : String = "revision";
    public final PROPERTIES : String = "properties";
    public final NAME : String = "name";
    public final VERSION : String = "version";
    public final WINDOW_WIDTH : String = "windowWidth";
    public final WINDOW_HEIGHT : String = "windowHeight";
    public final MAX_FPS : String = "maxFPS";
    public final MIN_FPS : String = "minFPS";
    public final VERTICAL_SYNC : String = "verticalSync";
    public final SCALE_MODE : String = "scaleMode";
    public final ADAPT_GAME_RESOLUTION_AT_RUNTIME : String = "adaptGameResolutionAtRuntime";
    public final SIZE_ON_STARTUP_MODE : String = "sizeOnStartupMode";
    public final PROJECT_UUID : String = "projectUuid";
    public final AUTHOR : String = "author";
    public final PACKAGE_NAME : String = "packageName";
    public final ORIENTATION : String = "orientation";
    public final FOLDER_PROJECT : String = "folderProject";
    public final LATEST_COMPILATION_DIRECTORY : String = "latestCompilationDirectory";
    public final PLATFORM_SPECIFIC_ASSETS : String = "platformSpecificAssets";
    public final LOADING_SCREEN : String = "loadingScreen";
    public final USE_EXTERNAL_SOURCE_FILES : String = "useExternalSourceFiles";
    public final USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER : String = "useDeprecatedZeroAsDefaultZOrder";
    public final EXTENSION_PROPERTIES : String = "extensionProperties";
    public final AD_MOB_APP_ID : String = "adMobAppId";
    public final CURRENT_PLATFORM : String = "currentPlatform";
    public final PLATFORMS : String = "platforms";
    public final OBJECT_GROUPS : String = "objectsGroups";
    public final RESOURCES : String = "resources";
    public final OBJECTS : String = "objects";
    public final VARIABLES : String = "variables";
    public final LAYOUTS : String = "layouts";
    public final EXTERNAL_EVENTS : String = "externalEvents";
    public final EVENTS_FUNCTIONS_EXTENSIONS : String = "eventsFunctionsExtensions";
    public final EXTERNAL_LAYOUTS : String = "externalLayouts";
    public final EXTERNAL_SOURCE_FILES : String = "externalSourceFiles";
    public final ACTIONS : String = "actions";
    public final TYPE : String = "type";
    public final VALUE : String = "value";
    public final PARAMETERS : String = "parameters";
    public final PLAY_SOUND : String = "PlaySound";
    public final PLAY_SOUND_CANAL : String = "PlaySoundCanal";
    public final DEFAULT : String = "default";
    public final TAGS : String = "tags";
    public final EFFECTS : String = "effects";
    public final BEHAVIORS : String = "behaviors";
    public final COLOR : String = "color";
    public final R : String = "r";
    public final G : String = "g";
    public final G_V : String = "v";
    public final B : String = "b";
    public final TEXT_R : String = "textR";
    public final TEXT_G : String = "textG";
    public final TEXT_B : String = "textB";
    public final COLOR_R : String = "colorR";
    public final COLOR_G : String = "colorG";
    public final COLOR_B : String = "colorB";
    public final COMMENT : String = "comment";
    public final COMMENT2 : String = "comment2";
    public final TITLE : String = "title";
    public final MANGLED_NAME : String = "mangledName";
    public final GRID : String = "grid";
    public final GRID_ALPHA : String = "gridAlpha";
    public final GRID_COLOR : String = "gridColor";
    public final GRID_HEIGHT : String = "gridHeight";
    public final GRID_OFFSET_X : String = "gridOffsetX";
    public final GRID_OFFSET_Y : String = "gridOffsetY";
    public final GRID_TYPE : String = "gridType";
    public final GRID_WIDTH : String = "gridWidth";
    public final SNAP : String = "snap";
    public final WINDOW_MASK : String = "windowMask";
    public final ZOOM_FACTOR : String = "zoomFactor";
    public final STANDARD_SORT_METHOD : String = "standardSortMethod";
    public final STOP_SOUNDS_ON_STARTUP : String = "stopSoundsOnStartup";
    public final DISABLE_INPUT_WHEN_NOT_FOCUSED : String = "disableInputWhenNotFocused";
    public final EDITOR_SETTINGS : String = "uiSettings";
    public final EVENTS : String = "events";
    public final INSTANCES : String = "instances";
    public final LAYERS : String = "layers";
    public final VISIBILITY : String = "visibility";
    public final IS_LIGHTING_LAYER : String = "isLightingLayer";
    public final FOLLOW_BASE_LAYER_CAMERA : String = "followBaseLayerCamera";
    public final AMBIENT_LIGHT_COLOR_R : String = "ambientLightColorR";
    public final AMBIENT_LIGHT_COLOR_G : String = "ambientLightColorG";
    public final AMBIENT_LIGHT_COLOR_B : String = "ambientLightColorB";
    public final CAMERAS : String = "cameras";
    public final DEFAULT_SIZE : String = "defaultSize";
    public final DEFAULT_VIEWPORT : String = "defaultViewport";
    public final WIDTH : String = "width";
    public final HEIGHT : String = "height";
    public final VIEWPORT_LEFT : String = "viewportLeft";
    public final VIEWPORT_TOP : String = "viewportTop";
    public final VIEWPORT_RIGHT : String = "viewportRight";
    public final VIEWPORT_BOTTOM : String = "viewportBottom";
    public final BEHAVIORS_SHARED_DATA : String = "behaviorsSharedData";
    public final X : String = "x";
    public final Y : String = "y";
    public final ANGLE : String = "angle";
    public final Z_ORDER : String = "zOrder";
    public final LAYER : String = "layer";
    public final CUSTOM_SIZE : String = "customSize";
    public final PERSISTED_UUID : String = "persistentUuid";
    public final INITIAL_VARIABLE : String = "initialVariables";
    public final NUMBER_PROPERTIES : String = "numberProperties";
    public final STRING_PROPERTIES : String = "stringProperties";
    public final CHILDREN : String = "children";
    public final ITERABLE_VARIABLE_NAME : String = "iterableVariableName";
    public final VALUE_ITERATOR_VARIABLE_NAME : String = "valueIteratorVariableName";
    public final KEY_ITERATOR_VARIABLE_NAME : String = "keyIteratorVariableName";
    public final CONDITIIONS : String = "conditions";
    public final SOURCE : String = "source";
    public final CREATION_TIME : String = "creationTime";
    public final REPEAT_EXPRESSION : String = "repeatExpression";
    public final TARGET : String = "target";
    public final INCLUDE : String = "include";
    public final INCLUDE_CONFIG : String = "includeConfig";
    public final EVENTS_GROUP : String = "eventsGroup";
    public final INFINITE_LOOP_WARNING : String = "infiniteLoopWarning";
    public final WHILE_CONDITIONS : String = "whileConditions";
    public final EFFECT_TYPE : String = "effectType";
    public final DOUBLE_PARAMETERS : String = "doubleParameters";
    public final STRING_PARAMETERS : String = "stringParameters";
    public final BOOLEAN_PARAMETERS : String = "booleanParameters";
    public final ASSOCIATED_LAYOUT : String = "associatedLayout";
    public final RESOURCE_FOLDERS : String = "resourceFolders";
    public final METADATA : String = "metadata";
    public final ORIGIN : String = "origin";
    public final IDENTIFIER : String = "identifier";
    public final USER_ADDED : String = "userAdded";
    public final FILE : String = "file";
    public final DISABLE_PRELOAD : String = "disablePreload";
    public final PRELOAD_AS_MUSIC : String = "preloadAsMusic";
    public final PRELOAD_AS_SOUND : String = "preloadAsSound";
    public final ALWAYS_LOADED : String = "alwaysLoaded";
    public final SMOOTHED : String = "smoothed";
    public final TEXTURE : String = "texture";
    public final ANIMATIONS : String = "animations";
    public final USE_MULTIPLE_DIRECTIONS : String = "useMultipleDirections";
    public final CONTENT : String = "content";
    public final TILEMAP_JSON_FILE : String = "tilemapJsonFile";
    public final TILESET_JSON_FILE : String = "tilesetJsonFile";
    public final TILEMAP_ATLAS_IMAGE : String = "tilemapAtlasImage";
    public final DISPLAY_MODE : String = "displayMode";
    public final LAYER_INDEX : String = "layerIndex";
    public final LEVEL_INDEX : String = "levelIndex";
    public final ANIMATION_SPEED_SCALE : String = "animationSpeedScale";
    public final ANIMATION_FPS : String = "animationFps";
    public final DIRECTIONS : String = "directions";
    public final LOOPING : String = "looping";
    public final TIME_BETWEEN_FRAMES : String = "timeBetweenFrames";
    public final HAS_CUSTOM_COLLISION_MASK : String = "hasCustomCollisionMask";
    public final IMAGE : String = "image";
    public final POINTS : String = "points";
    public final ORIGIN_POINTS : String = "originPoint";
    public final CENTER_POINTS : String = "centerPoint";
    public final CUSTOM_COLLISION_MASK : String = "customCollisionMask";
    public final SPRITE : String = "Sprite";
    public final SPRITES : String = "sprites";
    public final AUTOMATIC : String = "automatic";
    public function new() {
    }
}


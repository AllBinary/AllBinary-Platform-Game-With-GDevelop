/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json

// jclass GDProjectStrings extends Object
// jfield GDProjectStrings GAME GD_VERSION MAJOR MINOR BUILD REVISION PROPERTIES NAME VERSION WINDOW_WIDTH WINDOW_HEIGHT MAX_FPS MIN_FPS VERTICAL_SYNC SCALE_MODE ADAPT_GAME_RESOLUTION_AT_RUNTIME SIZE_ON_STARTUP_MODE PROJECT_UUID AUTHOR PACKAGE_NAME ORIENTATION FOLDER_PROJECT LATEST_COMPILATION_DIRECTORY PLATFORM_SPECIFIC_ASSETS LOADING_SCREEN USE_EXTERNAL_SOURCE_FILES USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER EXTENSION_PROPERTIES AD_MOB_APP_ID CURRENT_PLATFORM PLATFORMS OBJECT_GROUPS RESOURCES OBJECTS VARIABLES LAYOUTS EXTERNAL_EVENTS EVENTS_FUNCTIONS_EXTENSIONS EXTERNAL_LAYOUTS EXTERNAL_SOURCE_FILES ACTIONS TYPE VALUE PARAMETERS PLAY_SOUND PLAY_SOUND_CANAL DEFAULT TAGS EFFECTS BEHAVIORS COLOR R G G_V B TEXT_R TEXT_G TEXT_B COLOR_R COLOR_G COLOR_B COMMENT COMMENT2 TITLE MANGLED_NAME GRID GRID_ALPHA GRID_COLOR GRID_HEIGHT GRID_OFFSET_X GRID_OFFSET_Y GRID_TYPE GRID_WIDTH SNAP WINDOW_MASK ZOOM_FACTOR STANDARD_SORT_METHOD STOP_SOUNDS_ON_STARTUP DISABLE_INPUT_WHEN_NOT_FOCUSED EDITOR_SETTINGS EVENTS INSTANCES LAYERS VISIBILITY IS_LIGHTING_LAYER FOLLOW_BASE_LAYER_CAMERA AMBIENT_LIGHT_COLOR_R AMBIENT_LIGHT_COLOR_G AMBIENT_LIGHT_COLOR_B CAMERAS DEFAULT_SIZE DEFAULT_VIEWPORT WIDTH HEIGHT VIEWPORT_LEFT VIEWPORT_TOP VIEWPORT_RIGHT VIEWPORT_BOTTOM BEHAVIORS_SHARED_DATA X Y ANGLE Z_ORDER LAYER CUSTOM_SIZE PERSISTED_UUID INITIAL_VARIABLE NUMBER_PROPERTIES STRING_PROPERTIES CHILDREN ITERABLE_VARIABLE_NAME VALUE_ITERATOR_VARIABLE_NAME KEY_ITERATOR_VARIABLE_NAME CONDITIIONS SOURCE CREATION_TIME REPEAT_EXPRESSION TARGET INCLUDE INCLUDE_CONFIG EVENTS_GROUP INFINITE_LOOP_WARNING WHILE_CONDITIONS EFFECT_TYPE DOUBLE_PARAMETERS STRING_PARAMETERS BOOLEAN_PARAMETERS ASSOCIATED_LAYOUT RESOURCE_FOLDERS METADATA ORIGIN IDENTIFIER USER_ADDED FILE DISABLE_PRELOAD PRELOAD_AS_MUSIC PRELOAD_AS_SOUND ALWAYS_LOADED SMOOTHED TEXTURE ANIMATIONS USE_MULTIPLE_DIRECTIONS CONTENT TILEMAP_JSON_FILE TILESET_JSON_FILE TILEMAP_ATLAS_IMAGE DISPLAY_MODE LAYER_INDEX LEVEL_INDEX ANIMATION_SPEED_SCALE ANIMATION_FPS DIRECTIONS LOOPING TIME_BETWEEN_FRAMES HAS_CUSTOM_COLLISION_MASK IMAGE POINTS ORIGIN_POINTS CENTER_POINTS CUSTOM_COLLISION_MASK SPRITE SPRITES AUTOMATIC
GDProjectStrings__sinit: i64 = 0;
GDProjectStrings__sv_instance: i64 = 0;
GDProjectStrings__sget_instance :: proc() -> i64 { GDProjectStrings__clinit(); return GDProjectStrings__sv_instance; }
GDProjectStrings__sset_instance :: proc(v: i64) -> i64 { GDProjectStrings__clinit(); GDProjectStrings__sv_instance = v; return v; }
GDProjectStrings__clinit :: proc() -> i64 {
    if GDProjectStrings__sinit != 0 { return 0; }
    GDProjectStrings__sinit = 1;
    Object__clinit();
    GDProjectStrings__sv_instance = GDProjectStrings__new_0();
    return 0;
}
GDProjectStrings__initFields :: proc(this: i64) -> i64 {
    GDProjectStrings__uset_GAME(this, jr_str("game"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_GD_VERSION(this, jr_str("gdVersion"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_MAJOR(this, jr_str("major"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_MINOR(this, jr_str("minor"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_BUILD(this, jr_str("build"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_REVISION(this, jr_str("revision"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_PROPERTIES(this, jr_str("properties"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_NAME(this, jr_str("name"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_VERSION(this, jr_str("version"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_WINDOW_WIDTH(this, jr_str("windowWidth"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_WINDOW_HEIGHT(this, jr_str("windowHeight"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_MAX_FPS(this, jr_str("maxFPS"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_MIN_FPS(this, jr_str("minFPS"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_VERTICAL_SYNC(this, jr_str("verticalSync"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_SCALE_MODE(this, jr_str("scaleMode"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_ADAPT_GAME_RESOLUTION_AT_RUNTIME(this, jr_str("adaptGameResolutionAtRuntime"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_SIZE_ON_STARTUP_MODE(this, jr_str("sizeOnStartupMode"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_PROJECT_UUID(this, jr_str("projectUuid"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_AUTHOR(this, jr_str("author"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_PACKAGE_NAME(this, jr_str("packageName"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_ORIENTATION(this, jr_str("orientation"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_FOLDER_PROJECT(this, jr_str("folderProject"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_LATEST_COMPILATION_DIRECTORY(this, jr_str("latestCompilationDirectory"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_PLATFORM_SPECIFIC_ASSETS(this, jr_str("platformSpecificAssets"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_LOADING_SCREEN(this, jr_str("loadingScreen"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_USE_EXTERNAL_SOURCE_FILES(this, jr_str("useExternalSourceFiles"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER(this, jr_str("useDeprecatedZeroAsDefaultZOrder"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_EXTENSION_PROPERTIES(this, jr_str("extensionProperties"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_AD_MOB_APP_ID(this, jr_str("adMobAppId"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_CURRENT_PLATFORM(this, jr_str("currentPlatform"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_PLATFORMS(this, jr_str("platforms"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_OBJECT_GROUPS(this, jr_str("objectsGroups"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_RESOURCES(this, jr_str("resources"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_OBJECTS(this, jr_str("objects"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_VARIABLES(this, jr_str("variables"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_LAYOUTS(this, jr_str("layouts"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_EXTERNAL_EVENTS(this, jr_str("externalEvents"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_EVENTS_FUNCTIONS_EXTENSIONS(this, jr_str("eventsFunctionsExtensions"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_EXTERNAL_LAYOUTS(this, jr_str("externalLayouts"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_EXTERNAL_SOURCE_FILES(this, jr_str("externalSourceFiles"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_ACTIONS(this, jr_str("actions"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_TYPE(this, jr_str("type"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_VALUE(this, jr_str("value"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_PARAMETERS(this, jr_str("parameters"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_PLAY_SOUND(this, jr_str("PlaySound"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_PLAY_SOUND_CANAL(this, jr_str("PlaySoundCanal"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_DEFAULT(this, jr_str("default"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_TAGS(this, jr_str("tags"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_EFFECTS(this, jr_str("effects"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_BEHAVIORS(this, jr_str("behaviors"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_COLOR(this, jr_str("color"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_R(this, jr_str("r"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_G(this, jr_str("g"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_G_V(this, jr_str("v"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_B(this, jr_str("b"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_TEXT_R(this, jr_str("textR"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_TEXT_G(this, jr_str("textG"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_TEXT_B(this, jr_str("textB"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_COLOR_R(this, jr_str("colorR"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_COLOR_G(this, jr_str("colorG"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_COLOR_B(this, jr_str("colorB"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_COMMENT(this, jr_str("comment"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_COMMENT2(this, jr_str("comment2"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_TITLE(this, jr_str("title"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_MANGLED_NAME(this, jr_str("mangledName"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_GRID(this, jr_str("grid"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_GRID_ALPHA(this, jr_str("gridAlpha"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_GRID_COLOR(this, jr_str("gridColor"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_GRID_HEIGHT(this, jr_str("gridHeight"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_GRID_OFFSET_X(this, jr_str("gridOffsetX"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_GRID_OFFSET_Y(this, jr_str("gridOffsetY"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_GRID_TYPE(this, jr_str("gridType"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_GRID_WIDTH(this, jr_str("gridWidth"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_SNAP(this, jr_str("snap"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_WINDOW_MASK(this, jr_str("windowMask"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_ZOOM_FACTOR(this, jr_str("zoomFactor"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_STANDARD_SORT_METHOD(this, jr_str("standardSortMethod"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_STOP_SOUNDS_ON_STARTUP(this, jr_str("stopSoundsOnStartup"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_DISABLE_INPUT_WHEN_NOT_FOCUSED(this, jr_str("disableInputWhenNotFocused"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_EDITOR_SETTINGS(this, jr_str("uiSettings"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_EVENTS(this, jr_str("events"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_INSTANCES(this, jr_str("instances"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_LAYERS(this, jr_str("layers"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_VISIBILITY(this, jr_str("visibility"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_IS_LIGHTING_LAYER(this, jr_str("isLightingLayer"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_FOLLOW_BASE_LAYER_CAMERA(this, jr_str("followBaseLayerCamera"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_AMBIENT_LIGHT_COLOR_R(this, jr_str("ambientLightColorR"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_AMBIENT_LIGHT_COLOR_G(this, jr_str("ambientLightColorG"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_AMBIENT_LIGHT_COLOR_B(this, jr_str("ambientLightColorB"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_CAMERAS(this, jr_str("cameras"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_DEFAULT_SIZE(this, jr_str("defaultSize"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_DEFAULT_VIEWPORT(this, jr_str("defaultViewport"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_WIDTH(this, jr_str("width"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_HEIGHT(this, jr_str("height"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_VIEWPORT_LEFT(this, jr_str("viewportLeft"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_VIEWPORT_TOP(this, jr_str("viewportTop"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_VIEWPORT_RIGHT(this, jr_str("viewportRight"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_VIEWPORT_BOTTOM(this, jr_str("viewportBottom"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_BEHAVIORS_SHARED_DATA(this, jr_str("behaviorsSharedData"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_X(this, jr_str("x"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_Y(this, jr_str("y"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_ANGLE(this, jr_str("angle"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_Z_ORDER(this, jr_str("zOrder"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_LAYER(this, jr_str("layer"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_CUSTOM_SIZE(this, jr_str("customSize"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_PERSISTED_UUID(this, jr_str("persistentUuid"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_INITIAL_VARIABLE(this, jr_str("initialVariables"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_NUMBER_PROPERTIES(this, jr_str("numberProperties"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_STRING_PROPERTIES(this, jr_str("stringProperties"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_CHILDREN(this, jr_str("children"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_ITERABLE_VARIABLE_NAME(this, jr_str("iterableVariableName"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_VALUE_ITERATOR_VARIABLE_NAME(this, jr_str("valueIteratorVariableName"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_KEY_ITERATOR_VARIABLE_NAME(this, jr_str("keyIteratorVariableName"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_CONDITIIONS(this, jr_str("conditions"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_SOURCE(this, jr_str("source"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_CREATION_TIME(this, jr_str("creationTime"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_REPEAT_EXPRESSION(this, jr_str("repeatExpression"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_TARGET(this, jr_str("target"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_INCLUDE(this, jr_str("include"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_INCLUDE_CONFIG(this, jr_str("includeConfig"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_EVENTS_GROUP(this, jr_str("eventsGroup"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_INFINITE_LOOP_WARNING(this, jr_str("infiniteLoopWarning"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_WHILE_CONDITIONS(this, jr_str("whileConditions"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_EFFECT_TYPE(this, jr_str("effectType"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_DOUBLE_PARAMETERS(this, jr_str("doubleParameters"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_STRING_PARAMETERS(this, jr_str("stringParameters"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_BOOLEAN_PARAMETERS(this, jr_str("booleanParameters"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_ASSOCIATED_LAYOUT(this, jr_str("associatedLayout"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_RESOURCE_FOLDERS(this, jr_str("resourceFolders"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_METADATA(this, jr_str("metadata"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_ORIGIN(this, jr_str("origin"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_IDENTIFIER(this, jr_str("identifier"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_USER_ADDED(this, jr_str("userAdded"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_FILE(this, jr_str("file"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_DISABLE_PRELOAD(this, jr_str("disablePreload"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_PRELOAD_AS_MUSIC(this, jr_str("preloadAsMusic"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_PRELOAD_AS_SOUND(this, jr_str("preloadAsSound"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_ALWAYS_LOADED(this, jr_str("alwaysLoaded"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_SMOOTHED(this, jr_str("smoothed"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_TEXTURE(this, jr_str("texture"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_ANIMATIONS(this, jr_str("animations"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_USE_MULTIPLE_DIRECTIONS(this, jr_str("useMultipleDirections"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_CONTENT(this, jr_str("content"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_TILEMAP_JSON_FILE(this, jr_str("tilemapJsonFile"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_TILESET_JSON_FILE(this, jr_str("tilesetJsonFile"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_TILEMAP_ATLAS_IMAGE(this, jr_str("tilemapAtlasImage"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_DISPLAY_MODE(this, jr_str("displayMode"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_LAYER_INDEX(this, jr_str("layerIndex"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_LEVEL_INDEX(this, jr_str("levelIndex"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_ANIMATION_SPEED_SCALE(this, jr_str("animationSpeedScale"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_ANIMATION_FPS(this, jr_str("animationFps"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_DIRECTIONS(this, jr_str("directions"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_LOOPING(this, jr_str("looping"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_TIME_BETWEEN_FRAMES(this, jr_str("timeBetweenFrames"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_HAS_CUSTOM_COLLISION_MASK(this, jr_str("hasCustomCollisionMask"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_IMAGE(this, jr_str("image"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_POINTS(this, jr_str("points"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_ORIGIN_POINTS(this, jr_str("originPoint"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_CENTER_POINTS(this, jr_str("centerPoint"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_CUSTOM_COLLISION_MASK(this, jr_str("customCollisionMask"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_SPRITE(this, jr_str("Sprite"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_SPRITES(this, jr_str("sprites"));
    if jexc != 0 { return 0; }
    GDProjectStrings__uset_AUTOMATIC(this, jr_str("automatic"));
    if jexc != 0 { return 0; }
    return 0;
}
GDProjectStrings__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDProjectStrings__initFields(this);
}
GDProjectStrings__new_0 :: proc() -> i64 {
    GDProjectStrings__clinit();
    this := jnew(jcid_GDProjectStrings, jsize_GDProjectStrings);
    GDProjectStrings__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDProjectStrings__s_getInstance_0 :: proc() -> i64 {
    GDProjectStrings__clinit();
        { return GDProjectStrings__sget_instance(); }
    return 0;
}


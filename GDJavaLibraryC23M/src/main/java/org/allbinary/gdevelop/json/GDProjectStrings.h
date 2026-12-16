#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECTSTRINGS_H
#define ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECTSTRINGS_H
/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDProjectStrings GDProjectStrings;
struct GDProjectStrings {
    const char* GAME;
    const char* GD_VERSION;
    const char* MAJOR;
    const char* MINOR;
    const char* BUILD;
    const char* REVISION;
    const char* PROPERTIES;
    const char* NAME;
    const char* VERSION;
    const char* WINDOW_WIDTH;
    const char* WINDOW_HEIGHT;
    const char* MAX_FPS;
    const char* MIN_FPS;
    const char* VERTICAL_SYNC;
    const char* SCALE_MODE;
    const char* ADAPT_GAME_RESOLUTION_AT_RUNTIME;
    const char* SIZE_ON_STARTUP_MODE;
    const char* PROJECT_UUID;
    const char* AUTHOR;
    const char* PACKAGE_NAME;
    const char* ORIENTATION;
    const char* FOLDER_PROJECT;
    const char* LATEST_COMPILATION_DIRECTORY;
    const char* PLATFORM_SPECIFIC_ASSETS;
    const char* LOADING_SCREEN;
    const char* USE_EXTERNAL_SOURCE_FILES;
    const char* USE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER;
    const char* EXTENSION_PROPERTIES;
    const char* AD_MOB_APP_ID;
    const char* CURRENT_PLATFORM;
    const char* PLATFORMS;
    const char* OBJECT_GROUPS;
    const char* RESOURCES;
    const char* OBJECTS;
    const char* VARIABLES;
    const char* LAYOUTS;
    const char* EXTERNAL_EVENTS;
    const char* EVENTS_FUNCTIONS_EXTENSIONS;
    const char* EXTERNAL_LAYOUTS;
    const char* EXTERNAL_SOURCE_FILES;
    const char* ACTIONS;
    const char* TYPE;
    const char* VALUE;
    const char* PARAMETERS;
    const char* PLAY_SOUND;
    const char* PLAY_SOUND_CANAL;
    const char* DEFAULT;
    const char* TAGS;
    const char* EFFECTS;
    const char* BEHAVIORS;
    const char* COLOR;
    const char* R;
    const char* G;
    const char* G_V;
    const char* B;
    const char* TEXT_R;
    const char* TEXT_G;
    const char* TEXT_B;
    const char* COLOR_R;
    const char* COLOR_G;
    const char* COLOR_B;
    const char* COMMENT;
    const char* COMMENT2;
    const char* TITLE;
    const char* MANGLED_NAME;
    const char* GRID;
    const char* GRID_ALPHA;
    const char* GRID_COLOR;
    const char* GRID_HEIGHT;
    const char* GRID_OFFSET_X;
    const char* GRID_OFFSET_Y;
    const char* GRID_TYPE;
    const char* GRID_WIDTH;
    const char* SNAP;
    const char* WINDOW_MASK;
    const char* ZOOM_FACTOR;
    const char* STANDARD_SORT_METHOD;
    const char* STOP_SOUNDS_ON_STARTUP;
    const char* DISABLE_INPUT_WHEN_NOT_FOCUSED;
    const char* EDITOR_SETTINGS;
    const char* EVENTS;
    const char* INSTANCES;
    const char* LAYERS;
    const char* VISIBILITY;
    const char* IS_LIGHTING_LAYER;
    const char* FOLLOW_BASE_LAYER_CAMERA;
    const char* AMBIENT_LIGHT_COLOR_R;
    const char* AMBIENT_LIGHT_COLOR_G;
    const char* AMBIENT_LIGHT_COLOR_B;
    const char* CAMERAS;
    const char* DEFAULT_SIZE;
    const char* DEFAULT_VIEWPORT;
    const char* WIDTH;
    const char* HEIGHT;
    const char* VIEWPORT_LEFT;
    const char* VIEWPORT_TOP;
    const char* VIEWPORT_RIGHT;
    const char* VIEWPORT_BOTTOM;
    const char* BEHAVIORS_SHARED_DATA;
    const char* X;
    const char* Y;
    const char* ANGLE;
    const char* Z_ORDER;
    const char* LAYER;
    const char* CUSTOM_SIZE;
    const char* PERSISTED_UUID;
    const char* INITIAL_VARIABLE;
    const char* NUMBER_PROPERTIES;
    const char* STRING_PROPERTIES;
    const char* CHILDREN;
    const char* ITERABLE_VARIABLE_NAME;
    const char* VALUE_ITERATOR_VARIABLE_NAME;
    const char* KEY_ITERATOR_VARIABLE_NAME;
    const char* CONDITIIONS;
    const char* SOURCE;
    const char* CREATION_TIME;
    const char* REPEAT_EXPRESSION;
    const char* TARGET;
    const char* INCLUDE;
    const char* INCLUDE_CONFIG;
    const char* EVENTS_GROUP;
    const char* INFINITE_LOOP_WARNING;
    const char* WHILE_CONDITIONS;
    const char* EFFECT_TYPE;
    const char* DOUBLE_PARAMETERS;
    const char* STRING_PARAMETERS;
    const char* BOOLEAN_PARAMETERS;
    const char* ASSOCIATED_LAYOUT;
    const char* RESOURCE_FOLDERS;
    const char* METADATA;
    const char* ORIGIN;
    const char* IDENTIFIER;
    const char* USER_ADDED;
    const char* FILE;
    const char* DISABLE_PRELOAD;
    const char* PRELOAD_AS_MUSIC;
    const char* PRELOAD_AS_SOUND;
    const char* ALWAYS_LOADED;
    const char* SMOOTHED;
    const char* TEXTURE;
    const char* ANIMATIONS;
    const char* USE_MULTIPLE_DIRECTIONS;
    const char* CONTENT;
    const char* TILEMAP_JSON_FILE;
    const char* TILESET_JSON_FILE;
    const char* TILEMAP_ATLAS_IMAGE;
    const char* DISPLAY_MODE;
    const char* LAYER_INDEX;
    const char* LEVEL_INDEX;
    const char* ANIMATION_SPEED_SCALE;
    const char* ANIMATION_FPS;
    const char* DIRECTIONS;
    const char* LOOPING;
    const char* TIME_BETWEEN_FRAMES;
    const char* HAS_CUSTOM_COLLISION_MASK;
    const char* IMAGE;
    const char* POINTS;
    const char* ORIGIN_POINTS;
    const char* CENTER_POINTS;
    const char* CUSTOM_COLLISION_MASK;
    const char* SPRITE;
    const char* SPRITES;
    const char* AUTOMATIC;
};


GDProjectStrings* GDProjectStrings_new(void);
void GDProjectStrings_init(GDProjectStrings* this);

GDProjectStrings* GDProjectStrings_getInstance(void);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDProjectStrings_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDProjectStrings_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECTSTRINGS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECTSTRINGS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECTSTRINGS_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECTSTRINGS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

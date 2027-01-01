#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_H
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_H
/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDProjectStrings GDProjectStrings;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Double.h"
#include "java/lang/Number.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDContent GDContent;
struct GDContent {
    const char* tilemapJsonFile;
    const char* tilesetJsonFile;
    const char* tilemapAtlasImage;
    const char* displayMode;
    int32_t layerIndex;
    int32_t levelIndex;
    Number* animationSpeedScale;
    Number* animationFps;
    BasicArrayList* directionList;
};
extern const JavaRefs GDContent_refs;


GDContent* GDContent_new(JSONObject* jsonObject);

void GDContent_init(GDContent* this, JSONObject* jsonObject);
#define GDContent_new1 GDContent_new
#define GDContent_init1 GDContent_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDContent_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDContent_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_H_AFTER_STRUCT

#include "java/lang/Double.h"
#include "java/lang/Number.h"

#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

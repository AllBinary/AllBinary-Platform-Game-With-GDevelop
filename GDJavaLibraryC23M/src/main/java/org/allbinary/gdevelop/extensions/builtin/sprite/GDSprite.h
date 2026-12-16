#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDSPRITE_H
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDSPRITE_H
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
typedef struct GDPoint GDPoint;
typedef struct GDPolygon2d GDPolygon2d;
typedef struct GDProjectStrings GDProjectStrings;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct JSONArray JSONArray;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSprite GDSprite;
struct GDSprite {
    bool hasCustomCollisionMask;
    const char* imageAsString;
    BasicArrayList* pointList;
    GDPoint* originPoint;
    GDPoint* centerPoint;
    BasicArrayList* polygon2dList;
};


GDSprite* GDSprite_new(JSONObject* jsonObject);

void GDSprite_init(GDSprite* this, JSONObject* jsonObject);
#define GDSprite_new1 GDSprite_new
#define GDSprite_init1 GDSprite_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSprite_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSprite_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDSPRITE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDSPRITE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDSPRITE_H_AFTER_STRUCT


#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/sprite/GDPoint.h")
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDPoint.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDSPRITE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

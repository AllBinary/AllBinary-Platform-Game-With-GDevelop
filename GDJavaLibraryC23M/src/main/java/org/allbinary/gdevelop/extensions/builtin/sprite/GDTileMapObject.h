#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDTILEMAPOBJECT_H
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDTILEMAPOBJECT_H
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
typedef struct GDContent GDContent;
typedef struct GDObject GDObject;
typedef struct GDProjectStrings GDProjectStrings;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/gdevelop/json/GDObject.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDTileMapObject GDTileMapObject;
struct GDTileMapObject {
    GDObject base;
    GDContent* content;
};


GDTileMapObject* GDTileMapObject_new(const char* type, JSONObject* jsonObject);

void GDTileMapObject_init(GDTileMapObject* this, const char* type, JSONObject* jsonObject);
#define GDTileMapObject_new2 GDTileMapObject_new
#define GDTileMapObject_init2 GDTileMapObject_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDTileMapObject_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDTileMapObject_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDTILEMAPOBJECT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDTILEMAPOBJECT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDTILEMAPOBJECT_H_AFTER_STRUCT

#include "org/allbinary/gdevelop/json/GDObject.h"

#if __has_include("org/allbinary/gdevelop/extensions/builtin/sprite/GDContent.h")
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDContent.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDTILEMAPOBJECT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

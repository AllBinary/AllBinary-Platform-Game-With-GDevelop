#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOLYGON2D_H
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOLYGON2D_H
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
typedef struct PointFactory PointFactory;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct JSONArray JSONArray;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDPolygon2d GDPolygon2d;
struct GDPolygon2d {
    BasicArrayList* pointList;
};


GDPolygon2d* GDPolygon2d_new(JSONArray* jsonArray);

void GDPolygon2d_init(GDPolygon2d* this, JSONArray* jsonArray);
#define GDPolygon2d_new1 GDPolygon2d_new
#define GDPolygon2d_init1 GDPolygon2d_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPolygon2d_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPolygon2d_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOLYGON2D_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOLYGON2D_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOLYGON2D_H_AFTER_STRUCT


#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOLYGON2D_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

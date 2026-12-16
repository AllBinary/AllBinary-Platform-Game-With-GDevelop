#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOINT_H
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOINT_H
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
typedef struct LogUtil LogUtil;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDPoint GDPoint;
struct GDPoint {
    LogUtil* logUtil;
    const char* name;
    bool automatic;
    int32_t x;
    int32_t y;
};


GDPoint* GDPoint_new(JSONObject* jsonObject);

void GDPoint_init(GDPoint* this, JSONObject* jsonObject);
#define GDPoint_new1 GDPoint_new
#define GDPoint_init1 GDPoint_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPoint_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPoint_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOINT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOINT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOINT_H_AFTER_STRUCT


#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOINT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

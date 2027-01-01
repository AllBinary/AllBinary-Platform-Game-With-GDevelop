#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_H
#define ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_H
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
typedef struct GDProjectStrings GDProjectStrings;
typedef struct BasicColor BasicColor;
typedef struct BasicColorFactory BasicColorFactory;
typedef struct BasicColorUtil BasicColorUtil;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct JSONArray JSONArray;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDLayer GDLayer;
struct GDLayer {
    const char* name;
    bool isVisible;
    bool isLightingLayer;
    bool followBaseLayerCamera;
    BasicColor* ambientLightBasicColor;
    BasicArrayList* cameraList;
    BasicArrayList* effectsList;
};
extern const JavaRefs GDLayer_refs;


GDLayer* GDLayer_new(JSONObject* jsonObject);

void GDLayer_init(GDLayer* this, JSONObject* jsonObject);
#define GDLayer_new1 GDLayer_new
#define GDLayer_init1 GDLayer_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDLayer_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDLayer_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_H_AFTER_STRUCT

#include "java/lang/Integer.h"

#if __has_include("org/allbinary/graphics/color/BasicColor.h")
#include "org/allbinary/graphics/color/BasicColor.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDLAYOUT_H
#define ORG_ALLBINARY_GDEVELOP_JSON_GDLAYOUT_H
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
typedef struct GDObjectFactory GDObjectFactory;
typedef struct GDInitialInstance GDInitialInstance;
typedef struct GDVariable GDVariable;
typedef struct GDLayer GDLayer;
typedef struct GDBehavior GDBehavior;
typedef struct GDEvent GDEvent;
typedef struct GDEventFactory GDEventFactory;
typedef struct BasicColor BasicColor;
typedef struct BasicColorFactory BasicColorFactory;
typedef struct BasicColorUtil BasicColorUtil;
typedef struct CommonStrings CommonStrings;
typedef struct StringUtil StringUtil;
typedef struct LogUtil LogUtil;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct JSONArray JSONArray;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDLayout GDLayout;
struct GDLayout {
    LogUtil* logUtil;
    const char* name;
    BasicColor* basicColor;
    const char* title;
    bool standardSortMethod;
    bool stopSoundsOnStartup;
    bool disableInputWhenNotFocused;
    BasicArrayList* objectList;
    BasicArrayList* initialInstanceList;
    BasicArrayList* layerList;
    BasicArrayList* variableList;
    BasicArrayList* behaviorContentList;
    BasicArrayList* eventList;
};


GDLayout* GDLayout_new(JSONObject* jsonObject);

void GDLayout_init(GDLayout* this, JSONObject* jsonObject);
#define GDLayout_new1 GDLayout_new
#define GDLayout_init1 GDLayout_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDLayout_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDLayout_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDLAYOUT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDLAYOUT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_GDLAYOUT_H_AFTER_STRUCT


#if __has_include("org/allbinary/graphics/color/BasicColor.h")
#include "org/allbinary/graphics/color/BasicColor.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDLAYOUT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

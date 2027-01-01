#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_H
#define ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_H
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
typedef struct GDVariable GDVariable;
typedef struct ABHashMap ABHashMap;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct JSONArray JSONArray;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Double.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDInitialInstance GDInitialInstance;
struct GDInitialInstance {
    ABHashMap* numberPropertiesMap;
    ABHashMap* stringPropertiesMap;
    const char* name;
    double x;
    double y;
    double angle;
    int32_t zOrder;
    const char* layer;
    bool personalizedSize;
    double width;
    double height;
    BasicArrayList* initialVariableList;
    const char* persistentUuid;
};
extern const JavaRefs GDInitialInstance_refs;


GDInitialInstance* GDInitialInstance_new(JSONObject* jsonObject);

void GDInitialInstance_init(GDInitialInstance* this, JSONObject* jsonObject);
#define GDInitialInstance_new1 GDInitialInstance_new
#define GDInitialInstance_init1 GDInitialInstance_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInitialInstance_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInitialInstance_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_H_AFTER_STRUCT

#include "java/lang/Double.h"

#if __has_include("org/allbinary/util/ABHashMap.h")
#include "org/allbinary/util/ABHashMap.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_H
#define ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_H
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
typedef struct GDIde GDIde;
typedef struct GDResourcesManager GDResourcesManager;
typedef struct GDProjectStrings GDProjectStrings;
typedef struct GDObjectFactory GDObjectFactory;
typedef struct GDVariable GDVariable;
typedef struct GDLayout GDLayout;
typedef struct GDExternalLayout GDExternalLayout;
typedef struct PointFactory PointFactory;
typedef struct Rectangle Rectangle;
typedef struct RectangleFactory RectangleFactory;
typedef struct LogUtil LogUtil;
typedef struct StringUtil StringUtil;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct JSONArray JSONArray;
typedef struct JSONException JSONException;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDProject GDProject;
struct GDProject {
    LogUtil* logUtil;
    const char* LOAD;
    const char* OBJECTS;
    const char* VARIABLES;
    const char* LAYOUTS;
    const char* EXTERNAL_LAYOUT;
    GDIde* gdIde;
    const char* packageName;
    const char* name;
    const char* version;
    Rectangle* gameResolutionSize;
    int32_t maxFPS;
    int32_t minFPS;
    bool verticalSyncActivatedByDefault;
    const char* scaleMode;
    bool adaptGameResolutionAtRuntime;
    const char* sizeOnStartupMode;
    const char* projectUuid;
    GDResourcesManager* resourcesManager;
    BasicArrayList* objectList;
    BasicArrayList* variableList;
    BasicArrayList* layoutList;
    BasicArrayList* externalLayoutList;
};
extern const JavaRefs GDProject_refs;


GDProject* GDProject_new(void);
void GDProject_init(GDProject* this);
#define GDProject_new0 GDProject_new
#define GDProject_init0 GDProject_init

void GDProject_load(GDProject* this, JSONObject* gameAsConfiguration);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDProject_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDProject_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_H_AFTER_STRUCT


#if __has_include("org/allbinary/graphics/Rectangle.h")
#include "org/allbinary/graphics/Rectangle.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDIde.h")
#include "org/allbinary/gdevelop/json/GDIde.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDResourcesManager.h")
#include "org/allbinary/gdevelop/json/GDResourcesManager.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

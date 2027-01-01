#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_H
#define ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_H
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
typedef struct StringUtil StringUtil;
typedef struct JSONArray JSONArray;
typedef struct JSONException JSONException;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDIde GDIde;
struct GDIde {
    int32_t major;
    int32_t minor;
    int32_t build;
    int32_t revision;
    const char* author;
    const char* packageName;
    const char* orientation;
    bool folderProject;
    const char* latestCompilationDirectory;
    JSONObject* platformSpecificAssets;
    JSONObject* loadingScreen;
    JSONArray* extensionProperties;
    const char* currentPlatformName;
    JSONArray* platforms;
    JSONArray* objectsGroups;
    JSONArray* externalEvents;
    JSONArray* eventsFunctionsExtensions;
};
extern const JavaRefs GDIde_refs;


GDIde* GDIde_new(void);
void GDIde_init(GDIde* this);
#define GDIde_new0 GDIde_new
#define GDIde_init0 GDIde_init

void GDIde_load(GDIde* this, JSONObject* gameAsConfiguration);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDIde_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDIde_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_H_AFTER_STRUCT


#if __has_include("org/json/JSONArray.h")
#include "org/json/JSONArray.h"
#endif
#if __has_include("org/json/JSONObject.h")
#include "org/json/JSONObject.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

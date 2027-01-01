#ifndef ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_H
#define ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_H
/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDResource GDResource;
typedef struct GDBitmapFontResource GDBitmapFontResource;
typedef struct GDJsonResource GDJsonResource;
typedef struct GDVideoResource GDVideoResource;
typedef struct GDFontResource GDFontResource;
typedef struct GDAudioResource GDAudioResource;
typedef struct GDImageResource GDImageResource;
typedef struct CommonStrings CommonStrings;
typedef struct LogUtil LogUtil;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
// #include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDResourceFactory GDResourceFactory;
struct GDResourceFactory {
    LogUtil* logUtil;
    const char* KIND;
    const char* IMAGE;
    const char* AUDIO;
    const char* ATLAS;
    const char* SPINE;
    const char* MODEL_3D;
    const char* FONT;
    const char* VIDEO;
    const char* JSON;
    const char* BITMAP_FONT;
    const char* TILE_MAP;
    const char* TILE_SET;
};
extern const JavaRefs GDResourceFactory_refs;


GDResourceFactory* GDResourceFactory_new(void);
void GDResourceFactory_init(GDResourceFactory* this);
#define GDResourceFactory_new0 GDResourceFactory_new
#define GDResourceFactory_init0 GDResourceFactory_init

GDResourceFactory* GDResourceFactory_getInstance(void);

const char* GDResourceFactory_get(GDResourceFactory* this, const char* kind);

GDResource* GDResourceFactory_create(GDResourceFactory* this, JSONObject* jsonObject);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDResourceFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDResourceFactory_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_H_AFTER_STRUCT

// #include "org/allbinary/gdevelop/json/GDProjectStrings.h"

#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

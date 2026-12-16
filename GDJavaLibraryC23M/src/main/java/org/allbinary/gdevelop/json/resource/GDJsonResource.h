#ifndef ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDJSONRESOURCE_H
#define ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDJSONRESOURCE_H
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
typedef struct GDProjectStrings GDProjectStrings;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDJsonResource GDJsonResource;
struct GDJsonResource {
    GDResource base;
    bool disablePreload;
};


GDJsonResource* GDJsonResource_new(const char* kind, JSONObject* jsonObject);

void GDJsonResource_init(GDJsonResource* this, const char* kind, JSONObject* jsonObject);
#define GDJsonResource_new2 GDJsonResource_new
#define GDJsonResource_init2 GDJsonResource_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDJsonResource_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDJsonResource_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDJSONRESOURCE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDJSONRESOURCE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDJSONRESOURCE_H_AFTER_STRUCT

#include "org/allbinary/gdevelop/json/resource/GDResource.h"



#endif // ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDJSONRESOURCE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

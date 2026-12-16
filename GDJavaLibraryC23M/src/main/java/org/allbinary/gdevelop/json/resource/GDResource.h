#ifndef ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCE_H
#define ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCE_H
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
typedef struct GDProjectStrings GDProjectStrings;
typedef struct StringUtil StringUtil;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDResource GDResource;
struct GDResource {
    const char* kind;
    const char* name;
    const char* metadata;
    const char* originName;
    const char* originIdentifier;
    bool userAdded;
    const char* fileAsString;
};


GDResource* GDResource_new(const char* kind, JSONObject* jsonObject);

void GDResource_init(GDResource* this, const char* kind, JSONObject* jsonObject);
#define GDResource_new2 GDResource_new
#define GDResource_init2 GDResource_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDResource_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDResource_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCE_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

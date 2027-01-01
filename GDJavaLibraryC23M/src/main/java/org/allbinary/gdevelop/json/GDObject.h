#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_H
#define ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_H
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
typedef struct GDEffect GDEffect;
typedef struct GDBehavior GDBehavior;
typedef struct StringUtil StringUtil;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct JSONArray JSONArray;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDObject GDObject;
struct GDObject {
    JSONObject* jsonObject;
    const char* type;
    const char* name;
    const char* tags;
    BasicArrayList* variableList;
    BasicArrayList* effectsList;
    BasicArrayList* behaviorContentList;
};
extern const JavaRefs GDObject_refs;


GDObject* GDObject_new(const char* type, JSONObject* jsonObject);

void GDObject_init(GDObject* this, const char* type, JSONObject* jsonObject);
#define GDObject_new2 GDObject_new
#define GDObject_init2 GDObject_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDObject_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDObject_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_H_AFTER_STRUCT


#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/json/JSONObject.h")
#include "org/json/JSONObject.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

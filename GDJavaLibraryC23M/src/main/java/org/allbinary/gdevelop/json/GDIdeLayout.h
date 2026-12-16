#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDIDELAYOUT_H
#define ORG_ALLBINARY_GDEVELOP_JSON_GDIDELAYOUT_H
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
typedef struct GDEditorSettings GDEditorSettings;
typedef struct GDProjectStrings GDProjectStrings;
typedef struct JSONArray JSONArray;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDIdeLayout GDIdeLayout;
struct GDIdeLayout {
    GDEditorSettings* editorSettings;
    JSONArray* objectsGroups;
};


GDIdeLayout* GDIdeLayout_new(JSONObject* jsonObject);

void GDIdeLayout_init(GDIdeLayout* this, JSONObject* jsonObject);
#define GDIdeLayout_new1 GDIdeLayout_new
#define GDIdeLayout_init1 GDIdeLayout_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDIdeLayout_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDIdeLayout_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDIDELAYOUT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDIDELAYOUT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_GDIDELAYOUT_H_AFTER_STRUCT


#if __has_include("org/json/JSONArray.h")
#include "org/json/JSONArray.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDEditorSettings.h")
#include "org/allbinary/gdevelop/json/GDEditorSettings.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDIDELAYOUT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

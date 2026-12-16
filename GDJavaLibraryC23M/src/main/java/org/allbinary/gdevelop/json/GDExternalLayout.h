#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDEXTERNALLAYOUT_H
#define ORG_ALLBINARY_GDEVELOP_JSON_GDEXTERNALLAYOUT_H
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
typedef struct GDInitialInstance GDInitialInstance;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct JSONArray JSONArray;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDExternalLayout GDExternalLayout;
struct GDExternalLayout {
    const char* name;
    BasicArrayList* initialInstanceList;
    const char* associatedLayout;
};


GDExternalLayout* GDExternalLayout_new(JSONObject* jsonObject);

void GDExternalLayout_init(GDExternalLayout* this, JSONObject* jsonObject);
#define GDExternalLayout_new1 GDExternalLayout_new
#define GDExternalLayout_init1 GDExternalLayout_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDExternalLayout_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDExternalLayout_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDEXTERNALLAYOUT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDEXTERNALLAYOUT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_GDEXTERNALLAYOUT_H_AFTER_STRUCT


#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDEXTERNALLAYOUT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

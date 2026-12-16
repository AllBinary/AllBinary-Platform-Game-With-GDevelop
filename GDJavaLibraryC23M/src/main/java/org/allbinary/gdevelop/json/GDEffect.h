#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDEFFECT_H
#define ORG_ALLBINARY_GDEVELOP_JSON_GDEFFECT_H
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
typedef struct ABHashMap ABHashMap;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Double.h"
#include "java/lang/Boolean.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDEffect GDEffect;
struct GDEffect {
    const char* name;
    const char* effectType;
    ABHashMap* doubleParameterMap;
    ABHashMap* stringParameterMap;
    ABHashMap* booleanParameterMap;
};


GDEffect* GDEffect_new(JSONObject* jsonObject);

void GDEffect_init(GDEffect* this, JSONObject* jsonObject);
#define GDEffect_new1 GDEffect_new
#define GDEffect_init1 GDEffect_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDEffect_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDEffect_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDEFFECT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDEFFECT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_GDEFFECT_H_AFTER_STRUCT

#include "java/lang/Double.h"
#include "java/lang/Boolean.h"

#if __has_include("org/allbinary/util/ABHashMap.h")
#include "org/allbinary/util/ABHashMap.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDEFFECT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

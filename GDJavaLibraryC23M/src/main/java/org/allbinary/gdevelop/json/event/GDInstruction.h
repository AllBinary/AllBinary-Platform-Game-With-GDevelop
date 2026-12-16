#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDINSTRUCTION_H
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDINSTRUCTION_H
/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDExpression GDExpression;
typedef struct GDProjectStrings GDProjectStrings;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct JSONArray JSONArray;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDInstruction GDInstruction;
struct GDInstruction {
    const char* typeValue;
    BasicArrayList* parametersExpressionList;
};


GDInstruction* GDInstruction_new(JSONObject* jsonObject);

void GDInstruction_init(GDInstruction* this, JSONObject* jsonObject);
#define GDInstruction_new1 GDInstruction_new
#define GDInstruction_init1 GDInstruction_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstruction_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstruction_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDINSTRUCTION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDINSTRUCTION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDINSTRUCTION_H_AFTER_STRUCT


#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDINSTRUCTION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

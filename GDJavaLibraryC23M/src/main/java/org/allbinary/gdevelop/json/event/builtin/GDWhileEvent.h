#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDWHILEEVENT_H
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDWHILEEVENT_H
/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDStandardEvent GDStandardEvent;
typedef struct GDProjectStrings GDProjectStrings;
typedef struct GDInstruction GDInstruction;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct JSONObject JSONObject;
typedef struct JSONArray JSONArray;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
// #include "org/allbinary/gdevelop/json/event/GDExpression.h"
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDWhileEvent GDWhileEvent;
struct GDWhileEvent {
    GDStandardEvent base;
    BasicArrayList* whileConditionInstructionList;
    bool infiniteLoopWarning;
    bool justCreatedByTheUser;
};


GDWhileEvent* GDWhileEvent_new(const char* type, JSONObject* jsonObject);

void GDWhileEvent_init(GDWhileEvent* this, const char* type, JSONObject* jsonObject);
#define GDWhileEvent_new2 GDWhileEvent_new
#define GDWhileEvent_init2 GDWhileEvent_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDWhileEvent_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDWhileEvent_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDWHILEEVENT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDWHILEEVENT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDWHILEEVENT_H_AFTER_STRUCT

// #include "org/allbinary/gdevelop/json/event/GDExpression.h"
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"

#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDWHILEEVENT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

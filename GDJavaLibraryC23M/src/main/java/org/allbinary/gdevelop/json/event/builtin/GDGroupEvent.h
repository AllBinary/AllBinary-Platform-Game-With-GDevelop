#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDGROUPEVENT_H
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDGROUPEVENT_H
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
typedef struct GDEventFactory GDEventFactory;
typedef struct GDProjectStrings GDProjectStrings;
typedef struct GDEvent GDEvent;
typedef struct GDExpression GDExpression;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct JSONArray JSONArray;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/gdevelop/json/event/GDEvent.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGroupEvent GDGroupEvent;
struct GDGroupEvent {
    GDEvent base;
    const char* name;
    const char* source;
    int32_t creationTime;
    int32_t colorR;
    int32_t colorG;
    int32_t colorB;
    BasicArrayList* parametersExpressionList;
    BasicArrayList* eventList;
};


GDGroupEvent* GDGroupEvent_new(const char* type, JSONObject* jsonObject);

void GDGroupEvent_init(GDGroupEvent* this, const char* type, JSONObject* jsonObject);
#define GDGroupEvent_new2 GDGroupEvent_new
#define GDGroupEvent_init2 GDGroupEvent_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGroupEvent_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGroupEvent_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDGROUPEVENT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDGROUPEVENT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDGROUPEVENT_H_AFTER_STRUCT

#include "org/allbinary/gdevelop/json/event/GDEvent.h"

#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDGROUPEVENT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

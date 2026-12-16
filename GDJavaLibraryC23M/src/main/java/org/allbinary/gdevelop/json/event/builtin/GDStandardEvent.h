#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDSTANDARDEVENT_H
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDSTANDARDEVENT_H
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
typedef struct GDInstruction GDInstruction;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct JSONArray JSONArray;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/gdevelop/json/event/GDEvent.h"
// #include "org/allbinary/string/CommonStrings.h"
// #include "org/allbinary/logic/communication/log/LogUtil.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDStandardEvent GDStandardEvent;
struct GDStandardEvent {
    GDEvent base;
    BasicArrayList* conditionList;
    BasicArrayList* actionList;
    BasicArrayList* eventList;
};


GDStandardEvent* GDStandardEvent_new(const char* type, JSONObject* jsonObject);

void GDStandardEvent_init(GDStandardEvent* this, const char* type, JSONObject* jsonObject);
#define GDStandardEvent_new2 GDStandardEvent_new
#define GDStandardEvent_init2 GDStandardEvent_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDStandardEvent_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDStandardEvent_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDSTANDARDEVENT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDSTANDARDEVENT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDSTANDARDEVENT_H_AFTER_STRUCT

#include "org/allbinary/gdevelop/json/event/GDEvent.h"
// #include "org/allbinary/string/CommonStrings.h"
// #include "org/allbinary/logic/communication/log/LogUtil.h"

#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDSTANDARDEVENT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

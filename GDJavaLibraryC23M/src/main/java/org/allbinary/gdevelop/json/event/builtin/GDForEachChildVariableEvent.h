#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHCHILDVARIABLEEVENT_H
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHCHILDVARIABLEEVENT_H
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
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
// #include "org/allbinary/gdevelop/json/event/GDEvent.h"
// #include "org/allbinary/util/BasicArrayList.h"
// #include "org/json/JSONArray.h"
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDForEachChildVariableEvent GDForEachChildVariableEvent;
struct GDForEachChildVariableEvent {
    GDStandardEvent base;
    const char* valueIteratorVariableName;
    const char* keyIteratorVariableName;
    const char* iterableVariableName;
};


GDForEachChildVariableEvent* GDForEachChildVariableEvent_new(const char* type, JSONObject* jsonObject);

void GDForEachChildVariableEvent_init(GDForEachChildVariableEvent* this, const char* type, JSONObject* jsonObject);
#define GDForEachChildVariableEvent_new2 GDForEachChildVariableEvent_new
#define GDForEachChildVariableEvent_init2 GDForEachChildVariableEvent_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDForEachChildVariableEvent_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDForEachChildVariableEvent_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHCHILDVARIABLEEVENT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHCHILDVARIABLEEVENT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHCHILDVARIABLEEVENT_H_AFTER_STRUCT

// #include "org/allbinary/gdevelop/json/event/GDEvent.h"
// #include "org/allbinary/util/BasicArrayList.h"
// #include "org/json/JSONArray.h"
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"



#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHCHILDVARIABLEEVENT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

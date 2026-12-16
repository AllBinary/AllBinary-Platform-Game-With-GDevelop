#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHEVENT_H
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHEVENT_H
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
typedef struct GDExpression GDExpression;
typedef struct StringUtil StringUtil;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDForEachEvent GDForEachEvent;
struct GDForEachEvent {
    GDStandardEvent base;
    GDExpression* objectsToPickExpression;
    bool objectsToPickSelected;
};


GDForEachEvent* GDForEachEvent_new(const char* type, JSONObject* jsonObject);

void GDForEachEvent_init(GDForEachEvent* this, const char* type, JSONObject* jsonObject);
#define GDForEachEvent_new2 GDForEachEvent_new
#define GDForEachEvent_init2 GDForEachEvent_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDForEachEvent_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDForEachEvent_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHEVENT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHEVENT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHEVENT_H_AFTER_STRUCT

#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"

#if __has_include("org/allbinary/gdevelop/json/event/GDExpression.h")
#include "org/allbinary/gdevelop/json/event/GDExpression.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHEVENT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

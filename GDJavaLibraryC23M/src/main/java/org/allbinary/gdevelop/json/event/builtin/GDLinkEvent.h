#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDLINKEVENT_H
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDLINKEVENT_H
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
typedef struct GDIncludeConfigFactory GDIncludeConfigFactory;
typedef struct GDProjectStrings GDProjectStrings;
typedef struct GDEvent GDEvent;
typedef struct CommonStrings CommonStrings;
typedef struct LogUtil LogUtil;
typedef struct StringUtil StringUtil;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/gdevelop/json/event/GDEvent.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDLinkEvent GDLinkEvent;
struct GDLinkEvent {
    GDEvent base;
    LogUtil* logUtil;
    const char* target;
    int32_t includeConfig;
    const char* eventsGroupName;
    int32_t includeStart;
    int32_t includeEnd;
    bool linkWasInvalid;
};


GDLinkEvent* GDLinkEvent_new(const char* type, JSONObject* jsonObject);

void GDLinkEvent_init(GDLinkEvent* this, const char* type, JSONObject* jsonObject);
#define GDLinkEvent_new2 GDLinkEvent_new
#define GDLinkEvent_init2 GDLinkEvent_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDLinkEvent_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDLinkEvent_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDLINKEVENT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDLINKEVENT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDLINKEVENT_H_AFTER_STRUCT

#include "org/allbinary/gdevelop/json/event/GDEvent.h"

#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDLINKEVENT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

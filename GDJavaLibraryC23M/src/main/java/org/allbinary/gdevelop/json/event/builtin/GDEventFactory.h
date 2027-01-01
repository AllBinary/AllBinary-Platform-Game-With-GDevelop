#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_H
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_H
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
typedef struct GDEventTypeFactory GDEventTypeFactory;
typedef struct GDWhileEvent GDWhileEvent;
typedef struct GDStandardEvent GDStandardEvent;
typedef struct GDRepeatEvent GDRepeatEvent;
typedef struct GDLinkEvent GDLinkEvent;
typedef struct GDGroupEvent GDGroupEvent;
typedef struct GDForEachChildVariableEvent GDForEachChildVariableEvent;
typedef struct GDForEachEvent GDForEachEvent;
typedef struct GDCommentEvent GDCommentEvent;
typedef struct GDProjectStrings GDProjectStrings;
typedef struct GDEvent GDEvent;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDEventFactory GDEventFactory;
struct GDEventFactory {
    char unused;
};
extern const JavaRefs GDEventFactory_refs;


GDEventFactory* GDEventFactory_new(void);
void GDEventFactory_init(GDEventFactory* this);
#define GDEventFactory_new0 GDEventFactory_new
#define GDEventFactory_init0 GDEventFactory_init

GDEventFactory* GDEventFactory_getInstance(void);

GDEvent* GDEventFactory_create(GDEventFactory* this, JSONObject* jsonObject);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDEventFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDEventFactory_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_H_AFTER_STRUCT



#if __has_include("org/allbinary/gdevelop/json/event/GDEvent.h")
#include "org/allbinary/gdevelop/json/event/GDEvent.h"
#endif

#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

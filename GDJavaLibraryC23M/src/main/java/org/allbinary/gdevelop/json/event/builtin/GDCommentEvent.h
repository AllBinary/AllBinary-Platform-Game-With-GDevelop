#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDCOMMENTEVENT_H
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDCOMMENTEVENT_H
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
typedef struct GDProjectStrings GDProjectStrings;
typedef struct GDEvent GDEvent;
typedef struct StringUtil StringUtil;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/gdevelop/json/event/GDEvent.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDCommentEvent GDCommentEvent;
struct GDCommentEvent {
    GDEvent base;
    int32_t r;
    int32_t g;
    int32_t b;
    int32_t textR;
    int32_t textG;
    int32_t textB;
    const char* comment1;
    const char* comment2;
};


GDCommentEvent* GDCommentEvent_new(const char* type, JSONObject* jsonObject);

void GDCommentEvent_init(GDCommentEvent* this, const char* type, JSONObject* jsonObject);
#define GDCommentEvent_new2 GDCommentEvent_new
#define GDCommentEvent_init2 GDCommentEvent_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDCommentEvent_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDCommentEvent_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDCOMMENTEVENT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDCOMMENTEVENT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDCOMMENTEVENT_H_AFTER_STRUCT

#include "org/allbinary/gdevelop/json/event/GDEvent.h"



#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDCOMMENTEVENT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

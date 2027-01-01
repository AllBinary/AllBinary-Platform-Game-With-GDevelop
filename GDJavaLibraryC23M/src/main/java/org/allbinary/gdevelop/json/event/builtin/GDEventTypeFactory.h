#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_H
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_H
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
typedef struct StringUtil StringUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDEventTypeFactory GDEventTypeFactory;
struct GDEventTypeFactory {
    const char* COMMENT;
    const char* FOR_EACH;
    const char* FOR_EACH_CHILD;
    const char* GROUP;
    const char* LINK;
    const char* REPEAT;
    const char* STANDARD;
    const char* WHILE;
};
extern const JavaRefs GDEventTypeFactory_refs;


GDEventTypeFactory* GDEventTypeFactory_new(void);
void GDEventTypeFactory_init(GDEventTypeFactory* this);
#define GDEventTypeFactory_new0 GDEventTypeFactory_new
#define GDEventTypeFactory_init0 GDEventTypeFactory_init

GDEventTypeFactory* GDEventTypeFactory_getInstance(void);

const char* GDEventTypeFactory_get(GDEventTypeFactory* this, const char* type);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDEventTypeFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDEventTypeFactory_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

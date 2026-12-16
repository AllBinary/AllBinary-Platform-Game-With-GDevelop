#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDTYPEFACTORY_H
#define ORG_ALLBINARY_GDEVELOP_JSON_GDTYPEFACTORY_H
/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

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

typedef struct GDTypeFactory GDTypeFactory;
struct GDTypeFactory {
    const char* STRING;
    const char* NUMBER;
    const char* BOOLEAN;
    const char* STRUCTURE;
    const char* ARRAY;
};


GDTypeFactory* GDTypeFactory_new(void);
void GDTypeFactory_init(GDTypeFactory* this);

GDTypeFactory* GDTypeFactory_getInstance(void);

const char* GDTypeFactory_get(GDTypeFactory* this, const char* type);

bool GDTypeFactory_isPrimitive(GDTypeFactory* this, const char* type);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDTypeFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDTypeFactory_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDTYPEFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDTYPEFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_GDTYPEFACTORY_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDTYPEFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

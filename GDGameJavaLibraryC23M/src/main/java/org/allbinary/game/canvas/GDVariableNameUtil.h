#ifndef ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMEUTIL_H
#define ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMEUTIL_H
/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct NullUtil NullUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Boolean.h"
#include "java/lang/Number.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDVariableNameUtil GDVariableNameUtil;
struct GDVariableNameUtil {
    void* NOT_FOUND;
};
extern const JavaRefs GDVariableNameUtil_refs;


GDVariableNameUtil* GDVariableNameUtil_new(void);

GDVariableNameUtil* GDVariableNameUtil_getInstance(void);

void GDVariableNameUtil_init(GDVariableNameUtil* this);

int32_t GDVariableNameUtil_convert3_1(GDVariableNameUtil* this, int32_t old, void* value);

int64_t GDVariableNameUtil_convert3_2(GDVariableNameUtil* this, int64_t old, void* value);

float GDVariableNameUtil_convert3_3(GDVariableNameUtil* this, float old, void* value);

double GDVariableNameUtil_convert3_4(GDVariableNameUtil* this, double old, void* value);

bool GDVariableNameUtil_convert3_5(GDVariableNameUtil* this, bool old, void* value);

void* GDVariableNameUtil_arrayValue(GDVariableNameUtil* this, void* current, void* value);

const char* GDVariableNameUtil_convert3_6(GDVariableNameUtil* this, const char* old, void* value);
#define GDVariableNameUtil_convert(...) JAVA_OVERLOADED(GDVariableNameUtil_convert, __VA_ARGS__)
#define GDVariableNameUtil_convert3(a1, a2, a3) _Generic((a2), int32_t: GDVariableNameUtil_convert3_1, default: GDVariableNameUtil_convert3_1, long: GDVariableNameUtil_convert3_2, long long: GDVariableNameUtil_convert3_2, float: GDVariableNameUtil_convert3_3, double: GDVariableNameUtil_convert3_4, bool: GDVariableNameUtil_convert3_5, const char*: GDVariableNameUtil_convert3_6, char*: GDVariableNameUtil_convert3_6, nullptr_t: GDVariableNameUtil_convert3_6)(a1, a2, a3)
#define GDVariableNameUtil_new0 GDVariableNameUtil_new
#define GDVariableNameUtil_init0 GDVariableNameUtil_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDVariableNameUtil_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDVariableNameUtil_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMEUTIL_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMEUTIL_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMEUTIL_H_AFTER_STRUCT

#include "java/lang/Boolean.h"
#include "java/lang/Number.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMEUTIL_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

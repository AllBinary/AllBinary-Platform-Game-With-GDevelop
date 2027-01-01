#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDSTRINGS_H
#define ORG_ALLBINARY_GAME_LAYOUT_GDSTRINGS_H
/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layout

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDStrings GDStrings;
struct GDStrings {
    const char* CANVAS_NEW;
    const char* SCENE_NEW;
    const char* LONG_RUNNING_WHILE_LOOP;
};
extern const JavaRefs GDStrings_refs;


GDStrings* GDStrings_new(void);
void GDStrings_init(GDStrings* this);
#define GDStrings_new0 GDStrings_new
#define GDStrings_init0 GDStrings_init

GDStrings* GDStrings_getInstance(void);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDStrings_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDStrings_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDSTRINGS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDSTRINGS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_GDSTRINGS_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYOUT_GDSTRINGS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

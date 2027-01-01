#ifndef ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_H
#define ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_H
/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.game.configuration.persistance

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

typedef struct GDStructure GDStructure;
struct GDStructure {
    int32_t Size;
};
extern const JavaRefs GDStructure_refs;


GDStructure* GDStructure_new(void);
void GDStructure_init(GDStructure* this);
#define GDStructure_new0 GDStructure_new
#define GDStructure_init0 GDStructure_init

GDStructure* GDStructure_getInstance(void);

int32_t GDStructure_getJSONType(GDStructure* this);

const char* GDStructure_toJSONAsString(GDStructure* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDStructure_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDStructure_register(void);


#endif // ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

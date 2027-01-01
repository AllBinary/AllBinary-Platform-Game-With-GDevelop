#ifndef ORG_ALLBINARY_GAME_RESOURCE_GDGAMEJ2MERESOURCEINITIALIZATION_H
#define ORG_ALLBINARY_GAME_RESOURCE_GDGAMEJ2MERESOURCEINITIALIZATION_H
/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.resource

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDGameResourceInitialization GDGameResourceInitialization;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/init/GDGameResourceInitialization.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameJ2MEResourceInitialization GDGameJ2MEResourceInitialization;
struct GDGameJ2MEResourceInitialization {
    GDGameResourceInitialization base;
};
extern const JavaRefs GDGameJ2MEResourceInitialization_refs;


GDGameJ2MEResourceInitialization* GDGameJ2MEResourceInitialization_new(void);
void GDGameJ2MEResourceInitialization_init(GDGameJ2MEResourceInitialization* this);
#define GDGameJ2MEResourceInitialization_new0 GDGameJ2MEResourceInitialization_new
#define GDGameJ2MEResourceInitialization_init0 GDGameJ2MEResourceInitialization_init

void GDGameJ2MEResourceInitialization_initMethod(GDGameJ2MEResourceInitialization* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameJ2MEResourceInitialization_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameJ2MEResourceInitialization_register(void);


#endif // ORG_ALLBINARY_GAME_RESOURCE_GDGAMEJ2MERESOURCEINITIALIZATION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_RESOURCE_GDGAMEJ2MERESOURCEINITIALIZATION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_RESOURCE_GDGAMEJ2MERESOURCEINITIALIZATION_H_AFTER_STRUCT

#include "org/allbinary/game/init/GDGameResourceInitialization.h"



#endif // ORG_ALLBINARY_GAME_RESOURCE_GDGAMEJ2MERESOURCEINITIALIZATION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

#ifndef ORG_ALLBINARY_GAME_INIT_GDGAMERESOURCEINITIALIZATION_H
#define ORG_ALLBINARY_GAME_INIT_GDGAMERESOURCEINITIALIZATION_H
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
// package org.allbinary.game.init

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct ResourceInitialization ResourceInitialization;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/resource/ResourceInitialization.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameResourceInitialization GDGameResourceInitialization;
struct GDGameResourceInitialization {
    ResourceInitialization base;
};
extern const JavaRefs GDGameResourceInitialization_refs;


GDGameResourceInitialization* GDGameResourceInitialization_new(void);

void GDGameResourceInitialization_init(GDGameResourceInitialization* this);

void GDGameResourceInitialization_initMethod(GDGameResourceInitialization* this);
#define GDGameResourceInitialization_new0 GDGameResourceInitialization_new
#define GDGameResourceInitialization_init0 GDGameResourceInitialization_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameResourceInitialization_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameResourceInitialization_register(void);


#endif // ORG_ALLBINARY_GAME_INIT_GDGAMERESOURCEINITIALIZATION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_INIT_GDGAMERESOURCEINITIALIZATION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_INIT_GDGAMERESOURCEINITIALIZATION_H_AFTER_STRUCT

#include "org/allbinary/game/resource/ResourceInitialization.h"



#endif // ORG_ALLBINARY_GAME_INIT_GDGAMERESOURCEINITIALIZATION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

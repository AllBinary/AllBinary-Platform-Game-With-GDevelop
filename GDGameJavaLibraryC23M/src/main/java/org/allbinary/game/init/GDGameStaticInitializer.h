#ifndef ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZER_H
#define ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZER_H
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
typedef struct CommonGameInitialization CommonGameInitialization;
typedef struct ResourceInitialization ResourceInitialization;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/init/CommonGameInitialization.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameStaticInitializer GDGameStaticInitializer;
struct GDGameStaticInitializer {
    CommonGameInitialization base;
};
extern const JavaRefs GDGameStaticInitializer_refs;


GDGameStaticInitializer* GDGameStaticInitializer_new(ResourceInitialization** resourceInitializationArray, int32_t portion);

void GDGameStaticInitializer_init(GDGameStaticInitializer* this, ResourceInitialization** resourceInitializationArray, int32_t portion);

void GDGameStaticInitializer_initGame(GDGameStaticInitializer* this);
#define GDGameStaticInitializer_new2 GDGameStaticInitializer_new
#define GDGameStaticInitializer_init2 GDGameStaticInitializer_init
#ifndef GDGameStaticInitializer_initKey
#define GDGameStaticInitializer_initKey BaseGameInitialization_initKey
#endif
#ifndef GDGameStaticInitializer_initKeyMapping
#define GDGameStaticInitializer_initKeyMapping BaseGameInitialization_initKeyMapping
#endif
#ifndef GDGameStaticInitializer_resourceInitialization
#define GDGameStaticInitializer_resourceInitialization BaseGameInitialization_resourceInitialization
#endif
#ifndef GDGameStaticInitializer_resourceAnimationChange
#define GDGameStaticInitializer_resourceAnimationChange BaseGameInitialization_resourceAnimationChange
#endif
#ifndef GDGameStaticInitializer_clearResources
#define GDGameStaticInitializer_clearResources BaseGameInitialization_clearResources
#endif
#ifndef GDGameStaticInitializer_setGameInitialized
#define GDGameStaticInitializer_setGameInitialized BaseGameInitialization_setGameInitialized
#endif
#ifndef GDGameStaticInitializer_isGameInitialized
#define GDGameStaticInitializer_isGameInitialized BaseGameInitialization_isGameInitialized
#endif
#ifndef GDGameStaticInitializer_getPortion
#define GDGameStaticInitializer_getPortion BaseGameInitialization_getPortion
#endif
#ifndef GDGameStaticInitializer_setInitialized
#define GDGameStaticInitializer_setInitialized BaseGameInitialization_setInitialized
#endif
#ifndef GDGameStaticInitializer_isInitialized
#define GDGameStaticInitializer_isInitialized BaseGameInitialization_isInitialized
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameStaticInitializer_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameStaticInitializer_register(void);


#endif // ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZER_H_AFTER_STRUCT

#include "org/allbinary/game/init/CommonGameInitialization.h"



#endif // ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

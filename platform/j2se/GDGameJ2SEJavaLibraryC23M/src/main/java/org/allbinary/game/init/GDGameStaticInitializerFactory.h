#ifndef ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZERFACTORY_H
#define ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZERFACTORY_H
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
typedef struct BasicBuildGameInitializerFactory BasicBuildGameInitializerFactory;
typedef struct J2MEGDGameStaticInitializer J2MEGDGameStaticInitializer;
typedef struct GDGameResourceInitialization GDGameResourceInitialization;
typedef struct GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization;
typedef struct GDGameJ2MEAnimationInterfaceFactoryResourceInitialization GDGameJ2MEAnimationInterfaceFactoryResourceInitialization;
typedef struct GameInitializationInterface GameInitializationInterface;
typedef struct ResourceInitialization ResourceInitialization;
typedef struct GDGameJ2MEEarlyResourceInitialization GDGameJ2MEEarlyResourceInitialization;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/init/BasicBuildGameInitializerFactory.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameStaticInitializerFactory GDGameStaticInitializerFactory;
struct GDGameStaticInitializerFactory {
    BasicBuildGameInitializerFactory base;
};
extern const JavaRefs GDGameStaticInitializerFactory_refs;


GDGameStaticInitializerFactory* GDGameStaticInitializerFactory_new(void);
void GDGameStaticInitializerFactory_init(GDGameStaticInitializerFactory* this);
#define GDGameStaticInitializerFactory_new0 GDGameStaticInitializerFactory_new
#define GDGameStaticInitializerFactory_init0 GDGameStaticInitializerFactory_init

GameInitializationInterface* GDGameStaticInitializerFactory_getInstance(GDGameStaticInitializerFactory* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameStaticInitializerFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameStaticInitializerFactory_register(void);


#endif // ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZERFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZERFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZERFACTORY_H_AFTER_STRUCT

#include "org/allbinary/game/init/BasicBuildGameInitializerFactory.h"

#if __has_include("org/allbinary/game/init/GameInitializationInterface.h")
#include "org/allbinary/game/init/GameInitializationInterface.h"
#endif


#endif // ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZERFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

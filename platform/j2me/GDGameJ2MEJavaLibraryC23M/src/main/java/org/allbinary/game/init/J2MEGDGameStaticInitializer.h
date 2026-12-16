#ifndef ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_H
#define ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_H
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
typedef struct GDGameStaticInitializer GDGameStaticInitializer;
typedef struct ResourceInitialization ResourceInitialization;
typedef struct ProgressCanvasFactory ProgressCanvasFactory;
typedef struct CommandListener CommandListener;
typedef struct GDGameGameFeatures GDGameGameFeatures;
typedef struct AbeClientInformationInterface AbeClientInformationInterface;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/init/GDGameStaticInitializer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct J2MEGDGameStaticInitializer J2MEGDGameStaticInitializer;
struct J2MEGDGameStaticInitializer {
    GDGameStaticInitializer base;
    bool platformGameInitialized;
};


J2MEGDGameStaticInitializer* J2MEGDGameStaticInitializer_new(ResourceInitialization** resourceInitializationArray, int32_t portion);

void J2MEGDGameStaticInitializer_init(J2MEGDGameStaticInitializer* this, ResourceInitialization** resourceInitializationArray, int32_t portion);

void J2MEGDGameStaticInitializer_initKey(J2MEGDGameStaticInitializer* this, int32_t portion);

void J2MEGDGameStaticInitializer_initMethod(J2MEGDGameStaticInitializer* this, AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, int32_t level);

void J2MEGDGameStaticInitializer_setPlatformGameInitialized(J2MEGDGameStaticInitializer* this, bool platformGameInitialized);

bool J2MEGDGameStaticInitializer_isPlatformGameInitialized(J2MEGDGameStaticInitializer* this);
#define J2MEGDGameStaticInitializer_new2 J2MEGDGameStaticInitializer_new
#define J2MEGDGameStaticInitializer_init2 J2MEGDGameStaticInitializer_init
#ifndef J2MEGDGameStaticInitializer_initGame
#define J2MEGDGameStaticInitializer_initGame GDGameStaticInitializer_initGame
#endif
#ifndef J2MEGDGameStaticInitializer_initGame
#define J2MEGDGameStaticInitializer_initGame CommonGameInitialization_initGame
#endif
#ifndef J2MEGDGameStaticInitializer_initKeyMapping
#define J2MEGDGameStaticInitializer_initKeyMapping BaseGameInitialization_initKeyMapping
#endif
#ifndef J2MEGDGameStaticInitializer_resourceInitialization
#define J2MEGDGameStaticInitializer_resourceInitialization BaseGameInitialization_resourceInitialization
#endif
#ifndef J2MEGDGameStaticInitializer_resourceAnimationChange
#define J2MEGDGameStaticInitializer_resourceAnimationChange BaseGameInitialization_resourceAnimationChange
#endif
#ifndef J2MEGDGameStaticInitializer_clearResources
#define J2MEGDGameStaticInitializer_clearResources BaseGameInitialization_clearResources
#endif
#ifndef J2MEGDGameStaticInitializer_setGameInitialized
#define J2MEGDGameStaticInitializer_setGameInitialized BaseGameInitialization_setGameInitialized
#endif
#ifndef J2MEGDGameStaticInitializer_isGameInitialized
#define J2MEGDGameStaticInitializer_isGameInitialized BaseGameInitialization_isGameInitialized
#endif
#ifndef J2MEGDGameStaticInitializer_getPortion
#define J2MEGDGameStaticInitializer_getPortion BaseGameInitialization_getPortion
#endif
#ifndef J2MEGDGameStaticInitializer_setInitialized
#define J2MEGDGameStaticInitializer_setInitialized BaseGameInitialization_setInitialized
#endif
#ifndef J2MEGDGameStaticInitializer_isInitialized
#define J2MEGDGameStaticInitializer_isInitialized BaseGameInitialization_isInitialized
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void J2MEGDGameStaticInitializer_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void J2MEGDGameStaticInitializer_register(void);


#endif // ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_H_AFTER_STRUCT

#include "org/allbinary/game/init/GDGameStaticInitializer.h"



#endif // ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

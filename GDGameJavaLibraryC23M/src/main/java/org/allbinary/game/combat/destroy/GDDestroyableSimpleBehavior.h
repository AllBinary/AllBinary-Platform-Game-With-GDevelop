#ifndef ORG_ALLBINARY_GAME_COMBAT_DESTROY_GDDESTROYABLESIMPLEBEHAVIOR_H
#define ORG_ALLBINARY_GAME_COMBAT_DESTROY_GDDESTROYABLESIMPLEBEHAVIOR_H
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
// package org.allbinary.game.combat.destroy

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct DestroyableSimpleBehavior DestroyableSimpleBehavior;
typedef struct CollidableCompositeLayer CollidableCompositeLayer;
typedef struct LogUtil LogUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDDestroyableSimpleBehavior GDDestroyableSimpleBehavior;
struct GDDestroyableSimpleBehavior {
    DestroyableSimpleBehavior base;
    LogUtil* logUtil;
};
extern const JavaRefs GDDestroyableSimpleBehavior_refs;


GDDestroyableSimpleBehavior* GDDestroyableSimpleBehavior_new(CollidableCompositeLayer* ownerLayer);

void GDDestroyableSimpleBehavior_init(GDDestroyableSimpleBehavior* this, CollidableCompositeLayer* ownerLayer);

void GDDestroyableSimpleBehavior_setDestroyed(GDDestroyableSimpleBehavior* this, bool destroyed);
#define GDDestroyableSimpleBehavior_new1 GDDestroyableSimpleBehavior_new
#define GDDestroyableSimpleBehavior_init1 GDDestroyableSimpleBehavior_init
#ifndef GDDestroyableSimpleBehavior_isDestroyed
#define GDDestroyableSimpleBehavior_isDestroyed DestroyableSimpleBehavior_isDestroyed
#endif
#ifndef GDDestroyableSimpleBehavior_getInstance
#define GDDestroyableSimpleBehavior_getInstance DestroyableBaseBehavior_getInstance
#endif
#ifndef GDDestroyableSimpleBehavior_getName
#define GDDestroyableSimpleBehavior_getName DestroyableBaseBehavior_getName
#endif
#ifndef GDDestroyableSimpleBehavior_isDestroyed
#define GDDestroyableSimpleBehavior_isDestroyed DestroyableBaseBehavior_isDestroyed
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDDestroyableSimpleBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDDestroyableSimpleBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_COMBAT_DESTROY_GDDESTROYABLESIMPLEBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_COMBAT_DESTROY_GDDESTROYABLESIMPLEBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_COMBAT_DESTROY_GDDESTROYABLESIMPLEBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h"

#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif


#endif // ORG_ALLBINARY_GAME_COMBAT_DESTROY_GDDESTROYABLESIMPLEBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

#ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_H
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
// package org.allbinary.game.layer.special

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDConditionWithGroupActions GDConditionWithGroupActions;
typedef struct CollidableDestroyableDamageableLayer CollidableDestroyableDamageableLayer;
typedef struct TempGameLayerUtil TempGameLayerUtil;
typedef struct CollidableBaseBehavior CollidableBaseBehavior;
typedef struct CollidableInterfaceCompositeInterface CollidableInterfaceCompositeInterface;
typedef struct Group Group;
typedef struct CollidableCompositeLayer CollidableCompositeLayer;
typedef struct GDNode GDNode;
typedef struct ForcedLogUtil ForcedLogUtil;
typedef struct StringMaker StringMaker;
typedef struct StringUtil StringUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/collision/CollidableBaseBehavior.h"
// #include "org/allbinary/game/identification/GroupInterface.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDWithAllBinaryCollidableBehavior GDWithAllBinaryCollidableBehavior;
struct GDWithAllBinaryCollidableBehavior {
    CollidableBaseBehavior base;
    GDConditionWithGroupActions* conditionWIthGroupActions;
    const char* IS_COLLISION;
};
extern const JavaRefs GDWithAllBinaryCollidableBehavior_refs;


GDWithAllBinaryCollidableBehavior* GDWithAllBinaryCollidableBehavior_new(GDConditionWithGroupActions* collidableBehavior, bool collidable);

void GDWithAllBinaryCollidableBehavior_init(GDWithAllBinaryCollidableBehavior* this, GDConditionWithGroupActions* collidableBehavior, bool collidable);

bool GDWithAllBinaryCollidableBehavior_isCollision(GDWithAllBinaryCollidableBehavior* this, CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer);

void GDWithAllBinaryCollidableBehavior_collide(GDWithAllBinaryCollidableBehavior* this, CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer);

bool GDWithAllBinaryCollidableBehavior_isCollisionInterface(GDWithAllBinaryCollidableBehavior* this, CollidableCompositeLayer* ownerLayer, CollidableInterfaceCompositeInterface* collidableInterfaceCompositeInterface);

void GDWithAllBinaryCollidableBehavior_collideInterface(GDWithAllBinaryCollidableBehavior* this, CollidableCompositeLayer* ownerLayer, CollidableInterfaceCompositeInterface* collidableInterfaceCompositeInterface);

const char* GDWithAllBinaryCollidableBehavior_toString(GDWithAllBinaryCollidableBehavior* this, CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer, StringMaker* stringBuilder);
#define GDWithAllBinaryCollidableBehavior_new2 GDWithAllBinaryCollidableBehavior_new
#define GDWithAllBinaryCollidableBehavior_init2 GDWithAllBinaryCollidableBehavior_init
#ifndef GDWithAllBinaryCollidableBehavior_update
#define GDWithAllBinaryCollidableBehavior_update CollidableBaseBehavior_update
#endif
#ifndef GDWithAllBinaryCollidableBehavior_getName
#define GDWithAllBinaryCollidableBehavior_getName CollidableBaseBehavior_getName
#endif
#ifndef GDWithAllBinaryCollidableBehavior_setCollidable
#define GDWithAllBinaryCollidableBehavior_setCollidable CollidableBaseBehavior_setCollidable
#endif
#ifndef GDWithAllBinaryCollidableBehavior_isCollidable
#define GDWithAllBinaryCollidableBehavior_isCollidable CollidableBaseBehavior_isCollidable
#endif
#ifndef GDWithAllBinaryCollidableBehavior_paint
#define GDWithAllBinaryCollidableBehavior_paint CollidableBaseBehavior_paint
#endif
#ifndef GDWithAllBinaryCollidableBehavior_getCollisionTypeWith
#define GDWithAllBinaryCollidableBehavior_getCollisionTypeWith CollidableBaseBehavior_getCollisionTypeWith
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDWithAllBinaryCollidableBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDWithAllBinaryCollidableBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/collision/CollidableBaseBehavior.h"
// #include "org/allbinary/game/identification/GroupInterface.h"

#if __has_include("org/allbinary/game/layer/special/GDConditionWithGroupActions.h")
#include "org/allbinary/game/layer/special/GDConditionWithGroupActions.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

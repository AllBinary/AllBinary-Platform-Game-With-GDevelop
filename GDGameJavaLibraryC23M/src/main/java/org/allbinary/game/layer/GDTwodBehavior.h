#ifndef ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR_H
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
// package org.allbinary.game.layer

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDAnimationBehaviorBase GDAnimationBehaviorBase;
typedef struct GDGameLayer GDGameLayer;
typedef struct RotationAnimation RotationAnimation;
typedef struct GDObject GDObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
// #include "org/allbinary/logic/communication/log/LogUtil.h"
// #include "org/allbinary/logic/string/StringMaker.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDTwodBehavior GDTwodBehavior;
struct GDTwodBehavior {
    GDAnimationBehaviorBase* animationBehavior;
    float rotationRemainder;
};
extern const JavaRefs GDTwodBehavior_refs;


GDTwodBehavior* GDTwodBehavior_new(GDAnimationBehaviorBase* animationBehavior);

void GDTwodBehavior_init(GDTwodBehavior* this, GDAnimationBehaviorBase* animationBehavior);

void GDTwodBehavior_process(GDTwodBehavior* this, GDObject* gdObject, RotationAnimation* rotationAnimation);

void GDTwodBehavior_reset(GDTwodBehavior* this, GDGameLayer* gameLayer, GDObject* gdObject);

void GDTwodBehavior_updateRotation(GDTwodBehavior* this, GDGameLayer* gameLayer, int64_t timeDelta);

GDAnimationBehaviorBase* GDTwodBehavior_getAnimationBehavior(GDTwodBehavior* this);
#define GDTwodBehavior_new1 GDTwodBehavior_new
#define GDTwodBehavior_init1 GDTwodBehavior_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDTwodBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDTwodBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR_H_AFTER_STRUCT

// #include "org/allbinary/logic/communication/log/LogUtil.h"
// #include "org/allbinary/logic/string/StringMaker.h"

#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

#ifndef ORG_ALLBINARY_GAME_LAYER_GDTHREEDBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_GDTHREEDBEHAVIOR_H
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
typedef struct GDTwodBehavior GDTwodBehavior;
typedef struct GDAnimationBehaviorBase GDAnimationBehaviorBase;
typedef struct GDGameLayer GDGameLayer;
typedef struct RotationAnimation RotationAnimation;
typedef struct GDObject GDObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
// #include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDThreedBehavior GDThreedBehavior;
struct GDThreedBehavior {
    GDTwodBehavior base;
    RotationAnimation** rotationAnimationInterfaceArray;
    float rotationRemainderZ;
};
extern const JavaRefs GDThreedBehavior_refs;


GDThreedBehavior* GDThreedBehavior_new(GDAnimationBehaviorBase* animationBehavior, RotationAnimation** rotationAnimationInterfaceArray);

void GDThreedBehavior_init(GDThreedBehavior* this, GDAnimationBehaviorBase* animationBehavior, RotationAnimation** rotationAnimationInterfaceArray);

void GDThreedBehavior_reset(GDThreedBehavior* this, GDGameLayer* gameLayer, GDObject* gdObject);

void GDThreedBehavior_updateRotation(GDThreedBehavior* this, GDGameLayer* gameLayer, int64_t timeDelta);

void GDThreedBehavior_setRotationZ(GDThreedBehavior* this, GDObject* gdObject, int16_t angleAdjustment);
#define GDThreedBehavior_new2 GDThreedBehavior_new
#define GDThreedBehavior_init2 GDThreedBehavior_init
#ifndef GDThreedBehavior_process
#define GDThreedBehavior_process GDTwodBehavior_process
#endif
#ifndef GDThreedBehavior_getAnimationBehavior
#define GDThreedBehavior_getAnimationBehavior GDTwodBehavior_getAnimationBehavior
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDThreedBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDThreedBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDTHREEDBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDTHREEDBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDTHREEDBEHAVIOR_H_AFTER_STRUCT

// #include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/game/layer/GDTwodBehavior.h"

#if __has_include("org/allbinary/animation/RotationAnimation.h")
#include "org/allbinary/animation/RotationAnimation.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_GDTHREEDBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

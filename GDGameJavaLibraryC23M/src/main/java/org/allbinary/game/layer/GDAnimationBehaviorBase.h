#ifndef ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASE_H
#define ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASE_H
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
typedef struct GDGameLayer GDGameLayer;
typedef struct AnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface;
typedef struct IndexedAnimation IndexedAnimation;
typedef struct GDObject GDObject;
typedef struct CommonStrings CommonStrings;
typedef struct StringMaker StringMaker;
typedef struct LogUtil LogUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDAnimationBehaviorBase GDAnimationBehaviorBase;
struct GDAnimationBehaviorBase {
    LogUtil* logUtil;
};
extern const JavaRefs GDAnimationBehaviorBase_refs;


GDAnimationBehaviorBase* GDAnimationBehaviorBase_new(void);
void GDAnimationBehaviorBase_init(GDAnimationBehaviorBase* this);
#define GDAnimationBehaviorBase_new0 GDAnimationBehaviorBase_new
#define GDAnimationBehaviorBase_init0 GDAnimationBehaviorBase_init

GDAnimationBehaviorBase* GDAnimationBehaviorBase_getInstance(void);

IndexedAnimation** GDAnimationBehaviorBase_initMethod(GDAnimationBehaviorBase* this, GDObject* gdObject, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray);

void GDAnimationBehaviorBase_setAnimationArray(GDAnimationBehaviorBase* this, IndexedAnimation** rotationAnimationInterfaceArray);

bool GDAnimationBehaviorBase_hasFocus(GDAnimationBehaviorBase* this);

void GDAnimationBehaviorBase_setFocus(GDAnimationBehaviorBase* this, bool focused);

void GDAnimationBehaviorBase_add(GDAnimationBehaviorBase* this, GDGameLayer* gameLayer);

void GDAnimationBehaviorBase_set(GDAnimationBehaviorBase* this, GDGameLayer* gameLayer, GDObject* gdObject);

void GDAnimationBehaviorBase_setRotation(GDAnimationBehaviorBase* this, GDGameLayer* gameLayer, int16_t angleAdjustment);

void GDAnimationBehaviorBase_animate(GDAnimationBehaviorBase* this, GDObject* gdObject, IndexedAnimation** initIndexedAnimationInterfaceArray, int64_t timeDelta);

void GDAnimationBehaviorBase_toString(GDAnimationBehaviorBase* this, GDObject* gdObject, StringMaker* stringBuffer);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDAnimationBehaviorBase_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDAnimationBehaviorBase_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASE_H_AFTER_STRUCT


#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

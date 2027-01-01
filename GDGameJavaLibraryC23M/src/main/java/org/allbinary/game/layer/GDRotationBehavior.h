#ifndef ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_H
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
typedef struct AnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface;
typedef struct IndexedAnimation IndexedAnimation;
typedef struct NullRotationAnimationFactory NullRotationAnimationFactory;
typedef struct RotationAnimation RotationAnimation;
typedef struct GDObject GDObject;
typedef struct GraphicsStrings GraphicsStrings;
typedef struct CommonStrings CommonStrings;
typedef struct StringMaker StringMaker;
typedef struct FrameUtil FrameUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDRotationBehavior GDRotationBehavior;
struct GDRotationBehavior {
    GDAnimationBehaviorBase base;
    FrameUtil* frameUtil;
    RotationAnimation** rotationAnimationInterfaceArrayP;
};
extern const JavaRefs GDRotationBehavior_refs;


GDRotationBehavior* GDRotationBehavior_new(void);
void GDRotationBehavior_init(GDRotationBehavior* this);
#define GDRotationBehavior_new0 GDRotationBehavior_new
#define GDRotationBehavior_init0 GDRotationBehavior_init

IndexedAnimation** GDRotationBehavior_initMethod(GDRotationBehavior* this, GDObject* gdObject, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray);

void (GDRotationBehavior_setAnimationArray)(GDRotationBehavior* this, IndexedAnimation** rotationAnimationInterfaceArray);

RotationAnimation** GDRotationBehavior_getRotationAnimationInterfaceArray(GDRotationBehavior* this);

void GDRotationBehavior_set(GDRotationBehavior* this, GDGameLayer* gameLayer, GDObject* gdObject);

void GDRotationBehavior_setRotation(GDRotationBehavior* this, GDGameLayer* gameLayer, int16_t angleAdjustment);

void GDRotationBehavior_toString(GDRotationBehavior* this, GDObject* gdObject, StringMaker* stringBuffer);
#define GDRotationBehavior_setAnimationArray(java_this, a1) _Generic((a1), IndexedAnimation**: (GDRotationBehavior_setAnimationArray)((java_this), _Generic((a1), IndexedAnimation**: (a1), default: (IndexedAnimation**) 0)), default: GDAnimationBehaviorBase_setAnimationArray((void*) (java_this), _Generic((a1), IndexedAnimation**: 0, default: (a1))))
#ifndef GDRotationBehavior_getInstance
#define GDRotationBehavior_getInstance GDAnimationBehaviorBase_getInstance
#endif
#ifndef GDRotationBehavior_hasFocus
#define GDRotationBehavior_hasFocus GDAnimationBehaviorBase_hasFocus
#endif
#ifndef GDRotationBehavior_setFocus
#define GDRotationBehavior_setFocus GDAnimationBehaviorBase_setFocus
#endif
#ifndef GDRotationBehavior_add
#define GDRotationBehavior_add GDAnimationBehaviorBase_add
#endif
#ifndef GDRotationBehavior_animate
#define GDRotationBehavior_animate GDAnimationBehaviorBase_animate
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDRotationBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDRotationBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"

#if __has_include("org/allbinary/animation/RotationAnimation.h")
#include "org/allbinary/animation/RotationAnimation.h"
#endif
#if __has_include("org/allbinary/math/FrameUtil.h")
#include "org/allbinary/math/FrameUtil.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

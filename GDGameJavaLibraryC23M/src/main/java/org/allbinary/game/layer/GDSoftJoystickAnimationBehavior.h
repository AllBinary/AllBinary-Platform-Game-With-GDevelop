#ifndef ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_H
/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
typedef struct SoftJoystickInterface SoftJoystickInterface;
typedef struct GDGameLayer GDGameLayer;
typedef struct Animation Animation;
typedef struct AnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface;
typedef struct IndexedAnimation IndexedAnimation;
typedef struct SimultaneousCompoundIndexedAnimation SimultaneousCompoundIndexedAnimation;
typedef struct GDConfig GDConfig;
typedef struct GDObject GDObject;
typedef struct GPoint GPoint;
typedef struct PointFactory PointFactory;
typedef struct TouchMotionGestureFactory TouchMotionGestureFactory;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSoftJoystickAnimationBehavior GDSoftJoystickAnimationBehavior;
struct GDSoftJoystickAnimationBehavior {
    GDAnimationBehaviorBase base;
    TouchMotionGestureFactory* touchMotionGestureFactory;
    int32_t initialX;
    int32_t initialY;
};
extern const JavaRefs GDSoftJoystickAnimationBehavior_refs;


GDSoftJoystickAnimationBehavior* GDSoftJoystickAnimationBehavior_new(void);
void GDSoftJoystickAnimationBehavior_init(GDSoftJoystickAnimationBehavior* this);
#define GDSoftJoystickAnimationBehavior_new0 GDSoftJoystickAnimationBehavior_new
#define GDSoftJoystickAnimationBehavior_init0 GDSoftJoystickAnimationBehavior_init

IndexedAnimation** GDSoftJoystickAnimationBehavior_initMethod(GDSoftJoystickAnimationBehavior* this, GDObject* gdObject, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray);

void GDSoftJoystickAnimationBehavior_set(GDSoftJoystickAnimationBehavior* this, GDGameLayer* gameLayer, GDObject* gdObject);
#ifndef GDSoftJoystickAnimationBehavior_getInstance
#define GDSoftJoystickAnimationBehavior_getInstance GDAnimationBehaviorBase_getInstance
#endif
#ifndef GDSoftJoystickAnimationBehavior_setAnimationArray
#define GDSoftJoystickAnimationBehavior_setAnimationArray GDAnimationBehaviorBase_setAnimationArray
#endif
#ifndef GDSoftJoystickAnimationBehavior_hasFocus
#define GDSoftJoystickAnimationBehavior_hasFocus GDAnimationBehaviorBase_hasFocus
#endif
#ifndef GDSoftJoystickAnimationBehavior_setFocus
#define GDSoftJoystickAnimationBehavior_setFocus GDAnimationBehaviorBase_setFocus
#endif
#ifndef GDSoftJoystickAnimationBehavior_add
#define GDSoftJoystickAnimationBehavior_add GDAnimationBehaviorBase_add
#endif
#ifndef GDSoftJoystickAnimationBehavior_setRotation
#define GDSoftJoystickAnimationBehavior_setRotation GDAnimationBehaviorBase_setRotation
#endif
#ifndef GDSoftJoystickAnimationBehavior_animate
#define GDSoftJoystickAnimationBehavior_animate GDAnimationBehaviorBase_animate
#endif
#ifndef GDSoftJoystickAnimationBehavior_toString
#define GDSoftJoystickAnimationBehavior_toString GDAnimationBehaviorBase_toString
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSoftJoystickAnimationBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSoftJoystickAnimationBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"

#if __has_include("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h")
#include "org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

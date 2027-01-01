#ifndef ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_H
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
typedef struct ResetAnimationBehavior ResetAnimationBehavior;
typedef struct IndexedAnimation IndexedAnimation;
typedef struct FrameUtil FrameUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/ResetAnimationBehavior.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct ResetRotationAnimationBehavior ResetRotationAnimationBehavior;
struct ResetRotationAnimationBehavior {
    ResetAnimationBehavior base;
    FrameUtil* frameUtil;
};
extern const JavaRefs ResetRotationAnimationBehavior_refs;


ResetRotationAnimationBehavior* ResetRotationAnimationBehavior_new(void);
void ResetRotationAnimationBehavior_init(ResetRotationAnimationBehavior* this);
#define ResetRotationAnimationBehavior_new0 ResetRotationAnimationBehavior_new
#define ResetRotationAnimationBehavior_init0 ResetRotationAnimationBehavior_init

ResetRotationAnimationBehavior* ResetRotationAnimationBehavior_getInstance(void);

void (ResetRotationAnimationBehavior_resetAnimation)(ResetRotationAnimationBehavior* this, IndexedAnimation** indexedAnimationInterfaceArray, int32_t animationIndex);
#define ResetRotationAnimationBehavior_resetAnimation(java_this, a1, a2) _Generic((a1), IndexedAnimation**: (ResetRotationAnimationBehavior_resetAnimation)((java_this), _Generic((a1), IndexedAnimation**: (a1), default: (IndexedAnimation**) 0), a2), default: ResetAnimationBehavior_resetAnimation((void*) (java_this), _Generic((a1), IndexedAnimation**: 0, default: (a1)), a2))
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void ResetRotationAnimationBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void ResetRotationAnimationBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/layer/ResetAnimationBehavior.h"

#if __has_include("org/allbinary/math/FrameUtil.h")
#include "org/allbinary/math/FrameUtil.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

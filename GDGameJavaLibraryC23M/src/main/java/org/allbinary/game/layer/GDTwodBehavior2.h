#ifndef ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR2_H
#define ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR2_H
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
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDTwodBehavior2 GDTwodBehavior2;
struct GDTwodBehavior2 {
    GDTwodBehavior base;
    float rotationRemainder;
};
extern const JavaRefs GDTwodBehavior2_refs;


GDTwodBehavior2* GDTwodBehavior2_new(GDAnimationBehaviorBase* animationBehavior);

void GDTwodBehavior2_init(GDTwodBehavior2* this, GDAnimationBehaviorBase* animationBehavior);
#define GDTwodBehavior2_new1 GDTwodBehavior2_new
#define GDTwodBehavior2_init1 GDTwodBehavior2_init
#ifndef GDTwodBehavior2_process
#define GDTwodBehavior2_process GDTwodBehavior_process
#endif
#ifndef GDTwodBehavior2_reset
#define GDTwodBehavior2_reset GDTwodBehavior_reset
#endif
#ifndef GDTwodBehavior2_updateRotation
#define GDTwodBehavior2_updateRotation GDTwodBehavior_updateRotation
#endif
#ifndef GDTwodBehavior2_getAnimationBehavior
#define GDTwodBehavior2_getAnimationBehavior GDTwodBehavior_getAnimationBehavior
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDTwodBehavior2_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDTwodBehavior2_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR2_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR2_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR2_H_AFTER_STRUCT

#include "org/allbinary/game/layer/GDTwodBehavior.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR2_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

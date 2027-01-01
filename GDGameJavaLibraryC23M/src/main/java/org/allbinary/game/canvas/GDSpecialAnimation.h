#ifndef ORG_ALLBINARY_GAME_CANVAS_GDSPECIALANIMATION_H
#define ORG_ALLBINARY_GAME_CANVAS_GDSPECIALANIMATION_H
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
// package org.allbinary.game.canvas

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDSceneGlobals GDSceneGlobals;
typedef struct AnimationBehavior AnimationBehavior;
typedef struct SpecialAnimation SpecialAnimation;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/animation/special/SpecialAnimation.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSpecialAnimation GDSpecialAnimation;
struct GDSpecialAnimation {
    SpecialAnimation base;
};
extern const JavaRefs GDSpecialAnimation_refs;


GDSpecialAnimation* GDSpecialAnimation_new(void);

void GDSpecialAnimation_init(GDSpecialAnimation* this);

GDSceneGlobals* GDSpecialAnimation_getGlobals(GDSpecialAnimation* this);
#define GDSpecialAnimation_new0 GDSpecialAnimation_new
#define GDSpecialAnimation_init0 GDSpecialAnimation_init
#ifndef GDSpecialAnimation_getInstance
#define GDSpecialAnimation_getInstance SpecialAnimation_getInstance
#endif
#ifndef GDSpecialAnimation_nextFrame
#define GDSpecialAnimation_nextFrame SpecialAnimation_nextFrame
#endif
#ifndef GDSpecialAnimation_setLastFrame
#define GDSpecialAnimation_setLastFrame SpecialAnimation_setLastFrame
#endif
#ifndef GDSpecialAnimation_isComplete
#define GDSpecialAnimation_isComplete SpecialAnimation_isComplete
#endif
#ifndef GDSpecialAnimation_open
#define GDSpecialAnimation_open SpecialAnimation_open
#endif
#ifndef GDSpecialAnimation_close
#define GDSpecialAnimation_close SpecialAnimation_close
#endif
#ifndef GDSpecialAnimation_process
#define GDSpecialAnimation_process SpecialAnimation_process
#endif
#ifndef GDSpecialAnimation_getAnimationBehavior
#define GDSpecialAnimation_getAnimationBehavior IndexedAnimation_getAnimationBehavior
#endif
#ifndef GDSpecialAnimation_reset
#define GDSpecialAnimation_reset IndexedAnimation_reset
#endif
#ifndef GDSpecialAnimation_setFrame
#define GDSpecialAnimation_setFrame IndexedAnimation_setFrame
#endif
#ifndef GDSpecialAnimation_getFrame
#define GDSpecialAnimation_getFrame IndexedAnimation_getFrame
#endif
#ifndef GDSpecialAnimation_getAnimationSize
#define GDSpecialAnimation_getAnimationSize IndexedAnimation_getAnimationSize
#endif
#ifndef GDSpecialAnimation_getSize
#define GDSpecialAnimation_getSize IndexedAnimation_getSize
#endif
#ifndef GDSpecialAnimation_previousFrame
#define GDSpecialAnimation_previousFrame IndexedAnimation_previousFrame
#endif
#ifndef GDSpecialAnimation_isLastFrame
#define GDSpecialAnimation_isLastFrame IndexedAnimation_isLastFrame
#endif
#ifndef GDSpecialAnimation_setSequence
#define GDSpecialAnimation_setSequence IndexedAnimation_setSequence
#endif
#ifndef GDSpecialAnimation_getSequence
#define GDSpecialAnimation_getSequence IndexedAnimation_getSequence
#endif
#ifndef GDSpecialAnimation_setState
#define GDSpecialAnimation_setState IndexedAnimation_setState
#endif
#ifndef GDSpecialAnimation_getWidth
#define GDSpecialAnimation_getWidth IndexedAnimation_getWidth
#endif
#ifndef GDSpecialAnimation_getHeight
#define GDSpecialAnimation_getHeight IndexedAnimation_getHeight
#endif
#ifndef GDSpecialAnimation_setAlpha
#define GDSpecialAnimation_setAlpha Animation_setAlpha
#endif
#ifndef GDSpecialAnimation_nextFrame
#define GDSpecialAnimation_nextFrame Animation_nextFrame
#endif
#ifndef GDSpecialAnimation_paintXY
#define GDSpecialAnimation_paintXY Animation_paintXY
#endif
#ifndef GDSpecialAnimation_paintThreedXYZ
#define GDSpecialAnimation_paintThreedXYZ Animation_paintThreedXYZ
#endif
#ifndef GDSpecialAnimation_isThreed
#define GDSpecialAnimation_isThreed Animation_isThreed
#endif
#ifndef GDSpecialAnimation_getBasicColorP
#define GDSpecialAnimation_getBasicColorP Animation_getBasicColorP
#endif
#ifndef GDSpecialAnimation_setBasicColorP
#define GDSpecialAnimation_setBasicColorP Animation_setBasicColorP
#endif
#ifndef GDSpecialAnimation_setBackgroundBasicColorP
#define GDSpecialAnimation_setBackgroundBasicColorP Animation_setBackgroundBasicColorP
#endif
#ifndef GDSpecialAnimation_getChangeBasicColor
#define GDSpecialAnimation_getChangeBasicColor Animation_getChangeBasicColor
#endif
#ifndef GDSpecialAnimation_changeBasicColor
#define GDSpecialAnimation_changeBasicColor Animation_changeBasicColor
#endif
#ifndef GDSpecialAnimation_getChangeColor
#define GDSpecialAnimation_getChangeColor Animation_getChangeColor
#endif
#ifndef GDSpecialAnimation_getColor
#define GDSpecialAnimation_getColor Animation_getColor
#endif
#ifndef GDSpecialAnimation_setScale
#define GDSpecialAnimation_setScale Animation_setScale
#endif
#ifndef GDSpecialAnimation_setMaxScale
#define GDSpecialAnimation_setMaxScale Animation_setMaxScale
#endif
#ifndef GDSpecialAnimation_set
#define GDSpecialAnimation_set Animation_set
#endif
#ifndef GDSpecialAnimation_setDx
#define GDSpecialAnimation_setDx Animation_setDx
#endif
#ifndef GDSpecialAnimation_getDx
#define GDSpecialAnimation_getDx Animation_getDx
#endif
#ifndef GDSpecialAnimation_setDy
#define GDSpecialAnimation_setDy Animation_setDy
#endif
#ifndef GDSpecialAnimation_getDy
#define GDSpecialAnimation_getDy Animation_getDy
#endif
#ifndef GDSpecialAnimation_getFrame
#define GDSpecialAnimation_getFrame Animation_getFrame
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSpecialAnimation_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSpecialAnimation_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDSPECIALANIMATION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDSPECIALANIMATION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDSPECIALANIMATION_H_AFTER_STRUCT

#include "org/allbinary/animation/special/SpecialAnimation.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDSPECIALANIMATION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

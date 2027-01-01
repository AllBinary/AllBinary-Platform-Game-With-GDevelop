#ifndef ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATION_H
#define ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATION_H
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
// package org.allbinary.animation.compound

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct Graphics Graphics;
typedef struct J2MEUtil J2MEUtil;
typedef struct AnimationBehavior AnimationBehavior;
typedef struct IndexedAnimation IndexedAnimation;
typedef struct PrimitiveIntUtil PrimitiveIntUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/animation/IndexedAnimation.h"
#pragma pop_macro("C23_STRUCT_ONLY")

//Similar to Slider
typedef struct ScrollBarAnimation ScrollBarAnimation;
struct ScrollBarAnimation {
    IndexedAnimation base;
    IndexedAnimation** animationInterfaceArray;
    int32_t width;
    int32_t height;
    int32_t dy;
    int32_t value;
    bool hasFocus;
};
extern const JavaRefs ScrollBarAnimation_refs;


ScrollBarAnimation* ScrollBarAnimation_new(IndexedAnimation** animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior);

void ScrollBarAnimation_init(ScrollBarAnimation* this, IndexedAnimation** animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior);


void ScrollBarAnimation_setFrame(ScrollBarAnimation* this, int32_t frameIndex);

int32_t ScrollBarAnimation_getFrame(ScrollBarAnimation* this);

int32_t ScrollBarAnimation_getSize(ScrollBarAnimation* this);

void ScrollBarAnimation_previousFrame(ScrollBarAnimation* this);

void (ScrollBarAnimation_setSequence)(ScrollBarAnimation* this, int32_t* sequence);

int32_t* ScrollBarAnimation_getSequence(ScrollBarAnimation* this);

void ScrollBarAnimation_nextFrame(ScrollBarAnimation* this);

void ScrollBarAnimation_paintXY(ScrollBarAnimation* this, Graphics* graphics, int32_t x, int32_t y);

void ScrollBarAnimation_paintThreedXYZ(ScrollBarAnimation* this, Graphics* graphics, int32_t x, int32_t y, int32_t z);

IndexedAnimation** ScrollBarAnimation_getAnimationInterfaceArray(ScrollBarAnimation* this);

void ScrollBarAnimation_setAnimationInterfaceArray(ScrollBarAnimation* this, IndexedAnimation** animationInterfaceArray);

void ScrollBarAnimation_setValue(ScrollBarAnimation* this, int32_t value);

void ScrollBarAnimation_setValue2(ScrollBarAnimation* this, int32_t thumbY);

int32_t ScrollBarAnimation_getThumbDy(ScrollBarAnimation* this);

int32_t ScrollBarAnimation_getThumbHeight(ScrollBarAnimation* this);

int32_t ScrollBarAnimation_getValue(ScrollBarAnimation* this);

void ScrollBarAnimation_setFocus(ScrollBarAnimation* this, bool hasFocus);
#define ScrollBarAnimation_setSequence(java_this, a1) _Generic((a1), int32_t*: (ScrollBarAnimation_setSequence)((java_this), _Generic((a1), int32_t*: (a1), default: (int32_t*) 0)), default: IndexedAnimation_setSequence((void*) (java_this), _Generic((a1), int32_t*: 0, default: (a1))))
#define ScrollBarAnimation_new4 ScrollBarAnimation_new
#define ScrollBarAnimation_init4 ScrollBarAnimation_init
#ifndef ScrollBarAnimation_getAnimationBehavior
#define ScrollBarAnimation_getAnimationBehavior IndexedAnimation_getAnimationBehavior
#endif
#ifndef ScrollBarAnimation_reset
#define ScrollBarAnimation_reset IndexedAnimation_reset
#endif
#ifndef ScrollBarAnimation_getAnimationSize
#define ScrollBarAnimation_getAnimationSize IndexedAnimation_getAnimationSize
#endif
#ifndef ScrollBarAnimation_isLastFrame
#define ScrollBarAnimation_isLastFrame IndexedAnimation_isLastFrame
#endif
#ifndef ScrollBarAnimation_setState
#define ScrollBarAnimation_setState IndexedAnimation_setState
#endif
#ifndef ScrollBarAnimation_getWidth
#define ScrollBarAnimation_getWidth IndexedAnimation_getWidth
#endif
#ifndef ScrollBarAnimation_getHeight
#define ScrollBarAnimation_getHeight IndexedAnimation_getHeight
#endif
#ifndef ScrollBarAnimation_setAlpha
#define ScrollBarAnimation_setAlpha Animation_setAlpha
#endif
#ifndef ScrollBarAnimation_isThreed
#define ScrollBarAnimation_isThreed Animation_isThreed
#endif
#ifndef ScrollBarAnimation_getBasicColorP
#define ScrollBarAnimation_getBasicColorP Animation_getBasicColorP
#endif
#ifndef ScrollBarAnimation_setBasicColorP
#define ScrollBarAnimation_setBasicColorP Animation_setBasicColorP
#endif
#ifndef ScrollBarAnimation_setBackgroundBasicColorP
#define ScrollBarAnimation_setBackgroundBasicColorP Animation_setBackgroundBasicColorP
#endif
#ifndef ScrollBarAnimation_getChangeBasicColor
#define ScrollBarAnimation_getChangeBasicColor Animation_getChangeBasicColor
#endif
#ifndef ScrollBarAnimation_changeBasicColor
#define ScrollBarAnimation_changeBasicColor Animation_changeBasicColor
#endif
#ifndef ScrollBarAnimation_getChangeColor
#define ScrollBarAnimation_getChangeColor Animation_getChangeColor
#endif
#ifndef ScrollBarAnimation_getColor
#define ScrollBarAnimation_getColor Animation_getColor
#endif
#ifndef ScrollBarAnimation_setScale
#define ScrollBarAnimation_setScale Animation_setScale
#endif
#ifndef ScrollBarAnimation_setMaxScale
#define ScrollBarAnimation_setMaxScale Animation_setMaxScale
#endif
#ifndef ScrollBarAnimation_set
#define ScrollBarAnimation_set Animation_set
#endif
#ifndef ScrollBarAnimation_setDx
#define ScrollBarAnimation_setDx Animation_setDx
#endif
#ifndef ScrollBarAnimation_getDx
#define ScrollBarAnimation_getDx Animation_getDx
#endif
#ifndef ScrollBarAnimation_setDy
#define ScrollBarAnimation_setDy Animation_setDy
#endif
#ifndef ScrollBarAnimation_getDy
#define ScrollBarAnimation_getDy Animation_getDy
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void ScrollBarAnimation_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void ScrollBarAnimation_register(void);


#endif // ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATION_H_AFTER_STRUCT
#define ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATION_H_AFTER_STRUCT

#include "org/allbinary/animation/IndexedAnimation.h"



#endif // ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

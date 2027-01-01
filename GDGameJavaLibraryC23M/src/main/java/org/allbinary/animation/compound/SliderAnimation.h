#ifndef ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_H
#define ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_H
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
typedef struct Animation Animation;
typedef struct AnimationBehavior AnimationBehavior;
typedef struct IndexedAnimation IndexedAnimation;
typedef struct CustomTextAnimation CustomTextAnimation;
typedef struct SWTUtil SWTUtil;
typedef struct PrimitiveIntUtil PrimitiveIntUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/animation/IndexedAnimation.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

//Similar to ScollBar
typedef struct SliderAnimation SliderAnimation;
struct SliderAnimation {
    IndexedAnimation base;
    IndexedAnimation** animationInterfaceArray;
    int32_t width;
    int32_t height;
    int32_t dx;
    int32_t value;
    bool hasFocus;
};
extern const JavaRefs SliderAnimation_refs;


SliderAnimation* SliderAnimation_new(IndexedAnimation** animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior);

void SliderAnimation_init(SliderAnimation* this, IndexedAnimation** animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior);


void SliderAnimation_setFrame(SliderAnimation* this, int32_t frameIndex);

int32_t SliderAnimation_getFrame(SliderAnimation* this);

int32_t SliderAnimation_getSize(SliderAnimation* this);

void SliderAnimation_previousFrame(SliderAnimation* this);

void (SliderAnimation_setSequence)(SliderAnimation* this, int32_t* sequence);

int32_t* SliderAnimation_getSequence(SliderAnimation* this);

void SliderAnimation_nextFrame(SliderAnimation* this);

void SliderAnimation_paintXY(SliderAnimation* this, Graphics* graphics, int32_t x, int32_t y);

void SliderAnimation_paintThreedXYZ(SliderAnimation* this, Graphics* graphics, int32_t x, int32_t y, int32_t z);

IndexedAnimation** SliderAnimation_getAnimationInterfaceArray(SliderAnimation* this);

void SliderAnimation_setAnimationInterfaceArray(SliderAnimation* this, IndexedAnimation** animationInterfaceArray);

void SliderAnimation_setValue(SliderAnimation* this, int32_t value);

void SliderAnimation_setValue2(SliderAnimation* this, int32_t thumbX);

int32_t SliderAnimation_getThumbDx(SliderAnimation* this);

int32_t SliderAnimation_getThumbWidth(SliderAnimation* this);

int32_t SliderAnimation_getValue(SliderAnimation* this);

void SliderAnimation_setFocus(SliderAnimation* this, bool hasFocus);
#define SliderAnimation_setSequence(java_this, a1) _Generic((a1), int32_t*: (SliderAnimation_setSequence)((java_this), _Generic((a1), int32_t*: (a1), default: (int32_t*) 0)), default: IndexedAnimation_setSequence((void*) (java_this), _Generic((a1), int32_t*: 0, default: (a1))))
#define SliderAnimation_new4 SliderAnimation_new
#define SliderAnimation_init4 SliderAnimation_init
#ifndef SliderAnimation_getAnimationBehavior
#define SliderAnimation_getAnimationBehavior IndexedAnimation_getAnimationBehavior
#endif
#ifndef SliderAnimation_reset
#define SliderAnimation_reset IndexedAnimation_reset
#endif
#ifndef SliderAnimation_getAnimationSize
#define SliderAnimation_getAnimationSize IndexedAnimation_getAnimationSize
#endif
#ifndef SliderAnimation_isLastFrame
#define SliderAnimation_isLastFrame IndexedAnimation_isLastFrame
#endif
#ifndef SliderAnimation_setState
#define SliderAnimation_setState IndexedAnimation_setState
#endif
#ifndef SliderAnimation_getWidth
#define SliderAnimation_getWidth IndexedAnimation_getWidth
#endif
#ifndef SliderAnimation_getHeight
#define SliderAnimation_getHeight IndexedAnimation_getHeight
#endif
#ifndef SliderAnimation_setAlpha
#define SliderAnimation_setAlpha Animation_setAlpha
#endif
#ifndef SliderAnimation_isThreed
#define SliderAnimation_isThreed Animation_isThreed
#endif
#ifndef SliderAnimation_getBasicColorP
#define SliderAnimation_getBasicColorP Animation_getBasicColorP
#endif
#ifndef SliderAnimation_setBasicColorP
#define SliderAnimation_setBasicColorP Animation_setBasicColorP
#endif
#ifndef SliderAnimation_setBackgroundBasicColorP
#define SliderAnimation_setBackgroundBasicColorP Animation_setBackgroundBasicColorP
#endif
#ifndef SliderAnimation_getChangeBasicColor
#define SliderAnimation_getChangeBasicColor Animation_getChangeBasicColor
#endif
#ifndef SliderAnimation_changeBasicColor
#define SliderAnimation_changeBasicColor Animation_changeBasicColor
#endif
#ifndef SliderAnimation_getChangeColor
#define SliderAnimation_getChangeColor Animation_getChangeColor
#endif
#ifndef SliderAnimation_getColor
#define SliderAnimation_getColor Animation_getColor
#endif
#ifndef SliderAnimation_setScale
#define SliderAnimation_setScale Animation_setScale
#endif
#ifndef SliderAnimation_setMaxScale
#define SliderAnimation_setMaxScale Animation_setMaxScale
#endif
#ifndef SliderAnimation_set
#define SliderAnimation_set Animation_set
#endif
#ifndef SliderAnimation_setDx
#define SliderAnimation_setDx Animation_setDx
#endif
#ifndef SliderAnimation_getDx
#define SliderAnimation_getDx Animation_getDx
#endif
#ifndef SliderAnimation_setDy
#define SliderAnimation_setDy Animation_setDy
#endif
#ifndef SliderAnimation_getDy
#define SliderAnimation_getDy Animation_getDy
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void SliderAnimation_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void SliderAnimation_register(void);


#endif // ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_H_AFTER_STRUCT
#define ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_H_AFTER_STRUCT

#include "org/allbinary/animation/IndexedAnimation.h"
#include "java/lang/Integer.h"



#endif // ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

#ifndef ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_H
#define ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_H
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
typedef struct CompoundAnimationInterfaceFactory CompoundAnimationInterfaceFactory;
typedef struct ScrollBarAnimation ScrollBarAnimation;
typedef struct Animation Animation;
typedef struct AnimationBehaviorFactory AnimationBehaviorFactory;
typedef struct AnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface;
typedef struct IndexedAnimation IndexedAnimation;
typedef struct ScaleProperties ScaleProperties;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/animation/compound/CompoundAnimationInterfaceFactory.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct ScrollBarAnimationInterfaceFactory ScrollBarAnimationInterfaceFactory;
struct ScrollBarAnimationInterfaceFactory {
    CompoundAnimationInterfaceFactory base;
    int32_t width;
    int32_t height;
    ScaleProperties* scaleProperties;
};
extern const JavaRefs ScrollBarAnimationInterfaceFactory_refs;


ScrollBarAnimationInterfaceFactory* ScrollBarAnimationInterfaceFactory_new(AnimationInterfaceFactoryInterface** basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory);

void ScrollBarAnimationInterfaceFactory_init(ScrollBarAnimationInterfaceFactory* this, AnimationInterfaceFactoryInterface** basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory);

Animation** ScrollBarAnimationInterfaceFactory_createArray(ScrollBarAnimationInterfaceFactory* this, int32_t size);

Animation* (ScrollBarAnimationInterfaceFactory_createAnimation)(ScrollBarAnimationInterfaceFactory* this, Animation** animationInterfaceArray);

void ScrollBarAnimationInterfaceFactory_setInitialScale(ScrollBarAnimationInterfaceFactory* this, ScaleProperties* scaleProperties);
#define ScrollBarAnimationInterfaceFactory_createAnimation(java_this, a1) _Generic((a1), Animation**: (ScrollBarAnimationInterfaceFactory_createAnimation)((java_this), _Generic((a1), Animation**: (a1), default: (Animation**) 0)), default: CompoundAnimationInterfaceFactory_createAnimation((void*) (java_this), _Generic((a1), Animation**: 0, default: (a1))))
#define ScrollBarAnimationInterfaceFactory_new4 ScrollBarAnimationInterfaceFactory_new
#define ScrollBarAnimationInterfaceFactory_init4 ScrollBarAnimationInterfaceFactory_init
#ifndef ScrollBarAnimationInterfaceFactory_getInstance
#define ScrollBarAnimationInterfaceFactory_getInstance CompoundAnimationInterfaceFactory_getInstance
#endif
#ifndef ScrollBarAnimationInterfaceFactory_getBasicAnimationInterfaceFactoryInterfaceArray
#define ScrollBarAnimationInterfaceFactory_getBasicAnimationInterfaceFactoryInterfaceArray CompoundAnimationInterfaceFactory_getBasicAnimationInterfaceFactoryInterfaceArray
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void ScrollBarAnimationInterfaceFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void ScrollBarAnimationInterfaceFactory_register(void);


#endif // ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_H_AFTER_STRUCT

#include "org/allbinary/animation/compound/CompoundAnimationInterfaceFactory.h"

#if __has_include("org/allbinary/media/ScaleProperties.h")
#include "org/allbinary/media/ScaleProperties.h"
#endif

#if __has_include("org/allbinary/animation/Animation.h")
#include "org/allbinary/animation/Animation.h"
#endif

#endif // ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

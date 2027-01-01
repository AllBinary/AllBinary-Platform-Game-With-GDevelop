#ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLYANIMATIONFACTORY_H
#define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLYANIMATIONFACTORY_H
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
typedef struct GDPrimitiveDrawingLinesOnly GDPrimitiveDrawingLinesOnly;
typedef struct Animation Animation;
typedef struct AnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface;
typedef struct ProceduralAnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface;
typedef struct ScaleProperties ScaleProperties;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDPrimitiveDrawingLinesOnlyAnimationFactory GDPrimitiveDrawingLinesOnlyAnimationFactory;
struct GDPrimitiveDrawingLinesOnlyAnimationFactory {
    AnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface_interface;
    ProceduralAnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface_interface;
};
extern const JavaRefs GDPrimitiveDrawingLinesOnlyAnimationFactory_refs;


GDPrimitiveDrawingLinesOnlyAnimationFactory* GDPrimitiveDrawingLinesOnlyAnimationFactory_new(void);
void GDPrimitiveDrawingLinesOnlyAnimationFactory_init(GDPrimitiveDrawingLinesOnlyAnimationFactory* this);
#define GDPrimitiveDrawingLinesOnlyAnimationFactory_new0 GDPrimitiveDrawingLinesOnlyAnimationFactory_new
#define GDPrimitiveDrawingLinesOnlyAnimationFactory_init0 GDPrimitiveDrawingLinesOnlyAnimationFactory_init

Animation* GDPrimitiveDrawingLinesOnlyAnimationFactory_getInstance(GDPrimitiveDrawingLinesOnlyAnimationFactory* this, int32_t instanceId);

Animation* GDPrimitiveDrawingLinesOnlyAnimationFactory_getInstanceAnimation(GDPrimitiveDrawingLinesOnlyAnimationFactory* this, Animation* animationInterface);

void GDPrimitiveDrawingLinesOnlyAnimationFactory_setInitialScale(GDPrimitiveDrawingLinesOnlyAnimationFactory* this, ScaleProperties* scaleProperties);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPrimitiveDrawingLinesOnlyAnimationFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPrimitiveDrawingLinesOnlyAnimationFactory_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLYANIMATIONFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLYANIMATIONFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLYANIMATIONFACTORY_H_AFTER_STRUCT

#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h"


#if __has_include("org/allbinary/animation/Animation.h")
#include "org/allbinary/animation/Animation.h"
#endif

#endif // ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLYANIMATIONFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

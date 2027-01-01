#ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGANIMATIONFACTORY_H
#define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGANIMATIONFACTORY_H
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
typedef struct GDPrimitiveDrawing GDPrimitiveDrawing;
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

typedef struct GDPrimitiveDrawingAnimationFactory GDPrimitiveDrawingAnimationFactory;
struct GDPrimitiveDrawingAnimationFactory {
    AnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface_interface;
    ProceduralAnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface_interface;
    bool clearBetweenFrames;
    bool absolute;
    bool filled;
    int32_t outlineSize;
    int32_t outlineColor;
    int32_t fillColor;
};
extern const JavaRefs GDPrimitiveDrawingAnimationFactory_refs;


GDPrimitiveDrawingAnimationFactory* GDPrimitiveDrawingAnimationFactory_new(void);

void GDPrimitiveDrawingAnimationFactory_init(GDPrimitiveDrawingAnimationFactory* this);

GDPrimitiveDrawingAnimationFactory* GDPrimitiveDrawingAnimationFactory_new5(bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor);
void GDPrimitiveDrawingAnimationFactory_init5(GDPrimitiveDrawingAnimationFactory* this, bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor);

GDPrimitiveDrawingAnimationFactory* GDPrimitiveDrawingAnimationFactory_new6(bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor, bool clearBetweenFrames);
void GDPrimitiveDrawingAnimationFactory_init6(GDPrimitiveDrawingAnimationFactory* this, bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor, bool clearBetweenFrames);


Animation* GDPrimitiveDrawingAnimationFactory_getInstance(GDPrimitiveDrawingAnimationFactory* this, int32_t instanceId);

Animation* GDPrimitiveDrawingAnimationFactory_getInstanceAnimation(GDPrimitiveDrawingAnimationFactory* this, Animation* animationInterface);

void GDPrimitiveDrawingAnimationFactory_setInitialScale(GDPrimitiveDrawingAnimationFactory* this, ScaleProperties* scaleProperties);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPrimitiveDrawingAnimationFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPrimitiveDrawingAnimationFactory_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGANIMATIONFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGANIMATIONFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGANIMATIONFACTORY_H_AFTER_STRUCT

#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h"


#if __has_include("org/allbinary/animation/Animation.h")
#include "org/allbinary/animation/Animation.h"
#endif

#endif // ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGANIMATIONFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

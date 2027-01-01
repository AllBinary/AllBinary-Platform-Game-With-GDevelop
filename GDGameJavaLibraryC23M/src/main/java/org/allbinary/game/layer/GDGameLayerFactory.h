#ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_H
#define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_H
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
// package org.allbinary.game.layer

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDAnimationBehaviorBaseFactory GDAnimationBehaviorBaseFactory;
typedef struct GDGameLayer GDGameLayer;
typedef struct AnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface;
typedef struct BasicAnimationInterfaceFactoryInterface BasicAnimationInterfaceFactoryInterface;
typedef struct NullAnimationFactory NullAnimationFactory;
typedef struct GDObject GDObject;
typedef struct Group Group;
typedef struct GDConditionWithGroupActions GDConditionWithGroupActions;
typedef struct RemoteInfo RemoteInfo;
typedef struct VelocityProperties VelocityProperties;
typedef struct PointFactory PointFactory;
typedef struct Rectangle Rectangle;
typedef struct LogUtil LogUtil;
typedef struct StringMaker StringMaker;
typedef struct BasicArrayList BasicArrayList;
typedef struct ViewPosition ViewPosition;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
// #include "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameLayerFactory GDGameLayerFactory;
struct GDGameLayerFactory {
    LogUtil* logUtil;
    BasicArrayList* behaviorList;
    Group** groupInterface;
    AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray;
    BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray;
    Rectangle* layerInfo;
    Rectangle*** rectangleArrayOfArrays;
    GDAnimationBehaviorBaseFactory* animationBehaviorFactory;
    BasicArrayList* gameLayerList;
    BasicArrayList* gameLayerDestroyedList;
    bool resetAnimationBehavior;
};
extern const JavaRefs GDGameLayerFactory_refs;


GDGameLayerFactory* GDGameLayerFactory_new(BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, Group** groupInterface, BasicArrayList* behaviorList, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, Rectangle*** rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory* animationBehaviorFactory, bool resetAnimationBehavior);

void GDGameLayerFactory_init(GDGameLayerFactory* this, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, Group** groupInterface, BasicArrayList* behaviorList, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, Rectangle*** rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory* animationBehaviorFactory, bool resetAnimationBehavior);

GDGameLayer* GDGameLayerFactory_create(GDGameLayerFactory* this, int32_t layoutIndex, const char* name, GDObject* gdObject, float scaleX, float scaleY, GDConditionWithGroupActions* collidableBehavior);
#define GDGameLayerFactory_new10 GDGameLayerFactory_new
#define GDGameLayerFactory_init10 GDGameLayerFactory_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameLayerFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameLayerFactory_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_H_AFTER_STRUCT

// #include "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h"

#if __has_include("org/allbinary/animation/AnimationInterfaceFactoryInterface.h")
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#endif
#if __has_include("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h")
#include "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h"
#endif
#if __has_include("org/allbinary/game/identification/Group.h")
#include "org/allbinary/game/identification/Group.h"
#endif
#if __has_include("org/allbinary/graphics/Rectangle.h")
#include "org/allbinary/graphics/Rectangle.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

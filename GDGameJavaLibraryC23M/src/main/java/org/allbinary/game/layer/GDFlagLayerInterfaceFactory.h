#ifndef ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_H
#define ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_H
/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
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
typedef struct GDGameLayerFactory GDGameLayerFactory;
typedef struct GDRotationBehaviorFactory GDRotationBehaviorFactory;
typedef struct GDGameLayer GDGameLayer;
typedef struct AllBinaryGameLayerManager AllBinaryGameLayerManager;
typedef struct AnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface;
typedef struct BasicAnimationInterfaceFactoryInterface BasicAnimationInterfaceFactoryInterface;
typedef struct LogUtil LogUtil;
typedef struct NullRotationAnimationFactory NullRotationAnimationFactory;
typedef struct Group Group;
typedef struct GDConditionWithGroupActions GDConditionWithGroupActions;
typedef struct GDObject GDObject;
typedef struct Rectangle Rectangle;
typedef struct RectangleFactory RectangleFactory;
typedef struct AllBinaryLayer AllBinaryLayer;
typedef struct LayerInterfaceFactoryInterface LayerInterfaceFactoryInterface;
typedef struct StringUtil StringUtil;
typedef struct ABHashtable ABHashtable;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/layer/LayerInterfaceFactoryInterface.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDFlagLayerInterfaceFactory GDFlagLayerInterfaceFactory;
struct GDFlagLayerInterfaceFactory {
    LayerInterfaceFactoryInterface LayerInterfaceFactoryInterface_interface;
    LogUtil* logUtil;
    int32_t index;
};
extern const JavaRefs GDFlagLayerInterfaceFactory_refs;


GDFlagLayerInterfaceFactory* GDFlagLayerInterfaceFactory_new(void);

GDFlagLayerInterfaceFactory* GDFlagLayerInterfaceFactory_getInstance(void);

void GDFlagLayerInterfaceFactory_init(GDFlagLayerInterfaceFactory* this);

AllBinaryLayer* GDFlagLayerInterfaceFactory_getNextInstance(GDFlagLayerInterfaceFactory* this, ABHashtable* hashtable, int32_t x, int32_t y, int32_t z);
#define GDFlagLayerInterfaceFactory_new0 GDFlagLayerInterfaceFactory_new
#define GDFlagLayerInterfaceFactory_init0 GDFlagLayerInterfaceFactory_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDFlagLayerInterfaceFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDFlagLayerInterfaceFactory_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_H_AFTER_STRUCT

#include "org/allbinary/layer/LayerInterfaceFactoryInterface.h"

#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif

#if __has_include("org/allbinary/layer/AllBinaryLayer.h")
#include "org/allbinary/layer/AllBinaryLayer.h"
#endif

#endif // ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

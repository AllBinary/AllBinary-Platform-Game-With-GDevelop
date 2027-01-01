#ifndef ORG_ALLBINARY_GAME_LAYER_NULLGDGAMELAYERFACTORY_H
#define ORG_ALLBINARY_GAME_LAYER_NULLGDGAMELAYERFACTORY_H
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
typedef struct GDGameLayerFactory GDGameLayerFactory;
typedef struct GDRotationBehaviorFactory GDRotationBehaviorFactory;
typedef struct GDGameLayer GDGameLayer;
typedef struct AnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface;
typedef struct BasicAnimationInterfaceFactoryInterface BasicAnimationInterfaceFactoryInterface;
typedef struct NullRotationAnimationFactory NullRotationAnimationFactory;
typedef struct GroupFactory GroupFactory;
typedef struct GDObject GDObject;
typedef struct RectangleFactory RectangleFactory;
typedef struct BasicArrayListUtil BasicArrayListUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/GDGameLayerFactory.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct NullGDGameLayerFactory NullGDGameLayerFactory;
struct NullGDGameLayerFactory {
    GDGameLayerFactory base;
};
extern const JavaRefs NullGDGameLayerFactory_refs;

extern NullGDGameLayerFactory* NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY;

NullGDGameLayerFactory* NullGDGameLayerFactory_new(void);

void NullGDGameLayerFactory_init(NullGDGameLayerFactory* this);

GDGameLayer* NullGDGameLayerFactory_create(NullGDGameLayerFactory* this, GDObject* gdObject);
#define NullGDGameLayerFactory_new0 NullGDGameLayerFactory_new
#define NullGDGameLayerFactory_init0 NullGDGameLayerFactory_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void NullGDGameLayerFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void NullGDGameLayerFactory_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_NULLGDGAMELAYERFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_NULLGDGAMELAYERFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_NULLGDGAMELAYERFACTORY_H_AFTER_STRUCT

#include "org/allbinary/game/layer/GDGameLayerFactory.h"



#endif // ORG_ALLBINARY_GAME_LAYER_NULLGDGAMELAYERFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

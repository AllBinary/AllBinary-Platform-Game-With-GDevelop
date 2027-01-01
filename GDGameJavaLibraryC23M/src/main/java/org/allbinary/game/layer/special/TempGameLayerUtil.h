#ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_H
#define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_H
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
// package org.allbinary.game.layer.special

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct CollidableCompositeLayer CollidableCompositeLayer;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct TempGameLayerUtil TempGameLayerUtil;
struct TempGameLayerUtil {
    CollidableCompositeLayer** gameLayerArray;
};
extern const JavaRefs TempGameLayerUtil_refs;


TempGameLayerUtil* TempGameLayerUtil_new(void);
void TempGameLayerUtil_init(TempGameLayerUtil* this);
#define TempGameLayerUtil_new0 TempGameLayerUtil_new
#define TempGameLayerUtil_init0 TempGameLayerUtil_init

TempGameLayerUtil* TempGameLayerUtil_getInstance(void);

void TempGameLayerUtil_clear(TempGameLayerUtil* this);

void TempGameLayerUtil_clear2(TempGameLayerUtil* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void TempGameLayerUtil_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void TempGameLayerUtil_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_H_AFTER_STRUCT


#if __has_include("org/allbinary/game/layer/CollidableCompositeLayer.h")
#include "org/allbinary/game/layer/CollidableCompositeLayer.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

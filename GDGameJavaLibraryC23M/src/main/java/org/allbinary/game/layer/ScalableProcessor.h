#ifndef ORG_ALLBINARY_GAME_LAYER_SCALABLEPROCESSOR_H
#define ORG_ALLBINARY_GAME_LAYER_SCALABLEPROCESSOR_H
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
typedef struct ScalableBaseProcessor ScalableBaseProcessor;
typedef struct GDGameLayer GDGameLayer;
typedef struct IndexedAnimation IndexedAnimation;
typedef struct GDObject GDObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/ScalableBaseProcessor.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct ScalableProcessor ScalableProcessor;
struct ScalableProcessor {
    ScalableBaseProcessor base;
};
extern const JavaRefs ScalableProcessor_refs;


ScalableProcessor* ScalableProcessor_new(void);
void ScalableProcessor_init(ScalableProcessor* this);
#define ScalableProcessor_new0 ScalableProcessor_new
#define ScalableProcessor_init0 ScalableProcessor_init

ScalableProcessor* ScalableProcessor_getInstance(void);

void ScalableProcessor_process(ScalableProcessor* this, GDGameLayer* gameLayer, IndexedAnimation* initIndexedAnimationInterface);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void ScalableProcessor_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void ScalableProcessor_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_SCALABLEPROCESSOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_SCALABLEPROCESSOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_SCALABLEPROCESSOR_H_AFTER_STRUCT

#include "org/allbinary/game/layer/ScalableBaseProcessor.h"



#endif // ORG_ALLBINARY_GAME_LAYER_SCALABLEPROCESSOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

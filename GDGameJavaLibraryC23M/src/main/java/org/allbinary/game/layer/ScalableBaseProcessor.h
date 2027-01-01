#ifndef ORG_ALLBINARY_GAME_LAYER_SCALABLEBASEPROCESSOR_H
#define ORG_ALLBINARY_GAME_LAYER_SCALABLEBASEPROCESSOR_H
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
typedef struct GDGameLayer GDGameLayer;
typedef struct IndexedAnimation IndexedAnimation;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct ScalableBaseProcessor ScalableBaseProcessor;
struct ScalableBaseProcessor {
    char unused;
};
extern const JavaRefs ScalableBaseProcessor_refs;


ScalableBaseProcessor* ScalableBaseProcessor_new(void);
void ScalableBaseProcessor_init(ScalableBaseProcessor* this);
#define ScalableBaseProcessor_new0 ScalableBaseProcessor_new
#define ScalableBaseProcessor_init0 ScalableBaseProcessor_init

ScalableBaseProcessor* ScalableBaseProcessor_getInstance(void);

void ScalableBaseProcessor_process(ScalableBaseProcessor* this, GDGameLayer* gameLayer, IndexedAnimation* initIndexedAnimationInterface);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void ScalableBaseProcessor_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void ScalableBaseProcessor_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_SCALABLEBASEPROCESSOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_SCALABLEBASEPROCESSOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_SCALABLEBASEPROCESSOR_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYER_SCALABLEBASEPROCESSOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

#ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIORFACTORY_H
#define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIORFACTORY_H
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
typedef struct TempMovementBehavior TempMovementBehavior;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct TempMovementBehaviorFactory TempMovementBehaviorFactory;
struct TempMovementBehaviorFactory {
    TempMovementBehavior* movementBehavior;
};
extern const JavaRefs TempMovementBehaviorFactory_refs;


TempMovementBehaviorFactory* TempMovementBehaviorFactory_new(void);
void TempMovementBehaviorFactory_init(TempMovementBehaviorFactory* this);
#define TempMovementBehaviorFactory_new0 TempMovementBehaviorFactory_new
#define TempMovementBehaviorFactory_init0 TempMovementBehaviorFactory_init

TempMovementBehaviorFactory* TempMovementBehaviorFactory_getInstance(void);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void TempMovementBehaviorFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void TempMovementBehaviorFactory_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIORFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIORFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIORFACTORY_H_AFTER_STRUCT


#if __has_include("org/allbinary/game/layer/special/TempMovementBehavior.h")
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIORFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

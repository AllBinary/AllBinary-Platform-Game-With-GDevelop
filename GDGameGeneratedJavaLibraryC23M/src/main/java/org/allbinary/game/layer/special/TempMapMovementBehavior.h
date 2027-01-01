#ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMAPMOVEMENTBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMAPMOVEMENTBEHAVIOR_H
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
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct TempMapMovementBehavior TempMapMovementBehavior;
struct TempMapMovementBehavior {
    TempMovementBehavior base;
};
extern const JavaRefs TempMapMovementBehavior_refs;


TempMapMovementBehavior* TempMapMovementBehavior_new(void);
void TempMapMovementBehavior_init(TempMapMovementBehavior* this);
#define TempMapMovementBehavior_new0 TempMapMovementBehavior_new
#define TempMapMovementBehavior_init0 TempMapMovementBehavior_init

TempMapMovementBehavior* TempMapMovementBehavior_getInstance(void);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void TempMapMovementBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void TempMapMovementBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMAPMOVEMENTBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMAPMOVEMENTBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMAPMOVEMENTBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/layer/special/TempMovementBehavior.h"



#endif // ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMAPMOVEMENTBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

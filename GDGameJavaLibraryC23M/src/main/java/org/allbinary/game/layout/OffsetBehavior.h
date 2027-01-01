#ifndef ORG_ALLBINARY_GAME_LAYOUT_OFFSETBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYOUT_OFFSETBEHAVIOR_H
/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layout

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct BaseOffsetBehavior BaseOffsetBehavior;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layout/BaseOffsetBehavior.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct OffsetBehavior OffsetBehavior;
struct OffsetBehavior {
    BaseOffsetBehavior base;
};
extern const JavaRefs OffsetBehavior_refs;


OffsetBehavior* OffsetBehavior_new(void);
void OffsetBehavior_init(OffsetBehavior* this);
#define OffsetBehavior_new0 OffsetBehavior_new
#define OffsetBehavior_init0 OffsetBehavior_init

OffsetBehavior* OffsetBehavior_getInstance(void);

int32_t OffsetBehavior_PointX(OffsetBehavior* this, int32_t value);

int32_t OffsetBehavior_PointY(OffsetBehavior* this, int32_t value);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void OffsetBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void OffsetBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_OFFSETBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_OFFSETBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_OFFSETBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/layout/BaseOffsetBehavior.h"



#endif // ORG_ALLBINARY_GAME_LAYOUT_OFFSETBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

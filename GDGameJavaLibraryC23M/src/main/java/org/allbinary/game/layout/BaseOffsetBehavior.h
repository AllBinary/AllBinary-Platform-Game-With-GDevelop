#ifndef ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_H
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
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct BaseOffsetBehavior BaseOffsetBehavior;
struct BaseOffsetBehavior {
    char unused;
};
extern const JavaRefs BaseOffsetBehavior_refs;


BaseOffsetBehavior* BaseOffsetBehavior_new(void);
void BaseOffsetBehavior_init(BaseOffsetBehavior* this);
#define BaseOffsetBehavior_new0 BaseOffsetBehavior_new
#define BaseOffsetBehavior_init0 BaseOffsetBehavior_init

BaseOffsetBehavior* BaseOffsetBehavior_getInstance(void);

int32_t BaseOffsetBehavior_PointX(BaseOffsetBehavior* this, int32_t value);

int32_t BaseOffsetBehavior_PointY(BaseOffsetBehavior* this, int32_t value);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void BaseOffsetBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void BaseOffsetBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

#ifndef ORG_ALLBINARY_GAME_LAYOUT_BASEGDNODESTATS_H
#define ORG_ALLBINARY_GAME_LAYOUT_BASEGDNODESTATS_H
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
// package org.allbinary.game.layout

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct StringMaker StringMaker;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct BaseGDNodeStats BaseGDNodeStats;
struct BaseGDNodeStats {
    char unused;
};
extern const JavaRefs BaseGDNodeStats_refs;


BaseGDNodeStats* BaseGDNodeStats_new(void);
void BaseGDNodeStats_init(BaseGDNodeStats* this);
#define BaseGDNodeStats_new0 BaseGDNodeStats_new
#define BaseGDNodeStats_init0 BaseGDNodeStats_init

void BaseGDNodeStats_reset(BaseGDNodeStats* this);

void BaseGDNodeStats_push(BaseGDNodeStats* this, int32_t index, int32_t name);

void BaseGDNodeStats_log(BaseGDNodeStats* this, StringMaker* stringBuilder, void* anyType);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void BaseGDNodeStats_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void BaseGDNodeStats_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_BASEGDNODESTATS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_BASEGDNODESTATS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_BASEGDNODESTATS_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYOUT_BASEGDNODESTATS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

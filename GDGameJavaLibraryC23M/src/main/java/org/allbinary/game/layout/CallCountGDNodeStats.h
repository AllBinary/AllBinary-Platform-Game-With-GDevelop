#ifndef ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_H
#define ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_H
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
typedef struct CommonStrings CommonStrings;
typedef struct LogUtil LogUtil;
typedef struct StringMaker StringMaker;
typedef struct CommonSeps CommonSeps;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct CallCountGDNodeStats CallCountGDNodeStats;
struct CallCountGDNodeStats {
    LogUtil* logUtil;
    const char* TOTAL_CALLS;
    int32_t SIZE;
    int64_t** totalCalls;
};
extern const JavaRefs CallCountGDNodeStats_refs;


CallCountGDNodeStats* CallCountGDNodeStats_new(void);
void CallCountGDNodeStats_init(CallCountGDNodeStats* this);
#define CallCountGDNodeStats_new0 CallCountGDNodeStats_new
#define CallCountGDNodeStats_init0 CallCountGDNodeStats_init

void CallCountGDNodeStats_reset(CallCountGDNodeStats* this);

void CallCountGDNodeStats_push(CallCountGDNodeStats* this, int32_t index, int32_t name);

void CallCountGDNodeStats_log(CallCountGDNodeStats* this, StringMaker* stringBuilder);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void CallCountGDNodeStats_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void CallCountGDNodeStats_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_H_AFTER_STRUCT


#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

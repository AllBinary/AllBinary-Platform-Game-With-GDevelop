#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_H
#define ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_H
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
typedef struct BaseGDNodeStats BaseGDNodeStats;
typedef struct CallCountGDNodeStats CallCountGDNodeStats;
typedef struct CallStackGDNodeStats CallStackGDNodeStats;
typedef struct StringMaker StringMaker;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layout/BaseGDNodeStats.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDNodeStatsFactory GDNodeStatsFactory;
struct GDNodeStatsFactory {
    BaseGDNodeStats base;
    CallCountGDNodeStats* callCountGDNodeStats;
    CallStackGDNodeStats* callStackGDNodeStats;
};
extern const JavaRefs GDNodeStatsFactory_refs;


GDNodeStatsFactory* GDNodeStatsFactory_new(void);
void GDNodeStatsFactory_init(GDNodeStatsFactory* this);
#define GDNodeStatsFactory_new0 GDNodeStatsFactory_new
#define GDNodeStatsFactory_init0 GDNodeStatsFactory_init

BaseGDNodeStats* GDNodeStatsFactory_getInstance(void);

void GDNodeStatsFactory_reset(GDNodeStatsFactory* this);

void GDNodeStatsFactory_push(GDNodeStatsFactory* this, int32_t index, int32_t name);

void GDNodeStatsFactory_log(GDNodeStatsFactory* this, StringMaker* stringBuilder, void* anyType);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDNodeStatsFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDNodeStatsFactory_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_H_AFTER_STRUCT

#include "org/allbinary/game/layout/BaseGDNodeStats.h"

#if __has_include("org/allbinary/game/layout/CallCountGDNodeStats.h")
#include "org/allbinary/game/layout/CallCountGDNodeStats.h"
#endif
#if __has_include("org/allbinary/game/layout/CallStackGDNodeStats.h")
#include "org/allbinary/game/layout/CallStackGDNodeStats.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

#ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_H
#define ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_H
/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
typedef struct StringMaker StringMaker;
typedef struct CommonSeps CommonSeps;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDConditionWithGroupActions GDConditionWithGroupActions;
struct GDConditionWithGroupActions {
    BasicArrayList* groupWithActionsList;
    BasicArrayList* actionForGroupsList;
};
extern const JavaRefs GDConditionWithGroupActions_refs;

extern GDConditionWithGroupActions* GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS;

GDConditionWithGroupActions* GDConditionWithGroupActions_new(void);

void GDConditionWithGroupActions_init(GDConditionWithGroupActions* this);

void GDConditionWithGroupActions_append(GDConditionWithGroupActions* this, StringMaker* stringBuilder);
#define GDConditionWithGroupActions_new0 GDConditionWithGroupActions_new
#define GDConditionWithGroupActions_init0 GDConditionWithGroupActions_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDConditionWithGroupActions_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDConditionWithGroupActions_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_H_AFTER_STRUCT


#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

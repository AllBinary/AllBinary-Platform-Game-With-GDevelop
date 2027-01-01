#ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIOR_H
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
// package org.allbinary.game.layer.behavior

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct Graphics Graphics;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDBehavior GDBehavior;
struct GDBehavior {
    char unused;
};
extern const JavaRefs GDBehavior_refs;


GDBehavior* GDBehavior_new(void);
void GDBehavior_init(GDBehavior* this);
#define GDBehavior_new0 GDBehavior_new
#define GDBehavior_init0 GDBehavior_init

bool GDBehavior_process(GDBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIOR_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

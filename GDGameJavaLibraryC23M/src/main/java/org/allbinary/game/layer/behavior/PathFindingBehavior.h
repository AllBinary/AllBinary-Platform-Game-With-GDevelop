#ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_H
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
// package org.allbinary.game.layer.behavior

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDBehavior GDBehavior;
typedef struct Graphics Graphics;
typedef struct GDGameLayer GDGameLayer;
typedef struct PathFindingLayerInterface PathFindingLayerInterface;
typedef struct GDObject GDObject;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct PathFindingBehavior PathFindingBehavior;
struct PathFindingBehavior {
    GDBehavior base;
};
extern const JavaRefs PathFindingBehavior_refs;


PathFindingBehavior* PathFindingBehavior_new(void);

PathFindingBehavior* PathFindingBehavior_getInstance(void);

void PathFindingBehavior_init(PathFindingBehavior* this);

bool PathFindingBehavior_process(PathFindingBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics);

void PathFindingBehavior_setTarget(PathFindingBehavior* this, GDGameLayer* sourceGameLayer, GDGameLayer* targetGameLayer, int32_t x, int32_t y);
#define PathFindingBehavior_new0 PathFindingBehavior_new
#define PathFindingBehavior_init0 PathFindingBehavior_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void PathFindingBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void PathFindingBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/layer/behavior/GDBehavior.h"



#endif // ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

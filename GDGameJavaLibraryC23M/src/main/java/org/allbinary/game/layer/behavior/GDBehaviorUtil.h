#ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_H
#define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_H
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
typedef struct DraggableBehavior DraggableBehavior;
typedef struct PathFindingBehavior PathFindingBehavior;
typedef struct GDBehavior GDBehavior;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDBehaviorUtil GDBehaviorUtil;
struct GDBehaviorUtil {
    int32_t PATHFINDING_BEHAVIOR_INDEX;
    int32_t DRAGGABLE_BEHAVIOR_INDEX;
    int32_t PHYSICS2_BEHAVIOR_INDEX;
    int32_t TOPDOWNMOVEMENT_BEHAVIOR_INDEX;
    int32_t SPRITEPROJECTION_BEHAVIOR_INDEX;
    int32_t MAX;
};
extern const JavaRefs GDBehaviorUtil_refs;


GDBehaviorUtil* GDBehaviorUtil_new(void);
void GDBehaviorUtil_init(GDBehaviorUtil* this);
#define GDBehaviorUtil_new0 GDBehaviorUtil_new
#define GDBehaviorUtil_init0 GDBehaviorUtil_init

GDBehaviorUtil* GDBehaviorUtil_getInstance0(void);

GDBehavior* GDBehaviorUtil_getInstance2(GDBehaviorUtil* this, int32_t index);
#define GDBehaviorUtil_getInstance(...) JAVA_OVERLOADED(GDBehaviorUtil_getInstance, __VA_ARGS__)
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDBehaviorUtil_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDBehaviorUtil_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

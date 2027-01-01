#ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_H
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
typedef struct GDBehavior GDBehavior;
typedef struct Graphics Graphics;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDObject GDObject;
typedef struct GDUtil GDUtil;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct DestroyOutsideBehavior DestroyOutsideBehavior;
struct DestroyOutsideBehavior {
    GDBehavior base;
    GDUtil* gdUtil;
};
extern const JavaRefs DestroyOutsideBehavior_refs;


DestroyOutsideBehavior* DestroyOutsideBehavior_new(void);
void DestroyOutsideBehavior_init(DestroyOutsideBehavior* this);
#define DestroyOutsideBehavior_new0 DestroyOutsideBehavior_new
#define DestroyOutsideBehavior_init0 DestroyOutsideBehavior_init

bool DestroyOutsideBehavior_process4(DestroyOutsideBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics);

bool DestroyOutsideBehavior_process5(DestroyOutsideBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics, double border);

bool DestroyOutsideBehavior_process7(DestroyOutsideBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics, double border, int32_t sceneWidth, int32_t sceneHeight);

int32_t DestroyOutsideBehavior_SceneWindowWidth(DestroyOutsideBehavior* this);

int32_t DestroyOutsideBehavior_SceneWindowHeight(DestroyOutsideBehavior* this);
#define DestroyOutsideBehavior_process(...) JAVA_OVERLOADED(DestroyOutsideBehavior_process, __VA_ARGS__)
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void DestroyOutsideBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void DestroyOutsideBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/layer/behavior/GDBehavior.h"

#if __has_include("org/allbinary/game/layout/GDUtil.h")
#include "org/allbinary/game/layout/GDUtil.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

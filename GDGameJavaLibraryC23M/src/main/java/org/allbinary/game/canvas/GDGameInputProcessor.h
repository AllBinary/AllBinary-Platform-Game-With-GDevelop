#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H
#define ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H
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
// package org.allbinary.game.canvas

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDSpecialAnimation GDSpecialAnimation;
typedef struct GDSceneGlobals GDSceneGlobals;
typedef struct Animation Animation;
typedef struct SpecialAnimation SpecialAnimation;
typedef struct GameInputStrings GameInputStrings;
typedef struct PlayerGameInput PlayerGameInput;
typedef struct PlayerInput PlayerInput;
typedef struct GameKeyEvent GameKeyEvent;
typedef struct AllBinaryLayerManager AllBinaryLayerManager;
typedef struct CommonStrings CommonStrings;
typedef struct LogUtil LogUtil;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameInputProcessor GDGameInputProcessor;
struct GDGameInputProcessor {
    LogUtil* logUtil;
    GameInputStrings* gameInputStrings;
    BasicArrayList* gameKeyEventList;
    BasicArrayList* removalGameKeyEventList;
    BasicArrayList* keyEventList;
    BasicArrayList* removalKeyEventList;
    PlayerGameInput* playerGameInput;
};


GDGameInputProcessor* GDGameInputProcessor_new(void);
void GDGameInputProcessor_init(GDGameInputProcessor* this);

void GDGameInputProcessor_process(GDGameInputProcessor* this, AllBinaryLayerManager* allbinaryLayerManager, Animation* specialAnimation);

void GDGameInputProcessor_processInput(GDGameInputProcessor* this, AllBinaryLayerManager* allbinaryLayerManager);

PlayerGameInput* GDGameInputProcessor_getPlayerGameInput(GDGameInputProcessor* this);

BasicArrayList* GDGameInputProcessor_getGameKeyEventList(GDGameInputProcessor* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameInputProcessor_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameInputProcessor_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H_AFTER_STRUCT

#include "java/lang/Integer.h"

#if __has_include("org/allbinary/game/input/GameInputStrings.h")
#include "org/allbinary/game/input/GameInputStrings.h"
#endif
#if __has_include("org/allbinary/game/input/PlayerGameInput.h")
#include "org/allbinary/game/input/PlayerGameInput.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif

#if __has_include("org/allbinary/game/input/PlayerGameInput.h")
#include "org/allbinary/game/input/PlayerGameInput.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif

#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

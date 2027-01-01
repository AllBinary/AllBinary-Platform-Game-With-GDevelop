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
typedef struct GDSceneGlobals GDSceneGlobals;
typedef struct GDSpecialAnimation GDSpecialAnimation;
typedef struct Canvas Canvas;
typedef struct Animation Animation;
typedef struct GDRGameInputProcessor GDRGameInputProcessor;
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
#include "java/util/WeakHashMap.h"
#include "java/util/concurrent/ConcurrentLinkedQueue.h"
#include "java/lang/Integer.h"
#include "java/lang/Boolean.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameInputProcessor_PhysicalKey GDGameInputProcessor_PhysicalKey;
typedef struct GDGameInputProcessor GDGameInputProcessor;
struct GDGameInputProcessor {
    LogUtil* logUtil;
    GameInputStrings* gameInputStrings;
    bool* heldLetters;
    ConcurrentLinkedQueue* currentLetters;
    GameKeyEvent** digitEvents;
    GameKeyEvent* physicalSpace;
    GameKeyEvent* physicalControl;
    BasicArrayList* gameKeyEventList;
    BasicArrayList* removalGameKeyEventList;
    BasicArrayList* keyEventList;
    BasicArrayList* removalKeyEventList;
    PlayerGameInput* playerGameInput;
};
extern const JavaRefs GDGameInputProcessor_refs;


GDGameInputProcessor* GDGameInputProcessor_new(void);
void GDGameInputProcessor_init(GDGameInputProcessor* this);
#define GDGameInputProcessor_new0 GDGameInputProcessor_new
#define GDGameInputProcessor_init0 GDGameInputProcessor_init

bool GDGameInputProcessor_enqueueBoundLetter(int32_t letter, bool down);

void GDGameInputProcessor_registerLetterInput(GDSceneGlobals* scene);

bool GDGameInputProcessor_enqueueLetter(int32_t letter, bool down);




bool GDGameInputProcessor_enqueueDigit(int32_t digit, bool down);

bool GDGameInputProcessor_enqueueControl(bool down);

bool GDGameInputProcessor_enqueueSpace(bool down);

bool GDGameInputProcessor_enqueueReturn(bool down);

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

#include "java/util/WeakHashMap.h"
#include "java/util/concurrent/ConcurrentLinkedQueue.h"
#include "java/lang/Integer.h"
#include "java/lang/Boolean.h"

#if __has_include("org/allbinary/game/input/GameInputStrings.h")
#include "org/allbinary/game/input/GameInputStrings.h"
#endif
#if __has_include("org/allbinary/game/input/PlayerGameInput.h")
#include "org/allbinary/game/input/PlayerGameInput.h"
#endif
#if __has_include("org/allbinary/game/input/event/GameKeyEvent.h")
#include "org/allbinary/game/input/event/GameKeyEvent.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif

#if __has_include("org/allbinary/game/input/PlayerGameInput.h")
#include "org/allbinary/game/input/PlayerGameInput.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif

#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

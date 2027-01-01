#ifndef ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_H
#define ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_H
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
// package org.allbinary.game.input

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct PlayerGameInput PlayerGameInput;
typedef struct DownKeyEventListenerInterface DownKeyEventListenerInterface;
typedef struct UpKeyEventListenerInterface UpKeyEventListenerInterface;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/input/event/DownKeyEventListenerInterface.h"
#include "org/allbinary/game/input/event/UpKeyEventListenerInterface.h"
// #include "org/allbinary/logic/communication/log/LogUtil.h"
#include "java/lang/Integer.h"
#include "org/allbinary/game/input/PlayerGameInput.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct PlayerInput PlayerInput;
struct PlayerInput {
    PlayerGameInput base;
    DownKeyEventListenerInterface DownKeyEventListenerInterface_interface;
    UpKeyEventListenerInterface UpKeyEventListenerInterface_interface;
    BasicArrayList* keyEventList;
    BasicArrayList* removalKeyEventList;
};
extern const JavaRefs PlayerInput_refs;


PlayerInput* PlayerInput_new(BasicArrayList* keyEventList, BasicArrayList* removalKeyEventList, BasicArrayList* gameKeyEventList, BasicArrayList* removalGameKeyEventList, int32_t playerInputId);

void PlayerInput_init(PlayerInput* this, BasicArrayList* keyEventList, BasicArrayList* removalKeyEventList, BasicArrayList* gameKeyEventList, BasicArrayList* removalGameKeyEventList, int32_t playerInputId);

void PlayerInput_onDownKey(PlayerInput* this, int32_t keyInteger);

void PlayerInput_onUpKeyEvent(PlayerInput* this, int32_t keyInteger);

void PlayerInput_addKey(PlayerInput* this, int32_t keyInteger);

void PlayerInput_addKeyForRemoval(PlayerInput* this, int32_t keyInteger);

bool PlayerInput_isKeyForRemoval(PlayerInput* this, int32_t keyInteger);

void PlayerInput_clear(PlayerInput* this);

void PlayerInput_removeNonAIInputGameKeyEvents(PlayerInput* this);

void PlayerInput_update(PlayerInput* this);
#define PlayerInput_new5 PlayerInput_new
#define PlayerInput_init5 PlayerInput_init
#ifndef PlayerInput_onPressGameKeyEvent
#define PlayerInput_onPressGameKeyEvent PlayerGameInput_onPressGameKeyEvent
#endif
#ifndef PlayerInput_onDownGameKeyEvent
#define PlayerInput_onDownGameKeyEvent PlayerGameInput_onDownGameKeyEvent
#endif
#ifndef PlayerInput_onDownKeyEvent
#define PlayerInput_onDownKeyEvent PlayerGameInput_onDownKeyEvent
#endif
#ifndef PlayerInput_onUpGameKeyEvent
#define PlayerInput_onUpGameKeyEvent PlayerGameInput_onUpGameKeyEvent
#endif
#ifndef PlayerInput_onEvent
#define PlayerInput_onEvent PlayerGameInput_onEvent
#endif
#ifndef PlayerInput_getPlayerInputId
#define PlayerInput_getPlayerInputId PlayerGameInput_getPlayerInputId
#endif
#ifndef PlayerInput_add
#define PlayerInput_add GameInput_add
#endif
#ifndef PlayerInput_addForRemoval
#define PlayerInput_addForRemoval GameInput_addForRemoval
#endif
#ifndef PlayerInput_isForRemoval
#define PlayerInput_isForRemoval GameInput_isForRemoval
#endif
#ifndef PlayerInput_getRemovalGameKeyEventList
#define PlayerInput_getRemovalGameKeyEventList GameInput_getRemovalGameKeyEventList
#endif
#ifndef PlayerInput_getGameKeyEventList
#define PlayerInput_getGameKeyEventList GameInput_getGameKeyEventList
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void PlayerInput_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void PlayerInput_register(void);


#endif // ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_H_AFTER_STRUCT

#include "org/allbinary/game/input/event/DownKeyEventListenerInterface.h"
#include "org/allbinary/game/input/event/UpKeyEventListenerInterface.h"
// #include "org/allbinary/logic/communication/log/LogUtil.h"
#include "java/lang/Integer.h"
#include "org/allbinary/game/input/PlayerGameInput.h"

#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

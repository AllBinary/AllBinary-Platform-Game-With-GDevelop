#ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUT_H
#define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUT_H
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
// package org.allbinary.game.layer.form

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct KeyInterface KeyInterface;
typedef struct DownGameKeyEventListenerInterface DownGameKeyEventListenerInterface;
typedef struct DownKeyEventListenerInterface DownKeyEventListenerInterface;
typedef struct GameKeyEvent GameKeyEvent;
typedef struct RawKeyEventListener RawKeyEventListener;
typedef struct BaseMotionGestureEventListener BaseMotionGestureEventListener;
typedef struct MotionGestureEvent MotionGestureEvent;
typedef struct AllBinaryEventObject AllBinaryEventObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/input/KeyInterface.h"
#include "org/allbinary/game/input/event/DownGameKeyEventListenerInterface.h"
#include "org/allbinary/game/input/event/DownKeyEventListenerInterface.h"
// #include "org/allbinary/game/input/event/GameKeyEventListenerInterface.h"
#include "org/allbinary/game/input/event/RawKeyEventListener.h"
// #include "org/allbinary/game/input/event/UpGameKeyEventListenerInterface.h"
#include "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDFormInput GDFormInput;
struct GDFormInput {
    KeyInterface KeyInterface_interface;
    DownGameKeyEventListenerInterface DownGameKeyEventListenerInterface_interface;
    BaseMotionGestureEventListener BaseMotionGestureEventListener_interface;
    RawKeyEventListener RawKeyEventListener_interface;
    DownKeyEventListenerInterface DownKeyEventListenerInterface_interface;
};


GDFormInput* GDFormInput_new(void);
void GDFormInput_init(GDFormInput* this);

void GDFormInput_onEventRaw(GDFormInput* this, int32_t keyCode, int32_t deviceId, bool repeated);

void GDFormInput_onEvent(GDFormInput* this, AllBinaryEventObject* eventObject);

void GDFormInput_onPressGameKeyEvent(GDFormInput* this, GameKeyEvent* gameKeyEvent);

void GDFormInput_onDownGameKeyEvent(GDFormInput* this, GameKeyEvent* gameKeyEvent);

void GDFormInput_onDownKeyEvent(GDFormInput* this, GameKeyEvent* keyInteger);

void GDFormInput_onDownKey(GDFormInput* this, int32_t keyInteger);

void GDFormInput_onUpGameKeyEvent(GDFormInput* this, GameKeyEvent* gameKeyEvent);

void GDFormInput_onMotionGestureEvent(GDFormInput* this, MotionGestureEvent* motionGestureEvent);

void GDFormInput_onScrolledMotionGestureEvent(GDFormInput* this, MotionGestureEvent* motionGestureEvent);

void GDFormInput_keyPressed(GDFormInput* this, int32_t keyCode);

void GDFormInput_keyReleased(GDFormInput* this, int32_t keyCode);

void GDFormInput_keyPressedByDevice(GDFormInput* this, int32_t keyCode, int32_t deviceId);

void GDFormInput_keyReleasedByDevice(GDFormInput* this, int32_t keyCode, int32_t deviceId);

void GDFormInput_reset(GDFormInput* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDFormInput_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDFormInput_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUT_H_AFTER_STRUCT

#include "org/allbinary/game/input/KeyInterface.h"
#include "org/allbinary/game/input/event/DownGameKeyEventListenerInterface.h"
#include "org/allbinary/game/input/event/DownKeyEventListenerInterface.h"
// #include "org/allbinary/game/input/event/GameKeyEventListenerInterface.h"
#include "org/allbinary/game/input/event/RawKeyEventListener.h"
// #include "org/allbinary/game/input/event/UpGameKeyEventListenerInterface.h"
#include "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h"
#include "java/lang/Integer.h"



#endif // ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

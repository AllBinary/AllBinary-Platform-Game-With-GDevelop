#ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDFORM_H
#define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORM_H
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
typedef struct GDGameLayerItemStateListener GDGameLayerItemStateListener;
typedef struct DownKeyEventListenerInterface DownKeyEventListenerInterface;
typedef struct GameKeyEvent GameKeyEvent;
typedef struct RawKeyEventListener RawKeyEventListener;
typedef struct GDGameLayer GDGameLayer;
typedef struct MotionGestureEvent MotionGestureEvent;
typedef struct AllBinaryEventObject AllBinaryEventObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/input/event/DownKeyEventListenerInterface.h"
#include "org/allbinary/game/input/event/RawKeyEventListener.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDForm GDForm;
struct GDForm {
    RawKeyEventListener RawKeyEventListener_interface;
    DownKeyEventListenerInterface DownKeyEventListenerInterface_interface;
};


GDForm* GDForm_new(void);

void GDForm_init(GDForm* this);

void GDForm_onEventRaw(GDForm* this, int32_t keyCode, int32_t deviceId, bool repeated);

void GDForm_submit(GDForm* this);

void GDForm_open(GDForm* this);

void GDForm_close(GDForm* this);

void GDForm_onMotionGestureEvent(GDForm* this, MotionGestureEvent* motionGestureEvent);

void GDForm_onPressGameKeyEvent(GDForm* this, GameKeyEvent* gameKeyEvent);

void GDForm_onDownGameKeyEvent(GDForm* this, GameKeyEvent* gameKeyEvent);

void GDForm_onDownKeyEvent(GDForm* this, GameKeyEvent* keyInteger);

void GDForm_onDownKey(GDForm* this, int32_t keyInteger);

void GDForm_onUpGameKeyEvent(GDForm* this, GameKeyEvent* gameKeyEvent);

void GDForm_onEvent(GDForm* this, AllBinaryEventObject* eventObject);

int32_t GDForm_append(GDForm* this, GDGameLayer* gameLayerAsItem);

void GDForm_delete(GDForm* this, int32_t itemNum);

void GDForm_deleteAll(GDForm* this);

GDGameLayer* GDForm_get(GDForm* this, int32_t itemNum);

int32_t GDForm_getHeight(GDForm* this);

int32_t GDForm_getWidth(GDForm* this);

void GDForm_insert(GDForm* this, int32_t itemNum, GDGameLayer* gameLayerAsItem);

void GDForm_set(GDForm* this, int32_t itemNum, GDGameLayer* gameLayerAsItem);

void GDForm_setItemStateListener(GDForm* this, GDGameLayerItemStateListener* iListener);

int32_t GDForm_size(GDForm* this);

void GDForm_fireItemStateListener2(GDForm* this, GDGameLayer* gameLayerAsItem);

void GDForm_fireItemStateListener1(GDForm* this);

void GDForm_hideNotify(GDForm* this);

void GDForm_keyPressed(GDForm* this, int32_t keyCode);

void GDForm_keyReleased(GDForm* this, int32_t keyCode);

void GDForm_keyRepeated(GDForm* this, int32_t keyCode);

void GDForm_keyPressedByDevice(GDForm* this, int32_t keyCode, int32_t deviceId);

void GDForm_keyReleasedByDevice(GDForm* this, int32_t keyCode, int32_t deviceId);

void GDForm_showNotify(GDForm* this);

int32_t GDForm_traverse(GDForm* this, int32_t keyCode, int32_t top, int32_t bottom);




void GDForm_reset(GDForm* this);
#define GDForm_fireItemStateListener(...) JAVA_OVERLOADED(GDForm_fireItemStateListener, __VA_ARGS__)
#define GDForm_new0 GDForm_new
#define GDForm_init0 GDForm_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDForm_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDForm_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_FORM_GDFORM_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDFORM_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORM_H_AFTER_STRUCT

#include "org/allbinary/game/input/event/DownKeyEventListenerInterface.h"
#include "org/allbinary/game/input/event/RawKeyEventListener.h"
#include "java/lang/Integer.h"


#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

#endif // ORG_ALLBINARY_GAME_LAYER_FORM_GDFORM_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

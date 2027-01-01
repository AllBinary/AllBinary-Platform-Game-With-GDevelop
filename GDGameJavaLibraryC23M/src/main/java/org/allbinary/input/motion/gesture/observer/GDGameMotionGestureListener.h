#ifndef ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_H
#define ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_H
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
// package org.allbinary.input.motion.gesture.observer

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct MotionGestureEventListener MotionGestureEventListener;
typedef struct MotionGestureEvent MotionGestureEvent;
typedef struct ABToGBUtil ABToGBUtil;
typedef struct AllBinaryGameLayerManager AllBinaryGameLayerManager;
typedef struct CollidableDestroyableDamageableLayer CollidableDestroyableDamageableLayer;
typedef struct GPoint GPoint;
typedef struct MotionGestureInput MotionGestureInput;
typedef struct TouchMotionGestureFactory TouchMotionGestureFactory;
typedef struct ForcedLogUtil ForcedLogUtil;
typedef struct LogUtil LogUtil;
typedef struct StringMaker StringMaker;
typedef struct StringUtil StringUtil;
typedef struct AllBinaryEventObject AllBinaryEventObject;
typedef struct RectangleCollisionUtil RectangleCollisionUtil;
typedef struct CommonStrings CommonStrings;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEventListener.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameMotionGestureListener GDGameMotionGestureListener;
struct GDGameMotionGestureListener {
    MotionGestureEventListener MotionGestureEventListener_interface;
    LogUtil* logUtil;
    CommonStrings* commonStrings;
    RectangleCollisionUtil* rectangleCollisionUtil;
    BasicArrayList* gameLayerDraggedList;
};
extern const JavaRefs GDGameMotionGestureListener_refs;


GDGameMotionGestureListener* GDGameMotionGestureListener_new(void);

void GDGameMotionGestureListener_init(GDGameMotionGestureListener* this);

void GDGameMotionGestureListener_onEvent(GDGameMotionGestureListener* this, AllBinaryEventObject* eventObject);

void GDGameMotionGestureListener_onUpMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev);

void GDGameMotionGestureListener_onDownMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev);

void GDGameMotionGestureListener_onLeftMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev);

void GDGameMotionGestureListener_onRightMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev);

void GDGameMotionGestureListener_onDiagonalDownRightMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev);

void GDGameMotionGestureListener_onDiagonalDownLeftMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev);

void GDGameMotionGestureListener_onDiagonalUpRightMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev);

void GDGameMotionGestureListener_onDiagonalUpLeftMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev);

void GDGameMotionGestureListener_onScrolledMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* motionGestureEvent);

void GDGameMotionGestureListener_onPressedMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev);

void GDGameMotionGestureListener_released(GDGameMotionGestureListener* this, MotionGestureEvent* ev);

void GDGameMotionGestureListener_onMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev);
#define GDGameMotionGestureListener_new0 GDGameMotionGestureListener_new
#define GDGameMotionGestureListener_init0 GDGameMotionGestureListener_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameMotionGestureListener_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameMotionGestureListener_register(void);


#endif // ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_H_AFTER_STRUCT
#define ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_H_AFTER_STRUCT

#include "org/allbinary/input/motion/gesture/observer/MotionGestureEventListener.h"

#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/math/RectangleCollisionUtil.h")
#include "org/allbinary/math/RectangleCollisionUtil.h"
#endif
#if __has_include("org/allbinary/string/CommonStrings.h")
#include "org/allbinary/string/CommonStrings.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

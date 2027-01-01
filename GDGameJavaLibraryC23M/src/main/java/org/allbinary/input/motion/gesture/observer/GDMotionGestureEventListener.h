#ifndef ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDMOTIONGESTUREEVENTLISTENER_H
#define ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDMOTIONGESTUREEVENTLISTENER_H
/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
typedef struct BaseMotionGestureEventListener BaseMotionGestureEventListener;
typedef struct MotionGestureEvent MotionGestureEvent;
typedef struct AllBinaryEventObject AllBinaryEventObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDMotionGestureEventListener GDMotionGestureEventListener;
struct GDMotionGestureEventListener {
    BaseMotionGestureEventListener BaseMotionGestureEventListener_interface;
    bool initialized;
};
extern const JavaRefs GDMotionGestureEventListener_refs;

extern GDMotionGestureEventListener* GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER;

GDMotionGestureEventListener* GDMotionGestureEventListener_new(void);
void GDMotionGestureEventListener_init(GDMotionGestureEventListener* this);
#define GDMotionGestureEventListener_new0 GDMotionGestureEventListener_new
#define GDMotionGestureEventListener_init0 GDMotionGestureEventListener_init

void GDMotionGestureEventListener_onEvent(GDMotionGestureEventListener* this, AllBinaryEventObject* eventObject);

void GDMotionGestureEventListener_onMotionGestureEvent(GDMotionGestureEventListener* this, MotionGestureEvent* motionGestureEvent);

void GDMotionGestureEventListener_onScrolledMotionGestureEvent(GDMotionGestureEventListener* this, MotionGestureEvent* motionGestureEvent);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDMotionGestureEventListener_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDMotionGestureEventListener_register(void);


#endif // ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDMOTIONGESTUREEVENTLISTENER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDMOTIONGESTUREEVENTLISTENER_H_AFTER_STRUCT
#define ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDMOTIONGESTUREEVENTLISTENER_H_AFTER_STRUCT

#include "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h"



#endif // ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDMOTIONGESTUREEVENTLISTENER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

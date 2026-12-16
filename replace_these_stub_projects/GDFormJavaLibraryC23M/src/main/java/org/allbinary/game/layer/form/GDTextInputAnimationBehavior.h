#ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIOR_H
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
typedef struct GDItemAnimationBehavior GDItemAnimationBehavior;
typedef struct GDGameLayerItemStateListener GDGameLayerItemStateListener;
typedef struct AnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface;
typedef struct IndexedAnimation IndexedAnimation;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDObject GDObject;
typedef struct MotionGestureEvent MotionGestureEvent;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/form/GDItemAnimationBehavior.h"
#include "org/allbinary/game/layer/form/GDGameLayerItemStateListener.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDTextInputAnimationBehavior GDTextInputAnimationBehavior;
struct GDTextInputAnimationBehavior {
    GDItemAnimationBehavior base;
    GDGameLayerItemStateListener GDGameLayerItemStateListener_interface;
};


GDTextInputAnimationBehavior* GDTextInputAnimationBehavior_new(void);

void GDTextInputAnimationBehavior_init(GDTextInputAnimationBehavior* this);

IndexedAnimation** GDTextInputAnimationBehavior_initMethod(GDTextInputAnimationBehavior* this, GDObject* gdObject, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray);

void (GDTextInputAnimationBehavior_setAnimationArray)(GDTextInputAnimationBehavior* this, IndexedAnimation** animationArray);

void GDTextInputAnimationBehavior_add(GDTextInputAnimationBehavior* this, GDGameLayer* gameLayer);

void GDTextInputAnimationBehavior_itemStateChanged(GDTextInputAnimationBehavior* this, GDGameLayer* gameLayerAsItem);

void GDTextInputAnimationBehavior_onMotionGestureEvent(GDTextInputAnimationBehavior* this, MotionGestureEvent* motionGestureEvent);

void GDTextInputAnimationBehavior_keyPressed(GDTextInputAnimationBehavior* this, int32_t keyCode);

void GDTextInputAnimationBehavior_setFocus(GDTextInputAnimationBehavior* this, bool hasFocus);
#define GDTextInputAnimationBehavior_setAnimationArray(java_this, a1) _Generic((a1), IndexedAnimation**: (GDTextInputAnimationBehavior_setAnimationArray)((java_this), _Generic((a1), IndexedAnimation**: (a1), default: (IndexedAnimation**) 0)), default: GDAnimationBehaviorBase_setAnimationArray((void*) (java_this), _Generic((a1), IndexedAnimation**: 0, default: (a1))))
#define GDTextInputAnimationBehavior_new0 GDTextInputAnimationBehavior_new
#define GDTextInputAnimationBehavior_init0 GDTextInputAnimationBehavior_init
#ifndef GDTextInputAnimationBehavior_select
#define GDTextInputAnimationBehavior_select GDItemAnimationBehavior_select
#endif
#ifndef GDTextInputAnimationBehavior_isFocusable
#define GDTextInputAnimationBehavior_isFocusable GDItemAnimationBehavior_isFocusable
#endif
#ifndef GDTextInputAnimationBehavior_hasFocus
#define GDTextInputAnimationBehavior_hasFocus GDItemAnimationBehavior_hasFocus
#endif
#ifndef GDTextInputAnimationBehavior_traverse
#define GDTextInputAnimationBehavior_traverse GDItemAnimationBehavior_traverse
#endif
#ifndef GDTextInputAnimationBehavior_getInstance
#define GDTextInputAnimationBehavior_getInstance GDAnimationBehaviorBase_getInstance
#endif
#ifndef GDTextInputAnimationBehavior_set
#define GDTextInputAnimationBehavior_set GDAnimationBehaviorBase_set
#endif
#ifndef GDTextInputAnimationBehavior_setRotation
#define GDTextInputAnimationBehavior_setRotation GDAnimationBehaviorBase_setRotation
#endif
#ifndef GDTextInputAnimationBehavior_animate
#define GDTextInputAnimationBehavior_animate GDAnimationBehaviorBase_animate
#endif
#ifndef GDTextInputAnimationBehavior_toString
#define GDTextInputAnimationBehavior_toString GDAnimationBehaviorBase_toString
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDTextInputAnimationBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDTextInputAnimationBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/layer/form/GDItemAnimationBehavior.h"
#include "org/allbinary/game/layer/form/GDGameLayerItemStateListener.h"



#endif // ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

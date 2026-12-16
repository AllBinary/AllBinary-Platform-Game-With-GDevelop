#ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIOR_H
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
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/form/GDItemAnimationBehavior.h"
#include "org/allbinary/game/layer/form/GDGameLayerItemStateListener.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSliderAnimationBehavior GDSliderAnimationBehavior;
struct GDSliderAnimationBehavior {
    GDItemAnimationBehavior base;
    GDGameLayerItemStateListener GDGameLayerItemStateListener_interface;
};


GDSliderAnimationBehavior* GDSliderAnimationBehavior_new(void);

void GDSliderAnimationBehavior_init(GDSliderAnimationBehavior* this);

IndexedAnimation** GDSliderAnimationBehavior_initMethod(GDSliderAnimationBehavior* this, GDObject* gdObject, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray);

void (GDSliderAnimationBehavior_setAnimationArray)(GDSliderAnimationBehavior* this, IndexedAnimation** animationArray);

void GDSliderAnimationBehavior_setValue(GDSliderAnimationBehavior* this, int32_t value);

void GDSliderAnimationBehavior_add(GDSliderAnimationBehavior* this, GDGameLayer* gameLayer);

void GDSliderAnimationBehavior_itemStateChanged(GDSliderAnimationBehavior* this, GDGameLayer* gameLayerAsItem);

int32_t GDSliderAnimationBehavior_Value(GDSliderAnimationBehavior* this);
#define GDSliderAnimationBehavior_setAnimationArray(java_this, a1) _Generic((a1), IndexedAnimation**: (GDSliderAnimationBehavior_setAnimationArray)((java_this), _Generic((a1), IndexedAnimation**: (a1), default: (IndexedAnimation**) 0)), default: GDAnimationBehaviorBase_setAnimationArray((void*) (java_this), _Generic((a1), IndexedAnimation**: 0, default: (a1))))
#define GDSliderAnimationBehavior_new0 GDSliderAnimationBehavior_new
#define GDSliderAnimationBehavior_init0 GDSliderAnimationBehavior_init
#ifndef GDSliderAnimationBehavior_select
#define GDSliderAnimationBehavior_select GDItemAnimationBehavior_select
#endif
#ifndef GDSliderAnimationBehavior_onMotionGestureEvent
#define GDSliderAnimationBehavior_onMotionGestureEvent GDItemAnimationBehavior_onMotionGestureEvent
#endif
#ifndef GDSliderAnimationBehavior_keyPressed
#define GDSliderAnimationBehavior_keyPressed GDItemAnimationBehavior_keyPressed
#endif
#ifndef GDSliderAnimationBehavior_isFocusable
#define GDSliderAnimationBehavior_isFocusable GDItemAnimationBehavior_isFocusable
#endif
#ifndef GDSliderAnimationBehavior_setFocus
#define GDSliderAnimationBehavior_setFocus GDItemAnimationBehavior_setFocus
#endif
#ifndef GDSliderAnimationBehavior_hasFocus
#define GDSliderAnimationBehavior_hasFocus GDItemAnimationBehavior_hasFocus
#endif
#ifndef GDSliderAnimationBehavior_traverse
#define GDSliderAnimationBehavior_traverse GDItemAnimationBehavior_traverse
#endif
#ifndef GDSliderAnimationBehavior_getInstance
#define GDSliderAnimationBehavior_getInstance GDAnimationBehaviorBase_getInstance
#endif
#ifndef GDSliderAnimationBehavior_set
#define GDSliderAnimationBehavior_set GDAnimationBehaviorBase_set
#endif
#ifndef GDSliderAnimationBehavior_setRotation
#define GDSliderAnimationBehavior_setRotation GDAnimationBehaviorBase_setRotation
#endif
#ifndef GDSliderAnimationBehavior_animate
#define GDSliderAnimationBehavior_animate GDAnimationBehaviorBase_animate
#endif
#ifndef GDSliderAnimationBehavior_toString
#define GDSliderAnimationBehavior_toString GDAnimationBehaviorBase_toString
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSliderAnimationBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSliderAnimationBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/layer/form/GDItemAnimationBehavior.h"
#include "org/allbinary/game/layer/form/GDGameLayerItemStateListener.h"



#endif // ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

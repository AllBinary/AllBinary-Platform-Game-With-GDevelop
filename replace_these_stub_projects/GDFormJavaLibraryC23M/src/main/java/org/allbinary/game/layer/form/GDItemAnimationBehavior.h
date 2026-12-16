#ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDITEMANIMATIONBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_FORM_GDITEMANIMATIONBEHAVIOR_H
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
typedef struct GameKey GameKey;
typedef struct GameKeyFactory GameKeyFactory;
typedef struct GDAnimationBehaviorBase GDAnimationBehaviorBase;
typedef struct MotionGestureEvent MotionGestureEvent;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDItemAnimationBehavior GDItemAnimationBehavior;
struct GDItemAnimationBehavior {
    GDAnimationBehaviorBase base;
    GameKeyFactory* gameKeyFactory;
    bool hasFocus;
};


GDItemAnimationBehavior* GDItemAnimationBehavior_new(void);
void GDItemAnimationBehavior_init(GDItemAnimationBehavior* this);

int32_t GDItemAnimationBehavior_select(GDItemAnimationBehavior* this, GameKey* gameKey, int32_t keyCode);

void GDItemAnimationBehavior_onMotionGestureEvent(GDItemAnimationBehavior* this, MotionGestureEvent* motionGestureEvent);

void GDItemAnimationBehavior_keyPressed(GDItemAnimationBehavior* this, int32_t keyCode);

bool GDItemAnimationBehavior_isFocusable(GDItemAnimationBehavior* this);

void GDItemAnimationBehavior_setFocus(GDItemAnimationBehavior* this, bool hasFocus);

bool GDItemAnimationBehavior_hasFocus(GDItemAnimationBehavior* this);

int32_t GDItemAnimationBehavior_traverse(GDItemAnimationBehavior* this, int32_t gameKeyCode, int32_t top, int32_t bottom, bool action);
#ifndef GDItemAnimationBehavior_getInstance
#define GDItemAnimationBehavior_getInstance GDAnimationBehaviorBase_getInstance
#endif
#ifndef GDItemAnimationBehavior_setAnimationArray
#define GDItemAnimationBehavior_setAnimationArray GDAnimationBehaviorBase_setAnimationArray
#endif
#ifndef GDItemAnimationBehavior_add
#define GDItemAnimationBehavior_add GDAnimationBehaviorBase_add
#endif
#ifndef GDItemAnimationBehavior_set
#define GDItemAnimationBehavior_set GDAnimationBehaviorBase_set
#endif
#ifndef GDItemAnimationBehavior_setRotation
#define GDItemAnimationBehavior_setRotation GDAnimationBehaviorBase_setRotation
#endif
#ifndef GDItemAnimationBehavior_animate
#define GDItemAnimationBehavior_animate GDAnimationBehaviorBase_animate
#endif
#ifndef GDItemAnimationBehavior_toString
#define GDItemAnimationBehavior_toString GDAnimationBehaviorBase_toString
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDItemAnimationBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDItemAnimationBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_FORM_GDITEMANIMATIONBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDITEMANIMATIONBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_FORM_GDITEMANIMATIONBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"

#if __has_include("org/allbinary/game/input/GameKeyFactory.h")
#include "org/allbinary/game/input/GameKeyFactory.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_FORM_GDITEMANIMATIONBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

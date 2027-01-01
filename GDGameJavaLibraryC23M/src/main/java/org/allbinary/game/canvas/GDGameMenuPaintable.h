#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEMENUPAINTABLE_H
#define ORG_ALLBINARY_GAME_CANVAS_GDGAMEMENUPAINTABLE_H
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
// package org.allbinary.game.canvas

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDGameHelpPaintable GDGameHelpPaintable;
typedef struct GameScrollMenuPaintable GameScrollMenuPaintable;
typedef struct MainGameDemoStatePaintable MainGameDemoStatePaintable;
typedef struct OwnershipPaintable OwnershipPaintable;
typedef struct BasicColorFactory BasicColorFactory;
typedef struct Paintable Paintable;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/paint/GameScrollMenuPaintable.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameMenuPaintable GDGameMenuPaintable;
struct GDGameMenuPaintable {
    GameScrollMenuPaintable base;
};
extern const JavaRefs GDGameMenuPaintable_refs;


GDGameMenuPaintable* GDGameMenuPaintable_new(Paintable* paintable);

void GDGameMenuPaintable_init(GDGameMenuPaintable* this, Paintable* paintable);
#define GDGameMenuPaintable_new1 GDGameMenuPaintable_new
#define GDGameMenuPaintable_init1 GDGameMenuPaintable_init
#ifndef GDGameMenuPaintable_setState
#define GDGameMenuPaintable_setState GameScrollMenuPaintable_setState
#endif
#ifndef GDGameMenuPaintable_onEvent
#define GDGameMenuPaintable_onEvent GameScrollMenuPaintable_onEvent
#endif
#ifndef GDGameMenuPaintable_setColor
#define GDGameMenuPaintable_setColor GameScrollMenuPaintable_setColor
#endif
#ifndef GDGameMenuPaintable_setState
#define GDGameMenuPaintable_setState BasicGameDemoPaintable_setState
#endif
#ifndef GDGameMenuPaintable_paint
#define GDGameMenuPaintable_paint BasicGameDemoPaintable_paint
#endif
#ifndef GDGameMenuPaintable_getHelpPaintableInterface
#define GDGameMenuPaintable_getHelpPaintableInterface BasicGameDemoPaintable_getHelpPaintableInterface
#endif
#ifndef GDGameMenuPaintable_setCurrentStatePaintable
#define GDGameMenuPaintable_setCurrentStatePaintable BasicGameDemoPaintable_setCurrentStatePaintable
#endif
#ifndef GDGameMenuPaintable_getCurrentStatePaintable
#define GDGameMenuPaintable_getCurrentStatePaintable BasicGameDemoPaintable_getCurrentStatePaintable
#endif
#ifndef GDGameMenuPaintable_getMainDemoStatePaintable
#define GDGameMenuPaintable_getMainDemoStatePaintable BasicGameDemoPaintable_getMainDemoStatePaintable
#endif
#ifndef GDGameMenuPaintable_setState
#define GDGameMenuPaintable_setState StatePaintable_setState
#endif
#ifndef GDGameMenuPaintable_setBasicColorP
#define GDGameMenuPaintable_setBasicColorP Paintable_setBasicColorP
#endif
#ifndef GDGameMenuPaintable_paint
#define GDGameMenuPaintable_paint Paintable_paint
#endif
#ifndef GDGameMenuPaintable_paintThreed
#define GDGameMenuPaintable_paintThreed Paintable_paintThreed
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameMenuPaintable_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameMenuPaintable_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMEMENUPAINTABLE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEMENUPAINTABLE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDGAMEMENUPAINTABLE_H_AFTER_STRUCT

#include "org/allbinary/game/paint/GameScrollMenuPaintable.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMEMENUPAINTABLE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

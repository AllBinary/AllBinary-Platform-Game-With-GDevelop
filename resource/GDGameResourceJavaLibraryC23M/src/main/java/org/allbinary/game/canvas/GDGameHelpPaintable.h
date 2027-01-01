#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEHELPPAINTABLE_H
#define ORG_ALLBINARY_GAME_CANVAS_GDGAMEHELPPAINTABLE_H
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
typedef struct HelpPaintable HelpPaintable;
typedef struct BasicColorFactory BasicColorFactory;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/paint/help/HelpPaintable.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameHelpPaintable GDGameHelpPaintable;
struct GDGameHelpPaintable {
    HelpPaintable base;
};
extern const JavaRefs GDGameHelpPaintable_refs;


GDGameHelpPaintable* GDGameHelpPaintable_new(void);

HelpPaintable* GDGameHelpPaintable_getInstance(void);

void GDGameHelpPaintable_init(GDGameHelpPaintable* this);
#define GDGameHelpPaintable_new0 GDGameHelpPaintable_new
#define GDGameHelpPaintable_init0 GDGameHelpPaintable_init
#ifndef GDGameHelpPaintable_updateMeasurement
#define GDGameHelpPaintable_updateMeasurement HelpPaintable_updateMeasurement
#endif
#ifndef GDGameHelpPaintable_setInputInfoP
#define GDGameHelpPaintable_setInputInfoP HelpPaintable_setInputInfoP
#endif
#ifndef GDGameHelpPaintable_paint
#define GDGameHelpPaintable_paint HelpPaintable_paint
#endif
#ifndef GDGameHelpPaintable_setBasicColorP
#define GDGameHelpPaintable_setBasicColorP Paintable_setBasicColorP
#endif
#ifndef GDGameHelpPaintable_paint
#define GDGameHelpPaintable_paint Paintable_paint
#endif
#ifndef GDGameHelpPaintable_paintThreed
#define GDGameHelpPaintable_paintThreed Paintable_paintThreed
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameHelpPaintable_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameHelpPaintable_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMEHELPPAINTABLE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEHELPPAINTABLE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDGAMEHELPPAINTABLE_H_AFTER_STRUCT

#include "org/allbinary/game/paint/help/HelpPaintable.h"


#if __has_include("org/allbinary/game/paint/help/HelpPaintable.h")
#include "org/allbinary/game/paint/help/HelpPaintable.h"
#endif

#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMEHELPPAINTABLE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

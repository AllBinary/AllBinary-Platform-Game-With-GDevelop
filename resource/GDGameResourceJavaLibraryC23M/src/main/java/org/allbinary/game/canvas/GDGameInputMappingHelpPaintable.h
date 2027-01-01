#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTMAPPINGHELPPAINTABLE_H
#define ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTMAPPINGHELPPAINTABLE_H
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
typedef struct Graphics Graphics;
typedef struct GDGameGameInputMappingFactory GDGameGameInputMappingFactory;
typedef struct AnimationInterface AnimationInterface;
typedef struct HelpPaintable HelpPaintable;
typedef struct InputMappingHelpPaintable InputMappingHelpPaintable;
typedef struct BasicColorFactory BasicColorFactory;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/animation/AnimationInterface.h"
#include "org/allbinary/game/paint/help/InputMappingHelpPaintable.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameInputMappingHelpPaintable GDGameInputMappingHelpPaintable;
struct GDGameInputMappingHelpPaintable {
    InputMappingHelpPaintable base;
    AnimationInterface AnimationInterface_interface;
};
extern const JavaRefs GDGameInputMappingHelpPaintable_refs;


GDGameInputMappingHelpPaintable* GDGameInputMappingHelpPaintable_new(void);

HelpPaintable* GDGameInputMappingHelpPaintable_getInstance(void);

void GDGameInputMappingHelpPaintable_init(GDGameInputMappingHelpPaintable* this);

void GDGameInputMappingHelpPaintable_paintXY(GDGameInputMappingHelpPaintable* this, Graphics* graphics, int32_t x, int32_t y);

void GDGameInputMappingHelpPaintable_paintThreedXYZ(GDGameInputMappingHelpPaintable* this, Graphics* graphics, int32_t x, int32_t y, int32_t z);

void GDGameInputMappingHelpPaintable_nextFrame(GDGameInputMappingHelpPaintable* this);
#define GDGameInputMappingHelpPaintable_new0 GDGameInputMappingHelpPaintable_new
#define GDGameInputMappingHelpPaintable_init0 GDGameInputMappingHelpPaintable_init
#ifndef GDGameInputMappingHelpPaintable_updateMeasurement
#define GDGameInputMappingHelpPaintable_updateMeasurement InputMappingHelpPaintable_updateMeasurement
#endif
#ifndef GDGameInputMappingHelpPaintable_update
#define GDGameInputMappingHelpPaintable_update InputMappingHelpPaintable_update
#endif
#ifndef GDGameInputMappingHelpPaintable_get
#define GDGameInputMappingHelpPaintable_get InputMappingHelpPaintable_get
#endif
#ifndef GDGameInputMappingHelpPaintable_paint
#define GDGameInputMappingHelpPaintable_paint InputMappingHelpPaintable_paint
#endif
#ifndef GDGameInputMappingHelpPaintable_updateMeasurement
#define GDGameInputMappingHelpPaintable_updateMeasurement HelpPaintable_updateMeasurement
#endif
#ifndef GDGameInputMappingHelpPaintable_setInputInfoP
#define GDGameInputMappingHelpPaintable_setInputInfoP HelpPaintable_setInputInfoP
#endif
#ifndef GDGameInputMappingHelpPaintable_paint
#define GDGameInputMappingHelpPaintable_paint HelpPaintable_paint
#endif
#ifndef GDGameInputMappingHelpPaintable_setBasicColorP
#define GDGameInputMappingHelpPaintable_setBasicColorP Paintable_setBasicColorP
#endif
#ifndef GDGameInputMappingHelpPaintable_paint
#define GDGameInputMappingHelpPaintable_paint Paintable_paint
#endif
#ifndef GDGameInputMappingHelpPaintable_paintThreed
#define GDGameInputMappingHelpPaintable_paintThreed Paintable_paintThreed
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameInputMappingHelpPaintable_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameInputMappingHelpPaintable_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTMAPPINGHELPPAINTABLE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTMAPPINGHELPPAINTABLE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTMAPPINGHELPPAINTABLE_H_AFTER_STRUCT

#include "org/allbinary/animation/AnimationInterface.h"
#include "org/allbinary/game/paint/help/InputMappingHelpPaintable.h"

#if __has_include("org/allbinary/game/paint/help/HelpPaintable.h")
#include "org/allbinary/game/paint/help/HelpPaintable.h"
#endif

#if __has_include("org/allbinary/game/paint/help/HelpPaintable.h")
#include "org/allbinary/game/paint/help/HelpPaintable.h"
#endif

#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTMAPPINGHELPPAINTABLE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

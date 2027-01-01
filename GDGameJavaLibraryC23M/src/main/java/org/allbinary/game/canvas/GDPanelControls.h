#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPANELCONTROLS_H
#define ORG_ALLBINARY_GAME_CANVAS_GDPANELCONTROLS_H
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
typedef struct GDInstructionState GDInstructionState;
typedef struct GDGameLayer GDGameLayer;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/WeakHashMap.h"
#include "java/lang/Double.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Translate panel slider limits and steps to the native 0..100 thumb position. 
typedef struct GDPanelControls_Range GDPanelControls_Range;
typedef struct GDPanelControls GDPanelControls;
struct GDPanelControls {
    WeakHashMap* values;
    WeakHashMap* pending;
};
extern const JavaRefs GDPanelControls_refs;


GDPanelControls* GDPanelControls_new(void);
void GDPanelControls_init(GDPanelControls* this);
#define GDPanelControls_new0 GDPanelControls_new
#define GDPanelControls_init0 GDPanelControls_init

void GDPanelControls_update(GDPanelControls* this, GDInstructionState* state, BasicArrayList* sliders, double min, double max, double step, double initial);

void GDPanelControls_set(GDPanelControls* this, GDGameLayer* layer, double value);

double GDPanelControls_get(GDPanelControls* this, GDGameLayer* layer);

void GDPanelControls_reset(GDPanelControls* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPanelControls_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPanelControls_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPANELCONTROLS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPANELCONTROLS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDPANELCONTROLS_H_AFTER_STRUCT

#include "java/util/WeakHashMap.h"
#include "java/lang/Double.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPANELCONTROLS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

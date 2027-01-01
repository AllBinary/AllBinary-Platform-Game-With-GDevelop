#ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTANCESELECTION_H
#define ORG_ALLBINARY_GAME_CANVAS_GDINSTANCESELECTION_H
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
typedef struct GDGameLayer GDGameLayer;
typedef struct GDObject GDObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/IdentityHashMap.h"
#include "java/util/Random.h"
#include "java/lang/Boolean.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Picks are scoped by the generated condition/action IDs, including parent event picks. 
typedef struct GDInstanceSelection GDInstanceSelection;
struct GDInstanceSelection {
    IdentityHashMap* members;
};
extern const JavaRefs GDInstanceSelection_refs;


GDInstanceSelection* GDInstanceSelection_new(void);
void GDInstanceSelection_init(GDInstanceSelection* this);
#define GDInstanceSelection_new0 GDInstanceSelection_new
#define GDInstanceSelection_init0 GDInstanceSelection_init

void GDInstanceSelection_reset(GDInstanceSelection* this);

void GDInstanceSelection_include(GDInstanceSelection* this, GDGameLayer* layer);

bool GDInstanceSelection_includes(GDInstanceSelection* this, GDGameLayer* layer);

void GDInstanceSelection_consider(GDInstanceSelection* this, GDGameLayer* layer);

void GDInstanceSelection_restrict(GDInstanceSelection* this, ArrayList* layers);

bool GDInstanceSelection_choose(GDInstanceSelection* this, ArrayList* layers, Random* random);

bool GDInstanceSelection_facing(GDInstanceSelection* this, ArrayList* subjects, ArrayList* targets, double tolerance, bool inverted);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstanceSelection_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstanceSelection_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDINSTANCESELECTION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTANCESELECTION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDINSTANCESELECTION_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/IdentityHashMap.h"
#include "java/util/Random.h"
#include "java/lang/Boolean.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDINSTANCESELECTION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

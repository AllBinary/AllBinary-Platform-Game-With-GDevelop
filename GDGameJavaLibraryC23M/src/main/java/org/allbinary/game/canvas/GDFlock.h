#ifndef ORG_ALLBINARY_GAME_CANVAS_GDFLOCK_H
#define ORG_ALLBINARY_GAME_CANVAS_GDFLOCK_H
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
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/IdentityHashMap.h"
#include "java/util/WeakHashMap.h"
#include "java/lang/Long.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Integrates one flock per object collection. All steering uses the same pre-step positions. 
typedef struct GDFlock_Bird GDFlock_Bird;
typedef struct GDFlock GDFlock;
struct GDFlock {
    WeakHashMap* flock;
    IdentityHashMap* stepped;
    GDFlock_Bird** birds;
};
extern const JavaRefs GDFlock_refs;


GDFlock* GDFlock_new(void);
void GDFlock_init(GDFlock* this);
#define GDFlock_new0 GDFlock_new
#define GDFlock_init0 GDFlock_init


void GDFlock_set(GDFlock* this, GDGameLayer* layer, const char* key, double value);


bool GDFlock_needsConfiguration(GDFlock* this, GDGameLayer* layer);

void GDFlock_initial(GDFlock* this, GDGameLayer* layer, const char* key, double value);


void GDFlock_seek4(GDFlock* this, GDGameLayer* layer, GDGameLayer* target, double weight);

void GDFlock_seek5(GDFlock* this, GDGameLayer* layer, double x, double y, double weight);

void GDFlock_avoid(GDFlock* this, GDGameLayer* layer, double x, double y, double radius, double weight);

void GDFlock_step(GDFlock* this, BasicArrayList* layers, int64_t frame, int64_t elapsed, bool rotate);

void GDFlock_remove(GDFlock* this, GDGameLayer* layer);

void GDFlock_clear(GDFlock* this);
#define GDFlock_seek(...) JAVA_OVERLOADED(GDFlock_seek, __VA_ARGS__)
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDFlock_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDFlock_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDFLOCK_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDFLOCK_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDFLOCK_H_AFTER_STRUCT

#include "java/util/IdentityHashMap.h"
#include "java/util/WeakHashMap.h"
#include "java/lang/Long.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDFLOCK_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

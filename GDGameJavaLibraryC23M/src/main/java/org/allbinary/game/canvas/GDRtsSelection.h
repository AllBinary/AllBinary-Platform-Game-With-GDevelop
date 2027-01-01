#ifndef ORG_ALLBINARY_GAME_CANVAS_GDRTSSELECTION_H
#define ORG_ALLBINARY_GAME_CANVAS_GDRTSSELECTION_H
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
typedef struct GDObject GDObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/HashSet.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Tracks the drag preview independently of the committed selection. 
typedef struct GDRtsSelection GDRtsSelection;
struct GDRtsSelection {
    HashSet* selected;
    HashSet* preview;
    int32_t startX;
    int32_t startY;
    bool dragging;
    bool additive;
    bool subtractive;
};
extern const JavaRefs GDRtsSelection_refs;


GDRtsSelection* GDRtsSelection_new(void);
void GDRtsSelection_init(GDRtsSelection* this);
#define GDRtsSelection_new0 GDRtsSelection_new
#define GDRtsSelection_init0 GDRtsSelection_init

void GDRtsSelection_reset(GDRtsSelection* this);

bool GDRtsSelection_contains(GDRtsSelection* this, GDGameLayer* unit, bool pending);

void GDRtsSelection_update(GDRtsSelection* this, GDInstructionState* state, ArrayList* units, GDGameLayer* painter, int32_t x, int32_t y, const char* button, const char* add, const char* subtract, int32_t color);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDRtsSelection_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDRtsSelection_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDRTSSELECTION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDRTSSELECTION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDRTSSELECTION_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/HashSet.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDRTSSELECTION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

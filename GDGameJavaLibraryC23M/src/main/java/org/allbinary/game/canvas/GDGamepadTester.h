#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEPADTESTER_H
#define ORG_ALLBINARY_GAME_CANVAS_GDGAMEPADTESTER_H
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
typedef struct Font Font;
typedef struct Graphics Graphics;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDWorldImage GDWorldImage;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/lang/Double.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Passive GamepadTester row. Only the local input adapter updates controller state. 
typedef struct GDGamepadTester_Control GDGamepadTester_Control;
typedef struct GDGamepadTester GDGamepadTester;
struct GDGamepadTester {
    GDInstructionState* state;
    ArrayList* controls;
    int32_t sceneWidth;
    int32_t sceneHeight;
    int32_t width;
    int32_t height;
    int32_t player;
};
extern const JavaRefs GDGamepadTester_refs;

extern GDGamepadTester** GDGamepadTester_NONE;

GDGamepadTester* GDGamepadTester_new(GDInstructionState* state, int32_t player, const char*** specs, int32_t width, int32_t height, int32_t sceneWidth, int32_t sceneHeight);

void GDGamepadTester_init(GDGamepadTester* this, GDInstructionState* state, int32_t player, const char*** specs, int32_t width, int32_t height, int32_t sceneWidth, int32_t sceneHeight);

bool GDGamepadTester_connected(GDGamepadTester* this);

const char* GDGamepadTester_direction(GDGamepadTester* this);

int32_t GDGamepadTester_offset(GDGamepadTester* this, bool right, bool vertical);


void GDGamepadTester_paint(GDGamepadTester* this, Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y);
#define GDGamepadTester_new7 GDGamepadTester_new
#define GDGamepadTester_init7 GDGamepadTester_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGamepadTester_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGamepadTester_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMEPADTESTER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEPADTESTER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDGAMEPADTESTER_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/lang/Double.h"

#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMEPADTESTER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

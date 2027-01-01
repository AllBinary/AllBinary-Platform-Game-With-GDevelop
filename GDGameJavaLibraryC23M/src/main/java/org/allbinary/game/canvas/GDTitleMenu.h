#ifndef ORG_ALLBINARY_GAME_CANVAS_GDTITLEMENU_H
#define ORG_ALLBINARY_GAME_CANVAS_GDTITLEMENU_H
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
typedef struct Graphics Graphics;
typedef struct GDGameLayer GDGameLayer;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Selection and hit areas for a sprite-backed GDevelop title menu. 
typedef struct GDTitleMenu GDTitleMenu;
struct GDTitleMenu {
    bool horizontal;
    bool keyboard;
    const char** names;
    bool* disabled;
    int32_t* bounds;
    int32_t selected;
    const char* clicked;
    int64_t lastFrame;
    bool focused;
    bool initialized;
    bool initialVisibility;
};
extern const JavaRefs GDTitleMenu_refs;

extern GDTitleMenu* GDTitleMenu_EMPTY;

GDTitleMenu* GDTitleMenu_new(bool horizontal, bool keyboard, const char** names, int32_t* bounds);

void GDTitleMenu_init(GDTitleMenu* this, bool horizontal, bool keyboard, const char** names, int32_t* bounds);

const char* GDTitleMenu_clicked(GDTitleMenu* this);


void GDTitleMenu_enable(GDTitleMenu* this, const char* name, bool enabled);

void GDTitleMenu_show(GDTitleMenu* this, GDGameLayer* layer, bool visible);

void GDTitleMenu_reset(GDTitleMenu* this, GDGameLayer* layer);

bool GDTitleMenu_input(GDTitleMenu* this, GDInstructionState* state, GDGameLayer* layer);

void GDTitleMenu_paint(GDTitleMenu* this, Graphics* graphics, int32_t x, int32_t y);
#define GDTitleMenu_new4 GDTitleMenu_new
#define GDTitleMenu_init4 GDTitleMenu_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDTitleMenu_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDTitleMenu_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDTITLEMENU_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDTITLEMENU_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDTITLEMENU_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_CANVAS_GDTITLEMENU_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

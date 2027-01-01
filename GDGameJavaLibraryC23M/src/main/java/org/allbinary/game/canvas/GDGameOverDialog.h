#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEOVERDIALOG_H
#define ORG_ALLBINARY_GAME_CANVAS_GDGAMEOVERDIALOG_H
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
typedef struct GDSettingsDialog GDSettingsDialog;
typedef struct Font Font;
typedef struct Graphics Graphics;
typedef struct GDGameLayer GDGameLayer;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Score and retry controls for the GameOverDialog extension. 
typedef struct GDGameOverDialog GDGameOverDialog;
struct GDGameOverDialog {
    const char* header;
    const char* highScore;
    const char* retry;
    int32_t maximum;
    int32_t* bounds;
    bool ready;
    const char* scoreLabel;
    const char* challenge;
};
extern const JavaRefs GDGameOverDialog_refs;

extern GDGameOverDialog* GDGameOverDialog_EMPTY;

GDGameOverDialog* GDGameOverDialog_new(const char* header, const char* highScore, const char* retry, int32_t maximum, int32_t* bounds);

void GDGameOverDialog_init(GDGameOverDialog* this, const char* header, const char* highScore, const char* retry, int32_t maximum, int32_t* bounds);

void GDGameOverDialog_reset(GDGameOverDialog* this);

void GDGameOverDialog_setScore(GDGameOverDialog* this, int32_t score);

bool GDGameOverDialog_retryClicked(GDGameOverDialog* this, GDInstructionState* state, GDGameLayer* layer);

void GDGameOverDialog_paint(GDGameOverDialog* this, Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height);
#define GDGameOverDialog_new5 GDGameOverDialog_new
#define GDGameOverDialog_init5 GDGameOverDialog_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameOverDialog_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameOverDialog_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMEOVERDIALOG_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEOVERDIALOG_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDGAMEOVERDIALOG_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAMEOVERDIALOG_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

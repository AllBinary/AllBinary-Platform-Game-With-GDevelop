#ifndef ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUEBOX_H
#define ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUEBOX_H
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
#include "java/util/ArrayList.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Local queued dialogue and choices. The event sheet owns the results of each choice. 
typedef struct GDDialogueBox_Line GDDialogueBox_Line;
typedef struct GDDialogueBox GDDialogueBox;
struct GDDialogueBox {
    ArrayList* lines;
    ArrayList* ids;
    ArrayList* labels;
    ArrayList* starts;
    ArrayList* ends;
    double initialSpeed;
    bool openOnAdd;
    bool anywhere;
    bool initialPause;
    bool escape;
    bool initialPortrait;
    bool closeAtEnd;
    bool controls;
    const char* widthMode;
    int32_t spacing;
    int32_t* style;
    int32_t* bounds;
    int32_t current;
    int32_t focused;
    double speed;
    double revealed;
    double priorScale;
    bool open;
    bool pause;
    bool portrait;
    bool pendingClose;
    bool layoutDirty;
    const char* picked;
    int64_t inputFrame;
    int64_t openedFrame;
    int64_t pickedFrame;
    int64_t advancedFrame;
    int64_t typedFrame;
    int64_t finishedFrame;
};
extern const JavaRefs GDDialogueBox_refs;

extern GDDialogueBox* GDDialogueBox_EMPTY;

GDDialogueBox* GDDialogueBox_new(double speed, bool openOnAdd, bool anywhere, bool pause, bool escape, bool portrait, bool closeAtEnd, bool controls, const char* widthMode, int32_t spacing, int32_t* style);

void GDDialogueBox_init(GDDialogueBox* this, double speed, bool openOnAdd, bool anywhere, bool pause, bool escape, bool portrait, bool closeAtEnd, bool controls, const char* widthMode, int32_t spacing, int32_t* style);

void GDDialogueBox_reset(GDDialogueBox* this);

void GDDialogueBox_clear(GDDialogueBox* this);

void GDDialogueBox_setPause(GDDialogueBox* this, GDInstructionState* state, bool pause);

void GDDialogueBox_setPortrait(GDDialogueBox* this, bool portrait);

void GDDialogueBox_setSpeed(GDDialogueBox* this, double speed);

void GDDialogueBox_open(GDDialogueBox* this, GDInstructionState* state);

void GDDialogueBox_close(GDDialogueBox* this, GDInstructionState* state);

void GDDialogueBox_addLine(GDDialogueBox* this, GDInstructionState* state, const char* speaker, const char* body, const char* portrait, bool replace);

void GDDialogueBox_addChoice(GDDialogueBox* this, const char* id, const char* label);


void GDDialogueBox_skip(GDDialogueBox* this);

bool GDDialogueBox_typing(GDDialogueBox* this);

bool GDDialogueBox_waiting(GDDialogueBox* this);

bool GDDialogueBox_isOpen(GDDialogueBox* this);

bool GDDialogueBox_finished(GDDialogueBox* this, int64_t frame);

bool GDDialogueBox_advanced(GDDialogueBox* this, int64_t frame);

bool GDDialogueBox_typed(GDDialogueBox* this, int64_t frame);

bool GDDialogueBox_chose(GDDialogueBox* this, int64_t frame);

const char* GDDialogueBox_picked(GDDialogueBox* this, int64_t frame);

const char* GDDialogueBox_focusedChoice(GDDialogueBox* this);

const char* GDDialogueBox_speaker(GDDialogueBox* this);

const char* GDDialogueBox_portrait(GDDialogueBox* this);

int32_t GDDialogueBox_lineIndex(GDDialogueBox* this);

int32_t GDDialogueBox_lineCount(GDDialogueBox* this);

void GDDialogueBox_advance(GDDialogueBox* this, GDInstructionState* state);

void GDDialogueBox_input(GDDialogueBox* this, GDInstructionState* state, GDGameLayer* layer);



void GDDialogueBox_paint(GDDialogueBox* this, Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height);
#define GDDialogueBox_new11 GDDialogueBox_new
#define GDDialogueBox_init11 GDDialogueBox_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDDialogueBox_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDDialogueBox_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUEBOX_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUEBOX_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUEBOX_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/lang/Integer.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUEBOX_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

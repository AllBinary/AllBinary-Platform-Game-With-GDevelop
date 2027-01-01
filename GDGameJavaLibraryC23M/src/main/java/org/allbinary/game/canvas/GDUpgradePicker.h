#ifndef ORG_ALLBINARY_GAME_CANVAS_GDUPGRADEPICKER_H
#define ORG_ALLBINARY_GAME_CANVAS_GDUPGRADEPICKER_H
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
#pragma pop_macro("C23_STRUCT_ONLY")

// Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
typedef struct GDUpgradePicker_Card GDUpgradePicker_Card;
typedef struct GDUpgradePicker GDUpgradePicker;
struct GDUpgradePicker {
    ArrayList* cards;
    const char* originalTitle;
    const char* originalSubtitle;
    const char* originalRerollText;
    int32_t originalCount;
    int32_t spacing;
    bool pause;
    bool darken;
    bool escape;
    int64_t lastFrame;
    int64_t pickedFrame;
    int64_t rerollFrame;
    const char* picked;
    int32_t focused;
    int32_t* bounds;
    bool opened;
    double previousScale;
    const char* title;
    const char* subtitle;
    const char* rerollText;
    int32_t rerolls;
};
extern const JavaRefs GDUpgradePicker_refs;

extern GDUpgradePicker* GDUpgradePicker_EMPTY;

GDUpgradePicker* GDUpgradePicker_new(const char* title, const char* subtitle, const char* rerollText, int32_t rerolls, int32_t spacing, bool pause, bool darken, bool escape);

void GDUpgradePicker_init(GDUpgradePicker* this, const char* title, const char* subtitle, const char* rerollText, int32_t rerolls, int32_t spacing, bool pause, bool darken, bool escape);

void GDUpgradePicker_reset(GDUpgradePicker* this);

void GDUpgradePicker_clear(GDUpgradePicker* this);

void GDUpgradePicker_add(GDUpgradePicker* this, const char* id, const char* title, const char* description, const char* icon, const char* rarity, const char* badge, const char* stat);

int32_t GDUpgradePicker_count(GDUpgradePicker* this);

bool GDUpgradePicker_isOpen(GDUpgradePicker* this);

bool GDUpgradePicker_rerolled(GDUpgradePicker* this, int64_t frame);

bool GDUpgradePicker_wasPicked(GDUpgradePicker* this, int64_t frame);

bool GDUpgradePicker_picked(GDUpgradePicker* this, int64_t frame, const char* id);

void GDUpgradePicker_open(GDUpgradePicker* this, GDInstructionState* state);

void GDUpgradePicker_close(GDUpgradePicker* this, GDInstructionState* state);


void GDUpgradePicker_input(GDUpgradePicker* this, GDInstructionState* state, GDGameLayer* layer);


void GDUpgradePicker_paint(GDUpgradePicker* this, Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height);
#define GDUpgradePicker_new8 GDUpgradePicker_new
#define GDUpgradePicker_init8 GDUpgradePicker_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDUpgradePicker_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDUpgradePicker_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDUPGRADEPICKER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDUPGRADEPICKER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDUPGRADEPICKER_H_AFTER_STRUCT

#include "java/util/ArrayList.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDUPGRADEPICKER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

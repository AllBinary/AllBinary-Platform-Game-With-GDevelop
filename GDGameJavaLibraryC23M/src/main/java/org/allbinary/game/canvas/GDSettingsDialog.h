#ifndef ORG_ALLBINARY_GAME_CANVAS_GDSETTINGSDIALOG_H
#define ORG_ALLBINARY_GAME_CANVAS_GDSETTINGSDIALOG_H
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
typedef struct AbeClientInformationInterface AbeClientInformationInterface;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/lang/Long.h"
#include "java/lang/Double.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Original dialog bounds and labels, shared settings by storage name. 
typedef struct GDSettingsDialog_Values GDSettingsDialog_Values;
typedef struct GDSettingsDialog_Item GDSettingsDialog_Item;
typedef struct GDSettingsDialog_Row GDSettingsDialog_Row;
typedef struct GDSettingsDialog GDSettingsDialog;
struct GDSettingsDialog {
    bool pause;
    bool freeze;
    bool save;
    bool closeOnEscape;
    const char* title;
    const char* storage;
    const char* resetLabel;
    int32_t* bounds;
    const char** buttons;
    ArrayList* rows;
    ArrayList* categories;
    int32_t page;
    int32_t selection;
    int32_t first;
    double previousScale;
    int64_t lastInput;
    int64_t changed;
    int64_t moved;
    int64_t closed;
    const char* clicked;
};
extern const JavaRefs GDSettingsDialog_refs;

extern GDSettingsDialog* GDSettingsDialog_EMPTY;

GDSettingsDialog* GDSettingsDialog_new(bool pause, bool freeze, bool save, bool closeOnEscape, const char* title, const char* storage, const char* resetLabel, int32_t* bounds, const char** buttons);

void GDSettingsDialog_init(GDSettingsDialog* this, bool pause, bool freeze, bool save, bool closeOnEscape, const char* title, const char* storage, const char* resetLabel, int32_t* bounds, const char** buttons);


void GDSettingsDialog_slider(GDSettingsDialog* this, GDInstructionState* state, const char* id, const char* label, double low, double high, double initial, double step, const char* suffix, const char* group);

void GDSettingsDialog_toggle(GDSettingsDialog* this, GDInstructionState* state, const char* id, const char* label, bool on, const char* group);

void GDSettingsDialog_choice(GDSettingsDialog* this, GDInstructionState* state, const char* id, const char* label, const char* values, int32_t initial, const char* group);

void GDSettingsDialog_describe(GDSettingsDialog* this, const char* id, const char* text);

void GDSettingsDialog_reset(GDSettingsDialog* this, GDGameLayer* layer);

void GDSettingsDialog_open(GDSettingsDialog* this, GDInstructionState* state, GDGameLayer* layer);


int32_t GDSettingsDialog_page(GDSettingsDialog* this);

int32_t GDSettingsDialog_rowCount(GDSettingsDialog* this);

bool GDSettingsDialog_wasClosed(GDSettingsDialog* this, int64_t frame);

bool GDSettingsDialog_moved(GDSettingsDialog* this, int64_t frame);

bool GDSettingsDialog_changed(GDSettingsDialog* this, int64_t frame);

bool GDSettingsDialog_clicked(GDSettingsDialog* this, const char* name);








void GDSettingsDialog_input(GDSettingsDialog* this, GDInstructionState* state, GDGameLayer* layer);

void GDSettingsDialog_box(Graphics* g, int32_t left, int32_t top, int32_t w, int32_t h, int32_t color);

void GDSettingsDialog_text(Graphics* g, const char* label, int32_t left, int32_t middle, int32_t color);

void GDSettingsDialog_center(Graphics* g, const char* label, int32_t x, int32_t middle);

void GDSettingsDialog_paint(GDSettingsDialog* this, Graphics* graphics, int32_t x, int32_t y);
#define GDSettingsDialog_new9 GDSettingsDialog_new
#define GDSettingsDialog_init9 GDSettingsDialog_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSettingsDialog_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSettingsDialog_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSettingsDialog_Values GDSettingsDialog_Values;
struct GDSettingsDialog_Values {
    HashMap* settings;
    const char* active;
    AbeClientInformationInterface* client;
};
extern const JavaRefs GDSettingsDialog_Values_refs;


GDSettingsDialog_Values* GDSettingsDialog_Values_new(void);
void GDSettingsDialog_Values_init(GDSettingsDialog_Values* this);
#define GDSettingsDialog_Values_new0 GDSettingsDialog_Values_new
#define GDSettingsDialog_Values_init0 GDSettingsDialog_Values_init
    
void GDSettingsDialog_Values_bind(GDSettingsDialog_Values* this, AbeClientInformationInterface* client);
    
void GDSettingsDialog_Values_clear(GDSettingsDialog_Values* this);
    
    
    
double GDSettingsDialog_Values_number(GDSettingsDialog_Values* this, const char* id);
    
const char* GDSettingsDialog_Values_label(GDSettingsDialog_Values* this, const char* id);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSettingsDialog_Values_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSettingsDialog_Values_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDSETTINGSDIALOG_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDSETTINGSDIALOG_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDSETTINGSDIALOG_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/lang/Long.h"
#include "java/lang/Double.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDSETTINGSDIALOG_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

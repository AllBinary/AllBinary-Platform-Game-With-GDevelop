#ifndef ORG_ALLBINARY_GAME_CANVAS_GDTEXTINPUTFOCUS_H
#define ORG_ALLBINARY_GAME_CANVAS_GDTEXTINPUTFOCUS_H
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
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
typedef struct GDTextInputFocus GDTextInputFocus;
struct GDTextInputFocus {
    char unused;
};
extern const JavaRefs GDTextInputFocus_refs;

static constexpr int32_t GDTextInputFocus_KEY_NONE = 0;
static constexpr int32_t GDTextInputFocus_KEY_BACKSPACE = 1;
static constexpr int32_t GDTextInputFocus_KEY_DELETE = 2;
static constexpr int32_t GDTextInputFocus_KEY_LEFT = 3;
static constexpr int32_t GDTextInputFocus_KEY_RIGHT = 4;
static constexpr int32_t GDTextInputFocus_KEY_HOME = 5;
static constexpr int32_t GDTextInputFocus_KEY_END = 6;
static constexpr int32_t GDTextInputFocus_KEY_ENTER = 7;
static constexpr int32_t GDTextInputFocus_KEY_ESCAPE = 8;

GDTextInputFocus* GDTextInputFocus_new(void);
void GDTextInputFocus_init(GDTextInputFocus* this);
#define GDTextInputFocus_new0 GDTextInputFocus_new
#define GDTextInputFocus_init0 GDTextInputFocus_init

void GDTextInputFocus_install(GDTextInputFocus* service);

GDTextInputFocus* GDTextInputFocus_getInstance(void);

void GDTextInputFocus_focus(GDTextInputFocus* this, GDGameLayer* layer);

void GDTextInputFocus_click(GDTextInputFocus* this, GDGameLayer* layer, bool inside);

int32_t GDTextInputFocus_submissions(GDTextInputFocus* this, GDGameLayer* layer);

void GDTextInputFocus_press(GDTextInputFocus* this, GDGameLayer* layer, int32_t x);

bool GDTextInputFocus_key(GDTextInputFocus* this, int32_t key, uint16_t character, bool isShift, bool isControl);

const char* GDTextInputFocus_copy(GDTextInputFocus* this, bool isCut);

bool GDTextInputFocus_paste(GDTextInputFocus* this, const char* text);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDTextInputFocus_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDTextInputFocus_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDTEXTINPUTFOCUS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDTEXTINPUTFOCUS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDTEXTINPUTFOCUS_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_CANVAS_GDTEXTINPUTFOCUS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

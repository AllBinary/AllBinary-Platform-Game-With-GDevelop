#ifndef ORG_ALLBINARY_GAME_LAYER_GDABILITYBAR_H
#define ORG_ALLBINARY_GAME_LAYER_GDABILITYBAR_H
// Generated Code Do Not Modify
// package org.allbinary.game.layer

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDWorldImage GDWorldImage;
typedef struct Graphics Graphics;
typedef struct Image Image;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/lang/Integer.h"
#include "java/lang/Long.h"
#include "java/lang/Character.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
typedef struct GDAbilityBar_Slot GDAbilityBar_Slot;
typedef struct GDAbilityBar GDAbilityBar;
struct GDAbilityBar {
    ArrayList* slots;
    ArrayList* icons;
    int32_t startX;
    int32_t startY;
    int32_t stepX;
    int32_t stepY;
    int32_t size;
    int32_t width;
    int32_t height;
    int32_t stride;
    int32_t* pixels;
    bool useKeys;
    int64_t time;
};
extern const JavaRefs GDAbilityBar_refs;

extern GDAbilityBar* GDAbilityBar_EMPTY;

GDAbilityBar* GDAbilityBar_new(void);

void GDAbilityBar_init(GDAbilityBar* this);

GDAbilityBar* GDAbilityBar_new10(const char* atlas, const char* names, int32_t width, int32_t height, int32_t x, int32_t y, int32_t size, int32_t spacing, bool vertical, bool keys);
void GDAbilityBar_init10(GDAbilityBar* this, const char* atlas, const char* names, int32_t width, int32_t height, int32_t x, int32_t y, int32_t size, int32_t spacing, bool vertical, bool keys);


void GDAbilityBar_add(GDAbilityBar* this, const char* id, const char* name, const char* icon, const char* key, double seconds, int32_t maximum);

void GDAbilityBar_reset(GDAbilityBar* this);

void GDAbilityBar_lock(GDAbilityBar* this, const char* id, bool locked);

void GDAbilityBar_highlight(GDAbilityBar* this, const char* id, bool active);

bool GDAbilityBar_triggered(GDAbilityBar* this, const char* id);

bool GDAbilityBar_locked(GDAbilityBar* this, const char* id);

int32_t GDAbilityBar_charges(GDAbilityBar* this, const char* id);

int32_t GDAbilityBar_count(GDAbilityBar* this);

const char* GDAbilityBar_key(GDAbilityBar* this, int32_t index);

bool GDAbilityBar_keys(GDAbilityBar* this);

int64_t GDAbilityBar_remaining(GDAbilityBar* this, const char* id);

void GDAbilityBar_begin(GDAbilityBar* this, int64_t now);

void GDAbilityBar_input(GDAbilityBar* this, int32_t index, bool held, bool pressed);


void GDAbilityBar_click(GDAbilityBar* this, int32_t x1, int32_t y1, int32_t x2, int32_t y2);



void GDAbilityBar_paint(GDAbilityBar* this, Graphics* graphics, int32_t x, int32_t y);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDAbilityBar_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDAbilityBar_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDABILITYBAR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDABILITYBAR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDABILITYBAR_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/lang/Integer.h"
#include "java/lang/Long.h"
#include "java/lang/Character.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDABILITYBAR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

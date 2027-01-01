#ifndef ORG_ALLBINARY_GAME_LAYER_GDLEVELSELECTOR_H
#define ORG_ALLBINARY_GAME_LAYER_GDLEVELSELECTOR_H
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
#include "java/lang/Number.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Grid and map buttons use the authored tile order, including snake layouts. 
typedef struct GDLevelSelector GDLevelSelector;
struct GDLevelSelector {
    int32_t* positions;
    int32_t total;
    int32_t slots;
    Image** atlas;
    bool showStars;
    void** stars;
    int32_t unlocked;
    int32_t chosen;
    int32_t page;
};
extern const JavaRefs GDLevelSelector_refs;

extern GDLevelSelector* GDLevelSelector_NONE;

GDLevelSelector* GDLevelSelector_new(void);

void GDLevelSelector_init(GDLevelSelector* this);

GDLevelSelector* GDLevelSelector_new5(const char* resource, int32_t count, int32_t available, bool showStars, int32_t* positions);
void GDLevelSelector_init5(GDLevelSelector* this, const char* resource, int32_t count, int32_t available, bool showStars, int32_t* positions);

void GDLevelSelector_setStars(GDLevelSelector* this, void** values);

void GDLevelSelector_goToLevel(GDLevelSelector* this, int32_t level);

void GDLevelSelector_click(GDLevelSelector* this, int32_t x, int32_t y);


void GDLevelSelector_paint(GDLevelSelector* this, Graphics* graphics, int32_t x, int32_t y);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDLevelSelector_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDLevelSelector_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDLEVELSELECTOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDLEVELSELECTOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDLEVELSELECTOR_H_AFTER_STRUCT

#include "java/lang/Number.h"

#if __has_include("javax/microedition/lcdui/Image.h")
#include "javax/microedition/lcdui/Image.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_GDLEVELSELECTOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

#ifndef ORG_ALLBINARY_GAME_LAYER_GDBITMAPTEXT_H
#define ORG_ALLBINARY_GAME_LAYER_GDBITMAPTEXT_H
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
typedef struct GDRichText GDRichText;
typedef struct GDWorldImage GDWorldImage;
typedef struct Graphics Graphics;
typedef struct Image Image;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/HashMap.h"
#include "java/lang/Integer.h"
#include "java/lang/Character.h"
#include "java/lang/StringBuilder.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
typedef struct GDBitmapText GDBitmapText;
struct GDBitmapText {
    HashMap* glyphs;
    int32_t lineHeight;
    int32_t wrap;
    int32_t atlasWidth;
    double scale;
    int32_t* atlas;
    int32_t* pixels;
    int32_t* mask;
    int32_t width;
    int32_t height;
    int32_t tint;
    const char* text;
    bool recolor;
    const char* outlined;
    int32_t buttonThickness;
    int32_t buttonColor;
    int32_t* buttonPixels;
};
extern const JavaRefs GDBitmapText_refs;

extern GDBitmapText* GDBitmapText_EMPTY;

GDBitmapText* GDBitmapText_new(void);

void GDBitmapText_buttonOutline(GDBitmapText* this, int32_t thickness, const char* color);

void GDBitmapText_init(GDBitmapText* this);

GDBitmapText* GDBitmapText_new6(const char* asset, const char* metrics, double scale, int32_t wrap, int32_t tint, const char* initial);
void GDBitmapText_init6(GDBitmapText* this, const char* asset, const char* metrics, double scale, int32_t wrap, int32_t tint, const char* initial);

const char* GDBitmapText_text(GDBitmapText* this);

int32_t GDBitmapText_tint(GDBitmapText* this);

int32_t GDBitmapText_width(GDBitmapText* this);

int32_t GDBitmapText_height(GDBitmapText* this);

void GDBitmapText_setTint(GDBitmapText* this, int32_t color);


void GDBitmapText_colorGlyphs(GDBitmapText* this, const char* symbols, int32_t rgb);

void GDBitmapText_setText(GDBitmapText* this, const char* value);



void GDBitmapText_paint(GDBitmapText* this, Graphics* graphics, int32_t x, int32_t y);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDBitmapText_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDBitmapText_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDBITMAPTEXT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDBITMAPTEXT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDBITMAPTEXT_H_AFTER_STRUCT

#include "java/util/HashMap.h"
#include "java/lang/Integer.h"
#include "java/lang/Character.h"
#include "java/lang/StringBuilder.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDBITMAPTEXT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

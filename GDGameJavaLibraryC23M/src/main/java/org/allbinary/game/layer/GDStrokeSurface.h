#ifndef ORG_ALLBINARY_GAME_LAYER_GDSTROKESURFACE_H
#define ORG_ALLBINARY_GAME_LAYER_GDSTROKESURFACE_H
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
typedef struct Graphics Graphics;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/Arrays.h"
#include "java/lang/System.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
typedef struct GDStrokeSurface GDStrokeSurface;
struct GDStrokeSurface {
    int32_t stride;
    int32_t rows;
    int32_t* pixels;
    int32_t left;
    int32_t top;
    int32_t right;
    int32_t bottom;
    int32_t color;
};
extern const JavaRefs GDStrokeSurface_refs;

extern GDStrokeSurface* GDStrokeSurface_EMPTY;

GDStrokeSurface* GDStrokeSurface_new(int32_t width, int32_t height);

void GDStrokeSurface_init(GDStrokeSurface* this, int32_t width, int32_t height);

int32_t GDStrokeSurface_width(GDStrokeSurface* this);

int32_t GDStrokeSurface_height(GDStrokeSurface* this);

int32_t GDStrokeSurface_left(GDStrokeSurface* this);

int32_t GDStrokeSurface_top(GDStrokeSurface* this);

void GDStrokeSurface_setColor(GDStrokeSurface* this, int32_t rgb);

void GDStrokeSurface_clear(GDStrokeSurface* this);

void GDStrokeSurface_stroke(GDStrokeSurface* this, double x1, double y1, double x2, double y2, double diameter);

int32_t GDStrokeSurface_pixel(GDStrokeSurface* this, int32_t x, int32_t y);

GDStrokeSurface* GDStrokeSurface_snapshot(GDStrokeSurface* this);

void GDStrokeSurface_paint(GDStrokeSurface* this, Graphics* graphics, int32_t x, int32_t y);
#define GDStrokeSurface_new2 GDStrokeSurface_new
#define GDStrokeSurface_init2 GDStrokeSurface_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDStrokeSurface_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDStrokeSurface_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDSTROKESURFACE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDSTROKESURFACE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDSTROKESURFACE_H_AFTER_STRUCT

#include "java/util/Arrays.h"
#include "java/lang/System.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDSTROKESURFACE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

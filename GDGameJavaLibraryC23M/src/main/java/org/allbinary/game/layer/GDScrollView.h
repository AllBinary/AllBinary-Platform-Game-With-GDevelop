#ifndef ORG_ALLBINARY_GAME_LAYER_GDSCROLLVIEW_H
#define ORG_ALLBINARY_GAME_LAYER_GDSCROLLVIEW_H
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
#include "java/lang/System.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// A vertical ScrollableText surface with a fixed track and a draggable thumb. 
typedef struct GDScrollView GDScrollView;
struct GDScrollView {
    int32_t width;
    int32_t height;
    int32_t track;
    int32_t thumb;
    int32_t stride;
    int32_t limit;
    int32_t* pixels;
    int32_t* view;
    int32_t pointer;
    int32_t start;
    int32_t initial;
    bool thumbDrag;
    bool page;
    int32_t offset;
};
extern const JavaRefs GDScrollView_refs;

extern GDScrollView* GDScrollView_EMPTY;

GDScrollView* GDScrollView_new(void);

void GDScrollView_init(GDScrollView* this);

GDScrollView* GDScrollView_new5(const char* asset, int32_t width, int32_t height, int32_t track, int32_t thumb);
void GDScrollView_init5(GDScrollView* this, const char* asset, int32_t width, int32_t height, int32_t track, int32_t thumb);

int32_t GDScrollView_position(GDScrollView* this);

int32_t GDScrollView_range(GDScrollView* this);


void GDScrollView_drag(GDScrollView* this, int32_t id, int32_t x, int32_t y, int32_t currentY, bool released);

void GDScrollView_end(GDScrollView* this);

void GDScrollView_paint(GDScrollView* this, Graphics* graphics, int32_t x, int32_t y);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDScrollView_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDScrollView_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDSCROLLVIEW_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDSCROLLVIEW_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDSCROLLVIEW_H_AFTER_STRUCT

#include "java/lang/System.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDSCROLLVIEW_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

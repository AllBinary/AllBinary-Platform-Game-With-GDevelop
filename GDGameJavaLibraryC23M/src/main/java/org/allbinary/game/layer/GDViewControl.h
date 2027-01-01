#ifndef ORG_ALLBINARY_GAME_LAYER_GDVIEWCONTROL_H
#define ORG_ALLBINARY_GAME_LAYER_GDVIEWCONTROL_H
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
typedef struct Graphics Graphics;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/Arrays.h"
#include "java/lang/System.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Screen controls and outline for a primitive drawing object. 
typedef struct GDViewControl GDViewControl;
struct GDViewControl {
    int32_t width;
    int32_t size;
    int32_t color;
    int32_t trackHeight;
    double low;
    double high;
    double spacing;
    double value;
    bool checkbox;
    bool checked;
    bool readOnly;
    bool topAligned;
    bool border;
    int32_t left;
    int32_t top;
    int32_t right;
    int32_t bottom;
    int32_t outline;
    int32_t thickness;
    bool drawBorder;
    int32_t* pixels;
    int32_t lineColor;
    int32_t filledWidth;
};
extern const JavaRefs GDViewControl_refs;

extern GDViewControl* GDViewControl_EMPTY;

GDViewControl* GDViewControl_new(void);
void GDViewControl_init(GDViewControl* this);
#define GDViewControl_new0 GDViewControl_new
#define GDViewControl_init0 GDViewControl_init

void GDViewControl_meter(GDViewControl* this, int32_t width, int32_t height, double maximum, double value);

double GDViewControl_maximum(GDViewControl* this);

bool GDViewControl_isMeter(GDViewControl* this);

int32_t GDViewControl_parseColor(GDViewControl* this, const char* tint);

void GDViewControl_slider(GDViewControl* this, int32_t length, int32_t height, int32_t thumb, int32_t tint, double minimum, double maximum, double interval, double initial);

void GDViewControl_checkbox(GDViewControl* this, int32_t side, int32_t tint, bool initial);

void GDViewControl_setChecked(GDViewControl* this, bool value);

void GDViewControl_setReadOnly(GDViewControl* this, bool readOnly);

bool GDViewControl_checked(GDViewControl* this);

void GDViewControl_setValue(GDViewControl* this, double next);

void GDViewControl_setMaximum(GDViewControl* this, double maximum);

double GDViewControl_value(GDViewControl* this);

bool GDViewControl_contains(GDViewControl* this, int32_t x, int32_t y);

void GDViewControl_input(GDViewControl* this, int32_t x, bool press);

void GDViewControl_rectangle(GDViewControl* this, int32_t x1, int32_t y1, int32_t x2, int32_t y2, int32_t tint);

void GDViewControl_beginFrame(GDViewControl* this);



void GDViewControl_paint(GDViewControl* this, Graphics* graphics, int32_t x, int32_t y);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDViewControl_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDViewControl_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDVIEWCONTROL_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDVIEWCONTROL_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDVIEWCONTROL_H_AFTER_STRUCT

#include "java/util/Arrays.h"
#include "java/lang/System.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDVIEWCONTROL_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

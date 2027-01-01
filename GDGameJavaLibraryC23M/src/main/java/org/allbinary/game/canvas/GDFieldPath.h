#ifndef ORG_ALLBINARY_GAME_CANVAS_GDFIELDPATH_H
#define ORG_ALLBINARY_GAME_CANVAS_GDFIELDPATH_H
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
typedef struct GDMarchingField GDMarchingField;
typedef struct GDPrimitiveDrawing GDPrimitiveDrawing;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/Arrays.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
typedef struct GDFieldPath GDFieldPath;
struct GDFieldPath {
    double width;
    double height;
    double minimumLength;
    double* x;
    double* y;
    int32_t count;
    int64_t frame;
    double length;
    bool start;
    bool vertex;
    bool done;
    bool drawing;
    double hitX;
    double hitY;
};
extern const JavaRefs GDFieldPath_refs;


GDFieldPath* GDFieldPath_new(double width, double height, double minimumLength);

void GDFieldPath_init(GDFieldPath* this, double width, double height, double minimumLength);


void GDFieldPath_reset(GDFieldPath* this, bool down, double x, double y);

bool GDFieldPath_step(GDFieldPath* this, int64_t frame, bool down, double x, double y);

bool GDFieldPath_condition(GDFieldPath* this, const char* type);


bool GDFieldPath_intersects(GDFieldPath* this, GDMarchingField* field, double x, double y);

void GDFieldPath_deposit(GDFieldPath* this, GDMarchingField* field);

void GDFieldPath_display(GDFieldPath* this, GDGameLayer* layer, double x, double y);
#define GDFieldPath_new3 GDFieldPath_new
#define GDFieldPath_init3 GDFieldPath_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDFieldPath_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDFieldPath_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDFIELDPATH_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDFIELDPATH_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDFIELDPATH_H_AFTER_STRUCT

#include "java/util/Arrays.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDFIELDPATH_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

#ifndef ORG_ALLBINARY_GAME_LAYER_GDMINIMAP_H
#define ORG_ALLBINARY_GAME_LAYER_GDMINIMAP_H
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
typedef struct GDGameLayer GDGameLayer;
typedef struct GDRichText GDRichText;
typedef struct Graphics Graphics;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/Arrays.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Projects live layer positions into a fixed map or a player-relative radar. 
typedef struct GDMinimap GDMinimap;
struct GDMinimap {
    ArrayList* dots;
    int32_t* pixels;
    int32_t used;
    int32_t count;
    int32_t width;
    int32_t height;
    int32_t shiftX;
    int32_t shiftY;
    bool follow;
    bool round;
    bool rotate;
    double sweep;
    double speed;
    double focusX;
    double focusY;
    double angle;
    double radiusX;
    double radiusY;
    double scaleX;
    double scaleY;
};
extern const JavaRefs GDMinimap_refs;

extern GDMinimap* GDMinimap_NONE;

GDMinimap* GDMinimap_new(void);
void GDMinimap_init(GDMinimap* this);
#define GDMinimap_new0 GDMinimap_new
#define GDMinimap_init0 GDMinimap_init

void GDMinimap_begin(GDMinimap* this, GDGameLayer* map, bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int32_t shiftX, int32_t shiftY, int64_t elapsed);

void GDMinimap_focus(GDMinimap* this, BasicArrayList* candidates);

void GDMinimap_mark(GDMinimap* this, BasicArrayList* layers, const char* color, const char* shape, double size, bool edge, bool rotateMarker);

void GDMinimap_finish(GDMinimap* this);


void GDMinimap_paint(GDMinimap* this, Graphics* graphics, int32_t left, int32_t top);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDMinimap_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDMinimap_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDMINIMAP_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDMINIMAP_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDMINIMAP_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/Arrays.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDMINIMAP_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

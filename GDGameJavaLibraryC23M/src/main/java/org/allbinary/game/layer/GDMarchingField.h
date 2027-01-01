#ifndef ORG_ALLBINARY_GAME_LAYER_GDMARCHINGFIELD_H
#define ORG_ALLBINARY_GAME_LAYER_GDMARCHINGFIELD_H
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
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/Arrays.h"
#include "java/lang/Double.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Inverse-square samples in scene space. Render and collision share the same threshold contour. 
typedef struct GDMarchingField GDMarchingField;
struct GDMarchingField {
    double cellWidth;
    double cellHeight;
    double threshold;
    bool outside;
    bool interpolated;
    double territoryBorder;
    double** values;
    int32_t width;
    int32_t height;
    int32_t* runs;
    int32_t* bounds;
    bool dirty;
    bool hitboxesDirty;
    int32_t* pixels;
    int32_t fill;
    int32_t firstRow;
    int32_t lastRow;
    int32_t* floodQueue;
};
extern const JavaRefs GDMarchingField_refs;

extern GDMarchingField* GDMarchingField_EMPTY;

GDMarchingField* GDMarchingField_new(int32_t width, int32_t height, int32_t cellWidth, int32_t cellHeight);

void GDMarchingField_setFill(GDMarchingField* this, int32_t red, int32_t green, int32_t blue, int32_t alpha);

int32_t GDMarchingField_fillOpacity(GDMarchingField* this);

void GDMarchingField_setFillColor(GDMarchingField* this, int32_t color);

void GDMarchingField_setFillOpacity(GDMarchingField* this, int32_t opacity);

double GDMarchingField_threshold(GDMarchingField* this);

double GDMarchingField_cellWidth(GDMarchingField* this);

double GDMarchingField_cellHeight(GDMarchingField* this);

bool GDMarchingField_fillOutside(GDMarchingField* this);

void GDMarchingField_setInterpolated(GDMarchingField* this, bool value);

void GDMarchingField_setThreshold(GDMarchingField* this, double threshold);

void GDMarchingField_setFillOutside(GDMarchingField* this, bool value);

void GDMarchingField_setCellSize(GDMarchingField* this, double width, double height);

double GDMarchingField_valueAt(GDMarchingField* this, double x, double y);

bool GDMarchingField_contains(GDMarchingField* this, double x, double y);

void GDMarchingField_initializeTerritory(GDMarchingField* this, double border);

int32_t GDMarchingField_completion(GDMarchingField* this);


void GDMarchingField_flood(GDMarchingField* this, double originX, double originY, double limit, double thickness, double cappingRatio, bool erase);

int32_t GDMarchingField_width(GDMarchingField* this);

int32_t GDMarchingField_height(GDMarchingField* this);

int32_t GDMarchingField_columns(GDMarchingField* this);

int32_t GDMarchingField_rows(GDMarchingField* this);

void GDMarchingField_setGridValue(GDMarchingField* this, int32_t column, int32_t row, double value);

void GDMarchingField_transform(GDMarchingField* this, double coefficient, double offset);

void GDMarchingField_clamp(GDMarchingField* this, double minimum, double maximum);


void GDMarchingField_hill(GDMarchingField* this, double centerX, double centerY, double height, double radius, double opacity, double cappingRatio, const char* operation);

double GDMarchingField_normal(GDMarchingField* this, double pointX, double pointY, int32_t component);

void GDMarchingField_merge(GDMarchingField* this, GDMarchingField* source, const char* operation);

void GDMarchingField_clear(GDMarchingField* this);

void GDMarchingField_init(GDMarchingField* this, int32_t width, int32_t height, int32_t cellWidth, int32_t cellHeight);

void GDMarchingField_stroke8(GDMarchingField* this, double startX, double startY, double endX, double endY, double radius, double cap, bool erase);

void GDMarchingField_stroke9(GDMarchingField* this, double startX, double startY, double endX, double endY, double radius, double cap, bool erase, bool additive);


void GDMarchingField_draw(GDMarchingField* this);

void GDMarchingField_updateHitboxes(GDMarchingField* this);

int32_t* GDMarchingField_hitboxes(GDMarchingField* this);

void GDMarchingField_paintFill(GDMarchingField* this, Graphics* graphics);

void GDMarchingField_paint(GDMarchingField* this, Graphics* graphics, GDWorldImage* image, int32_t x, int32_t y);
#define GDMarchingField_stroke(...) JAVA_OVERLOADED(GDMarchingField_stroke, __VA_ARGS__)
#define GDMarchingField_new4 GDMarchingField_new
#define GDMarchingField_init4 GDMarchingField_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDMarchingField_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDMarchingField_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDMARCHINGFIELD_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDMARCHINGFIELD_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDMARCHINGFIELD_H_AFTER_STRUCT

#include "java/util/Arrays.h"
#include "java/lang/Double.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDMARCHINGFIELD_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

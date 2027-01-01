#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPATHMOTION_H
#define ORG_ALLBINARY_GAME_CANVAS_GDPATHMOTION_H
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
typedef struct GDInstructionState GDInstructionState;
typedef struct Graphics Graphics;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDObject GDObject;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/Collections.h"
#include "java/util/PriorityQueue.h"
#include "java/util/WeakHashMap.h"
#include "java/lang/Double.h"
#include "java/lang/Comparable.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Cell paths with rectangular obstacle costs, in layer coordinates. 
typedef struct GDPathMotion_Navigation GDPathMotion_Navigation;
typedef struct GDPathMotion_NavigationFactory GDPathMotion_NavigationFactory;
typedef struct GDPathMotion_GridNavigation GDPathMotion_GridNavigation;
typedef struct GDPathMotion_GridNavigationFactory GDPathMotion_GridNavigationFactory;
typedef struct GDPathMotion_Obstacle GDPathMotion_Obstacle;
typedef struct GDPathMotion_Node GDPathMotion_Node;
typedef struct GDPathMotion_Route GDPathMotion_Route;
typedef struct GDPathMotion GDPathMotion;
struct GDPathMotion {
    GDPathMotion_Navigation* provider;
    ArrayList* obstacles;
    WeakHashMap* speedLimits;
    WeakHashMap* grids;
    WeakHashMap* routes;
    const char* navigationCells;
    int32_t originX;
    int32_t originY;
    int32_t columns;
    int32_t rows;
    int32_t cellWidth;
    int32_t cellHeight;
    const char* navigationObstacles;
};
extern const JavaRefs GDPathMotion_refs;

extern GDPathMotion* GDPathMotion_EMPTY;

GDPathMotion* GDPathMotion_new(void);
void GDPathMotion_init(GDPathMotion* this);
#define GDPathMotion_new0 GDPathMotion_new
#define GDPathMotion_init0 GDPathMotion_init

void GDPathMotion_registerNavigation(GDPathMotion_NavigationFactory* factory);

bool GDPathMotion_movingAround(GDPathMotion* this, GDGameLayer* layer, double angle, double tolerance);

double GDPathMotion_speed(GDPathMotion* this, GDGameLayer* layer);

bool GDPathMotion_found(GDPathMotion* this, GDGameLayer* layer);

void GDPathMotion_paint(GDPathMotion* this, GDGameLayer* layer, Graphics* graphics, int32_t x, int32_t y);

double GDPathMotion_limit(GDPathMotion* this, GDGameLayer* layer);

void GDPathMotion_setSpeedLimit(GDPathMotion* this, GDGameLayer* layer, double limit);

bool GDPathMotion_containsObstacle(GDPathMotion* this, GDGameLayer* obstacle);

bool GDPathMotion_traversable(GDPathMotion* this, int32_t x, int32_t y);

void GDPathMotion_setNavigation(GDPathMotion* this, const char* cells, int32_t x, int32_t y, int32_t width, int32_t height, int32_t cellWidth, int32_t cellHeight, const char* obstacles);

int32_t GDPathMotion_distanceSquared(GDPathMotion* this, GDGameLayer* layer);

bool GDPathMotion_moving(GDPathMotion* this, GDGameLayer* layer);

bool GDPathMotion_reached(GDPathMotion* this, GDGameLayer* layer);

void GDPathMotion_stepNavigation(GDPathMotion* this, GDGameLayer* layer, GDInstructionState* state, const char* behavior, int64_t elapsed, double speed, double acceleration, bool rotate, double rotation, double offset, const char* prefix, int32_t directions, double directionOffset);

void GDPathMotion_clear(GDPathMotion* this);

void GDPathMotion_beginFrame(GDPathMotion* this);

void GDPathMotion_obstacles(GDPathMotion* this, BasicArrayList* objects, bool blocked, double cost);

void GDPathMotion_destination(GDPathMotion* this, GDGameLayer* layer, int32_t x, int32_t y);




void GDPathMotion_findRoute(GDPathMotion* this, int32_t x, int32_t y, int32_t tx, int32_t ty, ArrayList* points);

void GDPathMotion_step(GDPathMotion* this, GDGameLayer* layer, int64_t milliseconds, int32_t cellWidth, int32_t cellHeight, bool diagonal, double speed, double acceleration, bool rotate, double rotationSpeed, double offset, int32_t border, int32_t offsetX, int32_t offsetY);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPathMotion_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPathMotion_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
typedef struct GDPathMotion_Navigation GDPathMotion_Navigation;
struct GDPathMotion_Navigation {
    float* (*findPath)(void* this, float startX, float startY, float endX, float endY);
};

// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPathMotion_Navigation_staticInit(void);

static inline float* GDPathMotion_Navigation_findPath(void* this, float startX, float startY, float endX, float endY) {
    return ((__typeof__(((GDPathMotion_Navigation*) nullptr)->findPath)) java_method_call(this, "findPath"))(this, startX, startY, endX, endY);
}
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDPathMotion_NavigationFactory GDPathMotion_NavigationFactory;
struct GDPathMotion_NavigationFactory {
    GDPathMotion_Navigation* (*bake)(void* this, const char* cells, int32_t columns, int32_t rows);
};

// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPathMotion_NavigationFactory_staticInit(void);

static inline GDPathMotion_Navigation* GDPathMotion_NavigationFactory_bake(void* this, const char* cells, int32_t columns, int32_t rows) {
    return ((__typeof__(((GDPathMotion_NavigationFactory*) nullptr)->bake)) java_method_call(this, "bake"))(this, cells, columns, rows);
}


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPATHMOTION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPATHMOTION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDPATHMOTION_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/Collections.h"
#include "java/util/PriorityQueue.h"
#include "java/util/WeakHashMap.h"
#include "java/lang/Double.h"
#include "java/lang/Comparable.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPATHMOTION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

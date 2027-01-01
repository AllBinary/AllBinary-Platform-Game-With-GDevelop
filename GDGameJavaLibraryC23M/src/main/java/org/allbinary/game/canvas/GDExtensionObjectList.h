#ifndef ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONOBJECTLIST_H
#define ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONOBJECTLIST_H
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
typedef struct GDGameLayer GDGameLayer;
typedef struct GDGameLayerFactory GDGameLayerFactory;
typedef struct GDWorldImage GDWorldImage;
typedef struct GDConditionWithGroupActions GDConditionWithGroupActions;
typedef struct GDObject GDObject;
typedef struct GDObjectFactory GDObjectFactory;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Creation bindings for an object-list parameter, including when the live list is empty. 
typedef struct GDExtensionObjectList GDExtensionObjectList;
struct GDExtensionObjectList {
    int32_t layout;
    const char* name;
    GDObjectFactory* objects;
    GDGameLayerFactory* layers;
    int32_t width;
    int32_t height;
    float scale;
    BasicArrayList* instances;
    int32_t sequence;
};
extern const JavaRefs GDExtensionObjectList_refs;


GDExtensionObjectList* GDExtensionObjectList_new(int32_t layout, const char* name, GDObjectFactory* objects, GDGameLayerFactory* layers, BasicArrayList* instances, int32_t width, int32_t height, float scale);

void GDExtensionObjectList_init(GDExtensionObjectList* this, int32_t layout, const char* name, GDObjectFactory* objects, GDGameLayerFactory* layers, BasicArrayList* instances, int32_t width, int32_t height, float scale);

void GDExtensionObjectList_createGrid(GDExtensionObjectList* this, GDInstructionState* state, int32_t rows, int32_t columns, double x, double y, double rowSpacing, double columnSpacing, const char* batch, const char* layer, int32_t depth);

void GDExtensionObjectList_fill(GDExtensionObjectList* this, GDInstructionState* state, GDObject* target, double rowSpacing, double columnSpacing, const char* layer, int32_t depth);

GDGameLayer* GDExtensionObjectList_create(GDExtensionObjectList* this, GDInstructionState* state, int32_t x, int32_t y, const char* layer);

GDGameLayer* GDExtensionObjectList_createSized(GDExtensionObjectList* this, GDInstructionState* state, int32_t x, int32_t y, const char* layer, int32_t width, int32_t height, GDWorldImage** frame);
#define GDExtensionObjectList_new8 GDExtensionObjectList_new
#define GDExtensionObjectList_init8 GDExtensionObjectList_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDExtensionObjectList_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDExtensionObjectList_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONOBJECTLIST_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONOBJECTLIST_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONOBJECTLIST_H_AFTER_STRUCT


#if __has_include("org/allbinary/game/layer/GDGameLayerFactory.h")
#include "org/allbinary/game/layer/GDGameLayerFactory.h"
#endif
#if __has_include("org/allbinary/game/layout/GDObjectFactory.h")
#include "org/allbinary/game/layout/GDObjectFactory.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

#endif // ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONOBJECTLIST_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

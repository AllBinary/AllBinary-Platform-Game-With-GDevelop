#ifndef ORG_ALLBINARY_GAME_LAYER_GDMUTABLEGRID_H
#define ORG_ALLBINARY_GAME_LAYER_GDMUTABLEGRID_H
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
typedef struct GDGameLayer GDGameLayer;
typedef struct Image Image;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/Arrays.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// One editable square-tile layer, with shared visual and platform state. 
typedef struct GDMutableGrid GDMutableGrid;
struct GDMutableGrid {
    int32_t columns;
    int32_t rows;
    int32_t size;
    int32_t stride;
    int32_t* ids;
    int32_t* source;
    int32_t* picture;
    bool* solid;
    int32_t* bounds;
};
extern const JavaRefs GDMutableGrid_refs;

extern GDMutableGrid* GDMutableGrid_EMPTY;

GDMutableGrid* GDMutableGrid_new(void);

void GDMutableGrid_init(GDMutableGrid* this);

GDMutableGrid* GDMutableGrid_new7(GDGameLayer* map, const char* resource, int32_t columns, int32_t rows, int32_t size, const char* cells, const char* collision);
void GDMutableGrid_init7(GDMutableGrid* this, GDGameLayer* map, const char* resource, int32_t columns, int32_t rows, int32_t size, const char* cells, const char* collision);



int32_t GDMutableGrid_at(GDMutableGrid* this, GDGameLayer* map, GDGameLayer* cursor);

int32_t GDMutableGrid_id(GDMutableGrid* this, int32_t cell);

void GDMutableGrid_set(GDMutableGrid* this, GDGameLayer* map, int32_t cell, int32_t value);

void GDMutableGrid_snap(GDMutableGrid* this, GDGameLayer* map, GDGameLayer* cursor, int32_t cell);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDMutableGrid_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDMutableGrid_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDMUTABLEGRID_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDMUTABLEGRID_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDMUTABLEGRID_H_AFTER_STRUCT

#include "java/util/Arrays.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDMUTABLEGRID_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

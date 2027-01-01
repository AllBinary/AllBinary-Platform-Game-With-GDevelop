#ifndef ORG_ALLBINARY_GAME_CANVAS_GDDUNGEONGENERATOR_H
#define ORG_ALLBINARY_GAME_CANVAS_GDDUNGEONGENERATOR_H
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
typedef struct GDInstructionOperands GDInstructionOperands;
typedef struct GDInstructionState GDInstructionState;
typedef struct GDInstruction GDInstruction;
typedef struct GDExtensionObjectList GDExtensionObjectList;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDObject GDObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/util/Random.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
typedef struct GDDungeonGenerator GDDungeonGenerator;
struct GDDungeonGenerator {
    Random* random;
    int32_t width;
    int32_t height;
    int32_t* tiles;
    ArrayList* rooms;
    int32_t steps;
    int32_t restarts;
};
extern const JavaRefs GDDungeonGenerator_refs;

static constexpr int32_t GDDungeonGenerator_CORRIDOR = (-1);
static constexpr int32_t GDDungeonGenerator_FLOOR = (-2);

GDDungeonGenerator* GDDungeonGenerator_new(int32_t width, int32_t height, Random* random);

void GDDungeonGenerator_init(GDDungeonGenerator* this, int32_t width, int32_t height, Random* random);



void GDDungeonGenerator_rooms(GDDungeonGenerator* this, int32_t count, int32_t minW, int32_t maxW, int32_t minH, int32_t maxH, int32_t attempts, int32_t thickness, bool loop, int32_t extra);


void GDDungeonGenerator_cave(GDDungeonGenerator* this, double fraction, int32_t brush, int32_t border);

int32_t GDDungeonGenerator_neighbors(GDDungeonGenerator* this, int32_t cell);

bool GDDungeonGenerator_entrance(GDDungeonGenerator* this, int32_t cell);


bool GDDungeonGenerator_generate(GDInstruction* call, bool cave, HashMap* objects, HashMap* images);

#define GDDungeonGenerator_new3 GDDungeonGenerator_new
#define GDDungeonGenerator_init3 GDDungeonGenerator_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDDungeonGenerator_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDDungeonGenerator_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDDUNGEONGENERATOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDDUNGEONGENERATOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDDUNGEONGENERATOR_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/util/Random.h"
#include "java/lang/Integer.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDDUNGEONGENERATOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

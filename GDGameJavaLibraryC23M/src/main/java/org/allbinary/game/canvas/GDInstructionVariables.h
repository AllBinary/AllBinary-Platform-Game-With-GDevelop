#ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONVARIABLES_H
#define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONVARIABLES_H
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
typedef struct GDVariableNames GDVariableNames;
typedef struct GDVariableNameUtil GDVariableNameUtil;
typedef struct GDSceneGlobals GDSceneGlobals;
typedef struct GDInstructionState GDInstructionState;
typedef struct GDGameLayer GDGameLayer;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/reflect/Array.h"
#include "java/lang/reflect/Field.h"
#include "java/lang/reflect/Modifier.h"
#include "java/util/ArrayList.h"
#include "java/util/Arrays.h"
#include "java/util/HashMap.h"
#include "java/util/Map.h"
#include "java/util/WeakHashMap.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Long.h"
#include "java/lang/Short.h"
#include "java/lang/Character.h"
#include "java/lang/Float.h"
#include "java/lang/Double.h"
#include "java/lang/Boolean.h"
#include "java/lang/Number.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDInstructionVariables GDInstructionVariables;
struct GDInstructionVariables {
    WeakHashMap* dynamic;
    HashMap* fields;
    void* removed;
};
extern const JavaRefs GDInstructionVariables_refs;


GDInstructionVariables* GDInstructionVariables_new(void);
void GDInstructionVariables_init(GDInstructionVariables* this);
#define GDInstructionVariables_new0 GDInstructionVariables_new
#define GDInstructionVariables_init0 GDInstructionVariables_init

void GDInstructionVariables_reset(GDInstructionVariables* this);


void* GDInstructionVariables_get(GDInstructionVariables* this, void* owner, const char* path);

bool GDInstructionVariables_has(GDInstructionVariables* this, void* owner, const char* path);


void GDInstructionVariables_set(GDInstructionVariables* this, void* owner, const char* path, void* value);

void GDInstructionVariables_putDynamic(GDInstructionVariables* this, void* owner, const char* path, void* value);

void GDInstructionVariables_appendAll(GDInstructionVariables* this, void* owner, const char* source, const char* name);

void GDInstructionVariables_reorder(GDInstructionVariables* this, void* owner, const char* name, bool shuffle);

void GDInstructionVariables_pushString(GDInstructionVariables* this, void* owner, const char* path, const char* value);

void GDInstructionVariables_removeChild(GDInstructionVariables* this, void* owner, const char* path, const char* child);

const char** GDInstructionVariables_childKeys(GDInstructionVariables* this, void* owner, const char* path);

const char** GDInstructionVariables_structureKeys(GDInstructionVariables* this, void* structure, const char** declared);

int32_t GDInstructionVariables_count(GDInstructionVariables* this, void* owner, const char* name);

void GDInstructionVariables_removeAt(GDInstructionVariables* this, void* owner, const char* path, int32_t index);

void GDInstructionVariables_resize(GDInstructionVariables* this, void* owner, const char* name, int32_t index, double number, bool push);

void GDInstructionVariables_collect(GDInstructionVariables* this, void* owner, const char* anyType, ArrayList* layers);

void GDInstructionVariables_collectList(GDInstructionVariables* this, BasicArrayList* list, ArrayList* layers);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionVariables_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionVariables_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONVARIABLES_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONVARIABLES_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONVARIABLES_H_AFTER_STRUCT

#include "java/lang/reflect/Array.h"
#include "java/lang/reflect/Field.h"
#include "java/lang/reflect/Modifier.h"
#include "java/util/ArrayList.h"
#include "java/util/Arrays.h"
#include "java/util/HashMap.h"
#include "java/util/Map.h"
#include "java/util/WeakHashMap.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Long.h"
#include "java/lang/Short.h"
#include "java/lang/Character.h"
#include "java/lang/Float.h"
#include "java/lang/Double.h"
#include "java/lang/Boolean.h"
#include "java/lang/Number.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONVARIABLES_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

#ifndef ORG_ALLBINARY_GAME_CANVAS_GDLINKEDGRID_H
#define ORG_ALLBINARY_GAME_CANVAS_GDLINKEDGRID_H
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
typedef struct GDInstruction GDInstruction;
typedef struct GDInstanceSelection GDInstanceSelection;
typedef struct GDGameLayer GDGameLayer;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/IdentityHashMap.h"
#include "java/lang/Integer.h"
#include "java/lang/Boolean.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// LinkTools searches expand from the targets through the caller's eligible objects. 
typedef struct GDLinkedGrid_Node GDLinkedGrid_Node;
typedef struct GDLinkedGrid_Motion GDLinkedGrid_Motion;
typedef struct GDLinkedGrid GDLinkedGrid;
struct GDLinkedGrid {
    char unused;
};
extern const JavaRefs GDLinkedGrid_refs;

extern const char* GDLinkedGrid_DISTANCE;

GDLinkedGrid* GDLinkedGrid_new(void);

void GDLinkedGrid_init(GDLinkedGrid* this);


bool GDLinkedGrid_pathAction(GDInstruction* data, const char* operation);

bool GDLinkedGrid_reach(GDInstruction* data, int32_t node, bool weighted);

bool GDLinkedGrid_snap(GDInstruction* data);

bool GDLinkedGrid_linkIsometric(GDInstruction* data);

#define GDLinkedGrid_new0 GDLinkedGrid_new
#define GDLinkedGrid_init0 GDLinkedGrid_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDLinkedGrid_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDLinkedGrid_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDLinkedGrid_Motion GDLinkedGrid_Motion;
struct GDLinkedGrid_Motion {
    ArrayList* path;
    int32_t next;
    double x;
    double y;
    double speed;
    bool atNode;
};
extern const JavaRefs GDLinkedGrid_Motion_refs;


GDLinkedGrid_Motion* GDLinkedGrid_Motion_new(void);
void GDLinkedGrid_Motion_init(GDLinkedGrid_Motion* this);
#define GDLinkedGrid_Motion_new0 GDLinkedGrid_Motion_new
#define GDLinkedGrid_Motion_init0 GDLinkedGrid_Motion_init
    
bool GDLinkedGrid_Motion_moving(GDLinkedGrid_Motion* this);
    
bool GDLinkedGrid_Motion_arrived(GDLinkedGrid_Motion* this);
    
bool GDLinkedGrid_Motion_route(GDLinkedGrid_Motion* this, GDInstruction* data, GDGameLayer* actor, ArrayList* terrain, ArrayList* destinations, const char* costClass);
    
void GDLinkedGrid_Motion_step(GDLinkedGrid_Motion* this, GDGameLayer* actor, int64_t millis, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDLinkedGrid_Motion_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDLinkedGrid_Motion_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDLINKEDGRID_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDLINKEDGRID_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDLINKEDGRID_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/IdentityHashMap.h"
#include "java/lang/Integer.h"
#include "java/lang/Boolean.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDLINKEDGRID_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

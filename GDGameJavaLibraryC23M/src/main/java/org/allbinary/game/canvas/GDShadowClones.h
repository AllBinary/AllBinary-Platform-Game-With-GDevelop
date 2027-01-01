#ifndef ORG_ALLBINARY_GAME_CANVAS_GDSHADOWCLONES_H
#define ORG_ALLBINARY_GAME_CANVAS_GDSHADOWCLONES_H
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
typedef struct GDExtensionObjectList GDExtensionObjectList;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDObject GDObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Per-emitter history in update frames, independent of render frequency. 
typedef struct GDShadowClones_Pose GDShadowClones_Pose;
typedef struct GDShadowClones GDShadowClones;
struct GDShadowClones {
    GDGameLayer* owner;
    ArrayList* clones;
    ArrayList* history;
    int32_t head;
};
extern const JavaRefs GDShadowClones_refs;


GDShadowClones* GDShadowClones_new(GDGameLayer* owner);

void GDShadowClones_init(GDShadowClones* this, GDGameLayer* owner);


bool GDShadowClones_expired(GDShadowClones* this);


void GDShadowClones_animate(GDShadowClones* this, GDInstructionState* state, GDExtensionObjectList* factory, int32_t count, int32_t gap, double start, double end, double targetScale, bool scaleX, bool scaleY, bool angle, bool animation, bool frame, bool horizontal, bool vertical);
#define GDShadowClones_new1 GDShadowClones_new
#define GDShadowClones_init1 GDShadowClones_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDShadowClones_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDShadowClones_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDSHADOWCLONES_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDSHADOWCLONES_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDSHADOWCLONES_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/lang/Integer.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDSHADOWCLONES_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

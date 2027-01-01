#ifndef ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H
#define ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H
/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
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
typedef struct GameInputProcessor GameInputProcessor;
typedef struct InputFactory InputFactory;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/ThreadLocal.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSceneGlobals_VariablePoint GDSceneGlobals_VariablePoint;
typedef struct GDSceneGlobals GDSceneGlobals;
struct GDSceneGlobals {
    GDInstructionState* instructions;
    GameInputProcessor** anyKeyProcessorArray;
    GameInputProcessor** inputProcessorArray;
    GameInputProcessor** unmappedInputProcessorArray;
};
extern const JavaRefs GDSceneGlobals_refs;


GDSceneGlobals* GDSceneGlobals_new(void);
void GDSceneGlobals_init(GDSceneGlobals* this);
#define GDSceneGlobals_new0 GDSceneGlobals_new
#define GDSceneGlobals_init0 GDSceneGlobals_init

bool GDSceneGlobals_hasCurrent(void);

void GDSceneGlobals_deactivate(GDSceneGlobals* this);

GDSceneGlobals* GDSceneGlobals_current(void);

void GDSceneGlobals_activate(GDSceneGlobals* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSceneGlobals_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSceneGlobals_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Public field names match the named children in a GDevelop coordinate array. 
typedef struct GDSceneGlobals_VariablePoint GDSceneGlobals_VariablePoint;
struct GDSceneGlobals_VariablePoint {
    double X;
    double Y;
};
extern const JavaRefs GDSceneGlobals_VariablePoint_refs;


GDSceneGlobals_VariablePoint* GDSceneGlobals_VariablePoint_new(double x, double y);
    
void GDSceneGlobals_VariablePoint_init(GDSceneGlobals_VariablePoint* this, double x, double y);
#define GDSceneGlobals_VariablePoint_new2 GDSceneGlobals_VariablePoint_new
#define GDSceneGlobals_VariablePoint_init2 GDSceneGlobals_VariablePoint_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSceneGlobals_VariablePoint_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSceneGlobals_VariablePoint_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H_AFTER_STRUCT

#include "java/lang/ThreadLocal.h"

#if __has_include("org/allbinary/game/input/GameInputProcessor.h")
#include "org/allbinary/game/input/GameInputProcessor.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

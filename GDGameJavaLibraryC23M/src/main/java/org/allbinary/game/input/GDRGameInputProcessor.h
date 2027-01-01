#ifndef ORG_ALLBINARY_GAME_INPUT_GDRGAMEINPUTPROCESSOR_H
#define ORG_ALLBINARY_GAME_INPUT_GDRGAMEINPUTPROCESSOR_H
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
// package org.allbinary.game.input

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GameInputProcessor GameInputProcessor;
typedef struct GameKeyEvent GameKeyEvent;
typedef struct AllBinaryLayerManager AllBinaryLayerManager;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/input/GameInputProcessor.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDRGameInputProcessor GDRGameInputProcessor;
struct GDRGameInputProcessor {
    GameInputProcessor base;
    GameInputProcessor* releasedGameInputProcessor;
};
extern const JavaRefs GDRGameInputProcessor_refs;


GDRGameInputProcessor* GDRGameInputProcessor_new(void);
void GDRGameInputProcessor_init(GDRGameInputProcessor* this);
#define GDRGameInputProcessor_new0 GDRGameInputProcessor_new
#define GDRGameInputProcessor_init0 GDRGameInputProcessor_init

void GDRGameInputProcessor_processReleasedEvent(GDRGameInputProcessor* this, AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent);
#ifndef GDRGameInputProcessor_getInstance
#define GDRGameInputProcessor_getInstance GameInputProcessor_getInstance
#endif
#ifndef GDRGameInputProcessor_processEvent
#define GDRGameInputProcessor_processEvent GameInputProcessor_processEvent
#endif
#ifndef GDRGameInputProcessor_processAnalog
#define GDRGameInputProcessor_processAnalog GameInputProcessor_processAnalog
#endif
#ifndef GDRGameInputProcessor_process
#define GDRGameInputProcessor_process GameInputProcessor_process
#endif
#ifndef GDRGameInputProcessor_processReleased
#define GDRGameInputProcessor_processReleased GameInputProcessor_processReleased
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDRGameInputProcessor_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDRGameInputProcessor_register(void);


#endif // ORG_ALLBINARY_GAME_INPUT_GDRGAMEINPUTPROCESSOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_INPUT_GDRGAMEINPUTPROCESSOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_INPUT_GDRGAMEINPUTPROCESSOR_H_AFTER_STRUCT

#include "org/allbinary/game/input/GameInputProcessor.h"



#endif // ORG_ALLBINARY_GAME_INPUT_GDRGAMEINPUTPROCESSOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

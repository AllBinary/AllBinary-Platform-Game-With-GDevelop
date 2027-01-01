#ifndef ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_H
#define ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_H
/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.gd.input

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GameKeyFactory GameKeyFactory;
typedef struct GameInputMapping GameInputMapping;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameGameInputMappingFactory GDGameGameInputMappingFactory;
struct GDGameGameInputMappingFactory {
    GameInputMapping** gameInputMappingArray;
};
extern const JavaRefs GDGameGameInputMappingFactory_refs;


GDGameGameInputMappingFactory* GDGameGameInputMappingFactory_new(void);

GDGameGameInputMappingFactory* GDGameGameInputMappingFactory_getInstance(void);

void GDGameGameInputMappingFactory_init(GDGameGameInputMappingFactory* this);

GameInputMapping** GDGameGameInputMappingFactory_get(GDGameGameInputMappingFactory* this);
#define GDGameGameInputMappingFactory_new0 GDGameGameInputMappingFactory_new
#define GDGameGameInputMappingFactory_init0 GDGameGameInputMappingFactory_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameGameInputMappingFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameGameInputMappingFactory_register(void);


#endif // ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_H_AFTER_STRUCT


#if __has_include("org/allbinary/game/input/mapping/GameInputMapping.h")
#include "org/allbinary/game/input/mapping/GameInputMapping.h"
#endif


#endif // ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

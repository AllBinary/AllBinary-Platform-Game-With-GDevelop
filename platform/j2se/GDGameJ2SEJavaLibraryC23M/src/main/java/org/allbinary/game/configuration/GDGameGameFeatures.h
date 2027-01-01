#ifndef ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_H
#define ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_H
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
// package org.allbinary.game.configuration

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct GameConfigurationCentral GameConfigurationCentral;
typedef struct GameConfigurationSingleton GameConfigurationSingleton;
typedef struct GameFeatureChoiceGroups GameFeatureChoiceGroups;
typedef struct GameFeatureFactory GameFeatureFactory;
typedef struct SensorFeatureFactory SensorFeatureFactory;
typedef struct InitInterface InitInterface;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/init/InitInterface.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameGameFeatures GDGameGameFeatures;
struct GDGameGameFeatures {
    InitInterface InitInterface_interface;
    const char* GRAPHICS_OPTIONS;
};
extern const JavaRefs GDGameGameFeatures_refs;


GDGameGameFeatures* GDGameGameFeatures_new(void);

void GDGameGameFeatures_init(GDGameGameFeatures* this);

void GDGameGameFeatures_initMethod(GDGameGameFeatures* this);
#define GDGameGameFeatures_new0 GDGameGameFeatures_new
#define GDGameGameFeatures_init0 GDGameGameFeatures_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameGameFeatures_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameGameFeatures_register(void);


#endif // ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_H_AFTER_STRUCT

#include "org/allbinary/init/InitInterface.h"



#endif // ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

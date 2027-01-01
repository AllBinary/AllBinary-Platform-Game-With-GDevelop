#ifndef ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_H
#define ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_H
/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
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
typedef struct FlagGameResources FlagGameResources;
typedef struct NullUtil NullUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/waypoint/FlagGameResources.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDFlagResources GDFlagResources;
struct GDFlagResources {
    FlagGameResources base;
};
extern const JavaRefs GDFlagResources_refs;


GDFlagResources* GDFlagResources_new(void);

FlagGameResources* GDFlagResources_getInstance(void);

void GDFlagResources_init(GDFlagResources* this);
#define GDFlagResources_new0 GDFlagResources_new
#define GDFlagResources_init0 GDFlagResources_init
#ifndef GDFlagResources_append
#define GDFlagResources_append FlagGameResources_append
#endif
#ifndef GDFlagResources_append
#define GDFlagResources_append BasicGameResources_append
#endif
#ifndef GDFlagResources_getString
#define GDFlagResources_getString BasicGameResources_getString
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDFlagResources_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDFlagResources_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_H_AFTER_STRUCT

#include "org/allbinary/game/layer/waypoint/FlagGameResources.h"


#if __has_include("org/allbinary/game/layer/waypoint/FlagGameResources.h")
#include "org/allbinary/game/layer/waypoint/FlagGameResources.h"
#endif

#endif // ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

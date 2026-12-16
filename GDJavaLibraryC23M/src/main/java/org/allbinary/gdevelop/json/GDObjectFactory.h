#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECTFACTORY_H
#define ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECTFACTORY_H
/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDProjectStrings GDProjectStrings;
typedef struct GDObject GDObject;
typedef struct GDParticleSystemParticleEmitterObject GDParticleSystemParticleEmitterObject;
typedef struct GDSpriteObject GDSpriteObject;
typedef struct GDTileMapObject GDTileMapObject;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDObjectFactory GDObjectFactory;
struct GDObjectFactory {
    const char* SPRITE;
    const char* TILE_MAP;
    const char* PARTICLE_SYSTEM_PARTICLE_EMITTER;
};


GDObjectFactory* GDObjectFactory_new(void);
void GDObjectFactory_init(GDObjectFactory* this);

GDObjectFactory* GDObjectFactory_getInstance(void);

GDObject* GDObjectFactory_create(GDObjectFactory* this, JSONObject* jsonObject);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDObjectFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDObjectFactory_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECTFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECTFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECTFACTORY_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECTFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

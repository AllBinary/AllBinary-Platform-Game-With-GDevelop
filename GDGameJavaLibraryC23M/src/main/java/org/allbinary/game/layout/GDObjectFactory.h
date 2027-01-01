#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTFACTORY_H
#define ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTFACTORY_H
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
// package org.allbinary.game.layout

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDObject GDObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDObjectFactory GDObjectFactory;
struct GDObjectFactory {
    char unused;
};
extern const JavaRefs GDObjectFactory_refs;


GDObjectFactory* GDObjectFactory_new(void);
void GDObjectFactory_init(GDObjectFactory* this);
#define GDObjectFactory_new0 GDObjectFactory_new
#define GDObjectFactory_init0 GDObjectFactory_init

GDObject* GDObjectFactory_get(GDObjectFactory* this, int32_t width, int32_t height, const char* name);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDObjectFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDObjectFactory_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTFACTORY_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

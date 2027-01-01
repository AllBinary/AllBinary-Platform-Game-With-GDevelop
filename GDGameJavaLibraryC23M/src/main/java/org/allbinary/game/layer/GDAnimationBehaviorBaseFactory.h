#ifndef ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASEFACTORY_H
#define ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASEFACTORY_H
/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDAnimationBehaviorBase GDAnimationBehaviorBase;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDAnimationBehaviorBaseFactory GDAnimationBehaviorBaseFactory;
struct GDAnimationBehaviorBaseFactory {
    char unused;
};
extern const JavaRefs GDAnimationBehaviorBaseFactory_refs;


GDAnimationBehaviorBaseFactory* GDAnimationBehaviorBaseFactory_new(void);
void GDAnimationBehaviorBaseFactory_init(GDAnimationBehaviorBaseFactory* this);
#define GDAnimationBehaviorBaseFactory_new0 GDAnimationBehaviorBaseFactory_new
#define GDAnimationBehaviorBaseFactory_init0 GDAnimationBehaviorBaseFactory_init

GDAnimationBehaviorBaseFactory* GDAnimationBehaviorBaseFactory_getInstance(void);

GDAnimationBehaviorBase* GDAnimationBehaviorBaseFactory_create(GDAnimationBehaviorBaseFactory* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDAnimationBehaviorBaseFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDAnimationBehaviorBaseFactory_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASEFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASEFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASEFACTORY_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASEFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

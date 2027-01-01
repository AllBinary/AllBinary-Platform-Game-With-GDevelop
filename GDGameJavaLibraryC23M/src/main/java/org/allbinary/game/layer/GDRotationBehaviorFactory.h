#ifndef ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIORFACTORY_H
#define ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIORFACTORY_H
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
typedef struct GDAnimationBehaviorBaseFactory GDAnimationBehaviorBaseFactory;
typedef struct GDRotationBehavior GDRotationBehavior;
typedef struct GDAnimationBehaviorBase GDAnimationBehaviorBase;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDRotationBehaviorFactory GDRotationBehaviorFactory;
struct GDRotationBehaviorFactory {
    GDAnimationBehaviorBaseFactory base;
};
extern const JavaRefs GDRotationBehaviorFactory_refs;


GDRotationBehaviorFactory* GDRotationBehaviorFactory_new(void);
void GDRotationBehaviorFactory_init(GDRotationBehaviorFactory* this);
#define GDRotationBehaviorFactory_new0 GDRotationBehaviorFactory_new
#define GDRotationBehaviorFactory_init0 GDRotationBehaviorFactory_init

GDAnimationBehaviorBaseFactory* GDRotationBehaviorFactory_getInstance(void);

GDAnimationBehaviorBase* GDRotationBehaviorFactory_create(GDRotationBehaviorFactory* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDRotationBehaviorFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDRotationBehaviorFactory_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIORFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIORFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIORFACTORY_H_AFTER_STRUCT

#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIORFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

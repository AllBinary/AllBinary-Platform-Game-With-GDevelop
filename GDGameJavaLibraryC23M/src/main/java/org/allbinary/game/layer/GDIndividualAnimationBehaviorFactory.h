#ifndef ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIORFACTORY_H
#define ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIORFACTORY_H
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
typedef struct GDIndividualAnimationBehavior GDIndividualAnimationBehavior;
typedef struct GDAnimationBehaviorBase GDAnimationBehaviorBase;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDIndividualAnimationBehaviorFactory GDIndividualAnimationBehaviorFactory;
struct GDIndividualAnimationBehaviorFactory {
    GDAnimationBehaviorBaseFactory base;
};
extern const JavaRefs GDIndividualAnimationBehaviorFactory_refs;


GDIndividualAnimationBehaviorFactory* GDIndividualAnimationBehaviorFactory_new(void);
void GDIndividualAnimationBehaviorFactory_init(GDIndividualAnimationBehaviorFactory* this);
#define GDIndividualAnimationBehaviorFactory_new0 GDIndividualAnimationBehaviorFactory_new
#define GDIndividualAnimationBehaviorFactory_init0 GDIndividualAnimationBehaviorFactory_init

GDAnimationBehaviorBaseFactory* GDIndividualAnimationBehaviorFactory_getInstance(void);

GDAnimationBehaviorBase* GDIndividualAnimationBehaviorFactory_create(GDIndividualAnimationBehaviorFactory* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDIndividualAnimationBehaviorFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDIndividualAnimationBehaviorFactory_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIORFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIORFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIORFACTORY_H_AFTER_STRUCT

#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIORFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

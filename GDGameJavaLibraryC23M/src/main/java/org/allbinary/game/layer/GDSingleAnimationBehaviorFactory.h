#ifndef ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIORFACTORY_H
#define ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIORFACTORY_H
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
typedef struct GDSingleAnimationBehavior GDSingleAnimationBehavior;
typedef struct GDAnimationBehaviorBase GDAnimationBehaviorBase;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSingleAnimationBehaviorFactory GDSingleAnimationBehaviorFactory;
struct GDSingleAnimationBehaviorFactory {
    GDAnimationBehaviorBaseFactory base;
};
extern const JavaRefs GDSingleAnimationBehaviorFactory_refs;


GDSingleAnimationBehaviorFactory* GDSingleAnimationBehaviorFactory_new(void);
void GDSingleAnimationBehaviorFactory_init(GDSingleAnimationBehaviorFactory* this);
#define GDSingleAnimationBehaviorFactory_new0 GDSingleAnimationBehaviorFactory_new
#define GDSingleAnimationBehaviorFactory_init0 GDSingleAnimationBehaviorFactory_init

GDAnimationBehaviorBaseFactory* GDSingleAnimationBehaviorFactory_getInstance(void);

GDAnimationBehaviorBase* GDSingleAnimationBehaviorFactory_create(GDSingleAnimationBehaviorFactory* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSingleAnimationBehaviorFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSingleAnimationBehaviorFactory_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIORFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIORFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIORFACTORY_H_AFTER_STRUCT

#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIORFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

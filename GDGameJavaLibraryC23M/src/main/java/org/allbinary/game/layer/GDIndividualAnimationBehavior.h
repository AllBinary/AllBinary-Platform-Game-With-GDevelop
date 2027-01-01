#ifndef ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIOR_H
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
typedef struct IndexedAnimation IndexedAnimation;
typedef struct IndexedAnimationBehavior IndexedAnimationBehavior;
typedef struct GDObject GDObject;
typedef struct CommonStrings CommonStrings;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Long.h"
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDIndividualAnimationBehavior GDIndividualAnimationBehavior;
struct GDIndividualAnimationBehavior {
    GDAnimationBehaviorBase base;
};
extern const JavaRefs GDIndividualAnimationBehavior_refs;


GDIndividualAnimationBehavior* GDIndividualAnimationBehavior_new(void);
void GDIndividualAnimationBehavior_init(GDIndividualAnimationBehavior* this);
#define GDIndividualAnimationBehavior_new0 GDIndividualAnimationBehavior_new
#define GDIndividualAnimationBehavior_init0 GDIndividualAnimationBehavior_init

GDIndividualAnimationBehavior* GDIndividualAnimationBehavior_getInstance(void);

bool GDIndividualAnimationBehavior_hasAnimationEnded(IndexedAnimation* current);

void GDIndividualAnimationBehavior_animate(GDIndividualAnimationBehavior* this, GDObject* gdObject, IndexedAnimation** initIndexedAnimationInterfaceArray, int64_t timeDelta);
#ifndef GDIndividualAnimationBehavior_setAnimationArray
#define GDIndividualAnimationBehavior_setAnimationArray GDAnimationBehaviorBase_setAnimationArray
#endif
#ifndef GDIndividualAnimationBehavior_hasFocus
#define GDIndividualAnimationBehavior_hasFocus GDAnimationBehaviorBase_hasFocus
#endif
#ifndef GDIndividualAnimationBehavior_setFocus
#define GDIndividualAnimationBehavior_setFocus GDAnimationBehaviorBase_setFocus
#endif
#ifndef GDIndividualAnimationBehavior_add
#define GDIndividualAnimationBehavior_add GDAnimationBehaviorBase_add
#endif
#ifndef GDIndividualAnimationBehavior_set
#define GDIndividualAnimationBehavior_set GDAnimationBehaviorBase_set
#endif
#ifndef GDIndividualAnimationBehavior_setRotation
#define GDIndividualAnimationBehavior_setRotation GDAnimationBehaviorBase_setRotation
#endif
#ifndef GDIndividualAnimationBehavior_toString
#define GDIndividualAnimationBehavior_toString GDAnimationBehaviorBase_toString
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDIndividualAnimationBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDIndividualAnimationBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIOR_H_AFTER_STRUCT

#include "java/lang/Long.h"
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

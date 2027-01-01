#ifndef ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIOR_H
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
typedef struct GDObject GDObject;
typedef struct CommonStrings CommonStrings;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSingleAnimationBehavior GDSingleAnimationBehavior;
struct GDSingleAnimationBehavior {
    GDAnimationBehaviorBase base;
    int64_t elapsedTime;
};
extern const JavaRefs GDSingleAnimationBehavior_refs;


GDSingleAnimationBehavior* GDSingleAnimationBehavior_new(void);
void GDSingleAnimationBehavior_init(GDSingleAnimationBehavior* this);
#define GDSingleAnimationBehavior_new0 GDSingleAnimationBehavior_new
#define GDSingleAnimationBehavior_init0 GDSingleAnimationBehavior_init

GDSingleAnimationBehavior* GDSingleAnimationBehavior_getInstance(void);

void GDSingleAnimationBehavior_animate(GDSingleAnimationBehavior* this, GDObject* gdObject, IndexedAnimation** initIndexedAnimationInterfaceArray, int64_t timeDelta);
#ifndef GDSingleAnimationBehavior_setAnimationArray
#define GDSingleAnimationBehavior_setAnimationArray GDAnimationBehaviorBase_setAnimationArray
#endif
#ifndef GDSingleAnimationBehavior_hasFocus
#define GDSingleAnimationBehavior_hasFocus GDAnimationBehaviorBase_hasFocus
#endif
#ifndef GDSingleAnimationBehavior_setFocus
#define GDSingleAnimationBehavior_setFocus GDAnimationBehaviorBase_setFocus
#endif
#ifndef GDSingleAnimationBehavior_add
#define GDSingleAnimationBehavior_add GDAnimationBehaviorBase_add
#endif
#ifndef GDSingleAnimationBehavior_set
#define GDSingleAnimationBehavior_set GDAnimationBehaviorBase_set
#endif
#ifndef GDSingleAnimationBehavior_setRotation
#define GDSingleAnimationBehavior_setRotation GDAnimationBehaviorBase_setRotation
#endif
#ifndef GDSingleAnimationBehavior_toString
#define GDSingleAnimationBehavior_toString GDAnimationBehaviorBase_toString
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSingleAnimationBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSingleAnimationBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

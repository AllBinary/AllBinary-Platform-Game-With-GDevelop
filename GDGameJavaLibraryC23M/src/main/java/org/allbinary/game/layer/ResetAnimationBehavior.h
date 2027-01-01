#ifndef ORG_ALLBINARY_GAME_LAYER_RESETANIMATIONBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_RESETANIMATIONBEHAVIOR_H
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
typedef struct IndexedAnimation IndexedAnimation;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
// #include "org/allbinary/logic/communication/log/LogUtil.h"
// #include "org/allbinary/logic/string/StringMaker.h"
// #include "org/allbinary/math/FrameUtil.h"
// #include "org/allbinary/string/CommonStrings.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct ResetAnimationBehavior ResetAnimationBehavior;
struct ResetAnimationBehavior {
    char unused;
};
extern const JavaRefs ResetAnimationBehavior_refs;


ResetAnimationBehavior* ResetAnimationBehavior_new(void);
void ResetAnimationBehavior_init(ResetAnimationBehavior* this);
#define ResetAnimationBehavior_new0 ResetAnimationBehavior_new
#define ResetAnimationBehavior_init0 ResetAnimationBehavior_init

ResetAnimationBehavior* ResetAnimationBehavior_getInstance(void);

void ResetAnimationBehavior_resetAnimation(ResetAnimationBehavior* this, IndexedAnimation** indexedAnimationInterfaceArray, int32_t animationIndex);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void ResetAnimationBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void ResetAnimationBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_RESETANIMATIONBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_RESETANIMATIONBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_RESETANIMATIONBEHAVIOR_H_AFTER_STRUCT

// #include "org/allbinary/logic/communication/log/LogUtil.h"
// #include "org/allbinary/logic/string/StringMaker.h"
// #include "org/allbinary/math/FrameUtil.h"
// #include "org/allbinary/string/CommonStrings.h"



#endif // ORG_ALLBINARY_GAME_LAYER_RESETANIMATIONBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H
#define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H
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
// package org.allbinary.game.canvas

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GroupFactory GroupFactory;
typedef struct NullUtil NullUtil;
typedef struct CommonStrings CommonStrings;
typedef struct ArrayUtil ArrayUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGlobals GDGlobals;
struct GDGlobals {
    NullUtil* nullUtil;
    ArrayUtil* arrayUtil;
    GroupFactory* groupFactory;
    CommonStrings* commonStrings;
};


GDGlobals* GDGlobals_new(void);
void GDGlobals_init(GDGlobals* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGlobals_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGlobals_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H_AFTER_STRUCT


#if __has_include("org/allbinary/game/identification/GroupFactory.h")
#include "org/allbinary/game/identification/GroupFactory.h"
#endif
#if __has_include("org/allbinary/logic/NullUtil.h")
#include "org/allbinary/logic/NullUtil.h"
#endif
#if __has_include("org/allbinary/string/CommonStrings.h")
#include "org/allbinary/string/CommonStrings.h"
#endif
#if __has_include("org/allbinary/util/ArrayUtil.h")
#include "org/allbinary/util/ArrayUtil.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

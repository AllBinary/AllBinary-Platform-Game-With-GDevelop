#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_H
#define ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_H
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
typedef struct GDNode GDNode;
typedef struct GDNodes GDNodes;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDNodeUtil GDNodeUtil;
struct GDNodeUtil {
    GDNode* NULL_GDNODE;
    BasicArrayList* gdNodesList;
};
extern const JavaRefs GDNodeUtil_refs;


GDNodeUtil* GDNodeUtil_new(void);
void GDNodeUtil_init(GDNodeUtil* this);
#define GDNodeUtil_new0 GDNodeUtil_new
#define GDNodeUtil_init0 GDNodeUtil_init

GDNodeUtil* GDNodeUtil_getInstance(void);

GDNodes* GDNodeUtil_getOrCreateInstance(GDNodeUtil* this, int32_t index);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDNodeUtil_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDNodeUtil_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_H_AFTER_STRUCT

#include "java/lang/Integer.h"

#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/game/layout/GDNode.h")
#include "org/allbinary/game/layout/GDNode.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

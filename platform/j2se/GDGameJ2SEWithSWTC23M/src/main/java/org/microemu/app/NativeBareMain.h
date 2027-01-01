#ifndef ORG_MICROEMU_APP_NATIVEBAREMAIN_H
#define ORG_MICROEMU_APP_NATIVEBAREMAIN_H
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
// package org.microemu.app

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct BareMain BareMain;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct NativeBareMain NativeBareMain;
struct NativeBareMain {
    char unused;
};
extern const JavaRefs NativeBareMain_refs;


NativeBareMain* NativeBareMain_new(void);
void NativeBareMain_init(NativeBareMain* this);
#define NativeBareMain_new0 NativeBareMain_new
#define NativeBareMain_init0 NativeBareMain_init

void NativeBareMain_main(const char** args);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void NativeBareMain_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void NativeBareMain_register(void);


#endif // ORG_MICROEMU_APP_NATIVEBAREMAIN_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_MICROEMU_APP_NATIVEBAREMAIN_H_AFTER_STRUCT
#define ORG_MICROEMU_APP_NATIVEBAREMAIN_H_AFTER_STRUCT




#endif // ORG_MICROEMU_APP_NATIVEBAREMAIN_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

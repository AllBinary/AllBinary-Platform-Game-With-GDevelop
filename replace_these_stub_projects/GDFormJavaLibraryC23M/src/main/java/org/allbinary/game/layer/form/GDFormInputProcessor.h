#ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_H
#define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_H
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
// package org.allbinary.game.layer.form

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDForm GDForm;
typedef struct GDFormInput GDFormInput;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDFormInputProcessor GDFormInputProcessor;
struct GDFormInputProcessor {
    char unused;
};
extern const JavaRefs GDFormInputProcessor_refs;

extern GDForm* GDFormInputProcessor_gdForm;

GDFormInputProcessor* GDFormInputProcessor_new(void);
void GDFormInputProcessor_init(GDFormInputProcessor* this);
#define GDFormInputProcessor_new0 GDFormInputProcessor_new
#define GDFormInputProcessor_init0 GDFormInputProcessor_init

GDFormInputProcessor* GDFormInputProcessor_getInstance(void);

void GDFormInputProcessor_append(GDFormInputProcessor* this, GDFormInput* gdFormInput);

void GDFormInputProcessor_open(GDFormInputProcessor* this);

void GDFormInputProcessor_close(GDFormInputProcessor* this);

void GDFormInputProcessor_reset(GDFormInputProcessor* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDFormInputProcessor_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDFormInputProcessor_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_H_AFTER_STRUCT


#if __has_include("org/allbinary/game/layer/form/GDForm.h")
#include "org/allbinary/game/layer/form/GDForm.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

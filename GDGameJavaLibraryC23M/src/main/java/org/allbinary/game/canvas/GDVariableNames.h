#ifndef ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMES_H
#define ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMES_H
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
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDVariableNames GDVariableNames;
struct GDVariableNames {
    void* (*getVariableByName)(void* this, const char* name);
    bool (*setVariableByName)(void* this, const char* name, void* value);
};

// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDVariableNames_staticInit(void);

static inline void* GDVariableNames_getVariableByName(void* this, const char* name) {
    return ((__typeof__(((GDVariableNames*) nullptr)->getVariableByName)) java_method_call(this, "getVariableByName"))(this, name);
}

static inline bool GDVariableNames_setVariableByName(void* this, const char* name, void* value) {
    return ((__typeof__(((GDVariableNames*) nullptr)->setVariableByName)) java_method_call(this, "setVariableByName"))(this, name, value);
}


#endif // ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMES_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMES_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMES_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMES_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

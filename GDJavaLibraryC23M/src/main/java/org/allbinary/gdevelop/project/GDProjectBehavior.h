#ifndef ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIOR_H
#define ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIOR_H
/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.project

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct StringUtil StringUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDProjectBehavior GDProjectBehavior;
struct GDProjectBehavior {
    const char* type;
};

extern GDProjectBehavior* GDProjectBehavior_NULL_GDBEHAVIOR;

GDProjectBehavior* GDProjectBehavior_new(const char* type);

void GDProjectBehavior_init(GDProjectBehavior* this, const char* type);
#define GDProjectBehavior_new1 GDProjectBehavior_new
#define GDProjectBehavior_init1 GDProjectBehavior_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDProjectBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDProjectBehavior_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIOR_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY

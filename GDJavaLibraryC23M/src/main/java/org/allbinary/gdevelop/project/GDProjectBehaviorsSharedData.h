#ifndef ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIORSSHAREDDATA_H
#define ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIORSSHAREDDATA_H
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

typedef struct GDProjectBehaviorsSharedData GDProjectBehaviorsSharedData;
struct GDProjectBehaviorsSharedData {
    const char* type;
};

extern GDProjectBehaviorsSharedData* GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATA;

GDProjectBehaviorsSharedData* GDProjectBehaviorsSharedData_new(const char* type);

void GDProjectBehaviorsSharedData_init(GDProjectBehaviorsSharedData* this, const char* type);
#define GDProjectBehaviorsSharedData_new1 GDProjectBehaviorsSharedData_new
#define GDProjectBehaviorsSharedData_init1 GDProjectBehaviorsSharedData_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDProjectBehaviorsSharedData_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDProjectBehaviorsSharedData_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIORSSHAREDDATA_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIORSSHAREDDATA_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIORSSHAREDDATA_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIORSSHAREDDATA_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
